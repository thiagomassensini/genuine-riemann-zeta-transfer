# Genuine--Zeta Identity Route

## 1. Equality on the convergence half-plane

The imported analytic development first identifies the Genuine Dirichlet
series with Mathlib's `riemannZeta` on the half-plane of absolute convergence.
The corresponding regularized camera chart has the form

```math
\mathcal R_p(s)=A_p(s)\,\zeta(s).
```

## 2. Analytic continuation

The bracketed Genuine chart and the regularized zeta chart are analytic on the
same connected domain. Their equality on a nonempty open subset is promoted
across that domain by the identity theorem.

This is equality of functions obtained from analytic continuation, not an
inference from coincident zero sets.

## 3. Nonvanishing normalization

The Genuine quotient also supplies

```math
\mathcal B_p(s)=A_p(s)\,G(s).
```

The camera factor is nonzero on the open critical strip. Cancelling it yields
the imported theorem

```math
G(s)=\zeta(s),
\qquad 0<\mathrm{Re}(s)<1.
```

Combining this literal equality with the corrected native-camera crosswalk
gives, throughout the same strip,

```math
\mathrm{NativeCameraZero}_3(s)
\iff G(s)=0
\iff \zeta(s)=0.
```

## 4. Native specialization

Every native parameter satisfies

```math
s(t)=\frac12+it
```

and belongs to the open strip. Substitution therefore gives

```math
G\left(\frac12+it\right)=0
\quad\Longleftrightarrow\quad
\zeta\left(\frac12+it\right)=0.
```

Composing this with the imported native/Genuine zero identity proves the local
theorem `nativeZero_iff_riemannZetaZero`.

## 5. Green signature without changing the zero

The imported energy theorem treats a presented Genuine zero away from
equilibrium. Its boundary still telescopes, its positive-cutoff tilted centers
are nonzero, and its total coupled Green flux cannot close. Rewriting the
literal equality `G(s) = ζ(s)` transports this exact conjunction to a
presented Mathlib-zeta zero. No Green condition is added to the zero predicate.

## 6. No counting detour

The argument principle is unnecessary for this pointwise capstone. Literal
equality already preserves values, zero predicates, local germs,
multiplicities, and any contour count on which those objects are defined.
