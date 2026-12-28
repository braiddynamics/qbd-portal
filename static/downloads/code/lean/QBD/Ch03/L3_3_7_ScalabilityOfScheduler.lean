module

public import QBD.Ch02.L2_7_4_BoundedReverseWitnessMisses

@[expose] public section

namespace QBD.Ch03

/-- Full rounds spend one unit of work per processor. Each remaining round spends a unit of span. -/
theorem greedy_unit_operation_bound {P work span full shortRounds : Nat} (processors : 0 < P)
    (workUsed : P * full ≤ work) (spanUsed : shortRounds ≤ span) :
    full + shortRounds ≤ work / P + span :=
  Nat.add_le_add ((Nat.le_div_iff_mul_le processors).mpr (by rwa [Nat.mul_comm])) spanUsed

/-- The expected number of visited prefixes is uniformly bounded over finite horizons. -/
theorem scheduler_prefix_budget (p : Rat) (positive : 0 ≤ p) (subcritical : 2 * p < 1)
    (terms : Nat) (mass : Nat → Rat)
    (perLength : ∀ j, j < terms → mass j ≤ (3 * p) * (2 * p) ^ j) :
    1 + Ch02.rationalPrefixSum mass terms ≤ 1 + (3 * p) * (1 / (1 - 2 * p)) := by
  have qNonnegative : 0 ≤ 2 * p := Rat.mul_nonneg (by decide) positive
  have tail := Ch02.finite_geometric_tail (2 * p) qNonnegative subcritical 0 terms
  simp only [Nat.zero_add, Rat.pow_zero] at tail
  have weighted := Rat.mul_le_mul_of_nonneg_left tail (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 3) positive)
  have counted := Ch02.rational_sum_mono perLength
  rw [Ch02.rational_sum_mul] at counted
  exact Rat.add_le_add_left.mpr (Rat.le_trans counted weighted)

/-- Matching the §3.3.7.1 indexing from length 1 (`j = 0`): summing `3 * (2*p)^j` is bounded by `3 / (1 - 2*p)`. -/
theorem scheduler_prefix_sum_bound (p : Rat) (positive : 0 ≤ p) (subcritical : 2 * p < 1)
    (terms : Nat) (mass : Nat → Rat)
    (perLength : ∀ j, j < terms → mass j ≤ 3 * (2 * p) ^ j) :
    Ch02.rationalPrefixSum mass terms ≤ 3 * (1 / (1 - 2 * p)) := by
  have qNonnegative : 0 ≤ 2 * p := Rat.mul_nonneg (by decide) positive
  have tail := Ch02.finite_geometric_tail (2 * p) qNonnegative subcritical 0 terms
  simp only [Nat.zero_add, Rat.pow_zero] at tail
  have weighted := Rat.mul_le_mul_of_nonneg_left tail (by decide : (0 : Rat) ≤ 3)
  have counted := Ch02.rational_sum_mono perLength
  rw [Ch02.rational_sum_mul] at counted
  exact Rat.le_trans counted weighted

/-- Round occupancies of a unit-operation schedule on `P` processors. -/
structure GreedySchedule (P : Nat) where
  rounds : List Nat
  bounded : ∀ r ∈ rounds, r ≤ P

def GreedySchedule.totalWork {P : Nat} (sched : GreedySchedule P) : Nat := sched.rounds.sum

def GreedySchedule.fullRounds {P : Nat} (sched : GreedySchedule P) : Nat :=
  (sched.rounds.filter (· == P)).length

def GreedySchedule.shortRounds {P : Nat} (sched : GreedySchedule P) : Nat :=
  (sched.rounds.filter (fun r => decide (r < P))).length

theorem greedy_schedule_work_bound {P : Nat} (sched : GreedySchedule P) :
    P * sched.fullRounds ≤ sched.totalWork := by
  unfold GreedySchedule.fullRounds GreedySchedule.totalWork
  generalize sched.rounds = rounds
  induction rounds with
  | nil => simp
  | cons r rs ih =>
    by_cases full : r = P
    · subst r
      simp [Nat.mul_add]
      omega
    · simpa [full] using Nat.le_trans ih (Nat.le_add_left rs.sum r)

theorem greedy_schedule_round_partition {P : Nat} (sched : GreedySchedule P) :
    sched.rounds.length = sched.fullRounds + sched.shortRounds := by
  unfold GreedySchedule.fullRounds GreedySchedule.shortRounds
  have partition (rs : List Nat) (bounded : ∀ r ∈ rs, r ≤ P) :
      rs.length = (rs.filter (· == P)).length + (rs.filter (fun r => decide (r < P))).length := by
    induction rs with
    | nil => simp
    | cons r rs ih =>
      have tail := ih (fun x hx => bounded x (List.mem_cons_of_mem _ hx))
      have le := bounded r (List.mem_cons_self ..)
      rcases Nat.lt_or_eq_of_le le with lt | rfl
      · simp [Nat.ne_of_lt lt, lt]
        omega
      · simp
        omega
  exact partition sched.rounds sched.bounded

