module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
public import QBDMathlib.Ch08.L8_5_2_ComputationalFrictionRatio
public import QBDMathlib.Ch08.L8_5_3_CouplingProbabilityCorrespondence
public import QBDMathlib.Ch08.L8_5_4_TopologicalComplexityIdentification
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse

@[expose] public section

namespace QBDMathlib.Ch08

noncomputable def weinbergAngle (weak hyper : ℝ) : ℝ :=
  Real.arcsin (Real.sqrt (hyper / (weak + hyper)))

theorem topological_weinberg_angle {weak hyper : ℝ} (positive : 0 < hyper) (ordering : hyper < weak) :
    Real.sin (weinbergAngle weak hyper) ^ 2 = hyper / (weak + hyper) ∧
    0 < Real.sin (weinbergAngle weak hyper) ^ 2 ∧ Real.sin (weinbergAngle weak hyper) ^ 2 < 1 / 2 := by
  have den : 0 < weak + hyper := by linarith
  have half : hyper / (weak + hyper) < 1 / 2 := (div_lt_iff₀ den).2 (by linarith)
  have nonneg := div_nonneg positive.le den.le
  have root : Real.sqrt (hyper / (weak + hyper)) ≤ 1 := by
    rw [← Real.sqrt_one]
    exact Real.sqrt_le_sqrt (by linarith)
  have sine : Real.sin (weinbergAngle weak hyper) ^ 2 = hyper / (weak + hyper) := by
    unfold weinbergAngle
    rw [Real.sin_arcsin (by linarith [Real.sqrt_nonneg (hyper / (weak + hyper))]) root,
      Real.sq_sqrt nonneg]
  exact ⟨sine, sine ▸ div_pos positive den, sine ▸ half⟩

theorem closure_weinberg_angle {k μ ρ V₃ V₄ : ℝ} (branches : 1 < k)
    (friction : 0 ≤ μ) (density : 0 ≤ ρ) (larger : V₃ < V₄) :
    let p₃ := closureProbability 3 k μ ρ V₃
    let p₄ := closureProbability 4 k μ ρ V₄
    Real.sin (weinbergAngle p₃ p₄) ^ 2 = p₄ / (p₃ + p₄) ∧
      0 < Real.sin (weinbergAngle p₃ p₄) ^ 2 ∧ Real.sin (weinbergAngle p₃ p₄) ^ 2 < 1 / 2 := by
  have kp : 0 < k := zero_lt_one.trans branches
  exact topological_weinberg_angle (by unfold closureProbability; positivity)
    (computational_friction_ratio branches friction density larger).2

theorem matched_electroweak_mixing (weak hyper amplitude y : ℂ) (amp : amplitude ≠ 0)
    (hyperNonzero : hyper ≠ 0) (order : ‖hyper * amplitude‖ ^ 2 < ‖weak * amplitude‖ ^ 2) :
    Real.sin (weinbergAngle (‖weak * amplitude‖ ^ 2) (‖hyper * amplitude‖ ^ 2)) ^ 2 =
      ‖hyper‖ ^ 2 / (‖weak‖ ^ 2 + ‖hyper‖ ^ 2) ∧
    generated 2 = su 2 ∧ ∀ A : CMat 2, bracket (y • (1 : CMat 2)) A = 0 := by
  have nonzero : 0 < ‖hyper * amplitude‖ ^ 2 := by
    have := norm_pos_iff.mpr (mul_ne_zero hyperNonzero amp)
    positivity
  have strength : 0 < ‖weak‖ ^ 2 + ‖hyper‖ ^ 2 := by
    have := norm_pos_iff.mpr hyperNonzero
    positivity
  exact ⟨(topological_weinberg_angle nonzero order).1.trans
    (matched_probability_ratio weak hyper amplitude amp strength), electroweak_control_algebras y⟩

