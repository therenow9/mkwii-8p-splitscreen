SplitScreen8
5 to 8 player local splitscreen for Mario Kart Wii
====================================================

SplitScreen8 lets 5, 6, 7 or 8 people race on one screen, on Retro Rewind and on
Mario Kart Wii without it. It plays in Dolphin, in WiiCompiled, and on a real Wii.

Two builds come in this zip:

  Retro Rewind     Retro Rewind with SplitScreen8 added. Offline only.
  Mario Kart Wii   The original game with SplitScreen8 and nothing else,
                   everything unlocked.

With 1 to 4 players, the Retro Rewind build plays as Retro Rewind does, offline.
The Mario Kart Wii build plays as the original game, offline, with everything
unlocked, and with two players allowed to pick the same character.


WHICH DISC
----------

SplitScreen8 works with three versions of Mario Kart Wii:

  PAL (Europe, Australia)   game ID RMCP01
  USA                       game ID RMCE01
  Japan                     game ID RMCJ01

The Korean version (RMCK01) does not work: neither Retro Rewind nor WiiCompiled
has a Korean build.

To see your disc image's game ID, look at the ID column in Dolphin's game list, or
right-click the game and open Properties, then Info.

The setup checks the ID before it does anything else. If it is not one of the
three, the setup stops and says so, and nothing is installed or changed.


WHAT YOU NEED
-------------

- Windows, or Linux on an x86-64 PC (a Steam Deck too): see ON LINUX below. Or a Mac,
  as a beta: see ON A MAC (BETA) below.
- Your own Mario Kart Wii disc image: PAL, USA or Japan (see WHICH DISC above).
  No game files come in this zip; the setup makes everything from yours.
- For the Retro Rewind build: Retro Rewind 6.14.3, its RetroRewind6 folder with the
  riivolution folder beside it, as Wheel Wizard or Retro Rewind's own download
  puts them. If you have none, or yours is another version (6.13.5, say), leave
  "Download Retro Rewind 6.14.3 for me" ticked: the setup downloads it (about 2 GB)
  into the install folder, and your own Retro Rewind stays as it is.
- To play in Dolphin: Dolphin.
- Wheel Wizard is optional. With it, the setup fills in your disc, Retro Rewind and
  Dolphin by itself; without it, you pick each with Browse.
- Disk space: when done, the Retro Rewind copy takes about 2.2 GB, each WiiCompiled
  copy about 5 GB, each Wii image 2.5 to 5 GB, and a downloaded Retro Rewind 2.2 GB.
  While it installs it needs more: WiiCompiled builds each copy with about 23 GB
  free, and a Wii image needs about 10 GB while it is made. The setup's window
  shows how much your picks need and how much the drive has, under "Install to",
  and the setup checks the space before it starts.

Your own Retro Rewind, its saves and online play are never changed. The setup only
reads them. Each build installs as its own separate copy.


INSTALL
-------

1. Unzip this zip close to the root of a drive, for example C:\SS8.
   A long folder path makes the setup fail to start.

2. Open the mkwii-8p-splitscreen-<version> folder it makes, then its
   "MKWii 8P Splitscreen Setup" folder, and run "MKWii 8P Splitscreen Setup.exe".

   If Windows says "Windows protected your PC", click More info, then Run anyway.
   The setup is not signed, so Windows does not know it yet.

3. The setup's window shows what it found on this PC: your disc, Retro Rewind
   and Dolphin. Anything missing or wrong is marked with a cross and says why, and
   a build or a place to play it cannot use is greyed out.

   Tick the builds and where to play: Dolphin, WiiCompiled, or A real Wii
   (images for USB Loader GX). The folder both copies go in is Documents\MKWii 8 Player
   unless you pick another. Then click Install.

4. Wait. A WiiCompiled copy took under 2 minutes to set up on a fast PC, and can
   take much longer on a slower one; a Wii image takes a few minutes more. The
   window shows how far WiiCompiled has got. If the setup stops, it says
   why: fix that and click Install again.

   If it stops moving for more than 15 minutes, close it and run it again: it
   carries on where it was. A "Cygwin" warning in its details is harmless.

You get one folder per build, "Retro Rewind" and "Mario Kart Wii", inside the
folder you picked.


UPDATING
--------

