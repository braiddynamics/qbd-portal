module

public import QBD.Ch06.Defs

@[expose] public section

namespace QBD.Ch06

/-- With marginal costs equal to consecutive odd multiples of the unit cost, the sum is quadratic. -/
def torsionQuanta (unitCost : Nat) : Nat → Nat
  | 0 => 0
  | k + 1 => torsionQuanta unitCost k + unitCost * (2 * k + 1)

theorem quadratic_scaling_of_torsion (unitCost k : Nat) :
    torsionQuanta unitCost k = unitCost * k ^ 2 := by
  induction k with
  | zero => simp [torsionQuanta]
  | succ k ih =>
    rw [torsionQuanta, ih, ← Nat.mul_add]
    congr 1
    simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
    omega

theorem torsion_quanta_eq_complexity (unitCost : Nat) (w : Int) :
    torsionQuanta unitCost w.natAbs = TorsionalComplexity unitCost w :=
  quadratic_scaling_of_torsion unitCost w.natAbs

/-- The monograph's zero-based linear marginal schedule starting at one half-twist. -/
def halfTwistStrain (base marginal : Nat) : Nat → Nat
  | 0 => base
  | k + 1 => halfTwistStrain base marginal k + marginal * (k + 1)

theorem half_twist_strain_exact (base marginal k : Nat) :
    2 * halfTwistStrain base marginal k = 2 * base + marginal * k * (k + 1) := by
  induction k with
  | zero => simp [halfTwistStrain]
  | succ k ih =>
    rw [halfTwistStrain, Nat.mul_add, ih]
    have h : marginal * (k + 1 + 1) = marginal * k + marginal + marginal := by
      simp [Nat.mul_add]
    rw [show marginal * (k + 1) * (k + 1 + 1) =
      (marginal * (k + 1 + 1)) * (k + 1) by ac_rfl, h]
    simp only [Nat.add_mul]
    omega

/-- Enumerate one interaction for each ordered pair of twist units, including self-interactions. -/
def orderedTwistInteractions (unitCost w : Nat) : List Nat :=
  (List.range w).flatMap fun _ => (List.range w).map fun _ => unitCost

theorem ordered_twist_interaction_cost (unitCost w : Nat) :
    (orderedTwistInteractions unitCost w).sum = unitCost * w ^ 2 := by
  have row (indices : List Nat) : (indices.map (fun _ => unitCost)).sum = indices.length * unitCost := by
    induction indices with
    | nil => simp
    | cons _ _ ih => simp [ih, Nat.add_mul, Nat.add_comm]
  have total (indices : List Nat) :
      (indices.flatMap (fun _ => (List.range w).map (fun _ => unitCost))).sum =
        indices.length * (w * unitCost) := by
    induction indices with
    | nil => simp
    | cons _ _ ih =>
      simp [List.sum_append, row, ih, Nat.add_mul, Nat.add_comm]
  rw [orderedTwistInteractions, total, List.length_range, Nat.pow_two]
  ac_rfl

/-- Each distinct unordered pair is listed once, with its smaller index first. -/
def distinctTwistPairs : Nat → List (Nat × Nat)
  | 0 => []
  | w + 1 => distinctTwistPairs w ++ (List.range w).map (fun i => (i, w))

theorem distinct_twist_pair_balance (w : Nat) :
    2 * (distinctTwistPairs w).length + w = w ^ 2 := by
  induction w with
  | zero => rfl
  | succ w ih =>
    simp only [distinctTwistPairs, List.length_append, List.length_map, List.length_range,
      Nat.mul_add, Nat.pow_two, Nat.add_mul, Nat.one_mul, Nat.mul_one] at ih ⊢
    omega

end QBD.Ch06

#print axioms QBD.Ch06.quadratic_scaling_of_torsion
#print axioms QBD.Ch06.torsion_quanta_eq_complexity
#print axioms QBD.Ch06.half_twist_strain_exact
#print axioms QBD.Ch06.ordered_twist_interaction_cost
#print axioms QBD.Ch06.distinct_twist_pair_balance
