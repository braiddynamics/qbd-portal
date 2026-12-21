module

public import QBDMathlib.Ch07.Defs
public import QBDMathlib.Ch06.L6_3_6_EntropyNegligibility

@[expose] public section

open QBDMathlib.Ch06 Filter
open scoped Topology

namespace QBDMathlib.Ch07

theorem one_state_thermodynamic_equivalence (boltzmann energy temperature : ℝ) :
    configurationalEntropy boltzmann 1 = 0 ∧
    helmholtz energy (configurationalEntropy boltzmann 1) temperature = energy :=
  entropy_negligibility boltzmann energy temperature

theorem thermal_mass_unique_microstate (conversion boltzmann temperature : ℝ) (count : Nat) :
    thermalMass conversion boltzmann temperature count 1 = massFromQuanta conversion count := by
  unfold thermalMass massFromQuanta
  rw [(one_state_thermodynamic_equivalence boltzmann count temperature).2]

theorem thermal_mass_temperature_independent
    (conversion boltzmann low high : ℝ) (count : Nat) :
    thermalMass conversion boltzmann low count 1 = thermalMass conversion boltzmann high count 1 := by
  rw [thermal_mass_unique_microstate, thermal_mass_unique_microstate]

/-- The thermal mass model evaluated at a real energy and multiplicity. -/
noncomputable def thermalMassAtEnergy
    (conversion boltzmann temperature energy multiplicity : ℝ) : ℝ :=
  conversion * helmholtz energy (boltzmann * Real.log multiplicity) temperature

/-- The relative correction to the calibrated mass vanishes under polynomial
growth of microstate multiplicity. -/
theorem asymptotic_thermodynamic_equivalence
    (k : Nat) {C a b kB T conversion : ℝ} (Cpos : 0 < C) (bpos : 0 < b)
    (kBnonneg : 0 ≤ kB) (Tnonneg : 0 ≤ T) (calibrated : conversion ≠ 0)
    (Ω : Nat → ℝ) (lower : ∀ w, 1 ≤ Ω w) (upper : ∀ w, Ω w ≤ C * ((w : ℝ) + 1) ^ k) :
    Tendsto (fun w : Nat =>
      (thermalMassAtEnergy conversion kB T (a + b * (w : ℝ) ^ 2) (Ω w) -
        conversion * (a + b * (w : ℝ) ^ 2)) / (conversion * (a + b * (w : ℝ) ^ 2)))
      atTop (𝓝 0) := by
  have correction := polynomial_multiplicity_entropy_negligible (a := a)
    k Cpos bpos kBnonneg Tnonneg Ω lower upper
  have relative (energy multiplicity : ℝ) :
      (thermalMassAtEnergy conversion kB T energy multiplicity - conversion * energy) /
        (conversion * energy) = -(T * (kB * Real.log multiplicity) / energy) := by
    unfold thermalMassAtEnergy helmholtz
    rw [← mul_sub, mul_div_mul_left _ _ calibrated]
    rw [show energy - T * (kB * Real.log multiplicity) - energy =
      -(T * (kB * Real.log multiplicity)) by ring, neg_div]
  simpa only [relative, neg_zero] using correction.neg

/-- Specialization to the original integral quanta and microstate counts. -/
theorem asymptotic_thermal_mass_equivalence
    (k a b : Nat) {C kB T conversion : ℝ} (Cpos : 0 < C) (bpos : 0 < b)
    (kBnonneg : 0 ≤ kB) (Tnonneg : 0 ≤ T) (calibrated : conversion ≠ 0)
    (Ω : Nat → Nat) (lower : ∀ w, 1 ≤ Ω w)
    (upper : ∀ w, (Ω w : ℝ) ≤ C * ((w : ℝ) + 1) ^ k) :
    Tendsto (fun w : Nat =>
      (thermalMass conversion kB T (a + b * w ^ 2) (Ω w) -
        conversion * ((a + b * w ^ 2 : Nat) : ℝ)) / (conversion * ((a + b * w ^ 2 : Nat) : ℝ)))
      atTop (𝓝 0) := by
  have bReal : (0 : ℝ) < b := by exact_mod_cast bpos
  have lowerReal (w : Nat) : (1 : ℝ) ≤ Ω w := by exact_mod_cast lower w
  simpa only [thermalMass, thermalMassAtEnergy, configurationalEntropy, Nat.cast_add, Nat.cast_mul,
    Nat.cast_pow] using asymptotic_thermodynamic_equivalence (a := (a : ℝ))
      k Cpos bReal kBnonneg Tnonneg calibrated (fun w => (Ω w : ℝ)) lowerReal upper

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.one_state_thermodynamic_equivalence
#print axioms QBDMathlib.Ch07.thermal_mass_unique_microstate
#print axioms QBDMathlib.Ch07.thermal_mass_temperature_independent
#print axioms QBDMathlib.Ch07.asymptotic_thermodynamic_equivalence
#print axioms QBDMathlib.Ch07.asymptotic_thermal_mass_equivalence
