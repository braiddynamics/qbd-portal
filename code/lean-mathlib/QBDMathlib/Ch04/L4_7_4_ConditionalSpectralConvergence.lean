module

public import QBDMathlib.Ch04.L4_7_2_PerronCharacterizationQSD
public import Mathlib.Analysis.Matrix.GelfandRadius
public import Mathlib.Analysis.SpecificLimits.Basic

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

open Matrix Filter
open scoped Matrix Matrix.Norms.Operator Topology

variable {X : Type*} [Fintype X] [DecidableEq X]

/-- The residual powers have the Gelfand rate in the matrix operator norm. -/
theorem spectral_remainder_rate (R : Matrix X X ℝ) {η : ℝ} (gap : gelfandRadius R < η) :
    ∃ C : ℝ, 0 < C ∧ ∀ t : ℕ, ‖R ^ t‖ ≤ C * η ^ t :=
  norm_pow_le_mul_pow_of_gelfandRadius_lt R gap

/-- A projection and an annihilating remainder give the positive-time power decomposition. -/
theorem perron_projection_power (P R : Matrix X X ℝ) (proj : P * P = P)
    (left : P * R = 0) (right : R * P = 0) (t : ℕ) :
    (P + R) ^ (t + 1) = P + R ^ (t + 1) := by
  induction t with
  | zero => simp
  | succ t ih =>
    have vanish : R ^ (t + 1) * P = 0 := by
      rw [pow_succ, Matrix.mul_assoc, right, mul_zero]
    rw [pow_succ, ih, add_mul, mul_add, mul_add, proj, left, vanish, zero_add, add_zero, ← pow_succ]

omit [DecidableEq X] in
/-- Conditioning divides out the leading mass; the TV error is controlled by the remainder. -/
theorem conditioned_remainder_bound (ν : FiniteLaw X) {b : ℝ} (b₀ : 0 < b)
    (e : X → ℝ) (small : (∑ x, |e x|) ≤ b / 2) :
    totalVariation (conditioned (fun x => b * ν.weight x + e x)) ν.weight ≤
      2 * (∑ x, |e x|) / b := by
  let d := ∑ x, e x
  have err : |d| ≤ ∑ x, |e x| := Finset.abs_sum_le_sum_abs _ _
  have dlow : b / 2 ≤ b + d := by linarith [neg_abs_le d]
  have pos : 0 < b + d := by linarith
  have normal : mass (fun x => b * ν.weight x + e x) = b + d := by
    simp [mass, Finset.sum_add_distrib, ← Finset.mul_sum, ν.total, d]
  have point (x : X) :
      conditioned (fun y => b * ν.weight y + e y) x - ν.weight x =
        (e x - ν.weight x * d) / (b + d) := by
    unfold conditioned
    rw [normal]
    field_simp; ring
  have triangle : (∑ x, |e x - ν.weight x * d|) ≤ 2 * (∑ x, |e x|) := by
    calc
      _ ≤ ∑ x, (|e x| + ν.weight x * |d|) := by
        apply Finset.sum_le_sum
        intro x _
        simpa [abs_mul, abs_of_nonneg (ν.nonneg x), sub_eq_add_neg] using
          abs_add_le (e x) (-(ν.weight x * d))
      _ = (∑ x, |e x|) + |d| := by
        rw [Finset.sum_add_distrib, ← Finset.sum_mul, ν.total, one_mul]
      _ ≤ _ := by linarith
  unfold totalVariation
  simp_rw [point, abs_div, abs_of_pos pos]
  rw [← Finset.sum_div]
  let E := ∑ x, |e x|
  have E₀ : 0 ≤ E := Finset.sum_nonneg (fun _ _ => abs_nonneg _)
  calc
    _ ≤ (2 * E / (b + d)) / 2 :=
      div_le_div_of_nonneg_right (div_le_div_of_nonneg_right triangle pos.le) (by norm_num)
    _ = E / (b + d) := by ring
    _ ≤ E / (b / 2) := div_le_div_of_nonneg_left E₀ (by positivity) dlow
    _ = _ := by ring

omit [DecidableEq X] in
theorem conditional_spectral_convergence (ν : FiniteLaw X) {b η : ℝ}
    (b₀ : 0 < b) (η₀ : 0 < η) (η₁ : η < 1) (e : ℕ → X → ℝ)
    (rate : ∃ A : ℝ, 0 ≤ A ∧ ∀ t, (∑ x, |e t x|) ≤ A * η ^ t) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ᶠ t : ℕ in atTop,
      totalVariation (conditioned (fun x => b * ν.weight x + e t x)) ν.weight ≤ C * η ^ t := by
  obtain ⟨A, nonneg, bound⟩ := rate
  have decay : Tendsto (fun t : ℕ => A * η ^ t) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one η₀.le η₁).const_mul A
  refine ⟨2 * A / b, by positivity, ?_⟩
  filter_upwards [decay.eventually_lt_const (show 0 < b / 2 by positivity)] with t small
  have normSmall : (∑ x, |e t x|) ≤ b / 2 := (bound t).trans small.le
  refine (conditioned_remainder_bound ν b₀ (e t) normSmall).trans ?_
  calc
    _ ≤ 2 * (A * η ^ t) / b :=
      div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left (bound t) (by norm_num)) b₀.le
    _ = _ := by ring

