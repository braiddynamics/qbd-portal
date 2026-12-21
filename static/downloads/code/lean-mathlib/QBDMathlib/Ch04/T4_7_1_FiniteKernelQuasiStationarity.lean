module

public import QBDMathlib.Ch04.L4_7_2_PerronCharacterizationQSD
public import QBDMathlib.Ch04.L4_7_3_GeometricLifetimeQSD
public import QBDMathlib.Ch04.L4_7_4_ConditionalSpectralConvergence
public import QBDMathlib.Ch04.PrimitiveSpectralGap

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

open Matrix Filter
open scoped Matrix Matrix.Norms.Operator Topology

theorem finite_kernel_quasi_stationarity {X : Type*} [Fintype X] [DecidableEq X]
    (Q : Matrix X X ℝ) {root : ℝ} (positive : 0 < root) (subunit : root < 1)
    (data : PerronData Q root) :
    (∀ p : FiniteLaw X, QuasiStationary Q p ↔ p.weight = data.left.weight) ∧
    (∀ t : ℕ, mass (data.left.weight ᵥ* Q ^ t) = root ^ t) ∧
    HasSum (fun t : ℕ => mass (data.left.weight ᵥ* Q ^ t)) (1 / (1 - root)) :=
  ⟨qsd_iff_perron Q positive data, qsd_survival Q data.left root data.left_eigen,
    geometric_lifetime_qsd Q data.left data.left_eigen positive subunit⟩

/-- An irreducible finite active class with a leaking row has a unique QSD
and a geometric survival tail at a root strictly below one. -/
theorem irreducible_killed_kernel_qsd {X : Type*} [Fintype X] [Nonempty X] [DecidableEq X]
    (Q : Matrix X X ℝ) (irr : Q.IsIrreducible)
    (substochastic : ∀ i, (∑ j, Q i j) ≤ 1) (leaks : ∃ i, (∑ j, Q i j) < 1) :
    ∃ (root : ℝ) (data : PerronData Q root), 0 < root ∧ root < 1 ∧
      gelfandRadius Q = root ∧
      data.left.weight ⬝ᵥ data.right = 1 ∧
      (∀ p : FiniteLaw X, QuasiStationary Q p ↔ p.weight = data.left.weight) ∧
      (∀ t : ℕ, mass (data.left.weight ᵥ* Q ^ t) = root ^ t) ∧
      HasSum (fun t : ℕ => mass (data.left.weight ᵥ* Q ^ t)) (1 / (1 - root)) := by
  obtain ⟨root, data, root₀, normalized⟩ := irreducible_perron_data Q irr
  let ν := data.left
  obtain ⟨i, hLeak⟩ := leaks
  have row : mass (ν.weight ᵥ* Q) = ∑ i, ν.weight i * ∑ j, Q i j := by
    simp only [mass, Matrix.vecMul, dotProduct]
    rw [Finset.sum_comm]
    simp_rw [← Finset.mul_sum]
  have rootMass : mass (ν.weight ᵥ* Q) = root := by
    rw [show ν.weight ᵥ* Q = root • ν.weight from data.left_eigen,
      mass_smul, show mass ν.weight = 1 from ν.total, mul_one]
  have root₁ : root < 1 := by
    rw [← rootMass, row, ← ν.total]
    apply Finset.sum_lt_sum
    · intro j _
      simpa only [mul_one] using mul_le_mul_of_nonneg_left (substochastic j) (ν.nonneg j)
    · exact ⟨i, Finset.mem_univ i, by
        simpa only [mul_one] using mul_lt_mul_of_pos_left hLeak (data.left_pos i)⟩
  obtain ⟨characterize, survival, lifetime⟩ :=
    finite_kernel_quasi_stationarity Q root₀ root₁ data
  exact ⟨root, data, root₀, root₁,
    gelfand_radius_of_positive_right_eigenvector Q data.right root₀ irr.nonneg
      data.right_pos data.right_eigen, normalized, characterize, survival, lifetime⟩

