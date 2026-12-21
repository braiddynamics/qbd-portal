module

public import QBDMathlib.Ch07.L7_1_3_UnitaryTwistAnticommutation
public import QBDMathlib.Ch07.L7_1_4_ExchangeRotationEquivalence

@[expose] public section

open scoped Matrix

namespace QBDMathlib.Ch07

open QBDMathlib.Core.QuantumGates

/-- In the encoded model the odd X word reverses rung parity. The physical
exchange, given the spinor bridge, is the negative of the output relabeling. -/
theorem topological_statistics {S : Type} [AddCommGroup S] [Module ℂ S]
    (exchange relabel : S →ₗ[ℂ] S) (encode : S →ₗ[ℂ] Spinor)
    (decode : Spinor →ₗ[ℂ] S) (inverse : ∀ ψ, decode (encode ψ) = ψ)
    (bridge : ∀ ψ, exchange ψ = relabel (decode (spinorRotation (2 * Real.pi) *ᵥ encode ψ)))
    {bits mask : List Bool} (lengths : bits.length = mask.length)
    (odd : QBD.Ch07.spinSign mask = -1) :
    QBD.Ch07.spinSign (List.zipWith Bool.xor bits mask) = -QBD.Ch07.spinSign bits ∧
    pauliX * pauliZ = -(pauliZ * pauliX) ∧
    (∀ ψ, exchange ψ = -relabel ψ) ∧
    beltLift * beltLift = spinorRotation (2 * Real.pi) ∧ spinorRotation (4 * Real.pi) = 1 :=
  ⟨QBD.Ch07.odd_rung_flip_reverses_spin lengths odd, pauli_half_twist_anticommutes,
    exchange_rotation_equivalence exchange relabel encode decode inverse bridge,
    belt_lift_realization.2.1, spinor_rotation_periods.2⟩

/-- The encoded exchange sends every spinor to its negative and implements
the two quarter turns on every signed ribbon-frame basis vector. -/
theorem concrete_topological_statistics :
    (∀ ψ : Spinor, beltExchange ψ = -ψ ∧ beltExchange (beltExchange ψ) = ψ) ∧
    (∀ frame : Bool × Bool,
      beltExchange (beltBasis frame) = beltBasis (QBD.Ch07.beltQuarterTurn (QBD.Ch07.beltQuarterTurn frame))) :=
  ⟨fun ψ => ⟨beltExchange_eq_neg ψ, beltExchange_sq ψ⟩, beltExchange_on_basis⟩

/-- The concrete encoding realizes odd-mask parity reversal, Pauli
anticommutation, and belt exchange with the spinor rotation periods. -/
theorem unified_concrete_topological_statistics :
    (∀ bits mask : List Bool, bits.length = mask.length → QBD.Ch07.spinSign mask = -1 →
      QBD.Ch07.spinSign (List.zipWith Bool.xor bits mask) = -QBD.Ch07.spinSign bits) ∧
    pauliX * pauliZ = -(pauliZ * pauliX) ∧
    (∀ ψ : Spinor, beltExchange ψ = -ψ ∧ beltExchange (beltExchange ψ) = ψ) ∧
    (∀ frame : Bool × Bool, beltExchange (beltBasis frame) =
      beltBasis (QBD.Ch07.beltQuarterTurn (QBD.Ch07.beltQuarterTurn frame))) ∧
    beltLift * beltLift = spinorRotation (2 * Real.pi) ∧
    (beltLift * beltLift) * (beltLift * beltLift) = spinorRotation (4 * Real.pi) ∧
    spinorRotation (4 * Real.pi) = 1 :=
  ⟨fun _ _ lengths odd => QBD.Ch07.odd_rung_flip_reverses_spin lengths odd,
    pauli_half_twist_anticommutes, concrete_topological_statistics.1,
    concrete_topological_statistics.2, belt_lift_realization.2.1,
    belt_lift_realization.2.2, spinor_rotation_periods.2⟩

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.topological_statistics
#print axioms QBDMathlib.Ch07.concrete_topological_statistics
#print axioms QBDMathlib.Ch07.unified_concrete_topological_statistics
