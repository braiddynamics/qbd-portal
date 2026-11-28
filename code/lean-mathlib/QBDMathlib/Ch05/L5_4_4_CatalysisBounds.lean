import QBDMathlib.Ch05.Defs
import Mathlib.Analysis.Complex.ExponentialBounds

open QBDMathlib.Ch04

namespace QBDMathlib.Ch05

theorem catalysis_bounds {entropy : ℝ} (lower : 0 ≤ entropy) (upper : entropy ≤ 1) :
    0 ≤ Real.exp entropy - 1 ∧ Real.exp entropy - 1 ≤ catalysisCoefficient ∧
      catalysisCoefficient < 3 := by
  have lo := Real.exp_le_exp.mpr lower
  have hi := Real.exp_le_exp.mpr upper
  rw [Real.exp_zero] at lo
  unfold catalysisCoefficient
  exact ⟨by linarith, by linarith, by linarith [Real.exp_one_lt_three]⟩

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.catalysis_bounds
