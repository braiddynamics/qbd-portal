import QBD.Ch04.Defs

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem affine_shift_uniquely_determined {n : Nat} (k : BitVector n → BitVector n)
    (offset : BitVector n) (affine : IsAffineShift k offset) : k = shiftOp offset := by
  have zeroLeft (x : BitVector n) : xorVec (zeroVec n) x = x := by
    funext i
    dsimp [xorVec, zeroVec]
    cases x i <;> rfl
  funext x
  have shifted := affine.2 (zeroVec n) x
  rw [zeroLeft, affine.1] at shifted
  rw [shifted]
  funext i
  dsimp [shiftOp, xorVec]
  cases x i <;> cases offset i <;> rfl

theorem affine_morphism_unique {n : Nat} {k l : BitVector n → BitVector n} {u : BitVector n}
    (hk : IsAffineShift k u) (hl : IsAffineShift l u) : k = l :=
  (affine_shift_uniquely_determined k u hk).trans (affine_shift_uniquely_determined l u hl).symm

theorem comonad_shift_involution {n : Nat} (u x : BitVector n) :
    shiftOp u (shiftOp u x) = x := by
  funext i
  dsimp [shiftOp, xorVec]
  cases x i <;> cases u i <;> rfl

end QBD.Ch04

#print axioms QBD.Ch04.affine_shift_uniquely_determined
#print axioms QBD.Ch04.affine_morphism_unique
#print axioms QBD.Ch04.comonad_shift_involution
