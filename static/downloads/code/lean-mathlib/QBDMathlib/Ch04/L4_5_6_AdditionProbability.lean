module

public import QBDMathlib.Ch04.L4_4_2_InformationModulus

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem barrierless_addition {T E S : ℝ} (temperature : 0 < T)
    (barrierless : freeEnergy T E S ≤ 0) : thermoAcceptance T E S = 1 := by
  apply min_eq_left
  rw [← Real.exp_zero]
  exact Real.exp_le_exp.mpr (div_nonneg (neg_nonneg.mpr barrierless) temperature.le)

theorem addition_baseline {T : ℝ} (temperature : 0 < T) :
    thermoAcceptance T 0 informationModulus = 1 := by
  rw [zero_energy_temperature_cancels temperature, informationModulus, Real.exp_log (by norm_num)]
  norm_num

theorem addition_probability_bounds {μ s : ℝ} (mu : 0 ≤ μ) (stress : 0 ≤ s) :
    0 < additionProbability μ s ∧ additionProbability μ s ≤ 1 :=
  ⟨Real.exp_pos _, by
    unfold additionProbability additionTension
    rw [← Real.exp_zero]
    exact Real.exp_le_exp.mpr (by nlinarith)⟩

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.barrierless_addition
#print axioms QBDMathlib.Ch04.addition_baseline
#print axioms QBDMathlib.Ch04.addition_probability_bounds
