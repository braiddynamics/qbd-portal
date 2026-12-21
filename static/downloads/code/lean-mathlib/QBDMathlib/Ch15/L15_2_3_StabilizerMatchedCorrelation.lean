module

public import QBDMathlib.Ch15.L15_1_5_BellStabilizerCertification

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.Matrix
open QBDMathlib.Core.QuantumGates
open Matrix
open scoped BigOperators

theorem correlation_persistence {c A r : ℂ} {c₀ η : ℝ}
    (hc : c₀ ≤ ‖c‖) (hr : ‖r‖ ≤ η * ‖A‖) :
    (c₀ - η) * ‖A‖ ≤ ‖c * A + r‖ := by
  have ht := norm_add_le (c * A + r) (-r)
  rw [add_neg_cancel_right, norm_neg, norm_mul] at ht
  have hm := mul_le_mul_of_nonneg_right hc (norm_nonneg A)
  rw [sub_mul]
  linarith

theorem bell_normalized : star phiPlus ⬝ᵥ phiPlus = 1 := by
  norm_num [dotProduct, phiPlus, Fintype.sum_prod_type, Fin.sum_univ_two,
    bellScale_star, bellScale_conj, bellScale_mul_self, mul_comm]

theorem bell_expect_XX : expectation phiPlus XX = 1 := by
  rw [expectation, phiPlus_XX, bell_normalized]
theorem bell_expect_ZZ : expectation phiPlus ZZ = 1 := by
  rw [expectation, phiPlus_ZZ, bell_normalized]

theorem bell_expect_XZ : expectation phiPlus (tensor pauliX pauliZ) = 0 := by
  norm_num [expectation, tensor, Matrix.kroneckerMap_apply, pauliX, pauliZ, phiPlus,
    Matrix.mulVec, dotProduct, Fintype.sum_prod_type, Fin.sum_univ_two]

theorem bell_expect_ZX : expectation phiPlus (tensor pauliZ pauliX) = 0 := by
  norm_num [expectation, tensor, Matrix.kroneckerMap_apply, pauliX, pauliZ, phiPlus,
    Matrix.mulVec, dotProduct, Fintype.sum_prod_type, Fin.sum_univ_two]

private theorem adjoint_dot {n : Type*} [Fintype n]
    (G : Matrix n n ℂ) (ψ v : n → ℂ) :
    star (G *ᵥ ψ) ⬝ᵥ v = star ψ ⬝ᵥ (star G *ᵥ v) := by
  simp only [dotProduct, Matrix.mulVec, Pi.star_apply, Matrix.star_apply, star_sum, star_mul]
  simp_rw [Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring

theorem anticommuting_expectation_zero {n : Type*} [Fintype n]
    (G P : Matrix n n ℂ) (ψ : n → ℂ) (hG : star G = G)
    (hψ : G *ᵥ ψ = ψ) (h : G * P = -(P * G)) :
    expectation ψ P = 0 := by
  have e := adjoint_dot G ψ (P *ᵥ ψ)
  rw [hψ, hG, Matrix.mulVec_mulVec, h, Matrix.neg_mulVec, ← Matrix.mulVec_mulVec, hψ,
    dotProduct_neg] at e
  unfold expectation
  linear_combination (1 / 2 : ℂ) * e

end QBDMathlib.Ch15
