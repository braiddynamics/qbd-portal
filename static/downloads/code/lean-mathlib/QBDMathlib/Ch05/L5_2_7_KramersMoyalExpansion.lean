import QBDMathlib.Ch05.Defs

open scoped BigOperators

namespace QBDMathlib.Ch05

theorem kramers_moyal_expansion {J : Type*} [Fintype J] (size : ℝ)
    (nonzero : size ≠ 0) (jump intensiveRate : J → ℝ) (order : ℕ) :
    (∑ j, (jump j / size) ^ order * (size * intensiveRate j)) =
      size ^ (1 - (order : ℤ)) * ∑ j, jump j ^ order * intensiveRate j := by
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [zpow_sub₀ nonzero, zpow_one, zpow_natCast, div_pow]
  ring

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.kramers_moyal_expansion
