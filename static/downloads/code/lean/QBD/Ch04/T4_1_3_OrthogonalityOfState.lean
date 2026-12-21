module

public import QBD.Ch04.L4_1_4_TrajectoryMonotonicity
public import QBD.Ch04.L4_1_5_TimestampPreservation
public import QBD.Ch04.L4_1_6_CategoricalDomainDecoupling

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem orthogonality_of_state {N : Nat} (G : CausalGraphSubstrate N) (valid : G.Valid)
    (New : History N) :
    let A : History N := fun w => w ∈ G.ledger
    HistoricalInclusion A (fun w => A w ∨ New w) ∧
      (∀ e : CausalRelation G, historySupport A e.val) ∧
      (∀ w : Subtype A, (historyInclude (append_includes A New) w).val.height = w.val.height) :=
  ⟨append_includes _ _, lift_active_to_history G valid,
    fun w => (historical_coordinates_preserved (append_includes _ _) w).2.2⟩

theorem orthogonality_of_state_evolve {N : Nat} (G : CausalGraphSubstrate N)
    (A D : Edge (Fin N) → Prop) (valid : G.Valid)
    (addLegal : IsLegalAdditionSet G.snapshot.edges A)
    (delLegal : IsLegalDeletionSet G.snapshot.edges D)
    (loopFree : ∀ u, ¬ A (u, u))
    (noReverse : ∀ u v, A (u, v) → ¬ G.snapshot.edges (v, u)) :
    let next := evolveSubstrate G A D
    HistoricalInclusion (· ∈ G.ledger) (· ∈ next.ledger) ∧ next.Valid ∧
    (∀ e, next.snapshot.edges e → historySupport (· ∈ next.ledger) e) ∧
    (∀ e (active : G.snapshot.edges e), D e →
      ¬ next.snapshot.edges e ∧ G.activeOccurrence ⟨e, active⟩ ∈ next.ledger) := by
  have nextValid := evolveSubstrate_preserves_valid G A D valid addLegal delLegal loopFree noReverse
  exact ⟨evolveSubstrate_ledger_monotone G A D, nextValid,
    evolveSubstrate_active_in_history G A D nextValid,
    evolveSubstrate_deletion_retains_history G A D valid⟩

end QBD.Ch04

#print axioms QBD.Ch04.orthogonality_of_state
#print axioms QBD.Ch04.orthogonality_of_state_evolve
