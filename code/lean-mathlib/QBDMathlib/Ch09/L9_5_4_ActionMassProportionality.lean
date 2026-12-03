module

public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

open Filter
open scoped Topology

def instantonAction (κ a b N : ℝ) : ℝ := κ * (a * N + b)

theorem static_euclidean_integral (MX c τE : ℝ) :
    (∫ _ in (0 : ℝ)..τE, MX * c ^ 2) = MX * c ^ 2 * τE := by
  rw [intervalIntegral.integral_const]
  simp [mul_comm]

theorem log_div_mass_tendsto_zero :
    Tendsto (fun u : ℝ => Real.log u / u) atTop (𝓝 0) :=
  Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero

theorem exponential_damping_dominates_fourth_power {rate : ℝ} (hrate : 0 < rate) :
    Tendsto (fun M : ℝ => M ^ 4 * Real.exp (-rate * M)) atTop (𝓝 0) := by
  have h := (Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 4).comp
    (tendsto_id.const_mul_atTop hrate)
  convert h.const_mul (rate ^ 4)⁻¹ using 1
  · funext M
    change _ = (rate ^ 4)⁻¹ * ((rate * M) ^ 4 * Real.exp (-(rate * M)))
    rw [neg_mul, mul_pow]
    field_simp
  · simp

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
