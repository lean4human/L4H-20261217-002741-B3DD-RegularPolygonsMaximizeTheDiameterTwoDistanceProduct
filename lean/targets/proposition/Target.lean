import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 3 ≤ n →
    let radius : ℝ :=
      if n % 2 = 0 then 1 else (Real.cos (Real.pi / (2 * (n : ℝ))))⁻¹
    let regular : Fin n → ℂ := fun i =>
      let angle : ℝ := 2 * Real.pi * (i.val : ℝ) / (n : ℝ)
      (radius : ℂ) * Complex.exp ((angle : ℂ) * Complex.I)
    let diameterAtMostTwo : (Fin n → ℂ) → Prop := fun z =>
      ∀ i j : Fin n, ‖z i - z j‖ ≤ 2
    let orderedProduct : (Fin n → ℂ) → ℝ := fun z =>
      ∏ i : Fin n, ∏ j ∈ Finset.univ.erase i, ‖z i - z j‖
    diameterAtMostTwo regular ∧
      ∀ z : Fin n → ℂ, diameterAtMostTwo z → orderedProduct z ≤ orderedProduct regular
