# Source Provenance

## Local project

- package: `GenuineZetaRHTransfer`;
- Lean toolchain: `v4.32.0`;
- local release line: `0.2.0`.

The local source adds the native-time zeta spelling, the final three-notation
capstone, the same zero identity throughout the strip, and the transported
off-equilibrium Green signature.

## Direct dependency

- repository: `thiagomassensini/genuine-zero-uniform-atlas-energy`;
- release: `v0.4.0`;
- commit: `08b40a81e0adaed7c756e90b1817c01dbc5eb292`.

The direct dependency supplies the quadratic carry shell, native parameter,
finite native/Genuine chart identity, common native/Genuine zero theorem,
exact vanishing atlas energy, unique optimal budget, tilted-center separation,
and upstream capstone.

## Transitive analytic dependency

- repository: `thiagomassensini/primos`;
- package: `CPFormal`;
- release: `v0.62.0`;
- commit: `537028681ae6a775c083a1e2fb6e67db24697b82`.

`CPFormal.Analytic.CpGenuineRiemannZetaIdentification` supplies the exact
Genuine--zeta identity used by the local capstone.

## Green foundation

- repository: `thiagomassensini/green-frame-theorem`;
- commit: `cd2d838bee67ad23f869a02f8ed9f0a0feb926fa`;
- release: `v2.1.0`.

The wider theory uses this repository for the Green frame and Poisson
external--bulk reconstruction. The present transfer does not restate that
generic machinery or introduce a replacement for it; it consumes the concrete
tilted-center result already consolidated by the direct dependency.

## Mathlib

- release input: `v4.32.0`;
- resolved commit: `81a5d257c8e410db227a6665ed08f64fea08e997`.

The manifest records every transitive dependency revision. CI checks the
direct Genuine source, `CPFormal`, and Mathlib revisions before accepting the
local theorem and claim registries.