theorem greedy_schedule_makespan_bound {P : Nat} (sched : GreedySchedule P) (processors : 0 < P) :
    sched.rounds.length ≤ sched.totalWork / P + sched.shortRounds := by
  rw [greedy_schedule_round_partition sched]
  exact greedy_unit_operation_bound processors (greedy_schedule_work_bound sched) (Nat.le_refl _)

/-- A greedy schedule of `W` unit tasks on `P` processors respecting a dependency DAG
of span `D` (every task has a DAG level strictly below `D`). -/
structure GreedyDagSchedule (P W D : Nat) where
  rounds : Nat
  dep : Fin W → Fin W → Prop
  level : Fin W → Nat
  level_lt : ∀ v, level v < D
  dep_level : ∀ u v, dep u v → level u + 1 ≤ level v
  execRound : Fin W → Nat
  exec_lt : ∀ v, execRound v < rounds
  dep_order : ∀ u v, dep u v → execRound u < execRound v
  round_nonempty : ∀ t, t < rounds → ∃ v, execRound v = t
  round_cap : ∀ t, ((List.finRange W).filter (fun v => execRound v == t)).length ≤ P
  greedy : ∀ t, t < rounds →
    ((List.finRange W).filter (fun v => execRound v == t)).length < P →
    ∀ v, t ≤ execRound v → (∀ u, dep u v → execRound u < t) → execRound v = t

def GreedyDagSchedule.roundWork {P W D : Nat} (S : GreedyDagSchedule P W D) (t : Nat) : Nat :=
  ((List.finRange W).filter (fun v => S.execRound v == t)).length

def GreedyDagSchedule.toSchedule {P W D : Nat} (S : GreedyDagSchedule P W D) : GreedySchedule P where
  rounds := (List.range S.rounds).map S.roundWork
  bounded := by
    intro r hr
    rcases List.mem_map.mp hr with ⟨t, _, rfl⟩
    exact S.round_cap t

