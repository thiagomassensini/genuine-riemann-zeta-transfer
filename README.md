# Native--Genuine--Zeta Zero Identity and Uniform Atlas Energy

Lean 4 capstone for one positional geometry, one zero predicate, and one
structural uniform atlas-energy budget.

This repository introduces no new zero notion, confinement predicate, bridge
structure, or spectral hypothesis. It imports the kernel-checked native
geometry and budget, imports the exact Genuine--Riemann-zeta identity, and
places those results in one final statement.

## The geometry exists before any zero

For every finite positional base `b > 1` and positive depth `k`, inverse carry
mass is

```math
\mu_b(k)=b^{-k}.
```

The imported quadratic-rigidity theorem proves, for every real rotation
angle,

```math
\left(b^{-k\sigma}\right)^2=b^{-k}
\quad\Longleftrightarrow\quad
\sigma=\frac12.
```

No prime, special function, complex coordinate, or zero appears in that
statement. The native parameter therefore has only phase time free:

```math
s(t)=\frac12+it.
```

The order of construction is

```text
finite positional states
  -> inverse carry mass
  -> quadratic amplitude
  -> unique exponent 1/2
  -> native real camera
  -> Genuine notation
  -> Riemann-zeta notation
```

## The imported native capstone

`NativeGeometry.lean` proves, for every real `time`,

```math
\mathrm{NativeZero}(t)
\quad\Longleftrightarrow\quad
G\left(\frac12+it\right)=0.
```

`Budget.lean` independently proves

```math
\exists!\,C\in\mathbb R,\qquad
\mathrm{IsOptimalAtlasEnergyBudget}(t,C),
```

and characterizes that unique number exactly:

```math
\mathrm{IsOptimalAtlasEnergyBudget}(t,C)
\quad\Longleftrightarrow\quad
C=0.
```

Consequently `Capstone.lean` combines the already-proved facts as

```math
\left[
  \mathrm{NativeZero}(t)
  \Longleftrightarrow
  G\left(\frac12+it\right)=0
\right]
\quad\land\quad
\left[
  \exists!\,C,
  \mathrm{IsOptimalAtlasEnergyBudget}(t,C)
\right].
```

The zero does not create or improve the budget. It inherits a budget that was
already fixed by the positional geometry.

## Literal Genuine--zeta identity

The imported analytic development proves equality first on the convergence
half-plane and promotes it across the connected analytic domain by the
identity theorem. The camera normalization is nonzero on the open critical
strip, so cancellation yields

```math
G(s)=\zeta(s),
\qquad 0<\mathrm{Re}(s)<1.
```

In particular, at every native parameter,

```math
G\left(\frac12+it\right)=0
\quad\Longleftrightarrow\quad
\zeta\left(\frac12+it\right)=0.
```

The real native camera, Genuine notation, and complex zeta notation are three
presentations of the same vanishing computation at native phase time.

The identity is not restricted to the native parametrization. For every `s`
in the open strip, Lean now records

```math
\mathrm{NativeCameraZero}_3(s)
\iff G(s)=0
\iff \zeta(s)=0.
```

No condition `Re(s) = 1/2` occurs in these zero predicates.

## Final kernel-checked statement

The public capstone is

```lean
theorem nativeGenuineZetaZeroIdentity_with_uniqueUniformAtlasEnergyBudget
    (time : ℝ) :
    ((IsNativeCarryRealOperatorZero
          3 ((1 : ℝ) / 2) time ↔
        genuineContinuation (nativeParameter time) = 0) ∧
      (genuineContinuation (nativeParameter time) = 0 ↔
        riemannZeta (nativeParameter time) = 0)) ∧
    ∃! C : ℝ, IsOptimalAtlasEnergyBudget time C
```

Its proof only composes the imported native capstone with the imported exact
Genuine--zeta identity.

The companion theorem

```lean
theorem riemannZetaZero_hasUniqueUniformAtlasEnergyBudget
    (time : ℝ)
    (_hzero : riemannZeta (nativeParameter time) = 0) :
    ∃! C : ℝ, IsOptimalAtlasEnergyBudget time C
```

does not use `_hzero`. This is deliberate and machine-checked: a zeta zero on
the native line inherits the structural budget; it does not cause it.

## Off-equilibrium Green signature

The public theorem
`riemannZetaZero_offEquilibrium_telescopes_boundary_and_exposes_tiltedCenter`
is conditional on a presented zeta zero `s` in the strip with
`Re(s) ≠ 1/2`. It proves

```math
\mathcal B_M(s)\longrightarrow0,
\qquad
\mathcal C_{p,M}(s)\ne0\quad(M>0),
\qquad
\mathcal F_{p,M}(s)\not\longrightarrow0.
```

Thus zeta vanishing remains zeta vanishing. The legs telescope, while the
surviving Green center exposes the transverse tilt and prevents closure of the
additional total-flux channel. The theorem neither asserts existence of an
off-equilibrium zero nor inserts Green closure into the meaning of zero.

## Exact reading

The capstone does not assert that every `time` is a zero. For each chosen
`time`, the three zero tests simply give the same answer. They may all be
false.

Likewise, “one zero” means one zero predicate shared by the three notations. It
does not mean that there exists a unique real time at which vanishing occurs.

`TiltedCenter.lean` is not used to construct the unique budget or redefine the
zero. It is imported only by the separate off-equilibrium signature theorem,
after the zero identity has already been established.

The local public API contains five concrete consolidation theorems listed
below.

## Source map

- [`GenuineZetaRHTransfer/Capstone.lean`](GenuineZetaRHTransfer/Capstone.lean):
  the five local consolidation theorems;
- [`docs/IDENTITY_ROUTE.md`](docs/IDENTITY_ROUTE.md): analytic identity route;
- [`docs/CAPSTONE_ARCHITECTURE.md`](docs/CAPSTONE_ARCHITECTURE.md): exact logical
  reading of the capstone;
- [`docs/THEOREM_MAP.md`](docs/THEOREM_MAP.md): public theorem map;
- [`docs/SOURCE_PROVENANCE.md`](docs/SOURCE_PROVENANCE.md): exact source locks;
- [`docs/RELEASE_0.2.0.md`](docs/RELEASE_0.2.0.md): audited release scope.

## Reproducible build and audit

The project pins Lean and Mathlib `v4.32.0`, the Genuine energy repository at
tag `v0.4.0` and exact commit, and its transitive `CPFormal` source at tag
`v0.62.0` and exact commit.

```bash
lake exe cache get
lake build --wfail GenuineZetaRHTransfer
lake build --wfail GenuineZetaRHTransfer.Audit
./scripts/audit.sh
```

The audit rejects local `sorry`, `admit`, `axiom`, and `unsafe` declarations,
cross-checks the theorem and claim registries, validates GitHub Markdown, and
checks the kernel dependency reports against the foundational allowlist.

## License and citation

The local capstone is released under the MIT License. Citation and Zenodo
metadata are provided in [`CITATION.cff`](CITATION.cff) and
[`.zenodo.json`](.zenodo.json).
