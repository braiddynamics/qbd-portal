import QBD.Ch02.L2_3_3_GeometricQuantum
import QBD.Ch02.L2_3_4_PrincipleOfUniqueCausality
import QBD.Ch02.L2_3_5_LexicographicPotential
import QBD.Ch02.L2_3_6_WellFoundedness

namespace QBD.Ch02

universe u

/-- Local triangle closure and the finite-descent conclusion under the scheduler's hypothesis. -/
theorem geometric_constructibility :
    (∀ {V : Type u} {G : DiGraph V} {v w u : V}, GeometricConstructibility G v w u →
      (DiGraph.mk (fun a b => G.Adj a b ∨ (a, b) = (u, v))).ThreeCycle v w u) ∧
    (∀ {V : Type u} {E : V → V → Prop}, DirectedCausalLink E →
      ∀ {vertices}, IsSimpleCycle (fun e => E e.1 e.2) vertices → 3 ≤ vertices.length) ∧
    (∀ state : Nat → Nat × Nat,
      (∀ t, (state (t + 1)).1 < (state t).1 ∨
        ((state (t + 1)).1 = (state t).1 ∧ (state (t + 1)).2 < (state t).2)) → False) := by
  refine ⟨@geometric_closure_triangle, fun ax _ cycle => simple_cycle_length_ge_three ax cycle, ?_⟩
  intro state descent
  exact no_infinite_cycle_descent state fun t => lexicographic_descent_admissible _ _ _ _ (descent t)

end QBD.Ch02

#print axioms QBD.Ch02.geometric_constructibility
