# Orbital Laser — Starling 0.9.2 Compatibility Port

This repository contains an independent **native Starling 0.9.2** compatibility/build integration for Orbital Laser, targeting Android ARM64.

**Attribution is split by contribution:** **Stink-O** created the original Orbital Laser mod and its mod API; **BRONX-BR01** made the Starling/Horizon Android test build and published the Android reference `orbital-laser-0.5.13.hmod`; **JamesJohnJoe** maintains this repository's Starling 0.9.2 native packaging and compatibility workflow. This project is not the original mod and is not an official BRONX-BR01 release.

## Which file should I install?

- **For Starling 0.9.2:** use the generated native `orbital.hnmod` from this repository's successful **Starling 0.9.2 compatibility build** workflow. The download is provided as a GitHub Actions artifact.
- **BRONX-BR01 original reference file:** [Download the copy archived in this repository](assets/reference/orbital-laser-0.5.13.hmod), or [download it from BRONX-BR01's release](https://github.com/BRONX-BR01/starling/releases/download/orbital-dev8/orbital-laser-0.5.13.hmod). SHA-256: `c2798798817924fdcabc2fcaed182e088bad6c68098bd6806ea8c7d3f066977a`. This is the original Horizon/WebAssembly `.hmod` package, **not** the native `.hnmod` build for Starling 0.9.2. It is archived for reference and attribution only; do not put it in `sunrise-native-mods/`.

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

- **Stink-O** — creator of the original Orbital Laser mod, its mod API, and the upstream native implementation. Source: [Stink-O/orbital-laser](https://github.com/Stink-O/orbital-laser). Licensed under MIT.
- **BRONX-BR01** — creator/publisher of the Starling/Horizon Android test build (`orbital-dev8`) and publisher of the reference `orbital-laser-0.5.13.hmod` release asset. The original Orbital Laser code remains credited to Stink-O. Source: [BRONX-BR01/starling — orbital-dev8](https://github.com/BRONX-BR01/starling/releases/tag/orbital-dev8).
- **JamesJohnJoe** — maintainer of this independent repository, its Starling 0.9.2 native packaging, and compatibility-workflow integration.

The archived `.hmod` is the BRONX-BR01 release asset, preserved byte-for-byte. See [CREDITS.md](CREDITS.md) and [UPSTREAM.md](UPSTREAM.md) for full attribution and source pins.
