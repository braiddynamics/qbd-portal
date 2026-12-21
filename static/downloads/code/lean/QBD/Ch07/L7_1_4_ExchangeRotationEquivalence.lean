module

public import QBD.Ch07.Defs
public import QBD.Ch06.ThreeStrand

@[expose] public section

open QBD.Ch06

namespace QBD.Ch07

/-- A quarter turn of an oriented two-rail frame, with the second bit tracking the sign. -/
def beltQuarterTurn (frame : Bool × Bool) : Bool × Bool :=
  (!frame.1, Bool.xor frame.1 frame.2)

theorem belt_half_turn (frame : Bool × Bool) :
    beltQuarterTurn (beltQuarterTurn frame) = (frame.1, !frame.2) := by
  obtain ⟨rail, sign⟩ := frame
  cases rail <;> cases sign <;> rfl

theorem belt_full_turn (frame : Bool × Bool) :
    beltQuarterTurn (beltQuarterTurn (beltQuarterTurn (beltQuarterTurn frame))) = frame := by
  rw [belt_half_turn (beltQuarterTurn (beltQuarterTurn frame)), belt_half_turn]
  simp

/-- The exchange moves framing data with its ribbon, using the actual Artin endpoint action. -/
theorem framed_exchange_transports_twist (incoming outgoing : WritheVector) :
    let a : TripartiteBraid := ⟨[s1], incoming⟩
    let b : TripartiteBraid := ⟨[], outgoing⟩
    (a.stack b).twist 0 = incoming 0 + outgoing 1 ∧
    (a.stack b).twist 1 = incoming 1 + outgoing 0 ∧
    (a.stack b).twist 2 = incoming 2 + outgoing 2 :=
  ⟨rfl, rfl, rfl⟩

/-- Forgetting the spinor lift, two positive exchanges have nonzero Artin writhe. -/
theorem double_exchange_distinct_from_pure_twist (framing : WritheVector) :
    (⟨[s1, s1], framing⟩ : TripartiteBraid).braid ≠
      (⟨[], framing⟩ : TripartiteBraid).braid := by
  intro h
  have lift := congrArg ArtinBraid.exponentSum h
  change (2 : Int) = 0 at lift
  omega

end QBD.Ch07

#print axioms QBD.Ch07.belt_half_turn
#print axioms QBD.Ch07.belt_full_turn
#print axioms QBD.Ch07.framed_exchange_transports_twist
#print axioms QBD.Ch07.double_exchange_distinct_from_pure_twist
