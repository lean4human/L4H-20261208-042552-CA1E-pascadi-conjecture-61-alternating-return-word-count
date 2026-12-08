import Mathlib

open scoped Matrix

/-- The determinant-one matrix of the letter `T^x S` in equations (3.18) and (6.1). -/
def pascadiReturnStep {c : ℕ} (x : ZMod c) :
    Matrix.SpecialLinearGroup (Fin 2) (ZMod c) :=
  ⟨!![x, -1; 1, 0], by simp [Matrix.det_fin_two]⟩

/-- The word is multiplied in order of increasing position, starting with the first unit. -/
def pascadiReturnWord {c q : ℕ} (a₁ a₂ : (ZMod c)ˣ) (h : Fin q → ℤ) :
    Matrix.SpecialLinearGroup (Fin 2) (ZMod c) :=
  (List.ofFn fun i : Fin q =>
    let a : ZMod c := if i.val % 2 = 0 then a₁ else a₂
    pascadiReturnStep (a * (h i : ZMod c))).prod

/-- Count literal integer words from the two closed intervals, with identity tested in the
quotient by the full center of the special linear group. -/
noncomputable def pascadiReturnCount {c : ℕ} (q : ℕ) (a₁ a₂ : (ZMod c)ˣ)
    (H₁ H₂ : ℝ) : ℕ := by
  classical
  let box := Fintype.piFinset fun i : Fin q =>
    let H := if i.val % 2 = 0 then H₁ else H₂
    Finset.Icc (-⌊H⌋ : ℤ) ⌊H⌋
  let project := QuotientGroup.mk' (Subgroup.center (Matrix.SpecialLinearGroup (Fin 2) (ZMod c)))
  exact (box.filter fun h => project (pascadiReturnWord a₁ a₂ h) = 1).card

/-- Pascadi, arXiv:2511.08445v2, Conjecture 6.1. The fixed parameter B expresses H₂ ≪ c. -/
def wishpool_target_prop : Prop :=
  ∀ (q : ℕ), 0 < q → Even q →
    ∀ (B ε : ℝ), 1 ≤ B → 0 < ε →
      ∃ C : ℝ, 0 < C ∧
        ∀ (c : ℕ), 0 < c → ∀ (a₁ a₂ : (ZMod c)ˣ) (H₁ H₂ : ℝ),
          1 ≤ H₁ → H₁ ≤ H₂ → H₂ ≤ B * (c : ℝ) →
          (pascadiReturnCount q a₁ a₂ H₁ H₂ : ℝ) ≤
            C * (c : ℝ) ^ ε *
              (H₂ ^ ((q - 2) / 2 : ℕ) + (H₁ * H₂) ^ (q / 2 : ℕ) / (c : ℝ) ^ (3 : ℕ))
