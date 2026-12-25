module

public import QBDMathlib.Ch09.L9_6_4_SeesawDynamics
public import QBDMathlib.Ch09.L9_6_5_ComplexityDensityScaling
public import QBDMathlib.Ch09.L9_6_6_FrictionSuppressionLimit
public import QBDMathlib.Ch09.L9_6_7_CriticalComplexityBalance
public import QBDMathlib.Ch09.L9_6_8_PlanckAnchor
public import QBD.Ch09.L9_6_3_NeutralityVerification

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

open QBD.Ch09
open scoped Matrix BigOperators

def casimir {ι : Type*} [Fintype ι] {n : ℕ} (T : ι → Matrix (Fin n) (Fin n) ℂ) :
    Matrix (Fin n) (Fin n) ℂ := ∑ a, T a * T a

theorem casimir_quadratic_form {ι : Type*} [Fintype ι] {n : ℕ}
    (T : ι → Matrix (Fin n) (Fin n) ℂ) (hT : ∀ a, (T a).conjTranspose = T a)
    (s : Fin n → ℂ) :
    (star s ⬝ᵥ (casimir T *ᵥ s)).re = ∑ a, ∑ i, Complex.normSq ((T a *ᵥ s) i) := by
  rw [casimir, Matrix.sum_mulVec, dotProduct_sum, Complex.re_sum]
  apply Finset.sum_congr rfl
  intro a _
  have hstar : star (T a *ᵥ s) = star s ᵥ* T a := by rw [Matrix.star_mulVec, hT a]
  rw [← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, ← hstar, dotProduct, Complex.re_sum]
  apply Finset.sum_congr rfl
  intro i _
  simp [← Complex.normSq_eq_conj_mul_self]

theorem gauge_singlet_iff_casimir_zero {ι : Type*} [Fintype ι] {n : ℕ}
    (T : ι → Matrix (Fin n) (Fin n) ℂ) (hT : ∀ a, (T a).conjTranspose = T a)
    (s : Fin n → ℂ) :
    (∀ a, T a *ᵥ s = 0) ↔ casimir T *ᵥ s = 0 := by
  constructor
  · intro h
    simp [casimir, Matrix.sum_mulVec, ← Matrix.mulVec_mulVec, h]
  · intro h a
    have hz : ∑ a, ∑ i, Complex.normSq ((T a *ᵥ s) i) = 0 := by
      rw [← casimir_quadratic_form T hT s, h]
      simp
    have ha := (Finset.sum_eq_zero_iff_of_nonneg
      (fun a _ => Finset.sum_nonneg (fun i _ => Complex.normSq_nonneg ((T a *ᵥ s) i)))).mp
      hz a (Finset.mem_univ a)
    funext i
    exact Complex.normSq_eq_zero.mp
      ((Finset.sum_eq_zero_iff_of_nonneg (fun i _ => Complex.normSq_nonneg ((T a *ᵥ s) i))).mp
        ha i (Finset.mem_univ i))

def matchedHeavyMass : ℝ := 2.36 * 10 ^ 16

def matchedAnchorPrefactor : ℝ := matchedHeavyMass / anchoredMass 1 2.76 0.40

def benchmarkLightEv (y : ℝ) : ℝ := 10 ^ 9 * seesawLight (y * 246) matchedHeavyMass

theorem matched_anchor :
    anchoredMass matchedAnchorPrefactor 2.76 0.40 = matchedHeavyMass := by
  have hp : planckMass ≠ 0 := by norm_num [planckMass]
  have he : Real.exp (-(2.76 / 0.40 : ℝ)) ≠ 0 := Real.exp_ne_zero _
  unfold matchedAnchorPrefactor anchoredMass
  field_simp

