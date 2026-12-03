module
public import QBDMathlib.Ch17.Defs
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Basis.VectorSpace
@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch17

theorem tripartite_dimension (V : Fin 3 → Type*) [∀ i : Fin 3, AddCommGroup (V i)]
    [∀ i : Fin 3, Module ℝ (V i)] [∀ i : Fin 3, Module.Finite ℝ (V i)]
    (hV : ∀ i, Module.finrank ℝ (V i) = 8) :
    Module.finrank ℝ (∀ i, V i) = 24 ∧
      Module.finrank ℝ ((∀ i, V i) × (Fin 2 → ℝ)) = 26 := by
  have ht : Module.finrank ℝ (∀ i, V i) = 24 := by
    rw [Module.finrank_pi_fintype]
    simp [hV]
  refine ⟨ht, ?_⟩
  rw [Module.finrank_prod, ht, Module.finrank_fintype_fun_eq_card]
  norm_num

/-- Numerator of the fourth-order pole from the two scalar Wick pairings. -/
noncomputable def scalarPole (D : ℕ) : ℚ :=
  (1 / 4) * ∑ i : Fin D, ∑ j : Fin D,
    ((if i = j then 1 else 0) + (if i = j then 1 else 0))

theorem scalarPole_eq (D : ℕ) : scalarPole D = (D : ℚ) / 2 := by
  classical
  unfold scalarPole
  simp [Finset.sum_add_distrib]
  ring

theorem scalarPole_critical : scalarPole 26 = 13 := by
  rw [scalarPole_eq]
  norm_num

end QBDMathlib.Ch17
