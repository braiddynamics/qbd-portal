import QBD.Ch02.L2_7_4_BoundedReverseWitnessMisses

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

end QBD.Ch03

#print axioms QBD.Ch03.greedy_unit_operation_bound
#print axioms QBD.Ch03.scheduler_prefix_budget
#print axioms QBD.Ch03.scheduler_prefix_sum_bound
