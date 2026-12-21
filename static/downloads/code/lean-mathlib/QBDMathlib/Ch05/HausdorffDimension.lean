module

public import Mathlib.Topology.MetricSpace.CoveringNumbers
public import Mathlib.Topology.MetricSpace.HausdorffDimension

@[expose] public section

open Filter MeasureTheory Metric Set
open scoped Topology BigOperators ENNReal NNReal

namespace QBDMathlib.Ch05

/-- The upper ball-mass bound gives the lower Hausdorff-dimension bound. -/
theorem dimH_lower_of_upper_ball_mass {X : Type*} [MetricSpace X]
    [MeasurableSpace X] [BorelSpace X] (μ : Measure X)
    (C r₀ : ℝ≥0∞) (d : ℝ≥0) (Cpos : C ≠ 0) (Cfinite : C ≠ ∞)
    (rPos : 0 < r₀) (nonzero : μ univ ≠ 0)
    (upper : ∀ x r, r ≤ r₀ → μ (closedEBall x r) ≤ C * r ^ (d : ℝ)) :
    (d : ℝ≥0∞) ≤ dimH (univ : Set X) := by
  have bound : C⁻¹ • μ ≤ μH[(d : ℝ)] := by
    apply Measure.le_hausdorffMeasure (d : ℝ) (C⁻¹ • μ) r₀ rPos
    intro s h
    rcases s.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · simp
    have sub : s ⊆ closedEBall x (ediam s) :=
      fun y hy => edist_le_ediam_of_mem hy hx
    calc
      (C⁻¹ • μ) s = C⁻¹ * μ s := by simp [smul_eq_mul]
      _ ≤ C⁻¹ * (C * ediam s ^ (d : ℝ)) :=
        by gcongr; exact (measure_mono sub).trans (upper x _ h)
      _ = _ := by rw [← mul_assoc, ENNReal.inv_mul_cancel Cpos Cfinite, one_mul]
  apply le_dimH_of_hausdorffMeasure_ne_zero
  have pos : 0 < (C⁻¹ • μ) univ := by
    rw [smul_apply, smul_eq_mul]
    exact pos_iff_ne_zero.mpr (mul_ne_zero (ENNReal.inv_ne_zero.mpr Cfinite) nonzero)
  exact (pos.trans_le (bound univ)).ne'

