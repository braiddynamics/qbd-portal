module

public import QBD.Ch01.Defs

@[expose] public section

namespace QBD.Ch01

-- Ordered, nonoverlapping intervals with a common minimum duration.
structure OrderedStepIntervals (A B τ m : Nat) where
  start : Fin m → Nat
  finish : Fin m → Nat
  first : ∀ j, j.val = 0 → A ≤ start j
  last : ∀ j, j.val + 1 = m → finish j ≤ B
  order : ∀ i j, i.val + 1 = j.val → finish i ≤ start j
  duration : ∀ j, start j + τ ≤ finish j

-- All step durations fit within the available physical duration.
/-- Each interval end is at least the observation start plus the accumulated duration floors.
    Applying the end bound at the last interval gives the result, with zero steps vacuous. -/
theorem supertask_duration_sum {A B τ m : Nat} (_observation : A ≤ B)
    (steps : OrderedStepIntervals A B τ m) : m * τ ≤ B - A := by
  have accumulated : ∀ (j : Nat) (inRange : j < m), A + (j + 1) * τ ≤ steps.finish ⟨j, inRange⟩ := by
    intro j
    induction j with
    | zero =>
      intro inRange
      have first := steps.first ⟨0, inRange⟩ rfl
      have duration := steps.duration ⟨0, inRange⟩
      rw [Nat.one_mul]
      omega
    | succ j ih =>
      intro inRange
      let previous : Fin m := ⟨j, Nat.lt_trans (Nat.lt_succ_self j) inRange⟩
      let current : Fin m := ⟨j + 1, inRange⟩
      have earlier := ih previous.isLt
      have gap := steps.order previous current rfl
      have duration := steps.duration current
      change A + (j + 1) * τ ≤ steps.finish previous at earlier
      change A + (j + 1 + 1) * τ ≤ steps.finish current
      rw [Nat.succ_mul]
      omega
  cases m with
  | zero => simp
  | succ m =>
    have finish := steps.last ⟨m, Nat.lt_succ_self m⟩ rfl
    have total := accumulated m (Nat.lt_succ_self m)
    omega

-- A positive minimum duration bounds the number of sequential steps.
/-- Natural division takes the floor of the available duration divided by the minimum. -/
theorem supertask_step_bound {A B τ m : Nat} (observation : A ≤ B) (positive : 0 < τ)
    (steps : OrderedStepIntervals A B τ m) : m ≤ (B - A) / τ :=
  (Nat.le_div_iff_mul_le positive).2 (supertask_duration_sum observation steps)

-- One more than the finite step bound cannot fit.
/-- A family with `floor ((B - A) / τ) + 1` steps would violate the duration bound. -/
theorem supertask_impossibility {A B τ : Nat} (observation : A ≤ B) (positive : 0 < τ) :
    OrderedStepIntervals A B τ ((B - A) / τ + 1) → False := by
  intro steps
  exact (Nat.not_succ_le_self _) (supertask_step_bound observation positive steps)

end QBD.Ch01

#print axioms QBD.Ch01.supertask_step_bound
#print axioms QBD.Ch01.supertask_impossibility
