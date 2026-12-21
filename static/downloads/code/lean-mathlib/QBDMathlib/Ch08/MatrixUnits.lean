module

public import QBDMathlib.Ch08.Defs
public import Mathlib.Data.Matrix.Basis
public import Mathlib.LinearAlgebra.Complex.Module

@[expose] public section

open scoped Matrix

namespace QBDMathlib.Ch08

noncomputable section

def su (n : Nat) : LieSubalgebra ℝ (CMat n) where
  carrier := {a | a.conjTranspose = -a ∧ a.trace = 0}
  zero_mem' := by simp
  add_mem' := by
    intro a b ha hb
    exact ⟨by simp [Matrix.conjTranspose_add, ha.1, hb.1, add_comm], by simp [Matrix.trace_add, ha.2, hb.2]⟩
  smul_mem' := by
    intro r a ha
    exact ⟨by simp [Matrix.conjTranspose_smul, ha.1], by simp [Matrix.trace_smul, ha.2]⟩
  lie_mem' := by
    intro a b ha hb
    constructor
    · change (a * b - b * a).conjTranspose = -(a * b - b * a)
      simp [Matrix.conjTranspose_sub, Matrix.conjTranspose_mul, ha.1, hb.1]
    · change (a * b - b * a).trace = 0
      rw [Matrix.trace_sub, Matrix.trace_mul_comm, sub_self]

theorem mem_su_iff {m : CMat n} : m ∈ su n ↔ m.conjTranspose = -m ∧ m.trace = 0 := Iff.rfl

def generated (n : Nat) : LieSubalgebra ℝ (CMat n) :=
  LieSubalgebra.lieSpan ℝ (CMat n) (adjacentGeneratorFamily n)

def bracket (a b : CMat n) : CMat n := a * b - b * a

theorem bracket_eq_lie (a b : CMat n) : bracket a b = ⁅a,b⁆ := rfl

@[simp] theorem E_mul_same (i j k : Fin n) : E i j * E j k = E i k := by
  simp [E]

@[simp] theorem E_mul_ne (i j k l : Fin n) (h : j ≠ k) : E i j * E k l = 0 := by
  simp [E, Matrix.single_mul_single_of_ne, h]

theorem E_mul (i j k l : Fin n) :
    E i j * E k l = if j = k then E i l else 0 := by
  by_cases h : j = k
  · subst k
    simp
  · rw [ite_eq_right h, E_mul_ne _ _ _ _ h]

@[simp] theorem E_conjTranspose (i j : Fin n) : (E i j).conjTranspose = E j i := by
  simp [E, Matrix.conjTranspose_single]

theorem E_apply (i j a b : Fin n) : E i j a b = if i = a ∧ j = b then 1 else 0 := by
  simp [E, Matrix.single_apply]

@[simp] theorem E_trace_same (i : Fin n) : (E i i).trace = 1 :=
  Matrix.trace_single_eq_same i 1

@[simp] theorem E_trace_ne {i j : Fin n} (h : i ≠ j) : (E i j).trace = 0 :=
  Matrix.trace_single_eq_of_ne i j 1 h

theorem F_mem_su (i j : Fin n) (h : i ≠ j) : F i j ∈ su n := by
  rw [mem_su_iff]
  constructor <;> simp [F, Matrix.conjTranspose_sub, Matrix.trace_sub, h, Ne.symm h]

theorem S_mem_su (i j : Fin n) (h : i ≠ j) : S i j ∈ su n := by
  rw [mem_su_iff]
  constructor
  · simp [S, X, Matrix.conjTranspose_smul, Matrix.conjTranspose_add, add_comm]
  · simp [S, X, Matrix.trace_add, Matrix.trace_smul, h, Ne.symm h]

theorem H_mem_su (i j : Fin n) : H i j ∈ su n := by
  rw [mem_su_iff]
  constructor
  · simp [H, Z, Matrix.conjTranspose_smul, Matrix.conjTranspose_sub]
  · simp [H, Z, Matrix.trace_sub, Matrix.trace_smul]

theorem adjacent_order (k : Fin (n - 1)) : adjacentLeft k < adjacentRight k := by
  show k.val < k.val + 1
  omega

theorem bracket_neg_swap (a b : CMat n) : bracket a b = -bracket b a := by
  simp [bracket]

theorem twice_mem_iff (L : LieSubalgebra ℝ (CMat n)) (a : CMat n) :
    (2 : ℝ) • a ∈ L ↔ a ∈ L := by
  constructor
  · intro h
    have g := L.smul_mem (1 / 2 : ℝ) h
    norm_num [smul_smul] at g
    exact g
  · exact L.smul_mem _

theorem exchange_mem_generated (k : Fin (n - 1)) : adjacentExchange k ∈ generated n :=
  LieSubalgebra.subset_lieSpan (Or.inl ⟨k, rfl⟩)

theorem diagonal_mem_generated (k : Fin (n - 1)) : adjacentDiagonal k ∈ generated n :=
  LieSubalgebra.subset_lieSpan (Or.inr ⟨k, rfl⟩)

end
end QBDMathlib.Ch08
