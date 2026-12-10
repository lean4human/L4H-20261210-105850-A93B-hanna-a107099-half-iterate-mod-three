import Mathlib

open PowerSeries

def HannaA107099.IsGF (A : PowerSeries ℚ) : Prop :=
  (∀ n : ℕ, coeff (2 * n) A = 0) ∧
    coeff 1 A = 1 ∧
    PowerSeries.subst A A = X + 4 * X ^ 3

def wishpool_target_prop : Prop :=
  (∃ A : PowerSeries ℚ, HannaA107099.IsGF A) ∧
    ∀ A : PowerSeries ℚ, HannaA107099.IsGF A → ∀ n : ℕ,
      ∃ m : ℤ, coeff n A = (m : ℚ) ∧
        ((¬ ∃ k : ℕ, n = 3 ^ k) → m ≡ 0 [ZMOD 3])
