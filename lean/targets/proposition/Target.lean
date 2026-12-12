import Mathlib

open scoped ComplexOrder

def wishpool_target_prop : Prop :=
  let ratio : ℝ → ℝ → ℝ := fun p t =>
    if t = 0 then 1
    else Real.sinh t / (t * Real.rpow (Real.cosh (p * t)) (1 / p))
  ∀ p : ℝ, 0 < p → p < (1 : ℝ) / 2 →
    ¬ (∀ (n : ℕ) (x : Fin n → ℝ),
      Matrix.PosSemidef (fun i j => (ratio p (x j - x i) : ℂ)))
