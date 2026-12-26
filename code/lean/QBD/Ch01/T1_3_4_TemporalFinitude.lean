module

public import QBD.Ch01.L1_3_5_FiniteInformationSubstrate
public import QBD.Ch01.L1_3_6_BackwardAccumulation
public import QBD.Ch01.L1_3_7_FiniteStateRecurrence
public import QBD.Ch01.L1_3_8_SupertaskImpossibility
public import QBD.Ch01.L1_3_9_FiniteHistoryCapacity

@[expose] public section

namespace QBD.Ch01

-- The finite-capacity conclusions of Theorem 1.3.4 at a fixed state count.
structure TemporalFinitude (M : Nat) : Prop where
  histories : ∀ {h : Nat} (encode : Fin h → Fin M),
    (∀ ⦃i j⦄, encode i = encode j → i = j) → h ≤ M
  comb : ∀ {K : Nat} (encode : CombHistory K → Fin M),
    (∀ ⦃i j⦄, encode i = encode j → i = j) → K + 1 ≤ M ∧ K ≤ M - 1
  binary : ∀ {K : Nat} (tree : BinaryPrefixTree K) (encode : Fin (tree.levelSize K) → Fin M),
    (∀ ⦃i j⦄, encode i = encode j → i = j) → 2 ^ K ≤ M ∧ (1 ≤ M → K ≤ Nat.log2 M)

-- Theorem 1.3.4, assembled from finite capacity and the two branch counts.
/-- An injective present-state encoding bounds arbitrary histories, the comb depth, and the
    full continuing binary depth by their respective capacity inequalities. -/
theorem temporal_finitude (M : Nat) : TemporalFinitude M :=
  ⟨injective_history_capacity, comb_history_capacity, binary_history_capacity⟩

-- The zero-indexed action rule for the accumulating Grim Reaper schedule.
structure GrimReaperConsistency (acts : Nat → Bool) : Prop where
  none_forces_first : (∀ n, acts n = false) → acts 0 = true
  action_rules : ∀ n, acts n = true →
    (∀ m, n < m → acts m = false) ∧ ((∀ m, n + 1 < m → acts m = false) → acts (n + 1) = true)

-- No schedule satisfies the two action consistency conditions.
/-- Any action both forbids and forces the next indexed action. This makes all actions false,
    which in turn forces the first action. -/
theorem grim_reaper_unsatisfiable : ¬ ∃ acts : Nat → Bool, GrimReaperConsistency acts := by
  intro ⟨acts, consistent⟩
  have none (n : Nat) : acts n = false := by
    cases action : acts n with
    | false => rfl
    | true =>
      obtain ⟨earlierNone, successorMustAct⟩ := consistent.action_rules n action
      have forbidden := earlierNone (n + 1) (Nat.lt_succ_self n)
      have forced := successorMustAct (fun m earlier => earlierNone m (Nat.lt_trans (Nat.lt_succ_self n) earlier))
      rw [forbidden] at forced
      contradiction
  have forced := consistent.none_forces_first none
  rw [none 0] at forced
  contradiction

end QBD.Ch01

#print axioms QBD.Ch01.temporal_finitude
#print axioms QBD.Ch01.grim_reaper_unsatisfiable
