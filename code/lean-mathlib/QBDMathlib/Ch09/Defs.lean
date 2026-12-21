module

public import QBDMathlib.Ch08.Defs
public import Mathlib.Tactic
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.Algebra.Lie.Matrix
public import Mathlib.Algebra.Lie.Subalgebra
public import Mathlib.LinearAlgebra.Complex.Module
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Matrix.Trace

@[expose] public section

namespace QBDMathlib.Ch09

open QBDMathlib.Ch08 (E)

attribute [local instance 100] LieRing.ofAssociativeRing

noncomputable section

abbrev M5 := Matrix (Fin 5) (Fin 5) ℂ

def su5 : LieSubalgebra ℝ M5 where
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
      rw [Matrix.trace_sub, Matrix.trace_mul_comm a b, sub_self]

@[simp] theorem E_apply (i j a b : Fin 5) :
    E i j a b = if i.val = a.val ∧ j.val = b.val then 1 else 0 := by
  simp only [E, Matrix.single_apply, Fin.ext_iff]

@[simp] theorem E_transpose (i j : Fin 5) : (E i j).transpose = E j i :=
  Matrix.transpose_single _ _ _

@[simp] theorem E_conjTranspose (i j : Fin 5) : (E i j).conjTranspose = E j i := by
  ext a b
  simp [Matrix.conjTranspose_apply, E_apply, and_comm]

/-- Adjacent exchange generator, specialized from `QBDMathlib.Ch08.X`. -/
abbrev X (k : Fin 4) : M5 := QBDMathlib.Ch08.X k.castSucc k.succ

/-- Adjacent diagonal imbalance, specialized from `QBDMathlib.Ch08.Z`. -/
abbrev Z (k : Fin 4) : M5 := QBDMathlib.Ch08.Z k.castSucc k.succ

/-- Adjacent antisymmetric generator, specialized from `QBDMathlib.Ch08.Y`. -/
abbrev Y (k : Fin 4) : M5 := QBDMathlib.Ch08.Y k.castSucc k.succ

end

end QBDMathlib.Ch09
