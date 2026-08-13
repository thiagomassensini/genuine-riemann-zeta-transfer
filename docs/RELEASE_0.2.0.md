# Genuine Zeta Transfer v0.2.0

## Corrected dependency chain

This release pins:

- Genuine Zero Uniform Atlas Energy `v0.4.0`, commit
  `08b40a81e0adaed7c756e90b1817c01dbc5eb292`;
- CPFormal `v0.62.0`, commit
  `537028681ae6a775c083a1e2fb6e67db24697b82`;
- Lean and Mathlib `v4.32.0`.

The native public predicate is literal camera closure. Quadratic equilibrium
and the Green diagnostic channel remain separate facts.

## One zero throughout the strip

The theorem `nativeGenuineZetaZeroIdentity_on_genuineCriticalStrip` proves,
for every `s` in the open strip,

```math
\mathrm{NativeCameraZero}_3(s)
\iff G(s)=0
\iff \zeta(s)=0.
```

No condition `Re(s) = 1/2` is included in any of these zero tests.

## Off-equilibrium Green signature

The theorem
`riemannZetaZero_offEquilibrium_telescopes_boundary_and_exposes_tiltedCenter`
states that if a zeta zero in the strip is presented with `Re(s) ≠ 1/2`, then

```math
\mathcal B_M(s)\longrightarrow0,
```

```math
\mathcal C_{p,M}(s)\ne0\qquad\text{for every }M>0,
```

and

```math
\mathcal F_{p,M}(s)\not\longrightarrow0.
```

The proof rewrites by the literal identity `G(s) = ζ(s)` and invokes the
already-checked Genuine theorem. It does not assert that such a zero exists,
does not create a second zero class, and does not use Green closure as part of
the zero definition.

## Audit

- 5 public theorem dependency reports;
- 4 claims marked `KERNEL_CHECKED`;
- no local `sorry`, `admit`, `axiom`, or `unsafe` declaration;
- foundational allowlist restricted to `propext`, `Classical.choice`, and
  `Quot.sound`;
- synchronized exact source locks, citation metadata, Zenodo metadata, and
  GitHub-friendly Markdown.
