#!/usr/bin/env bash
# The Mac release, on a Mac (.github/workflows/macos.yml runs it there), from the kit release.py --macos packs:
#
#   build_macos.sh KIT_DIR WIICOMPILED_RUN OUT_DIR    the setup app, frozen for both processors, in OUT_DIR/<release>-macos.dmg
#   build_macos.sh --check DMG                        what can be checked with no game files; screenshots into $SHOTS
set -euo pipefail

PYTHON_VERSION=3.12.10
PYTHON_SHA256=8373e58da4ea146b3eb1c1f9834f19a319440b6b679b06050b1f9ee3237aa8e4
PYINSTALLER_VERSION=6.22.3
PILLOW_VERSION=11.3.0
NAME="MKWii 8P Splitscreen Setup"

fail() { echo "build_macos.sh: $*" >&2; exit 1; }
version() { /usr/bin/python3 -c 'import json, sys; print(json.load(open(sys.argv[1]))["version"])' "$1"; }

check() {
    local mount app exe payload tmp out home
    tmp=$(mktemp -d)
    mount="$tmp/dmg"
    hdiutil attach -quiet -nobrowse -readonly -mountpoint "$mount" "$1"
    trap 'hdiutil detach -quiet -force "'"$mount"'" || true' EXIT
    app="$mount/$NAME.app"; exe="$app/Contents/MacOS/$NAME"; payload="$app/Contents/Resources/payload"

    codesign --verify --deep --strict "$app"
    for f in "$exe" "$payload/wit/wit" "$app/Contents/Frameworks/Python.framework/Python"; do
        lipo "$f" -verify_arch arm64 x86_64 || fail "$f does not run on both processors"
    done
    if find "$mount" \( -iname '*.szs' -o -iname '*.dol' -o -iname '*.rel' -o -iname '*.iso' -o -iname '*.wbfs' -o -iname '*.brsar' \) | grep .; then
        fail "the disk image holds game data"
    fi
    # The setup refuses a payload that signing or copying changed, so it is read back from the finished image.
    /usr/bin/python3 - "$payload" <<'PY'
import hashlib, json, pathlib, sys
payload = pathlib.Path(sys.argv[1])
for name, digest in json.loads((payload / "release.json").read_text())["files"].items():
    if hashlib.sha256((payload / name).read_bytes()).hexdigest() != digest:
        sys.exit(f"build_macos.sh: {name} is not the file release.json names")
PY
    "$payload/wit/wit" --version
    echo "ok: signature, processors, payload, no game data"

    # A refusal has to name its cause, and come before anything is written.
    refuses() {
        local want=$1; shift
        out=$("$exe" --yes --root "$tmp/copies" "$@" 2>&1) && fail "installed with $*"
        grep -q "$want" <<<"$out" || fail "$* did not say '$want': $out"
        [[ ! -e "$tmp/copies" ]] || fail "$* wrote $tmp/copies"
    }
    refuses "no disc image" --targets wiicompiled
    printf 'RMCE01%01018d' 0 > "$tmp/disc.iso"  # a disc header and nothing else
    refuses "no Dolphin" --builds mkw --targets dolphin --disc "$tmp/disc.iso"
    mkdir "$tmp/bin"
    printf '#!/bin/sh\nexit 2\n' > "$tmp/bin/xcode-select"; chmod +x "$tmp/bin/xcode-select"
    PATH="$tmp/bin:$PATH" refuses "Command Line Tools" --builds mkw --targets wiicompiled --disc "$tmp/disc.iso"
    echo "ok: refusals"

    home="$tmp/home"
    mkdir "$home"; cp "$payload/WiiCompiled-Setup.run" "$tmp/"; chmod +x "$tmp/WiiCompiled-Setup.run"
    env HOME="$home" CFFIXED_USER_HOME="$home" "$tmp/WiiCompiled-Setup.run" check-products
    echo "ok: WiiCompiled's setup runs"

    open "$app"
    sleep 15
    pgrep -f "$NAME.app/Contents/MacOS" >/dev/null || fail "the setup did not stay open"
    out=$(osascript -l JavaScript -e 'ObjC.import("CoreGraphics")
        ObjC.deepUnwrap(ObjC.castRefToObject($.CGWindowListCopyWindowInfo(1, 0))).filter(w => w.kCGWindowOwnerName == "'"$NAME"'")
            .map(w => w.kCGWindowBounds.Width + " " + w.kCGWindowBounds.Height).join("\n")')
    awk '$1 > 600 && $2 > 600 { found = 1 } END { exit !found }' <<<"$out" || fail "the window is cut off: $out"
    [[ -z "${SHOTS:-}" ]] || { mkdir -p "$SHOTS"; screencapture -x "$SHOTS/setup-$(uname -m).png"; }
    pkill -f "$NAME.app/Contents/MacOS"
    sleep 2
    echo "ok: the window opens at ${out/ /x}"
}

[[ $(uname -s) == Darwin ]] || fail "this runs on a Mac"
if [[ ${1:-} == --check ]]; then check "$2"; exit 0; fi
[[ $# == 3 ]] || fail "usage: build_macos.sh KIT_DIR WIICOMPILED_RUN OUT_DIR"
kit=$(cd "$1" && pwd); run=$2; mkdir -p "$3"; out=$(cd "$3" && pwd)
work=$(mktemp -d)

# python.org's Python is one build for both processors, Tk included.
python="/Library/Frameworks/Python.framework/Versions/${PYTHON_VERSION%.*}/bin/python3"
if [[ $("$python" -c 'import platform; print(platform.python_version())' 2>/dev/null) != "$PYTHON_VERSION" ]]; then
    curl -fsSL "https://www.python.org/ftp/python/$PYTHON_VERSION/python-$PYTHON_VERSION-macos11.pkg" -o "$work/python.pkg"
    echo "$PYTHON_SHA256  $work/python.pkg" | shasum -a 256 -c -
    sudo installer -pkg "$work/python.pkg" -target /
fi
"$python" -m venv "$work/venv"
"$work/venv/bin/pip" install -q "pyinstaller==$PYINSTALLER_VERSION" "pillow==$PILLOW_VERSION"  # Pillow turns the .ico into an .icns
# The setup's own download, with the Python it is frozen with, from Retro Rewind's real server.
(cd "$kit/tree/tools" && "$work/venv/bin/python" -c 'import ss8_setup as s; assert b"6." in s.download(s.RR_SERVER + "RetroRewindVersion.txt")')
"$work/venv/bin/python" - "$kit/tree/tools" "$run" "$work/isolation" <<'PY'
# A copy's WiiCompiled reads its own install record, never the player's, and a new build of one version replaces the old.
import json, subprocess, sys
from pathlib import Path
sys.path.insert(0, sys.argv[1])
import install_8p as i8
run, tmp = Path(sys.argv[2]), Path(sys.argv[3]).resolve()
real = Path.home() / "Library/Application Support/WiiCompiled"
assert not real.exists(), "this Mac has a WiiCompiled of its own"
copy = i8.Layout(tmp / "copy", False)
i8.copy_file(copy, run, copy.wc_setup / i8.UNIX_SETUP)
(copy.wc_setup / i8.UNIX_SETUP).chmod(0o755)
copy.wc_state.parent.mkdir(parents=True)
copy.wc_state.write_text(json.dumps({"Workspace": str(copy.wc_userdata / "BuildWorkspace"), "Products": [
    {"Profile": "retro-rewind", "InstallDirectory": str(tmp / "marker"), "ExecutableName": "x"}]}))
cmd = i8.wiicompiled_command(copy, "check-products")
listed = lambda c: str(tmp / "marker") in subprocess.run(c, capture_output=True, text=True, check=True).stdout
assert listed(cmd), "the copy's record was not read"
assert not real.exists(), "the copy wrote to the real home folder"
assert not listed([a for a in cmd if "CFFIXED" not in a]), "HOME alone was enough, so the check above cannot fail"

(tmp / "disc.iso").write_bytes(b"RMCE01")
i8.DISC = tmp / "disc.iso"
unpacked = copy.wc_userdata / "FrontendSetup"
setup = next(unpacked.glob("*/wiicompiled-setup")).parent
workspace = copy.wc_userdata / "BuildWorkspace"
(workspace / "translator").mkdir(parents=True)
(workspace / ".bundle-version").write_text(setup.name + "\n")
old = [setup / "old", workspace / "translator" / "old"]
for f in old:
    f.touch()
new = tmp / "new.run"
new.write_bytes(run.read_bytes().replace(b"# Header of", b"# header of", 1))
i8.unix_wiicompiled(copy, new)  # its install finds no Retro Rewind and stops, after unpacking
assert (setup / "wiicompiled-setup").exists() and (workspace / ".bundle-version").exists(), "the new build was not unpacked"
assert not any(f.exists() for f in old), "the old build was kept"
print("ok: isolation, updates")
PY
"$work/venv/bin/python" "$kit/tree/tools/release.py" --freeze "$work/setup"

app="$work/setup/$NAME.app"
payload="$app/Contents/Resources/payload"
cp -R "$kit/payload" "$payload"
cp "$run" "$payload/WiiCompiled-Setup.run"
chmod 755 "$payload/WiiCompiled-Setup.run" "$payload/wit/wit"
# The setup's own colours are for a light window.
plutil -replace NSRequiresAquaSystemAppearance -bool YES "$app/Contents/Info.plist"
plutil -replace CFBundleShortVersionString -string "$(version "$payload/release.json")" "$app/Contents/Info.plist"
codesign --force --deep --sign - "$app"

stage="$work/stage"
mkdir "$stage"
ditto "$app" "$stage/$NAME.app"
cp -R "$kit/texts/." "$stage/"
mkdir -p "$stage/LICENSES/Python and PyInstaller"
cp "$work/setup/licenses/"* "$stage/LICENSES/Python and PyInstaller/"
dmg="$out/mkwii-8p-splitscreen-$(version "$payload/release.json")-macos.dmg"
hdiutil create -quiet -ov -format UDZO -fs HFS+ -volname "$NAME" -srcfolder "$stage" "$dmg"
shasum -a 256 "$dmg"