The mod does not update itself. To move to a new version:

1. Close the game and Dolphin. Download the new version from the Releases page
   (https://github.com/therenow9/mkwii-8p-splitscreen/releases) and unzip it into a
   new folder, not over the old one.

2. Run the new setup. Under "Install to", pick the folder you installed to last time,
   and tick the same builds and places to play. If you kept the usual folder, it is
   already filled in.

3. If "Download Retro Rewind 6.14.3 for me" is shown, leave it ticked. Then click
   Install. WiiCompiled is built again, so it takes about as long as the first time
   and needs the same free space while it works.

Your saves, your controller settings and WiiCompiled's settings are kept. The
8-player game itself, its Retro Rewind copy and WiiCompiled are replaced.
"Play (Dolphin)" takes its graphics settings from your own Dolphin again.

On a Wii: the setup also makes new images. Copy the folders inside each build's
Wii\wbfs\ folder over the old ones on your USB Loader GX drive. Your save is on the
Wii, not in the image.

On Linux, unpack the new .tar.gz and run its setup. On a Mac, drag the new setup over
the old one in Applications; macOS may ask you to allow it again.

Afterwards you can delete the old version's unzipped folder and, in your install
folder, a "Retro Rewind ... (downloaded)" folder with an older version number.

Updating your own Retro Rewind, with Wheel Wizard for example, does not change the
8-player copy.


WHERE TO DOWNLOAD
-----------------

This project's Releases page is the only place MKWii 8P Splitscreen is available:

  https://github.com/therenow9/mkwii-8p-splitscreen/releases

Do not download it from any other site or repository. In December 2026, someone
put up a copy of this project whose download was not the mod, but an unrelated
file that looked like malware:

  https://github.com/therenow9/mkwii-8p-splitscreen/issues/7

GitHub has removed that copy, but others may appear. If you got this download
anywhere else, delete it and get it from the Releases page. If you find another
copy, please open an issue to tell us.


ON LINUX
--------

Download the linux-x86_64 .tar.gz instead of the zip, unpack it anywhere, open its
"MKWii 8P Splitscreen Setup" folder and run "MKWii 8P Splitscreen Setup". The
setup is the same as on Windows, and each copy gets a "Play (Dolphin).sh" and a
"Play (WiiCompiled).sh" in place of the .cmd files.

- Dolphin: the setup finds Dolphin from Flathub (what a Steam Deck's Discover
  installs) or a dolphin-emu on your PATH, and Wheel Wizard's choice when you
  use it. Play (Dolphin).sh lets Flathub's Dolphin write to the copy's folder.
  With "Also add to Dolphin's game list", Flathub's Dolphin may also write to the
  install folder from then on, for the copies' saves; to take that back, run
  flatpak override --user --nofilesystem="<install folder>" org.DolphinEmu.dolphin-emu
- WiiCompiled builds the game on your PC, which needs C and C++ development
  files: Debian or Ubuntu's build-essential, Fedora's gcc-c++ and glibc-devel,
  Arch's base-devel. A system without them (a Steam Deck, Bazzite, Fedora
  Silverblue) builds and plays WiiCompiled inside Flatpak's freedesktop SDK
  instead, which the setup downloads once (about 600 MB) when Flatpak is there.
- On a Steam Deck in Game Mode: in Desktop Mode, add each "Play (...).sh" to
  Steam with "Add a Non-Steam Game" (Browse, then show all files), then start it
  from your library.


ON A MAC (BETA)
---------------

The Mac version is a beta: nobody has tried it on a real Mac yet, and Apple silicon
is the least tested. If you try it, please tell us how it went, good or bad, with
your Mac's model and macOS version, and whether sound and controllers worked:
https://github.com/therenow9/mkwii-8p-splitscreen/issues/5

WiiCompiled asks for macOS 12 or later, and Apple silicon or an Intel Mac from about
2013 on (a Haswell processor or newer). The setup has been opened on macOS 15 and 26.

1. Download the macos .dmg instead of the zip, open it, and drag "MKWii 8P
   Splitscreen Setup" to your Applications folder.

