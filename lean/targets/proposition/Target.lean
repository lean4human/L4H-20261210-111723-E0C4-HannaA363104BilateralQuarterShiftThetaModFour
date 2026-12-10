import Mathlib

open PowerSeries

noncomputable def A363104.positiveTerm (A : PowerSeries ℤ) (m : ℕ) : PowerSeries ℤ :=
  (-1) ^ (m + 1) * X ^ (m + 1) * (4 * A + X ^ m) ^ (m + 2)

noncomputable def A363104.reciprocal (A : PowerSeries ℤ) (m : ℕ) : PowerSeries ℤ :=
  invOfUnit (1 + 4 * A * X ^ (m + 3)) 1

noncomputable def A363104.negativeTerm (A : PowerSeries ℤ) (m : ℕ) : PowerSeries ℤ :=
  (-1) ^ (m + 2) * X ^ (m ^ 2 + 3 * m + 1) * A363104.reciprocal A m ^ (m + 1)

/-- The terms at indices zero and minus one are combined after Laurent cancellation. -/
noncomputable def A363104.bilateralTerm (A : PowerSeries ℤ) (n : ℤ) : PowerSeries ℤ :=
  if n = 0 then 4 * A else if n = -1 then 0 else
    if 0 < n then A363104.positiveTerm A (n.toNat - 1)
    else A363104.negativeTerm A (-n - 2).toNat

/-- The series with coefficient one at zero and coefficient two at positive squares. -/
noncomputable def A363104.theta : PowerSeries ℤ := by
  classical
  exact PowerSeries.mk fun n => if n = 0 then 1 else if IsSquare n then 2 else 0

def wishpool_target_prop : Prop :=
  ∀ A : PowerSeries ℤ, constantCoeff A = 1 →
    (∀ N : ℕ, coeff N (4 : PowerSeries ℤ) =
      coeff N (∑ n ∈ Finset.Icc (-(N : ℤ) - 2) N, A363104.bilateralTerm A n)) →
    (A.map (Int.castRingHom (ZMod 4)) = A363104.theta.map (Int.castRingHom (ZMod 4))) ∧
    (∀ n : ℕ, (coeff n A % 4 = 2 ↔ IsSquare n ∧ n ≠ 0) ∧
      (coeff n A % 4 = 0 ↔ ¬ IsSquare n))
