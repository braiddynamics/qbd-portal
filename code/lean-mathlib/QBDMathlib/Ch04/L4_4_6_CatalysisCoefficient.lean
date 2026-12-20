module

public import QBDMathlib.Ch04.Defs
public import Mathlib.Analysis.Complex.ExponentialBounds

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem catalysis_coefficient_unique (a b : ℝ)
    (base : a + b * 0 = 1) (unit : a + b * 1 = Real.exp 1) :
    a = 1 ∧ b = catalysisCoefficient := by
  unfold catalysisCoefficient
  exact ⟨by linarith, by linarith⟩

theorem catalysis_coefficient_pos : 0 < catalysisCoefficient := by
  unfold catalysisCoefficient
  have := Real.exp_one_gt_two
  linarith

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.catalysis_coefficient_unique
#print axioms QBDMathlib.Ch04.catalysis_coefficient_pos
