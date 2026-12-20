module

public import QBDMathlib.Ch05.Defs
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.MeasureTheory.Measure.LevyProkhorovMetric

@[expose] public section

open Filter MeasureTheory Metric Set
open scoped Topology ENNReal

namespace QBDMathlib.Ch05

/-- The closed ball at rescaled radius r has the old integer radius floor(r/a). -/
theorem conditional_ball_growth (count : ℕ → ℕ) (a r r₀ c C d : ℝ)
    (scale : 0 < a) (mesh : a ≤ r) (radius : r ≤ r₀)
    (cNonneg : 0 ≤ c) (CNonneg : 0 ≤ C) (dimension : 0 ≤ d)
    (growth : ∀ m : ℕ, 1 ≤ m → (m : ℝ) ≤ r₀ / a →
      c * (m : ℝ) ^ d ≤ count m ∧ (count m : ℝ) ≤ C * (m : ℝ) ^ d) :
    (2 : ℝ) ^ (-d) * c * r ^ d ≤ a ^ d * (count ⌊r / a⌋₊ : ℝ) ∧
      a ^ d * (count ⌊r / a⌋₊ : ℝ) ≤ C * r ^ d := by
  let m := ⌊r / a⌋₊
  have tOne : 1 ≤ r / a := (le_div_iff₀ scale).2 (by simpa using mesh)
  have mOne : (1 : ℕ) ≤ m := Nat.le_floor (by simpa using tOne)
  have mRealOne : (1 : ℝ) ≤ m := by exact_mod_cast mOne
  have mUpper : (m : ℝ) ≤ r / a := Nat.floor_le (by linarith)
  have mLower : r / a / 2 ≤ (m : ℝ) := by
    linarith [Nat.lt_floor_add_one (r / a)]
  have rNonneg : 0 ≤ r := scale.le.trans mesh
  have lo : r / 2 ≤ a * (m : ℝ) := by
    have h := mul_le_mul_of_nonneg_left mLower scale.le
    convert h using 1
    field_simp
  have hi : a * (m : ℝ) ≤ r := by
    simpa only [mul_comm a (m : ℝ)] using (le_div_iff₀ scale).mp mUpper
  have ⟨lower, upper⟩ := growth m mOne (mUpper.trans (div_le_div_of_nonneg_right radius scale.le))
  have loPow := Real.rpow_le_rpow (div_nonneg rNonneg (by norm_num)) lo dimension
  have hiPow := Real.rpow_le_rpow (by positivity : 0 ≤ a * (m : ℝ)) hi dimension
  rw [Real.mul_rpow scale.le (by positivity)] at loPow hiPow
  rw [Real.div_rpow rNonneg (by norm_num : (0 : ℝ) ≤ 2),
    div_eq_mul_inv, ← Real.rpow_neg (by norm_num : (0 : ℝ) ≤ 2)] at loPow
  constructor
  · calc
      _ ≤ a ^ d * (c * (m : ℝ) ^ d) := by
        simpa only [mul_left_comm, mul_comm, mul_assoc] using
          mul_le_mul_of_nonneg_left loPow cNonneg
      _ ≤ _ := mul_le_mul_of_nonneg_left lower (by positivity)
  · calc
      _ ≤ a ^ d * (C * (m : ℝ) ^ d) := mul_le_mul_of_nonneg_left upper (by positivity)
      _ ≤ _ := by
        simpa only [mul_left_comm, mul_comm, mul_assoc] using
          mul_le_mul_of_nonneg_left hiPow CNonneg

