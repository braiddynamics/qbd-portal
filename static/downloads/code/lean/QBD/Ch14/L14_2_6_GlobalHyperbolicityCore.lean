module

public import QBD.Ch14.L14_2_4_CausalIsomorphism

@[expose] public section

namespace QBD.Ch14

open QBD.Ch11

theorem walk_rel_of_pos {V : Type} {r : V → V → Prop}
    (htrans : ∀ {x y z}, r x y → r y z → r x z)
    {x y : V} {n : Nat} (h : CausalGraph.Walk r x y n) (hn : 0 < n) : r x y := by
  induction h with
  | nil => omega
  | @cons _ _ _ n edge tail ih =>
    cases tail with
    | nil => exact edge
    | cons e rest => exact htrans edge (ih (Nat.zero_lt_succ _))

theorem no_closed_causal_walk {V : Type} {r : V → V → Prop}
    (hirr : ∀ x, ¬ r x x) (htrans : ∀ {x y z}, r x y → r y z → r x z)
    (x : V) (n : Nat) (hn : 0 < n) : ¬ CausalGraph.Walk r x x n :=
  fun h => hirr x (walk_rel_of_pos (r := r) htrans h hn)

theorem no_closed_graph_causal_walk {V : Type} (G : CausalGraph V)
    (h : IsAcyclic G) (x : V) (n : Nat) (hn : 0 < n) :
    ¬ CausalGraph.Walk (CausalOrder G) x x n :=
  no_closed_causal_walk h (causalOrder_trans G) x n hn

/-- Intersecting a diamond with a finite vertex list gives a finite enumeration. -/
theorem finite_causal_diamond {V : Type} (r : V → V → Prop) (p q : V) (vertices : List V) :
    ∃ diamond : List V, diamond.Sublist vertices ∧
      ∀ x, x ∈ diamond ↔ x ∈ vertices ∧ causalDiamond r p q x := by
  classical
  let test := fun x => decide (causalDiamond r p q x)
  refine ⟨vertices.filter test, List.filter_sublist, ?_⟩
  intro x
  simp [test]

end QBD.Ch14
