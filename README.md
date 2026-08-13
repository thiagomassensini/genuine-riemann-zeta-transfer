# Genuine--Zeta RH Transfer

Lean 4 formalization of the exact analytic identification between the
canonical Genuine continuation and Mathlib's Riemann zeta function, together
with the precise logical transfer from Genuine zero confinement to Mathlib's
official `RiemannHypothesis`.

## The construction starts before primes and before zeta

The upstream carry geometry begins with an ordinary finite positional base
`b > 1`. At positive depth `k`, the carry mass is

```math
\mu_b(k)=b^{-k}.
```

If `b^(-k sigma)` is used as an amplitude, its quadratic energy agrees with
that mass exactly when

```math
\left(b^{-k\sigma}\right)^2=b^{-k}
\quad\Longleftrightarrow\quad
\sigma=\frac12.
```

This theorem is already kernel-checked for every base `b > 1`, every positive
depth, and every real rotation angle. It has no primality assumption, complex
function, functional equation, or operator in its statement. The order is

```text
finite positional states
  -> carry mass
  -> quadratic amplitude
  -> unique exponent 1/2
  -> real camera and boundary operator
  -> Genuine continuation
  -> Riemann zeta identification
```

Prime indices enter later as analytic cameras. They do not select the
quadratic exponent.

## The identity-theorem route

The imported analytic development proves the following chain.

First, the regularized camera chart agrees with its zeta expression on the
open half-plane of absolute convergence:

```math
\mathcal R_p(s)=A_p(s)\,\zeta(s),
\qquad \mathrm{Re}(s)>1.
```

Both sides are analytic on the connected bracket domain. The identity theorem
extends their equality there. Independently, the bracketed chart factors as

```math
\mathcal B_p(s)=A_p(s)\,G(s),
```

where `G` is the canonical Genuine continuation. On the open critical strip,
Lean proves

```math
A_3(s)\ne0.
```

Cancellation therefore gives the stronger normalized statement

```math
\boxed{G(s)=\zeta(s)},
\qquad 0<\mathrm{Re}(s)<1.
```

The local theorem `genuine_zero_iff_riemannZeta_zero` packages its immediate
consequence:

```math
\boxed{G(s)=0\quad\Longleftrightarrow\quad\zeta(s)=0}.
```

The older C2 notation writes an unnormalized numerator as
`F(s) = c_0(s) zeta(s)` and separately proves that `c_0` is nonzero on the
relevant right half-plane. The current Genuine API has already completed the
analytic continuation and legitimate cancellation, so this repository uses
the exact equality rather than reintroducing another normalization layer.

Equality is established from agreement on an open set and analytic
continuation. Equality of zero sets alone would not imply equality of
functions. The argument principle is not needed for this pointwise transfer;
once the functions are literally equal, their local zero data agree
automatically.

## Exact endpoint at Mathlib RH

Define Genuine zero confinement by

```math
\forall s,
\quad
0<\mathrm{Re}(s)<1
\ \land\ G(s)=0
\quad\Longrightarrow\quad
\mathrm{Re}(s)=\frac12.
```

Lean proves the bidirectional theorem

```math
\boxed{
\mathrm{GenuineZeroConfinement}
\quad\Longleftrightarrow\quad
\mathrm{RiemannHypothesis}.
}
```

The forward proof transports a zeta zero to a Genuine zero by the exact
identity. Mathlib's nonvanishing theorem on `Re(s) >= 1` and the functional
equation discharge the exterior half-plane and identify the excluded trivial
zeros. The reverse proof is immediate from the common zero predicate.

The carry-first spelling is also exact:

```math
\boxed{
\bigl(\text{every Genuine zero annihilates its transverse camera-three tilt}\bigr)
\quad\Longleftrightarrow\quad
\mathrm{RiemannHypothesis}.
}
```

## Current status

This repository closes the analytic identity, both directions of zero
transfer, the reduction to Mathlib RH, and the equivalence with the native
tilt formulation.

It does **not** currently construct an unconditional term of
`GenuineZerosAnnihilateCarryTilt 3 2`. The imported upstream audit identifies
that statement as equivalent to strong off-critical nonvanishing. Therefore
this repository does not claim an unconditional proof of RH. Its final
one-way theorem is deliberately typed as

```lean
theorem riemannHypothesis_of_genuineZerosAnnihilateCarryTilt
    (hTilt : GenuineZerosAnnihilateCarryTilt 3 2) :
    RiemannHypothesis
```

Here the native operator has no off-shell coordinate: it already lives at
`sigma = 1/2`. The tilt belongs to the Genuine continuation and measures its
transverse displacement from that native shell. This visible premise is the
single remaining mathematical obligation. It may not be replaced by a
certificate or structure whose field already assumes the same scalar
Genuine-zero-to-Genuine-tilt implication.

See [the identity route](docs/IDENTITY_ROUTE.md), [the theorem
map](docs/THEOREM_MAP.md), [the scope and frontier](docs/SCOPE_AND_FRONTIER.md),
and [the exact source lock](docs/SOURCE_PROVENANCE.md).

## Reproducible build and audit

The project pins Lean and Mathlib `v4.32.0`, the Genuine repository at an exact
commit, and its transitive `CPFormal` source at an exact commit.

```bash
lake exe cache get
lake build --wfail GenuineZetaRHTransfer
lake build --wfail GenuineZetaRHTransfer.Audit
./scripts/audit.sh
```

The audit rejects local `sorry`, `admit`, `axiom`, and `unsafe` declarations,
cross-checks the theorem and claim registries, validates GitHub Markdown, and
checks the kernel dependency reports against a small foundational allowlist.

## License and citation

The local transfer formalization is released under the MIT License. Citation
and planned Zenodo metadata are provided in [`CITATION.cff`](CITATION.cff) and
[`.zenodo.json`](.zenodo.json).
