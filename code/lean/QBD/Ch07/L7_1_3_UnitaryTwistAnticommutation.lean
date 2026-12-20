module

public import QBD.Ch07.Defs

@[expose] public section

namespace QBD.Ch07

def rungWeight (bits : List Bool) : Nat := (bits.map Bool.toNat).sum

theorem spin_sign_spectrum (bits : List Bool) : spinSign bits = 1 ∨ spinSign bits = -1 := by
  induction bits with
  | nil => exact .inl rfl
  | cons bit bits ih =>
    rcases ih with ih | ih <;> cases bit <;>
      simp_all [spinSign, pauliSign]

theorem spin_sign_hamming_weight (bits : List Bool) : spinSign bits = (-1 : Int) ^ rungWeight bits := by
  induction bits with
  | nil => rfl
  | cons bit bits ih =>
    change pauliSign bit * spinSign bits = (-1 : Int) ^ (bit.toNat + rungWeight bits)
    rw [Int.pow_add, ih]
    cases bit <;> rfl

/-- An encoded X word flips exactly those rungs marked by its mask. -/
theorem rung_flip_sign {bits mask : List Bool} (sameLength : bits.length = mask.length) :
    spinSign (List.zipWith Bool.xor bits mask) = spinSign bits * spinSign mask := by
  induction bits generalizing mask with
  | nil => cases mask <;> simp_all [spinSign]
  | cons bit tail ih =>
    cases mask with
    | nil => simp at sameLength
    | cons flip rest =>
      have ht := ih (by simpa using sameLength)
      have sign : pauliSign (Bool.xor bit flip) = pauliSign bit * pauliSign flip := by
        cases bit <;> cases flip <;> rfl
      change pauliSign (Bool.xor bit flip) * spinSign (List.zipWith Bool.xor tail rest) = _
      rw [ht, sign]
      change _ = (pauliSign bit * spinSign tail) * (pauliSign flip * spinSign rest)
      ac_rfl

theorem odd_rung_flip_reverses_spin {bits mask : List Bool}
    (sameLength : bits.length = mask.length) (odd : spinSign mask = -1) :
    spinSign (List.zipWith Bool.xor bits mask) = -spinSign bits := by
  rw [rung_flip_sign sameLength, odd]
  omega

end QBD.Ch07

#print axioms QBD.Ch07.spin_sign_spectrum
#print axioms QBD.Ch07.spin_sign_hamming_weight
#print axioms QBD.Ch07.rung_flip_sign
#print axioms QBD.Ch07.odd_rung_flip_reverses_spin
