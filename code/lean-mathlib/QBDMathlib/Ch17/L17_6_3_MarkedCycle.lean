module

public import QBDMathlib.Ch17.MarkedNetworkDefs

@[expose] public section

namespace QBDMathlib.Ch17.Marked
open Matrix
noncomputable section

def cycleBit {V : Type*} (E : V → V → Bool) (m : Slot → V) :=
  decide (∀ i, E (m i) (m (i+1)) = true)

theorem transported {V W : Type*} (f : V ≃ W) (E : V → V → Bool) (m : Slot → V) :
    cycleBit (fun x y => E (f.symm x) (f.symm y)) (f ∘ m) = cycleBit E m := by
  simp [cycleBit]

def active (g : Label) (x y : Slot) := decide (y = x+1) && (height g x).isSome

theorem snapshot_bit (g : Label) : cycleBit (active g) id = closed g := by
  rcases g with (_ | e) | e
  · decide
  · fin_cases e <;> decide
  · fin_cases e <;> decide

end
end QBDMathlib.Ch17.Marked

