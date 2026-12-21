module

public import QBDMathlib.Ch07.L7_4_3_ThermodynamicEquivalence
public import QBD.Ch07.L7_4_4_BaseMassLinearScaling
public import QBD.Ch07.L7_4_5_IntegerGeometricEfficiency
public import QBDMathlib.Ch06.T6_3_3_TopologicalMass

@[expose] public section

open QBD.Ch07

namespace QBDMathlib.Ch07

theorem base_mass_linear_scaling (conversion : ℝ) (unitCost baseline : Nat)
    (word : QBD.Ch06.BraidWord n) :
    massFromQuanta conversion (QBD.Ch06.crossingQuanta unitCost baseline word - baseline) =
      (conversion * unitCost) * word.length := by
  rw [QBD.Ch06.linear_scaling_of_crossings, Nat.add_sub_cancel_left]
  simp [massFromQuanta, QBD.Ch06.CrossingComplexity, Nat.cast_mul, mul_assoc]

/-- The support registration supplies the shared-cycle count. Isolated
supports are realized by crossing costs and twist interactions for each ribbon. -/
theorem topological_mass_functional {Cycle : Type} (support : RegisteredSupport Cycle)
    (b : QBD.Ch06.TripartiteBraid) (diagram : Fin 3 → QBD.Ch06.BraidWord n)
    (crossingUnit torsionUnit baseline : Nat) (conversion boltzmann temperature : ℝ)
    (realizes : ∀ i, (support.isolated i).length =
      QBD.Ch06.crossingQuanta crossingUnit baseline (diagram i) - baseline +
      QBD.Ch06.torsionQuanta torsionUnit (b.twist i).natAbs) :
    let cost := fun i =>
      QBD.Ch06.CrossingComplexity crossingUnit (diagram i).length +
      QBD.Ch06.TorsionalComplexity torsionUnit (b.twist i)
    thermalMass conversion boltzmann temperature (informationalInertia support.combined) 1 =
      conversion * ((cost 0 : ℝ) + (cost 1 : ℝ) + (cost 2 : ℝ) - support.savings) := by
  dsimp only
  rw [thermal_mass_unique_microstate, massFromQuanta]
  have balance := registered_sharing_balance support
  have isolated (i : Fin 3) := (realizes i).trans
    (isolated_ribbon_quanta crossingUnit torsionUnit baseline (diagram i) (b.twist i))
  rw [isolated 0, isolated 1, isolated 2] at balance
  have cast := congrArg (fun x : Nat => (x : ℝ)) balance
  push_cast at cast
  congr 1
  push_cast
  linarith

theorem registered_mass_quantized {Cycle : Type} (support : RegisteredSupport Cycle)
    (conversion boltzmann temperature : ℝ) :
    ∃ count : Nat,
      thermalMass conversion boltzmann temperature (informationalInertia support.combined) 1 =
        conversion * count :=
  ⟨_, thermal_mass_unique_microstate conversion boltzmann temperature _⟩

/-- A common nonzero calibration cancels from the dimensionless mass ratio. -/
theorem mass_ratio_calibration_independent {conversion : ℝ} (calibrated : conversion ≠ 0)
    (q₁ q₂ : Nat) :
    massFromQuanta conversion q₁ / massFromQuanta conversion q₂ = (q₁ : ℝ) / (q₂ : ℝ) := by
  unfold massFromQuanta
  exact mul_div_mul_left _ _ calibrated

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.base_mass_linear_scaling
#print axioms QBDMathlib.Ch07.topological_mass_functional
#print axioms QBDMathlib.Ch07.registered_mass_quantized
#print axioms QBDMathlib.Ch07.mass_ratio_calibration_independent
