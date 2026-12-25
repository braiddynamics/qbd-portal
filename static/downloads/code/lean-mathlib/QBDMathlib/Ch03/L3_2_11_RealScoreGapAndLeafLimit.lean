module

public import QBDMathlib.Ch03.L3_2_10_StructuralOptimalityMetric
public import QBD.Ch03.L3_1_7_GlobalAcyclicity
public import QBD.Ch03.L3_2_11_QuantitativeSupremacy
public import QBD.Ch03.L3_2_14_ExtensiveLeafBoundary
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Data.Fin.VecNotation

@[expose] public section

open Filter
open scoped Topology

namespace QBDMathlib.Ch03

private theorem log2_two : Real.logb 2 2 = 1 := Real.logb_self_eq_one (by norm_num)

private theorem log2_double {x : ℝ} (hx : x ≠ 0) :
    Real.logb 2 (2 * x) = 1 + Real.logb 2 x := by
  rw [Real.logb_mul (by norm_num) hx, log2_two]

private theorem log2_four : Real.logb 2 4 = 2 := by
  rw [show (4 : ℝ) = 2 * 2 by norm_num, log2_double (by norm_num), log2_two]
  norm_num

private theorem log2_eight : Real.logb 2 8 = 3 := by
  rw [show (8 : ℝ) = 2 * 4 by norm_num, log2_double (by norm_num), log2_four]
  norm_num

private theorem log2_six : Real.logb 2 6 = 1 + Real.logb 2 3 := by
  rw [show (6 : ℝ) = 2 * 3 by norm_num, log2_double (by norm_num)]

private theorem log2_nine : Real.logb 2 9 = 2 * Real.logb 2 3 := by
  rw [show (9 : ℝ) = 3 * 3 by norm_num, Real.logb_mul (by norm_num) (by norm_num)]
  ring

private theorem log2_fortyEight : Real.logb 2 48 = 4 + Real.logb 2 3 := by
  calc
    Real.logb 2 48 = Real.logb 2 (8 * 6) := by norm_num
    _ = 4 + Real.logb 2 3 := by
      rw [Real.logb_mul (by norm_num) (by norm_num), log2_eight, log2_six]
      ring

private theorem log2_over_ten {x : ℝ} (hx : x ≠ 0) :
    Real.logb 2 (x / 10) = Real.logb 2 x - Real.logb 2 10 :=
  Real.logb_div hx (by norm_num)

/-- The gap at equal weights for the orbit lists specified in the task. -/
theorem real_score_gap :
    structuralOptimalityScore (1 / 2) (Real.logb 2 8) (orbitEntropy 10 ![1, 1, 2, 2, 2, 2]) <
    structuralOptimalityScore (1 / 2) (Real.logb 2 48) (orbitEntropy 10 ![1, 3, 6]) := by
  simp [structuralOptimalityScore, orbitEntropy, Fin.sum_univ_succ]
  rw [log2_eight, log2_fortyEight]
  simp [log2_over_ten, log2_six]
  have nonneg : 0 ≤ Real.logb 2 3 := Real.logb_nonneg (by norm_num) (by norm_num)
  linarith

theorem logb_two_three_bounds : (1 : ℝ) < Real.logb 2 3 ∧ Real.logb 2 3 < 2 := by
  constructor
  · calc
      1 = Real.logb 2 2 := log2_two.symm
      _ < Real.logb 2 3 := Real.logb_lt_logb (by norm_num) (by norm_num) (by norm_num)
  · calc
      Real.logb 2 3 < Real.logb 2 4 := Real.logb_lt_logb (by norm_num) (by norm_num) (by norm_num)
      _ = 2 := log2_four

/-- The gap exceeds three fifths throughout the range beginning at weight two fifths. -/
theorem core_orbit_real_score_gap_interval (w : ℝ) (hw : 2 / 5 ≤ w) :
    structuralOptimalityScore w (Real.logb 2 8) (orbitEntropy 10 ![2, 2, 2, 4]) + 3 / 5 <
      structuralOptimalityScore w (Real.logb 2 48) (orbitEntropy 10 ![1, 3, 6]) := by
  have ⟨lower, upper⟩ := logb_two_three_bounds
  have increasing : 0 ≤ (w - 2 / 5) * (1 / 5 + 19 / 10 * Real.logb 2 3) :=
    mul_nonneg (sub_nonneg.mpr hw) (by linarith)
  simp [structuralOptimalityScore, orbitEntropy, Fin.sum_univ_succ]
  rw [log2_eight, log2_fortyEight]
  simp [log2_over_ten, log2_four, log2_six]
  have margin : 0 < (7 / 50 : ℝ) * (2 - Real.logb 2 3) :=
    mul_pos (by norm_num) (sub_pos.mpr upper)
  nlinarith only [margin, increasing]

