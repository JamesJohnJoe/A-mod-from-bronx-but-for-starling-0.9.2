# Orbital Laser for Starling 0.9.2

The reference package is the exact `orbital-laser-0.5.13.hmod` asset published by **BRONX-BR01** in the [orbital-dev8 Starling release](https://github.com/BRONX-BR01/starling/releases/tag/orbital-dev8). The build pipeline verifies its SHA-256 before producing the native Starling package.

A reproducible Starling 0.9.2 port/build of **Orbital Laser** for Android arm64.

This repository packages the upstream native Orbital Laser implementation as a `.hnmod` file, then checks its native mixins against the Starling 0.9.2 source. Starling imports `.hnmod` files into `sunrise-native-mods/`; the native code is compiled for the installed Starling build when the player uses Starling's Native Mods build action.

## Build status

The GitHub Actions workflow **Starling 0.9.2 compatibility build** assembles `orbital.hnmod` and runs Starling's own `hnmod_compat.sh` ARM64 compile check. Download the `orbital-laser-starling-0.9.2-arm64` artifact from a successful workflow run.

A green check means the native code compiled against the pinned Starling source. It is not a substitute for an in-game test on a physical phone. Do not treat an artifact from a failed workflow as a compatible release.

## Important version note

The linked Starling `orbital-dev8` release contained Orbital Laser 0.5.13 as a Horizon WebAssembly mod. The upstream v0.5.13 source also contains a separate native implementation, but that native implementation is still **0.5.12**. This port uses that native implementation because Starling 0.9.2 builds native `.hnmod` packages; it is not a repack of the old WebAssembly `.hmod`.

Consequently, this native port does **not** include the 0.5.13-only **Sky Breaks** laser. The upstream native version also has the Fold disabled. Multiplayer/LAN behaviour has not been tested; the upstream native version is intended for single-player.

## Install on Starling 0.9.2

1. Open the latest successful **Starling 0.9.2 compatibility build** in this repository's **Actions** tab.
2. Download the `orbital-laser-starling-0.9.2-arm64` artifact and extract `orbital.hnmod`.
3. Import/open `orbital.hnmod` in Starling. Starling places native mods in `sunrise-native-mods/`.
4. Open Starling's **Native Mods** page, enable Orbital Laser, and use **Compile**. Review the native-code trust warning before approving it.
5. Start a test world. Use `/orbital give` to get the designator; hold it and press **R** to open the laser wheel. You can also use `/orbital wheel`.

**Safety:** orbital strikes can permanently alter terrain. Test in a disposable world first. The upstream instructions recommend `/orbital terrain off` for a first test.

## Build it yourself

Requirements: Linux, Git, Python 3, Rust (edition 2024 support), Android NDK 28.2.13676358, and `cargo-ndk` 3.5.4.

```bash
git clone --branch v0.5.13 --depth 1 https://github.com/Stink-O/orbital-laser.git upstream
UPSTREAM_DIR="$PWD/upstream" bash scripts/build-package.sh
```

The script assembles the upstream native bundle, stages its item/model/texture/sound content, updates the native-mod tool pin to the Starling 0.9.2 build, and writes `dist/orbital.hnmod`.

The GitHub Actions workflow performs the additional Starling ARM64 compatibility compile. It pins Starling to commit `2354d6bb3a5d31d070ffe64a67fe27e5e7c5b2dc` (the 0.9.2 build line) and the upstream source to tag `v0.5.13`.

## Credits and licensing

Orbital Laser is by **Stink-O**. Its source is available at [Stink-O/orbital-laser](https://github.com/Stink-O/orbital-laser) and is licensed under MIT. This repository contains the Starling build/packaging integration; the workflow fetches the pinned upstream source rather than claiming authorship of the original mod. The upstream MIT license is included in the generated package.
