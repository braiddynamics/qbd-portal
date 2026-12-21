module

public import QBDMathlib.Ch08.L8_7_3_BosonMassPrediction
public import QBDMathlib.Ch08.L8_7_4_DimensionfulVEVScaling
public import QBDMathlib.Ch08.L8_7_5_TopologicalYukawaIdentity
public import QBDMathlib.Ch08.L8_7_6_SensitivityAndErrorPropagation

@[expose] public section

namespace QBDMathlib.Ch08

theorem emergent_mass_generation (capacity : Nat) {g g' massScale anchor density : ℝ}
    (gPos : 0 < g) (massPos : 0 < massScale) (anchorPos : 0 < anchor)
    (densityPos : 0 < density) (capacityPos : 0 < capacity) :
    let v := geometricReservoir massScale anchor density capacity
    v ^ 2 = 2 * massScale * anchor * density * capacity ∧
    0 < chargedMass g v ∧ wBosonMass g v / zBosonMass g g' v = Real.cos (Real.arctan (g' / g)) ∧
    ∀ mass, yukawa mass v * v / Real.sqrt 2 = mass := by
  change _ ∧ _ ∧ _ ∧ _
  have cap : (0 : ℝ) < capacity := by exact_mod_cast capacityPos
  have vPos : 0 < geometricReservoir massScale anchor density capacity := by
    unfold geometricReservoir
    exact Real.sqrt_pos.mpr (by positivity)
  exact ⟨(dimensionful_vev_scaling capacity massPos anchorPos densityPos.le).1,
    mul_pos (div_pos gPos (by norm_num)) vPos,
    (boson_mass_prediction gPos vPos).2,
    fun mass => topological_yukawa_identity mass vPos.ne'⟩

theorem emergent_neutral_mass_response {scale x dr ds : ℝ} (ρ mixing : ℝ → ℝ)
    (positive : 0 < scale) (densityPos : 0 < ρ x) (below : mixing x < 1)
    (hρ : HasDerivAt ρ dr x) (hs : HasDerivAt mixing ds x) :
    let response := dr / ρ x + ds / (2 * (1 - mixing x))
    HasDerivAt (fun t => Real.log (scale * ρ t / Real.sqrt (1 - mixing t))) response x ∧
    |response| ≤ |dr / ρ x| + |ds / (2 * (1 - mixing x))| :=
  ⟨neutral_log_sensitivity ρ mixing positive densityPos below hρ hs,
    neutral_relative_error_bound (ρ x) (mixing x) dr ds⟩

open QBDMathlib.Ch04 QBDMathlib.Ch05 in
theorem emergent_electroweak_scale {g g' m a conversion : ℝ} {c : Nat}
    (hg : 0 < g) (hm : 0 < m) (ha : 0 < a) (hc : 0 < c) (hconv : conversion ≠ 0) :
    ∃! ρ : ℝ, TranscendentalBalance geometricSelfEnergy frictionCoefficient catalysisCoefficient ρ ∧
      (0.03706 : ℝ) < ρ ∧ ρ < 0.03707 ∧
      deriv (netFlux geometricSelfEnergy frictionCoefficient catalysisCoefficient) ρ ≠ 0 ∧
      let v := geometricReservoir m a ρ c
      v ^ 2 = 2 * m * a * ρ * c ∧
      ρ / v * deriv (fun r => geometricReservoir m a r c) ρ = 1 / 2 ∧
      (neutralMassSqMatrix g g' v).det = 0 ∧
      Matrix.mulVec (neutralMassSqMatrix g g' v) ![g', g] = 0 ∧
      wBosonMass g v / zBosonMass g g' v = Real.cos (Real.arctan (g' / g)) ∧
      (∀ i j : Nat, yukawa (QBDMathlib.Ch07.massFromQuanta conversion i) v /
        yukawa (QBDMathlib.Ch07.massFromQuanta conversion j) v = (i : ℝ) / j) ∧
      (∀ σg σv : ℝ, (((v / 2) * σg) ^ 2 + ((g / 2) * σv) ^ 2) / wBosonMass g v ^ 2 =
        (σg / g) ^ 2 + (σv / v) ^ 2) ∧
      ∀ σρ : ℝ, (deriv (fun r => geometricReservoir m a r c) ρ * σρ / v) ^ 2 =
        (1 / 4) * (σρ / ρ) ^ 2 := by
  obtain ⟨ρ, ⟨hρ, balance, _⟩, unique⟩ := vacuum_stability.2.1
  obtain ⟨lo, hi⟩ := reference_equilibrium_bracket hρ.le balance
  have cap : (0 : ℝ) < c := by exact_mod_cast hc
  have vPos : 0 < geometricReservoir m a ρ c := by unfold geometricReservoir; positivity
  refine ⟨ρ, ⟨balance, lo, hi, equilibrium_jacobian_ne_zero hρ.le, ?_⟩, ?_⟩
  · exact ⟨(dimensionful_vev_scaling c hm ha hρ.le).1,
      geometricReservoir_density_elasticity hm ha hc hρ,
      neutralMassSqMatrix_det_zero _ _ _, photon_massless_eigenvector _ _ _,
      (boson_mass_prediction hg vPos).2, calibrated_yukawa_ratio hconv vPos.ne',
      relative_quadrature_w_mass hg.ne' vPos.ne',
      fun σρ => (relative_quadrature_vev_density hm ha hc hρ σρ).2⟩
  · intro r h
    have positive : 0 < r := by linarith [h.2.1]
    exact unique r ⟨positive, h.1,
      reference_flux_deriv_neg (by unfold geometricSelfEnergy; positivity) positive.le⟩

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.emergent_mass_generation
#print axioms QBDMathlib.Ch08.emergent_neutral_mass_response
#print axioms QBDMathlib.Ch08.emergent_electroweak_scale