omit [DecidableEq X] in
theorem conditional_spectral_convergence_all_times (ν : FiniteLaw X) {b η : ℝ}
    (b₀ : 0 < b) (η₀ : 0 < η) (η₁ : η < 1) (e : ℕ → X → ℝ)
    (rate : ∃ A : ℝ, 0 ≤ A ∧ ∀ t, (∑ x, |e t x|) ≤ A * η ^ t) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ t : ℕ,
      totalVariation (conditioned (fun x => b * ν.weight x + e t x)) ν.weight ≤ C * η ^ t := by
  obtain ⟨C, C₀, eventuallyBound⟩ := conditional_spectral_convergence ν b₀ η₀ η₁ e rate
  obtain ⟨T, late⟩ := eventually_atTop.mp eventuallyBound
  let error := fun t => totalVariation (conditioned (fun x => b * ν.weight x + e t x)) ν.weight
  let early := ∑ t ∈ Finset.range T, error t / η ^ t
  have error₀ (t : ℕ) : 0 ≤ error t / η ^ t := by
    apply div_nonneg _ (pow_nonneg η₀.le _)
    exact div_nonneg (Finset.sum_nonneg (fun _ _ => abs_nonneg _)) (by norm_num)
  have early₀ : 0 ≤ early := Finset.sum_nonneg (fun t _ => error₀ t)
  refine ⟨C + early, add_nonneg C₀ early₀, fun t => ?_⟩
  have powerPos := pow_pos η₀ t
  by_cases past : T ≤ t
  · exact (late t past).trans (mul_le_mul_of_nonneg_right (le_add_of_nonneg_right early₀) powerPos.le)
  · have first : error t / η ^ t ≤ early := by
      unfold early
      exact Finset.single_le_sum (fun s _ => error₀ s) (Finset.mem_range.mpr (Nat.lt_of_not_ge past))
    exact (div_le_iff₀ powerPos).mp (first.trans (le_add_of_nonneg_left C₀))

/-- Exponential conditioned convergence for a normalized operator with its Perron projection. -/
theorem conditioned_matrix_power_rate (π ν : FiniteLaw X) (r : X → ℝ) (R : Matrix X X ℝ)
    (r₀ : ∀ x, 0 < r x) {η : ℝ} (η₀ : 0 < η) (η₁ : η < 1)
    (gap : gelfandRadius R < η)
    (proj : let P := Matrix.vecMulVec r ν.weight; P * P = P)
    (left : Matrix.vecMulVec r ν.weight * R = 0)
    (right : R * Matrix.vecMulVec r ν.weight = 0) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ t : ℕ,
      totalVariation (conditioned (π.weight ᵥ* (Matrix.vecMulVec r ν.weight + R) ^ (t + 1)))
        ν.weight ≤ C * η ^ t := by
  obtain ⟨D, D₀, powers⟩ := spectral_remainder_rate R gap
  let e := fun t : ℕ => π.weight ᵥ* R ^ (t + 1)
  have rate : ∃ A : ℝ, 0 ≤ A ∧ ∀ t, (∑ x, |e t x|) ≤ A * η ^ t := by
    refine ⟨(Fintype.card X : ℝ) * D * η, by positivity, fun t => ?_⟩
    have point (x : X) : |e t x| ≤ D * η ^ (t + 1) := by
      calc
        |e t x| ≤ ∑ i, |π.weight i * (R ^ (t + 1)) i x| :=
          Finset.abs_sum_le_sum_abs _ _
        _ ≤ ∑ i, π.weight i * (D * η ^ (t + 1)) := by
          apply Finset.sum_le_sum
          intro i _
          rw [abs_mul, abs_of_nonneg (π.nonneg i), ← Real.norm_eq_abs]
          exact mul_le_mul_of_nonneg_left
            ((Matrix.norm_apply_le_linfty_opNorm _ i x).trans (powers (t + 1))) (π.nonneg i)
        _ = _ := by rw [← Finset.sum_mul, π.total, one_mul]
    calc
      _ ≤ ∑ _x : X, D * η ^ (t + 1) := Finset.sum_le_sum (fun x _ => point x)
      _ = _ := by simp [pow_succ]; ring
  obtain ⟨C, C₀, bound⟩ := conditional_spectral_convergence_all_times ν
    (dot_positive π r r₀) η₀ η₁ e rate
  refine ⟨C, C₀, fun t => ?_⟩
  rw [perron_projection_power _ _ proj left right, Matrix.vecMul_add, Matrix.vecMul_vecMulVec]
  exact bound t
end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.spectral_remainder_rate
#print axioms QBDMathlib.Ch04.perron_projection_power
#print axioms QBDMathlib.Ch04.conditioned_remainder_bound
#print axioms QBDMathlib.Ch04.conditional_spectral_convergence_all_times
#print axioms QBDMathlib.Ch04.conditioned_matrix_power_rate
