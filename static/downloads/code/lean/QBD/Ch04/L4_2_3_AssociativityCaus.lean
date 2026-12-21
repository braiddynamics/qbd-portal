module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem caus_associativity {V : Type} {G : RelTimestampedGraph V} {a b c d : V}
    (p : CausHom G a b) (q : CausHom G b c) (r : CausHom G c d) :
    causComp (causComp p q) r = causComp p (causComp q r) :=
  Subtype.ext (List.append_assoc _ _ _)

end QBD.Ch04

#print axioms QBD.Ch04.caus_associativity
