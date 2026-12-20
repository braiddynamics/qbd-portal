module

public import QBD.Ch03.Defs

@[expose] public section

namespace QBD.Ch03

universe u

/-- A self-loop violates irreflexivity, and a reciprocal pair violates asymmetry.
This filter applies to arbitrary adjacency before imposing rooted topology. -/
theorem short_range_loop_exclusion {N : Nat} (E : FinDiGraph N)
    (loop : (∃ v, E (v, v) = true) ∨ (∃ x y, x ≠ y ∧ E (x, y) = true ∧ E (y, x) = true)) :
    ¬CausalAdjacency E := by
  intro ⟨irrefl, asymm⟩
  rcases loop with ⟨v, hv⟩ | ⟨x, y, _, hxy, hyx⟩
  · exact Bool.noConfusion ((irrefl v).symm.trans hv)
  · exact Bool.noConfusion ((asymm x y hxy).symm.trans hyx)

end QBD.Ch03

#print axioms QBD.Ch03.short_range_loop_exclusion
