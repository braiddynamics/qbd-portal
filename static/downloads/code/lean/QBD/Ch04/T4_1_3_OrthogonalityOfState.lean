import QBD.Ch04.L4_1_4_TrajectoryMonotonicity
import QBD.Ch04.L4_1_5_TimestampPreservation
import QBD.Ch04.L4_1_6_CategoricalDomainDecoupling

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

end QBD.Ch04

#print axioms QBD.Ch04.orthogonality_of_state
