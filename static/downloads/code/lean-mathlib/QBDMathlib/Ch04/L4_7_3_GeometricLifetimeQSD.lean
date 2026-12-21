module

public import QBDMathlib.Ch04.L4_7_2_PerronCharacterizationQSD
public import Mathlib.Analysis.SpecificLimits.Basic

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

open Matrix Filter
open scoped Matrix Topology

variable {X : Type*} [Fintype X] [DecidableEq X]

theorem qsd_power (Q : Matrix X X ℝ) (p : X → ℝ) (root : ℝ)
    (eigen : p ᵥ* Q = root • p) (t : ℕ) : p ᵥ* Q ^ t = root ^ t • p :=
  left_eigen_power Q p root eigen t

theorem qsd_survival (Q : Matrix X X ℝ) (p : FiniteLaw X) (root : ℝ)
    (eigen : p.weight ᵥ* Q = root • p.weight) (t : ℕ) :
    mass (p.weight ᵥ* Q ^ t) = root ^ t := by
  rw [qsd_power Q p.weight root eigen, mass_smul, show mass p.weight = 1 from p.total, mul_one]

theorem geometric_lifetime_qsd (Q : Matrix X X ℝ) (p : FiniteLaw X) {root : ℝ}
    (eigen : p.weight ᵥ* Q = root • p.weight) (pos : 0 < root) (subunit : root < 1) :
    HasSum (fun t : ℕ => mass (p.weight ᵥ* Q ^ t)) (1 / (1 - root)) := by
  simp_rw [qsd_survival Q p root eigen]
  simpa [one_div] using hasSum_geometric_of_lt_one pos.le subunit

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.qsd_power
#print axioms QBDMathlib.Ch04.qsd_survival
#print axioms QBDMathlib.Ch04.geometric_lifetime_qsd
