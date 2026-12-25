module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem influence_strict_partial_order {V : Type} (G : RelTimestampedGraph V)
    (acyclic : AcyclicEffectiveCausality G) :
    (∀ a b c, Reachable (Mediated G) a b → Reachable (Mediated G) b c → Reachable (Mediated G) a c) ∧
      (∀ a, ¬ Reachable (Mediated G) a a) ∧
      (∀ a b, Reachable (Mediated G) a b → ¬ Reachable (Mediated G) b a) :=
  ⟨fun _ _ _ first second => first.trans second, acyclic,
    fun a _ first second => acyclic a (first.trans second)⟩

-- §4.2.11. Six-vertex causal DAG where raw mediated influence fails transitivity.
def nonTransitiveCounterexample : RelTimestampedGraph (Fin 6) where
  E e := e = (0, 1) ∨ e = (1, 2) ∨ e = (0, 2) ∨ e = (2, 3) ∨ e = (3, 4) ∨ e = (4, 5)
  H
    | (0, 1) => 10
    | (1, 2) => 20
    | (0, 2) => 15
    | (2, 3) => 15
    | (3, 4) => 25
    | (4, 5) => 35
    | _ => 0

private abbrev ntc := nonTransitiveCounterexample

private theorem ntc_edge_lt {e : Edge (Fin 6)} (he : ntc.edges e) : e.1 < e.2 := by
  rcases he with rfl | rfl | rfl | rfl | rfl | rfl <;> decide

private theorem ntc_path_lt_aux {a b : Fin 6} {p : List (Edge (Fin 6))}
    (hp : DirectedEdgePath ntc.edges a b p) : a.val + p.length ≤ b.val := by
  induction p generalizing a with
  | nil =>
    have : a = b := hp
    subst this
    exact Nat.le_refl _
  | cons e rest ih =>
    obtain ⟨he, hsrc, htail⟩ := hp
    have hlt : a.val < e.2.val := hsrc ▸ ntc_edge_lt he
    have hrest := ih htail
    change a.val + (rest.length + 1) ≤ b.val
    omega

/-- The 6-vertex counterexample satisfies acyclic effective causality. -/
theorem nonTransitive_acyclic : AcyclicEffectiveCausality nonTransitiveCounterexample := by
  intro a hreach
  have hlt : ∀ {x y}, Reachable (Mediated ntc) x y → x.val < y.val := by
    intro x y h
    induction h with
    | single hmed =>
      obtain ⟨p, hlen, hp, _, _⟩ := hmed
      have hbound := ntc_path_lt_aux hp
      omega
    | tail _ hmed ih =>
      obtain ⟨p, hlen, hp, _, _⟩ := hmed
      have hbound := ntc_path_lt_aux hp
      omega
  exact Nat.lt_irrefl a.val (hlt hreach)

/-- The transitive closure of raw mediated influence on the counterexample is a strict order. -/
theorem nonTransitive_closure_strict_partial_order :
    (∀ a b c, Reachable (Mediated nonTransitiveCounterexample) a b →
      Reachable (Mediated nonTransitiveCounterexample) b c →
      Reachable (Mediated nonTransitiveCounterexample) a c) ∧
      (∀ a, ¬ Reachable (Mediated nonTransitiveCounterexample) a a) ∧
      (∀ a b, Reachable (Mediated nonTransitiveCounterexample) a b →
        ¬ Reachable (Mediated nonTransitiveCounterexample) b a) :=
  influence_strict_partial_order nonTransitiveCounterexample nonTransitive_acyclic

/-- Vertices 0 and 2 are linked by the mediated path 0 -> 1 -> 2 (heights 10 < 20). -/
theorem nonTransitive_mediated_0_2 : Mediated nonTransitiveCounterexample 0 2 :=
  ⟨[(0, 1), (1, 2)], by decide,
    by simp [DirectedEdgePath, RelTimestampedGraph.edges, nonTransitiveCounterexample],
    by simp [IsEdgePathMonotone, RelTimestampedGraph.height, nonTransitiveCounterexample],
    by decide⟩

/-- Vertices 2 and 4 are linked by the mediated path 2 -> 3 -> 4 (heights 15 < 25). -/
theorem nonTransitive_mediated_2_4 : Mediated nonTransitiveCounterexample 2 4 :=
  ⟨[(2, 3), (3, 4)], by decide,
    by simp [DirectedEdgePath, RelTimestampedGraph.edges, nonTransitiveCounterexample],
    by simp [IsEdgePathMonotone, RelTimestampedGraph.height, nonTransitiveCounterexample],
    by decide⟩

/-- Vertices 2 and 5 are linked by the mediated path 2 -> 3 -> 4 -> 5 (heights 15 < 25 < 35). -/
theorem nonTransitive_mediated_2_5 : Mediated nonTransitiveCounterexample 2 5 :=
  ⟨[(2, 3), (3, 4), (4, 5)], by decide,
    by simp [DirectedEdgePath, RelTimestampedGraph.edges, nonTransitiveCounterexample],
    by simp [IsEdgePathMonotone, RelTimestampedGraph.height, nonTransitiveCounterexample],
    by decide⟩

