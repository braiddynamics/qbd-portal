import QBDMathlib.Ch04.L4_5_6_AdditionProbability
import QBDMathlib.Ch04.L4_5_7_DeletionProbability

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem universal_constructor {T μ catalyst : ℝ} (temperature : 0 < T)
    (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) {N : ℕ} (G : TimestampedGraph (Fin N)) :
    thermoAcceptance T 0 informationModulus = 1 ∧
    thermoAcceptance T 0 (-informationModulus) = 1 / 2 ∧
    (∀ v w u, 0 < weightedAddition G μ v w u ∧ weightedAddition G μ v w u ≤ 1) ∧
    (∀ v w u, 0 < weightedDeletion G μ catalyst v w u ∧
      weightedDeletion G μ catalyst v w u ≤ 1) ∧
    deletionStress isolatedTriangle 0 1 2 = 2 :=
  ⟨addition_baseline temperature, deletion_baseline temperature,
    fun _ _ _ => addition_probability_bounds mu (by positivity),
    fun _ _ _ => deletion_probability_bounds cat (by positivity), isolated_3cycle_self_stress_eq_two⟩

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.universal_constructor
