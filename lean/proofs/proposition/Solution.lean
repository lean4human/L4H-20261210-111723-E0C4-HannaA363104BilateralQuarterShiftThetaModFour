-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Bilateral.BilateralQuarterShiftThetaModFour

open PowerSeries
open D5.S1.Recurrence.Bilateral D5.S1.Recurrence.Parity

private theorem a363104_theta_agrees :
    A363104.theta = ThetaSelfCompositionModFour.thetaSeries := by
  classical
  ext n
  by_cases hzero : n = 0 <;> by_cases hsquare : IsSquare n <;>
    simp [A363104.theta, ThetaSelfCompositionModFour.coeff_thetaSeries, hzero, hsquare]

theorem wishpool_solution : wishpool_target_prop := by
  intro A h0 hA
  change (∀ N : ℕ, coeff N (4 : PowerSeries ℤ) =
    coeff N (∑ n ∈ Finset.Icc (-(N : ℤ) - 2) N,
      BilateralQuarterShiftThetaModFour.bilateralTerm A n)) at hA
  have hcanonical := BilateralQuarterShiftThetaModFour.generating_unique A h0 hA
  subst A
  constructor
  · rw [a363104_theta_agrees]
    exact BilateralQuarterShiftThetaModFour.mod_four_identity
  · intro n
    simp only [BilateralQuarterShiftThetaModFour.generatingSeries, coeff_mk]
    cases n with
    | zero =>
        have hzero : IsSquare (0 : ℕ) := ⟨0, by simp⟩
        norm_num [BilateralQuarterShiftThetaModFour.a_zero, hzero]
    | succ n =>
        simpa using BilateralQuarterShiftThetaModFour.hanna_conjecture n.succ (by omega)
