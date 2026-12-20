module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem caus_identity {V : Type} {G : RelTimestampedGraph V} {a b : V} (p : CausHom G a b) :
    causComp (causId G a) p = p ∧ causComp p (causId G b) = p :=
  ⟨Subtype.ext rfl, Subtype.ext (List.append_nil _)⟩

end QBD.Ch04

#print axioms QBD.Ch04.caus_identity
