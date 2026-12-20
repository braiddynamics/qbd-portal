module

public import QBDMathlib.Ch05.L5_5_10_IidDiamondCountConcentration
public import Mathlib.Algebra.Order.Floor.Semiring
public import QBD.Ch05.L5_5_3_BoundedDegree
public import QBDMathlib.Ch05.Defs

@[expose] public section

open QBDMathlib.Ch04
open scoped BigOperators

namespace QBDMathlib.Ch05

/-- For the same uniform draws, the retained count is dominated pointwise
by the count from a common upper threshold. -/
theorem bounded_degree_coupling {M : ℕ} (draw probability : Fin M → ℝ)
    (upper : ℝ) (retained : Fin M → Bool)
    (bounded : ∀ i, probability i ≤ upper)
    (selected : ∀ i, retained i = true → draw i ≤ probability i) :
    (∑ i, if retained i then 1 else 0 : ℕ) ≤
      ∑ i, if draw i ≤ upper then 1 else 0 := by
  apply Finset.sum_le_sum
  intro i _
  by_cases h : retained i = true
  · simp [h, (selected i h).trans (bounded i)]
  · simp [h]

/-- A pointwise count coupling orders every upper-tail event under its joint law. -/
theorem addition_tail_of_coupling {Ω : Type*} [Fintype Ω] (law : FiniteLaw Ω)
    (retained dominating : Ω → ℕ) (ordered : ∀ ω, retained ω ≤ dominating ω)
    (threshold : ℕ) :
    (∑ ω, if threshold ≤ retained ω then law.weight ω else 0) ≤
      ∑ ω, if threshold ≤ dominating ω then law.weight ω else 0 := by
  apply Finset.sum_le_sum
  intro ω _
  by_cases h : threshold ≤ retained ω
  · simp [h, h.trans (ordered ω)]
  · by_cases h' : threshold ≤ dominating ω <;> simp [h, h', law.nonneg ω]

theorem bounded_degree_exponential_tail {M : ℕ} (p t : ℝ)
    (p0 : 0 ≤ p) (p1 : p ≤ 1) (positive : 0 < t)
    (retained : (Fin M → Bool) → ℕ)
    (ordered : ∀ ω, retained ω ≤ ∑ i, if ω i then 1 else 0) :
    (∑ ω, if (M : ℝ) * p + t ≤ (retained ω : ℝ)
      then (iidHitLaw M p p0 p1).weight ω else 0) ≤
      Real.exp (-(t ^ 2) / (2 * ((M : ℝ) * p * (1 - p) + t / 3))) := by
  have coupled := addition_tail_of_coupling (iidHitLaw M p p0 p1) retained
    (fun ω => ∑ i, if ω i then 1 else 0) ordered ⌈(M : ℝ) * p + t⌉₊
  simp only [Nat.ceil_le, Nat.cast_sum, Nat.cast_ite, Nat.cast_one, Nat.cast_zero] at coupled
  exact coupled.trans (iid_diamond_count_bernstein_upper M p t p0 p1 positive)

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.bounded_degree_coupling
#print axioms QBDMathlib.Ch05.addition_tail_of_coupling
#print axioms QBDMathlib.Ch05.bounded_degree_exponential_tail