/-- In the transitive closure, vertex 0 reaches vertex 4 via 2. -/
theorem nonTransitive_reachable_0_4 :
    Reachable (Mediated nonTransitiveCounterexample) 0 4 :=
  (Reachable.single nonTransitive_mediated_0_2).trans
    (Reachable.single nonTransitive_mediated_2_4)

/-- In the transitive closure, vertex 0 reaches vertex 5 via 2. -/
theorem nonTransitive_reachable_0_5 :
    Reachable (Mediated nonTransitiveCounterexample) 0 5 :=
  (Reachable.single nonTransitive_mediated_0_2).trans
    (Reachable.single nonTransitive_mediated_2_5)

/-- The length-1 shortcut edge (0, 2) is excluded from raw mediated influence from 0 to 1. -/
theorem nonTransitive_not_mediated_0_1 : ¬ Mediated nonTransitiveCounterexample 0 1 := by
  rintro ⟨p, hlen, hp, _, _⟩
  have hbound := ntc_path_lt_aux hp
  change 0 + p.length ≤ 1 at hbound
  omega

private theorem ntc_no_monotone_past_two {a b : Fin 6} {p : List (Edge (Fin 6))}
    (hp : DirectedEdgePath ntc.edges a b p)
    (hmono : IsEdgePathMonotone ntc.height p) (ha : a.val ≤ 1) : b.val ≤ 2 := by
  induction p generalizing a with
  | nil =>
    have : a = b := hp
    subst this
    omega
  | cons e rest ih =>
    obtain ⟨he, hsrc, htail⟩ := hp
    have hpair : (∀ e' ∈ rest, ntc.height e < ntc.height e') ∧
        IsEdgePathMonotone ntc.height rest := List.pairwise_cons.mp hmono
    rcases he with rfl | rfl | rfl | rfl | rfl | rfl
    · exact ih htail hpair.2 (by decide)
    · cases rest with
      | nil =>
        have : (2 : Fin 6) = b := htail
        subst this
        decide
      | cons e' rest' =>
        obtain ⟨he', hsrc', _⟩ := htail
        rcases he' with rfl | rfl | rfl | rfl | rfl | rfl
        · cases hsrc'
        · cases hsrc'
        · cases hsrc'
        · have hlt := hpair.1 (2, 3) (by simp)
          exact absurd hlt (by decide)
        · cases hsrc'
        · cases hsrc'
    · cases rest with
      | nil =>
        have : (2 : Fin 6) = b := htail
        subst this
        decide
      | cons e' rest' =>
        obtain ⟨he', hsrc', _⟩ := htail
        rcases he' with rfl | rfl | rfl | rfl | rfl | rfl
        · cases hsrc'
        · cases hsrc'
        · cases hsrc'
        · have hlt := hpair.1 (2, 3) (by simp)
          exact absurd hlt (by decide)
        · cases hsrc'
        · cases hsrc'
    · have : (2 : Fin 6) = a := hsrc
      subst this
      omega
    · have : (3 : Fin 6) = a := hsrc
      subst this
      omega
    · have : (4 : Fin 6) = a := hsrc
      subst this
      omega

/-- No strictly height-increasing mediated path goes from 0 to 4 across the vertex-2 bottleneck. -/
theorem nonTransitive_not_mediated_0_4 : ¬ Mediated nonTransitiveCounterexample 0 4 := by
  rintro ⟨p, _, hp, hmono, _⟩
  have hle := ntc_no_monotone_past_two hp hmono (by decide)
  exact absurd hle (by decide)

/-- No strictly height-increasing mediated path goes from 0 to 5 across the vertex-2 bottleneck. -/
theorem nonTransitive_not_mediated_0_5 : ¬ Mediated nonTransitiveCounterexample 0 5 := by
  rintro ⟨p, _, hp, hmono, _⟩
  have hle := ntc_no_monotone_past_two hp hmono (by decide)
  exact absurd hle (by decide)

/-- Raw mediated influence is not transitive, even on an acyclic graph whose closure is a
strict partial order. -/
theorem raw_mediated_not_transitive :
    AcyclicEffectiveCausality nonTransitiveCounterexample ∧
      Mediated nonTransitiveCounterexample 0 2 ∧
      Mediated nonTransitiveCounterexample 2 4 ∧
      ¬ Mediated nonTransitiveCounterexample 0 4 ∧
      Reachable (Mediated nonTransitiveCounterexample) 0 4 :=
  ⟨nonTransitive_acyclic, nonTransitive_mediated_0_2, nonTransitive_mediated_2_4,
    nonTransitive_not_mediated_0_4, nonTransitive_reachable_0_4⟩

end QBD.Ch04

#print axioms QBD.Ch04.influence_strict_partial_order
#print axioms QBD.Ch04.raw_mediated_not_transitive
