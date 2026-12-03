module
public import QBDMathlib.Ch17.Defs
@[expose] public section

open Filter
open scoped Topology

namespace QBDMathlib.Ch17

theorem linear_flux_bounds {Γ : Type*} (r ℓ εmin εmax C C₀ E₀ : ℝ)
    (hℓ : 0 < ℓ) (hmin : 0 < εmin) (hmax : εmin ≤ εmax)
    (links : Γ → ℕ) (E : Γ → ℝ) (trial : Γ)
    (hlinks : ∀ γ, r ≤ ℓ * links γ) (hcost : ∀ γ, εmin * links γ ≤ E γ - E₀)
    (htrial : (links trial : ℝ) ≤ C * r / ℓ + C₀)
    (htrialCost : E trial - E₀ ≤ εmax * links trial) :
    εmin / ℓ * r ≤ (⨅ γ, E γ - E₀) ∧
      (⨅ γ, E γ - E₀) ≤ εmax * C / ℓ * r + εmax * C₀ := by
  have : Nonempty Γ := ⟨trial⟩
  have hb (γ : Γ) : εmin / ℓ * r ≤ E γ - E₀ := by
    have hh : r / ℓ ≤ (links γ : ℝ) := (div_le_iff₀ hℓ).2 (by simpa [mul_comm] using hlinks γ)
    calc
      εmin / ℓ * r = εmin * (r / ℓ) := by ring
      _ ≤ εmin * links γ := mul_le_mul_of_nonneg_left hh hmin.le
      _ ≤ E γ - E₀ := hcost γ
  refine ⟨le_ciInf hb, (ciInf_le ⟨εmin / ℓ * r, ?_⟩ trial).trans (htrialCost.trans ?_)⟩
  · rintro _ ⟨γ, rfl⟩
    exact hb γ
  · calc
      εmax * links trial ≤ εmax * (C * r / ℓ + C₀) :=
        mul_le_mul_of_nonneg_left htrial (hmin.le.trans hmax)
      _ = _ := by ring

theorem asymptotic_tension_bracket (a b c σ : ℝ) (ha : 0 < a) (E : ℝ → ℝ)
    (h : ∀ r > 0, a * r ≤ E r ∧ E r ≤ b * r + c)
    (hlim : Tendsto (fun r => E r / r) atTop (𝓝 σ)) :
    0 < σ ∧ a ≤ σ ∧ σ ≤ b := by
  have hc : Tendsto (fun r : ℝ => b + c / r) atTop (𝓝 b) := by
    simpa using (tendsto_const_nhds (x := b)).add
      ((tendsto_const_nhds (x := c)).div_atTop tendsto_id)
  have hlo : a ≤ σ := by
    apply le_of_tendsto_of_tendsto tendsto_const_nhds hlim
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with r hr
    exact (le_div_iff₀ hr).2 (h r hr).1
  refine ⟨ha.trans_le hlo, hlo, le_of_tendsto_of_tendsto hlim hc ?_⟩
  filter_upwards [eventually_gt_atTop (0 : ℝ)] with r hr
  apply (div_le_iff₀ hr).2
  convert (h r hr).2 using 1
  field_simp

end QBDMathlib.Ch17
