import QBD.Ch04.Defs

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem transport_observation {V : Type} (E F : Graph V) :
    transport E F (observe E) = observe F := by
  funext p i
  dsimp [transport, add]
  cases observe E p i <;> cases observe F p i <;> rfl

end QBD.Ch04

#print axioms QBD.Ch04.transport_observation
