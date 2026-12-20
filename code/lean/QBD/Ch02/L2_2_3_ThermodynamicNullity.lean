module

public import QBD.Ch02.Defs

@[expose] public section

namespace QBD.Ch02

universe u

/-- Adding a self-edge leaves every selected simple directed path unchanged. -/
theorem self_loop_simple_path_equivalence {V : Type u} (E : Edge V → Prop) (x a b : V)
    (path : List (Edge V)) (simple : IsSimple a path) :
    DirectedEdgePath (fun e => E e ∨ e = (x, x)) a b path ↔ DirectedEdgePath E a b path := by
  induction path generalizing a with
  | nil => rfl
  | cons e rest ih =>
    have separated := (List.nodup_cons.mp simple).1
    have tailSimple : IsSimple e.2 rest := (List.nodup_cons.mp simple).2
    constructor
    · rintro ⟨present | loop, source, tail⟩
      · exact ⟨present, source, (ih _ tailSimple).mp tail⟩
      · subst e
        exact False.elim (separated (by simp [← source]))
    · exact fun ⟨present, source, tail⟩ => ⟨Or.inl present, source, (ih _ tailSimple).mpr tail⟩

/-- Equal path families give equal counts in any finite catalog, including the empty family. -/
theorem self_loop_selected_path_count {V : Type u} (E : Edge V → Prop) (x a b : V)
    (catalog : List (List (Edge V))) (select : List (Edge V) → Prop)
    [DecidablePred E] [DecidablePred select] [DecidableEq V] :
    (catalog.filter (fun p => decide (select p ∧ IsSimple a p ∧
      DirectedEdgePath (fun e => E e ∨ e = (x, x)) a b p))).length =
    (catalog.filter (fun p => decide (select p ∧ IsSimple a p ∧ DirectedEdgePath E a b p))).length := by
  unfold IsSimple
  congr 1
  apply List.filter_congr
  intro path _
  apply Bool.eq_iff_iff.mpr
  simp only [decide_eq_true_eq]
  exact ⟨fun ⟨h, simple, directed⟩ =>
    ⟨h, simple, (self_loop_simple_path_equivalence E x a b path simple).mp directed⟩,
    fun ⟨h, simple, directed⟩ =>
    ⟨h, simple, (self_loop_simple_path_equivalence E x a b path simple).mpr directed⟩⟩

end QBD.Ch02

#print axioms QBD.Ch02.self_loop_simple_path_equivalence
#print axioms QBD.Ch02.self_loop_selected_path_count
