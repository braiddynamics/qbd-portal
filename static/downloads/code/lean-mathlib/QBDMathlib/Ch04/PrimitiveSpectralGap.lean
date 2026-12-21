module

public import QBDMathlib.Ch04.L4_7_4_ConditionalSpectralConvergence

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

open Matrix Filter
open scoped Matrix Matrix.Norms.Operator NNReal Topology

variable {X : Type*} [Fintype X] [DecidableEq X] [Nonempty X]

omit [Nonempty X] in
private theorem right_fixed_by_powers (A : Matrix X X ℝ) (r : X → ℝ) (fixed : A *ᵥ r = r)
    (n : ℕ) : A ^ n *ᵥ r = r := by
  induction n with
  | zero => simp
  | succ n ih => rw [pow_succ', ← Matrix.mulVec_mulVec, ih, fixed]

omit [DecidableEq X] [Nonempty X] in
private theorem weighted_entry_bound (A : Matrix X X ℝ) (r : X → ℝ)
    (positive : ∀ j, 0 < r j) (nonneg : ∀ i j, 0 ≤ A i j) (fixed : A *ᵥ r = r) (i j : X) :
    A i j ≤ r i / r j := by
  apply (le_div_iff₀ (positive j)).mpr
  have term : A i j * r j ≤ (A *ᵥ r) i :=
    Finset.single_le_sum (fun k _ => mul_nonneg (nonneg i k) (positive k).le) (Finset.mem_univ j)
  rwa [fixed] at term

omit [Nonempty X] in
private theorem operator_norm_le_entries (A : Matrix X X ℝ) (C : ℝ) (C₀ : 0 ≤ C)
    (bound : ∀ i, (∑ j, |A i j|) ≤ C) : ‖A‖ ≤ C := by
  let c : ℝ≥0 := ⟨C, C₀⟩
  rw [Matrix.linfty_opNorm_def]
  change ((Finset.univ.sup (fun i : X => ∑ j, ‖A i j‖₊) : ℝ≥0) : ℝ) ≤ (c : ℝ)
  have row (i : X) : (∑ j, ‖A i j‖₊) ≤ c := by
    change ((∑ j, ‖A i j‖₊ : ℝ≥0) : ℝ) ≤ (c : ℝ)
    simp only [NNReal.coe_sum, coe_nnNorm, Real.norm_eq_abs]
    change _ ≤ C
    exact bound i
  exact_mod_cast (Finset.sup_le (fun i _ => row i))

theorem gelfand_radius_of_positive_right_eigenvector (Q : Matrix X X ℝ) (r : X → ℝ)
    {root : ℝ} (root₀ : 0 < root) (hQ : ∀ i j, 0 ≤ Q i j) (hr : ∀ i, 0 < r i)
    (eigen : Q *ᵥ r = root • r) : gelfandRadius Q = root := by
  let A := root⁻¹ • Q
  have hA (i j : X) : 0 ≤ A i j := mul_nonneg (inv_nonneg.mpr root₀.le) (hQ i j)
  have fixed : A *ᵥ r = r := by
    unfold A
    rw [Matrix.smul_mulVec, eigen, smul_smul, inv_mul_cancel₀ root₀.ne', one_smul]
  let C := ∑ i : X, ∑ j : X, r i / r j
  have C₀ : 0 ≤ C := Finset.sum_nonneg (fun i _ => Finset.sum_nonneg
    (fun j _ => div_nonneg (hr i).le (hr j).le))
  have upper : gelfandRadius A ≤ 1 := by
    apply gelfandRadius_le_of_bound (C := C) (by norm_num)
    intro n
    rw [one_pow, mul_one]
    apply operator_norm_le_entries _ C C₀
    intro i
    calc
      _ ≤ ∑ j, r i / r j := by
        apply Finset.sum_le_sum
        intro j _
        rw [abs_of_nonneg (Matrix.pow_apply_nonneg hA n i j)]
        exact weighted_entry_bound (A ^ n) r hr (Matrix.pow_apply_nonneg hA n)
          (right_fixed_by_powers A r fixed n) i j
      _ ≤ C := Finset.single_le_sum (f := fun i : X => ∑ j : X, r i / r j)
        (fun i _ => Finset.sum_nonneg (fun j _ => div_nonneg (hr i).le (hr j).le))
        (Finset.mem_univ i)
  have nonzero : r ≠ 0 := by
    intro eq
    obtain ⟨i⟩ := ‹Nonempty X›
    exact (hr i).ne' (congrFun eq i)
  have normPos := norm_pos_iff.mpr nonzero
  have normLower (n : ℕ) : 1 ≤ ‖A ^ n‖ := by
    have vector := Matrix.linfty_opNorm_mulVec (A ^ n) r
    rw [right_fixed_by_powers A r fixed] at vector
    by_contra! lower
    have less := mul_lt_mul_of_pos_right lower normPos
    linarith
  have lower : 1 ≤ gelfandRadius A :=
    ge_of_tendsto (tendsto_gelfandRadius A)
      (Eventually.of_forall (fun n => Real.one_le_rpow (normLower n) (by positivity)))
  have one := le_antisymm upper lower
  rw [show A = root⁻¹ • Q from rfl, gelfandRadius_smul, Real.norm_eq_abs,
    abs_of_pos (inv_pos.mpr root₀)] at one
  exact (inv_mul_eq_iff_eq_mul₀ root₀.ne').mp one |>.trans (mul_one root)

omit [Nonempty X] in
private theorem radius_of_difference_le_one (A P : Matrix X X ℝ) (r : X → ℝ)
    (r₀ : ∀ j, 0 < r j) (a₀ : ∀ i j, 0 ≤ A i j) (p₀ : ∀ i j, 0 ≤ P i j)
    (ar : A *ᵥ r = r) (pr : P *ᵥ r = r) (proj : P * P = P)
    (left : P * (A - P) = 0) (right : (A - P) * P = 0) :
    gelfandRadius (A - P) ≤ 1 := by
  let B : ℝ := ∑ i : X, ∑ j : X, 2 * (r i / r j)
  have B₀ : 0 ≤ B := Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ =>
    mul_nonneg (by norm_num) (div_nonneg (r₀ i).le (r₀ j).le)
  refine gelfandRadius_le_of_bound (C := max ‖(1 : Matrix X X ℝ)‖ B)
    (by norm_num : (0 : ℝ) ≤ 1) ?_
  intro t
  cases t with
  | zero => simpa only [pow_zero, mul_one] using le_max_left ‖(1 : Matrix X X ℝ)‖ B
  | succ n =>
    have decomposition := perron_projection_power P (A - P) proj left right n
    have addCancel : P + (A - P) = A := by abel
    rw [addCancel] at decomposition
    have difference : (A - P) ^ (n + 1) = A ^ (n + 1) - P := by rw [decomposition]; abel
    rw [difference, one_pow, mul_one]
    apply le_trans _ (le_max_right _ _)
    apply operator_norm_le_entries _ B B₀
    intro i
    calc
      _ ≤ ∑ j, 2 * (r i / r j) := by
        apply Finset.sum_le_sum
        intro j _
        have hA := Matrix.pow_apply_nonneg a₀ (n + 1) i j
        have aBound := weighted_entry_bound (A ^ (n + 1)) r r₀
          (Matrix.pow_apply_nonneg a₀ _) (right_fixed_by_powers A r ar _) i j
        have pBound := weighted_entry_bound P r r₀ p₀ pr i j
        change |(A ^ (n + 1)) i j - P i j| ≤ _
        rw [abs_le]
        constructor <;> linarith [p₀ i j]
      _ ≤ B := Finset.single_le_sum (f := fun x : X => ∑ j : X, 2 * (r x / r j))
        (fun x _ => Finset.sum_nonneg (fun j _ => by positivity [(r₀ x).le, (r₀ j).le]))
        (Finset.mem_univ i)

/-- A primitive matrix fixing a strictly positive vector has a strictly contracting
Perron remainder when the projection fixes the same vector. -/
theorem primitive_perron_remainder_lt_one (A P : Matrix X X ℝ) (primitive : A.IsPrimitive)
    (r : X → ℝ) (r₀ : ∀ i, 0 < r i) (aFixed : A *ᵥ r = r)
    (p₀ : ∀ i j, 0 ≤ P i j) (pFixed : P *ᵥ r = r)
    (proj : P * P = P) (left : P * A = P) (right : A * P = P) :
    gelfandRadius (A - P) < 1 := by
  obtain ⟨k, k₀, positive⟩ := primitive.exists_pos_pow
  let ratio := fun ij : X × X => (A ^ k) ij.1 ij.2 / (P ij.1 ij.2 + 1)
  obtain ⟨ij, _, least⟩ :=
    Finset.exists_min_image (Finset.univ : Finset (X × X)) ratio Finset.univ_nonempty
  let δ := min (1 / 2 : ℝ) (ratio ij)
  have δ₀ : 0 < δ := lt_min (by norm_num) (div_pos (positive ij.1 ij.2) (by linarith [p₀ ij.1 ij.2]))
  have δ₁ : δ < 1 := (min_le_left _ _).trans_lt (by norm_num)
  have takePart (i j : X) : δ * P i j ≤ (A ^ k) i j := by
    have bound : δ ≤ ratio (i, j) := (min_le_right _ _).trans (least _ (Finset.mem_univ _))
    have clear := (le_div_iff₀ (show 0 < P i j + 1 by linarith [p₀ i j])).mp bound
    rw [mul_add, mul_one] at clear
    linarith
  let B := (1 - δ)⁻¹ • (A ^ k - δ • P)
  have cpos : 0 < 1 - δ := sub_pos.mpr δ₁
  have b₀ (i j : X) : 0 ≤ B i j := mul_nonneg (inv_nonneg.mpr cpos.le) (sub_nonneg.mpr (takePart i j))
  have leftPow (n : ℕ) : P * A ^ n = P := by
    induction n with
    | zero => simp
    | succ n ih => rw [pow_succ, ← Matrix.mul_assoc, ih, left]
  have rightPow (n : ℕ) : A ^ n * P = P := by
    induction n with
    | zero => simp
    | succ n ih => rw [pow_succ', Matrix.mul_assoc, ih, right]
  have scalarPart (z : Matrix X X ℝ) : z - δ • z = (1 - δ) • z := by rw [sub_smul, one_smul]
  have bLeft : P * B = P := by
    unfold B
    rw [mul_smul_comm, mul_sub, mul_smul_comm, leftPow, proj, scalarPart, smul_smul,
      inv_mul_cancel₀ cpos.ne', one_smul]
  have bRight : B * P = P := by
    unfold B
    rw [smul_mul_assoc, sub_mul, smul_mul_assoc, rightPow, proj, scalarPart, smul_smul,
      inv_mul_cancel₀ cpos.ne', one_smul]
  have bFixed : B *ᵥ r = r := by
    have residual : r - δ • r = (1 - δ) • r := by rw [sub_smul, one_smul]
    unfold B
    rw [Matrix.smul_mulVec, Matrix.sub_mulVec, Matrix.smul_mulVec, right_fixed_by_powers A r aFixed,
      pFixed, residual, smul_smul, inv_mul_cancel₀ cpos.ne', one_smul]
  have rr : gelfandRadius (B - P) ≤ 1 :=
    radius_of_difference_le_one B P r r₀ b₀ p₀ bFixed pFixed proj
      (by rw [mul_sub, bLeft, proj, sub_self]) (by rw [sub_mul, bRight, proj, sub_self])
  have difference : (A - P) ^ k = A ^ k - P := by
    obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero k₀.ne'
    have power := perron_projection_power P (A - P) proj
      (by rw [mul_sub, left, proj, sub_self]) (by rw [sub_mul, right, proj, sub_self]) n
    rw [show P + (A - P) = A by abel] at power
    rw [power]
    abel
  have factor : A ^ k - P = (1 - δ) • (B - P) := by
    unfold B
    rw [smul_sub, smul_smul, mul_inv_cancel₀ cpos.ne', one_smul, sub_smul, one_smul]
    abel
  have below : gelfandRadius (A - P) ^ k < 1 := by
    rw [← gelfandRadius_pow_of_ne_zero _ k₀.ne', difference, factor, gelfandRadius_smul,
      Real.norm_eq_abs, abs_of_pos cpos]
    exact (mul_le_mul_of_nonneg_left rr cpos.le).trans_lt (by linarith)
  by_contra! atLeast
  exact (not_lt_of_ge (one_le_pow₀ atLeast)) below

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.primitive_perron_remainder_lt_one
#print axioms QBDMathlib.Ch04.gelfand_radius_of_positive_right_eigenvector
