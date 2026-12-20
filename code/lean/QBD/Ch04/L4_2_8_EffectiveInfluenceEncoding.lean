module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem effective_influence_encoding {V : Type} (G : RelTimestampedGraph V) (a b : V) :
    Nonempty (EffectiveHom G a b) ↔ Mediated G a b :=
  ⟨fun ⟨p⟩ => ⟨p.val.val, p.property⟩, fun ⟨p, h⟩ => ⟨⟨⟨p, h.2.1⟩, h⟩⟩⟩

end QBD.Ch04

#print axioms QBD.Ch04.effective_influence_encoding
