module

public import QBD.Ch06.L6_1_5_TopologicalBarrier
public import QBDMathlib.Ch06.Defs

@[expose] public section

namespace QBDMathlib.Ch06

/-- For a prescribed path, each pair records a conditional acceptance factor and its cost. -/
theorem conditional_path_bound (μ : ℝ) (steps : List (ℝ × ℝ))
    (bounds : ∀ step ∈ steps, 0 ≤ step.1 ∧ step.1 ≤ Real.exp (-μ * step.2)) :
    (steps.map Prod.fst).prod ≤ Real.exp (-μ * (steps.map Prod.snd).sum) := by
  induction steps with
  | nil => simp
  | cons step tail ih =>
    have localBound := bounds step (by simp)
    have tailBound := ih (fun s hs => bounds s (List.mem_cons_of_mem _ hs))
    simp only [List.map_cons, List.prod_cons, List.sum_cons, mul_add, Real.exp_add]
    exact mul_le_mul localBound.2 tailBound (List.prod_nonneg (by
      intro x hx
      obtain ⟨s, hs, rfl⟩ := List.mem_map.mp hx
      exact (bounds s (List.mem_cons_of_mem _ hs)).1)) (Real.exp_nonneg _)

end QBDMathlib.Ch06

#print axioms QBDMathlib.Ch06.conditional_path_bound
