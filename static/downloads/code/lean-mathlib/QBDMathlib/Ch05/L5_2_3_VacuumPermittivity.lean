module

public import QBDMathlib.Ch05.Defs
public import QBDMathlib.Ch04.L4_4_5_GeometricSelfEnergy

@[expose] public section

open QBD.Ch04 QBDMathlib.Ch04

namespace QBDMathlib.Ch05

theorem vacuum_permittivity (rate : ℝ) (probability : Fin (triad_interaction_ports 3) → ℝ)
    (fair : ∀ i, probability i = BernoulliReference) :
    rate * (∏ i, probability i) = rate * (1 / 2 : ℝ) ^ 6 ∧
      geometricSelfEnergy = 1 / 64 := by
  obtain ⟨product, reference⟩ := geometric_self_energy probability fair
  exact ⟨by rw [product]; rfl, reference⟩

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.vacuum_permittivity