private theorem sum_filter_eq_length {α : Type} (xs : List α) (f : α → Nat) (R : Nat)
    (hf : ∀ x ∈ xs, f x < R) :
    ((List.range R).map (fun t => (xs.filter (fun x => f x == t)).length)).sum = xs.length := by
  induction xs with
  | nil =>
    have zero_sum : ∀ k, ((List.range k).map (fun _ => (0 : Nat))).sum = 0 := by
      intro k
      induction k with
      | zero => rfl
      | succ k ihk => rw [List.range_succ, List.map_append, List.sum_append, ihk]; rfl
    simpa only [List.filter_nil, List.length_nil] using zero_sum R
  | cons x xs ih =>
    have hxs := ih (fun y hy => hf y (List.mem_cons_of_mem _ hy))
    have hx : f x < R := hf x (List.mem_cons_self ..)
    have step : ∀ k, ((List.range k).map (fun t =>
        ((x :: xs).filter (fun y => f y == t)).length)).sum =
      ((List.range k).map (fun t => (xs.filter (fun y => f y == t)).length)).sum +
        if f x < k then 1 else 0 := by
      intro k
      induction k with
      | zero => simp
      | succ k ihk =>
        rw [List.range_succ, List.map_append, List.sum_append, List.map_append, List.sum_append, ihk]
        simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.add_zero]
        by_cases hfk : f x = k
        · subst hfk
          have hcons : ((x :: xs).filter (fun y => f y == f x)).length =
              (xs.filter (fun y => f y == f x)).length + 1 := by
            simp
          rw [hcons]
          have hlt : ¬ f x < f x := Nat.lt_irrefl _
          have hlt' : f x < f x + 1 := Nat.lt_succ_self _
          simp only [hlt, hlt', ite_true, ite_false]
          omega
        · have hcons : ((x :: xs).filter (fun y => f y == k)).length =
              (xs.filter (fun y => f y == k)).length := by
            simp [beq_false_of_ne hfk]
          rw [hcons]
          have hiff : (f x < k + 1) ↔ (f x < k) := by omega
          simp only [hiff]
          omega
    simp [step R, hx, hxs]

theorem GreedyDagSchedule.totalWork_eq {P W D : Nat} (S : GreedyDagSchedule P W D) :
    S.toSchedule.totalWork = W := by
  unfold GreedySchedule.totalWork GreedyDagSchedule.toSchedule GreedyDagSchedule.roundWork
  rw [sum_filter_eq_length (List.finRange W) S.execRound S.rounds (fun v _ => S.exec_lt v),
    List.length_finRange]

/-- After `k` short rounds among `0, ..., t - 1`, every still-remaining task has DAG level
at least `k`. -/
private theorem remaining_level_ge_short_prefix {P W D : Nat} (S : GreedyDagSchedule P W D) :
    ∀ t, t ≤ S.rounds →
      ∀ v, t ≤ S.execRound v →
        (((List.range t).map S.roundWork).filter (fun r => decide (r < P))).length ≤ S.level v := by
  intro t ht
  induction t with
  | zero =>
    intro v _
    exact Nat.zero_le _
  | succ t ih =>
    have ht_lt : t < S.rounds := Nat.lt_of_succ_le ht
    have ih' := ih (Nat.le_of_lt ht_lt)
    rw [List.range_succ, List.map_append, List.filter_append, List.length_append]
    simp only [List.map_cons, List.map_nil, List.filter_cons, List.filter_nil]
    by_cases hshort : S.roundWork t < P
    · simp only [decide_eq_true hshort, ite_true, List.length_cons, List.length_nil]
      intro v hv
      have hge := ih' v (Nat.le_of_lt hv)
      rcases Nat.lt_or_eq_of_le hge with hlt | heq
      · exact hlt
      · exfalso
        have hready : ∀ u, S.dep u v → S.execRound u < t := by
          intro u huv
          rcases Nat.lt_or_ge (S.execRound u) t with hlt_u | hrem
          · exact hlt_u
          · have hu := ih' u hrem
            have hdep := S.dep_level u v huv
            omega
        have hexec := S.greedy t ht_lt hshort v (Nat.le_of_lt hv) hready
        omega
    · simp only [decide_eq_false hshort, Bool.false_eq_true, ite_false, List.length_nil,
        Nat.add_zero]
      intro v hv
      exact ih' v (Nat.le_of_lt hv)

/-- Every short round advances the minimum remaining DAG level, so at most `D` short rounds occur. -/
theorem greedy_dag_shortRounds_le_span {P W D : Nat} (S : GreedyDagSchedule P W D) :
    S.toSchedule.shortRounds ≤ D := by
  unfold GreedySchedule.shortRounds GreedyDagSchedule.toSchedule
  dsimp only
  have aux : ∀ t, t ≤ S.rounds →
      (((List.range t).map S.roundWork).filter (fun r => decide (r < P))).length ≤ D := by
    intro t ht
    induction t with
    | zero => exact Nat.zero_le _
    | succ t ih =>
      have ht_lt : t < S.rounds := Nat.lt_of_succ_le ht
      rw [List.range_succ, List.map_append, List.filter_append, List.length_append]
      simp only [List.map_cons, List.map_nil, List.filter_cons, List.filter_nil]
      by_cases hshort : S.roundWork t < P
      · simp only [decide_eq_true hshort, ite_true, List.length_cons, List.length_nil]
        obtain ⟨v, hv⟩ := S.round_nonempty t ht_lt
        have hge := remaining_level_ge_short_prefix S t (Nat.le_of_lt ht_lt) v
          (Nat.le_of_eq hv.symm)
        have hlt := S.level_lt v
        omega
      · simp only [decide_eq_false hshort, Bool.false_eq_true, ite_false, List.length_nil,
          Nat.add_zero]
        exact ih (Nat.le_of_lt ht_lt)
  exact aux S.rounds (Nat.le_refl _)

/-- Brent's greedy makespan bound on a dependency DAG of work `W` and span `D`: `T ≤ W / P + D`. -/
theorem greedy_dag_makespan_bound {P W D : Nat} (S : GreedyDagSchedule P W D)
    (processors : 0 < P) :
    S.rounds ≤ W / P + D := by
  have hlen : S.toSchedule.rounds.length = S.rounds := by
    simp [GreedyDagSchedule.toSchedule]
  have h1 := greedy_schedule_makespan_bound S.toSchedule processors
  rw [hlen, S.totalWork_eq] at h1
  exact Nat.le_trans h1 (Nat.add_le_add_left (greedy_dag_shortRounds_le_span S) _)

end QBD.Ch03

#print axioms QBD.Ch03.greedy_unit_operation_bound
#print axioms QBD.Ch03.scheduler_prefix_sum_bound
#print axioms QBD.Ch03.greedy_schedule_work_bound
#print axioms QBD.Ch03.greedy_schedule_round_partition
#print axioms QBD.Ch03.greedy_schedule_makespan_bound
#print axioms QBD.Ch03.greedy_dag_shortRounds_le_span
#print axioms QBD.Ch03.greedy_dag_makespan_bound
