module

public import QBD.Ch02.FiniteModels

@[expose] public section

namespace QBD.Ch02

-- Closed data for the uniform-height directed square.
def G_A : FinTimestampedGraph 4 := graphFrom [((0, 1), 0), ((1, 2), 0), ((2, 3), 0), ((3, 0), 0)]

-- The Case A cycle witness.
/-- The four distinct perimeter vertices close to the starting vertex. -/
private theorem square_cycle : FinSimpleCycle G_A [0, 1, 2, 3] := by decide

-- Case A has no mediated pairs.
/-- The square's uniform height prevents every increasing two-edge prefix. -/
theorem case_a_mediated_empty : ∀ a b, ¬ FinMediated G_A a b :=
  uniform_no_mediated (height := 0) (by decide)

-- Independence Case A.
/-- The uniform-height square satisfies Axioms 1 and 3 but its four-cycle
violates both the static and constructive geometry predicates. -/
theorem independence_case_a :
    SatisfiesAxiom1 G_A ∧ SatisfiesAxiom3 G_A ∧
      ¬ SatisfiesStaticAxiom2 G_A ∧ ¬ SatisfiesConstructiveAxiom2 G_A := by
  refine ⟨?_, axiom3_of_empty case_a_mediated_empty, ?_, ?_⟩
  · unfold SatisfiesAxiom1 DirectedCausalLink TimestampedGraph.toDiGraph
    decide
  · intro static
    exact (by decide : ([0, 1, 2, 3] : List (Fin 4)).length ≠ 3)
      (static.1 _ square_cycle (by decide))
  · intro built
    exact accretion_no_long_cycle built _ square_cycle (by decide)

end QBD.Ch02

#print axioms QBD.Ch02.case_a_mediated_empty
#print axioms QBD.Ch02.independence_case_a
