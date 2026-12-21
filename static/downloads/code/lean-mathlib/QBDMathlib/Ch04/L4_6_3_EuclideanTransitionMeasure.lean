module

public import QBDMathlib.Ch04.Defs
public import Mathlib.Data.Fintype.Pi

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

noncomputable section

variable {I Ω X : Type*} [Fintype I] [Fintype Ω] [Fintype X]

/-- Independent local trials on a dependent product of finite outcome spaces. -/
def independentLaw [DecidableEq I] {O : I → Type*} [∀ i, Fintype (O i)]
    (localLaw : ∀ i, FiniteLaw (O i)) :
    FiniteLaw (∀ i, O i) := by
  classical
  exact ⟨fun ω => ∏ i, (localLaw i).weight (ω i),
    fun ω => Finset.prod_nonneg (fun i _ => (localLaw i).nonneg (ω i)),
    by rw [← Fintype.prod_sum]; simp only [(localLaw _).total, Finset.prod_const_one]⟩

theorem independent_event_mass {O : I → Type*} [∀ i, Fintype (O i)]
    [DecidableEq I] (localLaw : ∀ i, FiniteLaw (O i)) (allowed : ∀ i, O i → Prop)
    [∀ i, DecidablePred (allowed i)] :
    (∑ ω : ∀ i, O i, if ∀ i, allowed i (ω i) then (independentLaw localLaw).weight ω else 0) =
      ∏ i, ∑ o, if allowed i o then (localLaw i).weight o else 0 := by
  classical
  rw [Fintype.prod_sum]
  apply Finset.sum_congr rfl
  intro ω _
  by_cases all : ∀ i, allowed i (ω i)
  · simp [all, independentLaw]
  · obtain ⟨i, hi⟩ := not_forall.mp all
    have zero : (∏ j, if allowed j (ω j) then (localLaw j).weight (ω j) else 0) = 0 :=
      Finset.prod_eq_zero (Finset.mem_univ i) (by simp [hi])
    rw [ite_eq_right all, zero]

theorem pushforward_normalized [DecidableEq X] (realize : Ω → X) (law : FiniteLaw Ω) :
    ∑ x, pushWeight realize law.weight x = 1 := by
  unfold pushWeight
  rw [Finset.sum_comm]
  simpa using law.total

omit [Fintype X] in
theorem pushforward_nonnegative [DecidableEq X] (realize : Ω → X) (law : FiniteLaw Ω) (x : X) :
    0 ≤ pushWeight realize law.weight x :=
  Finset.sum_nonneg fun ω _ => by
    split
    · exact law.nonneg ω
    · exact le_rfl

theorem euclidean_action_additive [DecidableEq I] {O : I → Type*} [∀ i, Fintype (O i)]
    (localLaw : ∀ i, FiniteLaw (O i)) (ω : ∀ i, O i)
    (positive : ∀ i, 0 < (localLaw i).weight (ω i)) :
    -Real.log ((independentLaw localLaw).weight ω) =
      ∑ i, -Real.log ((localLaw i).weight (ω i)) := by
  change -Real.log (∏ i, (localLaw i).weight (ω i)) = _
  rw [Real.log_prod (fun i _ => (positive i).ne'), Finset.sum_neg_distrib]

omit [Fintype X] in
/-- A fiber has mass one exactly when every positive-weight outcome belongs to it. -/
theorem pushforward_eq_one_iff [DecidableEq X] (realize : Ω → X) (law : FiniteLaw Ω) (x : X) :
    pushWeight realize law.weight x = 1 ↔ ∀ ω, 0 < law.weight ω → realize ω = x := by
  let outside := fun ω => if realize ω = x then 0 else law.weight ω
  have nonneg (ω : Ω) : 0 ≤ outside ω := by
    dsimp [outside]
    split <;> first | exact le_rfl | exact law.nonneg ω
  have splitMass : pushWeight realize law.weight x + ∑ ω, outside ω = 1 := by
    unfold pushWeight
    rw [← Finset.sum_add_distrib, ← law.total]
    apply Finset.sum_congr rfl
    intro ω _
    by_cases h : realize ω = x <;> simp [outside, h]
  constructor
  · intro massOne ω positive
    by_contra notEqual
    have bound := Finset.single_le_sum (fun a _ => nonneg a) (Finset.mem_univ ω)
    rw [show outside ω = law.weight ω by simp [outside, notEqual]] at bound
    linarith
  · intro fixed
    have allZero (ω : Ω) : outside ω = 0 := by
      by_cases pos : 0 < law.weight ω
      · simp [outside, fixed ω pos]
      · simp [outside, (le_antisymm (le_of_not_gt pos) (law.nonneg ω))]
    simpa [allZero] using splitMass

end

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.independentLaw
#print axioms QBDMathlib.Ch04.pushforward_normalized
#print axioms QBDMathlib.Ch04.pushforward_nonnegative
#print axioms QBDMathlib.Ch04.euclidean_action_additive
#print axioms QBDMathlib.Ch04.pushforward_eq_one_iff
