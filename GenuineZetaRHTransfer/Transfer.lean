import GenuineZetaRHTransfer.Identification
import CPFormal.Analytic.CpGenuineCarryTiltFrontier
import Mathlib.NumberTheory.LSeries.Nonvanishing

/-!
# Exact transfer to Mathlib's Riemann hypothesis

The analytic identity transfers the zero predicate, but does not by itself
locate zeros.  This file isolates the precise remaining statement and proves
that it is equivalent to Mathlib's official `RiemannHypothesis`.

Consequently any future proof that every Genuine zero annihilates its
transverse carry tilt relative to the native shell can be promoted to
`RiemannHypothesis` by a short, transparent
composition.  No such premise is silently manufactured here.
-/

namespace GenuineZetaRHTransfer

open CPFormal.Analytic.Cp

noncomputable section

/-- Every zero of the canonical Genuine continuation in the open critical
strip lies on the quadratic carry line. -/
def GenuineZeroConfinement : Prop :=
  ∀ {s : ℂ}, s ∈ genuineCriticalStrip →
    genuineContinuation s = 0 →
      s.re = (1 : ℝ) / 2

/-- Pointwise zero confinement and strong off-line nonvanishing are the same
statement, written in direct and contrapositive forms. -/
theorem genuineZeroConfinement_iff_strongNonvanishing :
    GenuineZeroConfinement ↔ GenuineStrongNonvanishingInStrip := by
  constructor
  · intro hconfine s hs hoff hzero
    exact hoff (hconfine hs hzero)
  · intro hstrong s hs hzero
    by_contra hoff
    exact (hstrong hs hoff) hzero

