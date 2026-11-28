import QBD.Ch05.L5_5_3_BoundedDegree
import QBDMathlib.Ch05.Defs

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

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.bounded_degree_coupling
#print axioms QBDMathlib.Ch05.addition_tail_of_coupling
