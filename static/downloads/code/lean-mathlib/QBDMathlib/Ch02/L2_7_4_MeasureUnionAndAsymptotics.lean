import QBD.Ch02.L2_7_4_BoundedReverseWitnessMisses
import Mathlib.MeasureTheory.Measure.Real
import Mathlib.MeasureTheory.Measure.Typeclasses.Probability
import Mathlib.Analysis.SpecificLimits.Basic

open MeasureTheory Filter
open scoped ENNReal Topology

namespace QBDMathlib.Ch02

noncomputable def realReverseWitnessMissBound (N : ℕ) (p : ℝ) : ℝ :=
  18 * N * (2 * p) ^ QBD.Ch02.reverseWitnessCutoff N / (1 - 2 * p)

theorem finite_measure_union_bound {Ω I : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsFiniteMeasure μ] (sites : Finset I) (events : I → Set Ω)
    {miss : Set Ω} (covered : miss ⊆ ⋃ i ∈ sites, events i) :
    μ.real miss ≤ ∑ i ∈ sites, μ.real (events i) := by
  have bound := (measure_mono (μ := μ) covered).trans
    (measure_biUnion_finset_le (μ := μ) sites events)
  have finite : (∑ i ∈ sites, μ (events i)) ≠ ∞ :=
    ENNReal.sum_ne_top.mpr fun i _ => measure_ne_top μ (events i)
  simpa only [measureReal_def, ENNReal.toReal_sum (fun i _ => measure_ne_top μ (events i))]
    using ENNReal.toReal_mono finite bound