theorem neutrino_benchmark_enclosures :
    (0.00064105 < benchmarkLightEv 0.50 ∧ benchmarkLightEv 0.50 < 0.00064107) ∧
    (0.00256423 < benchmarkLightEv 1 ∧ benchmarkLightEv 1 < 0.00256425) := by
  have h₁ := seesaw_sandwich (d := (0.50 : ℝ) * 246) (M := matchedHeavyMass)
    (by norm_num) (by norm_num [matchedHeavyMass])
  have h₂ := seesaw_sandwich (d := (1 : ℝ) * 246) (M := matchedHeavyMass)
    (by norm_num) (by norm_num [matchedHeavyMass])
  unfold benchmarkLightEv
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · calc
      _ < (10 : ℝ)^9 * (((0.50 : ℝ) * 246)^2 /
          (matchedHeavyMass + ((0.50 : ℝ) * 246)^2 / matchedHeavyMass)) := by norm_num [matchedHeavyMass]
      _ ≤ _ := mul_le_mul_of_nonneg_left h₁.1 (by positivity)
  · exact (mul_lt_mul_of_pos_left h₁.2 (by positivity : 0 < (10 : ℝ)^9)).trans
      (by norm_num [matchedHeavyMass])
  · calc
      _ < (10 : ℝ)^9 * (((1 : ℝ) * 246)^2 /
          (matchedHeavyMass + ((1 : ℝ) * 246)^2 / matchedHeavyMass)) := by norm_num [matchedHeavyMass]
      _ ≤ _ := mul_le_mul_of_nonneg_left h₂.1 (by positivity)
  · exact (mul_lt_mul_of_pos_left h₂.2 (by positivity : 0 < (10 : ℝ)^9)).trans
      (by norm_num [matchedHeavyMass])

theorem neutrino_mass_mechanism (wPlus wMinus : Int) (foldCost massPerUnit : Nat)
    (opposite : wMinus = -wPlus) (hf : 0 < foldCost) (hm : 0 < massPerUnit)
    (ρ₀ : ℝ) {cρ κσ r : ℝ} (hc : 0 < cρ) (hκ : 0 < κσ) (hr : 0 < r) (hr₁ : r < 1) :
    wPlus + wMinus = 0 ∧ 0 < massPerUnit * foldCost ∧
    StrictMono (topologyStress ρ₀ cρ κσ) ∧
    (∀ σ, criticalStress (2 / 5) r < σ ↔ syndromeFriction (2 / 5) σ < r) ∧
    (∃! x, 1 / (2 / 5 : ℝ) < x ∧ complexityBalance (2 / 5) x = 1 / 2 ∧ 6.35 < x ∧ x < 6.37) ∧
    (1.22 * (10 : ℝ)^16 < anchoredMass 1 2.76 0.40 ∧
      anchoredMass 1 2.76 0.40 < 1.24 * (10 : ℝ)^16) ∧
    anchoredMass matchedAnchorPrefactor 2.76 0.40 = matchedHeavyMass ∧
    (0.00064105 < benchmarkLightEv 0.50 ∧ benchmarkLightEv 0.50 < 0.00064107) ∧
    (0.00256423 < benchmarkLightEv 1 ∧ benchmarkLightEv 1 < 0.00256425) := by
  have hμ : (0 : ℝ) < 2 / 5 := by norm_num
  have hμe : (2 / 5 : ℝ) < 2 / Real.exp 1 := by
    apply (lt_div_iff₀ (Real.exp_pos _)).2
    have he : Real.exp 1 < 5 := lt_trans Real.exp_one_lt_three (by norm_num)
    linarith
  obtain ⟨x, hx, hu⟩ := complexity_upper_root hμ hμe
  have hfold := folded_writhe_and_mass wPlus wMinus foldCost massPerUnit opposite hf hm
  refine ⟨hfold.1, hfold.2, (density_stress_scaling ρ₀ hc hκ).2.1,
    (friction_threshold hμ hr hr₁).2.1, ?_, planck_anchor_enclosure, matched_anchor,
    neutrino_benchmark_enclosures.1, neutrino_benchmark_enclosures.2⟩
  exact ⟨x, ⟨hx.1, hx.2, complexity_root_enclosure hx.1 hx.2⟩, fun y hy => hu y ⟨hy.1, hy.2.1⟩⟩

