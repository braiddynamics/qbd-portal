module

public import QBD.Ch02.L2_3_3_GeometricQuantum
public import QBD.Ch02.L2_3_4_PrincipleOfUniqueCausality
public import QBD.Ch02.L2_3_5_LexicographicPotential
public import QBD.Ch02.L2_3_6_WellFoundedness

@[expose] public section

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

/-- Unique triangle closure, the minimum simple-cycle length, and finite-graph descent. -/
theorem geometric_constructibility_graph_descent :
    (∀ {V : Type u} {G : DiGraph V} {v w u : V}, GeometricConstructibility G v w u →
      let G' := DiGraph.mk (fun a b => G.Adj a b ∨ (a, b) = (u, v))
      G'.ThreeCycle v w u ∧ ¬ G.Adj v u ∧
        (∀ z, G.TwoPath v z u → z = w) ∧
        (DirectedCausalLink G.Adj → ∀ z, G.Adj v z ∧ G.Adj z u → z = w)) ∧
    (∀ {V : Type u} {E : V → V → Prop}, DirectedCausalLink E →
      ∀ {vertices}, IsSimpleCycle (fun e => E e.1 e.2) vertices → 3 ≤ vertices.length) ∧
    (∀ {n : Nat} (G : Nat → List (Edge (Fin n))),
      (∀ t, CyclePotentialLess (potential (G (t + 1))) (potential (G t))) → False) :=
  ⟨@geometric_closure_unique_triangle, fun causal _ cycle => simple_cycle_length_ge_three causal cycle,
    @no_infinite_graph_potential_descent⟩

end QBD.Ch02

#print axioms QBD.Ch02.geometric_constructibility
#print axioms QBD.Ch02.geometric_constructibility_graph_descent
