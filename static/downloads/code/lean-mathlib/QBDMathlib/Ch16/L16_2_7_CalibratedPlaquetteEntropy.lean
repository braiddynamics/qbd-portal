module

public import QBDMathlib.Ch16.L16_1_4_SchmidtRankCapacity
public import QBDMathlib.Ch16.L16_2_6_GeometricTilingFactor

@[expose] public section

namespace QBDMathlib.Ch16
open Filter
open scoped Topology

theorem binary_plaquette_entropy (N : ℕ) {A ℓ : ℝ} (hℓ : 0 < ℓ)
    (hA : A = 4 * ℓ ^ 2 * N * Real.log 2) :
    shannonEntropy (fun _ : Fin (2 ^ N) => ((2 : ℝ) ^ N)⁻¹) = N * Real.log 2 ∧
    N * Real.log 2 = A / (4 * ℓ ^ 2) := by
  constructor
  · simpa [Real.log_pow] using uniform_entropy (r := 2 ^ N) (by positivity)
  · rw [hA]
    field_simp

theorem binary_assignment_entropy (N : ℕ) :
    let p := fun _ : Fin N → Bool => ((2 : ℝ) ^ N)⁻¹
    (∑ b, p b) = 1 ∧ shannonEntropy p = N * Real.log 2 := by
  classical
  have hc : Fintype.card (Fin N → Bool) = 2 ^ N := by simp
  have hne : (2 : ℝ) ^ N ≠ 0 := by positivity
  dsimp only
  constructor
  · rw [Finset.sum_const, Finset.card_univ, hc, nsmul_eq_mul, Nat.cast_pow]
    simp [hne]
  · rw [shannonEntropy_eq_neg_sum, Finset.sum_const, Finset.card_univ, hc, nsmul_eq_mul,
      Nat.cast_pow, Real.log_inv, Real.log_pow, ← mul_assoc]
    simp [hne]

theorem count_ratio_limit (P N₃ Nf u v : ℕ → ℝ)
    (hP : ∀ j, 0 < P j)
    (h₃ : ∀ j, N₃ j = P j * (1 + u j))
    (hf : ∀ j, Nf j = P j * ((4 * Real.log 2)⁻¹ + v j))
    (hu : Tendsto u atTop (𝓝 0)) (hv : Tendsto v atTop (𝓝 0)) :
    Tendsto (fun j => N₃ j / Nf j) atTop (𝓝 (4 * Real.log 2)) := by
  have hlog : 0 < 4 * Real.log 2 := mul_pos (by norm_num) (Real.log_pos (by norm_num))
  have eq j : N₃ j / Nf j = (1 + u j) / ((4 * Real.log 2)⁻¹ + v j) := by
    rw [h₃, hf, mul_div_mul_left _ _ (hP j).ne']
  simp_rw [eq]
  simpa only [Pi.div_def, add_zero, one_div, inv_inv] using (hu.const_add 1).div (hv.const_add ((4 * Real.log 2)⁻¹))
    (show (4 * Real.log 2)⁻¹ + 0 ≠ 0 by simpa using inv_ne_zero hlog.ne')

end QBDMathlib.Ch16
