module

public import QBD.Ch02.FiniteModels

@[expose] public section

namespace QBD.Ch02

-- The two-edge base and the disjoint loop in Case B.
def G_B_base : FinTimestampedGraph 4 := graphFrom [((0, 1), 0), ((1, 2), 0), ((3, 3), 0)]

-- The Case B triangle is closed at height one.
def G_B : FinTimestampedGraph 4 := insertFiniteChord G_B_base (2, 0) 1

-- The initial tree also supplies the pre-state of the first raw proposal.
def initialTree : FinTimestampedGraph 4 := graphFrom [((0, 1), 0), ((1, 2), 0), ((2, 3), 0)]

-- Case B has exactly one mediated arrow.
/-- The only simple increasing edge list of length at least two runs from vertex 1 to vertex 0. -/
theorem case_b_mediated_relation : ∀ a b, FinMediated G_B a b ↔ a = 1 ∧ b = 0 := by decide

-- Allow kernel reduction through the full list of bounded vertex sequences.
set_option maxRecDepth 4096

-- The Case B constructive sequence.
/-- The base passes the two-path rule and has no cycles of length at least two.
The fresh return chord has source-maximum height one and adds no long simple cycle. -/
theorem case_b_accretion : SatisfiesConstructiveAxiom2 G_B := by
  have base : SatisfiesConstructiveAxiom2 G_B_base := by
    apply SatisfiesConstructiveAxiom2.base
    · exact certify_cycles (by decide)
    · unfold AllSimple2PathsCompliant
      decide
  change SatisfiesConstructiveAxiom2 (insertFiniteChord G_B_base (2, 0) (creationHeight G_B_base 2))
  exact .accrete base 0 1 2 (by decide) (by decide) (by decide) (certify_cycles (by decide))

-- Independence Case B.
/-- The triangle with an isolated loop satisfies both geometry predicates and
has acyclic mediated closure. The loop violates Axiom 1. -/
theorem independence_case_b :
    ¬ SatisfiesAxiom1 G_B ∧ SatisfiesStaticAxiom2 G_B ∧
      SatisfiesConstructiveAxiom2 G_B ∧ SatisfiesAxiom3 G_B := by
  refine ⟨?_, ⟨certify_cycles (by decide), ?_⟩, case_b_accretion,
    axiom3_of_single_arrow (by decide) (fun a b => (case_b_mediated_relation a b).mp)⟩
  · intro directed
    exact (directed 3 3 (by decide)).1 rfl
  · unfold AllSimple2PathsCompliant
    decide

-- Consistency row of the independence matrix.
/-- The zero-height directed initial tree satisfies the directed-link, static,
constructive, and mediated-closure predicates simultaneously. -/
theorem initial_tree_all_axioms :
    SatisfiesAxiom1 initialTree ∧ SatisfiesStaticAxiom2 initialTree ∧
      SatisfiesConstructiveAxiom2 initialTree ∧ SatisfiesAxiom3 initialTree := by
  have noCycle : ∀ c, FinSimpleCycle initialTree c → 2 ≤ c.length → False :=
    certify_cycles (by decide)
  have puc : AllSimple2PathsCompliant initialTree := by
    unfold AllSimple2PathsCompliant
    decide
  refine ⟨?_, ⟨fun c simple long => (noCycle c simple long).elim, puc⟩,
    .base noCycle puc, axiom3_of_empty (uniform_no_mediated (height := 0) (by decide))⟩
  unfold SatisfiesAxiom1 DirectedCausalLink TimestampedGraph.toDiGraph
  decide

end QBD.Ch02

#print axioms QBD.Ch02.case_b_mediated_relation
#print axioms QBD.Ch02.case_b_accretion
#print axioms QBD.Ch02.independence_case_b
#print axioms QBD.Ch02.initial_tree_all_axioms
