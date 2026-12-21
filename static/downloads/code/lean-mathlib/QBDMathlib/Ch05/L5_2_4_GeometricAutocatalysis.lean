module

public import QBDMathlib.Ch05.Defs

@[expose] public section

open QBDMathlib.Ch04
open scoped BigOperators

namespace QBDMathlib.Ch05

theorem geometric_autocatalysis {X Y : Type*} [Fintype X] [Fintype Y]
    (p : FiniteLaw X) (q : FiniteLaw Y) (a : X → ℝ) (b : Y → ℝ) (density : ℝ)
    (meanA : ∑ x, p.weight x * a x = 3 * density)
    (meanB : ∑ y, q.weight y * b y = 3 * density) :
    (∑ xy : X × Y, p.weight xy.1 * q.weight xy.2 * (a xy.1 * b xy.2)) =
      9 * density ^ 2 := by
  simp_rw [show ∀ x y, p.weight x * q.weight y * (a x * b y) =
    (p.weight x * a x) * (q.weight y * b y) by intros; ring]
  rw [Fintype.sum_prod_type]
  simp_rw [← Finset.mul_sum, meanB, ← Finset.sum_mul, meanA]
  ring

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.geometric_autocatalysis
