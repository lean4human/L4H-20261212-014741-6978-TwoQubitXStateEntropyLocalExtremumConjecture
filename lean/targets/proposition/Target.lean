import Mathlib

def wishpool_target_prop : Prop :=
  let entropyTerm (t : ℝ) : ℝ := Real.negMulLog t / Real.log 2
  let isLocalExtremum (f : ℝ → ℝ) (x : ℝ) : Prop :=
    ∃ radius : ℝ, 0 < radius ∧
      ((∀ y ∈ Set.Ioo (0 : ℝ) 1, |y - x| < radius → f x ≤ f y) ∨
       (∀ y ∈ Set.Ioo (0 : ℝ) 1, |y - x| < radius → f y ≤ f x))
  let atMostOneLocalExtremum (f : ℝ → ℝ) : Prop :=
    ∀ x ∈ Set.Ioo (0 : ℝ) 1, ∀ y ∈ Set.Ioo (0 : ℝ) 1,
      isLocalExtremum f x → isLocalExtremum f y → x = y
  ∀ p₁ p₂ p₃ p₄ p₅ : ℝ,
    let w : ℝ := (|p₃ + p₄| + |p₃ - p₄|) / 4
    let r₁ (x : ℝ) : ℝ := (p₁ + p₅ * x) ^ 2 + 4 * w ^ 2 * (1 - x ^ 2)
    let r₂ (x : ℝ) : ℝ := (p₁ - p₅ * x) ^ 2 + 4 * w ^ 2 * (1 - x ^ 2)
    let t₁ (x : ℝ) : ℝ := (1 + p₂ * x) / 2
    let t₂ (x : ℝ) : ℝ := (1 - p₂ * x) / 2
    let q₁ (x : ℝ) : ℝ := (1 + p₂ * x + Real.sqrt (r₁ x)) / 4
    let q₂ (x : ℝ) : ℝ := (1 + p₂ * x - Real.sqrt (r₁ x)) / 4
    let q₃ (x : ℝ) : ℝ := (1 - p₂ * x + Real.sqrt (r₂ x)) / 4
    let q₄ (x : ℝ) : ℝ := (1 - p₂ * x - Real.sqrt (r₂ x)) / 4
    let f₂ (x : ℝ) : ℝ :=
      entropyTerm (q₁ x) + entropyTerm (q₂ x) +
        entropyTerm (q₃ x) + entropyTerm (q₄ x)
    let f₁ (x : ℝ) : ℝ := f₂ x - (entropyTerm (t₁ x) + entropyTerm (t₂ x))
    (∀ x ∈ Set.Icc (0 : ℝ) 1,
      0 ≤ t₁ x ∧ 0 ≤ t₂ x ∧ 0 ≤ q₁ x ∧ 0 ≤ q₂ x ∧ 0 ≤ q₃ x ∧ 0 ≤ q₄ x) →
      atMostOneLocalExtremum f₁ ∧ atMostOneLocalExtremum f₂
