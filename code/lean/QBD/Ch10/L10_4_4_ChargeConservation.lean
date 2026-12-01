module

public import QBD.Ch10.L10_4_3_WritheConservation
public import QBD.Ch10.L10_1_4_TopologicalDistinctness

@[expose] public section

namespace QBD.Ch10

theorem charge_eq_of_writhe_eq {u v : WritheTriple}
    (h : totalWrithe u = totalWrithe v) : electricCharge u = electricCharge v := by
  simp only [electricCharge, h]

theorem shuffle_preserves_charge (s : WritheShuffle) (w : WritheTriple) :
    electricCharge (s.apply w) = electricCharge w :=
  charge_eq_of_writhe_eq (shuffle_preserves_writhe s w)

theorem logical_shuffle_charge (steps : List WritheShuffle) {w : WritheTriple}
    (logical : w = wZero ∨ w = wOne) : electricCharge (applyShuffles steps w) = -1 := by
  have h := charge_eq_of_writhe_eq (shuffles_preserve_writhe steps w)
  rcases logical with rfl | rfl
  · exact h.trans logical_labels.2.2.2.2.1
  · exact h.trans logical_labels.2.2.2.2.2

end QBD.Ch10
