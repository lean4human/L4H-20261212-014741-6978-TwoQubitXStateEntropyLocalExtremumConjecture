import Target

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  unfold wishpool_target_prop
  intro claim
  have nonneg : ∀ x ∈ Set.Icc (0 : ℝ) 1,
      0 ≤ (1 / 2 : ℝ) ∧ 0 ≤ (1 / 2 : ℝ) ∧
      0 ≤ (1 / 4 : ℝ) ∧ 0 ≤ (1 / 4 : ℝ) ∧
      0 ≤ (1 / 4 : ℝ) ∧ 0 ≤ (1 / 4 : ℝ) := by
    intro x hx
    norm_num
  have result := claim 0 0 0 0 0
  simp only [sub_zero, abs_zero, zero_div, zero_mul, mul_zero, zero_pow (by decide : (2 : ℕ) ≠ 0),
    Real.sqrt_zero, add_zero] at result
  have unique := (result nonneg).2
  have first : (1 / 3 : ℝ) ∈ Set.Ioo (0 : ℝ) 1 := by
    constructor <;> norm_num
  have second : (2 / 3 : ℝ) ∈ Set.Ioo (0 : ℝ) 1 := by
    constructor <;> norm_num
  have equal := unique _ first _ second
    ⟨1, zero_lt_one, Or.inl (fun _ _ _ => le_rfl)⟩
    ⟨1, zero_lt_one, Or.inl (fun _ _ _ => le_rfl)⟩
  norm_num at equal
