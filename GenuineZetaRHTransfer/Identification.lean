import GenuineZeroUniformAtlasEnergy
import CPFormal.Analytic.CpGenuineRiemannZetaIdentification

/-!
# Canonical Genuine--Riemann-zeta identification

The upstream analytic-continuation argument first identifies the regularized
camera chart with its Riemann-zeta expression on a nonempty open half-plane.
The identity theorem extends that equality across the connected analytic
domain.  A camera factor proved nonzero on the open critical strip can then be
cancelled, yielding literal equality of the normalized Genuine continuation
and Mathlib's `riemannZeta`.

This module exposes the immediate zero-locus consequence in both directions.
It does not infer equality merely from equality of zero sets.
-/

namespace GenuineZetaRHTransfer

open CPFormal.Analytic.Cp

noncomputable section

/-- The normalization/camera factor used upstream is nonzero throughout the
open critical strip. -/
theorem cameraThreeNormalization_ne_zero
    {s : ℂ} (hs : s ∈ genuineCriticalStrip) :
    cpChartFactor 3 s ≠ 0 :=
  cpChartFactor_ne_zero_on_genuineCriticalStrip 3 (by norm_num) hs

/-- Canonical equality after analytic continuation and cancellation of the
nonvanishing normalization factor. -/
theorem genuine_eq_riemannZeta
    {s : ℂ} (hs : s ∈ genuineCriticalStrip) :
    genuineContinuation s = riemannZeta s :=
  genuineContinuation_eq_riemannZeta hs

/-- On the open critical strip, Genuine and Riemann zeta have literally the
same zero predicate. -/
theorem genuine_zero_iff_riemannZeta_zero
    {s : ℂ} (hs : s ∈ genuineCriticalStrip) :
    genuineContinuation s = 0 ↔ riemannZeta s = 0 := by
  rw [genuine_eq_riemannZeta hs]

/-- Forward spelling of the common-zero identity. -/
theorem riemannZeta_zero_of_genuine_zero
    {s : ℂ} (hs : s ∈ genuineCriticalStrip)
    (hzero : genuineContinuation s = 0) :
    riemannZeta s = 0 :=
  (genuine_zero_iff_riemannZeta_zero hs).mp hzero

/-- Reverse spelling of the common-zero identity.  This is the direction
needed when transporting a statement about all Genuine zeros to all
nontrivial Riemann-zeta zeros. -/
theorem genuine_zero_of_riemannZeta_zero
    {s : ℂ} (hs : s ∈ genuineCriticalStrip)
    (hzero : riemannZeta s = 0) :
    genuineContinuation s = 0 :=
  (genuine_zero_iff_riemannZeta_zero hs).mpr hzero

end

end GenuineZetaRHTransfer
