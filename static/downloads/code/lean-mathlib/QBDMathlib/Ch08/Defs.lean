module

public import QBD.Ch08.Defs
public import Mathlib.Algebra.Lie.Matrix
public import Mathlib.Algebra.Lie.Subalgebra
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

@[expose] public section

namespace QBDMathlib.Ch08

noncomputable section

abbrev CMat (n : Nat) := Matrix (Fin n) (Fin n) ℂ

scoped instance matrixLieRing (n : Nat) : LieRing (CMat n) :=
  LieRing.ofAssociativeRing

def E (i j : Fin n) : CMat n := Matrix.single i j 1

def F (i j : Fin n) : CMat n := E i j - E j i

def X (i j : Fin n) : CMat n := E i j + E j i

def Y (i j : Fin n) : CMat n := (-Complex.I) • F i j

def Z (i j : Fin n) : CMat n := E i i - E j j

def S (i j : Fin n) : CMat n := Complex.I • X i j

def H (i j : Fin n) : CMat n := Complex.I • Z i j

def adjacentLeft (k : Fin (n - 1)) : Fin n :=
  ⟨k.val, by have h := k.isLt; omega⟩

def adjacentRight (k : Fin (n - 1)) : Fin n :=
  ⟨k.val + 1, by have h := k.isLt; omega⟩

/-- §8.2.1. Adjacent exchange and diagonal imbalance in the compact Lie convention. -/
def adjacentExchange (k : Fin (n - 1)) : CMat n := S (adjacentLeft k) (adjacentRight k)

def adjacentDiagonal (k : Fin (n - 1)) : CMat n := H (adjacentLeft k) (adjacentRight k)

def adjacentGeneratorFamily (n : Nat) : Set (CMat n) :=
  Set.range (adjacentExchange (n := n)) ∪ Set.range (adjacentDiagonal (n := n))

/-- §8.3.1. Gell-Mann directions in the ordered three-ribbon basis. -/
def rawTripartiteBasis : Fin 8 → CMat 3 :=
  ![X 0 1, Y 0 1, Z 0 1, X 0 2, Y 0 2, X 1 2, Y 1 2, Z 0 2 + Z 1 2]

def tripartiteBasis (a : Fin 8) : CMat 3 :=
  (if a = 7 then (Real.sqrt 3)⁻¹ else (1 : ℝ)) • rawTripartiteBasis a

/-- §8.7.1. Local geometric reservoir with two energy anchors and a local capacity. -/
def geometricReservoir (massScale anchor density : ℝ) (capacity : Nat) : ℝ :=
  Real.sqrt (2 * massScale * anchor * density * capacity)

end
end QBDMathlib.Ch08
