module
public import Mathlib.Analysis.CStarAlgebra.Matrix
public import Mathlib.Analysis.CStarAlgebra.Unitary.Span
public import Mathlib.Analysis.Matrix.Order
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Abel

@[expose] public section
noncomputable section
namespace QBDMathlib.Ch17.Decoded
open Matrix
open scoped ComplexOrder MatrixOrder

variable {H K L : Type} [Fintype H] [Fintype K] [Fintype L]
  [DecidableEq H] [DecidableEq K] [DecidableEq L]

abbrev Op (I : Type) := Matrix I I ℂ

def tr (X : Op H) := X.trace.re

def State (X : Op H) : Prop := X.PosSemidef ∧ X.trace = 1

structure Projection (P : Op H) : Prop where
  herm : Pᴴ = P
  idem : P * P = P

def cut (P X : Op H) := P * X * P
def leak (P X : Op H) := 1 - tr (cut P X)
def gentle (e : ℝ) := Real.sqrt (4*e - 3*e^2)

/-- Full Schatten one norm on the Hermitian domain used here. -/
def tn (X : Op H) : ℝ := by
  classical
  exact if h : X.IsHermitian then ∑ i, |h.eigenvalues i| else 0

structure PTP (D : Op H →ₗ[ℂ] Op K) : Prop where
  pos : ∀ X, X.PosSemidef → (D X).PosSemidef
  tp : ∀ X, (D X).trace = X.trace

def delta (D : Op H →ₗ[ℂ] Op K) (P X Y : Op H) :=
  tn (D (cut P X) - D Y)

omit [DecidableEq H] in
lemma cut_pos {P X : Op H} (p : Projection P) (x : X.PosSemidef) :
    (cut P X).PosSemidef := by
  simpa [cut, p.herm] using x.mul_mul_conjTranspose_same P

omit [DecidableEq H] in
lemma cut_trace {P : Op H} (p : Projection P) (X : Op H) :
    (cut P X).trace = (P * X).trace := by
  unfold cut
  rw [trace_mul_comm, ← Matrix.mul_assoc, p.idem]

lemma complement {P : Op H} (p : Projection P) : Projection (1-P) := by
  constructor
  · simp [p.herm]
  · rw [Matrix.sub_mul, Matrix.mul_sub P, one_mul, mul_one, p.idem, sub_self, sub_zero]

lemma escaped_trace {P X : Op H} (p : Projection P) (x : State X) :
    tr (cut (1-P) X) = leak P X := by
  simp [leak, tr, cut_trace p, cut_trace (complement p), Matrix.sub_mul, x.2]

omit [DecidableEq H] in
lemma tr_pos {X : Op H} (x : X.PosSemidef) : 0 ≤ tr X :=
  (Complex.nonneg_iff.mp x.trace_nonneg).1

lemma leakage {P X : Op H} (p : Projection P) (x : State X) :
    leak P X ∈ Set.Icc (0:ℝ) 1 :=
  ⟨escaped_trace p x ▸ tr_pos (cut_pos (complement p) x.1),
   sub_le_self _ (tr_pos (cut_pos p x.1))⟩

end QBDMathlib.Ch17.Decoded

