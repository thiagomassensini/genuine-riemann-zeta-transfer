# Identity Route

## 1. Equality on the convergence half-plane

Upstream theorem `genuineDirichlet_eq_riemannZeta` identifies the original
Genuine Dirichlet series with Mathlib's `riemannZeta` when `Re(s) > 1`.

The regularized camera chart is

```math
\mathcal R_p(s)=A'_p(s)\,\zeta_1(s),
```

where the divided camera factor removes the common singularity at `s = 1`.
Away from that removable point, Lean proves

```math
\mathcal R_p(s)=A_p(s)\,\zeta(s).
```

## 2. Analytic continuation by identity

The bracketed Genuine chart and the regularized zeta chart are analytic on the
same connected bracket half-plane. Their equality on `Re(s) > 1` is extended
by the identity theorem in
`bracketedDirichletChart_eq_riemannCpChart`.

This is the correct use of analytic identity: agreement of values on a
nonempty open subset determines the continuation. Merely sharing a zero set
would not determine a function.

## 3. Nonvanishing normalization

The Genuine quotient supplies

```math
\mathcal B_3(s)=A_3(s)\,G(s).
```

The local wrapper `cameraThreeNormalization_ne_zero` exposes the upstream
proof

```math
A_3(s)\ne0,
\qquad 0<\mathrm{Re}(s)<1.
```

Cancelling that factor yields `genuine_eq_riemannZeta`.

## 4. Common zero predicate

The theorem `genuine_zero_iff_riemannZeta_zero` is an exact biconditional. Its
two projections are exported separately because the direction needed for RH
is easy to reverse accidentally:

- `riemannZeta_zero_of_genuine_zero` maps a Genuine zero to a zeta zero;
- `genuine_zero_of_riemannZeta_zero` maps a zeta zero to a Genuine zero.

To prove RH from Genuine confinement, the second direction is the one
consumed: start with an arbitrary nontrivial zeta zero, transport it to the
Genuine continuation, and then apply confinement.

## 5. Argument-principle scope

No argument-principle theorem is required for the pointwise zero transfer.
Literal equality already preserves values, local germs, derivatives, zero
multiplicities, and any argument-principle count on contours where those
objects are defined. An argument-principle layer may be useful for a later
counting theorem, but it would not supply the missing confinement implication.
