module

public import QBDMathlib.Ch16.SourcedFirstLawDefs
public import Mathlib.LinearAlgebra.Alternating.Basic
public import Mathlib.Analysis.Calculus.Deriv.Inv

@[expose] public section

namespace QBDMathlib.Ch16.Sourced.Geometry
open Filter MeasureTheory Matrix
open scoped Topology
noncomputable section

/-- none is z, some i a boundary coordinate. The time coordinate is t. -/
abbrev Idx (d : ℕ) := Option (Fin d)
abbrev Point (d : ℕ) := Fin d → ℝ
abbrev Field (d : ℕ) := Point d → ℝ → ℝ
abbrev Tensor (d : ℕ) := Idx d → Idx d → Field d

structure Chart (d : ℕ) where
  t : Fin d
  R : ℝ
  radius : 0 < R

variable {d : ℕ} (q : Chart d)

def sgn (i : Fin d) : ℝ := if i = q.t then -1 else 1
def signature : Idx d → ℝ
  | none => 1
  | some i => sgn q i

theorem sign_sq (i : Idx d) : signature q i * signature q i = 1 := by
  cases i <;> simp [signature, sgn]
  split <;> simp_all

def metric (i j : Idx d) : Field d := fun _ z =>
  if i = j then q.R ^ 2 * signature q i / z ^ 2 else 0

def factor (i : Idx d) (z : ℝ) := z ^ 2 * signature q i / q.R ^ 2

def inverse (i j : Idx d) (z : ℝ) := if i = j then factor q i z else 0

theorem inverse_metric (x : Point d) {z : ℝ} (hz : 0 < z) (i j : Idx d) :
    ∑ k, inverse q i k z * metric q k j x z = if i = j then 1 else 0 := by
  simp only [inverse, ite_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, ite_true]
  by_cases h : i = j
  · subst j
    simp only [metric, factor, ite_true]
    field_simp [q.radius.ne', hz.ne']
    nlinarith [sign_sq q i]
  · simp [metric, h]

def line (i : Idx d) (f : Field d) (x : Point d) (z : ℝ) : ℝ → ℝ :=
  match i with
  | none => fun w => f x w
  | some j => fun w => f (Function.update x j w) z

def atCoord (i : Idx d) (x : Point d) (z : ℝ) :=
  match i with
  | none => z
  | some j => x j

def diff (i : Idx d) (f : Field d) (x : Point d) (z : ℝ) :=
  deriv (line i f x z) (atCoord i x z)

theorem metric_diff (i j k : Idx d) (x : Point d) {z : ℝ} (hz : 0 < z) :
    diff i (metric q j k) x z =
    if i = none ∧ j = k then -2 * q.R ^ 2 * signature q j / z ^ 3 else 0 := by
  cases i with
  | some i => simp [diff, line, metric]
  | none =>
    by_cases h : j = k
    · subst k
      simp only [diff, line, metric, atCoord, ite_true, and_self]
      have hd := (hasDerivAt_const z (q.R ^ 2 * signature q j)).div
        ((hasDerivAt_id' z).pow 2) (pow_ne_zero 2 hz.ne')
      convert hd.deriv using 1
      simp only [Pi.pow_apply]
      field_simp
      ring
    · simp [diff, line, metric, h]

def gamma (x : Point d) (z : ℝ) (a b c : Idx d) :=
  (∑ e, inverse q a e z *
    (diff b (metric q e c) x z + diff c (metric q b e) x z - diff e (metric q b c) x z)) / 2

def coefficients (z : ℝ) : Idx d → Idx d → Idx d → ℝ
  | none, none, none => -1 / z
  | none, some i, some j => if i = j then sgn q i / z else 0
  | some i, none, some j => if i = j then -1 / z else 0
  | some i, some j, none => if i = j then -1 / z else 0
  | _, _, _ => 0

theorem christoffel (x : Point d) {z : ℝ} (hz : 0 < z) (a b c : Idx d) :
    gamma q x z a b c = coefficients q z a b c := by
  simp only [gamma, inverse, ite_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ,
    ite_true, metric_diff q _ _ _ x hz]
  cases a <;> cases b <;> cases c <;>
    simp [factor, signature, coefficients, sgn]
  all_goals try split_ifs
  all_goals try solve | grind
  all_goals field_simp [q.radius.ne', hz.ne']

theorem connection_trace (x : Point d) {z : ℝ} (hz : 0 < z) (b : Idx d) :
    (∑ a, gamma q x z a a b) = if b = none then -((d : ℝ) + 1) / z else 0 := by
  cases b <;> simp [Fintype.sum_option, christoffel q x hz, coefficients]
  ring

end
end QBDMathlib.Ch16.Sourced.Geometry
