module

public import QBDMathlib.Ch16.SourcedTransformBalls

@[expose] public section

namespace QBDMathlib.Ch16.Sourced.Balls
open Filter MeasureTheory Matrix Set BoundedContinuousFunction
open scoped Topology NNReal ENNReal
noncomputable section

variable {n : ℕ} {μ : Measure (Half n)} {f : Half n → ℝ}

def part (μ : Measure (Half n)) (f : Half n → ℝ) :=
  μ.withDensity (fun p => ENNReal.ofReal (f p))

theorem part_finite (hf : Integrable f μ) : IsFiniteMeasure (part μ f) :=
  isFiniteMeasure_withDensity_ofReal hf.2

/-- Equality of the complete squared-distance distributions for the two
finite parts of the signed density. -/
theorem distance_law (hf : Integrable f μ) (c : Space n)
    (hw : ∀ t > 0, weighted μ f c t = 0) :
    (part μ f).map (square c) = (part μ (-f)).map (square c) := by
  let := part_finite hf
  let := part_finite hf.neg
  apply Measure.ext_of_Iic
  intro t
  have hs : MeasurableSet (disk c t) :=
    measurableSet_le (square_continuous c).measurable measurable_const
  rw [Measure.map_apply (square_continuous c).measurable measurableSet_Iic,
      Measure.map_apply (square_continuous c).measurable measurableSet_Iic]
  change part μ f (disk c t) = part μ (-f) (disk c t)
  apply (ENNReal.toReal_eq_toReal_iff' (measure_ne_top _ _) (measure_ne_top _ _)).mp
  have e := unweighted hf c hw t
  rw [integral_eq_lintegral_pos_part_sub_lintegral_neg_part hf.integrableOn, sub_eq_zero] at e
  rw [part, part, withDensity_apply _ hs, withDensity_apply _ hs]
  exact e

/-- Transfer along squared distance. No interchange of improper iterated
integrals is needed. -/
theorem gaussian_eq {ν ν' : Measure (Half n)} (c : Space n) (s : ℝ)
    (h : ν.map (square c) = ν'.map (square c)) :
    (∫ p, Real.exp (-s * square c p) ∂ν) = ∫ p, Real.exp (-s * square c p) ∂ν' := by
  have hc : Continuous (fun t : ℝ => Real.exp (-s * t)) := by fun_prop
  rw [← integral_map (square_continuous c).measurable.aemeasurable hc.aestronglyMeasurable,
    ← integral_map (square_continuous c).measurable.aemeasurable hc.aestronglyMeasurable, h]

theorem exp_bound (c : Space n) {s : ℝ} (hs : 0 ≤ s) (p : Half n) :
    ‖Real.exp (-s * square c p)‖ ≤ 1 := by
  rw [Real.norm_of_nonneg (Real.exp_pos _).le, Real.exp_le_one_iff]
  exact mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hs) (square_pos c p).le

theorem gaussian_zero (hf : Integrable f μ) (c : Space n)
    (hw : ∀ t > 0, weighted μ f c t = 0) {s : ℝ} (hs : 0 ≤ s) :
    (∫ p, Real.exp (-s * square c p) * f p ∂μ) = 0 := by
  let g := fun p => Real.exp (-s * square c p)
  have hg : Continuous g := (continuous_const.mul (square_continuous c)).rexp
  have pos (v : Half n → ℝ) (hv : Integrable v μ) :
      (∫ p, g p ∂part μ v) = ∫ p, g p * max (v p) 0 ∂μ := by
    unfold part
    rw [integral_withDensity_eq_integral_toReal_smul₀ hv.1.aemeasurable.ennreal_ofReal
      (Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)]
    apply integral_congr_ae
    filter_upwards with p
    rw [smul_eq_mul, mul_comm]
    by_cases h : 0 ≤ v p
    · rw [ENNReal.toReal_ofReal h, max_eq_left h]
    · rw [ENNReal.ofReal_of_nonpos (le_of_not_ge h), ENNReal.toReal_zero,
        max_eq_right (le_of_not_ge h)]
  have eq : (∫ p, g p ∂part μ f) = ∫ p, g p ∂part μ (-f) :=
    gaussian_eq c s (distance_law hf c hw)
  have bd : ∀ᵐ p ∂μ, ‖g p‖ ≤ 1 := Eventually.of_forall (exp_bound c hs)
  rw [pos f hf, pos (-f) hf.neg, ← sub_eq_zero, ← integral_sub
    (hf.pos_part.bdd_mul hg.aestronglyMeasurable bd)
    (hf.neg.pos_part.bdd_mul hg.aestronglyMeasurable bd)] at eq
  refine Eq.trans (integral_congr_ae ?_) eq
  filter_upwards with p
  change g p * f p = g p * max (f p) 0 - g p * max (-f p) 0
  rw [← mul_sub]
  congr 1
  cases le_total 0 (f p) with
  | inl h => rw [max_eq_left h, max_eq_right (neg_nonpos.mpr h), sub_zero]
  | inr h => rw [max_eq_right h, max_eq_left (neg_nonneg.mpr h)]; ring

end
end QBDMathlib.Ch16.Sourced.Balls
