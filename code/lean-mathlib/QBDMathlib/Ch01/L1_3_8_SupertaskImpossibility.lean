module

public import QBD.Ch01.Defs
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Tactic.Linarith

@[expose] public section

namespace QBDMathlib.Ch01

open QBD QBD.Ch01

/-- Ordered, nonoverlapping real intervals with a common minimum duration. -/
structure RealOrderedStepIntervals (A B τ : ℝ) (m : Nat) where
  start : Fin m → ℝ
  finish : Fin m → ℝ
  first : ∀ j, j.val = 0 → A ≤ start j
  last : ∀ j, j.val + 1 = m → finish j ≤ B
  order : ∀ i j, i.val + 1 = j.val → finish i ≤ start j
  duration : ∀ j, start j + τ ≤ finish j

theorem real_supertask_duration_sum {A B τ : ℝ} {m : Nat} (observation : A ≤ B)
    (steps : RealOrderedStepIntervals A B τ m) : (m : ℝ) * τ ≤ B - A := by
  have accumulated (j : Nat) (within : j < m) :
      A + ((j + 1 : Nat) : ℝ) * τ ≤ steps.finish ⟨j, within⟩ := by
    induction j with
    | zero =>
      have first := steps.first ⟨0, within⟩ rfl
      have duration := steps.duration ⟨0, within⟩
      simpa only [Nat.zero_add, Nat.cast_one, one_mul] using (add_le_add_left first τ).trans duration
    | succ j ih =>
      let previous : Fin m := ⟨j, Nat.lt_trans (Nat.lt_succ_self j) within⟩
      let current : Fin m := ⟨j + 1, within⟩
      have earlier := ih previous.isLt
      have gap := steps.order previous current rfl
      have duration := steps.duration current
      change A + ((j + 1 : Nat) : ℝ) * τ ≤ steps.finish previous at earlier
      change A + ((j + 1 + 1 : Nat) : ℝ) * τ ≤ steps.finish current
      push_cast at earlier ⊢
      linarith
  cases m with
  | zero => simpa using sub_nonneg.mpr observation
  | succ m =>
    have finish := steps.last ⟨m, Nat.lt_succ_self m⟩ rfl
    have total := accumulated m (Nat.lt_succ_self m)
    linarith

theorem real_supertask_step_bound {A B τ : ℝ} {m : Nat} (observation : A ≤ B)
    (positive : 0 < τ) (steps : RealOrderedStepIntervals A B τ m) :
    m ≤ Nat.floor ((B - A) / τ) :=
  Nat.le_floor ((le_div_iff₀ positive).2 (real_supertask_duration_sum observation steps))

theorem real_supertask_impossibility {A B τ : ℝ} (observation : A ≤ B) (positive : 0 < τ) :
    RealOrderedStepIntervals A B τ (Nat.floor ((B - A) / τ) + 1) → False :=
  fun steps => Nat.not_succ_le_self _ (real_supertask_step_bound observation positive steps)

theorem no_infinite_real_supertask {A B τ : ℝ} (positive : 0 < τ) :
    ¬ ∃ start finish : Nat → ℝ, A ≤ start 0 ∧
      (∀ n, start n + τ ≤ finish n) ∧ (∀ n, finish n ≤ start (n + 1)) ∧
      (∀ n, finish n ≤ B) := by
  rintro ⟨start, finish, first, duration, order, last⟩
  have observation : A ≤ B := by linarith [duration 0, last 0]
  obtain ⟨m, tooMany⟩ := exists_nat_gt ((B - A) / τ)
  let finiteSteps : RealOrderedStepIntervals A B τ m :=
    { start := fun j => start j.val
      finish := fun j => finish j.val
      first := fun j zero => by simpa only [zero] using first
      last := fun j _ => last j.val
      order := fun i j adjacent => by simpa only [← adjacent] using order i.val
      duration := fun j => duration j.val }
  exact (not_lt_of_ge ((le_div_iff₀ positive).2
    (real_supertask_duration_sum observation finiteSteps))) tooMany

theorem emergent_time_path_step_bound {V : Type*} {a b : V} {A B τ : ℝ}
    (G : TimestampedGraph V) (f : Nat → List Nat → ℝ) (p : DirectedPath G.toDiGraph a b)
    (duration : ∀ (n : Nat) hs, (n : ℝ) * τ ≤ f n hs) (positive : 0 < τ)
    (within : emergentPhysicalTime G f p ≤ B - A) :
    p.length ≤ Nat.floor ((B - A) / τ) :=
  Nat.le_floor ((le_div_iff₀ positive).2 ((duration p.length (p.edges.map G.H)).trans within))

end QBDMathlib.Ch01

#print axioms QBDMathlib.Ch01.real_supertask_duration_sum
#print axioms QBDMathlib.Ch01.real_supertask_step_bound
#print axioms QBDMathlib.Ch01.real_supertask_impossibility
#print axioms QBDMathlib.Ch01.no_infinite_real_supertask
#print axioms QBDMathlib.Ch01.emergent_time_path_step_bound
