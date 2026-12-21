module

public import QBD.Ch08.Defs

@[expose] public section

open QBD.Ch06

namespace QBD.Ch08

theorem mirror_reverses_chirality (a b : Nat) :
    chiralInvariant b a = -chiralInvariant a b := by
  by_cases h : a < b <;> by_cases h' : b < a <;>
    simp [chiralInvariant, h, h'] <;> omega

theorem mirror_negates_writhe (word : BraidWord n) :
    writhe (mirrorWord word) = -writhe word := by
  induction word with
  | nil => rfl
  | cons g rest ih =>
    change g.inverse.sign + writhe (mirrorWord rest) = -(g.sign + writhe rest)
    rw [Crossing.inverse_sign, ih]
    omega

end QBD.Ch08

#print axioms QBD.Ch08.mirror_reverses_chirality
#print axioms QBD.Ch08.mirror_negates_writhe