theorem reverse_witness_measure_bound {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (N sites terms : ℕ) {p : ℝ}
    (p₀ : 0 ≤ p) (p₁ : p < 1 / 4) (paths : Fin sites → Fin terms → ℕ → Set Ω)
    (count : Fin sites → Fin terms → ℕ) (siteBound : sites ≤ 6 * N)
    (pathBound : ∀ s j, count s j ≤ 3 * 2 ^ (QBD.Ch02.reverseWitnessCutoff N + j.val))
    (pathMass : ∀ s j i, μ.real (paths s j i) ≤ p ^ (QBD.Ch02.reverseWitnessCutoff N + j.val))
    {miss : Set Ω}
    (cover : miss ⊆ ⋃ s, ⋃ j, ⋃ i ∈ Finset.range (count s j), paths s j i) :
    μ.real miss ≤ realReverseWitnessMissBound N p := by
  let K := QBD.Ch02.reverseWitnessCutoff N
  let q := 2 * p
  have q₀ : 0 ≤ q := by dsimp [q]; positivity
  have q₁ : q < 1 := by dsimp [q]; linarith
  have tail : ∑ j ∈ Finset.range terms, q ^ (K + j) ≤ q ^ K / (1 - q) := by
    have series := (hasSum_geometric_of_lt_one q₀ q₁).mul_left (q ^ K)
    have leSeries := series.summable.sum_le_tsum (Finset.range terms) (fun j _ => by positivity)
    rw [series.tsum_eq] at leSeries
    simpa only [pow_add, div_eq_mul_inv] using leSeries
  have perSite (s : Fin sites) :
      μ.real (⋃ j, ⋃ i ∈ Finset.range (count s j), paths s j i) ≤ 3 * (q ^ K / (1 - q)) := by
    calc
      _ ≤ ∑ j : Fin terms, μ.real (⋃ i ∈ Finset.range (count s j), paths s j i) :=
        measureReal_iUnion_fintype_le _
      _ ≤ ∑ j : Fin terms, 3 * q ^ (K + j.val) := by
        apply Finset.sum_le_sum
        intro j _
        calc
          _ ≤ ∑ i ∈ Finset.range (count s j), μ.real (paths s j i) :=
            finite_measure_union_bound μ _ _ (fun _ h => h)
          _ ≤ ∑ _i ∈ Finset.range (count s j), p ^ (K + j.val) :=
            Finset.sum_le_sum fun i _ => pathMass s j i
          _ = (count s j : ℝ) * p ^ (K + j.val) := by simp
          _ ≤ (3 * 2 ^ (K + j.val) : ℝ) * p ^ (K + j.val) :=
            mul_le_mul_of_nonneg_right (by exact_mod_cast pathBound s j) (pow_nonneg p₀ _)
          _ = _ := by rw [mul_pow]; ring
      _ ≤ _ := by
        rw [← Finset.mul_sum, Fin.sum_univ_eq_sum_range (fun j => q ^ (K + j)) terms]
        exact mul_le_mul_of_nonneg_left tail (by norm_num)
  calc
    _ ≤ μ.real (⋃ s, ⋃ j, ⋃ i ∈ Finset.range (count s j), paths s j i) := measureReal_mono cover
    _ ≤ ∑ s : Fin sites, μ.real (⋃ j, ⋃ i ∈ Finset.range (count s j), paths s j i) :=
      measureReal_iUnion_fintype_le _
    _ ≤ ∑ _s : Fin sites, 3 * (q ^ K / (1 - q)) := Finset.sum_le_sum fun s _ => perSite s
    _ = (sites : ℝ) * (3 * (q ^ K / (1 - q))) := by simp
    _ ≤ (6 * N : ℝ) * (3 * (q ^ K / (1 - q))) :=
      mul_le_mul_of_nonneg_right (by exact_mod_cast siteBound) (by positivity)
    _ = _ := by simp only [realReverseWitnessMissBound, q, K]; ring

theorem reverse_witness_miss_bound_tendsto {p : ℝ} (p₀ : 0 ≤ p) (p₁ : p < 1 / 4) :
    Tendsto (fun N : ℕ => realReverseWitnessMissBound N p) atTop (𝓝 0) := by
  let q := 2 * p
  have q₀ : 0 ≤ q := by dsimp [q]; positivity
  have q₁ : 0 < 1 - q := by dsimp [q]; linarith
  have logGrows : Tendsto Nat.log2 atTop atTop := tendsto_atTop.2 fun k => by
    filter_upwards [eventually_ge_atTop (2 ^ k)] with N hN
    exact (Nat.le_log2 (by have := Nat.two_pow_pos k; omega)).2 hN
  have small : 2 * q < 1 := by dsimp [q]; linarith
  have decay := ((tendsto_pow_atTop_nhds_zero_of_lt_one
    (show 0 ≤ 2 * q by positivity) small).comp logGrows).const_mul (36 * q ^ 3 / (1 - q))
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
    (by simpa only [Function.comp_def, mul_zero] using decay) (fun N => ?_) (fun N => ?_)
  · change 0 ≤ 18 * (N : ℝ) * q ^ QBD.Ch02.reverseWitnessCutoff N / (1 - q)
    positivity
  · have size : (N : ℝ) ≤ 2 ^ (N.log2 + 1) := by exact_mod_cast Nat.lt_log2_self.le
    change 18 * (N : ℝ) * q ^ (N.log2 + 3) / (1 - q) ≤ _
    calc
      _ ≤ 18 * 2 ^ (N.log2 + 1) * q ^ (N.log2 + 3) / (1 - q) :=
        div_le_div_of_nonneg_right (by gcongr) q₁.le
      _ = _ := by
        rw [pow_add (2 : ℝ) N.log2 1, pow_add q N.log2 3,
          show (2 * q) ^ N.log2 = 2 ^ N.log2 * q ^ N.log2 from mul_pow _ _ _]
        ring

end QBDMathlib.Ch02

#print axioms QBDMathlib.Ch02.finite_measure_union_bound
#print axioms QBDMathlib.Ch02.reverse_witness_measure_bound
#print axioms QBDMathlib.Ch02.reverse_witness_miss_bound_tendsto
