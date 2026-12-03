module

public import QBDMathlib.Ch13.L13_1_3_GlobalStationarity

@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch13

open QBDMathlib.Ch11

variable {Ω V : Type} [Fintype Ω]

def HasStationarySlots (tick : SlotTick V Ω) : Prop :=
  ∀ a b, expectation tick.law (fun ω => indicator (tick.after ω a b)) =
    expectation tick.law (fun ω => indicator (tick.before ω a b))

theorem stationary_slot_flux (tick : SlotTick V Ω) (h : HasStationarySlots tick) (a b : V) :
    stressEnergy tick a b = 0 := by
  rw [stressEnergy_eq_expected_increment, expectation_sub, h, sub_self]

theorem flux_separation [Fintype V] (tick : SlotTick V Ω) (h : HasStationarySlots tick) (a : V) :
    (∑ b, stressEnergy tick a b) = 0 ∧ (∑ b, stressEnergy tick b a) = 0 := by
  simp [stationary_slot_flux tick h]

end QBDMathlib.Ch13
