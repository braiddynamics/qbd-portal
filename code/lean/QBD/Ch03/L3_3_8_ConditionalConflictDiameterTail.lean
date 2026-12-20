module

public import QBD.Ch02.L2_7_4_BoundedReverseWitnessMisses

@[expose] public section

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

variable {N : Nat}

/-- Continue a walk while excluding every occurrence of the preceding vertex. -/
def walkExtensions (neighbors : Fin N → List (Fin N)) (previous current : Fin N) :
    Nat → List (List (Fin N))
  | 0 => [[current]]
  | steps + 1 => ((neighbors current).filter (· != previous)).flatMap fun next =>
      (walkExtensions neighbors current next steps).map (current :: ·)

/-- Enumerate walks of the given edge length, including the root in each walk. -/
def nonBacktrackingWalks (neighbors : Fin N → List (Fin N)) (root : Fin N) :
    Nat → List (List (Fin N))
  | 0 => [[root]]
  | steps + 1 => (neighbors root).flatMap fun next =>
      (walkExtensions neighbors root next steps).map (root :: ·)

private theorem walk_flatMap_bound {α β : Type} (xs : List α) (branch : α → List β)
    (width : Nat) (bounded : ∀ x ∈ xs, (branch x).length ≤ width) :
    (xs.flatMap branch).length ≤ xs.length * width := by
  induction xs with
  | nil => simp
  | cons x rest ih =>
    have head := bounded x (List.mem_cons_self ..)
    have tail := ih (fun y hy => bounded y (List.mem_cons_of_mem _ hy))
    simp only [List.flatMap_cons, List.length_append, List.length_cons, Nat.succ_mul]
    omega

/-- Reciprocity makes the preceding vertex occupy one slot in every subsequent neighbor list. -/
theorem bounded_degree_nonbacktracking_count {neighbors : Fin N → List (Fin N)} {degree : Nat}
    (bounded : ∀ v, (neighbors v).length ≤ degree)
    (reciprocal : ∀ {u v}, v ∈ neighbors u → u ∈ neighbors v)
    (root : Fin N) {steps : Nat} (positive : 1 ≤ steps) :
    (nonBacktrackingWalks neighbors root steps).length ≤ degree * (degree - 1) ^ (steps - 1) := by
  have extend (k : Nat) {previous current : Fin N} (present : previous ∈ neighbors current) :
      (walkExtensions neighbors previous current k).length ≤ (degree - 1) ^ k := by
    induction k generalizing previous current with
    | zero => simp [walkExtensions]
    | succ k ih =>
      have shrinks : ((neighbors current).filter (· != previous)).length < (neighbors current).length :=
        List.length_filter_lt_length_iff_exists.mpr ⟨previous, present, by simp⟩
      have width : ((neighbors current).filter (· != previous)).length ≤ degree - 1 := by
        have cap := bounded current
        omega
      refine Nat.le_trans (walk_flatMap_bound _ _ ((degree - 1) ^ k) ?_) ?_
      · intro next member
        rw [List.length_map]
        exact ih (reciprocal (List.mem_filter.mp member).1)
      · rw [Nat.pow_succ']
        exact Nat.mul_le_mul_right _ width
  cases steps with
  | zero => omega
  | succ k =>
    simp only [nonBacktrackingWalks, Nat.add_sub_cancel]
    refine Nat.le_trans (walk_flatMap_bound _ _ _ ?_) (Nat.mul_le_mul_right _ (bounded root))
    intro next member
    rw [List.length_map]
    exact extend k (reciprocal member)

end QBD.Ch03

#print axioms QBD.Ch03.diameter_forces_root_radius
#print axioms QBD.Ch03.conditional_conflict_diameter_tail
#print axioms QBD.Ch03.bounded_degree_nonbacktracking_count
