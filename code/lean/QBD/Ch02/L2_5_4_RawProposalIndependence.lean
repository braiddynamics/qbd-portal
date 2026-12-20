module

public import QBD.Ch02.L2_5_3_IndependenceCaseB

@[expose] public section

namespace QBD.Ch02

variable {n : Nat}

-- A raw proposal records a fresh chord at its constructor height and a valid search horizon.
structure RawProposal (n : Nat) where
  old : FinTimestampedGraph n
  v : Fin n
  w : Fin n
  u : Fin n
  h : Nat
  L : Nat
  fresh : ¬ old.edges (u, v)
  heightCorrect : h = creationHeight old u
  horizon : 2 ≤ L

-- The raw output inserts the chord without evaluating any admission predicate.
def RawProposal.output (p : RawProposal n) : FinTimestampedGraph n :=
  insertFiniteChord p.old (p.u, p.v) p.h

-- The output directed-link test.
def outputAxiom1 (p : RawProposal n) : Prop := SatisfiesAxiom1 p.output

-- The geometric test uses the specified middle vertex and an absent return edge.
def geometricAdmission (p : RawProposal n) : Prop :=
  ThreeDistinct p.v p.w p.u ∧ FinitePUC p.old p.v p.w p.u ∧ ¬ p.old.edges (p.u, p.v)

/-- On a raw proposal the freshness proof is supplied, so the geometric test is Axiom 2. -/
theorem geometric_admission_iff_axiom2 (p : RawProposal n) :
    geometricAdmission p ↔ GeometricConstructibility p.old.toDiGraph p.v p.w p.u := by
  exact ⟨fun ⟨⟨vw, vu, wu⟩, ⟨first, second, unique⟩, _⟩ => ⟨⟨vw, wu, vu, first, second⟩, unique⟩,
    fun ⟨⟨vw, wu, vu, first, second⟩, unique⟩ => ⟨⟨vw, vu, wu⟩, ⟨first, second, unique⟩, p.fresh⟩⟩

-- The bounded guard excludes a simple increasing reverse witness below the chord height.
def boundedReverseOk (p : RawProposal n) : Prop :=
  ¬ ∃ path, FinMediatedPath p.old p.v p.u path ∧ path.length ≤ p.L ∧
    ∃ last, path.getLast? = some last ∧ p.old.height last < p.h

-- The output closure test examines the entire merged graph.
def outputClosureOk (p : RawProposal n) : Prop := SatisfiesAxiom3 p.output

-- Butterfly vertex labels in order A, Z, D, C, B.
def butterflyOld : FinTimestampedGraph 5 :=
  graphFrom [((0, 1), 1), ((1, 2), 2), ((2, 3), 3), ((3, 1), 4), ((1, 4), 5)]

-- Raw proposal with a missing second support edge.
def proposal1 (L : Nat) (minimum : 2 ≤ L) : RawProposal 4 where
  old := initialTree
  v := 0
  w := 1
  u := 3
  h := 1
  L := L
  fresh := by decide
  heightCorrect := by decide
  horizon := minimum

-- Raw proposal whose output retains the isolated loop.
def proposal2 (L : Nat) (minimum : 2 ≤ L) : RawProposal 4 where
  old := G_B_base
  v := 0
  w := 1
  u := 2
  h := 1
  L := L
  fresh := by decide
  heightCorrect := by decide
  horizon := minimum

-- Raw butterfly proposal closing the support A, Z, B at height six.
def proposal3 (L : Nat) (minimum : 2 ≤ L) : RawProposal 5 where
  old := butterflyOld
  v := 0
  w := 1
  u := 4
  h := 6
  L := L
  fresh := by decide
  heightCorrect := by decide
  horizon := minimum

/-- Adding the height-one return edge to the four-vertex path mediates only vertex 2 to vertex 0. -/
private theorem proposal1_mediated_relation :
    ∀ a b, FinMediated (insertFiniteChord initialTree (3, 0) 1) a b ↔ a = 2 ∧ b = 0 := by decide

