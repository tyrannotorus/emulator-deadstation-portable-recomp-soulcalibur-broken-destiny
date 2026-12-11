# Soulcalibur: Broken Destiny recomp module

Soulcalibur: Broken Destiny (PSP) for the TrimUI Brick and the Anbernic H700 handhelds, as a recomp module for Deadstation
Portable (1.4.1 or newer): the game's code translated ahead of time to C and compiled for them, with no emulation at run time.
The RG28XX, whose screen is mounted portrait, is not supported.

- 60 fps fights at the PSP's speed
- 4:3 at the screen's own resolution (1024x768 on the Brick, 640x480 on H700 handhelds): more of each stage, with the HUD and
  menus laid out for it
- Fight GUI toggle and Unlock Everything, in Deadstation Portable's Options

<img width="1024" height="768" alt="sc_20261109_081333" src="https://github.com/user-attachments/assets/ae690abb-6122-46ab-943e-d41fc323392b" />
<img width="1024" height="768" alt="sc_20261109_081431" src="https://github.com/user-attachments/assets/2f9ee00e-48c8-4c4e-b7a0-8a7161dcbedb" />

---

## AI Slop Section

Built with the Deadstation Portable recomp SDK (`sdk/`, a submodule).

    git submodule update --init --recursive
    sdk/tools/prepare-game.sh "Soulcalibur - Broken Destiny.chd" WORK   # the game's code to C (WORK outside the repository)
    TG5040_ROOT=... tools/build.sh WORK                                 # the module (the Brick and the H700 handhelds)
    TG5040_ROOT=... tools/package.sh                                    # the release archive and its store entry

- `module.cfg`: the manifest (disc, game image hash, settings, controls). `store.json`: the Recomp Store's page.
- `src/module.c`: what the module changes in the game (logic at 60, the 4:3 layout of HUD and menus, OPTIONS without INSTALL,
  Unlock Everything) and its settings.
- `tools/patch-gen.py`: puts the module's calls into the translated C, each at an instruction named by its exact text.

GPL-3.0-or-later.
