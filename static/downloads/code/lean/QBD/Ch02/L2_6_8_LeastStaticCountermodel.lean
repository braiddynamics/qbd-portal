module

public import QBD.Ch02.L2_6_7_LeastConstructiveCountermodel

@[expose] public section

namespace QBD.Ch02

-- The butterfly uses vertex order A, Z, D, C, B.
def butterflyBase : FinTimestampedGraph 5 :=
  graphFrom [((0, 1), 1), ((1, 2), 2), ((2, 3), 3), ((1, 4), 5)]

-- Add C to Z at the constructor height four.
def butterflyFirst : FinTimestampedGraph 5 := insertFiniteChord butterflyBase (3, 1) 4

-- Add B to A at the constructor height six to complete the butterfly.
def butterfly : FinTimestampedGraph 5 := insertFiniteChord butterflyFirst (4, 0) 6

-- Allow reduction through the finite lists in the cycle certificates.
set_option maxRecDepth 4096

/-- Two constructor steps produce the butterfly at the source-maximum heights. -/
theorem butterfly_accretion : SatisfiesConstructiveAxiom2 butterfly := by
  have base : SatisfiesConstructiveAxiom2 butterflyBase := by
    refine .base (certify_cycles (by decide)) ?_
    unfold AllSimple2PathsCompliant
    decide
  have afterFirst : SatisfiesConstructiveAxiom2 butterflyFirst := by
    change SatisfiesConstructiveAxiom2 (insertFiniteChord butterflyBase (3, 1)
      (creationHeight butterflyBase 3))
    exact .accrete base 1 2 3 (by decide) (by decide) (by decide) (certify_cycles (by decide))
  change SatisfiesConstructiveAxiom2 (insertFiniteChord butterflyFirst (4, 0)
    (creationHeight butterflyFirst 4))
  exact .accrete afterFirst 0 1 4 (by decide) (by decide) (by decide) (certify_cycles (by decide))

-- Five-vertex static attainment and independence of Axiom 3.
/-- Both geometric predicates and Axiom 1 hold. The paths from A to D and D to A
are individually simple and strictly increasing, giving a closure diagonal at A. -/
theorem butterfly_countermodel :
    SatisfiesAxiom1 butterfly ∧ SatisfiesStaticAxiom2 butterfly ∧
    SatisfiesConstructiveAxiom2 butterfly ∧ FinMediated butterfly 0 2 ∧ FinMediated butterfly 2 0 ∧
    Reachable (FinMediated butterfly) 0 0 ∧ ¬ SatisfiesAxiom3 butterfly := by
  have ad : FinMediated butterfly 0 2 := ⟨[(0, 1), (1, 2)], by decide⟩
  have da : FinMediated butterfly 2 0 := ⟨[(2, 3), (3, 1), (1, 4), (4, 0)], by decide⟩
  have diagonal : Reachable (FinMediated butterfly) 0 0 := .prepend ad (.single da)
  refine ⟨?_, ⟨certify_cycles (by decide), ?_⟩, butterfly_accretion, ad, da,
    diagonal, fun acyclic => acyclic 0 diagonal⟩
  · unfold SatisfiesAxiom1 DirectedCausalLink TimestampedGraph.toDiGraph
    decide
  · unfold AllSimple2PathsCompliant
    decide

/-- Smaller graphs satisfying both local static predicates are acyclic, while the butterfly is cyclic. -/
theorem least_static_countermodel :
    (∀ {n} (G : FinTimestampedGraph n), n < 5 → SatisfiesAxiom1 G →
      SatisfiesStaticAxiom2 G → SatisfiesAxiom3 G) ∧
    (∃ G : FinTimestampedGraph 5, SatisfiesAxiom1 G ∧ SatisfiesStaticAxiom2 G ∧
      SatisfiesConstructiveAxiom2 G ∧ ¬ SatisfiesAxiom3 G) := by
  refine ⟨fun G size ax static => four_vertex_static_acyclic (G := G) (by omega) ax static, ?_⟩
  obtain ⟨ax, static, constructed, _, _, _, cyclic⟩ := butterfly_countermodel
  exact ⟨butterfly, ax, static, constructed, cyclic⟩

end QBD.Ch02

#print axioms QBD.Ch02.butterfly_accretion
#print axioms QBD.Ch02.butterfly_countermodel
#print axioms QBD.Ch02.least_static_countermodel
