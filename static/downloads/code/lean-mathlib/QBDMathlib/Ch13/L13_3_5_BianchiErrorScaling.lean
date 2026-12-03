module

public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch13

open Filter
open scoped Topology

theorem log_sq_div_sqrt_tendsto :
    Tendsto (fun x : ℝ => (Real.log x) ^ 2 / Real.sqrt x) atTop (𝓝 0) := by
  have h := (isLittleO_log_rpow_atTop (r := 1 / 4) (by norm_num)).tendsto_div_nhds_zero
  have hsq : Tendsto (fun x : ℝ => (Real.log x / x ^ (1 / 4 : ℝ)) ^ 2) atTop (𝓝 0) := by
    simpa using h.pow 2
  apply hsq.congr'
  filter_upwards [eventually_gt_atTop (0 : ℝ)] with x hx
  rw [div_pow, Real.sqrt_eq_rpow, pow_two (x ^ (1 / 4 : ℝ)), ← Real.rpow_add hx]
  norm_num

theorem bianchi_error_scaling (divergenceNorm ℓ₀ : ℕ → ℝ) (N : ℕ → ℝ) (C₁ C₂ : ℝ)
    (hℓ : Tendsto ℓ₀ atTop (𝓝 0)) (hN : Tendsto N atTop atTop)
    (hnonneg : ∀ t, 0 ≤ divergenceNorm t)
    (hbound : ∀ t, divergenceNorm t ≤
      C₁ * ℓ₀ t ^ 2 + C₂ * (Real.log (N t) ^ 2 / Real.sqrt (N t))) :
    Tendsto divergenceNorm atTop (𝓝 0) := by
  refine squeeze_zero hnonneg hbound ?_
  simpa using ((hℓ.pow 2).const_mul C₁).add ((log_sq_div_sqrt_tendsto.comp hN).const_mul C₂)

end QBDMathlib.Ch13
