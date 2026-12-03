module

public import QBDMathlib.Ch09.L9_1_2_RankConditions
public import QBDMathlib.Ch09.L9_1_3_LowerRankExclusion
public import QBDMathlib.Ch09.L9_1_4_CandidateElimination
public import QBDMathlib.Ch09.L9_2_12_AntiFundamentalMultiplet
public import QBDMathlib.Ch09.L9_2_13_AntisymmetricMultiplet

@[expose] public section

namespace QBDMathlib.Ch09

open scoped BigOperators

theorem antiFundamental_cubic_trace (a : Fin 5 → ℂ) :
    (dualMatrix (Matrix.diagonal a) ^ 3).trace = ∑ i, (-a i) ^ 3 := by
  rw [dualMatrix, Matrix.diagonal_transpose, Matrix.diagonal_neg, Matrix.diagonal_pow]
  simp [Matrix.trace]

theorem exterior_cubic_trace (a : Fin 5 → ℂ) :
    (LinearMap.toMatrix exteriorBasis exteriorBasis (extAction (Matrix.diagonal a)) ^ 3).trace =
      ∑ p : Pair5, (a p.val.1 + a p.val.2) ^ 3 := by
  simp [exterior_diagonal_matrix, Matrix.diagonal_pow, Matrix.trace]

theorem generation_cubic_trace (a : Fin 5 → ℂ) (ha : (Matrix.diagonal a).trace = 0) :
    (dualMatrix (Matrix.diagonal a) ^ 3).trace +
      (LinearMap.toMatrix exteriorBasis exteriorBasis (extAction (Matrix.diagonal a)) ^ 3).trace =
      0 := by
  rw [antiFundamental_cubic_trace, exterior_cubic_trace,
    ← Finset.sum_subtype (Finset.univ.filter (fun p : Fin 5 × Fin 5 => p.1 < p.2))
      (by simp) (fun p => (a p.1 + a p.2) ^ 3), Finset.sum_filter]
  change (∑ i, (-a i) ^ 3) +
    (∑ p : Fin 5 × Fin 5, if p.1 < p.2 then (a p.1 + a p.2) ^ 3 else 0) = 0
  rw [Fintype.sum_prod_type]
  have h := generation_cubic_weights (a 0) (a 1) (a 2) (a 3) (a 4)
    (by simpa [Matrix.trace, Fin.sum_univ_succ, add_assoc] using ha)
  convert h using 1
  norm_num [Fin.sum_univ_succ, add_assoc]

theorem generation_dimension :
    Module.finrank ℂ (Fin 5 → ℂ) + Module.finrank ℂ Skew5 = 15 := by
  simp [exterior_dimension]

theorem minimal_weyl_candidate {H : Type*} [AddCommGroup H] [Module ℝ H]
    [FiniteDimensional ℝ H] (t : RankFourType) (hH : Module.finrank ℝ H ≤ 4)
    (φ : smCartan →ₗ[ℝ] H) (hφ : Function.Injective φ) (ht : ¬ t.weylContainsNeg) :
    Module.finrank ℝ H = 4 ∧ t = .A₄ :=
  ⟨Nat.le_antisymm hH (cartan_rank_bound φ hφ), (unique_rank_four_weyl t).mp ht⟩

/-- Assembly for finite-dimensional Cartan targets and the classified
rank-four candidates, using the Weyl criterion for chirality. -/
theorem minimal_gut_uniqueness {H : Type*} [AddCommGroup H] [Module ℝ H]
    [FiniteDimensional ℝ H] :
    (∀ φ : smCartan →ₗ[ℝ] H, Function.Injective φ → 4 ≤ Module.finrank ℝ H) ∧
    (Module.finrank ℝ H < 4 → ¬ ∃ φ : smCartan →ₗ[ℝ] H, Function.Injective φ) ∧
    (∀ t : RankFourType, ¬ t.weylContainsNeg ↔ t = .A₄) ∧
    (∀ (t : RankFourType), Module.finrank ℝ H ≤ 4 →
      ∀ φ : smCartan →ₗ[ℝ] H, Function.Injective φ → ¬ t.weylContainsNeg →
        Module.finrank ℝ H = 4 ∧ t = .A₄) ∧
    Module.finrank ℂ (Fin 5 → ℂ) + Module.finrank ℂ Skew5 = 15 ∧
    (∀ a : Fin 5 → ℂ, (Matrix.diagonal a).trace = 0 →
      (dualMatrix (Matrix.diagonal a) ^ 3).trace +
        (LinearMap.toMatrix exteriorBasis exteriorBasis (extAction (Matrix.diagonal a)) ^ 3).trace =
        0) :=
  ⟨cartan_rank_bound, lower_rank_exclusion, unique_rank_four_weyl, minimal_weyl_candidate,
    generation_dimension, generation_cubic_trace⟩

end QBDMathlib.Ch09
