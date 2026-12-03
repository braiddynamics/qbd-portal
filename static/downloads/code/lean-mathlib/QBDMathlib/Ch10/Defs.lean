module

public import Mathlib.Tactic
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.Algebra.Lie.Matrix
public import Mathlib.Algebra.Lie.Subalgebra
public import Mathlib.LinearAlgebra.Complex.Module
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Matrix.Trace

@[expose] public section

namespace QBDMathlib.Ch10

noncomputable section

open Matrix
open Complex

abbrev LogicalMatrix := Matrix (Fin 2) (Fin 2) ℂ

def σX : LogicalMatrix := !![0, 1; 1, 0]
def σY : LogicalMatrix := !![0, -I; I, 0]
def σZ : LogicalMatrix := !![1, 0; 0, -1]
def ket0 : Fin 2 → ℂ := ![1, 0]
def ket1 : Fin 2 → ℂ := ![0, 1]

attribute [local instance 100] LieRing.ofAssociativeRing

def su2 : LieSubalgebra ℝ LogicalMatrix where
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

theorem mem_su2 (a : LogicalMatrix) :
    a ∈ su2 ↔ a.conjTranspose = -a ∧ a.trace = 0 := Iff.rfl

end

end QBDMathlib.Ch10
