module

public import QBD.Ch02.L2_2_3_ThermodynamicNullity
public import Mathlib.Analysis.SpecialFunctions.Log.Base

@[expose] public section

namespace QBDMathlib.Ch02

noncomputable section

/-- A self-loop gives a bijection on the selected simple paths and leaves every
transported path distribution's entropy unchanged. -/
theorem self_loop_shannon_entropy {V : Type*} (E : QBD.Edge V → Prop) (x a b : V)
    (select : List (QBD.Edge V) → Prop)
    (catalog : Finset (List (QBD.Edge V)))
    [DecidablePred (fun path => select path ∧ QBD.IsSimple a path ∧ QBD.DirectedEdgePath E a b path)]
    [DecidablePred (fun path => select path ∧ QBD.IsSimple a path ∧
      QBD.DirectedEdgePath (fun e => E e ∨ e = (x, x)) a b path)]
    (weights : List (QBD.Edge V) → ℝ) :
    (∑ path ∈ catalog.filter (fun path => select path ∧ QBD.IsSimple a path ∧
      QBD.DirectedEdgePath (fun e => E e ∨ e = (x, x)) a b path),
        -(weights path * Real.logb 2 (weights path))) =
    (∑ path ∈ catalog.filter (fun path => select path ∧ QBD.IsSimple a path ∧
      QBD.DirectedEdgePath E a b path), -(weights path * Real.logb 2 (weights path))) := by
  congr 1
  ext path
  simp only [Finset.mem_filter]
  constructor
  · rintro ⟨listed, selected, simple, directed⟩
    exact ⟨listed, selected, simple,
      (QBD.Ch02.self_loop_simple_path_equivalence E x a b path simple).mp directed⟩
  · rintro ⟨listed, selected, simple, directed⟩
    exact ⟨listed, selected, simple,
      (QBD.Ch02.self_loop_simple_path_equivalence E x a b path simple).mpr directed⟩

/-- Adding a self-loop preserves the normalized law and its Shannon entropy in bits. -/
theorem self_loop_path_law_entropy_invariant {V : Type*} (E : QBD.Edge V → Prop) (x a b : V)
    (select : List (QBD.Edge V) → Prop) (catalog : Finset (List (QBD.Edge V)))
    [DecidablePred (fun path => select path ∧ QBD.IsSimple a path ∧ QBD.DirectedEdgePath E a b path)]
    [DecidablePred (fun path => select path ∧ QBD.IsSimple a path ∧
      QBD.DirectedEdgePath (fun e => E e ∨ e = (x, x)) a b path)]
    (w : List (QBD.Edge V) → ℝ) :
    let S := catalog.filter (fun path => select path ∧ QBD.IsSimple a path ∧
      QBD.DirectedEdgePath E a b path)
    let S' := catalog.filter (fun path => select path ∧ QBD.IsSimple a path ∧
      QBD.DirectedEdgePath (fun e => E e ∨ e = (x, x)) a b path)
    let entropy := fun (paths : Finset (List (QBD.Edge V))) =>
      ∑ path ∈ paths, -(w path * Real.logb 2 (w path))
    (∀ path ∈ S, 0 ≤ w path) → (∑ path ∈ S, w path = 1) →
      S' = S ∧ (∀ path ∈ S', 0 ≤ w path) ∧ (∑ path ∈ S', w path = 1) ∧
      entropy S' = entropy S ∧ 0 ≤ entropy S ∧
      (S.Nonempty → (∀ path ∈ S, w path = (S.card : ℝ)⁻¹) →
        entropy S' = Real.logb 2 (S.card : ℝ) ∧ entropy S = Real.logb 2 (S.card : ℝ)) := by
  intro S S' entropy nonnegative normalized
  have paths_eq : S' = S := by
    ext path
    dsimp [S, S']
    simp only [Finset.mem_filter]
    by_cases simple : QBD.IsSimple a path
    · simp [simple, QBD.Ch02.self_loop_simple_path_equivalence E x a b path simple]
    · simp [simple]
  refine ⟨paths_eq, paths_eq.symm ▸ nonnegative, paths_eq.symm ▸ normalized,
    congrArg entropy paths_eq, ?_, ?_⟩
  · apply Finset.sum_nonneg
    intro path member
    have weight := nonnegative path member
    have upper : w path ≤ 1 := normalized ▸ Finset.single_le_sum nonnegative member
    exact neg_nonneg.mpr (mul_nonpos_of_nonneg_of_nonpos weight
      (Real.logb_nonpos (by norm_num) weight upper))
  · intro _ uniform
    have law : entropy S = Real.logb 2 (S.card : ℝ) := by
      change (∑ path ∈ S, -(w path * Real.logb 2 (w path))) = _
      calc
        _ = ∑ path ∈ S, w path * Real.logb 2 (S.card : ℝ) := by
          apply Finset.sum_congr rfl
          intro path member
          rw [uniform path member, Real.logb_inv, mul_neg, neg_neg]
        _ = _ := by rw [← Finset.sum_mul, normalized, one_mul]
    exact ⟨(congrArg entropy paths_eq).trans law, law⟩

end

end QBDMathlib.Ch02

#print axioms QBDMathlib.Ch02.self_loop_shannon_entropy
#print axioms QBDMathlib.Ch02.self_loop_path_law_entropy_invariant