2. Open it. macOS says it cannot check the app, because we have no paid Apple
   developer account to sign it with. Click Done, open System Settings, then Privacy
   & Security, scroll down and click Open Anyway. macOS asks once more: click Open
   Anyway again and enter your Mac's password. You only do this once. On macOS 14 or
   older, right-click the app and pick Open instead.

3. To play in WiiCompiled, you need Apple's Command Line Tools, because WiiCompiled
   builds the game on your Mac. If they are missing, the setup opens Apple's installer
   for them: let it finish, then click Install again.

The rest is the same as on Windows, except:

- The copies go in a "MKWii 8 Player" folder in your home folder unless you pick
  another. Avoid Desktop and Documents if iCloud keeps those in sync: each copy is
  several GB.
- Each copy gets a "Play (Dolphin).command" and a "Play (WiiCompiled).command" in
  place of the .cmd files. A Terminal window opens with the game: leave it open.
- For Dolphin, the setup looks in your Applications folder.


PLAY ON PC
----------

Open a build's folder and run:

  "Play (Dolphin).cmd"       to play in Dolphin
  "Play (WiiCompiled).cmd"   to play in WiiCompiled

With "Also add to Dolphin's game list" ticked (it is by default, when your Dolphin
has a game folder), each build is also in Dolphin's own game list: a .json in that
folder, which you delete to remove it. Started from there, the game uses your
Dolphin's controllers, and the Retro Rewind build keeps its settings apart from
your own Retro Rewind's and from "Play (Dolphin).cmd"'s.

From the main menu, pick Multiplayer, then 2 to 8 Players.

Above 60 fps in WiiCompiled: press F10, and under Graphics set "Race frame
interpolation" to 120 or 180 FPS and tick VSync. The game still runs at 60; the
extra frames make races smoother. Use a monitor at least as fast as the setting
(WiiCompiled follows the refresh rate of the monitor its window is on), and with
8 players in the Retro Rewind build, use 120 or Off: 180 is uneven there.


RECOMMENDED DOLPHIN SETTINGS
----------------------------

If races with 5 to 8 players run slowly in Dolphin, these three settings helped
most on our test laptop (a 2021 Core i5 with a GTX 1650). They are for Mario Kart
Wii only, so your other games keep theirs.

1. Close Dolphin. Open the GameSettings folder of the Dolphin folder your game
   uses, and make it if it is not there:
   - for "Play (Dolphin)": Dolphin/GameSettings inside that build's folder
   - for Dolphin's own game list: in Dolphin, File > Open User Folder, then
     GameSettings

2. Make a text file there named RMC.ini (not RMC.ini.txt) with these lines. If the
   file is already there, add them to it.

     [Core]
     OverclockEnable = True
     Overclock = 1.25

     [Video_Hacks]
     VISkip = True

     [Video_Settings]
     CPUCull = True

3. Start the game. To undo it, take the lines out again.

The first raises the emulated Wii's processor to 125%, VISkip keeps the game at full
speed by dropping frames when your PC falls behind, and CPUCull takes work off the
graphics card. A file there named after your disc, such as RMCP01.ini or RMCE01.ini,
wins over RMC.ini.

Dolphin warns that the first two can cause glitches or freezes in some games. We saw
none in our test races, which were offline and without sound. If you do, take the
lines out.

Also try another backend (Graphics > General > Backend). Direct3D 11 was the fastest
on that laptop, but it differs from PC to PC.


CONTROLLERS IN WIICOMPILED
--------------------------

Press F10 to open the controller settings, and assign each controller once to one
of the eight rows by picking it from the row's list. The row is what the game sees:
"GameCube 1" to "GameCube 4" are its GameCube controller ports, and "Wii Remote 1"
to "Wii Remote 4" its Wii Remotes, so up to 4 of each. Any kind of controller works
in any row. Which player each one plays is the order you join in the game's menus,
as on a Wii, so any player can use either kind.

A GameCube adapter shows up as four controllers with the same name. To find yours,
hold a button on it while the row's list is open: its entry says "pressing".

A pad on a Wii Remote row plays as a Wii Remote with a Classic Controller.

