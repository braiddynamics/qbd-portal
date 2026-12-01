module

public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

def fragmentationCost (crossings writhe links wWrithe wLink : ℝ) : ℝ :=
  crossings + wWrithe * writhe ^ 2 + wLink * links

theorem fragmentation_cost_identity (c₅ c₃ c₂ w₃ w₂ l₃ l₂ k wLink : ℝ) :
    fragmentationCost c₅ (w₃ + w₂) (l₃ + l₂ + 3 * 2) k wLink -
      (fragmentationCost c₃ w₃ l₃ k wLink + fragmentationCost c₂ w₂ l₂ k wLink) =
        (c₅ - c₃ - c₂) + 2 * k * w₃ * w₂ + 6 * wLink := by
  unfold fragmentationCost
  ring

theorem fragmentation_tunneling (crossing writhe links k : ℝ) {wLink S hbar : ℝ}
    (hw : 0 < wLink) (hS : 0 < S) (hh : 0 < hbar) :
    fragmentationCost crossing writhe (links + 3 * 2) k wLink -
      fragmentationCost crossing writhe links k wLink = 6 * wLink ∧
    0 < 6 * wLink ∧
    Real.exp (-S / hbar) ^ 2 = Real.exp (-2 * S / hbar) ∧
    0 < Real.exp (-2 * S / hbar) ∧ Real.exp (-2 * S / hbar) < 1 := by
  refine ⟨by unfold fragmentationCost; ring, by positivity, ?_, Real.exp_pos _, ?_⟩
  · rw [pow_two, ← Real.exp_add]
    congr 1
    ring
  · apply Real.exp_lt_one_iff.mpr
    exact div_neg_of_neg_of_pos (by linarith) hh

end

end QBDMathlib.Ch09
