module

public import QBD.Ch04.L4_1_4_TrajectoryMonotonicity
public import QBD.Ch03.L3_2_14_ExtensiveLeafBoundary
public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem spatial_subgraph_of_cumulative_history {V : Type}
    (E_seq H_seq A_seq D_seq : Nat → (Edge V → Prop))
    (h_init : ∀ e, H_seq 0 e ↔ E_seq 0 e)
    (h_hist : ∀ t e, H_seq (t + 1) e ↔ H_seq t e ∨ A_seq t e)
    (h_dyn : ∀ t e, E_seq (t + 1) e ↔ (E_seq t e ∨ A_seq t e) ∧ ¬ D_seq t e) :
    ∀ t e, E_seq t e → H_seq t e := by
  intro t
  induction t with
  | zero =>
    intro e he
    exact (h_init e).mpr he
  | succ n ih =>
    intro e he
    rw [h_dyn n e] at he
    rw [h_hist n e]
    cases he.1 with
    | inl he_prev => exact Or.inl (ih e he_prev)
    | inr he_add => exact Or.inr he_add

theorem deletion_preserves_cumulative_history {V : Type}
    (E_seq H_seq A_seq D_seq : Nat → (Edge V → Prop))
    (h_init : ∀ e, H_seq 0 e ↔ E_seq 0 e)
    (h_hist : ∀ t e, H_seq (t + 1) e ↔ H_seq t e ∨ A_seq t e)
    (h_dyn : ∀ t e, E_seq (t + 1) e ↔ (E_seq t e ∨ A_seq t e) ∧ ¬ D_seq t e)
    (t : Nat) (e : Edge V)
    (he_active : E_seq t e)
    (he_deleted : D_seq t e) :
    ¬ E_seq (t + 1) e ∧ H_seq (t + 1) e := by
  constructor
  · rw [h_dyn t e]
    intro ⟨_, h_not_D⟩
    exact h_not_D he_deleted
  · rw [h_hist t e]
    have h_in_H := spatial_subgraph_of_cumulative_history E_seq H_seq A_seq D_seq h_init h_hist h_dyn t e he_active
    exact Or.inl h_in_H

theorem lift_active_to_history {N : Nat} (G : CausalGraphSubstrate N) (valid : G.Valid)
    (e : CausalRelation G) : historySupport (fun w => w ∈ G.ledger) e.val :=
  ⟨G.activeOccurrence e, valid.2.2.1 e, rfl⟩

private theorem evolved_edge_present {N : Nat} (G : CausalGraphSubstrate N)
    (A D : Edge (Fin N) → Prop) (e : Edge (Fin N)) :
    (evolveSubstrate G A D).snapshot.edges e ↔
      evolutionEdges G.snapshot.edges (retainedAdditions A) D e := by
  classical
  let P := evolutionEdges G.snapshot.edges (retainedAdditions A) D e
  change @decide P (Classical.propDecidable P) = true ↔ P
  exact ⟨@of_decide_eq_true P (Classical.propDecidable P),
    @decide_eq_true P (Classical.propDecidable P)⟩

