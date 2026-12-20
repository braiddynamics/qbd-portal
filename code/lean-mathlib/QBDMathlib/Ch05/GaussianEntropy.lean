module

public import Mathlib.Probability.Distributions.Gaussian.Multivariate
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

@[expose] public section

open MeasureTheory ProbabilityTheory Matrix Set
open scoped ENNReal
open scoped BigOperators NNReal

namespace QBDMathlib.Ch05

noncomputable section

private theorem standard_log_density (x : ℝ) :
    -Real.log (gaussianPDFReal 0 1 x) =
      Real.log (2 * Real.pi) / 2 + x ^ 2 / 2 := by
  have hp : 0 < 2 * Real.pi := by positivity
  rw [gaussianPDFReal_def]
  simp only [NNReal.coe_one, mul_one, sub_zero]
  rw [Real.log_mul (by positivity) (Real.exp_pos _).ne', Real.log_inv,
    Real.log_sqrt hp.le, Real.log_exp]
  ring

private theorem standard_gaussian_second_moment_measure :
    (∫ x : ℝ, x ^ 2 ∂gaussianReal 0 1) = 1 := by
  have h := variance_id_gaussianReal (μ := 0) (v := 1)
  rw [variance_eq_integral measurable_id.aemeasurable] at h
  simpa [integral_id_gaussianReal] using h

theorem standard_gaussian_normalization :
    (∫ x : ℝ, gaussianPDFReal 0 1 x) = 1 :=
  integral_gaussianPDFReal_eq_one 0 one_ne_zero

theorem standard_gaussian_second_moment :
    (∫ x : ℝ, x ^ 2 * gaussianPDFReal 0 1 x) = 1 := by
  have h := standard_gaussian_second_moment_measure
  rw [integral_gaussianReal_eq_integral_smul (μ := 0) (v := 1) one_ne_zero] at h
  simpa [smul_eq_mul, mul_comm] using h

private theorem standard_square_integrable :
    Integrable (fun x : ℝ => x ^ 2) (gaussianReal 0 1) := by
  have h := (memLp_id_gaussianReal (μ := 0) (v := 1) 2).integrable_sq
  simpa using h

