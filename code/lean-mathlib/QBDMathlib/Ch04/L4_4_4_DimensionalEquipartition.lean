import QBDMathlib.Ch04.Defs

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem dimensional_equipartition (a b c : ℝ) (ab : a = b) (bc : b = c)
    (total : a + b + c = informationModulus) :
    a = channelEnergy ∧ b = channelEnergy ∧ c = channelEnergy := by
  unfold channelEnergy
  constructor
  · linarith
  exact ⟨by linarith, by linarith⟩

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.dimensional_equipartition
