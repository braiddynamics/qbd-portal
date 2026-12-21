module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem historical_inclusion_id {α : Type} (A : α → Prop) : HistoricalInclusion A A := fun _ h => h

theorem historical_identity {α : Type} {A B : α → Prop} (h : HistoricalInclusion A B)
    (x : Subtype A) :
    historyInclude (historical_inclusion_id B) (historyInclude h x) = historyInclude h x ∧
    historyInclude h (historyInclude (historical_inclusion_id A) x) = historyInclude h x :=
  ⟨rfl, rfl⟩

end QBD.Ch04

#print axioms QBD.Ch04.historical_inclusion_id
#print axioms QBD.Ch04.historical_identity
