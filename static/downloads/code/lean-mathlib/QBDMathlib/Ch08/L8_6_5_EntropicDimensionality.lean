module

public import Mathlib.Analysis.Complex.ExponentialBounds
public import QBDMathlib.Ch08.Defs
public import Mathlib.Analysis.SpecialFunctions.Log.Basic

@[expose] public section

namespace QBDMathlib.Ch08

noncomputable def entropicScale (outcomes dimension : Nat) : ℝ :=
  Real.log outcomes / dimension

theorem entropic_dimensionality : 4 * entropicScale 2 4 = Real.log 2 ∧ 0 < entropicScale 2 4 := by
  constructor
  · norm_num [entropicScale]; ring
  · exact div_pos (Real.log_pos (by norm_num)) (by norm_num)

theorem uniform_binary_shannon_entropy :
    -(1 / 2 : ℝ) * Real.log (1 / 2) - (1 / 2) * Real.log (1 / 2) = Real.log 2 := by
  rw [one_div, Real.log_inv]
  ring

theorem entropic_scale_shannon_partition :
    entropicScale 2 4 =
      (-(1 / 2 : ℝ) * Real.log (1 / 2) - (1 / 2) * Real.log (1 / 2)) / 4 := by
  rw [uniform_binary_shannon_entropy]
  norm_num [entropicScale]

theorem entropic_scale_bracket :
    (0.173286 : ℝ) < entropicScale 2 4 ∧ entropicScale 2 4 < 0.173287 := by
  norm_num [entropicScale]
  constructor
  · linarith [Real.log_two_gt_d9]
  · linarith [Real.log_two_lt_d9]

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.entropic_dimensionality
#print axioms QBDMathlib.Ch08.uniform_binary_shannon_entropy
#print axioms QBDMathlib.Ch08.entropic_scale_shannon_partition
#print axioms QBDMathlib.Ch08.entropic_scale_bracket
