module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

def localDensity (ρ₀ cρ N : ℝ) : ℝ := ρ₀ + cρ * N

def topologyStress (ρ₀ cρ κσ N : ℝ) : ℝ := κσ * localDensity ρ₀ cρ N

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
