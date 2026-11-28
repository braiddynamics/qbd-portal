import QBD.Ch02.L2_7_4_BoundedReverseWitnessMisses

namespace QBD.Ch03

def halfDiameter (m : Nat) := (m + 1) / 2

/-- The triangle inequality forces one of two diameter endpoints to reach the half-radius from the root. -/
theorem diameter_forces_root_radius {V : Type} (dist : V → V → Nat)
    (triangle : ∀ a b root, dist a b ≤ dist root a + dist root b)
    (root a b : V) {m : Nat} (diameter : m ≤ dist a b) :
    halfDiameter m ≤ dist root a ∨ halfDiameter m ≤ dist root b := by
  have bound := triangle a b root
  unfold halfDiameter
  omega

/-- The finite union estimate for path events covering a half-radius excursion. -/
theorem conditional_conflict_diameter_tail (degree m : Nat) (p mass : Rat) (positive : 0 ≤ p)
    (pathWeights : List Rat)
    (count : pathWeights.length ≤ degree * (degree - 1) ^ (halfDiameter m - 1))
    (conditional : ∀ w ∈ pathWeights, w ≤ p ^ halfDiameter m)
    (unionBound : mass ≤ pathWeights.sum) :
    mass ≤ ((degree * (degree - 1) ^ (halfDiameter m - 1) : Nat) : Rat) * p ^ halfDiameter m :=
  Rat.le_trans unionBound (Rat.le_trans (Ch02.list_mass_le pathWeights _ conditional)
    (Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.mpr count) (Rat.pow_nonneg positive)))

end QBD.Ch03

#print axioms QBD.Ch03.diameter_forces_root_radius
#print axioms QBD.Ch03.conditional_conflict_diameter_tail