/-- The lower ball-mass bound gives the upper Hausdorff-dimension bound via
maximal separated nets and the diameter sum of their covering balls. -/
theorem dimH_upper_of_lower_ball_mass {X : Type*} [MetricSpace X] [CompactSpace X]
    [MeasurableSpace X] [BorelSpace X] (μ : Measure X) [IsFiniteMeasure μ]
    (c r₀ : ℝ≥0∞) (d : ℝ≥0) (cPos : c ≠ 0) (cFinite : c ≠ ∞)
    (radius : ℕ → ℝ≥0) (positive : ∀ n, radius n ≠ 0)
    (shrinks : Tendsto (fun n => (radius n : ℝ≥0∞)) atTop (𝓝 0))
    (small : ∀ n, (radius n : ℝ≥0∞) / 3 ≤ r₀)
    (lower : ∀ x r, 0 < r → r ≤ r₀ → c * r ^ (d : ℝ) ≤ μ (closedEBall x r)) :
    dimH (univ : Set X) ≤ (d : ℝ≥0∞) := by
  classical
  let net (n : ℕ) : Set X := maximalSeparatedSet (radius n) univ
  have pack (n : ℕ) : packingNumber (radius n) (univ : Set X) ≠ ⊤ := by
    have half : radius n / 2 ≠ 0 := div_ne_zero (positive n) (by norm_num)
    obtain ⟨s, _, sf, sc⟩ := exists_finite_isCover_of_isCompact half (isCompact_univ (X := X))
    have h := (packingNumber_two_mul_le_externalCoveringNumber (radius n / 2) (univ : Set X)).trans
      sc.externalCoveringNumber_le_encard
    rw [mul_comm (2 : ℝ≥0), div_mul_cancel₀ _ (by norm_num)] at h
    exact ne_of_lt (h.trans_lt sf.encard_lt_top)
  have finite (n : ℕ) : (net n).Finite := by
    apply encard_lt_top_iff.mp
    rw [encard_maximalSeparatedSet (pack n)]
    exact lt_top_iff_ne_top.mpr (pack n)
  let centers (n : ℕ) := (finite n).toFinset
  let neighborhood (n : ℕ) (x : X) := closedEBall x ((radius n : ℝ≥0∞) / 3)
  have pairwise (n : ℕ) : (↑(centers n) : Set X).PairwiseDisjoint (neighborhood n) := by
    intro x hx y hy different
    apply Set.disjoint_left.mpr
    intro z zx zy
    have sep := (isSeparated_maximalSeparatedSet (ε := radius n) (A := (univ : Set X)))
      (by simpa [centers, net] using hx) (by simpa [centers, net] using hy) different
    apply (not_lt_of_ge (a := edist x y) (b := (radius n : ℝ≥0∞)) ?_) sep
    calc
      edist x y ≤ edist x z + edist z y := edist_triangle _ _ _
      _ ≤ (radius n : ℝ≥0∞) / 3 + (radius n : ℝ≥0∞) / 3 := by
        exact add_le_add (by rw [edist_comm]; exact zx) zy
      _ ≤ _ := by
        rw [← two_mul, div_eq_mul_inv]
        calc
          _ = (radius n : ℝ≥0∞) * (2 * (3 : ℝ≥0∞)⁻¹) := by ac_rfl
          _ ≤ (radius n : ℝ≥0∞) * 1 := by
            gcongr
            have h : (2 : ℝ≥0) * 3⁻¹ ≤ 1 := by
              rw [← div_eq_mul_inv]
              exact (div_le_iff₀ (by norm_num : (0 : ℝ≥0) < 3)).2 (by norm_num)
            simpa only [ENNReal.coe_mul, ENNReal.coe_inv (by norm_num : (3 : ℝ≥0) ≠ 0),
              ENNReal.coe_ofNat, ENNReal.coe_one] using
                (ENNReal.coe_le_coe.mpr h : ((2 * 3⁻¹ : ℝ≥0) : ℝ≥0∞) ≤ ((1 : ℝ≥0) : ℝ≥0∞))
          _ = _ := mul_one _
  let cap : ℝ≥0∞ := 6 ^ (d : ℝ) * c⁻¹
  have capFinite : cap ≠ ∞ := ENNReal.mul_ne_top (ENNReal.rpow_ne_top_of_nonneg d.coe_nonneg (by simp))
    (ENNReal.inv_ne_top.mpr cPos)
  have sumBound (n : ℕ) :
      (∑ i : centers n, ediam (closedEBall (i : X) (radius n)) ^ (d : ℝ)) ≤
        cap * μ univ := by
    let r : ℝ≥0∞ := radius n
    let k : ℝ≥0∞ := c * (r / 3) ^ (d : ℝ)
    have cardBound : ((centers n).card : ℝ≥0∞) * k ≤ μ univ := by
      calc
        _ = ∑ _ ∈ centers n, k := by simp
        _ ≤ ∑ i ∈ centers n, μ (neighborhood n i) :=
          Finset.sum_le_sum (fun i _ => lower i (r / 3) (by
            exact ENNReal.div_pos (by simpa [r] using positive n) (by norm_num)) (small n))
        _ = μ (⋃ i ∈ centers n, neighborhood n i) :=
          (measure_biUnion_finset (pairwise n) (fun _ _ => isClosed_closedEBall.measurableSet)).symm
        _ ≤ μ univ := measure_mono (subset_univ _)
    have scale : (2 * r) ^ (d : ℝ) = cap * k := by
      calc
        _ = (6 * (r / 3)) ^ (d : ℝ) := by
          have h : (6 : ℝ≥0) * 3⁻¹ = 2 := by norm_num
          have coefficient : (6 : ℝ≥0∞) * 3⁻¹ = 2 := by
            simpa only [ENNReal.coe_mul, ENNReal.coe_inv (by norm_num : (3 : ℝ≥0) ≠ 0),
              ENNReal.coe_ofNat] using congrArg (fun x : ℝ≥0 => (x : ℝ≥0∞)) h
          have dilation : (2 : ℝ≥0∞) * r = 6 * (r / 3) := by
            rw [div_eq_mul_inv, ← coefficient]
            ac_rfl
          rw [dilation]
        _ = 6 ^ (d : ℝ) * (r / 3) ^ (d : ℝ) := ENNReal.mul_rpow_of_nonneg _ _ d.coe_nonneg
        _ = _ := by
          dsimp [cap, k]
          rw [← mul_assoc, mul_assoc (6 ^ (d : ℝ)), ENNReal.inv_mul_cancel cPos cFinite, mul_one]
    calc
      _ ≤ ∑ _ : centers n, (2 * r) ^ (d : ℝ) :=
        Finset.sum_le_sum fun _ _ => ENNReal.rpow_le_rpow ediam_closedEBall_le d.coe_nonneg
      _ = cap * (((centers n).card : ℝ≥0∞) * k) := by
        rw [scale]
        simp [mul_left_comm, mul_comm, mul_assoc]
      _ ≤ _ := by gcongr
  have tendRadius : Tendsto (fun n => (2 : ℝ≥0∞) * (radius n : ℝ≥0∞)) atTop (𝓝 0) := by
    simpa using ENNReal.Tendsto.const_mul shrinks (Or.inr (by simp : (2 : ℝ≥0∞) ≠ ∞))
  have hCover (n : ℕ) : (univ : Set X) ⊆ ⋃ i : centers n, closedEBall (i : X) (radius n) := by
    intro x _
    obtain ⟨i, hi, close⟩ := (isCover_maximalSeparatedSet (pack n)) (mem_univ x)
    have inFinset : i ∈ centers n := (finite n).mem_toFinset.mpr hi
    exact mem_iUnion.mpr ⟨⟨i, inFinset⟩, close⟩
  have bound := Measure.hausdorffMeasure_le_liminf_sum (d : ℝ) (univ : Set X) _ tendRadius
    (fun n (i : centers n) => closedEBall (i : X) (radius n))
    (Eventually.of_forall fun _ _ => ediam_closedEBall_le) (Eventually.of_forall hCover)
  have lim := liminf_le_of_frequently_le' ((Eventually.of_forall sumBound).frequently
    (f := atTop))
  exact dimH_le_of_hausdorffMeasure_ne_top
    (ne_of_lt ((bound.trans lim).trans_lt (ENNReal.mul_lt_top capFinite.lt_top (measure_lt_top _ _))))

