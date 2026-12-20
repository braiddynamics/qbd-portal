module

public import QBD.Ch03.Defs

@[expose] public section

namespace QBD.Ch03

universe u

/-- Select strict priority maxima in the conflict graph. Equal priorities never break a tie. -/
def Retained {S : Type u} (conflict : S → S → Prop) (priority : S → Nat) (site : S) : Prop :=
  ∀ other, conflict site other → priority other < priority site

theorem retained_independent {S : Type u} {conflict : S → S → Prop} {priority : S → Nat}
    (symmetric : ∀ a b, conflict a b → conflict b a) {a b : S}
    (keepA : Retained conflict priority a) (keepB : Retained conflict priority b) : ¬ conflict a b :=
  fun edge => Nat.lt_asymm (keepA b edge) (keepB a (symmetric a b edge))

theorem conflict_resolution_equivariant {S T : Type u} {R : S → S → Prop} {R' : T → T → Prop}
    {score : S → Nat} {score' : T → Nat} (f : S → T) (surjective : ∀ y, ∃ x, f x = y)
    (preserve : ∀ a b, R' (f a) (f b) ↔ R a b) (priority : ∀ a, score' (f a) = score a)
    (site : S) : Retained R' score' (f site) ↔ Retained R score site := by
  constructor
  · intro keep y conflict
    simpa only [priority] using keep (f y) ((preserve site y).mpr conflict)
  · intro keep y conflict
    obtain ⟨x, rfl⟩ := surjective y
    simpa only [priority] using keep x ((preserve site x).mp conflict)

end QBD.Ch03

#print axioms QBD.Ch03.retained_independent
#print axioms QBD.Ch03.conflict_resolution_equivariant
