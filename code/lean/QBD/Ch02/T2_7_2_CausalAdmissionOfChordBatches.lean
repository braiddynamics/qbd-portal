module

public import QBD.Ch02.L2_7_3_FiniteRadiusIndistinguishability
public import QBD.Ch02.L2_7_4_BoundedReverseWitnessMisses
public import QBD.Ch02.L2_7_5_ExactPosetInvariance
public import QBD.Ch02.L2_7_6_IndependenceOfAxiom3
public import QBD.Ch02.L2_7_7_LoopErasureOfReverseWitnesses
public import QBD.Ch02.L2_7_8_BatchCausalPreservation
public import QBD.Ch02.L2_7_9_FirstTickCausalityOnGradedGraphs

@[expose] public section

namespace QBD.Ch02

/-- Axiom 3 makes the nonempty mediated closure a strict partial order. -/
theorem acyclic_effective_causality_strict_order {V : Type u} {G : RelTimestampedGraph V}
    (acyclic : AcyclicEffectiveCausality G) :
    (∀ a b c, Reachable (Mediated G) a b → Reachable (Mediated G) b c → Reachable (Mediated G) a c) ∧
    (∀ a, ¬ Reachable (Mediated G) a a) ∧
    (∀ a b, Reachable (Mediated G) a b → ¬ Reachable (Mediated G) b a) :=
  ⟨fun _ _ _ => Reachable.trans, acyclic, fun a _ ab ba => acyclic a (ab.trans ba)⟩

/-- The exact tests and the bounded-search conclusions of §2.7.2. -/
structure CausalAdmissionGuarantees : Prop where
  targetTest : ∀ {V : Type} {old merged final : RelTimestampedGraph V} {B : Edge V → Prop},
    BatchMerge old merged B → RetainedSubgraph merged final → Dominates old merged B →
    AcyclicEffectiveCausality old →
    (AcyclicEffectiveCausality final ↔ ∀ t, Target B t → ¬ Reachable (Mediated final) t t)
  gradedFirstTick : ∀ {V : Type} {old merged final : RelTimestampedGraph V} {B : Edge V → Prop}
    {grade : V → Nat} {h : Nat}, BatchMerge old merged B → GradedFirstTick old merged B grade h →
    RetainedSubgraph merged final → AcyclicEffectiveCausality merged ∧ AcyclicEffectiveCausality final
  occurrenceOrder : ∀ {Ω : Type} {birth : Ω → Nat} {D : Ω → Ω → Prop} {height : Ω → Nat},
    CausalBirthRules birth D → SourceMaximumHeight birth D height → Ch01.HistoryMonotonicity birth D height
  localIndependence : ∃ G : FinTimestampedGraph 5, SatisfiesAxiom1 G ∧ SatisfiesStaticAxiom2 G ∧
    SatisfiesConstructiveAxiom2 G ∧ ¬ SatisfiesAxiom3 G
  radiusIndistinguishability : ∀ r, 1 ≤ r →
    ∃ (closed opened : RelTimestampedGraph (Fin (2 * r + 4))) (root : Fin (2 * r + 4)),
      SameRootedBall closed opened root r ∧ AcyclicEffectiveCausality opened ∧
      Reachable (Mediated closed) root root
  witnessEquivalence : ∀ {V : Type} [DecidableEq V] (G : RelTimestampedGraph V) (v u : V),
    v ≠ u → ¬ G.edges (v, u) → ∀ L h,
    ((∃ bound path, IsReverseWalk G bound h v u path) ∧ ¬ (∃ path, IsReverseWalk G L h v u path)) ↔
    ((∃ bound path, IsReversePath G bound h v u path) ∧ ¬ (∃ path, IsReversePath G L h v u path))
  missBound : ∀ (N sites terms : Nat) (p miss : Rat), 0 < p → p < 1 / 4 →
    ∀ (weights : Nat → Nat → List Rat), sites ≤ 6 * N →
    (∀ s j, s < sites → j < terms → (weights s j).length ≤ 3 * 2 ^ (reverseWitnessCutoff N + j)) →
    (∀ s j, s < sites → j < terms → ∀ w ∈ weights s j, w ≤ p ^ (reverseWitnessCutoff N + j)) →
    miss ≤ rationalPrefixSum (fun s => rationalPrefixSum (fun j => (weights s j).sum) terms) sites →
    miss ≤ reverseWitnessMissBound N p

theorem causal_admission_of_chord_batches : CausalAdmissionGuarantees := by
  refine ⟨@target_diagonal_equivalence, ?_, @source_maximum_poset_invariance,
    axiom3_independent_of_local_axioms, finite_radius_indistinguishability,
    @reverse_witness_miss_equivalence, bounded_reverse_witness_misses⟩
  intro V old merged final B grade h merge graded retained
  exact (graded_first_tick_acyclic merge graded retained).2.2.2

end QBD.Ch02

#print axioms QBD.Ch02.acyclic_effective_causality_strict_order
#print axioms QBD.Ch02.causal_admission_of_chord_batches