/-- Positive finite two-sided power-law mass bounds determine Hausdorff dimension. -/
theorem hausdorff_dimension_of_ball_growth {X : Type*} [MetricSpace X] [CompactSpace X]
    [MeasurableSpace X] [BorelSpace X] (μ : Measure X) [IsFiniteMeasure μ]
    (c C r₀ : ℝ≥0∞) (d : ℝ≥0) (cPos : c ≠ 0) (cFinite : c ≠ ∞)
    (Cpos : C ≠ 0) (Cfinite : C ≠ ∞) (rPos : 0 < r₀) (nonzero : μ univ ≠ 0)
    (radius : ℕ → ℝ≥0) (positive : ∀ n, radius n ≠ 0)
    (shrinks : Tendsto (fun n => (radius n : ℝ≥0∞)) atTop (𝓝 0))
    (small : ∀ n, (radius n : ℝ≥0∞) / 3 ≤ r₀)
    (lower : ∀ x r, 0 < r → r ≤ r₀ → c * r ^ (d : ℝ) ≤ μ (closedEBall x r))
    (upper : ∀ x r, r ≤ r₀ → μ (closedEBall x r) ≤ C * r ^ (d : ℝ)) :
    dimH (univ : Set X) = (d : ℝ≥0∞) :=
  le_antisymm (dimH_upper_of_lower_ball_mass μ c r₀ d cPos cFinite radius positive shrinks small lower)
    (dimH_lower_of_upper_ball_mass μ C r₀ d Cpos Cfinite rPos nonzero upper)

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.dimH_lower_of_upper_ball_mass
#print axioms QBDMathlib.Ch05.dimH_upper_of_lower_ball_mass
#print axioms QBDMathlib.Ch05.hausdorff_dimension_of_ball_growth
