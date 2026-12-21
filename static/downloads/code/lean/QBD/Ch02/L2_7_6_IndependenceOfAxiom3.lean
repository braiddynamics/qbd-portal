module

public import QBD.Ch02.L2_6_8_LeastStaticCountermodel

@[expose] public section

namespace QBD.Ch02

/-- The five-vertex butterfly satisfies both local geometry tests and violates Axiom 3. -/
theorem axiom3_independent_of_local_axioms :
    ∃ G : FinTimestampedGraph 5, SatisfiesAxiom1 G ∧ SatisfiesStaticAxiom2 G ∧
      SatisfiesConstructiveAxiom2 G ∧ ¬ SatisfiesAxiom3 G := by
  obtain ⟨links, static, constructed, _, _, _, cyclic⟩ := butterfly_countermodel
  exact ⟨butterfly, links, static, constructed, cyclic⟩

end QBD.Ch02

#print axioms QBD.Ch02.axiom3_independent_of_local_axioms
