module

public import QBD.Ch02.L2_5_2_IndependenceCaseA
public import QBD.Ch02.L2_5_3_IndependenceCaseB
public import QBD.Ch02.L2_5_4_RawProposalIndependence

@[expose] public section

namespace QBD.Ch02

-- Assembly of the graph-level independence witnesses.
/-- Both directions of non-entailment hold on the same four-vertex universe with Axiom 3 imposed. -/
theorem axioms_one_two_independent :
    (∃ G : FinTimestampedGraph 4, SatisfiesAxiom1 G ∧ SatisfiesAxiom3 G ∧
      ¬ SatisfiesStaticAxiom2 G ∧ ¬ SatisfiesConstructiveAxiom2 G) ∧
    (∃ G : FinTimestampedGraph 4, ¬ SatisfiesAxiom1 G ∧ SatisfiesStaticAxiom2 G ∧
      SatisfiesConstructiveAxiom2 G ∧ SatisfiesAxiom3 G) :=
  ⟨⟨G_A, independence_case_a⟩, ⟨G_B, independence_case_b⟩⟩

/-- At each permitted cutoff, each raw test can fail on a proposal satisfying the other tests. -/
theorem raw_proposal_tests_independent (L : Nat) (minimum : 2 ≤ L) :
    (∃ p : RawProposal 4, p.L = L ∧ ¬ outputAxiom1 p ∧ geometricAdmission p ∧
      boundedReverseOk p ∧ outputClosureOk p) ∧
    (∃ p : RawProposal 4, p.L = L ∧ outputAxiom1 p ∧ ¬ geometricAdmission p ∧
      boundedReverseOk p ∧ outputClosureOk p) ∧
    (∃ p : RawProposal 5, p.L = L ∧ outputAxiom1 p ∧ geometricAdmission p ∧
      ¬ boundedReverseOk p ∧ ¬ outputClosureOk p) :=
  ⟨⟨proposal2 L minimum, rfl, raw_proposal_2 L minimum⟩,
    ⟨proposal1 L minimum, rfl, raw_proposal_1 L minimum⟩,
    ⟨proposal3 L minimum, rfl, raw_proposal_3 L minimum⟩⟩

end QBD.Ch02

#print axioms QBD.Ch02.axioms_one_two_independent
#print axioms QBD.Ch02.raw_proposal_tests_independent
