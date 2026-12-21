module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem historical_inclusion_trans {α : Type} {A B C : α → Prop}
    (h : HistoricalInclusion A B) (k : HistoricalInclusion B C) : HistoricalInclusion A C :=
  fun a ha => k a (h a ha)

theorem historical_associativity {α : Type} {A B C D : α → Prop}
    (h : HistoricalInclusion A B) (k : HistoricalInclusion B C) (l : HistoricalInclusion C D)
    (x : Subtype A) :
    historyInclude (historical_inclusion_trans (historical_inclusion_trans h k) l) x =
      historyInclude (historical_inclusion_trans h (historical_inclusion_trans k l)) x := rfl

end QBD.Ch04

#print axioms QBD.Ch04.historical_inclusion_trans
#print axioms QBD.Ch04.historical_associativity
