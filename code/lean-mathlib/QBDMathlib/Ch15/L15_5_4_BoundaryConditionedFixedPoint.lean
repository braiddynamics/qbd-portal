module

public import QBDMathlib.Ch15.L15_4_2_QuantumTeleportation

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.Matrix
open QBDMathlib.Core.QuantumGates
open Matrix
open scoped BigOperators ComplexOrder

noncomputable def condMap {α : Type*} [Fintype α] (Q σ : Matrix α α ℂ) : Matrix α α ℂ :=
  ((Q * σ).trace)⁻¹ • (Q * σ * Q)

theorem sandwich_trace {α : Type*} [Fintype α]
    (Q σ : Matrix α α ℂ) (hQ : Q * Q = Q) :
    (Q * σ * Q).trace = (Q * σ).trace := by
  rw [Matrix.trace_mul_comm, ← Matrix.mul_assoc, hQ]

theorem cond_sandwich_psd {α : Type*} [Fintype α] {Q σ : Matrix α α ℂ}
    (hσ : σ.PosSemidef) (hQ : star Q = Q) : (Q * σ * Q).PosSemidef := by
  have h := hσ.mul_mul_conjTranspose_same Q
  rw [← Matrix.star_eq_conjTranspose, hQ] at h
  exact h

theorem cond_probability_positive {α : Type*} [Fintype α] {Q σ : Matrix α α ℂ}
    (hσ : σ.PosSemidef) (hs : star Q = Q) (hq : Q * Q = Q)
    (hp : (Q * σ).trace ≠ 0) : 0 < (Q * σ).trace := by
  apply lt_of_le_of_ne _ hp.symm
  rw [← sandwich_trace Q σ hq]
  exact (cond_sandwich_psd hσ hs).trace_nonneg

theorem cond_trace {α : Type*} [Fintype α] (Q σ : Matrix α α ℂ)
    (hq : Q * Q = Q) (hp : (Q * σ).trace ≠ 0) : (condMap Q σ).trace = 1 := by
  rw [condMap, Matrix.trace_smul, sandwich_trace Q σ hq, smul_eq_mul, inv_mul_cancel₀ hp]

theorem cond_supported {α : Type*} [Fintype α] (Q σ : Matrix α α ℂ) (hq : Q * Q = Q) :
    Q * condMap Q σ * Q = condMap Q σ := by
  unfold condMap
  rw [Matrix.mul_smul, Matrix.smul_mul, ← Matrix.mul_assoc Q (Q * σ), ← Matrix.mul_assoc Q Q,
    hq, Matrix.mul_assoc (Q * σ), hq]

theorem cond_fixed_iff {α : Type*} [Fintype α] (Q σ : Matrix α α ℂ)
    (hq : Q * Q = Q) (ht : σ.trace = 1) :
    condMap Q σ = σ ↔ Q * σ * Q = σ := by
  constructor
  · intro h
    simpa only [h] using cond_supported Q σ hq
  · intro h
    have e : (Q * σ).trace = 1 := by rw [← sandwich_trace Q σ hq, h, ht]
    simp [condMap, e, h]

theorem cond_idempotent {α : Type*} [Fintype α] (Q σ : Matrix α α ℂ)
    (hq : Q * Q = Q) (hp : (Q * σ).trace ≠ 0) :
    condMap Q (condMap Q σ) = condMap Q σ :=
  (cond_fixed_iff Q _ hq (cond_trace Q σ hq hp)).mpr (cond_supported Q σ hq)

def idlerProjector (P : OneQubit) : TwoQubit := tensor (1 : OneQubit) P

theorem bell_idler_block_trace (P : OneQubit) (i j : Qubit) :
    (P * idlerBlock rhoPhiPlus i j).trace = (1 / 2 : ℂ) * P j i := by
  fin_cases i <;> fin_cases j <;>
    norm_num [idlerBlock, rhoPhiPlus, outer, phiPlus, Matrix.trace, Matrix.mul_apply,
      Fin.sum_univ_two, bellScale_star, bellScale_conj, bellScale_mul_self] <;> ring

theorem bell_idler_weight (P : OneQubit) :
    (idlerProjector P * rhoPhiPlus).trace = (1 / 2 : ℂ) * P.trace := by
  change (∑ i : PairIndex, (idlerProjector P * rhoPhiPlus) i i) = _
  rw [Fintype.sum_prod_type, Matrix.trace, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  change (idlerBlock (idlerProjector P * rhoPhiPlus) i i).trace = _
  rw [idlerProjector, idlerBlock_left, bell_idler_block_trace, Matrix.diag_apply]

theorem bell_conditioned_signal (P : OneQubit) (hq : P * P = P) (ht : P.trace = 1) :
    partialTraceB (condMap (idlerProjector P) rhoPhiPlus) = P.transpose := by
  ext i j
  change ((idlerBlock (condMap (idlerProjector P) rhoPhiPlus) i j).trace) = P j i
  rw [condMap, bell_idler_weight P, ht, mul_one]
  have hs (c : ℂ) (A : TwoQubit) : idlerBlock (c • A) i j = c • idlerBlock A i j := rfl
  rw [hs, Matrix.trace_smul, idlerProjector, idlerBlock_right, idlerBlock_left,
    sandwich_trace P _ hq, bell_idler_block_trace, smul_eq_mul]
  ring

theorem ket_zero_projector : outer ketZero * outer ketZero = outer ketZero ∧
    (outer ketZero).trace = 1 := by
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [ketZero, outer, Matrix.mul_apply, Fin.sum_univ_two]
  · norm_num [ketZero, outer, Matrix.trace, Fin.sum_univ_two]

theorem ket_plus_projector : outer ketPlus * outer ketPlus = outer ketPlus ∧
    (outer ketPlus).trace = 1 := by
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [ketPlus_eq_bellScale, outer, Matrix.mul_apply, Fin.sum_univ_two, bellScale_star,
        bellScale_conj, bellScale_mul_self]
  · norm_num [ketPlus_eq_bellScale, outer, Matrix.trace, Fin.sum_univ_two, bellScale_star,
      bellScale_conj, bellScale_mul_self]

theorem ket_minus_projector : outer ketMinus * outer ketMinus = outer ketMinus ∧
    (outer ketMinus).trace = 1 := by
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [ketMinus, outer, Matrix.mul_apply, Fin.sum_univ_two, bellScale_star,
        bellScale_conj, bellScale_mul_self, neg_mul, mul_neg]
  · norm_num [ketMinus, outer, Matrix.trace, Fin.sum_univ_two, bellScale_star, bellScale_conj,
      bellScale_mul_self, neg_mul, mul_neg]

theorem conditional_marker :
    partialTraceB (condMap (idlerProjector (outer ketZero)) rhoPhiPlus) = outer ketZero := by
  rw [bell_conditioned_signal _ ket_zero_projector.1 ket_zero_projector.2]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [ketZero, outer]

theorem conditional_plus :
    partialTraceB (condMap (idlerProjector (outer ketPlus)) rhoPhiPlus) = outer ketPlus := by
  rw [bell_conditioned_signal _ ket_plus_projector.1 ket_plus_projector.2]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [ketPlus, outer]

theorem conditional_minus :
    partialTraceB (condMap (idlerProjector (outer ketMinus)) rhoPhiPlus) = outer ketMinus := by
  rw [bell_conditioned_signal _ ket_minus_projector.1 ket_minus_projector.2]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [ketMinus, outer, bellScale_star]

end QBDMathlib.Ch15