/-- Two-sided growth passes to closed balls at positive radii strictly below the
cutoff when the centers and embedded finite measures converge in a common space. -/
theorem limit_ball_growth {X : Type*} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
    (center : ℕ → X) (x : X) (centers : Tendsto center atTop (𝓝 x))
    (μ : ℕ → FiniteMeasure X) (ν : FiniteMeasure X)
    (measures : Tendsto (fun j => levyProkhorovEDist (μ j : Measure X) (ν : Measure X)) atTop (𝓝 0))
    (mesh : ℕ → ℝ) (meshLimit : Tendsto mesh atTop (𝓝 0))
    (c C d r r₀ : ℝ) (rPos : 0 < r) (rSmall : r < r₀)
    (growth : ∀ j s, mesh j ≤ s → s ≤ r₀ →
      c * s ^ d ≤ (μ j : Measure X).real (closedBall (center j) s) ∧
        (μ j : Measure X).real (closedBall (center j) s) ≤ C * s ^ d) :
    c * r ^ d ≤ (ν : Measure X).real (closedBall x r) ∧
      (ν : Measure X).real (closedBall x r) ≤ C * r ^ d := by
  let mass := (ν : Measure X).real (closedBall x r)
  have transfer (δ : ℝ) (pos : 0 < δ) (smaller : 0 < r - 2 * δ) (larger : r + 2 * δ ≤ r₀) :
      c * (r - 2 * δ) ^ d ≤ mass + δ ∧ mass ≤ C * (r + 2 * δ) ^ d + δ := by
    have near := (Metric.tendsto_nhds.mp centers) δ pos
    have quiet := measures.eventually_lt_const (ENNReal.ofReal_pos.mpr pos)
    have fine := meshLimit.eventually_le_const smaller
    obtain ⟨j, close, lp, meshSmall⟩ := (near.and (quiet.and fine)).exists
    have lowSet : thickening δ (closedBall (center j) (r - 2 * δ)) ⊆ closedBall x r := by
      intro y hy
      obtain ⟨z, hz, hd⟩ := mem_thickening_iff.mp hy
      have hz' := mem_closedBall.mp hz
      exact mem_closedBall.mpr (by linarith [dist_triangle y z x, dist_triangle z (center j) x])
    have highSet : thickening δ (closedBall x r) ⊆ closedBall (center j) (r + 2 * δ) := by
      intro y hy
      obtain ⟨z, hz, hd⟩ := mem_thickening_iff.mp hy
      have hz' := mem_closedBall.mp hz
      exact mem_closedBall.mpr (by
        linarith [dist_triangle y z (center j), dist_triangle z x (center j), dist_comm x (center j)])
    have lo := left_measure_le_of_levyProkhorovEDist_lt lp
      (measurableSet_closedBall (x := center j) (ε := r - 2 * δ))
    have hi := right_measure_le_of_levyProkhorovEDist_lt lp
      (measurableSet_closedBall (x := x) (ε := r))
    rw [ENNReal.toReal_ofReal pos.le] at lo hi
    have lo' := lo.trans (add_le_add (measure_mono lowSet) le_rfl)
    have hi' := hi.trans (add_le_add (measure_mono highSet) le_rfl)
    have convertLo := ENNReal.toReal_mono (ENNReal.add_ne_top.mpr
      ⟨measure_ne_top _ _, ENNReal.ofReal_ne_top⟩) lo'
    have convertHi := ENNReal.toReal_mono (ENNReal.add_ne_top.mpr
      ⟨measure_ne_top _ _, ENNReal.ofReal_ne_top⟩) hi'
    rw [ENNReal.toReal_add (measure_ne_top _ _) ENNReal.ofReal_ne_top,
      ENNReal.toReal_ofReal pos.le] at convertLo convertHi
    change (μ j : Measure X).real (closedBall (center j) (r - 2 * δ)) ≤ mass + δ at convertLo
    change mass ≤ (μ j : Measure X).real (closedBall (center j) (r + 2 * δ)) + δ at convertHi
    exact ⟨(growth j _ meshSmall (by linarith)).1.trans convertLo,
      convertHi.trans (add_le_add (growth j _ (by linarith) larger).2 le_rfl)⟩
  have small : ∀ᶠ δ in 𝓝[>] (0 : ℝ), δ < min (r / 2) ((r₀ - r) / 2) :=
    mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds (lt_min (by linarith) (by linarith)))
  have pos : ∀ᶠ δ in 𝓝[>] (0 : ℝ), 0 < δ := self_mem_nhdsWithin
  have estimates := (small.and pos).mono fun δ ⟨hδ, hd⟩ =>
    transfer δ hd (by linarith [hδ.trans_le (min_le_left _ _)])
      (by linarith [hδ.trans_le (min_le_right _ _)])
  have subCont : ContinuousAt (fun δ : ℝ => r - 2 * δ) 0 := by fun_prop
  have addCont : ContinuousAt (fun δ : ℝ => r + 2 * δ) 0 := by fun_prop
  have subPow := subCont.rpow_const (p := d) (Or.inl (by simpa using rPos.ne'))
  have addPow := addCont.rpow_const (p := d) (Or.inl (by simpa using rPos.ne'))
  have hlow : Tendsto (fun δ => c * (r - 2 * δ) ^ d) (𝓝[>] 0) (𝓝 (c * r ^ d)) := by
    simpa using (subPow.tendsto.mono_left nhdsWithin_le_nhds).const_mul c
  have upper : Tendsto (fun δ => C * (r + 2 * δ) ^ d + δ) (𝓝[>] 0) (𝓝 (C * r ^ d)) := by
    have delta : Tendsto (fun δ : ℝ => δ) (𝓝[>] 0) (𝓝 0) :=
      tendsto_id.mono_left nhdsWithin_le_nhds
    simpa using ((addPow.tendsto.mono_left nhdsWithin_le_nhds).const_mul C).add delta
  have massPlus : Tendsto (fun δ => mass + δ) (𝓝[>] 0) (𝓝 mass) := by
    have h : ContinuousWithinAt (fun δ => mass + δ) (Ioi 0) (0 : ℝ) := by fun_prop
    simpa [ContinuousWithinAt] using h
  exact ⟨le_of_tendsto_of_tendsto hlow massPlus (estimates.mono fun _ h => h.1),
    le_of_tendsto_of_tendsto tendsto_const_nhds upper (estimates.mono fun _ h => h.2)⟩

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.conditional_ball_growth
#print axioms QBDMathlib.Ch05.limit_ball_growth
