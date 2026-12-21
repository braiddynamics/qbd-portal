module

public import QBD.Ch15.Defs
public import QBD.Core.Walk

@[expose] public section

namespace QBD.Ch15

/-- A walk records its edges as data, with its endpoints tracked in the type. -/
abbrev CutWalk {V : Type u} (adj : V → V → Prop) (a b : V) := Walk ⟨adj⟩ a b

abbrev CutWalk.pathEdges {adj : V → V → Prop} {x y : V} (P : CutWalk adj x y) :
    List (V × V) := Walk.edges P

def CutEdge (S : V → Prop) (e : V × V) : Prop := S e.1 ∧ ¬ S e.2

theorem CutWalk.edge_adj {adj : V → V → Prop} (P : CutWalk adj x y)
    {e : V × V} (he : e ∈ CutWalk.pathEdges P) : adj e.1 e.2 :=
  Walk.edge_adj (G := ⟨adj⟩) P he

theorem CutWalk.first_crossing {adj : V → V → Prop} (P : CutWalk adj x y)
    (S : V → Prop) (hx : S x) (hy : ¬ S y) :
    ∃ e ∈ CutWalk.pathEdges P, CutEdge S e := by
  classical
  induction P with
  | nil => exact False.elim (hy hx)
  | @cons u v w edge tail ih =>
    by_cases hv : S v
    · obtain ⟨e, he, hcut⟩ := ih hv hy
      exact ⟨e, List.mem_cons_of_mem _ he, hcut⟩
    · exact ⟨(u, v), List.mem_cons_self, hx, hv⟩

theorem crossing_assignment {V : Type u} {adj : V → V → Prop} {k : Nat}
    (S : V → Prop) (start finish : Fin k → V)
    (P : ∀ i, CutWalk adj (start i) (finish i))
    (hs : ∀ i, S (start i)) (ht : ∀ i, ¬ S (finish i))
    (hd : ∀ i j, i ≠ j → ∀ e ∈ CutWalk.pathEdges (P i), e ∉ CutWalk.pathEdges (P j)) :
    ∃ f : Fin k → V × V, (∀ i, f i ∈ CutWalk.pathEdges (P i) ∧ CutEdge S (f i)) ∧
      ∀ i j, f i = f j → i = j := by
  let f i := Classical.choose (CutWalk.first_crossing (P i) S (hs i) (ht i))
  have hf i := Classical.choose_spec (CutWalk.first_crossing (P i) S (hs i) (ht i))
  refine ⟨f, hf, ?_⟩
  intro i j hij
  apply Classical.byContradiction
  intro h
  have hj : f j ∈ CutWalk.pathEdges (P j) := (hf j).1
  exact hd i j h (f i) (hf i).1 (hij.symm ▸ hj)

end QBD.Ch15
