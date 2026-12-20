module

public import Mathlib.Analysis.Calculus.Deriv.Slope
public import Mathlib.Analysis.SpecificLimits.Basic
public import QBDMathlib.Ch05.Defs

@[expose] public section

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

noncomputable def jumpGenerator {J : Type*} [Fintype J] (size : ℝ)
    (jump intensiveRate : J → ℝ) (f : ℝ → ℝ) (x : ℝ) : ℝ :=
  ∑ j, (size * intensiveRate j) * (f (x + jump j / size) - f x)

open Filter
open scoped Topology

theorem kramers_moyal_taylor_limit {J : Type*} [Fintype J] (jump intensiveRate : J → ℝ)
    (f : ℝ → ℝ) (x f' : ℝ) (derivative : HasDerivAt f f' x) :
    Tendsto (fun N : ℕ => jumpGenerator (N : ℝ) jump intensiveRate f x)
      atTop (𝓝 ((∑ j, jump j * intensiveRate j) * f')) := by
  rw [Finset.sum_mul]
  unfold jumpGenerator
  apply tendsto_finsetSum
  intro j _
  by_cases hj : jump j = 0
  · simp [hj]
  have hN : ∀ᶠ N : ℕ in atTop, (N : ℝ) ≠ 0 := by
    filter_upwards [eventually_ge_atTop (1 : ℕ)] with N hN
    exact_mod_cast (Nat.ne_of_gt hN)
  have step : Tendsto (fun N : ℕ => jump j / (N : ℝ)) atTop (𝓝[≠] 0) := by
    rw [tendsto_nhdsWithin_iff]
    exact ⟨tendsto_const_div_atTop_nhds_zero_nat (jump j),
      hN.mono fun N hn => div_ne_zero hj hn⟩
  have slopeLimit := (derivative.tendsto_slope_zero.comp step).const_mul (jump j * intensiveRate j)
  apply slopeLimit.congr'
  filter_upwards [hN] with N hn
  dsimp [Function.comp_def]
  field_simp [hj]

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.kramers_moyal_expansion
#print axioms QBDMathlib.Ch05.kramers_moyal_taylor_limit
