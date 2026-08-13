import GenuineZeroUniformAtlasEnergy.Capstone
import CPFormal.Analytic.CpGenuineRiemannZetaIdentification

/-!
# Native--Genuine--zeta zero and uniform-energy capstone

This file introduces no new zero notion, confinement predicate, bridge
structure, or spectral hypothesis.  It only composes two kernel-checked facts:

* the native real camera and the Genuine continuation have the same zero at
  every native phase time;
* the Genuine continuation is literally Mathlib's Riemann zeta function on
  the open critical strip.

The unique optimal atlas-energy budget is structural.  It exists at every
native time and equals zero independently of whether that time is a zero.
-/

namespace GenuineZetaRHTransfer

open CPFormal.Analytic.Cp
open GenuineZeroUniformAtlasEnergy

noncomputable section

/-- At each native phase time, closure of the real camera is exactly
vanishing of Mathlib's Riemann zeta function at the corresponding parameter.
-/
theorem nativeZero_iff_riemannZetaZero (time : ℝ) :
    NativeCarryRealOperatorBoundaryClosesAt
        3 ((1 : ℝ) / 2) time ↔
      riemannZeta (nativeParameter time) = 0 := by
  exact (nativeZero_iff_genuineZero time).trans <| by
    rw [genuineContinuation_eq_riemannZeta
      (nativeParameter_mem_genuineCriticalStrip time)]

/-- A zero written in Mathlib zeta notation inherits the unique structural
atlas-energy budget.  The zero hypothesis is intentionally unused: the budget
exists before any zero is considered. -/
theorem riemannZetaZero_hasUniqueUniformAtlasEnergyBudget
    (time : ℝ)
    (_hzero : riemannZeta (nativeParameter time) = 0) :
    ∃! C : ℝ, IsOptimalAtlasEnergyBudget time C :=
  existsUnique_optimalAtlasEnergyBudget time

/-- Final consolidation theorem.  At every native time, the native camera,
the Genuine continuation, and Mathlib zeta give exactly the same answer to
the zero question, while the underlying positional geometry has one unique
optimal uniform atlas-energy budget. -/
theorem nativeGenuineZetaZeroIdentity_with_uniqueUniformAtlasEnergyBudget
    (time : ℝ) :
    ((NativeCarryRealOperatorBoundaryClosesAt
          3 ((1 : ℝ) / 2) time ↔
        genuineContinuation (nativeParameter time) = 0) ∧
      (genuineContinuation (nativeParameter time) = 0 ↔
        riemannZeta (nativeParameter time) = 0)) ∧
    ∃! C : ℝ, IsOptimalAtlasEnergyBudget time C := by
  have hcapstone :=
    zeroIdentity_with_uniqueUniformAtlasEnergyBudget time
  refine ⟨⟨hcapstone.1, ?_⟩, hcapstone.2⟩
  rw [genuineContinuation_eq_riemannZeta
    (nativeParameter_mem_genuineCriticalStrip time)]

end

end GenuineZetaRHTransfer
