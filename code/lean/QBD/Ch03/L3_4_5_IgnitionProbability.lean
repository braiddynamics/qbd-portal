module

public import QBD.Ch03.Defs
public import Init.Data.Rat
public import Init.Grind.Ordered.Rat

@[expose] public section

namespace QBD.Ch03

inductive SeedDeletion where
  | none | returnEdge | rootLeg | secondLeg
  deriving DecidableEq

abbrev SeedOutcome := Bool × Bool × SeedDeletion

/-- The four independent Bernoulli combinations crossed with the four deletion outcomes. -/
def seedOutcomes : List SeedOutcome :=
  [false, true].flatMap fun a => [false, true].flatMap fun b =>
    [SeedDeletion.none, .returnEdge, .rootLeg, .secondLeg].map (fun d => (a,b,d))

def seedOutcomeWeight (p q : Rat) (r : SeedOutcome) : Rat :=
  (if r.1 then p else 1 - p) * (if r.2.1 then p else 1 - p) *
    (match r.2.2 with | .none => 1 - q | _ => q / 3)

def descendantSurvives (r : SeedOutcome) : Bool :=
  (r.1 || r.2.1) && decide (r.2.2 ≠ SeedDeletion.returnEdge)

def seedEventMass (p q : Rat) (event : SeedOutcome → Bool) : Rat :=
  ((seedOutcomes.filter event).map (seedOutcomeWeight p q)).sum

-- Number of surviving descendant triangles across each seeded realization.
def survivingDescendants (r : SeedOutcome) : Rat :=
  if r.2.2 = SeedDeletion.returnEdge then 0
  else (if r.1 then 1 else 0) + (if r.2.1 then 1 else 0)

-- Expected value of a rational statistic over the 16 seeded realizations.
def seedExpectedValue (p q : Rat) (stat : SeedOutcome → Rat) : Rat :=
  (seedOutcomes.map fun r => seedOutcomeWeight p q r * stat r).sum

theorem seed_outcome_count : seedOutcomes.length = 16 ∧ seedOutcomes.Nodup ∧ ∀ r, r ∈ seedOutcomes := by
  refine ⟨by decide, by decide, ?_⟩
  rintro ⟨a,b,d⟩
  cases a <;> cases b <;> cases d <;> decide

theorem seed_outcome_weight_nonnegative (p q : Rat) (pNonnegative : 0 ≤ p) (pBound : p ≤ 1)
    (qNonnegative : 0 ≤ q) (qBound : q ≤ 1) (r : SeedOutcome) : 0 ≤ seedOutcomeWeight p q r := by
  obtain ⟨a,b,d⟩ := r
  have noneNonnegative : 0 ≤ 1 - q := by grind
  have splitNonnegative : 0 ≤ q / 3 := by grind
  have omittedNonnegative : 0 ≤ 1 - p := by grind
  cases a <;> cases b <;> cases d <;> simp only [seedOutcomeWeight, ite_true] <;>
    exact Rat.mul_nonneg (Rat.mul_nonneg (by assumption) (by assumption)) (by assumption)

theorem seed_outcome_weights_normalize (p q : Rat) : seedEventMass p q (fun _ => true) = 1 := by
  simp [seedEventMass, seedOutcomes, seedOutcomeWeight, List.sum_cons]
  grind

/-- The local descendant event has exactly the independent-trial probability stated in §3.4.5. -/
theorem ignition_probability (p q : Rat) :
    seedEventMass p q descendantSurvives = (1 - (1 - p) ^ (2 : Nat)) * (1 - q / 3) := by
  simp [seedEventMass, seedOutcomes, seedOutcomeWeight, descendantSurvives, List.sum_cons, Rat.pow_succ]
  grind

theorem ignition_probability_positive (p q : Rat) (positive : 0 < p) (pBound : p ≤ 1) (qBound : q ≤ 1) :
    0 < seedEventMass p q descendantSurvives := by
  rw [ignition_probability]
  apply Rat.mul_pos
  · have remainder : 0 ≤ 1 - p := by grind
    have product := Rat.mul_nonneg (Rat.le_of_lt positive) remainder
    rw [Rat.pow_succ, Rat.pow_one]
    grind
  · grind

/-- The expected surviving descendant count is `2 p (1 - q / 3)` over the 16 realizations. -/
theorem expected_surviving_descendants (p q : Rat) :
    seedExpectedValue p q survivingDescendants = 2 * p * (1 - q / 3) := by
  simp [seedExpectedValue, seedOutcomes, seedOutcomeWeight, survivingDescendants, List.sum_cons]
  grind

end QBD.Ch03

#print axioms QBD.Ch03.seed_outcome_count
#print axioms QBD.Ch03.seed_outcome_weight_nonnegative
#print axioms QBD.Ch03.seed_outcome_weights_normalize
#print axioms QBD.Ch03.ignition_probability
#print axioms QBD.Ch03.ignition_probability_positive
#print axioms QBD.Ch03.expected_surviving_descendants