theorem finite_kernel_conditioned_rate {X : Type*} [Fintype X] [DecidableEq X]
    (Q : Matrix X X ℝ) (π : FiniteLaw X) {root η : ℝ} (root₀ : 0 < root)
    (data : PerronData Q root) (normalized : data.left.weight ⬝ᵥ data.right = 1)
    (η₀ : 0 < η) (η₁ : η < 1)
    (gap : gelfandRadius (root⁻¹ • Q - Matrix.vecMulVec data.right data.left.weight) < η) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ t : ℕ,
      totalVariation (conditioned (π.weight ᵥ* Q ^ t)) data.left.weight ≤ C * η ^ t := by
  let P := Matrix.vecMulVec data.right data.left.weight
  let A := root⁻¹ • Q
  let R := A - P
  have proj : P * P = P := by
    unfold P
    rw [Matrix.vecMulVec_mul_vecMulVec, normalized, one_smul]
  have leftFixed : data.left.weight ᵥ* A = data.left.weight := by
    unfold A
    rw [Matrix.vecMul_smul, data.left_eigen, smul_smul, inv_mul_cancel₀ root₀.ne', one_smul]
  have rightFixed : A *ᵥ data.right = data.right := by
    unfold A
    rw [Matrix.smul_mulVec, data.right_eigen, smul_smul, inv_mul_cancel₀ root₀.ne', one_smul]
  have left : P * R = 0 := by
    rw [show R = A - P from rfl, mul_sub, proj]
    change Matrix.vecMulVec data.right data.left.weight * A - P = 0
    rw [Matrix.vecMulVec_mul, leftFixed, sub_self]
  have right : R * P = 0 := by
    rw [show R = A - P from rfl, sub_mul, proj]
    change A * Matrix.vecMulVec data.right data.left.weight - P = 0
    rw [Matrix.mul_vecMulVec, rightFixed, sub_self]
  obtain ⟨D, D₀, decay⟩ := conditioned_matrix_power_rate π data.left data.right R data.right_pos
    η₀ η₁ gap proj left right
  have decomp : P + R = A := by dsimp [R]; abel
  have noScaling (t : ℕ) :
      conditioned (π.weight ᵥ* A ^ t) = conditioned (π.weight ᵥ* Q ^ t) := by
    unfold A
    rw [smul_pow, Matrix.vecMul_smul]
    funext x
    rw [conditioned, conditioned, mass_smul]
    simp only [Pi.smul_apply, smul_eq_mul]
    exact mul_div_mul_left _ _ (pow_ne_zero _ (inv_ne_zero root₀.ne'))
  let initial := totalVariation π.weight data.left.weight
  have initial₀ : 0 ≤ initial :=
    div_nonneg (Finset.sum_nonneg (fun _ _ => abs_nonneg _)) (by norm_num)
  refine ⟨max initial (D / η), initial₀.trans (le_max_left _ _), fun t => ?_⟩
  cases t with
  | zero =>
    have fixed : conditioned π.weight = π.weight := by
      funext x
      simp only [conditioned, show mass π.weight = 1 from π.total, div_one]
    rw [pow_zero, Matrix.vecMul_one, fixed, pow_zero, mul_one]
    exact le_max_left _ _
  | succ t =>
    have atT := decay t
    change totalVariation (conditioned (π.weight ᵥ* (P + R) ^ (t + 1))) data.left.weight ≤ _ at atT
    rw [decomp, noScaling] at atT
    refine atT.trans ?_
    calc
      _ = (D / η) * η ^ (t + 1) := by rw [pow_succ]; field_simp
      _ ≤ _ := mul_le_mul_of_nonneg_right (le_max_right _ _) (pow_nonneg η₀.le _)

theorem primitive_killed_kernel_exponential {X : Type*} [Fintype X] [Nonempty X] [DecidableEq X]
    (Q : Matrix X X ℝ) (primitive : Q.IsPrimitive) (π : FiniteLaw X)
    {root : ℝ} (root₀ : 0 < root) (data : PerronData Q root)
    (normalized : data.left.weight ⬝ᵥ data.right = 1) :
    ∃ η : ℝ, 0 < η ∧ η < 1 ∧ ∃ C : ℝ, 0 ≤ C ∧ ∀ t : ℕ,
      totalVariation (conditioned (π.weight ᵥ* Q ^ t)) data.left.weight ≤ C * η ^ t := by
  let A := root⁻¹ • Q
  let P := Matrix.vecMulVec data.right data.left.weight
  have scaled : A.IsPrimitive := by
    constructor
    · intro i j
      exact mul_nonneg (inv_nonneg.mpr root₀.le) (primitive.nonneg i j)
    · obtain ⟨k, hk, positive⟩ := primitive.exists_pos_pow
      refine ⟨k, hk, fun i j => ?_⟩
      unfold A
      rw [smul_pow]
      exact mul_pos (pow_pos (inv_pos.mpr root₀) _) (positive i j)
  have fixedRight : A *ᵥ data.right = data.right := by
    unfold A
    rw [Matrix.smul_mulVec, data.right_eigen, smul_smul, inv_mul_cancel₀ root₀.ne', one_smul]
  have fixedLeft : data.left.weight ᵥ* A = data.left.weight := by
    unfold A
    rw [Matrix.vecMul_smul, data.left_eigen, smul_smul, inv_mul_cancel₀ root₀.ne', one_smul]
  have p₀ (i j : X) : 0 ≤ P i j := mul_nonneg (data.right_pos i).le (data.left.nonneg j)
  have pFixed : P *ᵥ data.right = data.right := by
    unfold P
    rw [Matrix.vecMulVec_mulVec, normalized, MulOpposite.op_one, one_smul]
  have proj : P * P = P := by
    unfold P
    rw [Matrix.vecMulVec_mul_vecMulVec, normalized, one_smul]
  have left : P * A = P := by unfold P; rw [Matrix.vecMulVec_mul, fixedLeft]
  have right : A * P = P := by unfold P; rw [Matrix.mul_vecMulVec, fixedRight]
  obtain ⟨η, over, subunit⟩ := exists_between
    (primitive_perron_remainder_lt_one A P scaled data.right data.right_pos fixedRight
      p₀ pFixed proj left right)
  have η₀ := (gelfandRadius_nonneg (A - P)).trans_lt over
  exact ⟨η, η₀, subunit, finite_kernel_conditioned_rate Q π root₀ data normalized η₀ subunit over⟩

theorem primitive_killed_kernel_quasi_stationarity {X : Type*}
    [Fintype X] [Nonempty X] [DecidableEq X] (Q : Matrix X X ℝ) (primitive : Q.IsPrimitive)
    (substochastic : ∀ i, (∑ j, Q i j) ≤ 1) (leaks : ∃ i, (∑ j, Q i j) < 1) :
    ∃ (root : ℝ) (data : PerronData Q root), 0 < root ∧ root < 1 ∧
      gelfandRadius Q = root ∧ QuasiStationary Q data.left ∧
      (∀ π : FiniteLaw X, QuasiStationary Q π → π.weight = data.left.weight) ∧
      HasSum (fun t : ℕ => mass (data.left.weight ᵥ* Q ^ t)) (1 / (1 - root)) ∧
      (∀ π : FiniteLaw X, ∃ η : ℝ, 0 < η ∧ η < 1 ∧ ∃ C : ℝ, 0 ≤ C ∧ ∀ t : ℕ,
        totalVariation (conditioned (π.weight ᵥ* Q ^ t)) data.left.weight ≤ C * η ^ t) := by
  obtain ⟨root, data, pos, small, radius, normalized, characterize, _, lifetime⟩ :=
    irreducible_killed_kernel_qsd Q primitive.isIrreducible substochastic leaks
  exact ⟨root, data, pos, small, radius, (characterize data.left).mpr rfl,
    fun π h => (characterize π).mp h, lifetime,
    fun π => primitive_killed_kernel_exponential Q primitive π pos data normalized⟩

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.finite_kernel_quasi_stationarity
#print axioms QBDMathlib.Ch04.irreducible_killed_kernel_qsd
#print axioms QBDMathlib.Ch04.finite_kernel_conditioned_rate
#print axioms QBDMathlib.Ch04.primitive_killed_kernel_exponential
#print axioms QBDMathlib.Ch04.primitive_killed_kernel_quasi_stationarity
