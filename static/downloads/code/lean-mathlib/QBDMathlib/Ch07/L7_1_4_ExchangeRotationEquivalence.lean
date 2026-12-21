module

public import QBD.Ch07.L7_1_4_ExchangeRotationEquivalence
public import QBDMathlib.Ch07.L7_1_3_UnitaryTwistAnticommutation
public import Mathlib.LinearAlgebra.Matrix.ToLin

@[expose] public section

open QBD.Ch07
open scoped Matrix

namespace QBDMathlib.Ch07

abbrev PairSpinor := Bool × Bool → ℂ

noncomputable def firstParity (ψ : PairSpinor) : PairSpinor :=
  fun q => (pauliSign q.1 : ℂ) * ψ q

noncomputable def secondParity (ψ : PairSpinor) : PairSpinor :=
  fun q => (pauliSign q.2 : ℂ) * ψ q

def swapAndFlip (ψ : PairSpinor) : PairSpinor :=
  fun q => ψ (!q.2, !q.1)

/-- The signed rail exchange intertwines each parity with the negative of the other. -/
theorem exchange_conjugates_parities (ψ : PairSpinor) :
    swapAndFlip (firstParity ψ) = -secondParity (swapAndFlip ψ) ∧
    swapAndFlip (secondParity ψ) = -firstParity (swapAndFlip ψ) := by
  constructor <;> funext q <;> obtain ⟨a,b⟩ := q <;> cases a <;> cases b <;>
    simp [swapAndFlip, firstParity, secondParity, pauliSign]

theorem exchange_preserves_joint_parity (ψ : PairSpinor) :
    swapAndFlip (firstParity (secondParity ψ)) = firstParity (secondParity (swapAndFlip ψ)) := by
  funext q
  obtain ⟨a,b⟩ := q
  cases a <;> cases b <;> simp [swapAndFlip, firstParity, secondParity, pauliSign]

theorem exchange_transports_negative_sector (ψ : PairSpinor) (h₁ : firstParity ψ = -ψ)
    (h₂ : secondParity ψ = -ψ) :
    firstParity (swapAndFlip ψ) = swapAndFlip ψ ∧
    secondParity (swapAndFlip ψ) = swapAndFlip ψ := by
  have exchange := exchange_conjugates_parities ψ
  rw [h₁, h₂] at exchange
  exact ⟨neg_injective exchange.2.symm, neg_injective exchange.1.symm⟩

/-- The supplied representation bridge compares the exchanged labeling to a
two-pi spinor rotation. The sign follows from the explicit rotation matrix. -/
theorem exchange_rotation_equivalence {S : Type} [AddCommGroup S] [Module ℂ S]
    (exchange relabel : S →ₗ[ℂ] S) (encode : S →ₗ[ℂ] Spinor)
    (decode : Spinor →ₗ[ℂ] S) (inverse : ∀ ψ, decode (encode ψ) = ψ)
    (bridge : ∀ ψ, exchange ψ = relabel (decode (spinorRotation (2 * Real.pi) *ᵥ encode ψ))) :
    ∀ ψ, exchange ψ = -relabel ψ := by
  intro ψ
  rw [bridge, spinor_rotation_periods.1, Matrix.neg_mulVec, Matrix.one_mulVec,
    map_neg, inverse, map_neg]

/-- The linear extension of the signed rail move. -/
noncomputable def beltLift : Matrix (Fin 2) (Fin 2) ℂ :=
  fun i j => if i = j then 0 else if i = 0 then -1 else 1

noncomputable def beltBasis (frame : Bool × Bool) : Spinor :=
  fun i => if i = (if frame.1 then 1 else 0) then (pauliSign frame.2 : ℂ) else 0

/-- The encoded frame move realizes the two-pi sign after two steps and the
four-pi identity after four steps. -/
theorem belt_lift_realization :
    (∀ frame, beltLift *ᵥ beltBasis frame = beltBasis (beltQuarterTurn frame)) ∧
    beltLift * beltLift = spinorRotation (2 * Real.pi) ∧
    (beltLift * beltLift) * (beltLift * beltLift) = spinorRotation (4 * Real.pi) := by
  have square : beltLift * beltLift = -1 := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [beltLift, Matrix.mul_apply, Fin.sum_univ_two]
  refine ⟨?_, square.trans spinor_rotation_periods.1.symm, ?_⟩
  · rintro ⟨rail, sign⟩
    funext i
    cases rail <;> cases sign <;> fin_cases i <;>
      simp [beltLift, beltBasis, beltQuarterTurn, pauliSign, Matrix.mulVec, dotProduct]
  · rw [square, spinor_rotation_periods.2]
    simp

/-- The concrete framed exchange is the linear action of two signed quarter turns. -/
noncomputable def beltExchange : Spinor →ₗ[ℂ] Spinor :=
  (beltLift * beltLift).mulVecLin

theorem beltExchange_eq_neg (ψ : Spinor) : beltExchange ψ = -ψ := by
  change (beltLift * beltLift) *ᵥ ψ = -ψ
  rw [belt_lift_realization.2.1, spinor_rotation_periods.1, Matrix.neg_mulVec, Matrix.one_mulVec]

theorem beltExchange_sq (ψ : Spinor) : beltExchange (beltExchange ψ) = ψ := by
  rw [beltExchange_eq_neg, beltExchange_eq_neg, neg_neg]

theorem beltExchange_on_basis (frame : Bool × Bool) :
    beltExchange (beltBasis frame) = beltBasis (beltQuarterTurn (beltQuarterTurn frame)) := by
  change (beltLift * beltLift) *ᵥ beltBasis frame = _
  rw [← Matrix.mulVec_mulVec, belt_lift_realization.1, belt_lift_realization.1]

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.exchange_rotation_equivalence
#print axioms QBDMathlib.Ch07.belt_lift_realization
#print axioms QBDMathlib.Ch07.beltExchange_eq_neg
#print axioms QBDMathlib.Ch07.beltExchange_sq
#print axioms QBDMathlib.Ch07.beltExchange_on_basis
