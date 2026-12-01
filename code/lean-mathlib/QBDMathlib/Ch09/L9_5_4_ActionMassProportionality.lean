module

public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

def instantonAction (κ a b N : ℝ) : ℝ := κ * (a * N + b)

theorem action_mass_proportionality {κ a ε : ℝ} (hκ : 0 < κ) (ha : 0 < a) (hε : 0 < ε)
    (b N : ℝ) :
    let rateSlope := κ * a / ε
    let M := ε * N
    0 < rateSlope ∧ instantonAction κ a b N = rateSlope * M + κ * b ∧
      Real.exp (-instantonAction κ a b N) = Real.exp (-κ * b) * Real.exp (-rateSlope * M) := by
  dsimp
  have h : instantonAction κ a b N = κ * a / ε * (ε * N) + κ * b := by
    unfold instantonAction
    field_simp
  refine ⟨by positivity, h, ?_⟩
  rw [h, ← Real.exp_add]
  congr 1
  ring

end

end QBDMathlib.Ch09