theorem standard_gaussian_entropy :
    (∫ x : ℝ, -(gaussianPDFReal 0 1 x * Real.log (gaussianPDFReal 0 1 x))) =
      Real.log (2 * Real.pi * Real.exp 1) / 2 := by
  have h : (∫ x : ℝ, -Real.log (gaussianPDFReal 0 1 x) ∂gaussianReal 0 1) =
      Real.log (2 * Real.pi * Real.exp 1) / 2 := by
    simp_rw [standard_log_density]
    rw [integral_add (integrable_const _) (standard_square_integrable.div_const _),
      integral_div (2 : ℝ) (fun x : ℝ => x ^ 2), integral_const, standard_gaussian_second_moment_measure,
      Real.log_mul (by positivity) (Real.exp_pos _).ne', Real.log_exp]
    simp; ring
  rw [integral_gaussianReal_eq_integral_smul (μ := 0) (v := 1) one_ne_zero] at h
  simpa [smul_eq_mul, mul_neg] using h

/-- The centered Gaussian on coordinates with covariance factor L. -/
def gaussianFactorLaw {I : Type*} [Fintype I] [DecidableEq I] (L : Matrix I I ℝ) :
    Measure (I → ℝ) :=
  (Measure.pi (fun _ : I => gaussianReal 0 1)).map (toLin' L)

/-- Change-of-variables density of the Gaussian with invertible covariance factor L. -/
def gaussianFactorPDF {I : Type*} [Fintype I] [DecidableEq I] (L : Matrix I I ℝ)
    (y : I → ℝ) : ℝ :=
  (∏ i, gaussianPDFReal 0 1 ((toLin' L⁻¹) y i)) / |L.det|

private theorem product_gaussian_density {I : Type*} [Fintype I] :
    Measure.pi (fun _ : I => gaussianReal 0 1) =
      volume.withDensity (fun x : I → ℝ => ENNReal.ofReal (∏ i, gaussianPDFReal 0 1 (x i))) := by
  apply Measure.pi_eq
  intro s hs
  let f (i : I) := (s i).indicator (gaussianPDFReal 0 1)
  have fn (i : I) (x : ℝ) : 0 ≤ f i x := by
    by_cases hx : x ∈ s i <;> simp [f, hx, gaussianPDFReal_nonneg]
  have fi (i : I) : Integrable (f i) volume :=
    (integrable_gaussianPDFReal _ _).indicator (hs i)
  have indicatorEq (x : I → ℝ) :
      (univ.pi s).indicator (fun x => ENNReal.ofReal (∏ i, gaussianPDFReal 0 1 (x i))) x =
        ENNReal.ofReal (∏ i, f i (x i)) := by
    by_cases mem : x ∈ univ.pi s
    · rw [indicator_of_mem mem]
      congr 1
      apply Finset.prod_congr rfl
      intro i _
      rw [show f i (x i) = _ from indicator_of_mem (mem i (mem_univ i)) _]
    · rw [indicator_of_notMem mem]
      have miss : ∃ i, x i ∉ s i := by simpa [mem_pi] using mem
      obtain ⟨i, hi⟩ := miss
      rw [Finset.prod_eq_zero (Finset.mem_univ i) (indicator_of_notMem hi _), ENNReal.ofReal_zero]
  rw [withDensity_apply _ (MeasurableSet.univ_pi hs), ← lintegral_indicator (MeasurableSet.univ_pi hs)]
  simp_rw [indicatorEq]
  rw [← ofReal_integral_eq_lintegral_ofReal
    (by rw [volume_pi]; exact Integrable.fintype_prod fi)
    (ae_of_all _ fun x => Finset.prod_nonneg fun i _ => fn i (x i)),
    integral_fintype_prod_volume_eq_prod,
    ENNReal.ofReal_prod_of_nonneg (fun i _ => integral_nonneg (fn i))]
  apply Finset.prod_congr rfl
  intro i _
  rw [gaussianReal_of_var_ne_zero _ one_ne_zero, withDensity_apply _ (hs i),
    ← lintegral_indicator (hs i)]
  rw [ofReal_integral_eq_lintegral_ofReal (fi i) (ae_of_all _ (fn i))]
  apply lintegral_congr
  intro x
  by_cases hx : x ∈ s i <;> simp [f, hx, gaussianPDF]

/-- The density is obtained by the determinant Jacobian of the invertible
linear image of the independent standard normal coordinates. -/
theorem gaussian_factor_density {I : Type*} [Fintype I] [DecidableEq I]
    (L : Matrix I I ℝ) (invertible : IsUnit L.det) :
    gaussianFactorLaw L = volume.withDensity (fun y => ENNReal.ofReal (gaussianFactorPDF L y)) := by
  let f : (I → ℝ) → (I → ℝ) := toLin' L
  let g (y : I → ℝ) := ENNReal.ofReal (∏ i, gaussianPDFReal 0 1 ((toLin' L⁻¹) y i))
  have fm : Measurable f := by dsimp [f]; fun_prop
  have gm : Measurable g := by dsimp [g]; fun_prop
  have inverse (x : I → ℝ) : toLin' L⁻¹ (f x) = x := by
    change L⁻¹ *ᵥ (L *ᵥ x) = x
    rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ invertible, Matrix.one_mulVec]
  have mapVol : Measure.map f volume = ENNReal.ofReal (|L.det|⁻¹) • volume := by
    simpa [f, abs_inv] using Real.map_matrix_volume_pi_eq_smul_volume_pi (M := L) invertible.ne_zero
  apply Measure.ext
  intro s hs
  change Measure.map f (Measure.pi (fun _ : I => gaussianReal 0 1)) s = _
  rw [product_gaussian_density, Measure.map_apply fm hs,
    withDensity_apply _ (fm hs), withDensity_apply _ hs]
  have lh : (∫⁻ x in f ⁻¹' s, ENNReal.ofReal (∏ i, gaussianPDFReal 0 1 (x i))) =
      ∫⁻ y in s, g y ∂Measure.map f volume := by
    rw [← lintegral_indicator (fm hs), ← lintegral_indicator hs,
      lintegral_map (gm.indicator hs) fm]
    apply lintegral_congr
    intro x
    by_cases hx : f x ∈ s
    · rw [indicator_of_mem hx]
      dsimp only [g]
      rw [inverse]
      exact indicator_of_mem (show x ∈ f ⁻¹' s from hx) _
    · rw [indicator_of_notMem hx]
      exact indicator_of_notMem (show x ∉ f ⁻¹' s from hx) _
  rw [lh, mapVol, Measure.restrict_smul, lintegral_smul_measure, smul_eq_mul, ← lintegral_const_mul _ gm]
  apply lintegral_congr
  intro y
  rw [gaussianFactorPDF, div_eq_inv_mul, ENNReal.ofReal_mul (by positivity)]

/-- Differential entropy as the expectation of negative log density. -/
def gaussianFactorEntropy {I : Type*} [Fintype I] [DecidableEq I] (L : Matrix I I ℝ) : ℝ :=
  ∫ y, -Real.log (gaussianFactorPDF L y) ∂gaussianFactorLaw L

set_option maxHeartbeats 1800000 in
theorem gaussian_factor_entropy {I : Type*} [Fintype I] [DecidableEq I]
    (L : Matrix I I ℝ) (invertible : IsUnit L.det) :
    gaussianFactorEntropy L =
      Real.log ((2 * Real.pi * Real.exp 1) ^ Fintype.card I * (L * L.transpose).det) / 2 := by
  let m : Measure (I → ℝ) := Measure.pi (fun _ : I => gaussianReal 0 1)
  have hnonzero : L.det ≠ 0 := invertible.ne_zero
  have leftInverse (x : I → ℝ) : (toLin' L⁻¹) ((toLin' L) x) = x := by
    rw [← LinearMap.comp_apply, ← Matrix.toLin'_mul, Matrix.nonsing_inv_mul _ invertible]
    simp
  have logAt (x : I → ℝ) : -Real.log (gaussianFactorPDF L ((toLin' L) x)) =
      (∑ i : I, (Real.log (2 * Real.pi) / 2 + (x i) ^ 2 / 2)) + Real.log |L.det| := by
    unfold gaussianFactorPDF
    rw [leftInverse, Real.log_div
      (Finset.prod_ne_zero_iff.mpr fun i _ => (gaussianPDFReal_pos 0 1 _ one_ne_zero).ne')
      (abs_ne_zero.mpr hnonzero),
      Real.log_prod (fun i _ => (gaussianPDFReal_pos 0 1 _ one_ne_zero).ne')]
    simp_rw [← standard_log_density, Finset.sum_neg_distrib]
    ring
  have integ (i : I) :
      Integrable (fun x : I → ℝ => Real.log (2 * Real.pi) / 2 + (x i) ^ 2 / 2) m := by
    apply (integrable_const _).add
    exact ((measurePreserving_eval (fun _ : I => gaussianReal 0 1) i).integrable_comp
      (by fun_prop)).mpr standard_square_integrable |>.div_const _
  have expect (i : I) :
      (∫ x : I → ℝ, (Real.log (2 * Real.pi) / 2 + (x i) ^ 2 / 2) ∂m) =
        Real.log (2 * Real.pi * Real.exp 1) / 2 := by
    change (∫ x, (fun y : ℝ => Real.log (2 * Real.pi) / 2 + y ^ 2 / 2) (x i) ∂m) = _
    change (∫ x, (fun y : ℝ => Real.log (2 * Real.pi) / 2 + y ^ 2 / 2) (x i)
      ∂Measure.pi (fun _ : I => gaussianReal 0 1)) = _
    rw [integral_comp_eval (X := fun _ : I => ℝ) (μ := fun _ : I => gaussianReal 0 1) (i := i) (f := fun y : ℝ => Real.log (2 * Real.pi) / 2 + y ^ 2 / 2)
      (by fun_prop), integral_add (integrable_const _) (standard_square_integrable.div_const _),
      integral_div (2 : ℝ) (fun x : ℝ => x ^ 2), integral_const, standard_gaussian_second_moment_measure,
      Real.log_mul (by positivity) (Real.exp_pos _).ne', Real.log_exp]
    simp; ring
  unfold gaussianFactorEntropy gaussianFactorLaw
  change (∫ y, -Real.log (gaussianFactorPDF L y) ∂m.map (toLin' L)) = _
  have measurableLog : Measurable (fun y => -Real.log (gaussianFactorPDF L y)) :=
    (Real.measurable_log.comp (by unfold gaussianFactorPDF; fun_prop)).neg
  rw [integral_map (by fun_prop) measurableLog.aestronglyMeasurable]
  simp_rw [logAt]
  rw [integral_add (integrable_finsetSum _ fun i _ => integ i) (integrable_const _),
    integral_finsetSum _ (fun i _ => integ i)]
  simp_rw [expect]
  rw [Matrix.det_mul, Matrix.det_transpose, ← sq, ← sq_abs L.det,
    Real.log_mul (show (2 * Real.pi * Real.exp 1) ^ Fintype.card I ≠ 0 by positivity)
      (show |L.det| ^ 2 ≠ 0 by positivity), Real.log_pow, Real.log_pow]
  simp [integral_const, nsmul_eq_mul]; ring

end

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.standard_gaussian_normalization
#print axioms QBDMathlib.Ch05.standard_gaussian_second_moment
#print axioms QBDMathlib.Ch05.standard_gaussian_entropy
#print axioms QBDMathlib.Ch05.gaussian_factor_entropy
#print axioms QBDMathlib.Ch05.gaussian_factor_density
