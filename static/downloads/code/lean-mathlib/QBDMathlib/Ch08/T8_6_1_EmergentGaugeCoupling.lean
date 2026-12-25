module

public import QBDMathlib.Ch05.T5_4_2_VacuumStability
public import Mathlib.Analysis.Real.Pi.Bounds
public import QBDMathlib.Ch08.L8_6_2_ProbabilisticCouplingIdentity
public import QBDMathlib.Ch08.L8_6_3_TraceNormalization
public import QBDMathlib.Ch08.L8_6_4_GeometricNormalization
public import QBDMathlib.Ch08.L8_6_5_EntropicDimensionality
public import QBDMathlib.Ch08.L8_6_6_LocalStateSpaceMultiplier

@[expose] public section

namespace QBDMathlib.Ch08

/-- A coupling computed from the registered per-channel weight and spherical measure. -/
noncomputable def emergentCoupling (density : ℝ) : ℝ :=
  Real.sqrt (((2 * Real.pi) * (∫ θ in (0 : ℝ)..Real.pi, Real.sin θ)) *
    (∑ _ : WeakChannel, entropicScale 2 4 * density))

theorem emergent_gauge_coupling {density : ℝ} (nonneg : 0 ≤ density) :
    emergentCoupling density = Real.sqrt (4 * Real.pi * (Real.log 2 / 4) * 7 * density) ∧
    emergentCoupling density ^ 2 = 4 * Real.pi * (Real.log 2 / 4) * 7 * density := by
  have h : emergentCoupling density = Real.sqrt (4 * Real.pi * (Real.log 2 / 4) * 7 * density) := by
    unfold emergentCoupling
    rw [spherical_normalization, local_channel_weight]
    congr 1
    simp [entropicScale]; ring
  refine ⟨h, ?_⟩
  rw [h, Real.sq_sqrt (by positivity)]

theorem emergent_weak_flip_with_normalized_generators {density : ℝ} (nonneg : 0 ≤ density)
    (t : ℝ) (a b : Fin 3) :
    let g := Real.sqrt (4 * Real.pi * (Real.log 2 / 4) * 7 * density)
    ‖weakStep (emergentCoupling density) t 1 0‖ ^ 2 = Real.sin (g * t / 2) ^ 2 ∧
    |Real.sin (g * t / 2) ^ 2 - (g * t / 2) ^ 2| ≤ |g * t / 2| ^ 4 / 3 ∧
    (weakGenerator a * weakGenerator b).trace = if a = b then (1 / 2 : ℂ) else 0 := by
  dsimp only
  rw [(emergent_gauge_coupling nonneg).1]
  exact ⟨probabilistic_coupling_identity _ _, weak_step_fourth_order _, weak_trace_normalization a b⟩

theorem emergent_coupling_at_equilibrium_bracket {ρ : ℝ} (nonneg : 0 ≤ ρ)
    (balance : QBDMathlib.Ch05.TranscendentalBalance QBDMathlib.Ch04.geometricSelfEnergy
      QBDMathlib.Ch04.frictionCoefficient QBDMathlib.Ch04.catalysisCoefficient ρ) :
    (0.7515 : ℝ) < emergentCoupling ρ ∧ emergentCoupling ρ < 0.7518 := by
  obtain ⟨ρlo, ρhi⟩ := QBDMathlib.Ch05.reference_equilibrium_bracket nonneg balance
  obtain ⟨elo, ehi⟩ := entropic_scale_bracket
  have lo : (0.7515 : ℝ) ^ 2 < (4 * Real.pi * entropicScale 2 4 * 7) * ρ := calc
    _ < (4 * (3.141592 : ℝ) * 0.173286 * 7) * 0.03706 := by norm_num
    _ ≤ _ := by gcongr; exact Real.pi_gt_d6.le
  have hi : (4 * Real.pi * entropicScale 2 4 * 7) * ρ < (0.7518 : ℝ) ^ 2 := calc
    _ ≤ (4 * (3.141593 : ℝ) * 0.173287 * 7) * 0.03707 := by
      have entropicPos := entropic_dimensionality.2
      gcongr; exact Real.pi_lt_d6.le
    _ < _ := by norm_num
  have formula : emergentCoupling ρ = Real.sqrt ((4 * Real.pi * entropicScale 2 4 * 7) * ρ) := by
    unfold emergentCoupling
    rw [spherical_normalization, Finset.sum_const, Finset.card_univ, weak_channel_count_from_su2,
      local_state_space_multiplier_from_su2, nsmul_eq_mul]
    push_cast
    congr 1
    ring
  rw [formula, Real.lt_sqrt (by norm_num), Real.sqrt_lt (by positivity) (by norm_num)]
  exact ⟨lo, hi⟩