/-- The same comparison for the orbit partition verified by Core and used in §3.2.11. -/
theorem core_orbit_real_score_gap :
    QBD.Ch03.expandedOrbitSizes QBD.Ch03.starSkeleton = [1, 3, 6] ∧
    (QBD.Ch03.expandedOrbitSizes QBD.Ch03.pathSkeleton).Perm [2, 2, 2, 4] ∧
    QBD.Ch03.attachmentPermutationCount QBD.Ch03.starSkeleton = 48 ∧
    QBD.Ch03.attachmentPermutationCount QBD.Ch03.pathSkeleton = 8 ∧
    structuralOptimalityScore (1 / 2) (Real.logb 2 8) (orbitEntropy 10 ![2, 2, 2, 4]) <
      structuralOptimalityScore (1 / 2) (Real.logb 2 48) (orbitEntropy 10 ![1, 3, 6]) := by
  obtain ⟨_, _, _, _, betheCount, caterpillarCount⟩ := QBD.Ch03.ten_vertex_symmetry_factors
  refine ⟨QBD.Ch03.ten_vertex_orbit_sizes.1, QBD.Ch03.ten_vertex_orbit_sizes.2,
    betheCount, caterpillarCount, ?_⟩
  exact (lt_add_of_pos_right _ (by norm_num : (0 : ℝ) < 3 / 5)).trans
    (core_orbit_real_score_gap_interval (1 / 2) (by norm_num))

/-- In a family of regular Bethe fragments reaching depth `d`, Core's finite handshaking
identity expresses the leaf fraction as its limiting value plus a term vanishing with size. -/
theorem bethe_leaf_fraction_tendsto {b : ℕ} (hb : 3 ≤ b) {N : ℕ → ℕ}
    (G : ∀ d, QBD.Ch03.VacuumTopology (N d)) (regular : ∀ d, (G d).RegularBranching b)
    (reachesDepth : ∀ d, ∃ v, d ≤ (G d).depth v) :
    Tendsto (fun d => ((G d).leafCount : ℝ) / N d) atTop
      (𝓝 (((b : ℝ) - 2) / ((b : ℝ) - 1))) := by
  have depthBound (d : ℕ) : d ≤ N d := by
    obtain ⟨v, reaches⟩ := reachesDepth d
    exact reaches.trans (((G d).depth_bounds v).2.trans (Nat.sub_le _ _))
  have sizeTends : Tendsto (fun d => (N d : ℝ)) atTop atTop :=
    tendsto_atTop_mono (fun d => by exact_mod_cast depthBound d) tendsto_natCast_atTop_atTop
  have b₁ : (b : ℝ) - 1 ≠ 0 := by
    have : (3 : ℝ) ≤ b := by exact_mod_cast hb
    linarith
  have correction : Tendsto (fun d => (2 / ((b : ℝ) - 1)) / (N d : ℝ)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop sizeTends
  have total : Tendsto (fun d => ((b : ℝ) - 2) / ((b : ℝ) - 1) +
      (2 / ((b : ℝ) - 1)) / (N d : ℝ)) atTop (𝓝 (((b : ℝ) - 2) / ((b : ℝ) - 1))) := by
    simpa only [add_zero] using tendsto_const_nhds.add correction
  apply total.congr'
  filter_upwards [eventually_ge_atTop (1 : ℕ)] with d hd
  have n₀ : (N d : ℝ) ≠ 0 := by exact_mod_cast (show N d ≠ 0 by have := depthBound d; omega)
  have castCount := congrArg (fun n : ℕ => (n : ℝ)) ((G d).bethe_handshaking (regular d)).leaf_scaled
  push_cast [show 1 ≤ b by omega, show 2 ≤ b by omega] at castCount
  field_simp
  linear_combination -castCount

theorem trivalent_leaf_fraction_tendsto {N : ℕ → ℕ}
    (G : ∀ d, QBD.Ch03.VacuumTopology (N d)) (regular : ∀ d, (G d).RegularBranching 3)
    (reachesDepth : ∀ d, ∃ v, d ≤ (G d).depth v) :
    Tendsto (fun d => ((G d).leafCount : ℝ) / N d) atTop (𝓝 (1 / 2)) := by
  convert bethe_leaf_fraction_tendsto (by decide : 3 ≤ 3) G regular reachesDepth using 2
  norm_num

/-- Exact orbit-entropy difference between the N=10 Bethe fragment (`[1, 3, 6]`)
and the N=10 Star graph (`[1, 9]`). -/
theorem bethe_star_orbit_entropy_diff :
    orbitEntropy 10 ![1, 3, 6] - orbitEntropy 10 ![1, 9] =
      (9 / 10 : ℝ) * Real.logb 2 3 - 6 / 10 := by
  simp [orbitEntropy, Fin.sum_univ_succ]
  rw [log2_over_ten (by norm_num : (3 : ℝ) ≠ 0),
    log2_over_ten (by norm_num : (6 : ℝ) ≠ 0),
    log2_over_ten (by norm_num : (9 : ℝ) ≠ 0),
    log2_six, log2_nine]
  ring

/-- The N=10 Bethe fragment (`[1, 3, 6]`) has strictly greater orbit entropy than
the N=10 Star graph (`[1, 9]`), comparing `|Aut| = 48` against `|Aut| = 9! = 362880`. -/
theorem star_lt_bethe_orbit_entropy :
    orbitEntropy 10 ![1, 9] < orbitEntropy 10 ![1, 3, 6] := by
  have hdiff := bethe_star_orbit_entropy_diff
  have hlb := logb_two_three_bounds.1
  linarith

end QBDMathlib.Ch03

#print axioms QBDMathlib.Ch03.logb_two_three_bounds
#print axioms QBDMathlib.Ch03.core_orbit_real_score_gap_interval
#print axioms QBDMathlib.Ch03.core_orbit_real_score_gap
#print axioms QBDMathlib.Ch03.bethe_leaf_fraction_tendsto
#print axioms QBDMathlib.Ch03.trivalent_leaf_fraction_tendsto
#print axioms QBDMathlib.Ch03.star_lt_bethe_orbit_entropy
