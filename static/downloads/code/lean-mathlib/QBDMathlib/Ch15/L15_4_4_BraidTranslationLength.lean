module

public import QBD.Ch15.L15_4_4_BraidShearRepresentationCore
public import Mathlib.Algebra.Order.Floor.Semifield
public import Mathlib.Analysis.SpecialFunctions.Arcosh
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.MeasureTheory.Integral.Bochner.Set
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch15

open Filter MeasureTheory Set
open scoped BigOperators Topology

theorem return_tail_of_two_step (tail : ℕ → ℝ) (h₀ : tail 0 ≤ 1)
    (hstep : ∀ n, tail (n + 1) ≤ (24 / 25 : ℝ) * tail n) (n : ℕ) :
    tail n ≤ (24 / 25 : ℝ) ^ n := by
  induction n with
  | zero => simpa
  | succ n ih =>
    rw [pow_succ']
    exact (hstep n).trans (mul_le_mul_of_nonneg_left ih (by norm_num))

private theorem floor_tail_bound (a : ℝ) (n : ℕ) :
    (24 / 25 : ℝ) ^ ⌊a * n⌋₊ ≤ (24 / 25 : ℝ)⁻¹ * ((24 / 25 : ℝ) ^ a) ^ n := by
  have hfloor := Nat.lt_floor_add_one (a * n)
  rw [← Real.rpow_natCast, ← Real.rpow_natCast _ n, ← Real.rpow_mul (by norm_num : 0 ≤ (24 / 25 : ℝ)),
    ← Real.rpow_neg_one, ← Real.rpow_add (by norm_num : 0 < (24 / 25 : ℝ))]
  exact Real.rpow_le_rpow_of_exponent_ge (by norm_num) (by norm_num) (by linarith)

theorem return_second_moment_series :
    Summable (fun n : ℕ => (2 * n + 1 : ℝ) * (24 / 25 : ℝ) ^ (n / 2)) := by
  let r : ℝ := (24 / 25 : ℝ) ^ (1 / 2 : ℝ)
  have hr : ‖r‖ < 1 := by
    rw [Real.norm_eq_abs, abs_of_nonneg (by dsimp [r]; positivity)]
    exact Real.rpow_lt_one (by norm_num) (by norm_num) (by norm_num)
  have hs := ((summable_pow_mul_geometric_of_norm_lt_one 1 hr).mul_left (2 : ℝ)).add
    (summable_geometric_of_norm_lt_one hr)
  have hu : Summable (fun n : ℕ => (24 / 25 : ℝ)⁻¹ * ((2 * n + 1 : ℝ) * r ^ n)) := by
    apply Summable.mul_left
    convert hs using 1
    ext n
    simp only [pow_one]
    ring
  refine Summable.of_nonneg_of_le (fun _ => by positivity) (fun n => ?_) hu
  have he : ⌊(1 / 2 : ℝ) * n⌋₊ = n / 2 := by
    rw [show (1 / 2 : ℝ) * n = (n : ℝ) / (2 : ℕ) by norm_num; ring, Nat.floor_div_natCast]
    simp
  simpa only [he, r, mul_left_comm] using
    mul_le_mul_of_nonneg_left (floor_tail_bound (1 / 2) n) (by positivity : 0 ≤ (2 * n + 1 : ℝ))

theorem peeling_tail_series {ε : ℝ} (hε : 0 < ε) :
    Summable (fun j : ℕ => (24 / 25 : ℝ) ^ ⌊ε * j / 2⌋₊) := by
  let r : ℝ := (24 / 25 : ℝ) ^ (ε / 2)
  have hr : ‖r‖ < 1 := by
    rw [Real.norm_eq_abs, abs_of_nonneg (by dsimp [r]; positivity)]
    exact Real.rpow_lt_one (by norm_num) (by norm_num) (by positivity)
  refine Summable.of_nonneg_of_le (fun _ => by positivity) (fun j => ?_)
    ((summable_geometric_of_norm_lt_one hr).mul_left (24 / 25 : ℝ)⁻¹)
  rw [show ε * (j : ℝ) / 2 = ε / 2 * j by ring]
  exact floor_tail_bound (ε / 2) j

noncomputable def sl2SpectralRadius (t : ℝ) : ℝ :=
  if |t| ≤ 2 then 1 else (|t| + Real.sqrt (t ^ 2 - 4)) / 2

noncomputable def sl2TranslationLength (t : ℝ) : ℝ := 2 * Real.log (sl2SpectralRadius t)

theorem sl2_radius_ge_one (t : ℝ) : 1 ≤ sl2SpectralRadius t := by
  unfold sl2SpectralRadius
  split <;> linarith [Real.sqrt_nonneg (t ^ 2 - 4)]

theorem sl2_length_nonneg (t : ℝ) : 0 ≤ sl2TranslationLength t :=
  mul_nonneg (by norm_num) (Real.log_nonneg (sl2_radius_ge_one t))

theorem sl2_hyperbolic_roots {t : ℝ} (ht : 2 < |t|) :
    let u := (|t| + Real.sqrt (t ^ 2 - 4)) / 2
    let v := (|t| - Real.sqrt (t ^ 2 - 4)) / 2
    u + v = |t| ∧ u * v = 1 ∧ 1 < u ∧ v < 1 ∧ 0 < v := by
  dsimp only
  have habs : |t| ^ 2 = t ^ 2 := sq_abs _
  have hs : 0 ≤ t ^ 2 - 4 := by nlinarith [abs_nonneg t]
  have hb := Real.sq_sqrt hs
  have hpos : 1 < (|t| + Real.sqrt (t ^ 2 - 4)) / 2 := by linarith [Real.sqrt_nonneg (t ^ 2 - 4)]
  have hp : (|t| + Real.sqrt (t ^ 2 - 4)) / 2 * ((|t| - Real.sqrt (t ^ 2 - 4)) / 2) = 1 := by
    nlinarith only [habs, hb]
  have hinv : (|t| - Real.sqrt (t ^ 2 - 4)) / 2 = ((|t| + Real.sqrt (t ^ 2 - 4)) / 2)⁻¹ :=
    eq_inv_of_mul_eq_one_right hp
  exact ⟨by ring, hp, hpos, by rw [hinv]; exact inv_lt_one_of_one_lt₀ hpos,
    by rw [hinv]; positivity⟩

noncomputable def braidWordTranslationLength (word : List (Fin 6)) : ℝ :=
  sl2TranslationLength ((QBD.Ch15.listProd (word.map QBD.Ch15.shear)).trace : ℝ)

theorem braid_word_determinant_and_length (word : List (Fin 6)) :
    (QBD.Ch15.listProd (word.map QBD.Ch15.shear)).det = 1 ∧
      0 ≤ braidWordTranslationLength word :=
  ⟨QBD.Ch15.shear_word_det word, sl2_length_nonneg _⟩

theorem sl2_length_cosh {t : ℝ} (ht : 2 < |t|) :
    Real.cosh (sl2TranslationLength t / 2) = |t| / 2 := by
  let u := (|t| + Real.sqrt (t ^ 2 - 4)) / 2
  let v := (|t| - Real.sqrt (t ^ 2 - 4)) / 2
  have h := sl2_hyperbolic_roots ht
  change u + v = |t| ∧ u * v = 1 ∧ 1 < u ∧ v < 1 ∧ 0 < v at h
  have hu : 0 < u := zero_lt_one.trans h.2.2.1
  have hv : u⁻¹ = v := (eq_inv_of_mul_eq_one_right h.2.1).symm
  rw [sl2TranslationLength, sl2SpectralRadius, ite_eq_right (not_le.mpr ht)]
  change Real.cosh (2 * Real.log u / 2) = _
  rw [mul_div_cancel_left₀ _ (by norm_num : (2 : ℝ) ≠ 0),
    Real.cosh_eq, Real.exp_log hu, Real.exp_neg, Real.exp_log hu, hv, h.1]

theorem sl2_length_arcosh (t : ℝ) :
    sl2TranslationLength t = 2 * Real.arcosh (max 1 (|t| / 2)) := by
  by_cases h : |t| ≤ 2
  · rw [sl2TranslationLength, sl2SpectralRadius, ite_eq_left h, Real.log_one,
      max_eq_left (by linarith)]
    norm_num [Real.arcosh]
  · rw [max_eq_right (by linarith [lt_of_not_ge h]), ← sl2_length_cosh (lt_of_not_ge h),
      Real.arcosh_cosh (div_nonneg (sl2_length_nonneg t) (by norm_num))]
    ring

theorem peeling_probability_limit (tail : ℕ → ℝ) (p : ℕ → ℕ → ℝ)
    (h₀ : ∀ C, 0 ≤ tail C) (hp : ∀ j, Tendsto (fun C => p C j) atTop (𝓝 0))
    (h : ∀ C J, tail C ≤ (1 / 5 : ℝ) ^ J + ∑ j ∈ Finset.range J, p C j) :
    Tendsto tail atTop (𝓝 0) := by
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  have hg := tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 5) (by norm_num : (1 : ℝ) / 5 < 1)
  obtain ⟨J, hJ⟩ := ((tendsto_order.mp hg).2 _ (half_pos hε)).exists
  have sumLimit (s : Finset ℕ) : Tendsto (fun C => ∑ j ∈ s, p C j) atTop (𝓝 0) := by
    induction s using Finset.induction_on with
    | empty => simp
    | insert i s hi ih => simpa [Finset.sum_insert, hi] using (hp i).add ih
  have hs := sumLimit (Finset.range J)
  filter_upwards [(tendsto_order.mp hs).2 _ (half_pos hε)] with C hC
  rw [Real.dist_eq, sub_zero, abs_of_nonneg (h₀ C)]
  linarith [h C J]

