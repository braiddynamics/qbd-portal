module

public import QBD.Ch04.L4_3_6_FunctorialityOfAwareness

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem counit_left {A S : Type} (x : A × S) : extract (duplicate x) = x := by rfl

theorem counit_right {V A : Type} (E : Graph V) (x : A × Field V) :
    lift E E extract (duplicate x) = x := by
  rcases x with ⟨a,b⟩
  simp only [lift, extract, duplicate, transport_identity]

theorem coassociative {V A : Type} (E : Graph V) (x : A × Field V) :
    duplicate (duplicate x) = lift E E duplicate (duplicate x) := by
  rcases x with ⟨a,b⟩
  simp only [lift, duplicate, transport_identity]

end QBD.Ch04

#print axioms QBD.Ch04.counit_left
#print axioms QBD.Ch04.counit_right
#print axioms QBD.Ch04.coassociative
