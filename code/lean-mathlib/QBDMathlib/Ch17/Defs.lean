module
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import QBD.Ch17
@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch17

noncomputable section

def pLeft (R α n w : ℝ) : ℝ := n / R + w * R / α

def pRight (R α n w : ℝ) : ℝ := n / R - w * R / α

def compactMass (R α n w : ℝ) : ℝ := (n / R)^2 + (w * R / α)^2

def massSquared (R α n w left right : ℝ) : ℝ :=
  compactMass R α n w + 2 / α * (left + right)

abbrev SymmetricMetric := ℝ × ℝ × ℝ

namespace SymmetricMetric

def det (h : SymmetricMetric) : ℝ := h.1 * h.2.2 - h.2.1^2

def scale (c : ℝ) (h : SymmetricMetric) : SymmetricMetric :=
  (c * h.1, c * h.2.1, c * h.2.2)

def contraction (h g : SymmetricMetric) : ℝ :=
  h.1 * g.1 + 2 * h.2.1 * g.2.1 + h.2.2 * g.2.2

def inverse (h : SymmetricMetric) : SymmetricMetric :=
  (h.2.2 / h.det, -h.2.1 / h.det, h.1 / h.det)

def entry (h : SymmetricMetric) (i j : Fin 2) : ℝ :=
  if i = 0 then (if j = 0 then h.1 else h.2.1) else (if j = 0 then h.2.1 else h.2.2)

end SymmetricMetric

def polyakov (T : ℝ) (h g : SymmetricMetric) : ℝ :=
  -T / 2 * Real.sqrt (-h.det) * h.inverse.contraction g

end

end QBDMathlib.Ch17
