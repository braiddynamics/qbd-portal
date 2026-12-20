module

public import QBDMathlib.Ch08.Defs

@[expose] public section

namespace QBDMathlib.Ch08

noncomputable def closureProbability (len : Nat) (branches friction density volume : ℝ) : ℝ :=
  branches⁻¹ ^ (len - 1) * Real.exp (-friction * density * volume)

theorem computational_friction_ratio {k μ ρ V₃ V₄ : ℝ}
    (branches : 1 < k) (friction : 0 ≤ μ) (density : 0 ≤ ρ) (larger : V₃ < V₄) :
    closureProbability 4 k μ ρ V₄ / closureProbability 3 k μ ρ V₃ =
      k⁻¹ * Real.exp (-μ * ρ * (V₄ - V₃)) ∧
    closureProbability 4 k μ ρ V₄ < closureProbability 3 k μ ρ V₃ := by
  have kp := zero_lt_one.trans branches
  have power : k⁻¹ ^ 3 / k⁻¹ ^ 2 = k⁻¹ := by
    field_simp [kp.ne']
  have ratio : closureProbability 4 k μ ρ V₄ / closureProbability 3 k μ ρ V₃ =
      k⁻¹ * Real.exp (-μ * ρ * (V₄ - V₃)) := by
    change (k⁻¹ ^ 3 * Real.exp (-μ * ρ * V₄)) / (k⁻¹ ^ 2 * Real.exp (-μ * ρ * V₃)) = _
    rw [mul_div_mul_comm, power, ← Real.exp_sub]
    congr 2
    ring
  refine ⟨ratio, (div_lt_one (by unfold closureProbability; positivity)).mp ?_⟩
  rw [ratio]
  have expBound : Real.exp (-μ * ρ * (V₄ - V₃)) ≤ 1 := by
    rw [← Real.exp_zero]
    exact Real.exp_le_exp.mpr (by
      rw [neg_mul, neg_mul]
      exact neg_nonpos.mpr (mul_nonneg (mul_nonneg friction density) (sub_nonneg.mpr larger.le)))
  exact (mul_le_mul_of_nonneg_left expBound (inv_nonneg.mpr kp.le)).trans_lt (by
    rw [mul_one, ← one_div]
    exact (div_lt_iff₀ kp).mpr (by simpa using branches))

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.computational_friction_ratio
