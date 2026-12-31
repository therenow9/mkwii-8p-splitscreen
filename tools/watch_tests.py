#!/usr/bin/env python3
"""A window onto the hidden test desktop (TEST_DISPLAY=hidden in .env): live pictures of the games running there.

install_8p.to_test_desktop opens it minimised with each hidden run, so its taskbar button says that tests are running.
It takes no pictures while minimised, takes no focus until clicked, passes no input on, and closes itself once nothing
has run for IDLE_CLOSE seconds.
"""
import threading
import time
import tkinter as tk

import install_8p

IDLE_CLOSE = 120
WIDTH = 860  # a picture wider than this is halved


def games() -> list[int]:
    # Dolphin's main window, titled with its version alone, is only the game list.
    titled = [(hwnd, install_8p.window_title(hwnd)) for hwnd in install_8p.process_windows(None)]
    return [hwnd for hwnd, title in titled if title and (not title.startswith("Dolphin ") or " | " in title)]


def picture(hwnd: int) -> bytes | None:
    try:
        w, h, bgra, _ = install_8p.capture_window(hwnd)
    except SystemExit:  # the window closed under the capture
        return None
    if bgra is None:
        return None
    return b"P6 %d %d 255\n" % (w, h) + install_8p.rgb_bytes(w, h, bgra)


def main() -> None:
    install_8p.dpi_aware()
    # Tk activates a program's first window even when it opens minimised: refused until it is up.
    refuse = install_8p.HOOKPROC(lambda code, w, l: 1 if code == install_8p.HCBT_ACTIVATE else 0)
    hook = install_8p.SetWindowsHookExW(install_8p.WH_CBT, refuse, None, install_8p.GetCurrentThreadId())
    if not hook:
        raise SystemExit("no hook, no window: it would take the focus")
    root = tk.Tk()
    root.title(install_8p.WATCH_TITLE)
    root.iconify()
    label = tk.Label(root, text="Starting...", padx=12, pady=6)
    label.pack()
    grid = tk.Frame(root)
    grid.pack()
    cells = [tk.Label(grid) for _ in range(install_8p.TILES)]
    for n, cell in enumerate(cells):
        cell.grid(row=n // 2, column=n % 2)
    seen = {"count": 0, "pictures": [], "last": time.monotonic()}
    looking = threading.Event()

    def watch() -> None:
        # A thread sees and captures only its own desktop's windows: with no switch, it must not look at all.
        if not install_8p.SetThreadDesktop(install_8p.open_test_desktop()):
            return
        while True:
            found = games()[:install_8p.TILES]
            seen["count"] = len(found)
            if found:
                seen["last"] = time.monotonic()
            seen["pictures"] = [p for p in map(picture, found) if p] if looking.is_set() else []
            time.sleep(0.5)

    def show() -> None:
        if time.monotonic() - seen["last"] > IDLE_CLOSE:
            root.destroy()
            return
        looking.set() if root.state() != "iconic" else looking.clear()
        label["text"] = f"{seen['count']} test game(s) running on the hidden desktop" if seen["count"] else "No test game is running just now"
        for cell, data in zip(cells, seen["pictures"] + [None] * len(cells)):
            image = tk.PhotoImage(data=data) if data else None
            if image and (image.width() > WIDTH or len(seen["pictures"]) > 1):
                image = image.subsample(2)
            cell["image"], cell.image = image or "", image
        root.after(500, show)

    threading.Thread(target=watch, daemon=True).start()
    show()
    root.update()
    install_8p.UnhookWindowsHookEx(hook)
    root.mainloop()


if __name__ == "__main__":
    main()
