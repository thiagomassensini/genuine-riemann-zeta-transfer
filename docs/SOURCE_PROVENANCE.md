# Source Provenance

## Local project

- package: `GenuineZetaRHTransfer`
- Lean toolchain: `v4.32.0`
- local release line: `0.1.0`

## Direct dependency

- repository: `thiagomassensini/genuine-zero-uniform-atlas-energy`
- commit: `417dcae7bbd188a76fc065c043f24ef533062bf9`

The direct dependency fixes the native quadratic geometry, finite-chart
identity, common native/Genuine zero theorem, atlas budget, and tilted-center
factorization used as conceptual provenance.

## Transitive analytic dependency

- repository: `thiagomassensini/primos`
- package: `CPFormal`
- commit: `0c64a8366ded96a3242cbe0888c55144442c570b`

The exact Genuine--zeta identification is supplied by
`CPFormal.Analytic.CpGenuineRiemannZetaIdentification` at this commit.

## Mathlib

- release input: `v4.32.0`
- resolved commit: `81a5d257c8e410db227a6665ed08f64fea08e997`

The manifest records every transitive dependency revision. CI checks the
three revisions above before accepting the theorem and claim registries.
