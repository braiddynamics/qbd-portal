module

public import QBDMathlib.Ch06.Defs
public import QBD.Ch06.BraidAlgebra
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

@[expose] public section

namespace QBDMathlib.Ch06

theorem boltzmann_ratio (mult higher reference temperature : ℝ) (positive : 0 < mult) :
    boltzmannWeight mult higher temperature / boltzmannWeight mult reference temperature =
      Real.exp (-((higher - reference) / temperature)) := by
  unfold boltzmannWeight
  rw [mul_div_mul_left _ _ positive.ne', ← Real.exp_sub]
  congr 1
  rw [sub_div]
  ring

theorem higher_order_suppressed {mult higher reference temperature : ℝ}
    (positive : 0 < mult) (warm : 0 < temperature) (gap : reference < higher) :
    0 < boltzmannWeight mult higher temperature / boltzmannWeight mult reference temperature ∧
      boltzmannWeight mult higher temperature < boltzmannWeight mult reference temperature := by
  have ratio := boltzmann_ratio mult higher reference temperature positive
  refine ⟨ratio ▸ Real.exp_pos _, ?_⟩
  have h : boltzmannWeight mult higher temperature / boltzmannWeight mult reference temperature < 1 := by
    rw [ratio, ← Real.exp_zero]
    exact Real.exp_lt_exp.mpr (neg_lt_zero.mpr (div_pos (sub_pos.mpr gap) warm))
  exact (div_lt_one (mul_pos positive (Real.exp_pos _))).mp h

/-- In common diagonal coordinates a traceless degree-four torus has three free
coordinates. A four-dimensional commuting sector cannot inject into them. -/
theorem four_commuting_directions_obstruction
    (diagonalCoordinates : (Fin 4 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)) :
    ¬ Function.Injective diagonalCoordinates := by
  intro injective
  have h := LinearMap.finrank_le_finrank_of_injective injective
  simp at h

theorem connected_higher_order_suppressed {word : QBD.Ch06.BraidWord n} {unitCost : Nat}
    {mult temperature : ℝ} (higher : 4 ≤ n) (connected : QBD.Ch06.StrandConnected word)
    (costPos : 0 < unitCost) (positive : 0 < mult) (warm : 0 < temperature) :
    boltzmannWeight mult (QBD.Ch06.CrossingComplexity unitCost word.length : ℝ) temperature <
      boltzmannWeight mult (QBD.Ch06.CrossingComplexity unitCost 2 : ℝ) temperature := by
  have gap := QBD.Ch06.connected_crossing_cost_gap higher connected costPos
  exact (higher_order_suppressed positive warm (by exact_mod_cast gap)).2

end QBDMathlib.Ch06

#print axioms QBDMathlib.Ch06.boltzmann_ratio
#print axioms QBDMathlib.Ch06.higher_order_suppressed
#print axioms QBDMathlib.Ch06.four_commuting_directions_obstruction
#print axioms QBDMathlib.Ch06.connected_higher_order_suppressed
