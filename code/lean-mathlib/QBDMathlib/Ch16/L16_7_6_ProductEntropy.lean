module

public import QBDMathlib.Ch16.CutSectorDefs

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open Matrix
open scoped Kronecker
noncomputable section

open scoped ComplexOrder
variable {S A B : Type*} [Fintype S] [DecidableEq S] [Fintype A] [Fintype B]
variable (c : Code S A B)

omit [Fintype S] [DecidableEq S] [Fintype A] [Fintype B] in
theorem log_product (x y : ℝ) :
    x * y * Real.log (x * y) = y * (x * Real.log x) + x * (y * Real.log y) := by
  by_cases hx : x = 0
  · simp [hx]
  by_cases hy : y = 0
  · simp [hy]
  rw [Real.log_mul hx hy]
  ring

omit [Fintype S] [DecidableEq S] in
theorem product_entropy (p : A → ℝ) (q : B → ℝ)
    (hp : ∑ i, p i = 1) (hq : ∑ j, q j = 1) :
    shannonEntropy (fun x : A × B => p x.1 * q x.2) =
    shannonEntropy p + shannonEntropy q := by
  simp only [shannonEntropy_eq_neg_sum, Fintype.sum_prod_type, log_product, Finset.sum_add_distrib,
    ← Finset.sum_mul, ← Finset.mul_sum, hp, hq, one_mul, neg_add]

end
end QBDMathlib.Ch16.Cut
