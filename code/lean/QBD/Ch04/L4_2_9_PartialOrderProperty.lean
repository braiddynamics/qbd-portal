module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem influence_strict_partial_order {V : Type} (G : RelTimestampedGraph V)
    (acyclic : AcyclicEffectiveCausality G) :
    (∀ a b c, Reachable (Mediated G) a b → Reachable (Mediated G) b c → Reachable (Mediated G) a c) ∧
      (∀ a, ¬ Reachable (Mediated G) a a) ∧
      (∀ a b, Reachable (Mediated G) a b → ¬ Reachable (Mediated G) b a) :=
  ⟨fun _ _ _ first second => first.trans second, acyclic,
    fun a _ first second => acyclic a (first.trans second)⟩

end QBD.Ch04

#print axioms QBD.Ch04.influence_strict_partial_order
