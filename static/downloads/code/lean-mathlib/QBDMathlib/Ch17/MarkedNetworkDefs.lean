module

public import QBDMathlib.Ch17.T17_1_2_CompatibleIsometricLift
public import Mathlib.Algebra.BigOperators.Option

@[expose] public section

namespace QBDMathlib.Ch17.Marked
open Matrix
noncomputable section

abbrev Slot := Fin 3
/-- None is C, some e is P_e. Tick zero embeds as C. -/
abbrev Input := Option Slot
/-- The right summand is C_e, distinct from the old C. -/
abbrev Label := Input ⊕ Slot
abbrev History := Fin 3 × Input

def closed : Label → Bool
  | .inl (some _) => false
  | _ => true

def height : Label → Slot → Option ℕ
  | .inl g, e => if g = some e then none else some 0
  | .inr j, e => some (if j = e then 1 else 0)

def firstHistory : Input → History
  | none => (1, none)
  | some e => (0, some e)

def secondHistory : Label → History
  | .inl none => (2, none)
  | .inl (some e) => (1, some e)
  | .inr e => (2, some e)

def visible (loc : Holder) (g : Label) (h : History) : Label × History :=
  (g, match loc with
      | .retained => h
      | .environment => (0, none))

inductive Region where
  | XY | YZ | ZW | WX
  deriving DecidableEq

def k : Region → ℕ
  | .XY | .ZW => 0
  | .YZ | .WX => 1

def lanes (r : Region) (g : Label) := k r + 1 + (closed g).toNat

def a (q : ℝ) := 1 - q
def b (q : ℝ) := q / 3

def weight (q : ℝ) : Input → Label → ℝ
  | none, .inl j => if j = none then a q else b q
  | some e, .inr j => if e = j then 1 else 0
  | _, _ => 0

def joint (q : ℝ) (g : Input) (y : Label) :=
  weight q none (.inl g) * weight q g y

end
end QBDMathlib.Ch17.Marked