theorem electroweak_mixing_bounds {g g' k μ ρ V₃ V₄ : ℝ}
    (branches : 1 < k) (friction : 0 ≤ μ) (density : 0 ≤ ρ) (larger : V₃ < V₄)
    (matched : g' ^ 2 / g ^ 2 = closureProbability 4 k μ ρ V₄ / closureProbability 3 k μ ρ V₃) :
    let θ := Real.arctan (g' / g)
    0 < Real.sin θ ^ 2 ∧ Real.sin θ ^ 2 ≤ 1 / (1 + k) ∧
      Real.sin θ ^ 2 < 1 / 2 ∧ (Real.sin θ ^ 2 < 1 / (1 + k) ↔ 0 < μ * ρ) := by
  have kp : 0 < k := by linarith
  have expPos := Real.exp_pos (-μ * ρ * (V₄ - V₃))
  have ratio := (computational_friction_ratio branches friction density larger).1
  let e := Real.exp (-μ * ρ * (V₄ - V₃))
  have ep : 0 < e := expPos
  have he : e ≤ 1 := by
    apply Real.exp_le_one_iff.mpr
    rw [neg_mul, neg_mul]
    exact neg_nonpos.mpr (mul_nonneg (mul_nonneg friction density) (sub_pos.mpr larger).le)
  have eq : (g' / g) ^ 2 = e / k := by rw [div_pow, matched, ratio]; exact (div_eq_inv_mul _ _).symm
  have sine : Real.sin (Real.arctan (g' / g)) ^ 2 = e / (k + e) := by
    rw [Real.sin_sq_arctan, eq]
    field_simp [kp.ne', show k + e ≠ 0 by positivity, show 1 + e / k ≠ 0 by positivity]
  dsimp only
  rw [sine]
  have p : 0 < k + e := by positivity
  have q : 0 < 1 + k := by positivity
  have bound : e / (k + e) ≤ 1 / (1 + k) := by
    apply (div_le_div_iff₀ p q).2
    nlinarith [mul_nonneg kp.le (sub_nonneg.mpr he)]
  refine ⟨div_pos ep p, bound, bound.trans_lt ((div_lt_iff₀ q).2 (by linarith)), ?_⟩
  rw [div_lt_div_iff₀ p q]
  have algebra : e * (1 + k) < 1 * (k + e) ↔ e < 1 := by
    rw [mul_add, mul_one, one_mul, add_comm k e, add_lt_add_iff_left]
    simpa using (mul_lt_mul_iff_left₀ kp : e * k < 1 * k ↔ e < 1)
  rw [algebra]
  change Real.exp (-μ * ρ * (V₄ - V₃)) < 1 ↔ _
  rw [Real.exp_lt_one_iff, neg_mul, neg_mul, neg_lt_zero]
  exact mul_pos_iff_of_pos_right (sub_pos.mpr larger)

theorem electroweak_mixing_from_matched_channels {g g' k μ ρ V₃ V₄ : ℝ} {amplitude : ℂ}
    (branches : 1 < k) (friction : 0 ≤ μ) (density : 0 ≤ ρ) (larger : V₃ < V₄)
    (amp : amplitude ≠ 0)
    (weak : ‖(g : ℂ) * amplitude‖ ^ 2 = closureProbability 3 k μ ρ V₃)
    (hyper : ‖(g' : ℂ) * amplitude‖ ^ 2 = closureProbability 4 k μ ρ V₄) :
    let θ := Real.arctan (g' / g)
    (0 < Real.sin θ ^ 2 ∧ Real.sin θ ^ 2 ≤ 1 / (1 + k) ∧ Real.sin θ ^ 2 < 1 / 2 ∧
      (Real.sin θ ^ 2 < 1 / (1 + k) ↔ 0 < μ * ρ)) ∧ su 2 ⊓ u1Center 2 = ⊥ := by
  have matched : g' ^ 2 / g ^ 2 =
      closureProbability 4 k μ ρ V₄ / closureProbability 3 k μ ρ V₃ := by
    rw [← weak, ← hyper, coupling_probability_correspondence, coupling_probability_correspondence]
    simp only [Complex.norm_real, Real.norm_eq_abs, sq_abs]
    exact (mul_div_mul_right _ _ (pow_ne_zero _ (norm_ne_zero_iff.mpr amp))).symm
  exact ⟨electroweak_mixing_bounds branches friction density larger matched, u2_center_inf⟩

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.topological_weinberg_angle
#print axioms QBDMathlib.Ch08.closure_weinberg_angle
#print axioms QBDMathlib.Ch08.matched_electroweak_mixing
#print axioms QBDMathlib.Ch08.electroweak_mixing_bounds
#print axioms QBDMathlib.Ch08.electroweak_mixing_from_matched_channels