Each row has a Preset. On Auto, which every row starts on, it follows the
controller's type: Xbox, PlayStation, Nintendo (a Switch Pro Controller) or
GameCube. With each one the buttons do the same thing on any row: A (Cross)
accelerates, B (Circle) brakes, the right trigger (ZR, or R on a GameCube
controller) drifts, the left trigger uses an item, and X or the right bumper (Z)
looks back. To use another layout, pick it from the row's Preset list; "Classic
Controller Pro" and "PlayStation (L1/R1)" drift on the bumpers instead.
"Customize buttons" changes single buttons, and Auto in the list goes back to the
controller's own preset. An 8BitDo pad in XInput mode counts as an Xbox
controller: pick Nintendo for its printed A to accelerate, or switch it to Switch
mode. A Wii U Pro Controller keeps its own fixed layout.

A real Wii Remote works too, held sideways or with a Nunchuk or a Classic
Controller. To pair one, press F10, open "Wii Remote setup (Bluetooth)",
click "Pair a Wii Remote" and press the red SYNC button under the remote's battery
cover (1 and 2 together only connects it until you close the game). After that,
any button connects it. A real Wii Remote plays instead of a pad on the same row.
F10 also shows a Wii Remote under GameCube 1 to 4 when that row has no pad: with 1
to 4 players it can be any player, as on a Wii.

Holding the Wii Remote sideways, and the Nunchuk, need a real Wii Remote. Any other
controller on a Wii Remote row always plays as a Classic Controller.

Windows gives Xbox-style controllers (XInput) only 4 places, so a 5th and 6th Xbox
controller may not show up in WiiCompiled at all. Past 4 players, use a GameCube
adapter (it uses none of those places) or PlayStation or Switch controllers, or mix
them with up to 4 Xbox controllers. If you only have Xbox controllers, you can try
an environment variable (Settings > System > About > Advanced system settings >
Environment Variables, under your user): add SDL_JOYSTICK_RAWINPUT with the value
1 and start the game again. It lets WiiCompiled's controller library, SDL, see
more than 4, though the triggers of the 5th and later may not work separately.
This is SDL's own setting, not tested with this release.

To use a Wii U Pro Controller or a Mayflash DolphinBar as an ordinary pad, untick
"Use Wii Remotes" in F10 and start the game again.

If a GameCube adapter shows nothing, or the game crashes as it starts:

- On Windows, start the game with "Play (WiiCompiled).cmd", not from a taskbar pin.
  Some programs set the environment variable SDL_JOYSTICK_HIDAPI_GAMECUBE, which
  hides GameCube adapters from the game; that file clears it for the game only.
- With a Mayflash adapter in PC mode, uninstall Mayflash's vibration driver.
- An adapter in Wii U mode needs the WinUSB driver (Zadig, "WUP-028"), as for
  Dolphin. Plug it in before starting the game. For rumble, plug in both USB plugs.

If a controller stops working after you replug it, plug your controllers in in the
same order each time, or assign the empty slot again in F10.

Close every other copy of the game before you start one: two copies fight over the
controllers.


PLAY ON A WII
-------------

This needs a Wii with USB Loader GX and a USB drive. Tick "A real Wii" when you
install (see INSTALL).

1. Copy the folders inside each build's Wii\wbfs\ folder into the wbfs folder on
   your USB Loader GX drive.
2. Start USB Loader GX from its channel on the Wii Menu, not from the Homebrew
   Channel, which leaves the game too little memory.
3. Set the Wii's Widescreen setting (Wii Settings, Screen) to match your TV: the
   menus lay themselves out for 16:9 or 4:3, as Mario Kart Wii's do. In USB Loader
   GX leave each game's Aspect Ratio on System Default, or set it to your TV's
   shape. On a 16:9 TV, put the TV on its Full, Wide or Stretch mode.
4. If the TV shows no picture, or a message such as "mode not supported", set the
   game's Video Mode to Force NTSC in USB Loader GX (see GOOD TO KNOW).

Each image has its own save, apart from your own Retro Rewind's.

On a Wii, connect up to 4 GameCube controllers and 4 Wii Remotes. Any player, 1 to 8,
can use either kind.


GOOD TO KNOW
------------

- This release is built on Retro Rewind 6.14.3, and later Retro Rewind versions may
  not get a release of their own. The setup makes its copy from 6.14.3, downloading
  it when yours is another version, so your own Retro Rewind can keep updating.
