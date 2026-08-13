# Source Provenance

## Local project

- package: `GenuineZetaRHTransfer`;
- Lean toolchain: `v4.32.0`;
- local release line: `0.1.0`.

The local source adds only the native-time zeta spelling and the final
three-notation capstone.

## Direct dependency

- repository: `thiagomassensini/genuine-zero-uniform-atlas-energy`;
- commit: `417dcae7bbd188a76fc065c043f24ef533062bf9`.

The direct dependency supplies the quadratic carry shell, native parameter,
finite native/Genuine chart identity, common native/Genuine zero theorem,
exact vanishing atlas energy, unique optimal budget, and upstream capstone.

## Transitive analytic dependency

- repository: `thiagomassensini/primos`;
- package: `CPFormal`;
- commit: `0c64a8366ded96a3242cbe0888c55144442c570b`.

`CPFormal.Analytic.CpGenuineRiemannZetaIdentification` supplies the exact
Genuine--zeta identity used by the local capstone.

## Green foundation

- repository: `thiagomassensini/green-frame-theorem`;
- commit: `cd2d838bee67ad23f869a02f8ed9f0a0feb926fa`;
- release: `v2.1.0`.

The wider theory uses this repository for the Green frame and Poisson
external--bulk reconstruction. The present capstone does not restate that
generic machinery or introduce a replacement for it.

## Mathlib

- release input: `v4.32.0`;
- resolved commit: `81a5d257c8e410db227a6665ed08f64fea08e997`.

The manifest records every transitive dependency revision. CI checks the
direct Genuine source, `CPFormal`, and Mathlib revisions before accepting the
local theorem and claim registries.