-- Raw proposal truth-table row one.
/-- The malformed support fails geometry. The directed-link test and both causal tests pass. -/
theorem raw_proposal_1 (L : Nat) (minimum : 2 ≤ L) :
    outputAxiom1 (proposal1 L minimum) ∧ ¬ geometricAdmission (proposal1 L minimum) ∧
      boundedReverseOk (proposal1 L minimum) ∧ outputClosureOk (proposal1 L minimum) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · change ∀ a b, (insertFiniteChord initialTree (3, 0) 1).edges (a, b) →
      a ≠ b ∧ ¬ (insertFiniteChord initialTree (3, 0) 1).edges (b, a)
    decide
  · intro admission
    exact (by decide : ¬ initialTree.edges (1, 3)) admission.2.1.2.1
  · rintro ⟨path, witness, _, _⟩
    exact uniform_no_mediated (G := initialTree) (height := 0) (by decide) 0 3 ⟨path, witness⟩
  · exact axiom3_of_single_arrow (by decide) (fun a b => (proposal1_mediated_relation a b).mp)

-- Raw proposal truth-table row two.
/-- The isolated loop fails the directed-link test. The supported chord passes geometry and both causal tests. -/
theorem raw_proposal_2 (L : Nat) (minimum : 2 ≤ L) :
    ¬ outputAxiom1 (proposal2 L minimum) ∧ geometricAdmission (proposal2 L minimum) ∧
      boundedReverseOk (proposal2 L minimum) ∧ outputClosureOk (proposal2 L minimum) := by
  refine ⟨independence_case_b.1, ?_, ?_, independence_case_b.2.2.2⟩
  · change ThreeDistinct (0 : Fin 4) 1 2 ∧ FinitePUC G_B_base 0 1 2 ∧
      ¬ G_B_base.edges (2, 0)
    decide
  · rintro ⟨path, witness, _, _⟩
    exact uniform_no_mediated (G := G_B_base) (height := 0) (by decide) 0 2 ⟨path, witness⟩

-- Raw proposal truth-table row three.
/-- The butterfly passes the directed-link and geometry tests. Its old two-edge
reverse witness fails the guard at every permitted horizon, and its output has a mediated diagonal. -/
theorem raw_proposal_3 (L : Nat) (minimum : 2 ≤ L) :
    outputAxiom1 (proposal3 L minimum) ∧ geometricAdmission (proposal3 L minimum) ∧
      ¬ boundedReverseOk (proposal3 L minimum) ∧ ¬ outputClosureOk (proposal3 L minimum) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · change ∀ a b, (insertFiniteChord butterflyOld (4, 0) 6).edges (a, b) →
      a ≠ b ∧ ¬ (insertFiniteChord butterflyOld (4, 0) 6).edges (b, a)
    decide
  · change ThreeDistinct (0 : Fin 5) 1 4 ∧ FinitePUC butterflyOld 0 1 4 ∧
      ¬ butterflyOld.edges (4, 0)
    decide
  · intro guard
    apply guard
    have witness : FinMediatedPath butterflyOld 0 4 [(0, 1), (1, 4)] := by decide
    have below : butterflyOld.height (1, 4) < 6 := by decide
    exact ⟨[(0, 1), (1, 4)], witness, minimum, (1, 4), rfl, below⟩
  · intro acyclic
    let output := insertFiniteChord butterflyOld (4, 0) 6
    have forward : FinMediatedPath output 0 2 [(0, 1), (1, 2)] := by decide
    have backward : FinMediatedPath output 2 0 [(2, 3), (3, 1), (1, 4), (4, 0)] := by decide
    exact acyclic 0 (.prepend ⟨_, forward⟩ (.single ⟨_, backward⟩))

end QBD.Ch02

#print axioms QBD.Ch02.raw_proposal_1
#print axioms QBD.Ch02.raw_proposal_2
#print axioms QBD.Ch02.raw_proposal_3
#print axioms QBD.Ch02.geometric_admission_iff_axiom2
