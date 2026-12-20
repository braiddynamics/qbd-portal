module

public import QBD.Ch05.Defs
public import QBD.Ch04.L4_6_6_ExactUnpumpedQuiescence

@[expose] public section

open QBD QBD.Ch01 QBD.Ch04

namespace QBD.Ch05

theorem absorbing_state_stationary {V : Type} (E A D : Edge V → Prop)
    (noAdd : ∀ e, ¬ A e) (noDelete : ∀ e, ¬ D e) :
    ∀ e, evolutionEdges E A D e ↔ E e := by
  intro e
  simp [evolutionEdges, noAdd e, noDelete e]

theorem scar_edges_immune_to_deletion {V : Type} {E D : Edge V → Prop}
    (grammar : LegalDeletionGrammar E D) {e : Edge V} (scar : IsScarEdge E e) :
    ¬ D e := fun deleted => scar.2 (grammar e deleted)

theorem frozen_deletion_grammar {N : Nat} (G : TimestampedGraph (Fin N))
    (outcome : FrozenTickOutcome G) : LegalDeletionGrammar G.edges (frozenDeletions G outcome) := by
  rintro e ⟨site, j, _, rfl⟩
  have cycle := site.property.1.2
  refine ⟨site.val.1, site.val.2.1, site.val.2.2, cycle.1.2.2.2.1, cycle.1.2.2.2.2,
    cycle.2, ?_⟩
  obtain ⟨j, bound⟩ := j
  match j with
  | 0 => exact Or.inl rfl
  | 1 => exact Or.inr (Or.inl rfl)
  | 2 => exact Or.inr (Or.inr rfl)
  | _ + 3 => omega

theorem acyclic_dag_deletion_empty {V : Type} {E D : Edge V → Prop}
    (grammar : LegalDeletionGrammar E D) (triangleFree : ∀ e, ¬ InAny3Cycle E e) :
    ∀ e, ¬ D e := fun e deleted => triangleFree e (grammar e deleted)

theorem acyclic_scheduler_monotonic_expansion {V : Type} {E A D : Edge V → Prop}
    (grammar : LegalDeletionGrammar E D) (triangleFree : ∀ e, ¬ InAny3Cycle E e) :
    ∀ e, E e → evolutionEdges E A D e :=
  fun e old => ⟨Or.inl old, acyclic_dag_deletion_empty grammar triangleFree e⟩

theorem scar_multi_tick_induction {V : Type} (E A D : Nat → Edge V → Prop)
    (step : ∀ t e, E (t + 1) e ↔ evolutionEdges (E t) (A t) (D t) e)
    (grammar : ∀ t, LegalDeletionGrammar (E t) (D t))
    {e : Edge V} (triangleFree : ∀ t, ¬ InAny3Cycle (E t) e) (old : E 0 e) :
    ∀ t, E t e := by
  intro t
  induction t with
  | zero => exact old
  | succ t ih =>
      exact (step t e).mpr ⟨Or.inl ih,
        scar_edges_immune_to_deletion (grammar t) ⟨ih, triangleFree t⟩⟩

private theorem length_filter_le_add {V : Type} (vertices : List V) (post old added : V → Bool)
    (covered : ∀ u, post u = true → old u = true ∨ added u = true) :
    (vertices.filter post).length ≤ (vertices.filter old).length + (vertices.filter added).length := by
  induction vertices with
  | nil => simp
  | cons u rest ih =>
    have hu := covered u
    cases hp : post u <;> cases ho : old u <;> cases ha : added u <;>
      simp [hp, ho, ha] at hu ⊢ <;> omega

theorem frozen_tick_degree_increment_bound {N : Nat} (G : TimestampedGraph (Fin N))
    (outcome : FrozenTickOutcome G) (v : Fin N) :
    letI := Classical.propDecidable
    let addedOut := ((List.finRange N).filter fun u =>
      decide (retainedAdditions (frozenAdditions G outcome) (v, u))).length
    let addedIn := ((List.finRange N).filter fun u =>
      decide (retainedAdditions (frozenAdditions G outcome) (u, v))).length
    d_tot (realizeFrozenTick G outcome).E v ≤ d_tot G.E v + addedOut + addedIn := by
  classical
  dsimp only
  have covered (e : Edge (Fin N)) : (realizeFrozenTick G outcome).E e = true →
      G.E e = true ∨ decide (retainedAdditions (frozenAdditions G outcome) e) = true := by
    intro present
    change decide (evolutionEdges G.edges (retainedAdditions (frozenAdditions G outcome))
      (frozenDeletions G outcome) e) = true at present
    simpa only [decide_eq_true_eq] using (of_decide_eq_true present).1
  have incoming := length_filter_le_add (List.finRange N) _ _ _ (fun u => covered (u, v))
  have outgoing := length_filter_le_add (List.finRange N) _ _ _ (fun u => covered (v, u))
  unfold d_tot d_in d_out inNeighbors outNeighbors
  omega

end QBD.Ch05

#print axioms QBD.Ch05.absorbing_state_stationary
#print axioms QBD.Ch05.scar_edges_immune_to_deletion
#print axioms QBD.Ch05.acyclic_dag_deletion_empty
#print axioms QBD.Ch05.acyclic_scheduler_monotonic_expansion
#print axioms QBD.Ch05.frozen_tick_degree_increment_bound
