module
public import QBDMathlib.Ch17.Defs
@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch17

theorem heterotic_level_matching (α m NL P2 NR aR : ℝ)
    (hL : -α*m/4 + NL + P2/2 - 1 = 0)
    (hR : -α*m/4 + NR - aR = 0) :
    α*m/4 = NL + P2/2 - 1 ∧ NL + P2/2 - 1 = NR - aR := by
  constructor <;> linarith

theorem parity_projection {V : Type*} [AddCommGroup V] [Module ℝ V] (P : Module.End ℝ V)
    (hP : P * P = 1) :
    ((1/2 : ℝ) • (1 - P)) * ((1/2 : ℝ) • (1 - P)) = (1/2 : ℝ) • (1 - P) := by
  rw [smul_mul_assoc, mul_smul_comm, smul_smul]
  have h : (1 - P) * (1 - P) = (2 : ℝ) • (1 - P) := by
    rw [sub_mul, mul_sub, mul_sub, one_mul, one_mul, mul_one, hP, two_smul]
    abel
  rw [h, smul_smul]
  norm_num

theorem ns_retained_level (fermionModes : List ℕ) (bosonicLevel : ℝ)
    (hb : 0 ≤ bosonicLevel) (hodd : fermionModes.length % 2 = 1) :
    0 ≤ bosonicLevel + (fermionModes.map (fun k : ℕ => (k : ℝ) + 1/2)).sum - 1/2 := by
  cases fermionModes with
  | nil => simp at hodd
  | cons k ks =>
    have hn (xs : List ℕ) : 0 ≤ (xs.map (fun j : ℕ => (j : ℝ) + 1/2)).sum := by
      induction xs with
      | nil => simp
      | cons x xs ih =>
        simp only [List.map_cons, List.sum_cons]
        linarith [Nat.cast_nonneg (α := ℝ) x]
    simp only [List.map_cons, List.sum_cons]
    linarith [Nat.cast_nonneg (α := ℝ) k, hn ks]

theorem projected_mass_nonnegative (α m NR aR : ℝ) (hα : 0 < α)
    (hlevel : 0 ≤ NR - aR) (hm : α * m / 4 = NR - aR) : 0 ≤ m := by
  have h : 0 ≤ α * m := by linarith
  exact nonneg_of_mul_nonneg_right h hα

theorem ns_projected_mass_nonnegative (α m bosonicLevel : ℝ) (fermionModes : List ℕ)
    (hα : 0 < α) (hb : 0 ≤ bosonicLevel) (hodd : fermionModes.length % 2 = 1)
    (hm : α*m/4 = bosonicLevel + (fermionModes.map (fun j : ℕ => (j : ℝ) + 1/2)).sum - 1/2) :
    0 ≤ m :=
  projected_mass_nonnegative α m _ (1/2) hα (ns_retained_level fermionModes bosonicLevel hb hodd) hm

theorem ramond_projected_mass_nonnegative (α m level : ℝ) (hα : 0 < α)
    (hl : 0 ≤ level) (hm : α*m/4 = level) : 0 ≤ m :=
  projected_mass_nonnegative α m level 0 hα (by simpa) (by simpa)

theorem massless_left_levels (NL halfP2 : ℕ) :
    (NL : ℝ) + halfP2 - 1 = 0 ↔
      (NL = 1 ∧ halfP2 = 0) ∨ (NL = 0 ∧ halfP2 = 1) := by
  rw [sub_eq_zero, ← Nat.cast_add, ← Nat.cast_one (R := ℝ), Nat.cast_inj]
  omega

end QBDMathlib.Ch17