- The Retro Rewind build is offline only. Play online from your own Retro Rewind.
- In the Retro Rewind build with 5 to 8 players, some tracks need more memory than
  the game has left, so they show greyed out and random picks skip them:
  - Mystic Tangle and Snowin' Sinnoh, always.
  - With Battle Royale on, at 5 to 8 players: 3DS Rosalina's Ice World, Call of the
    Glassheart, Citro's Wedding Altar, Cubing Conundrum, Darkest Night, GP Bowser's
    Castle, GP Diamond City, Luigi's Island, SW Peach Gardens (DS Peach Gardens'
    second version), SW Yoshi's Island, SW2 Crown City, SW2 Toad's Factory (Wii
    Toad's Factory's second version), The Frozen Lakes of Steleah, Tour Vancouver
    Velocity, Wii U Dolphin Shoals, Wii U Ribbon Road (GBA Ribbon Road's second
    version), Wii U Sunshine Airport, Wii U Super Bell Subway and Wii U Twisted
    Mansion.
  - With Battle Royale on, at 7 or 8 players, also: Botania, Good Egg Drive,
    Honeybee Hideout, SW2 Airship Fortress (DS Airship Fortress' second version),
    SW2 Sky-High Sundae (SW Sky-High Sundae's second version) and Wii U Electrodrome.
- On a Wii, an image sends the picture signal of the disc it was made from. One made
  from a PAL (European) disc may show no picture on a US or Japanese TV. Set Video
  Mode to Force NTSC for each game in USB Loader GX, or install again into a new
  folder with your own region's disc.
- On a window wider than 16:9, a splitscreen race fills the whole window. If you
  move or resize the window during a race, the HUDs and the lines between the
  screens stay where they were until the next race. Size the window before a
  race starts.
- Custom characters and other mods are not supported. With 5 to 8 players the
  menus have little memory to spare, and mods can leave players 5 to 8 with no
  character shown on the character page, and skins that will not change. So the
  setup leaves your Retro Rewind's mod folders, Patches (where Wheel Wizard puts
  mods) and MyStuff, out of the 8-player copy, and an update removes them from a
  copy made by 1.0.2 or earlier. Your own Retro Rewind keeps them.
- If race audio crackles in WiiCompiled, try it without its graphics thread: add
  gx_worker = false under [video] in the copy's
  WiiCompiled\UserData\Config.toml. Heavy tracks then run slower with 8 players.


A NOTE FROM THE DEVELOPER ABOUT FUTURE UPDATES
----------------------------------------------

I'm very happy with how this project has turned out. But this is the last major
feature update for some time, because I can't keep pace on my own with Retro
Rewind and WiiCompiled, both made by extraordinary teams and both moving fast.

Retro Rewind is already a memory-hungry pack, and with 8 players on top the game
runs very close to its limit: some tracks are already greyed out at 5-8 players.
Retro Rewind is built mostly for one player and some local play, and each of its
updates changes how it hooks into the game and manages memory, so bringing this
mod along takes many hours of rework. WiiCompiled is the same: each update can
bring new glitches and breaks, and needs hours of testing and troubleshooting to
rule them out. This last WiiCompiled update was meant to take 2 to 3 hours to
bring in and lightly test; it took more than 12.

Unless one of those projects adopts the mod officially, which I doubt given how
niche it is, I can't keep up with them alone. So for now the 8 player mod stays
on Retro Rewind 6.14.3 and WiiCompiled v0.9.15. I'll still gladly put out a
hotfix for any game-breaking bug or crash.

And I believe it is complete as it is. Retro Rewind 6.14.3 is feature rich and
mature: nearly every track from every Mario Kart game, custom tracks, custom
characters with their own voices, and many extra features and modes. The Mario
Kart Wii build now runs at 60 fps in Dolphin too, and WiiCompiled runs both builds
at a smooth 60 fps. Chasing every new version would risk more breakage than it
would add.


THANKS
------

Thanks to Duke Inferno's Biggest Fan, on Discord, for reporting the character
page's memory problem that 1.0.2 and 1.0.3 fix, and for finding that custom
characters caused it.


LICENCE AND SOURCE
------------------

SplitScreen8 is free software under the GNU General Public License, version 3.
LICENSES\ holds the licence of every part shipped in this zip. SOURCE.txt lists
where the source of each part is, at the exact version built.
