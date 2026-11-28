import QBD.Ch02.L2_2_3_ThermodynamicNullity
import Mathlib.Analysis.SpecialFunctions.Log.Base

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

end

end QBDMathlib.Ch02

#print axioms QBDMathlib.Ch02.self_loop_shannon_entropy