/-- A proof that all Genuine zeros in the strip are confined promotes to the
official Mathlib formulation of the Riemann hypothesis.  The cases outside
the strip are discharged by Mathlib's zeta nonvanishing theorem and the
functional equation, leaving only the standard trivial zeros. -/
theorem riemannHypothesis_of_genuineZeroConfinement
    (hGenuine : GenuineZeroConfinement) :
    RiemannHypothesis := by
  intro s hzeta htrivial hsOne
  by_cases hsGeOne : 1 ≤ s.re
  · exact False.elim ((riemannZeta_ne_zero_of_one_le_re hsGeOne) hzeta)
  · have hsLtOne : s.re < 1 := lt_of_not_ge hsGeOne
    by_cases hsPos : 0 < s.re
    · have hsStrip : s ∈ genuineCriticalStrip := ⟨hsPos, hsLtOne⟩
      exact hGenuine hsStrip
        (genuine_zero_of_riemannZeta_zero hsStrip hzeta)
    · have hsNonpos : s.re ≤ 0 := le_of_not_gt hsPos
      by_cases hsZero : s = 0
      · have hzetaZero : riemannZeta 0 = 0 := by
          simpa [hsZero] using hzeta
        norm_num [riemannZeta_zero] at hzetaZero
      · have hOneSubReGeOne : 1 ≤ (1 - s).re := by
          simp
          linarith
        have hOneSubNeNegNat : ∀ n : ℕ, 1 - s ≠ -n := by
          intro n hEq
          have hOneSubReNonpos : (1 - s).re ≤ 0 := by
            rw [hEq]
            simp
          linarith
        have hOneSubNeOne : 1 - s ≠ 1 := by
          intro hEq
          apply hsZero
          have hSub := congrArg (fun z : ℂ ↦ z - 1) hEq
          exact neg_eq_zero.mp <| by
            simpa [sub_eq_add_neg, add_assoc, add_left_comm, add_comm]
              using hSub
        have hFunctionalEquation :
            riemannZeta s =
              2 * (2 * (Real.pi : ℂ)) ^ (-(1 - s)) *
                  Complex.Gamma (1 - s) *
                Complex.cos ((Real.pi : ℂ) * (1 - s) / 2) *
                  riemannZeta (1 - s) := by
          simpa [sub_eq_add_neg, add_assoc, add_left_comm, add_comm] using
            (riemannZeta_one_sub
              (s := 1 - s) hOneSubNeNegNat hOneSubNeOne)
        rw [hzeta] at hFunctionalEquation
        have hProductZero :
            2 * (2 * (Real.pi : ℂ)) ^ (-(1 - s)) *
                Complex.Gamma (1 - s) *
              Complex.cos ((Real.pi : ℂ) * (1 - s) / 2) *
                riemannZeta (1 - s) = 0 := by
          simpa [eq_comm] using hFunctionalEquation
        have hZetaOneSubNeZero : riemannZeta (1 - s) ≠ 0 :=
          riemannZeta_ne_zero_of_one_le_re hOneSubReGeOne
        have hGammaNeZero : Complex.Gamma (1 - s) ≠ 0 :=
          Complex.Gamma_ne_zero hOneSubNeNegNat
        have hTwoPiNeZero : (2 * (Real.pi : ℂ)) ≠ 0 :=
          mul_ne_zero two_ne_zero
            (Complex.ofReal_ne_zero.mpr Real.pi_ne_zero)
        have hExponentNeZero : -(1 - s) ≠ 0 := by
          intro hZero
          apply hsOne
          exact (sub_eq_zero.mp (neg_eq_zero.mp hZero)).symm
        have hCpowNeZero :
            (2 * (Real.pi : ℂ)) ^ (-(1 - s)) ≠ 0 :=
          (Complex.cpow_ne_zero_iff_of_exponent_ne_zero
            hExponentNeZero).2 hTwoPiNeZero
        have hFrontNeZero :
            2 * (2 * (Real.pi : ℂ)) ^ (-(1 - s)) *
                Complex.Gamma (1 - s) ≠ 0 :=
          mul_ne_zero (mul_ne_zero two_ne_zero hCpowNeZero) hGammaNeZero
        have hFrontCosZero :
            (2 * (2 * (Real.pi : ℂ)) ^ (-(1 - s)) *
                Complex.Gamma (1 - s)) *
              Complex.cos ((Real.pi : ℂ) * (1 - s) / 2) = 0 := by
          have hGrouped :
              ((2 * (2 * (Real.pi : ℂ)) ^ (-(1 - s)) *
                    Complex.Gamma (1 - s)) *
                  Complex.cos ((Real.pi : ℂ) * (1 - s) / 2)) *
                riemannZeta (1 - s) = 0 := by
            simpa [mul_assoc] using hProductZero
          exact (mul_eq_zero.mp hGrouped).resolve_right hZetaOneSubNeZero
        have hCosZero :
            Complex.cos ((Real.pi : ℂ) * (1 - s) / 2) = 0 :=
          (mul_eq_zero.mp hFrontCosZero).resolve_left hFrontNeZero
        obtain ⟨k, hk⟩ := Complex.cos_eq_zero_iff.mp hCosZero
        have hPiHalfNeZero : ((Real.pi : ℂ) / 2) ≠ 0 :=
          div_ne_zero (Complex.ofReal_ne_zero.mpr Real.pi_ne_zero)
            two_ne_zero
        have hOddInteger :
            (1 : ℂ) - s = ((2 * k + 1 : ℤ) : ℂ) := by
          apply mul_right_injective₀ hPiHalfNeZero
          simpa [div_eq_mul_inv, mul_assoc, mul_left_comm, mul_comm] using hk
        have hsEqEvenInteger : s = -(2 * k : ℂ) := by
          have hOddCast :
              (((2 * k + 1 : ℤ) : ℂ)) = 1 + 2 * (k : ℂ) := by
            simp [Int.cast_add, Int.cast_mul, add_comm, mul_comm]
          calc
            s = (1 : ℂ) - ((2 * k + 1 : ℤ) : ℂ) := by
              apply eq_sub_iff_add_eq.mpr
              simpa [add_assoc, add_left_comm, add_comm] using
                (sub_eq_iff_eq_add.mp hOddInteger).symm
            _ = (1 : ℂ) - (1 + 2 * (k : ℂ)) := by rw [hOddCast]
            _ = -(2 * k : ℂ) := by ring
        have hOddReGeOne :
            (1 : ℝ) ≤ (((2 * k + 1 : ℤ) : ℂ).re) := by
          simpa [hOddInteger] using hOneSubReGeOne
        have hOddGeOne : (1 : ℤ) ≤ 2 * k + 1 := by
          exact_mod_cast hOddReGeOne
        have hkNonneg : 0 ≤ k := by linarith
        have hkNeZero : k ≠ 0 := by
          intro hkZero
          apply hsZero
          rw [hsEqEvenInteger, hkZero]
          norm_num
        have hkToNatNeZero : k.toNat ≠ 0 := by
          intro hkToNatZero
          apply hkNeZero
          rw [← Int.toNat_of_nonneg hkNonneg, hkToNatZero]
          norm_num
        cases hToNat : k.toNat with
        | zero => exact False.elim (hkToNatNeZero hToNat)
        | succ n =>
            exact False.elim <| htrivial ⟨n, by
              have hkNat : ((n + 1 : ℕ) : ℤ) = k := by
                rw [← Int.toNat_of_nonneg hkNonneg, hToNat]
              calc
                s = -(2 * k : ℂ) := hsEqEvenInteger
                _ = -(2 * (((n + 1 : ℕ) : ℤ) : ℂ)) := by
                  rw [← hkNat]
                _ = -2 * ((n : ℕ) : ℂ) - 2 := by
                  simp [Nat.cast_add, Nat.cast_one]
                  ring
                _ = -2 * (((n : ℕ) : ℂ) + 1) := by ring
            ⟩

