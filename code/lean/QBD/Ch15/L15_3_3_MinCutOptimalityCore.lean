module

public import QBD.Ch15.Defs

@[expose] public section

namespace QBD.Ch15

/-- A walk records its edges as data, with its endpoints tracked in the type. -/
inductive CutWalk {V : Type u} (adj : V → V → Prop) : V → V → Type u
  | nil (v) : CutWalk adj v v
  | cons : adj u v → CutWalk adj v w → CutWalk adj u w

def CutWalk.pathEdges {adj : V → V → Prop} : CutWalk adj x y → List (V × V)
  | .nil _ => []
  | .cons (u := u) (v := v) _ tail => (u, v) :: tail.pathEdges

def CutEdge (S : V → Prop) (e : V × V) : Prop := S e.1 ∧ ¬ S e.2

theorem CutWalk.edge_adj {adj : V → V → Prop} (P : CutWalk adj x y)
    {e : V × V} (he : e ∈ P.pathEdges) : adj e.1 e.2 := by
  induction P with
  | nil => simp [pathEdges] at he
  | cons h _ ih =>
    rcases List.mem_cons.mp he with rfl | ht
    · exact h
    · exact ih ht

theorem CutWalk.first_crossing {adj : V → V → Prop} (P : CutWalk adj x y)
    (S : V → Prop) (hx : S x) (hy : ¬ S y) :
    ∃ e ∈ P.pathEdges, CutEdge S e := by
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
    (hd : ∀ i j, i ≠ j → ∀ e ∈ (P i).pathEdges, e ∉ (P j).pathEdges) :
    ∃ f : Fin k → V × V, (∀ i, f i ∈ (P i).pathEdges ∧ CutEdge S (f i)) ∧
      ∀ i j, f i = f j → i = j := by
  let f i := Classical.choose ((P i).first_crossing S (hs i) (ht i))
  have hf i := Classical.choose_spec ((P i).first_crossing S (hs i) (ht i))
  refine ⟨f, hf, ?_⟩
  intro i j hij
  apply Classical.byContradiction
  intro h
  have hj : f j ∈ (P j).pathEdges := (hf j).1
  exact hd i j h (f i) (hf i).1 (hij.symm ▸ hj)

end QBD.Ch15
