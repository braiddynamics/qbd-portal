module

public import QBDMathlib.Ch04.L4_4_2_InformationModulus
public import QBDMathlib.Ch04.L4_4_3_EntropyOfClosure
public import QBDMathlib.Ch04.L4_4_4_DimensionalEquipartition
public import QBDMathlib.Ch04.L4_4_5_GeometricSelfEnergy
public import QBDMathlib.Ch04.L4_4_6_CatalysisCoefficient
public import QBDMathlib.Ch04.L4_4_7_FrictionCoefficient

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem information_theoretic_foundations (prior : FiniteLaw Bool)
    (symmetric : prior.weight false = prior.weight true)
    (a b c : ℝ) (ab : a = b) (bc : b = c) (total : a + b + c = informationModulus)
    (probability : Fin (triad_interaction_ports 3) → ℝ)
    (fair : ∀ i, probability i = BernoulliReference)
    (offset slope : ℝ) (base : offset + slope * 0 = 1)
    (unit : offset + slope * 1 = Real.exp 1) :
    prior.weight true = 1 / 2 ∧
    Real.log (triadPathCount closedTriad : ℝ) - Real.log (triadPathCount openTriad : ℝ) = Real.log 2 ∧
    a = Real.log 2 / 3 ∧ (∏ i, probability i) = 1 / 64 ∧
    slope = Real.exp 1 - 1 ∧ 1 / gaussianLatticePartition = frictionCoefficient / gaussianTheta := by
  have alignment := geometric_self_energy probability fair
  exact ⟨(permutation_invariance_uniquely_determines_prior prior symmetric).2, entropy_of_closure,
    (dimensional_equipartition a b c ab bc total).1, alignment.1.trans alignment.2,
    (catalysis_coefficient_unique offset slope base unit).2, gaussian_lattice_normalization⟩

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.information_theoretic_foundations
