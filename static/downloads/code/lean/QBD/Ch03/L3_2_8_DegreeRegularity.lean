module

public import QBD.Ch03.Defs

@[expose] public section

namespace QBD.Ch03

universe u

-- The squared deviations with the mean denominator cleared.
def clearedVariance {α : Type u} (J : List α) (k : α → Nat) : Int :=
  let S := (J.map k).sum
  (J.map (fun v => ((J.length : Int) * (k v : Int) - (S : Int)) ^ 2)).sum

-- A sum of nonnegative integers is nonnegative.
/-- The sum preserves nonnegativity for a finite list. -/
private theorem sum_nonneg {xs : List Int} (nonneg : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    exact Int.add_nonneg (nonneg x (List.mem_cons_self ..))
      (ih (fun y hy => nonneg y (List.mem_cons_of_mem _ hy)))

-- A nonnegative sum can vanish only if all its summands vanish.
/-- An entry of a nonnegative integer list with sum zero is itself zero. -/
private theorem eq_zero_of_mem_of_sum_zero {xs : List Int}
    (nonneg : ∀ x ∈ xs, 0 ≤ x) (total : xs.sum = 0) {x : Int} (hx : x ∈ xs) : x = 0 := by
  induction xs with
  | nil => exact (List.not_mem_nil hx).elim
  | cons y ys ih =>
    have hy := nonneg y (List.mem_cons_self ..)
    have ht (t : Int) (hm : t ∈ ys) := nonneg t (List.mem_cons_of_mem _ hm)
    have hs : 0 ≤ ys.sum := sum_nonneg ht
    simp only [List.sum_cons] at total
    rcases List.mem_cons.mp hx with rfl | hx
    · omega
    · exact ih ht (by omega) hx

-- Degree regularity from vanishing variance (§3.2.8).
/-- After multiplying the population variance by the cube of the nonzero
sample size, each squared deviation must vanish. Canceling the sample size
shows that every two listed degrees are equal. -/
theorem zero_variance_implies_constant {α : Type u} (J : List α) (k : α → Nat)
    (nonempty : 0 < J.length) (zero : clearedVariance J k = 0) :
    ∀ v ∈ J, ∀ w ∈ J, k v = k w := by
  let S := (J.map k).sum
  let dev := fun v => (J.length : Int) * (k v : Int) - (S : Int)
  have nonneg (x : Int) (hx : x ∈ J.map (fun v => dev v ^ 2)) : 0 ≤ x := by
    obtain ⟨v, _, rfl⟩ := List.mem_map.mp hx
    rw [Int.pow_succ, Int.pow_one]
    by_cases hv : 0 ≤ dev v
    · exact Int.mul_nonneg hv hv
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have centered (v : α) (hv : v ∈ J) : (J.length : Int) * (k v : Int) = (S : Int) := by
    have square := eq_zero_of_mem_of_sum_zero nonneg zero
      (List.mem_map.mpr ⟨v, hv, rfl⟩ : dev v ^ 2 ∈ J.map (fun v => dev v ^ 2))
    rw [Int.pow_succ, Int.pow_one] at square
    have hz : dev v = 0 := (Int.mul_eq_zero.mp square).elim id id
    exact Int.eq_of_sub_eq_zero hz
  intro v hv w hw
  exact Int.ofNat_inj.mp (Int.eq_of_mul_eq_mul_left (by omega)
    ((centered v hv).trans (centered w hw).symm))

theorem constant_implies_zero_variance {α : Type u} (J : List α) (k : α → Nat)
    (constant : ∀ v ∈ J, ∀ w ∈ J, k v = k w) : clearedVariance J k = 0 := by
  cases J with
  | nil => rfl
  | cons a rest =>
    let J := a :: rest
    have value (v : α) (hv : v ∈ J) : k v = k a :=
      constant v hv a (List.mem_cons_self ..)
    have mapped : J.map k = List.replicate J.length (k a) := by
      rw [← List.map_const]
      exact List.map_congr_left value
    have total : (J.map k).sum = J.length * k a := by rw [mapped, List.sum_replicate_nat]
    change clearedVariance J k = 0
    unfold clearedVariance
    dsimp only
    rw [total]
    have deviations : (J.map fun v =>
        ((J.length : Int) * (k v : Int) - ((J.length * k a : Nat) : Int)) ^ 2) =
        List.replicate J.length (0 : Int) := by
      rw [← List.map_const]
      apply List.map_congr_left
      intro v hv
      simp [value v hv, Int.natCast_mul]
    rw [deviations, List.sum_replicate_int, Int.mul_zero]

theorem zero_variance_iff_constant {α : Type u} (J : List α) (k : α → Nat)
    (nonempty : 0 < J.length) :
    clearedVariance J k = 0 ↔ ∀ v ∈ J, ∀ w ∈ J, k v = k w :=
  ⟨zero_variance_implies_constant J k nonempty, constant_implies_zero_variance J k⟩

theorem vacuum_internal_degree_regularity_iff {N : Nat} (G : VacuumTopology N) :
    let internal := (List.finRange N).filter (fun v => decide (0 < d_out G.E v))
    0 < internal.length →
      (clearedVariance internal (d_out G.E) = 0 ↔
        ∀ v ∈ internal, ∀ w ∈ internal, d_out G.E v = d_out G.E w) :=
  zero_variance_iff_constant _ _

end QBD.Ch03

#print axioms QBD.Ch03.zero_variance_implies_constant
#print axioms QBD.Ch03.constant_implies_zero_variance
#print axioms QBD.Ch03.zero_variance_iff_constant
#print axioms QBD.Ch03.vacuum_internal_degree_regularity_iff