/-- Strict rational enclosures for the low-Yukawa (`y = 0.01, 0.10`) benchmark light neutrino
masses in eV, derived from the two-state seesaw sandwich. -/
theorem neutrino_low_yukawa_enclosures :
    (256423 / (10 : ℝ) ^ 12 < benchmarkLightEv (1 / 100) ∧
      benchmarkLightEv (1 / 100) < 256424 / (10 : ℝ) ^ 12) ∧
    (256423 / (10 : ℝ) ^ 10 < benchmarkLightEv (1 / 10) ∧
      benchmarkLightEv (1 / 10) < 256424 / (10 : ℝ) ^ 10) := by
  have h₁ := seesaw_sandwich (d := ((1 / 100 : ℝ) * 246)) (M := matchedHeavyMass)
    (by norm_num) (by norm_num [matchedHeavyMass])
  have h₂ := seesaw_sandwich (d := ((1 / 10 : ℝ) * 246)) (M := matchedHeavyMass)
    (by norm_num) (by norm_num [matchedHeavyMass])
  unfold benchmarkLightEv
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · calc
      _ < (10 : ℝ) ^ 9 * (((1 / 100 : ℝ) * 246) ^ 2 /
          (matchedHeavyMass + ((1 / 100 : ℝ) * 246) ^ 2 / matchedHeavyMass)) := by
            norm_num [matchedHeavyMass]
      _ ≤ _ := mul_le_mul_of_nonneg_left h₁.1 (by positivity)
  · exact (mul_lt_mul_of_pos_left h₁.2 (by positivity : 0 < (10 : ℝ) ^ 9)).trans
      (by norm_num [matchedHeavyMass])
  · calc
      _ < (10 : ℝ) ^ 9 * (((1 / 10 : ℝ) * 246) ^ 2 /
          (matchedHeavyMass + ((1 / 10 : ℝ) * 246) ^ 2 / matchedHeavyMass)) := by
            norm_num [matchedHeavyMass]
      _ ≤ _ := mul_le_mul_of_nonneg_left h₂.1 (by positivity)
  · exact (mul_lt_mul_of_pos_left h₂.2 (by positivity : 0 < (10 : ℝ) ^ 9)).trans
      (by norm_num [matchedHeavyMass])

/-- Rational enclosure on the matched Planck-anchor prefactor `A = M_R / anchoredMass 1 2.76 0.40`,
derived directly from `planck_anchor_enclosure`. -/
theorem matched_anchor_prefactor_enclosure :
    (1.90 : ℝ) < matchedAnchorPrefactor ∧ matchedAnchorPrefactor < 1.94 := by
  have ⟨hlo, hhi⟩ := planck_anchor_enclosure
  have hu : 0 < anchoredMass 1 2.76 0.40 := by linarith
  unfold matchedAnchorPrefactor
  constructor
  · apply (lt_div_iff₀ hu).2
    unfold matchedHeavyMass
    linarith
  · apply (div_lt_iff₀ hu).2
    unfold matchedHeavyMass
    linarith

/-- Small-ratio relative error bound for the leading seesaw approximation `d^2 / M` when
`0 < y ≤ 1`, bounded uniformly by `1.09e-28`. -/
theorem seesaw_relative_error_bound {y : ℝ} (hy₀ : 0 < y) (hy₁ : y ≤ 1) :
    let d := y * 246
    let M := matchedHeavyMass
    0 ≤ (d ^ 2 / M - seesawLight d M) / (d ^ 2 / M) ∧
    (d ^ 2 / M - seesawLight d M) / (d ^ 2 / M) ≤ (d / M) ^ 2 ∧
    (d / M) ^ 2 < 109 / (10 : ℝ) ^ 30 := by
  intro d M
  have hd : 0 < d := by positivity
  have hM : 0 < M := by norm_num [M, matchedHeavyMass]
  have hlead : 0 < d ^ 2 / M := by positivity
  obtain ⟨hnn, herr⟩ := seesaw_light_error hd hM
  refine ⟨div_nonneg hnn hlead.le, ?_, ?_⟩
  · calc
      (d ^ 2 / M - seesawLight d M) / (d ^ 2 / M)
          ≤ (d ^ 4 / M ^ 3) / (d ^ 2 / M) := div_le_div_of_nonneg_right herr hlead.le
      _ = (d / M) ^ 2 := by field_simp [hd.ne', hM.ne']
  · have hratio : d / M ≤ 246 / M := div_le_div_of_nonneg_right (by linarith) hM.le
    calc
      (d / M) ^ 2 ≤ (246 / M) ^ 2 := pow_le_pow_left₀ (by positivity) hratio 2
      _ < 109 / (10 : ℝ) ^ 30 := by norm_num [M, matchedHeavyMass]

/-- Rational bracket on the atmospheric neutrino mass-splitting scale `sqrt(2.4e-3) eV`. -/
theorem atmospheric_scale_enclosure :
    (489 : ℝ) / 10000 < Real.sqrt (24 / 10000) ∧
      Real.sqrt (24 / 10000) < (490 : ℝ) / 10000 := by
  constructor
  · exact (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  · exact (Real.sqrt_lt (by norm_num) (by norm_num)).2 (by norm_num)

#print axioms neutrino_low_yukawa_enclosures
#print axioms matched_anchor_prefactor_enclosure
#print axioms seesaw_relative_error_bound
#print axioms atmospheric_scale_enclosure

end

end QBDMathlib.Ch09
