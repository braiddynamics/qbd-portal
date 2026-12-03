module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Topology.Algebra.Order.Field
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

open Filter
open scoped Topology

def localDensity (ρ₀ cρ N : ℝ) : ℝ := ρ₀ + cρ * N

def topologyStress (ρ₀ cρ κσ N : ℝ) : ℝ := κσ * localDensity ρ₀ cρ N

def vacuumExcessStress (cσ cρ ρstar N : ℝ) : ℝ := cσ * (cρ * N - ρstar)

theorem vacuum_excess_stress_limit (cσ cρ ρstar : ℝ) :
    Tendsto (fun N => vacuumExcessStress cσ cρ ρstar N / N) atTop (𝓝 (cσ * cρ)) := by
  have h : Tendsto (fun N : ℝ => cσ * cρ - (cσ * ρstar) * N⁻¹) atTop (𝓝 (cσ * cρ)) := by
    simpa using tendsto_const_nhds.sub (tendsto_inv_atTop_zero.const_mul (cσ * ρstar))
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop (0 : ℝ)] with N hN
  unfold vacuumExcessStress
  field_simp

theorem vacuum_excess_stress_bounds {cσ cρ ρstar N : ℝ} (hσ : 0 < cσ) (hρ : 0 < cρ)
    (hstar : 0 ≤ ρstar) (hN : 2 * ρstar / cρ ≤ N) :
    (cσ * cρ / 2) * N ≤ vacuumExcessStress cσ cρ ρstar N ∧
      vacuumExcessStress cσ cρ ρstar N ≤ cσ * cρ * N := by
  have hlo := (div_le_iff₀ hρ).1 hN
  unfold vacuumExcessStress
  constructor
  · nlinarith [mul_le_mul_of_nonneg_left hlo hσ.le]
  · nlinarith [mul_nonneg hσ.le hstar]

theorem density_stress_scaling (ρ₀ : ℝ) {cρ κσ : ℝ} (hc : 0 < cρ) (hκ : 0 < κσ) :
    StrictMono (localDensity ρ₀ cρ) ∧ StrictMono (topologyStress ρ₀ cρ κσ) ∧
    ∀ N h : ℝ, topologyStress ρ₀ cρ κσ N = κσ * ρ₀ + (κσ * cρ) * N ∧
      topologyStress ρ₀ cρ κσ (N + h) - topologyStress ρ₀ cρ κσ N = κσ * cρ * h := by
  have densityMono : StrictMono (localDensity ρ₀ cρ) :=
    fun _ _ h => add_lt_add_right (mul_lt_mul_of_pos_left h hc) ρ₀
  refine ⟨densityMono, fun _ _ h => mul_lt_mul_of_pos_left (densityMono h) hκ, ?_⟩
  intro N h
  constructor <;> unfold topologyStress localDensity <;> ring

end

end QBDMathlib.Ch09
