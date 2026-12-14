# Stronghold: Kingdom Simulator — Decompilation

A decompilation of *Stronghold: Kingdom Simulator*, the 1993 Dungeons & Dragons kingdom simulator for MS-DOS (SSI / Stormfront Studios): the original game program reconstructed in C and verified function by function against the original binary, so the rebuilt game plays exactly like the 1993 original.

## How to play

You don't need to build anything. Ready-to-play packages are in the **D&D Stronghold Release (MSDOS rebuild)** (v1.0) on this repository's [Releases page](../../releases). The project has four versions of the game; this repository and its releases carry the two MSDOS versions (A and B), and the two Port versions (C and D) live in the Port repository:

- **A — MSDOS 1:1** (`Stronghold_1to1_MSDOS.zip`) — the faithful MSDOS version: the original game exactly as it was; only bugs introduced by the decompilation itself are fixed.
- **B — MSDOS with original game bugfixes** (`Stronghold_BugFixed_MSDOS.zip`) — the MSDOS version, plus a fix for one bug in the original game (see "The two versions" below).
- **C — Port 1:1** — *in development*: a native Windows/Linux port of the 1:1 version, no DOSBox. No download yet. Developed in the [Port repository](https://github.com/Romans8Shaman/Dungeons-and-Dragons-Stronghold-Kingdom-Simulator-Decompilation-Port).
- **D — Port with original game bugfixes** — *in development*: a native Windows/Linux port of the bugfix version. No download yet. Developed in the [Port repository](https://github.com/Romans8Shaman/Dungeons-and-Dragons-Stronghold-Kingdom-Simulator-Decompilation-Port).

The MSDOS versions (A and B) are ready to download now. To play:

1. Download one of the two MSDOS zips and unzip it anywhere on your PC.
2. Open the unzipped `Stronghold` folder.
3. Double-click **Play Stronghold.bat** — the game starts. Nothing needs to be installed.
4. At the first prompt, just press Enter to accept the saved setup.

Why a .bat? The game is a 1993 DOS program, and modern Windows can't run DOS programs directly. The .bat starts the bundled DOSBox (DOSBox.exe, with the preconfigured dosbox.conf), and DOSBox runs the game itself (`STRONG\STRONG.EXE`). When you quit the game, DOSBox closes with it.

Good to know:

- The game is played almost entirely with the mouse: click buttons and menus to give orders. The keyboard is used for typing names and the occasional prompt (Enter confirms, Esc backs out).
- Alt+Enter switches DOSBox between windowed and fullscreen. Ctrl+F10 releases the mouse, and Ctrl+F9 closes DOSBox.
- Saved games and high scores live in `STRONG\STRONG.SAV\` inside the unzipped folder, so keep the folder somewhere writable — and unzip it first rather than playing from inside the zip.

### The two versions

The only difference between the packages is one bug in the original 1993 game. The game keeps its units in a table of 80 slots and was meant to reuse a dead unit's slot, but the reuse check tests the wrong flag, so slots are never recycled: once 80 units have been created in a session, creating the next one is fatal and the game exits. The 1:1 version keeps this behaviour exactly as shipped; the bugfix version tests the right flag, so dead units' slots are reused as intended. This branch (original-bug-fixes) is the bugfix version; the 1:1 version is on the `master` branch, and the fix is recorded in `BUGFIXES.md`.

## For developers

- `START_HERE.md` — project overview, the rebuild pipeline, and where things live.
- `PROGRESS.md` — the full decompilation record.
- `CHANGES.md` — every deviation from a strict 1:1 rebuild, with its reason.
- `BUGFIXES.md` — the original game's bug, its evidence, and the fix carried by this branch.
