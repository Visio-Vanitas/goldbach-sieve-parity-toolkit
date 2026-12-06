import ZArith.FiniteReductions

set_option autoImplicit false
set_option relaxedAutoImplicit false

namespace ZArith

/-- Uniform eventual bound. Constants and threshold cannot depend on the window. -/
def EventualBound {P : Type*} (valid : ℕ → P → Prop) (s scale : ℕ → P → ℝ) : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∃ H₀ : ℕ, 4 ≤ H₀ ∧
    ∀ H ≥ H₀, Even H → ∀ p, valid H p → |s H p| ≤ C * scale H p

/-- Explicit unformalized analysis interface, not a theorem of the Type II engine.
`exceptional_bound` includes the requisite Brun/Selberg and divisor estimates.
`typical_reduction` includes BV, Vaughan, Ramaré, Mellin, truncations and their
uniformity; the existing Type II proposition alone does not supply these steps.
The difference s-e is the exact complementary finite sum, not an extra error.
-/
structure SplitAnalyticInput {P : Type*} (engine : Prop) (valid : ℕ → P → Prop)
    (s e scale : ℕ → P → ℝ) : Prop where
  exceptional_bound : EventualBound valid e scale
  typical_reduction : engine → EventualBound valid (fun H p => s H p - e H p) scale

/-- Absorb the two constants and take the maximum of the uniform thresholds. -/
theorem bound_of_split_inputs {P : Type*} {engine : Prop} {valid : ℕ → P → Prop}
    {s e scale : ℕ → P → ℝ} (input : SplitAnalyticInput engine valid s e scale)
    (hengine : engine) : EventualBound valid s scale := by
  obtain ⟨Ce, hCe, He, hHe, he⟩ := input.exceptional_bound
  obtain ⟨Ct, hCt, Ht, hHt, ht⟩ := input.typical_reduction hengine
  refine ⟨Ce + Ct, add_pos hCe hCt, max He Ht, le_trans hHe (le_max_left _ _), ?_⟩
  intro H hH hEven p hp
  have hE := he H (le_trans (le_max_left _ _) hH) hEven p hp
  have hT := ht H (le_trans (le_max_right _ _) hH) hEven p hp
  calc
    |s H p| = |e H p + (s H p - e H p)| := by congr 1; ring
    _ ≤ |e H p| + |s H p - e H p| := abs_add_le _ _
    _ ≤ Ce * scale H p + Ct * scale H p := add_le_add hE hT
    _ = (Ce + Ct) * scale H p := by ring

end ZArith
