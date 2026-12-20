module

public import QBD.Ch01.Defs

@[expose] public section

namespace QBD.Ch01

universe u

variable {Ω : Type u}

-- Post-insertion re-evaluation with the pre-insertion maximum held fixed.
def Ψ (m₀ h : Nat) : Nat := 1 + max m₀ h

-- Repeated re-evaluation from the provisional height.
def reEvalHeight (m₀ : Nat) : Nat → Nat
  | 0 => m₀ + 1
  | j + 1 => Ψ m₀ (reEvalHeight m₀ j)

-- The fixed-point obstruction from the incoming-height bound.
/-- A self-loop's height is bounded by the incoming maximum and cannot equal its successor. -/
theorem no_stable_self_loop_timestamp (h m : Nat) : ¬ (h ≤ m ∧ h = 1 + m) := by
  intro ⟨bound, recurrence⟩
  rw [recurrence, Nat.add_comm 1 m] at bound
  exact Nat.not_lt_of_ge bound (Nat.lt_succ_self m)

-- A self-loop contributes its own timestamp to the incoming maximum.
/-- When the active pair `(v, v)` belongs to the snapshot, its recursive incoming-maximum
    timestamp equation has no solution at an attained maximum of that snapshot. -/
theorem no_stable_incoming_self_loop_timestamp {V : Type u}
    (active : V × V → Prop) (height : V × V → Nat) (v : V) (m : Nat)
    (loop : active (v, v))
    (maximum : AttainedHeightMaximum (fun e => active e ∧ e.2 = v) height m) :
    height (v, v) ≠ 1 + m := by
  intro recurrence
  exact no_stable_self_loop_timestamp (height (v, v)) m
    ⟨maximum.1 (v, v) ⟨loop, rfl⟩, recurrence⟩

-- At least one unit of increase on each re-evaluation.
/-- The post-insertion maximum includes the candidate height, so re-evaluation adds at least one. -/
theorem re_eval_strict_increase (m₀ h : Nat) : h + 1 ≤ Ψ m₀ h := by
  unfold Ψ
  rw [Nat.add_comm 1 (max m₀ h)]
  exact Nat.succ_le_succ (Nat.le_max_right m₀ h)

-- Re-evaluation grows by at least one even when expressed as a difference.
/-- Subtracting the current height from the new height leaves at least one unit of increase. -/
theorem re_eval_increment (m₀ h : Nat) : 1 ≤ Ψ m₀ h - h := by
  exact Nat.le_sub_of_add_le (by rw [Nat.add_comm]; exact re_eval_strict_increase m₀ h)

-- The post-insertion equation has no fixed point.
/-- For every pre-insertion maximum, no candidate satisfies `h = 1 + max m₀ h`. -/
theorem no_stable_post_insertion_timestamp (m₀ h : Nat) : Ψ m₀ h ≠ h := by
  exact Nat.ne_of_gt (re_eval_strict_increase m₀ h)

-- No finite timestamp solves the explicit post-insertion equation.
/-- For every pre-insertion maximum `m₀`, the equation `h = 1 + max m₀ h` has no solution. -/
theorem no_post_insertion_solution (m₀ : Nat) : ¬ ∃ h : Nat, h = 1 + max m₀ h := by
  intro ⟨h, equation⟩
  exact no_stable_post_insertion_timestamp m₀ h equation.symm

-- Exact re-evaluation height after any number of steps.
/-- Starting at `m₀ + 1`, the iterate stays above `m₀` and grows by exactly one per step. -/
theorem re_eval_iterate_formula (m₀ j : Nat) : reEvalHeight m₀ j = m₀ + j + 1 := by
  induction j with
  | zero => rfl
  | succ j ih =>
    have bound : m₀ ≤ m₀ + j + 1 := Nat.le_trans (Nat.le_add_right m₀ j) (Nat.le_succ _)
    rw [reEvalHeight, ih, Ψ, Nat.max_eq_right bound, Nat.add_comm 1]
    exact congrArg (· + 1) (Nat.add_assoc m₀ j 1)

/-- Strict heights obstruct a return to the same occurrence. -/
theorem dependency_irreflexive {D : Ω → Ω → Prop} {h : Ω → Nat}
    (strict : StrictCausalMonotonicity D h) (ω : Ω) : ¬ Reachable D ω ω :=
  strict.dag ω

/-- An active loop contributes its own height to the maximum used to re-create it. -/
theorem no_stable_self_loop_in_timestamped_graph {N : Nat}
    (G : TimestampedGraph (AbstractEvent N)) (v : AbstractEvent N)
    (present : G.E (v, v) = true) : G.H (v, v) ≠ newCreationHeight G v := by
  have bound : G.H (v, v) ≤ G.incomingMaximum v := (G.incomingMaximum_spec v).1 v present
  unfold newCreationHeight
  omega

theorem birth_rules_dependency_irreflexive {birth : Ω → Nat} {D : Ω → Ω → Prop}
    {h : Ω → Nat} (birthRules : CausalBirthRules birth D)
    (source : SourceMaximumHeight birth D h) : ∀ ω, ¬ Reachable D ω ω := by
  have admissible := source_max_is_admissible birthRules source
  exact dependency_irreflexive (fun _ _ dependency => admissible.2 _ _ dependency)

end QBD.Ch01

#print axioms QBD.Ch01.no_stable_incoming_self_loop_timestamp
#print axioms QBD.Ch01.no_post_insertion_solution
#print axioms QBD.Ch01.dependency_irreflexive
#print axioms QBD.Ch01.no_stable_self_loop_in_timestamped_graph
#print axioms QBD.Ch01.birth_rules_dependency_irreflexive
