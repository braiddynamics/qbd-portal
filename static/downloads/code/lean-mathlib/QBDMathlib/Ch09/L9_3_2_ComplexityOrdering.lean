module

public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

def generationCost (wCross wLink crossing links : ℝ) : ℝ :=
  wCross * crossing + wLink * links

theorem generation_cost_step {wCross wLink x y l m : ℝ}
    (hCross : 0 < wCross) (hLink : 0 < wLink)
    (hx : x ≤ y) (hl : l ≤ m) (strict : x < y ∨ l < m) :
    generationCost wCross wLink x l < generationCost wCross wLink y m := by
  rcases strict with hs | hs
  · exact add_lt_add_of_lt_of_le (mul_lt_mul_of_pos_left hs hCross)
      (mul_le_mul_of_nonneg_left hl hLink.le)
  · exact add_lt_add_of_le_of_lt (mul_le_mul_of_nonneg_left hx hCross.le)
      (mul_lt_mul_of_pos_left hs hLink)

theorem complexity_ordering {wCross wLink κ β A : ℝ}
    (hCross : 0 < wCross) (hLink : 0 < wLink) (hκ : 0 < κ) (hβ : 0 < β) (hA : 0 < A)
    (x l : Fin 3 → ℝ)
    (hx : x 0 ≤ x 1 ∧ x 1 ≤ x 2) (hl : l 0 ≤ l 1 ∧ l 1 ≤ l 2)
    (hs₀ : x 0 < x 1 ∨ l 0 < l 1) (hs₁ : x 1 < x 2 ∨ l 1 < l 2) :
    let C i := generationCost wCross wLink (x i) (l i)
    let P c := A * Real.exp (-β * c)
    C 0 < C 1 ∧ C 1 < C 2 ∧ κ * C 0 < κ * C 1 ∧ κ * C 1 < κ * C 2 ∧
      P (C 1) < P (C 0) ∧ P (C 2) < P (C 1) := by
  dsimp
  have h₀ := generation_cost_step hCross hLink hx.1 hl.1 hs₀
  have h₁ := generation_cost_step hCross hLink hx.2 hl.2 hs₁
  have prob {a b : ℝ} (h : a < b) :
      A * Real.exp (-β * b) < A * Real.exp (-β * a) :=
    mul_lt_mul_of_pos_left
      (Real.exp_lt_exp.mpr (mul_lt_mul_of_neg_left h (neg_neg_of_pos hβ))) hA
  exact ⟨h₀, h₁, mul_lt_mul_of_pos_left h₀ hκ, mul_lt_mul_of_pos_left h₁ hκ,
    prob h₀, prob h₁⟩

end

end QBDMathlib.Ch09
