module

public import QBDMathlib.Ch10.Defs
public import Mathlib.Analysis.SpecialFunctions.Exp

@[expose] public section

namespace QBDMathlib.Ch10

open Filter
open scoped Topology
noncomputable section

def coolingExcess (initial τ t : ℝ) : ℝ := initial * Real.exp (-t / τ)
def dephasingRate (rate barrier T : ℝ) : ℝ := rate * Real.exp (-barrier / T)
def coherenceTime (rate barrier T : ℝ) : ℝ := (dephasingRate rate barrier T)⁻¹

theorem cooling_strictAnti {initial τ : ℝ} (hinit : 0 < initial) (hτ : 0 < τ) :
    StrictAnti (coolingExcess initial τ) := by
  intro t u h
  exact mul_lt_mul_of_pos_left (Real.exp_lt_exp.mpr (div_lt_div_of_pos_right (neg_lt_neg h) hτ)) hinit

theorem cooling_tendsto_zero (initial : ℝ) {τ : ℝ} (hτ : 0 < τ) :
    Tendsto (coolingExcess initial τ) atTop (𝓝 0) := by
  have h : Tendsto (fun t : ℝ => -t / τ) atTop atBot :=
    (tendsto_div_const_atBot_of_pos hτ).mpr tendsto_neg_atTop_atBot
  change Tendsto (fun t : ℝ => initial * Real.exp (-t / τ)) atTop (𝓝 0)
  simpa [Function.comp_def] using
    (Real.tendsto_exp_atBot.comp h).const_mul initial

theorem coherence_time_formula (rate barrier T : ℝ) :
    coherenceTime rate barrier T = rate⁻¹ * Real.exp (barrier / T) := by
  rw [coherenceTime, dephasingRate, mul_inv_rev, ← Real.exp_neg, neg_div, neg_neg, mul_comm]

theorem coherence_time_strictAntiOn {rate barrier : ℝ} (hr : 0 < rate) (hb : 0 < barrier) :
    StrictAntiOn (coherenceTime rate barrier) (Set.Ioi 0) := by
  intro T hT U _ h
  rw [coherence_time_formula, coherence_time_formula]
  exact mul_lt_mul_of_pos_left (Real.exp_lt_exp.mpr (div_lt_div_of_pos_left hb hT h)) (inv_pos.mpr hr)

end
end QBDMathlib.Ch10
