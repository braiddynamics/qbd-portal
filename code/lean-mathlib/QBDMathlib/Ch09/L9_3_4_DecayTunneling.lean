module

public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

def barrierAction (p length hbar : ℝ) : ℝ := p * length / hbar

theorem decay_tunneling {p ell hbar : ℝ} (hp : 0 < p) (hell : 0 < ell) (hh : 0 < hbar) :
    let κ := p * ell / hbar
    0 < κ ∧
    (∀ peak initial : ℝ,
      Real.exp (-barrierAction p (ell * (peak - initial)) hbar) ^ 2 =
        Real.exp (-2 * κ * (peak - initial))) ∧
    StrictAnti (fun gap : ℝ => Real.exp (-2 * κ * gap)) := by
  dsimp
  have hκ : 0 < p * ell / hbar := by positivity
  refine ⟨hκ, ?_, ?_⟩
  · intro peak initial
    rw [pow_two, ← Real.exp_add]
    congr 1
    unfold barrierAction
    ring
  · intro a b hab
    apply Real.exp_lt_exp.mpr
    exact mul_lt_mul_of_neg_left hab (by linarith)

end

end QBDMathlib.Ch09
