module

public import QBDMathlib.Ch04.Defs
public import Mathlib.Analysis.SpecialFunctions.Gaussian.PoissonSummation
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.Algebra.InfiniteSum.NatInt

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

open Filter
open scoped Topology

noncomputable def gaussianLatticePartition : ℝ :=
  ∑' n : ℤ, Real.exp (-((n : ℝ) ^ 2) / 2)

noncomputable def gaussianTheta : ℝ :=
  ∑' n : ℤ, Real.exp (-(2 * Real.pi ^ 2) * (n : ℝ) ^ 2)

noncomputable def gaussianNome : ℝ := Real.exp (-(2 * Real.pi ^ 2))

theorem friction_coefficient_pos : 0 < frictionCoefficient := by
  unfold frictionCoefficient
  positivity [Real.pi_pos]

theorem gaussian_lattice_poisson :
    gaussianLatticePartition = Real.sqrt (2 * Real.pi) * gaussianTheta := by
  let a : ℝ := 1 / (2 * Real.pi)
  have hp := Real.pi_pos
  have ha : 0 < a := by dsimp [a]; positivity
  have first : -Real.pi * a = -(1 / 2 : ℝ) := by
    dsimp [a]
    field_simp
  have second : -Real.pi / a = -(2 * Real.pi ^ 2) := by
    dsimp [a]
    rw [div_div_eq_mul_div, div_one]
    ring
  have factor : 1 / a ^ (1 / 2 : ℝ) = Real.sqrt (2 * Real.pi) := by
    rw [← Real.sqrt_eq_rpow]
    simp [a, one_div]
  have poisson := Real.tsum_exp_neg_mul_int_sq ha
  rw [first, second, factor] at poisson
  unfold gaussianLatticePartition gaussianTheta
  convert poisson using 2
  ext n
  congr 1
  ring

theorem gaussian_lattice_normalization :
    1 / gaussianLatticePartition = frictionCoefficient / gaussianTheta := by
  rw [gaussian_lattice_poisson, frictionCoefficient, div_div]

private theorem gaussian_nome_bounds : 0 < gaussianNome ∧ gaussianNome < 1 := by
  unfold gaussianNome
  exact ⟨Real.exp_pos _, Real.exp_lt_one_iff.mpr (by nlinarith [sq_pos_of_pos Real.pi_pos])⟩

set_option maxHeartbeats 800000 in
private theorem gaussian_theta_tail :
    gaussianTheta = 1 + 2 * ∑' n : ℕ, gaussianNome ^ ((n + 1) ^ 2) := by
  let f := fun n : ℤ => Real.exp (-(2 * Real.pi ^ 2) * (n : ℝ) ^ 2)
  have even : f.Even := by intro n; simp [f]
  have half : Summable (fun n : ℕ => f n) := by
    have geom := (hasSum_geometric_of_lt_one gaussian_nome_bounds.1.le gaussian_nome_bounds.2).summable
    apply geom.of_nonneg_of_le (fun _ => (Real.exp_pos _).le)
    intro n
    rw [gaussianNome, ← Real.exp_nat_mul]
    apply Real.exp_le_exp.mpr
    have h : (n : ℝ) ≤ (n : ℝ) ^ 2 := by
      by_cases nz : n = 0
      · simp [nz]
      · have one : (1 : ℝ) ≤ n := by exact_mod_cast (show 1 ≤ n by omega)
        nlinarith
    have coefficient : 0 ≤ 2 * Real.pi ^ 2 := by positivity
    simp only [Int.cast_natCast]
    nlinarith [mul_nonneg coefficient (sub_nonneg.mpr h)]
  have all : Summable f := summable_int_iff_summable_nat_and_neg.mpr ⟨half, by
    convert half using 1
    funext n
    exact even (n : ℤ)⟩
  change ∑' n : ℤ, f n = _
  rw [tsum_int_eq_zero_add_two_mul_tsum_pnat even all,
    tsum_pnat_eq_tsum_succ (f := fun n : ℕ => f (n : ℤ))]
  have zero : f 0 = 1 := by simp [f]
  rw [zero, two_nsmul, two_mul]
  have point (n : ℕ) : f ((n + 1 : ℕ) : ℤ) = gaussianNome ^ ((n + 1) ^ 2) := by
    rw [gaussianNome, ← Real.exp_nat_mul]
    unfold f
    congr 1
    push_cast
    ring
  simp_rw [point]

theorem gaussian_lattice_friction_bound :
    1 / gaussianLatticePartition < frictionCoefficient ∧
    (frictionCoefficient - 1 / gaussianLatticePartition) / frictionCoefficient ≤
      2 * gaussianNome / (1 - gaussianNome ^ 3) := by
  let q := gaussianNome
  let tail := ∑' n : ℕ, q ^ ((n + 1) ^ 2)
  have ⟨q₀, q₁⟩ := gaussian_nome_bounds
  have qcube : q ^ 3 < 1 := pow_lt_one₀ q₀.le q₁ (by decide)
  have geom := (hasSum_geometric_of_lt_one (pow_nonneg q₀.le 3) qcube).mul_left q
  have compare (n : ℕ) : q ^ ((n + 1) ^ 2) ≤ q * (q ^ 3) ^ n := by
    rw [← pow_mul, ← pow_succ']
    apply (pow_le_pow_iff_right_of_lt_one₀ q₀ q₁).mpr
    cases n with
    | zero => decide
    | succ n => nlinarith [Nat.zero_le (n * n)]
  have summable : Summable (fun n : ℕ => q ^ ((n + 1) ^ 2)) :=
    geom.summable.of_nonneg_of_le (fun _ => pow_nonneg q₀.le _) compare
  have lower : q ≤ tail := by
    simpa using summable.le_tsum (i := 0) (fun n _ => pow_nonneg q₀.le ((n + 1) ^ 2))
  have upper : tail ≤ q * (1 - q ^ 3)⁻¹ := by
    rw [← geom.tsum_eq]
    exact summable.tsum_le_tsum compare geom.summable
  have tailPos : 0 < tail := q₀.trans_le lower
  have mu := friction_coefficient_pos
  have theta : gaussianTheta = 1 + 2 * tail := gaussian_theta_tail
  have denom : 0 < 1 + 2 * tail := by linarith
  rw [gaussian_lattice_normalization, theta]
  constructor
  · exact (div_lt_iff₀ denom).mpr (by nlinarith)
  · calc
      _ = 2 * tail / (1 + 2 * tail) := by
        field_simp
        ring
      _ ≤ 2 * tail := (div_le_iff₀ denom).mpr (by nlinarith)
      _ ≤ _ := by rw [div_eq_mul_inv, mul_assoc]; linarith

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.friction_coefficient_pos
#print axioms QBDMathlib.Ch04.gaussian_lattice_poisson
#print axioms QBDMathlib.Ch04.gaussian_lattice_normalization
#print axioms QBDMathlib.Ch04.gaussian_lattice_friction_bound
