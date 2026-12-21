module

public import QBDMathlib.Ch04.L4_4_2_InformationModulus
public import QBDMathlib.Ch04.L4_6_3_EuclideanTransitionMeasure
public import QBDMathlib.Ch04.Defs
public import QBD.Ch04.L4_4_5_GeometricSelfEnergy

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem geometric_self_energy (probability : Fin (triad_interaction_ports 3) → ℝ)
    (fair : ∀ i, probability i = BernoulliReference) :
    (∏ i, probability i) = geometricSelfEnergy ∧ geometricSelfEnergy = 1 / 64 := by
  simp [fair, BernoulliReference, geometricSelfEnergy, triad_interaction_ports_is_six]; norm_num

/-- Six independent fair binary trials, one at each interaction port. -/
noncomputable def independentPortLaw : FiniteLaw (Fin 6 → Bool) :=
  independentLaw (fun _ : Fin 6 => uniformFiniteLaw Bool)

theorem geometric_self_energy_independent_law (ω : Fin 6 → Bool) :
    independentPortLaw.weight ω = 1 / 64 := by
  norm_num [independentPortLaw, independentLaw, uniformFiniteLaw, Finset.prod_const]

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.geometric_self_energy
#print axioms QBDMathlib.Ch04.geometric_self_energy_independent_law
