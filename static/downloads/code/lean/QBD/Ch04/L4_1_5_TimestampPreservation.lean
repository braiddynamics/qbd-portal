module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem historical_coordinates_preserved {N : Nat} {A B : History N}
    (h : HistoricalInclusion A B) (w : Subtype A) :
    (historyInclude h w).val.edge = w.val.edge ∧
    (historyInclude h w).val.birth = w.val.birth ∧
    (historyInclude h w).val.height = w.val.height := ⟨rfl, rfl, rfl⟩

theorem different_birth_distinct {N : Nat} (w z : CreationOccurrence N)
    (distinct : w.birth ≠ z.birth) : w ≠ z := fun eq => distinct (congrArg CreationOccurrence.birth eq)

theorem next_height_bound (parentMax tick : Nat) (h : parentMax ≤ tick) :
    parentMax + 1 ≤ tick + 1 := Nat.succ_le_succ h

theorem excision_retains_occurrence {N : Nat} {A New : History N} {w : CreationOccurrence N}
    (old : A w) : (fun x => A x ∨ New x) w := Or.inl old

theorem evolution_retains_ledger {N : Nat} (G : CausalGraphSubstrate N)
    (A D : Edge (Fin N) → Prop) (w : CreationOccurrence N) (old : w ∈ G.ledger) :
    w ∈ (evolveSubstrate G A D).ledger := by
  unfold evolveSubstrate
  exact List.mem_append_left _ old

end QBD.Ch04

#print axioms QBD.Ch04.historical_coordinates_preserved
#print axioms QBD.Ch04.different_birth_distinct
#print axioms QBD.Ch04.next_height_bound
#print axioms QBD.Ch04.excision_retains_occurrence
#print axioms QBD.Ch04.evolution_retains_ledger
