module

public import QBD.Ch06.BraidAlgebra
public import QBD.Ch02.Defs

@[expose] public section

namespace QBD.Ch08

/-- §8.4.1. Sign of the first timestamp minus the second. -/
def chiralInvariant (first second : Nat) : Int :=
  if first < second then -1 else if second < first then 1 else 0

def pathChirality (height : Edge V → Nat) (v w u : V) : Int :=
  chiralInvariant (height (v, w)) (height (w, u))

def mirrorWord (word : Ch06.BraidWord n) : Ch06.BraidWord n :=
  word.map Ch06.Crossing.inverse

end QBD.Ch08
