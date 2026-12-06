<!-- SPDX-FileCopyrightText: 2026 Phosphor Works Team -->
<!-- SPDX-License-Identifier: CC0-1.0 -->

# Changelog

This file records each release of phosphor-shader-packs, the shader packs and animation curves that the suite
shares. Up to 0.1.0, the repository was phosphor-surface-packs and held the surface packs only.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). The versions follow
[Semantic Versioning](https://semver.org/spec/v2.0.0.html), as the phosphor-works conventions say.

## [Unreleased]

### Added

- The animation uniform contract declares `iLegSeed`, a random value in [0, 1) that the host draws again for each
  leg. It is a `float` at offset 664 of the UBO, in the pad after `iIsReversed`. A pack that offsets a hash by it gets
  a new pattern on each play and a stable pattern during the play. A leg that continues the visible motion of the
  leg before it, such as a retarget, keeps that leg's value. A host that does not set the value gives 0.
  ([workspace#115](https://github.com/phosphor-works/workspace/issues/115))
- The pointer uniform contract gives each press and each release a seed: a random value in [0, 1) in
  `uPointerFlags.z` (the last press) and `uPointerFlags.w` (the last release), read through `pointerPressSeed()` and
  `pointerReleaseSeed()`. The host draws it once for each event, by the rule of `iLegSeed`. Burst and Sparks offset
  the hash of their click spray by it, so two clicks at the same pixel no longer throw the same spray.
- The animation, overlay and pointer packs and the animation curves, from PlasmaZones. They install to
  `share/phosphor-works/shaders/animations`, `shaders/overlays`, `shaders/pointer` and `curves`, as before.
- A `PhosphorShaderPacks` CMake package, installed with the packs. An application that uses the packaged packs
  finds it with `find_package(PhosphorShaderPacks)`, which sets the folder of each installed family.

### Changed

- The repository is phosphor-shader-packs. The surface packs moved from `packs/` to `packs/surface/`.
- `cmake/PhosphorSurfacePacks.cmake` is `cmake/PhosphorShaderPacks.cmake`, and `phosphor_install_surface_packs()` is
  `phosphor_install_shader_packs([FAMILY...])`. `PHOSPHOR_SURFACE_PACKS_DIR` names `packs/surface/`.

### Fixed

- WindTrail fades its ribbon out when the pointer slows down to a stop. Before, the ribbon went out in one frame,
  because the hand slows down below the activation speed before it stops. The new `pointerHeldActivationGate()` of
  the pointer library keeps the activation gate open while the trail still has a sample that the pointer laid down
  above the activation speed. ([PlasmaZones#1445](https://github.com/phosphor-works/PlasmaZones/issues/1445))
- Arc, Charge, Comet, Echo, Filament, Phosphor Trail, Prism and Sparks use the same held gate. With an activation
  speed above 0, their trail ages out after a slow stop. Before, it went out in one frame. The `activationSpeed`
  description of each one says that a stroke must reach the speed before the pack draws.
  ([PlasmaZones#1445](https://github.com/phosphor-works/PlasmaZones/issues/1445))

## [0.1.0] - 2026-11-26

The first release. It holds the surface shader packs that the suite ships, in `packs/`. The tag `v0.1.0` is commit `572e2240`, which PlasmaZones and Lambent pin.

[Unreleased]: https://github.com/phosphor-works/phosphor-shader-packs/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/phosphor-works/phosphor-shader-packs/releases/tag/v0.1.0
