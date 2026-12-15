# Orbital Laser — Starling 0.9.2 Native Build

This repository builds a **native Starling 0.9.2** package for Orbital Laser, targeting Android ARM64.

The original Orbital Laser mod and its mod API were created by **Stink-O**. **BRONX-BR01** published the Starling/Horizon Android test build and the reference `orbital-laser-0.5.13.hmod` package used by this project to verify the original release. This repository is an independent native compatibility/build integration; it is not the original mod or an official BRONX-BR01 release.

## Which file should I install?

- **For Starling 0.9.2:** use the generated native `orbital.hnmod` from this repository's successful **Starling 0.9.2 compatibility build** workflow. The download is provided as a GitHub Actions artifact.
- **Original BRONX-BR01 reference file:** [Download `orbital-laser-0.5.13.hmod`](https://github.com/BRONX-BR01/starling/releases/download/orbital-dev8/orbital-laser-0.5.13.hmod). This is the original Horizon/WebAssembly `.hmod` package, **not** the native `.hnmod` build for Starling 0.9.2. Do not put this reference file in `sunrise-native-mods/`.

## Build status

The GitHub Actions workflow **Starling 0.9.2 compatibility build** assembles `orbital.hnmod` and runs Starling's own `hnmod_compat.sh` ARM64 compile check. Download the `orbital-laser-starling-0.9.2-arm64` artifact from a successful workflow run.

A green check means the native code compiled against the pinned Starling source. It is not a substitute for an in-game test on a physical phone. Do not install an artifact from a failed workflow.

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

- **Stink-O** — original Orbital Laser mod, mod API, and upstream native implementation. Source: [Stink-O/orbital-laser](https://github.com/Stink-O/orbital-laser). Licensed under MIT.
- **BRONX-BR01** — Starling/Horizon Android test build and publisher of the reference `orbital-laser-0.5.13.hmod` package. Source/release: [BRONX-BR01/starling — orbital-dev8](https://github.com/BRONX-BR01/starling/releases/tag/orbital-dev8).
- **JamesJohnJoe** — this repository's Starling 0.9.2 native build and compatibility-workflow integration.

See [CREDITS.md](CREDITS.md) and [UPSTREAM.md](UPSTREAM.md) for the attribution and source pins.
