module

public import QBDMathlib.Ch05.Defs
public import QBDMathlib.Ch05.GaussianEntropy
public import Mathlib.LinearAlgebra.Matrix.SchurComplement

@[expose] public section

open Matrix MeasureTheory ProbabilityTheory WithLp
open scoped BigOperators MatrixOrder Matrix.Norms.L2Operator

namespace QBDMathlib.Ch05

/-- Log-determinant reduction once the Gaussian entropy and normalized Schur
determinant identities are available. -/
theorem gaussian_mutual_information {J : Type*} [Fintype J]
    (singular : J → ℝ) (cap information detRatio : ℝ)
    (nonneg : ∀ j, 0 ≤ singular j) (bounded : ∀ j, singular j ≤ cap)
    (capNonneg : 0 ≤ cap) (capSmall : cap < 1)
    (entropyIdentity : information = -(1 / 2) * Real.log detRatio)
    (schurIdentity : detRatio = ∏ j, (1 - singular j ^ 2)) :
    information = -(1 / 2) * ∑ j, Real.log (1 - singular j ^ 2) ∧
      information ≤ (∑ j, singular j ^ 2) / (2 * (1 - cap ^ 2)) := by
  have capPow : cap ^ 2 < 1 := by nlinarith
  have pos (j : J) : 0 < 1 - singular j ^ 2 := by
    have h := pow_le_pow_left₀ (nonneg j) (bounded j) 2
    linarith
  rw [schurIdentity, Real.log_prod (fun j _ => (pos j).ne')] at entropyIdentity
  refine ⟨entropyIdentity, ?_⟩
  have term (j : J) : -Real.log (1 - singular j ^ 2) ≤ singular j ^ 2 / (1 - cap ^ 2) := by
    have lb := Real.log_le_sub_one_of_pos (inv_pos.mpr (pos j))
    rw [Real.log_inv] at lb
    have calcEq : (1 - singular j ^ 2)⁻¹ - 1 = singular j ^ 2 / (1 - singular j ^ 2) := by
      field_simp [(pos j).ne']
      ring
    rw [calcEq] at lb
    exact lb.trans (div_le_div_of_nonneg_left (sq_nonneg _) (by linarith)
      (by linarith [pow_le_pow_left₀ (nonneg j) (bounded j) 2]))
  have sum := Finset.sum_le_sum (s := (Finset.univ : Finset J)) (fun j _ => term j)
  rw [Finset.sum_neg_distrib, ← Finset.sum_div] at sum
  rw [entropyIdentity, mul_comm (2 : ℝ), div_mul_eq_div_div]
  linarith

/-- For the whitened block covariance, the Schur complement is the identity
minus the Gram matrix. Any diagonalization of that Gram matrix provides the
determinant as the product of one minus its eigenvalues. -/
theorem whitened_covariance_determinant {I J : Type*} [Fintype I] [Fintype J]
    [DecidableEq I] [DecidableEq J] (M : Matrix I J ℝ) (P Q : Matrix J J ℝ)
    (singular : J → ℝ) (inverse : P * Q = 1)
    (diagonalization : M.transpose * M =
      P * Matrix.diagonal (fun j => singular j ^ 2) * Q) :
    (Matrix.fromBlocks (1 : Matrix I I ℝ) M M.transpose (1 : Matrix J J ℝ)).det =
      ∏ j, (1 - singular j ^ 2) := by
  have conjugate :
      (1 : Matrix J J ℝ) - M.transpose * M =
        P * Matrix.diagonal (fun j => 1 - singular j ^ 2) * Q := by
    have h := Matrix.diagonal_sub (fun _ : J => (1 : ℝ)) (fun j => singular j ^ 2)
    rw [Matrix.diagonal_one] at h
    change (1 : Matrix J J ℝ) - Matrix.diagonal (fun j => singular j ^ 2) =
      Matrix.diagonal (fun j => 1 - singular j ^ 2) at h
    rw [← h, mul_sub, Matrix.mul_one, sub_mul, inverse, diagonalization]
  have detInverse : P.det * Q.det = 1 := by rw [← Matrix.det_mul, inverse, Matrix.det_one]
  rw [Matrix.det_fromBlocks_one₁₁, conjugate, Matrix.det_mul, Matrix.det_mul,
    Matrix.det_diagonal, mul_right_comm, detInverse, one_mul]

private theorem log_gaussian_det_product {K : Type*} [Fintype K] [DecidableEq K]
    (A : Matrix K K ℝ) (ha : IsUnit A.det) :
    Real.log ((2 * Real.pi * Real.exp 1) ^ Fintype.card K * (A * A.transpose).det) =
      (Fintype.card K : ℝ) * Real.log (2 * Real.pi * Real.exp 1) +
        Real.log (A * A.transpose).det := by
  have base : 0 < 2 * Real.pi * Real.exp 1 := by positivity
  rw [Real.log_mul (pow_ne_zero _ base.ne') (by simp [ha.ne_zero]), Real.log_pow]

/-- The entropy difference is the log of the covariance determinant ratio.
The whitened cross block is M, with C = L * M * Rᵀ. -/
theorem gaussian_block_entropy_identity {I J : Type*} [Fintype I] [Fintype J]
    [DecidableEq I] [DecidableEq J] (L : Matrix I I ℝ) (R : Matrix J J ℝ)
    (joint : Matrix (I ⊕ J) (I ⊕ J) ℝ) (M : Matrix I J ℝ)
    (hL : IsUnit L.det) (hR : IsUnit R.det) (hJoint : IsUnit joint.det)
    (covariance : joint * joint.transpose =
      fromBlocks (L * L.transpose) (L * M * R.transpose)
        (R * M.transpose * L.transpose) (R * R.transpose)) :
    (gaussianFactorEntropy L + gaussianFactorEntropy R - gaussianFactorEntropy joint =
      -(1 / 2) * Real.log ((fromBlocks (1 : Matrix I I ℝ) M M.transpose
        (1 : Matrix J J ℝ)).det)) ∧
    (gaussianFactorEntropy L + gaussianFactorEntropy R - gaussianFactorEntropy joint =
      -(1 / 2) * Real.log ((joint * joint.transpose).det /
        ((L * L.transpose).det * (R * R.transpose).det))) := by
  let B := fromBlocks (1 : Matrix I I ℝ) M M.transpose (1 : Matrix J J ℝ)
  let S := fromBlocks L 0 0 R
  have congruence : joint * joint.transpose = S * B * S.transpose := by
    rw [covariance]
    simp [S, B, fromBlocks_transpose, fromBlocks_multiply]
  have detS : S.det = L.det * R.det := Matrix.det_fromBlocks_zero₂₁ _ _ _
  have detCong := congrArg Matrix.det congruence
  rw [Matrix.det_mul, Matrix.det_transpose, Matrix.det_mul, Matrix.det_mul,
    Matrix.det_transpose, detS] at detCong
  have posB : 0 < B.det := by
    have jpos : 0 < joint.det * joint.det := mul_self_pos.mpr hJoint.ne_zero
    have spos : 0 < (L.det * R.det) * (L.det * R.det) := mul_self_pos.mpr (mul_ne_zero hL.ne_zero hR.ne_zero)
    by_contra! no
    have bad := mul_nonpos_of_nonneg_of_nonpos spos.le no
    nlinarith only [bad, detCong, jpos, show (L.det * R.det) * B.det * (L.det * R.det) =
      (L.det * R.det * (L.det * R.det)) * B.det by ring]
  have hlog : Real.log (joint * joint.transpose).det =
      Real.log (L * L.transpose).det + Real.log (R * R.transpose).det + Real.log B.det := by
    have h : (joint * joint.transpose).det = (L * L.transpose).det * (R * R.transpose).det * B.det := by
      simp only [Matrix.det_mul, Matrix.det_transpose]
      linear_combination detCong
    have pL : 0 < (L * L.transpose).det := by
      rw [Matrix.det_mul, Matrix.det_transpose]
      exact mul_self_pos.mpr hL.ne_zero
    have pR : 0 < (R * R.transpose).det := by
      rw [Matrix.det_mul, Matrix.det_transpose]
      exact mul_self_pos.mpr hR.ne_zero
    rw [h, Real.log_mul (mul_pos pL pR).ne' posB.ne', Real.log_mul pL.ne' pR.ne']
  have ratio : B.det = (joint * joint.transpose).det /
      ((L * L.transpose).det * (R * R.transpose).det) := by
    apply (eq_div_iff (by simp [Matrix.det_mul, Matrix.det_transpose, hL.ne_zero, hR.ne_zero])).mpr
    simp only [Matrix.det_mul, Matrix.det_transpose]
    linear_combination -detCong
  suffices identity : gaussianFactorEntropy L + gaussianFactorEntropy R - gaussianFactorEntropy joint =
      -(1 / 2) * Real.log B.det by
    exact ⟨identity, ratio ▸ identity⟩
  rw [gaussian_factor_entropy _ hL, gaussian_factor_entropy _ hR,
    gaussian_factor_entropy _ hJoint]
  rw [log_gaussian_det_product L hL, log_gaussian_det_product R hR,
    log_gaussian_det_product joint hJoint,
    Fintype.card_sum, Nat.cast_add, hlog]
  ring

/-- Gaussian block mutual information and its singular-value bound, derived
from the Gaussian entropies and the Schur determinant. -/
theorem gaussian_block_mutual_information {I J : Type*} [Fintype I] [Fintype J]
    [DecidableEq I] [DecidableEq J] (L : Matrix I I ℝ) (R : Matrix J J ℝ)
    (joint : Matrix (I ⊕ J) (I ⊕ J) ℝ) (M : Matrix I J ℝ)
    (hL : IsUnit L.det) (hR : IsUnit R.det) (hJoint : IsUnit joint.det)
    (covariance : joint * joint.transpose =
      fromBlocks (L * L.transpose) (L * M * R.transpose)
        (R * M.transpose * L.transpose) (R * R.transpose))
    (P Q : Matrix J J ℝ) (singular : J → ℝ) (inverse : P * Q = 1)
    (diagonalization : M.transpose * M = P * Matrix.diagonal (fun j => singular j ^ 2) * Q)
    (cap : ℝ) (nonneg : ∀ j, 0 ≤ singular j) (bounded : ∀ j, singular j ≤ cap)
    (capNonneg : 0 ≤ cap) (capSmall : cap < 1) :
    (let information := gaussianFactorEntropy L + gaussianFactorEntropy R - gaussianFactorEntropy joint
     information = -(1 / 2) * ∑ j, Real.log (1 - singular j ^ 2) ∧
        information ≤ (∑ j, singular j ^ 2) / (2 * (1 - cap ^ 2))) :=
  gaussian_mutual_information singular cap _ _ nonneg bounded capNonneg capSmall
    (gaussian_block_entropy_identity L R joint M hL hR hJoint covariance).1
    (whitened_covariance_determinant M P Q singular inverse diagonalization)

/-- Positive-definite covariance matrices have the stated differential entropy.
In Euclidean coordinates the factor law is Mathlib's centered multivariate Gaussian. -/
theorem multivariate_gaussian_entropy {I : Type*} [Fintype I] [DecidableEq I]
    (cov : Matrix I I ℝ) (positive : cov.PosDef) :
    gaussianFactorEntropy (CFC.sqrt cov) =
      Real.log ((2 * Real.pi * Real.exp 1) ^ Fintype.card I * cov.det) / 2 ∧
    (gaussianFactorLaw (CFC.sqrt cov)).map (toLp 2) = multivariateGaussian 0 cov := by
  have mulEq : CFC.sqrt cov * CFC.sqrt cov = cov :=
    CFC.sqrt_mul_sqrt_self cov positive.posSemidef.nonneg
  have sym : (CFC.sqrt cov).transpose = CFC.sqrt cov := by
    have h := (CFC.sqrt_nonneg cov).isSelfAdjoint
    simpa [IsSelfAdjoint, Matrix.star_eq_conjTranspose] using h
  have factor : CFC.sqrt cov * (CFC.sqrt cov).transpose = cov := by rw [sym, mulEq]
  have hcov := (Matrix.isUnit_iff_isUnit_det cov).mp positive.isUnit
  have inv : IsUnit (CFC.sqrt cov).det := by
    apply isUnit_of_mul_isUnit_left
    rwa [← det_mul, mulEq]
  refine ⟨?_, ?_⟩
  · rw [gaussian_factor_entropy _ inv, factor]
  · unfold gaussianFactorLaw multivariateGaussian
    simp only [zero_add]
    rw [← map_pi_eq_stdGaussian, Measure.map_map (by fun_prop) (by fun_prop),
      Measure.map_map (by fun_prop) (by fun_prop)]
    congr 1

theorem gram_posSemidef {I J : Type*} [Fintype I] (M : Matrix I J ℝ) :
    (M.transpose * M).PosSemidef := by
  simpa only [Matrix.conjTranspose_eq_transpose_of_trivial] using
    Matrix.posSemidef_conjTranspose_mul_self M

theorem whitened_covariance_determinant_spectral {I J : Type*} [Fintype I] [Fintype J]
    [DecidableEq I] [DecidableEq J] (M : Matrix I J ℝ) :
    let hGram := (gram_posSemidef M).isHermitian
    let σ (j : J) := Real.sqrt (hGram.eigenvalues j)
    (fromBlocks (1 : Matrix I I ℝ) M M.transpose (1 : Matrix J J ℝ)).det =
      ∏ j, (1 - σ j ^ 2) := by
  dsimp only
  let hGram := (gram_posSemidef M).isHermitian
  apply whitened_covariance_determinant M
    (↑hGram.eigenvectorUnitary) (↑(star hGram.eigenvectorUnitary))
  · exact Unitary.coe_mul_star_self _
  · simp_rw [Real.sq_sqrt ((gram_posSemidef M).eigenvalues_nonneg _)]
    simpa only [Unitary.conjStarAlgAut_apply, Unitary.coe_star, RCLike.ofReal_real_eq_id, Function.id_comp]
      using hGram.spectral_theorem

theorem gaussian_block_mutual_information_spectral {I J : Type*} [Fintype I] [Fintype J]
    [DecidableEq I] [DecidableEq J] (L : Matrix I I ℝ) (R : Matrix J J ℝ)
    (joint : Matrix (I ⊕ J) (I ⊕ J) ℝ) (M : Matrix I J ℝ)
    (hL : IsUnit L.det) (hR : IsUnit R.det) (hJoint : IsUnit joint.det)
    (covariance : joint * joint.transpose =
      fromBlocks (L * L.transpose) (L * M * R.transpose)
        (R * M.transpose * L.transpose) (R * R.transpose))
    (cap : ℝ) (capNonneg : 0 ≤ cap) (capSmall : cap < 1) :
    let hGram := (gram_posSemidef M).isHermitian
    let σ (j : J) := Real.sqrt (hGram.eigenvalues j)
    (∀ j, σ j ≤ cap) →
      let information := gaussianFactorEntropy L + gaussianFactorEntropy R - gaussianFactorEntropy joint
      information = -(1 / 2) * ∑ j, Real.log (1 - σ j ^ 2) ∧
        information ≤ (∑ j, σ j ^ 2) / (2 * (1 - cap ^ 2)) := by
  intro hGram σ bounded information
  exact gaussian_mutual_information σ cap information _ (fun _ => Real.sqrt_nonneg _)
    bounded capNonneg capSmall
    (gaussian_block_entropy_identity L R joint M hL hR hJoint covariance).1
    (whitened_covariance_determinant_spectral M)

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.gaussian_mutual_information
#print axioms QBDMathlib.Ch05.whitened_covariance_determinant
#print axioms QBDMathlib.Ch05.gaussian_block_entropy_identity
#print axioms QBDMathlib.Ch05.whitened_covariance_determinant_spectral
#print axioms QBDMathlib.Ch05.gaussian_block_mutual_information_spectral
