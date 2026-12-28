# Legal

This project converts *Fire Emblem Echoes: Shadows of Valentia* (Nintendo
3DS, European release) to native code from the own copy of the game of the
player, and runs it in Zakuro. It grew out of the recompilation of *Fire
Emblem: Awakening* by Zelkin1, and keeps its changes to Zakuro and 3dsrecomp,
with what they hold about Awakening. The project is not affiliated with,
endorsed by or connected to Nintendo, Intelligent Systems or any other
company.

## What the repository and the launcher contain

The repository holds only the files of the project:

- `.gitignore` and `.gitattributes`.
- `.recomp.json`, the entry of the project for the recomp.fyi list.
- `README.md`, `LEGAL.md`, `LICENSE` and `THIRD_PARTY_NOTICES.md`.
- `PROJECT_CODE.md`, the list of the code of the project.
- The patches, `patches/*.patch`.
- The files of Zakuro and 3dsrecomp that the patches add or change, in their
  final form, in `source/`.
- Two build scripts, `tools/env.sh` and `tools/licenses.py`.

`.gitignore` leaves out everything else, and it leaves out game dumps and the
files of the game wherever they are put. The launcher is Zakuro, built with
these patches, with the licenses of the code that it uses.

None of these files contain code, data, assets, text, shaders, keys or
firmware from either game or from the console. They contain no decompiled or
recompiled game code. They hold only what the patches need to find their
place in the games:

- Addresses in the code of the games. These tell 3dsrecomp where functions
  start (the Awakening and Echoes sections of `hints.txt`, in the 3dsrecomp
  patches and in `source/3dsrecomp/`). For Awakening, they also tell where
  its built-in tweaks (`enhancements.txt`) change the game.
- Names. These are the title IDs of the games and the product code of
  Echoes. For Awakening, they also include the names of two of its sounds
  (`SE_SYS_SELECT1` and `SE_SYS_CANCEL1`) and the path of its sound archive.
  The launcher reads these sounds from the sound archive of your copy when
  the game starts, and keeps them in memory only.
- Words. These are the short words that Awakening paints on its phase,
  mission and result banners and on its inventory panels, in its five
  languages. They also include the chapter and place names that the title
  pictures of Awakening spell differently from its text files, and the words
  of its title screen and main menu (`hdtext/data.rs`). The HD text mod draws
  them again in an open font, over pictures that it reads from your copy.
- What Awakening draws. These are the format, the size and the position of
  the textures that tell Zakuro which screen shows, and the rectangles of the
  panels and the text that the project draws again. They also include the
  outline of the name panel on the world map, and the color rule for the dark
  area around the icon of a place. No pixels are stored. The launcher reads
  them from the screen of your running game.

The features that use the words and the screens of Awakening stay off for
Echoes.

The code that changes what a game does belongs to the project. The 16:9,
Smooth map sprites and Faster battles tweaks of Awakening are ARM
instructions written for the project. Zakuro keeps what a tweak overwrites in
memory while the game runs, never in a file.

## You supply your own copy

You need your own decrypted dump of the cartridge of the game. If you want the
DLC, you also need your own dump of it. How you make the dumps is outside this
project. The project has no decryption and no keys. Zakuro and 3dsrecomp
refuse a dump that is still encrypted. They read a dump that is flagged as
encrypted only when its contents are in the clear already.

## What is made from the game stays on your computer

The launcher makes these files on your computer from your copy. They contain
the code or the data of the game, changed or not. Do not share or upload them:

- The code of the game converted to native code, a library in
  `%APPDATA%\3dsrecomp\`, with the C code that it is built from in
  `%LOCALAPPDATA%\3dsrecomp\`.
- The folder of Zakuro, `%APPDATA%\zakuro`, with your saves, states, settings
  and mods.

## Licenses and trademarks

The files of the project are under the MIT license in `LICENSE`. The changes
that the patches make to Zakuro and 3dsrecomp are under the same license.
These changes keep the MIT notice of fearkov (`THIRD_PARTY_NOTICES.md`). The
files in `source/` hold those changes together with the code of fearkov around
them, under the same notices. The license covers no part of either game, and
nothing made from them.

The HD text mod draws with an open font under the SIL Open Font License. Its
notice is in `THIRD_PARTY_NOTICES.md`. The launcher lists the licenses of the
crates that it is built from in `THIRD_PARTY_LICENSES.txt`. The Rust
toolchain in `tools/rust/` is a download under its own licenses.

Nintendo, Nintendo 3DS and Fire Emblem are trademarks of Nintendo.
*Fire Emblem Echoes: Shadows of Valentia* and *Fire Emblem: Awakening* are
© Nintendo / Intelligent Systems. Other names are trademarks of their owners.
