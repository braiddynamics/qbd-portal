module

public import QBDMathlib.Ch16.L16_1_5_CodeModelEntropy
public import Mathlib.Analysis.Matrix.PosDef
public import Mathlib.LinearAlgebra.Matrix.Rank

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open Matrix
open scoped Kronecker
noncomputable section

open scoped ComplexOrder
variable {S A B : Type*} [Fintype S] [DecidableEq S] [Fintype A] [Fintype B]

/-- Bases for both ancillary factors are Schmidt bases. Local changes of
basis are absorbed into W and V. Zero Schmidt slots are allowed. -/
structure Code (S A B : Type*) [Fintype A] [Fintype B] where
  l : S → ℕ
  r : S → ℕ
  d : S → ℕ
  μ : ∀ s, Fin (d s) → ℝ
  nonneg : ∀ s k, 0 ≤ μ s k
  norm : ∀ s, ∑ k, μ s k = 1
  W : ∀ s, Matrix A (Fin (l s) × Fin (d s)) ℂ
  V : ∀ s, Matrix B (Fin (r s) × Fin (d s)) ℂ
  left : ∀ s, (W s)ᴴ * W s = 1
  right : ∀ s, (V s)ᴴ * V s = 1
  leftOrth : ∀ s t, s ≠ t → (W s)ᴴ * W t = 0
  rightOrth : ∀ s t, s ≠ t → (V s)ᴴ * V t = 0

variable (c : Code S A B)
abbrev L (s : S) := Fin (c.l s)
abbrev R (s : S) := Fin (c.r s)
abbrev D (s : S) := Fin (c.d s)
abbrev Logical := Σ s, L c s × R c s
abbrev Op (I : Type*) := Matrix I I ℂ
def leftRange (s : S) := c.W s * (c.W s)ᴴ
def rightRange (s : S) := c.V s * (c.V s)ᴴ
def amp (s : S) (k : D c s) : ℂ := Real.sqrt (c.μ s k)
def ancilla (s : S) : Op (D c s) := diagonal fun k => (c.μ s k : ℂ)

def encoder : Matrix (A × B) (Logical c) ℂ :=
  fun ab x => ∑ k, amp c x.1 k * c.W x.1 ab.1 (x.2.1,k) * c.V x.1 ab.2 (x.2.2,k)

def retained (ρ : Op (Logical c)) : Op A :=
  partialTrace (encoder c * ρ * (encoder c)ᴴ)

def marginal (ρ : Op (Logical c)) (s : S) : Op (L c s) :=
  ∑ j : R c s, ρ.submatrix (fun i => ⟨s,i,j⟩) (fun i => ⟨s,i,j⟩)

def mass (ρ : Op (Logical c)) (s : S) := (marginal c ρ s).trace.re

def normalized (ρ : Op (Logical c)) (s : S) (_ : 0 < mass c ρ s) :=
  (mass c ρ s : ℂ)⁻¹ • marginal c ρ s

def dataEntropy (ρ : Op (Logical c)) (s : S) :=
  if h : 0 < mass c ρ s then vonNeumannEntropy (normalized c ρ s h) else 0

def sectorProjection (s : S) : Op (Logical c) :=
  diagonal fun x => if x.1 = s then 1 else 0

def offset : Op (Logical c) :=
  ∑ s, (shannonEntropy (c.μ s) : ℂ) • sectorProjection c s

end
end QBDMathlib.Ch16.Cut
