module

public import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
public import QBDMathlib.Ch05.Defs
public import Mathlib.Analysis.Complex.ExponentialBounds

@[expose] public section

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

theorem catalysis_bounds_of_binary_law (p : FiniteLaw Bool) :
    0 ≤ Real.exp (shannonEntropy p.weight / Real.log 2) - 1 ∧
      Real.exp (shannonEntropy p.weight / Real.log 2) - 1 ≤ catalysisCoefficient ∧
      catalysisCoefficient < 3 := by
  have total := p.total
  rw [Fintype.sum_bool] at total
  have complement : p.weight false = 1 - p.weight true := by linarith
  have entropy : shannonEntropy p.weight = Real.binEntropy (p.weight true) := by
    simp only [shannonEntropy, Fintype.sum_bool, complement,
      Real.binEntropy_eq_negMulLog_add_negMulLog_one_sub, Real.negMulLog]
    ring
  have logPos : 0 < Real.log 2 := Real.log_pos (by norm_num)
  rw [entropy]
  apply catalysis_bounds
  · exact div_nonneg (Real.binEntropy_nonneg (p.nonneg true) (by linarith [p.nonneg false])) logPos.le
  · exact (div_le_one logPos).2 Real.binEntropy_le_log_two

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.catalysis_bounds
#print axioms QBDMathlib.Ch05.catalysis_bounds_of_binary_law
