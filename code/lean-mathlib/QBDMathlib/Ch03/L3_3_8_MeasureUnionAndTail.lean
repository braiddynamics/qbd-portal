import QBD.Ch03.L3_3_8_ConditionalConflictDiameterTail
import QBDMathlib.Ch02.L2_7_4_MeasureUnionAndAsymptotics
import Mathlib.Probability.ConditionalProbability

open MeasureTheory ProbabilityTheory Filter
open scoped Topology

namespace QBDMathlib.Ch03

noncomputable def realConflictTail (degree m : ℕ) (p : ℝ) : ℝ :=
  (degree : ℝ) * ((degree - 1 : ℕ) : ℝ) ^ (QBD.Ch03.halfDiameter m - 1) *
    p ^ QBD.Ch03.halfDiameter m

theorem conditional_conflict_measure_bound {Ω I : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ] {given : Set Ω} (given₀ : μ given ≠ 0)
    (degree m : ℕ) {p : ℝ} (p₀ : 0 ≤ p) (catalog : Finset I) (events : I → Set Ω)
    (size : catalog.card ≤ degree * (degree - 1) ^ (QBD.Ch03.halfDiameter m - 1))
    (each : ∀ i ∈ catalog, (cond μ given).real (events i) ≤ p ^ QBD.Ch03.halfDiameter m)
    {diameter : Set Ω} (covered : diameter ⊆ ⋃ i ∈ catalog, events i) :
    (cond μ given).real diameter ≤ realConflictTail degree m p := by
  letI := cond_isProbabilityMeasure (μ := μ) given₀
  calc
    _ ≤ ∑ i ∈ catalog, (cond μ given).real (events i) :=
      QBDMathlib.Ch02.finite_measure_union_bound (cond μ given) catalog events covered
    _ ≤ ∑ _i ∈ catalog, p ^ QBD.Ch03.halfDiameter m := Finset.sum_le_sum each
    _ = (catalog.card : ℝ) * p ^ QBD.Ch03.halfDiameter m := by simp
    _ ≤ _ := mul_le_mul_of_nonneg_right (by
      push_cast at *
      exact_mod_cast size) (pow_nonneg p₀ _)

theorem conflict_diameter_tail_tendsto (degree : ℕ) {p : ℝ} (p₀ : 0 ≤ p)
    (small : ((degree - 1 : ℕ) : ℝ) * p < 1) :
    Tendsto (fun m : ℕ => realConflictTail degree m p) atTop (𝓝 0) := by
  let b : ℝ := (degree - 1 : ℕ)
  have grow : Tendsto (fun m : ℕ => QBD.Ch03.halfDiameter m - 1) atTop atTop :=
    tendsto_atTop.2 fun k => by
      filter_upwards [eventually_ge_atTop (2 * k + 2)] with m hm
      unfold QBD.Ch03.halfDiameter
      omega
  have decay := ((tendsto_pow_atTop_nhds_zero_of_lt_one
    (show 0 ≤ b * p by positivity) small).comp grow).const_mul ((degree : ℝ) * p)
  have limit : Tendsto (fun m : ℕ => ((degree : ℝ) * p) *
      (b * p) ^ (QBD.Ch03.halfDiameter m - 1)) atTop (𝓝 0) := by
    simpa only [Function.comp_def, mul_zero] using decay
  apply limit.congr'
  filter_upwards [eventually_ge_atTop (1 : ℕ)] with m hm
  have h : QBD.Ch03.halfDiameter m = QBD.Ch03.halfDiameter m - 1 + 1 := by
    unfold QBD.Ch03.halfDiameter
    omega
  unfold realConflictTail
  conv_rhs => rw [h, pow_succ]
  rw [mul_pow]
  change _ = (degree : ℝ) * b ^ (QBD.Ch03.halfDiameter m - 1) *
    (p ^ (QBD.Ch03.halfDiameter m - 1) * p)
  ring

end QBDMathlib.Ch03

#print axioms QBDMathlib.Ch03.conditional_conflict_measure_bound
#print axioms QBDMathlib.Ch03.conflict_diameter_tail_tendsto
