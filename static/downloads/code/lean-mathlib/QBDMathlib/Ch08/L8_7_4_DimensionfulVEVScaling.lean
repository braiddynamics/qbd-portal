module

public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import QBDMathlib.Ch08.Defs

@[expose] public section

namespace QBDMathlib.Ch08

theorem dimensionful_vev_scaling {massScale anchor density : ℝ} (capacity : Nat)
    (massPos : 0 < massScale) (anchorPos : 0 < anchor) (densityNonneg : 0 ≤ density) :
    geometricReservoir massScale anchor density capacity ^ 2 =
      2 * massScale * anchor * density * capacity ∧
    geometricReservoir massScale anchor density capacity =
      Real.sqrt (2 * massScale * anchor * capacity) * Real.sqrt density := by
  refine ⟨Real.sq_sqrt (by positivity), ?_⟩
  unfold geometricReservoir
  rw [show 2 * massScale * anchor * density * capacity =
    (2 * massScale * anchor * capacity) * density by ring, Real.sqrt_mul (by positivity)]

theorem geometricReservoir_strictMono_density {m a ρ₁ ρ₂ : ℝ} {c : Nat}
    (hm : 0 < m) (ha : 0 < a) (hc : 0 < c) (h₁ : 0 ≤ ρ₁) (h₁₂ : ρ₁ < ρ₂) :
    geometricReservoir m a ρ₁ c < geometricReservoir m a ρ₂ c := by
  have hc' : (0 : ℝ) < c := by exact_mod_cast hc
  rw [(dimensionful_vev_scaling c hm ha h₁).2,
    (dimensionful_vev_scaling c hm ha (h₁.trans h₁₂.le)).2]
  exact mul_lt_mul_of_pos_left (Real.sqrt_lt_sqrt h₁ h₁₂) (by positivity)

theorem geometricReservoir_hasDerivAt_density {m a ρ : ℝ} {c : Nat}
    (hm : 0 < m) (ha : 0 < a) (hc : 0 < c) (hρ : 0 < ρ) :
    HasDerivAt (fun r => geometricReservoir m a r c) (geometricReservoir m a ρ c / (2 * ρ)) ρ := by
  have hs : Real.sqrt ρ ≠ 0 := (Real.sqrt_pos.mpr hρ).ne'
  have h := (Real.hasDerivAt_sqrt hρ.ne').const_mul (Real.sqrt (2 * m * a * c))
  have coeff : Real.sqrt (2 * m * a * c) * (1 / (2 * Real.sqrt ρ)) =
      geometricReservoir m a ρ c / (2 * ρ) := by
    rw [(dimensionful_vev_scaling c hm ha hρ.le).2]
    field_simp [hs, hρ.ne']
    nlinarith [Real.sq_sqrt hρ.le]
  rw [coeff] at h
  apply h.congr_of_eventuallyEq
  filter_upwards [eventually_gt_nhds hρ] with r hr
  exact (dimensionful_vev_scaling c hm ha hr.le).2

theorem geometricReservoir_density_elasticity {m a ρ : ℝ} {c : Nat}
    (hm : 0 < m) (ha : 0 < a) (hc : 0 < c) (hρ : 0 < ρ) :
    ρ / geometricReservoir m a ρ c *
      deriv (fun r => geometricReservoir m a r c) ρ = 1 / 2 := by
  have hc' : (0 : ℝ) < c := by exact_mod_cast hc
  have hv : 0 < geometricReservoir m a ρ c := by unfold geometricReservoir; positivity
  rw [(geometricReservoir_hasDerivAt_density hm ha hc hρ).deriv]
  field_simp [hv.ne', hρ.ne']

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.dimensionful_vev_scaling
#print axioms QBDMathlib.Ch08.geometricReservoir_strictMono_density
#print axioms QBDMathlib.Ch08.geometricReservoir_hasDerivAt_density
#print axioms QBDMathlib.Ch08.geometricReservoir_density_elasticity
