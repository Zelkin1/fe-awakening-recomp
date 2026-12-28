# Fire Emblem Echoes: Shadows of Valentia Recompilation

This project runs *Fire Emblem Echoes: Shadows of Valentia* (Nintendo 3DS)
natively on Windows and Linux. [3dsrecomp](https://github.com/fearkov/3dsrecomp)
converts the code of the game to native code before the game runs.
[Zakuro](https://github.com/fearkov/zakuro) runs that code and does the work
of the graphics, the sound and the system of the console.

The project grew out of
[the recompilation of Fire Emblem: Awakening](https://github.com/Zelkin1/fe-awakening-recomp)
by Zelkin1, and keeps its changes to Zakuro and 3dsrecomp.

The repository contains no game files. You build everything from your own
copy of the game, on your computer.

## Status

The project is at its start.

- The game boots and runs on its recompiled code. In a first test without a
  window, 99.95% of the instructions that it ran came from the recompiled
  code, and the frames took 11.7 ms in the median, under the 16.7 ms of a
  60th of a second.
- In a test without a window from a saved state of the 3D scene behind the
  title menu, at 3x on a laptop with an RTX 3050 Ti, the game ran at about 70
  console frames a second, where full speed is 60. Before the changes of
  `zakuro-0005-gpu-performance.patch`, it ran at 40 to 50. The opening anime
  cutscene ran at about 28 and runs at about 60 to 64 with
  `zakuro-0006-cutscene-performance.patch`. Battles and the map have not
  been measured yet. See Speed below.
- Nobody has played it through yet. Expect bugs.
- The features of the Awakening project that follow the screens of the game
  (the battle UI styles, the bottom screen over the top screen in battles),
  its built-in tweaks (16:9, faster battles) and its HD text mod were made
  for Awakening. They stay off for Echoes until they are made for its
  screens and its code.

## What you need

- The European release of the game (title ID `00040000001B4100`, product
  code `CTR-P-AJJP`, revision 0), dumped from your cartridge as a decrypted
  `.3ds` or `.cci` file.
- The DLC, dumped as decrypted `.cia` files. The DLC is optional.

Some decrypters put the contents of the dump in the clear but leave its
header flagged as encrypted. The launcher reads such a dump too.

## Playing

There is no release yet, so build the launcher first, as the section Building
tells. Then:

1. Run `zakuro/target/release/zakuro.exe` on Windows, or
   `zakuro/target/release/zakuro` on Linux.
2. Click Select game files and choose the `.3ds` or `.cci` file of the game.
   If you have the DLC, choose its `.cia` files under DLC in Settings, System.
3. Click Recompile. The launcher converts the code of the game. The code of
   Echoes is large, and this can take an hour or more. If your computer has
   no C compiler, the launcher offers to download one.
4. Click Play.

### Speed

Echoes reads back parts of what it draws, for the glow and other effects, and
the console waits for its GPU each time. The setting Read GPU results a frame
late, in Settings, Graphics, has the game read what the GPU drew a frame
before instead, so the GPU and the CPU work at the same time. It is on by
default. These effects can then lag one frame behind. If something looks
wrong, turn it off. Original mode turns it off too.

Zakuro also moves buffers that Echoes reuses as other buffers each frame on the
GPU, without going through the memory of the console. This gives the same
picture as before at 1x and keeps the detail at higher scales.
`ZAKURO_GPU_RESHAPE=0` turns it off, to compare.

The anime cutscenes are videos that the game decodes on the CPU of the
console, and they keep it busy all the time, so the recompiled code has to
keep up with the whole console. Zakuro runs the long blocks of the video
decoder as recompiled code even when the scheduler is due soon, where it
used to run them in its interpreter.

The keyboard, the mouse and most controllers work. The mouse acts as the
touch screen. Esc opens the menu, with the settings, the cheats and the save
states.

## Building

On Windows, you need Git, Rust and MinGW-w64 gcc, and you run the commands in
Git Bash. On Linux, you need Git, Rust, gcc or clang, `pkg-config` and the
headers of ALSA and udev (`libasound2-dev` and `libudev-dev` on Debian and
Ubuntu). The commands are the same on both systems:

```bash
git clone https://github.com/AzizMtg/fe-echoes-recomp
cd fe-echoes-recomp
git clone https://github.com/fearkov/3dsrecomp
git clone https://github.com/fearkov/zakuro
git -C 3dsrecomp checkout 9db0d8b
git -C zakuro checkout 80d78be
git -C 3dsrecomp apply ../patches/3dsrecomp-0002-awakening-hints.patch
git -C 3dsrecomp apply ../patches/3dsrecomp-0003-build-fixes.patch
git -C 3dsrecomp apply ../patches/3dsrecomp-0004-port-build-fix.patch
git -C 3dsrecomp apply ../patches/3dsrecomp-0005-dumps-flagged-encrypted.patch
git -C 3dsrecomp apply ../patches/3dsrecomp-0006-echoes-hints.patch
git -C zakuro apply ../patches/zakuro-local-changes.patch
git -C zakuro apply ../patches/zakuro-0002-dumps-flagged-encrypted.patch
git -C zakuro apply ../patches/zakuro-0003-echoes-launcher.patch
git -C zakuro apply ../patches/zakuro-0004-profiling.patch
git -C zakuro apply ../patches/zakuro-0005-gpu-performance.patch
git -C zakuro apply ../patches/zakuro-0006-cutscene-performance.patch
(cd zakuro && cargo build --release -p zakuro)
```

On Windows, run `source tools/env.sh` first. It puts the Rust toolchain in
`tools/rust` on PATH, and your MinGW gcc too when `MINGW` names its folder. It
also has Rust link with its own MinGW libraries, since programs linked with an
older MinGW, such as the gcc 13 of an old MSYS2, crash when they start.
`.gitattributes` keeps the patches as they are on checkout. A patch that Git
turns to CRLF line endings no longer applies.

You can also recompile the game and run it from the command line:

```bash
(cd 3dsrecomp && cargo build --release)
./3dsrecomp/target/release/3dsrecomp build game.3ds
./zakuro/target/release/zakuro game.3ds
```

To see where the time goes while you play, start the launcher with the game
and `--profile`. Every ten seconds, the log (`%APPDATA%\zakuro\zakuro.log`)
then tells the frame rate, the console frames, the draws, the time the GPU
work took, the share of interpreted code, and the hottest code of the game:

```bash
./zakuro/target/release/zakuro game.3ds --profile
```

The headless runner of Zakuro reports the same every so many frames with
`ZAKURO_REPORT_EVERY`, and the hottest code with `ZAKURO_PROFILE=1`.
`ZAKURO_LATE_READS=1` turns on the late reads there, and `ZAKURO_PRESENT=direct`
keeps the screens on the GPU, as the launcher does:

```bash
(cd zakuro && ZAKURO_FIND_RECOMPILED=1 ZAKURO_RASTERIZER=hardware ZAKURO_REPORT_EVERY=600 ZAKURO_PROFILE=1 cargo run --release -p zakuro-core --example boot -- ../game.3ds 6000)
```

The folder `source/` holds the files that the patches add or change, in their
final form. They are at the same paths as in Zakuro and 3dsrecomp, so you can
read the changes without the patches. [`PROJECT_CODE.md`](PROJECT_CODE.md)
lists the files that the project adds. For each file of Zakuro and 3dsrecomp
that the project changes, it lists the functions and the types that the
project adds, changes or removes.

If you give a copy of the launcher to other people, the copy must include the
licenses of the code that it is built from. `tools/licenses.py` collects them.
On Linux, the platform is `x86_64-unknown-linux-gnu`:

```bash
(cd zakuro && cargo metadata --format-version 1 --filter-platform x86_64-pc-windows-gnu > ../metadata.json)
python tools/licenses.py metadata.json THIRD_PARTY_LICENSES.txt
```

## Legal

You need your own legally obtained dump of the game. The project has no
decryption and no keys, and Zakuro and 3dsrecomp refuse a dump that is still
encrypted.

The repository and the launcher contain no code, data or assets from the
game. [`LEGAL.md`](LEGAL.md) lists what they hold about the game, such as
addresses in its code. The launcher builds its files from your copy, and they
stay on your computer. The converted code goes in `%APPDATA%\3dsrecomp` and
the mods go in `%APPDATA%\zakuro\mods` on Windows. On Linux, they go in
`~/.local/share/3dsrecomp` and `~/.local/share/zakuro/mods`. Do not share
these files. `.gitignore` keeps game dumps and the files of the game out of
the repository, wherever they are put.

The files of the project are under the MIT license ([`LICENSE`](LICENSE)).
Zakuro and 3dsrecomp keep their own licenses
([`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md)). Fire Emblem is a
trademark of Nintendo. This project is not affiliated with Nintendo or
Intelligent Systems.
