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

end QBD.Ch03

#print axioms QBD.Ch03.greedy_unit_operation_bound
#print axioms QBD.Ch03.scheduler_prefix_sum_bound
#print axioms QBD.Ch03.greedy_schedule_work_bound
#print axioms QBD.Ch03.greedy_schedule_round_partition
#print axioms QBD.Ch03.greedy_schedule_makespan_bound
