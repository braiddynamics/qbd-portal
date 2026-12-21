module

public import QBDMathlib.Ch15.Defs
public import QBD.Ch15.L15_1_4_StabilizerConservationCore

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.Matrix
open QBDMathlib.Core.QuantumGates
open Matrix

theorem unitary_conjugation_iff {n : Type*} [Fintype n] [DecidableEq n]
    (U S : Matrix n n ℂ) (hu : U * star U = 1) (hv : star U * U = 1) :
    U * S * star U = S ↔ U * S = S * U :=
  QBD.Ch15.conjugation_eq_iff U S (star U) hu hv

theorem ordered_product_commutes {n : Type*} [Fintype n] [DecidableEq n]
    (S : Matrix n n ℂ) (us : List (Matrix n n ℂ))
    (h : ∀ u ∈ us, u * S = S * u) : us.prod * S = S * us.prod := by
  have eq (xs : List (Matrix n n ℂ)) : QBD.Ch15.listProd xs = xs.prod := by
    induction xs with
    | nil => rfl
    | cons x xs ih => simp [QBD.Ch15.listProd, ih]
  simpa only [eq] using QBD.Ch15.listProd_commutes S us h

theorem tensor_disjoint_commutes {m n : Type*} [Fintype m] [Fintype n]
    [DecidableEq m] [DecidableEq n] (A : Matrix m m ℂ) (B : Matrix n n ℂ) :
    tensor A (1 : Matrix n n ℂ) * tensor (1 : Matrix m m ℂ) B =
      tensor (1 : Matrix m m ℂ) B * tensor A (1 : Matrix n n ℂ) := by
  simp only [tensor_mul, mul_one, one_mul]

theorem conserved_expectation {n : Type*} [Fintype n] [DecidableEq n]
    (U ρ S : Matrix n n ℂ) (hU : star U * U = 1) (h : U * S = S * U) :
    (U * ρ * star U * S).trace = (ρ * S).trace := by
  rw [Matrix.mul_assoc U ρ, Matrix.mul_assoc U, Matrix.trace_mul_comm,
    Matrix.mul_assoc, Matrix.mul_assoc, ← h, ← Matrix.mul_assoc (star U), hU, one_mul]

theorem two_pauli_rewrites :
    let U := tensor pauliX pauliI
    let S := tensor pauliZ pauliZ
    U * S * U = -S ∧ U * (U * S * U) * U = S ∧ U * S ≠ S * U := by
  dsimp only
  have flip : tensor pauliX pauliI * tensor pauliZ pauliZ * tensor pauliX pauliI =
      -tensor pauliZ pauliZ := by
    have e : pauliX * pauliZ * pauliX = -pauliZ := by
      rw [show pauliX * pauliZ = -(pauliZ * pauliX) by rw [pauliZ_mul_X, neg_neg],
        neg_mul, Matrix.mul_assoc, pauliX_sq, mul_one]
    simp only [tensor_mul, pauliI, one_mul, mul_one, e]
    ext i j
    simp [tensor, Matrix.kroneckerMap_apply, neg_mul]
  refine ⟨flip, ?_, ?_⟩
  · rw [flip, mul_neg, neg_mul, flip, neg_neg]
  · intro he
    have hU : tensor pauliX pauliI * tensor pauliX pauliI = 1 := by
      simp [tensor_mul, pauliI, pauliX_sq]
    have hs := (QBD.Ch15.conjugation_eq_iff _ _ _ hU hU).2 he
    rw [flip] at hs
    have e := congrArg (fun M : TwoQubit => M (0, 0) (0, 0)) hs
    norm_num [tensor, Matrix.kroneckerMap_apply, pauliZ] at e

end QBDMathlib.Ch15
