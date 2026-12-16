module

public import QBDMathlib.Ch16.SourcedFirstLawDefs
public import Mathlib.MeasureTheory.Measure.FiniteMeasureExt
public import Mathlib.MeasureTheory.Function.AEEqOfLIntegral
public import Mathlib.MeasureTheory.Integral.DominatedConvergence
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

@[expose] public section

namespace QBDMathlib.Ch16.Sourced.Balls
open Filter MeasureTheory Matrix Set BoundedContinuousFunction
open scoped Topology NNReal ENNReal
noncomputable section

abbrev Space (n : ℕ) := Fin n → ℝ
abbrev Half (n : ℕ) := Space n × Set.Ioi (0 : ℝ)

variable {n : ℕ}

def square (c : Space n) (p : Half n) :=
  p.2.val ^ 2 + ∑ i, (p.1 i - c i) ^ 2

theorem square_pos (c : Space n) (p : Half n) : 0 < square c p :=
  add_pos_of_pos_of_nonneg (sq_pos_of_pos p.2.property)
    (Finset.sum_nonneg fun _ _ => sq_nonneg _)

theorem square_continuous (c : Space n) : Continuous (square c) := by
  unfold square
  fun_prop

/-- t is squared radius. The positive part implements the half-ball cutoff. -/
def ramp (c : Space n) (t : ℝ) (p : Half n) := max (t - square c p) 0

def weighted (μ : Measure (Half n)) (f : Half n → ℝ) (c : Space n) (t : ℝ) :=
  ∫ p, ramp c t p * f p ∂μ

def disk (c : Space n) (t : ℝ) := {p : Half n | square c p ≤ t}

theorem ramp_integrable {μ : Measure (Half n)} {f : Half n → ℝ} (hf : Integrable f μ)
    (c : Space n) (t : ℝ) : Integrable (fun p => ramp c t p * f p) μ := by
  have hc : Continuous (ramp c t) :=
    (continuous_const.sub (square_continuous c)).max continuous_const
  apply (hf.norm.const_mul (max t 0)).mono' (hc.aestronglyMeasurable.mul hf.1)
  filter_upwards with p
  rw [Pi.mul_apply, norm_mul, Real.norm_eq_abs, abs_of_nonneg (show 0 ≤ ramp c t p from le_max_right _ _)]
  exact mul_le_mul_of_nonneg_right
    (max_le_max (sub_le_self t (square_pos c p).le) le_rfl) (norm_nonneg _)

/-- Right differences recover even the boundary of the closed ball, without
a shell regularity assumption or any sphere-null assumption. -/
theorem unweighted {μ : Measure (Half n)} {f : Half n → ℝ} (hf : Integrable f μ)
    (c : Space n) (hw : ∀ t > 0, weighted μ f c t = 0) (t : ℝ) :
    ∫ p in disk c t, f p ∂μ = 0 := by
  by_cases ht : 0 < t
  · let Q := fun (h : ℝ) (p : Half n) =>
      (ramp c (t+h) p * f p - ramp c t p * f p) / h
    have hi (h : ℝ) : Integrable (Q h) μ :=
      ((ramp_integrable hf c (t+h)).sub (ramp_integrable hf c t)).div_const h
    have he (h : ℝ) (hh : 0 < h) : ∫ p, Q h p ∂μ = 0 := by
      unfold Q
      rw [integral_div, integral_sub (ramp_integrable hf c _) (ramp_integrable hf c _)]
      change (weighted μ f c (t+h) - weighted μ f c t) / h = 0
      rw [hw _ (by linarith), hw t ht, sub_self, zero_div]
    have lim : Tendsto (fun h => ∫ p, Q h p ∂μ) (𝓝[>] 0)
        (𝓝 (∫ p, (disk c t).indicator f p ∂μ)) := by
      refine tendsto_integral_filter_of_dominated_convergence (fun p => ‖f p‖)
        (Eventually.of_forall fun h => (hi h).1) ?_ hf.norm ?_
      · filter_upwards [self_mem_nhdsWithin] with h hh
        change 0 < h at hh
        filter_upwards with p
        have bound : |ramp c (t+h) p - ramp c t p| ≤ h := by
          unfold ramp
          rw [abs_le]
          constructor <;> cases max_choice (t+h-square c p) 0 <;>
            cases max_choice (t-square c p) 0 <;>
            linarith [le_max_left (t+h-square c p) 0, le_max_left (t-square c p) 0,
              le_max_right (t+h-square c p) 0, le_max_right (t-square c p) 0]
        unfold Q
        rw [← sub_mul, norm_div, norm_mul, Real.norm_eq_abs h, abs_of_pos hh,
          div_le_iff₀ hh, mul_comm ‖f p‖]
        exact mul_le_mul_of_nonneg_right bound (norm_nonneg _)
      · filter_upwards with p
        apply tendsto_const_nhds.congr'
        by_cases hp : square c p ≤ t
        · filter_upwards [self_mem_nhdsWithin] with h hh
          change 0 < h at hh
          rw [Set.indicator_of_mem (show p ∈ disk c t from hp)]
          unfold Q ramp
          rw [max_eq_left (by linarith : 0 ≤ t+h-square c p),
            max_eq_left (by linarith : 0 ≤ t-square c p)]
          field_simp
          ring
        · filter_upwards [mem_nhdsWithin_of_mem_nhds
            (gt_mem_nhds (sub_pos.mpr (lt_of_not_ge hp)))] with h hh
          change h < square c p - t at hh
          rw [Set.indicator_of_notMem (show p ∉ disk c t from hp)]
          unfold Q ramp
          rw [max_eq_right (by linarith : t+h-square c p ≤ 0),
            max_eq_right (by linarith : t-square c p ≤ 0)]
          simp
    rw [integral_indicator (show MeasurableSet (disk c t) from
      measurableSet_le (square_continuous c).measurable measurable_const)] at lim
    apply tendsto_nhds_unique lim
    apply tendsto_const_nhds.congr'
    filter_upwards [self_mem_nhdsWithin] with h hh using (he h hh).symm
  · have hem : disk c t = ∅ :=
      Set.eq_empty_iff_forall_notMem.mpr fun p hp => ht ((square_pos c p).trans_le hp)
    simp [hem]

end
end QBDMathlib.Ch16.Sourced.Balls
