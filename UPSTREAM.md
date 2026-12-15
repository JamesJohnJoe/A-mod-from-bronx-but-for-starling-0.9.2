# Upstream and target pins

- Reference package publisher: BRONX-BR01
- Reference Starling release: https://github.com/BRONX-BR01/starling/releases/tag/orbital-dev8
- Reference asset: https://github.com/BRONX-BR01/starling/releases/download/orbital-dev8/orbital-laser-0.5.13.hmod
- Reference asset SHA-256: `c2798798817924fdcabc2fcaed182e088bad6c68098bd6806ea8c7d3f066977a`
- Archived byte-for-byte in this repository: `assets/reference/orbital-laser-0.5.13.hmod`

- Original project: https://github.com/Stink-O/orbital-laser
- Source tag: `v0.5.13`
- Tag commit: `557a22635861b145534cb0c735ec697389a5fefd`
- Source license: MIT (copyright Stink-O, 2026)
- Target Starling source: https://github.com/BRONX-BR01/starling
- Starling commit: `2354d6bb3a5d31d070ffe64a67fe27e5e7c5b2dc` (Starling 0.9.2 build line)
- Starling `horizon-mixins` revision: `5a64af938ec86b00d53d16a408aabc0038fb3e57`

## Why the native version says 0.5.12

The v0.5.13 upstream release has two implementations. The WebAssembly `.hmod` release is 0.5.13 and adds Sky Breaks. The separate native `.hnmod` source in the same tag remains 0.5.12; its own install guide documents the Fold as unavailable. The Starling build uses that native source, and the output preserves its 0.5.12 content/native feature baseline rather than falsely claiming the missing Sky Breaks feature.

The source is fetched at the immutable upstream tag during CI. The generated package includes the upstream MIT license under `assets/orbital/license.txt`.
