import QBDMathlib.Ch04.Defs
import QBD.Ch04.L4_4_5_GeometricSelfEnergy

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem geometric_self_energy (probability : Fin (triad_interaction_ports 3) → ℝ)
    (fair : ∀ i, probability i = BernoulliReference) :
    (∏ i, probability i) = geometricSelfEnergy ∧ geometricSelfEnergy = 1 / 64 := by
  simp [fair, BernoulliReference, geometricSelfEnergy, triad_interaction_ports_is_six]
  <;> norm_num

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.geometric_self_energy