theorem bounded_deviation_integral {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (Z : Ω → ℝ) (hZ : Measurable Z)
    {K lambda₁ ε : ℝ} (hlambda₁ : 0 ≤ lambda₁) (hε : 0 ≤ ε)
    (hb : ∀ x, 0 ≤ Z x ∧ Z x ≤ K) :
    (∫ x, |Z x - lambda₁| ∂μ) ≤ ε + (K + lambda₁) * μ.real {x | ε < |Z x - lambda₁|} := by
  let E := {x | ε < |Z x - lambda₁|}
  have habs : Measurable (fun x => |Z x - lambda₁|) := by
    simpa only [Real.norm_eq_abs, Pi.sub_apply] using (hZ.sub (measurable_const (a := lambda₁))).norm
  have hE : MeasurableSet E := measurableSet_lt measurable_const habs
  have hi : Integrable (E.indicator (fun _ => K + lambda₁)) μ := (integrable_const _).indicator hE
  have h := integral_mono_of_nonneg (μ := μ)
    (f := fun x => |Z x - lambda₁|) (g := fun x => ε + E.indicator (fun _ => K + lambda₁) x)
    (ae_of_all μ fun _ => abs_nonneg _) ((integrable_const _).add hi) (ae_of_all μ fun x => by
      change |Z x - lambda₁| ≤ ε + E.indicator (fun _ => K + lambda₁) x
      by_cases hx : x ∈ E
      · rw [Set.indicator_of_mem hx]
        have := hb x
        exact (abs_le.mpr ⟨by linarith, by linarith⟩ : |Z x - lambda₁| ≤ K + lambda₁).trans (by linarith)
      · rw [Set.indicator_of_notMem hx, add_zero]
        exact le_of_not_gt hx)
  rw [integral_add (integrable_const _) hi, integral_const, integral_indicator_const _ hE] at h
  simpa [E, smul_eq_mul, mul_comm] using h

theorem bounded_peeling_mean {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (Z : ℕ → Ω → ℝ) {K lambda₁ : ℝ}
    (hlambda₁ : 0 < lambda₁) (hZ : ∀ C, Measurable (Z C)) (hb : ∀ C x, 0 ≤ Z C x ∧ Z C x ≤ K)
    (hp : ∀ ε > 0, Tendsto (fun C => μ.real {x | ε < |Z C x - lambda₁|}) atTop (𝓝 0)) :
    Tendsto (fun C => ∫ x, 2 * Z C x ∂μ) atTop (𝓝 (2 * lambda₁)) ∧ 0 < 2 * lambda₁ := by
  refine ⟨?_, by positivity⟩
  have hI C : Integrable (Z C) μ := (integrable_const K).mono' (hZ C).aestronglyMeasurable
    (ae_of_all μ fun x => by simpa [Real.norm_eq_abs, abs_of_nonneg (hb C x).1] using (hb C x).2)
  have hmean : Tendsto (fun C => ∫ x, Z C x ∂μ) atTop (𝓝 lambda₁) := by
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    have hh : Tendsto (fun C => (K + lambda₁) * μ.real {x | ε / 2 < |Z C x - lambda₁|})
        atTop (𝓝 0) := by simpa using (hp (ε / 2) (half_pos hε)).const_mul (K + lambda₁)
    filter_upwards [(tendsto_order.mp hh).2 _ (half_pos hε)] with C hC
    rw [Real.dist_eq]
    have hl : |(∫ x, Z C x ∂μ) - lambda₁| ≤ ∫ x, |Z C x - lambda₁| ∂μ := by
      simpa [Real.norm_eq_abs, integral_sub (hI C) (integrable_const lambda₁)] using
        (norm_integral_le_integral_norm (fun x => Z C x - lambda₁) (μ := μ))
    have hbound := bounded_deviation_integral μ (Z C) (hZ C) hlambda₁.le (half_pos hε).le (hb C)
    linarith
  simpa only [integral_const_mul] using hmean.const_mul 2

theorem bounded_peeling_mean_from_tail {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (Z : ℕ → Ω → ℝ) {K lambda₁ : ℝ}
    (hlambda₁ : 0 < lambda₁) (hZ : ∀ C, Measurable (Z C))
    (hb : ∀ C x, 0 ≤ Z C x ∧ Z C x ≤ K) (p : ℝ → ℕ → ℕ → ℝ)
    (hp : ∀ ε > 0, ∀ j, Tendsto (fun C => p ε C j) atTop (𝓝 0))
    (h : ∀ ε > 0, ∀ C J,
      μ.real {x | ε < |Z C x - lambda₁|} ≤ (1 / 5 : ℝ) ^ J + ∑ j ∈ Finset.range J, p ε C j) :
    Tendsto (fun C => ∫ x, 2 * Z C x ∂μ) atTop (𝓝 (2 * lambda₁)) ∧ 0 < 2 * lambda₁ := by
  apply bounded_peeling_mean μ Z hlambda₁ hZ hb
  intro ε hε
  exact peeling_probability_limit _ (p ε) (fun _ => measureReal_nonneg) (hp ε hε) (h ε hε)

end QBDMathlib.Ch15