private theorem emergent_coupling_bracket_of_rational {ρ lo hi : ℝ}
    (hρ : 0 ≤ ρ) (hlo_nn : 0 ≤ lo) (hhi_nn : 0 ≤ hi)
    (hlo : lo ^ 2 < (4 * (3.141592 : ℝ) * 0.173286 * 7) * ρ)
    (hhi : (4 * (3.141593 : ℝ) * 0.173287 * 7) * ρ < hi ^ 2) :
    lo < emergentCoupling ρ ∧ emergentCoupling ρ < hi := by
  obtain ⟨elo, ehi⟩ := entropic_scale_bracket
  have lo_sq : lo ^ 2 < (4 * Real.pi * entropicScale 2 4 * 7) * ρ := calc
    _ < (4 * (3.141592 : ℝ) * 0.173286 * 7) * ρ := hlo
    _ ≤ _ := by gcongr; exact Real.pi_gt_d6.le
  have hi_sq : (4 * Real.pi * entropicScale 2 4 * 7) * ρ < hi ^ 2 := calc
    _ ≤ (4 * (3.141593 : ℝ) * 0.173287 * 7) * ρ := by
      have entropicPos := entropic_dimensionality.2
      gcongr; exact Real.pi_lt_d6.le
    _ < _ := hhi
  have formula : emergentCoupling ρ = Real.sqrt ((4 * Real.pi * entropicScale 2 4 * 7) * ρ) := by
    unfold emergentCoupling
    rw [spherical_normalization, Finset.sum_const, Finset.card_univ, weak_channel_count_from_su2,
      local_state_space_multiplier_from_su2, nsmul_eq_mul]
    push_cast
    congr 1
    ring
  rw [formula, Real.lt_sqrt hlo_nn, Real.sqrt_lt (by positivity) hhi_nn]
  exact ⟨lo_sq, hi_sq⟩

/-- Tight rational brackets for `emergentCoupling` at the Ch. 5 discrete-ensemble density
`ρ = 0.0290 ± 0.0050` (`0.0240`, `0.0290`, `0.0340`). -/
theorem emergent_coupling_discrete_ensemble_bracket :
    ((0.6048 : ℝ) < emergentCoupling (24 / 1000) ∧ emergentCoupling (24 / 1000) < 0.6049) ∧
    ((0.6648 : ℝ) < emergentCoupling (29 / 1000) ∧ emergentCoupling (29 / 1000) < 0.6649) ∧
    ((0.7199 : ℝ) < emergentCoupling (34 / 1000) ∧ emergentCoupling (34 / 1000) < 0.7200) := by
  refine ⟨?_, ?_, ?_⟩
  · exact emergent_coupling_bracket_of_rational (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  · exact emergent_coupling_bracket_of_rational (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  · exact emergent_coupling_bracket_of_rational (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)

/-- The PDG weak coupling `g_exp = 0.6530` lies inside the 1-sigma discrete-ensemble interval
and deviates from the mean prediction at `ρ = 0.0290` by less than 2%. -/
theorem emergent_coupling_pdg_consistency :
    emergentCoupling (24 / 1000) < 653 / 1000 ∧
    (653 / 1000 : ℝ) < emergentCoupling (34 / 1000) ∧
    |emergentCoupling (29 / 1000) - 653 / 1000| / (653 / 1000) < 2 / 100 := by
  obtain ⟨⟨_, h24_hi⟩, ⟨h29_lo, h29_hi⟩, ⟨h34_lo, _⟩⟩ :=
    emergent_coupling_discrete_ensemble_bracket
  refine ⟨by linarith, by linarith, ?_⟩
  rw [abs_of_pos (by linarith)]
  linarith

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.emergent_gauge_coupling
#print axioms QBDMathlib.Ch08.emergent_weak_flip_with_normalized_generators
#print axioms QBDMathlib.Ch08.emergent_coupling_at_equilibrium_bracket
#print axioms QBDMathlib.Ch08.emergent_coupling_discrete_ensemble_bracket
#print axioms QBDMathlib.Ch08.emergent_coupling_pdg_consistency
