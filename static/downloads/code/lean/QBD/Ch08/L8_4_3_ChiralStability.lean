module

public import QBD.Ch08.Defs
public import QBD.Ch07.L7_3_5_ConservationOfTotalWrithe

@[expose] public section

open QBD.Ch06

namespace QBD.Ch08

theorem chiral_stability {a b a' b' : Nat}
    (forward : a < b ↔ a' < b') (backward : b < a ↔ b' < a') :
    chiralInvariant a b = chiralInvariant a' b' := by
  simp only [chiralInvariant, forward, backward]

theorem monotone_precursor_left {height : Edge V → Nat} {v w u : V}
    (increasing : height (v, w) < height (w, u)) : pathChirality height v w u = -1 := by
  simp [pathChirality, chiralInvariant, increasing]

theorem protected_writhe_handedness {V : Type} [DecidableEq V] {G H : TaskGraph V}
    (diagram : TaskGraph V → BraidWord 3) (moves : TaskWord G H)
    (certified : moves.Respects (fun {A B} _ => BraidEquiv (diagram A) (diagram B))) :
    Int.sign (writhe (diagram G)) = Int.sign (writhe (diagram H)) :=
  congrArg Int.sign (QBD.Ch07.protected_diagram_writhe_conserved diagram moves certified)

end QBD.Ch08

#print axioms QBD.Ch08.chiral_stability
#print axioms QBD.Ch08.monotone_precursor_left
#print axioms QBD.Ch08.protected_writhe_handedness