theorem evolveSubstrate_preserves_valid {N : Nat} (G : CausalGraphSubstrate N)
    (A D : Edge (Fin N) → Prop) (valid : G.Valid)
    (addLegal : IsLegalAdditionSet G.snapshot.edges A)
    (delLegal : IsLegalDeletionSet G.snapshot.edges D)
    (loopFree : ∀ u, ¬ A (u, u))
    (noReverse : ∀ u v, A (u, v) → ¬ G.snapshot.edges (v, u)) :
    (evolveSubstrate G A D).Valid := by
  classical
  let births := fun u v => CreationOccurrence.mk (u, v) (G.tick + 1)
    (newCreationHeight G.snapshot u)
  let group := fun u => (List.finRange N).filterMap fun v =>
    if retainedAdditions A (u, v) then some (births u v) else none
  let new := (List.finRange N).flatMap group
  let key := fun w : CreationOccurrence N => (w.edge, w.birth)
  have memGroup {u : Fin N} {w : CreationOccurrence N} (h : w ∈ group u) :
      ∃ v, w = births u v := by
    obtain ⟨v, _, hv⟩ := List.mem_filterMap.mp h
    split at hv
    · exact ⟨v, (Option.some.inj hv).symm⟩
    · contradiction
  have freshBirth {w : CreationOccurrence N} (h : w ∈ new) : w.birth = G.tick + 1 := by
    obtain ⟨u, _, hu⟩ := List.mem_flatMap.mp h
    obtain ⟨v, rfl⟩ := memGroup hu
    rfl
  have distinct : (new.map key).Nodup := by
    change (((List.finRange N).flatMap group).map key).Nodup
    rw [List.map_flatMap]
    apply VacuumTopology.nodup_grouped _ (fun x => x.1.1) (List.nodup_finRange N)
    · intro u
      simp only [group, List.map_filterMap]
      unfold List.Nodup
      rw [List.pairwise_filterMap]
      apply (List.nodup_finRange N).imp
      intro v v' different b hb b' hb' eq
      split at hb <;> split at hb' <;> simp_all [births, key]
      exact different (congrArg (fun k => k.1.2) (hb.trans hb'.symm))
    · intro u k hk
      obtain ⟨w, hw, rfl⟩ := List.mem_map.mp hk
      obtain ⟨v, rfl⟩ := memGroup hw
      rfl
  have freshPresent (e : Edge (Fin N)) (h : retainedAdditions A e) :
      (evolveSubstrate G A D).snapshot.edges e :=
    (evolved_edge_present G A D e).mpr
      ⟨Or.inr h, fun deleted => addLegal e h.1 (delLegal e deleted)⟩
  have present := evolved_edge_present G A D
  refine ⟨⟨?_, ?_⟩, ?_, ?_, ?_, ?_, ?_⟩
  · intro u
    apply Bool.eq_false_iff.mpr
    intro h
    rcases ((present _).mp h).1 with old | newEdge
    · exact Bool.eq_false_iff.mp (valid.1.1 u) old
    · exact loopFree u newEdge.1
  · intro u v h
    apply Bool.eq_false_iff.mpr
    intro opposite
    rcases ((present _).mp h).1 with old | newEdge <;>
      rcases ((present _).mp opposite).1 with old' | newEdge'
    · exact Bool.eq_false_iff.mp (valid.1.2 u v old) old'
    · exact noReverse v u newEdge'.1 old
    · exact noReverse u v newEdge.1 old'
    · exact newEdge.2 newEdge'.1
  · intro e absent
    have notPresent := Bool.eq_false_iff.mp absent
    have noBirth : ¬ retainedAdditions A e := fun h => notPresent (freshPresent e h)
    have noOld : ¬ (G.snapshot.edges e ∧ ¬ D e) :=
      fun h => notPresent ((present e).mpr ⟨Or.inl h.1, h.2⟩)
    change (evolutionOperator G.snapshot A D).H e = 0
    simp [evolutionOperator, noBirth, noOld]
  · rintro ⟨⟨u, v⟩, active⟩
    have state := (present (u, v)).mp active
    by_cases born : retainedAdditions A (u, v)
    · have occurs : births u v ∈ new := by
        apply List.mem_flatMap.mpr
        refine ⟨u, List.mem_finRange u, List.mem_filterMap.mpr ⟨v, List.mem_finRange v, ?_⟩⟩
        exact ite_eq_left born
      change (⟨(u, v), _, _⟩ : CreationOccurrence N) ∈ G.ledger ++ new
      simpa only [creationTimestamp, evolveSubstrate, evolutionOperator, ite_eq_left born, births] using
        (List.mem_append.mpr (Or.inr occurs) : births u v ∈ G.ledger ++ new)
    · have old := state.1.resolve_right born
      have preserved : G.snapshot.edges (u, v) ∧ ¬ D (u, v) := ⟨old, state.2⟩
      change (⟨(u, v), _, _⟩ : CreationOccurrence N) ∈ G.ledger ++ new
      simpa only [CausalGraphSubstrate.activeOccurrence, creationTimestamp, evolveSubstrate,
        evolutionOperator, ite_eq_right born, ite_eq_left preserved] using
        (List.mem_append.mpr (Or.inl (valid.2.2.1 ⟨(u, v), old⟩)) :
          G.activeOccurrence ⟨(u, v), old⟩ ∈ G.ledger ++ new)
  · change ((G.ledger ++ new).map key).Nodup
    rw [List.map_append, List.nodup_append]
    refine ⟨valid.2.2.2.1, distinct, ?_⟩
    intro k hk k' hk' eq
    obtain ⟨w, hw, rfl⟩ := List.mem_map.mp hk
    obtain ⟨w', hw', rfl⟩ := List.mem_map.mp hk'
    have old := valid.2.2.2.2.1 w hw
    have fresh := freshBirth hw'
    have same := congrArg Prod.snd eq
    change w.birth = w'.birth at same
    rw [same, fresh] at old
    exact Nat.not_succ_le_self _ old
  · intro w hw
    change w ∈ G.ledger ++ new at hw
    change w.birth ≤ G.tick + 1
    rcases List.mem_append.mp hw with old | fresh
    · exact Nat.le_succ_of_le (valid.2.2.2.2.1 w old)
    · exact Nat.le_of_eq (freshBirth fresh)
  · intro w hw atZero
    change w ∈ G.ledger ++ new at hw
    rcases List.mem_append.mp hw with old | fresh
    · exact valid.2.2.2.2.2 w old atZero
    · rw [freshBirth fresh] at atZero
      exact False.elim (Nat.succ_ne_zero _ atZero)

theorem evolveSubstrate_active_in_history {N : Nat} (G : CausalGraphSubstrate N)
    (A D : Edge (Fin N) → Prop) (valid : (evolveSubstrate G A D).Valid)
    (e : Edge (Fin N)) (active : (evolveSubstrate G A D).snapshot.edges e) :
    historySupport (· ∈ (evolveSubstrate G A D).ledger) e :=
  lift_active_to_history _ valid ⟨e, active⟩

theorem evolveSubstrate_deletion_retains_history {N : Nat} (G : CausalGraphSubstrate N)
    (A D : Edge (Fin N) → Prop) (valid : G.Valid)
    (e : Edge (Fin N)) (active : G.snapshot.edges e) (deleted : D e) :
    ¬ (evolveSubstrate G A D).snapshot.edges e ∧
      G.activeOccurrence ⟨e, active⟩ ∈ (evolveSubstrate G A D).ledger :=
  ⟨fun h => ((evolved_edge_present G A D e).mp h).2 deleted,
    evolveSubstrate_ledger_monotone G A D _ (valid.2.2.1 ⟨e, active⟩)⟩

end QBD.Ch04

#print axioms QBD.Ch04.deletion_preserves_cumulative_history
#print axioms QBD.Ch04.lift_active_to_history
#print axioms QBD.Ch04.evolveSubstrate_preserves_valid
#print axioms QBD.Ch04.evolveSubstrate_active_in_history
#print axioms QBD.Ch04.evolveSubstrate_deletion_retains_history
