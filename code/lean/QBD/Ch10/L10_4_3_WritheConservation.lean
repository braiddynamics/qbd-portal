module

public import QBD.Ch10.Defs

@[expose] public section

namespace QBD.Ch10

/-- The three unordered choices of ribbon pair. A signed amount selects direction. -/
inductive RibbonPair
  | firstSecond | firstThird | secondThird

structure WritheShuffle where
  pair : RibbonPair
  amount : Int

def WritheShuffle.apply (s : WritheShuffle) (w : WritheTriple) : WritheTriple :=
  match s.pair with
  | .firstSecond => (w.1 - s.amount, w.2.1 + s.amount, w.2.2)
  | .firstThird => (w.1 - s.amount, w.2.1, w.2.2 + s.amount)
  | .secondThird => (w.1, w.2.1 - s.amount, w.2.2 + s.amount)

def applyShuffles (steps : List WritheShuffle) (w : WritheTriple) : WritheTriple :=
  steps.foldl (fun state step => step.apply state) w

theorem shuffle_preserves_writhe (s : WritheShuffle) (w : WritheTriple) :
    totalWrithe (s.apply w) = totalWrithe w := by
  obtain ⟨pair, amount⟩ := s
  cases pair <;> simp [WritheShuffle.apply, totalWrithe] <;> omega

theorem shuffles_preserve_writhe (steps : List WritheShuffle) (w : WritheTriple) :
    totalWrithe (applyShuffles steps w) = totalWrithe w := by
  induction steps generalizing w with
  | nil => rfl
  | cons s rest ih =>
    exact (ih (s.apply w)).trans (shuffle_preserves_writhe s w)

def logicalShuffle : WritheShuffle := ⟨.firstThird, 1⟩
def inverseLogicalShuffle : WritheShuffle := ⟨.firstThird, -1⟩

theorem logical_shuffle_path :
    applyShuffles [logicalShuffle] wZero = wOne ∧
    applyShuffles [inverseLogicalShuffle] wOne = wZero := by decide +kernel

end QBD.Ch10