/-- Mathlib RH conversely confines the common Genuine/zeta zero predicate in
the open strip. -/
theorem genuineZeroConfinement_of_riemannHypothesis
    (hRH : RiemannHypothesis) :
    GenuineZeroConfinement := by
  intro s hs hGenuine
  have hZeta : riemannZeta s = 0 :=
    riemannZeta_zero_of_genuine_zero hs hGenuine
  have hNotTrivial : ¬ ∃ n : ℕ, s = -2 * (n + 1) := by
    rintro ⟨n, hn⟩
    have hre := congrArg Complex.re hn
    norm_num at hre
    linarith [hs.1]
  have hsNeOne : s ≠ 1 := by
    intro hsOne
    have hre := congrArg Complex.re hsOne
    norm_num at hre
    linarith [hs.2]
  exact hRH s hZeta hNotTrivial hsNeOne

/-- Exact logical endpoint: once the analytic identity is established,
Genuine zero confinement is neither weaker nor stronger than Mathlib RH. -/
theorem genuineZeroConfinement_iff_riemannHypothesis :
    GenuineZeroConfinement ↔ RiemannHypothesis :=
  ⟨riemannHypothesis_of_genuineZeroConfinement,
    genuineZeroConfinement_of_riemannHypothesis⟩

/-- Equivalent off-line nonvanishing spelling of the exact endpoint. -/
theorem genuineStrongNonvanishing_iff_riemannHypothesis :
    GenuineStrongNonvanishingInStrip ↔ RiemannHypothesis := by
  rw [← genuineZeroConfinement_iff_strongNonvanishing]
  exact genuineZeroConfinement_iff_riemannHypothesis

/-- Carry-first final interface.  The native operator already lives on the
rigid shell `sigma = 1/2`; the tilt here is the transverse Genuine displacement
away from that shell. Saying that every Genuine zero annihilates this
camera-three Genuine tilt is exactly Mathlib RH. -/
theorem genuineZerosAnnihilateCarryTilt_iff_riemannHypothesis :
    GenuineZerosAnnihilateCarryTilt 3 2 ↔ RiemannHypothesis := by
  rw [genuineZerosAnnihilateCarryTilt_three_two_iff_strongNonvanishing]
  exact genuineStrongNonvanishing_iff_riemannHypothesis

/-- One-way promotion theorem ready to consume a future noncircular proof that
a scalar Genuine zero annihilates its own transverse tilt. -/
theorem riemannHypothesis_of_genuineZerosAnnihilateCarryTilt
    (hTilt : GenuineZerosAnnihilateCarryTilt 3 2) :
    RiemannHypothesis :=
  genuineZerosAnnihilateCarryTilt_iff_riemannHypothesis.mp hTilt

end

end GenuineZetaRHTransfer
