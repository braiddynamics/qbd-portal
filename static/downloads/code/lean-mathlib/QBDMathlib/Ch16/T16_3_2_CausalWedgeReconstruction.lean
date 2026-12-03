module

public import QBDMathlib.Ch16.L16_3_3_AdSRindlerModes
public import QBDMathlib.Ch16.L16_3_4_FiniteModeInversion

@[expose] public section

namespace QBDMathlib.Ch16
open Matrix Filter
open scoped Topology

theorem causal_wedge_reconstruction [Fintype M] [Fintype N] [DecidableEq N]
    (S : RetainedSVD M N r) (u c : N → ℂ) (δb : M → ℂ)
    (hu : u ᵥ* (1 - S.pseudoInverse * S.sample) = 0)
    {σmin : ℝ} (hs : 0 < σmin) (hmin : ∀ j, σmin ≤ S.σ j) :
    let K := u ᵥ* S.pseudoInverse
    let b := S.sample *ᵥ c
    K ⬝ᵥ b = u ⬝ᵥ c ∧
      ‖K ⬝ᵥ (b + δb) - u ⬝ᵥ c‖ ≤ (modeNorm u / σmin) * modeNorm δb := by
  dsimp only
  have h : (u ᵥ* S.pseudoInverse) ⬝ᵥ (S.sample *ᵥ c) = u ⬝ᵥ c := by
    rw [dotProduct_mulVec, S.exact_decoder u hu]
  refine ⟨h, ?_⟩
  rw [dotProduct_add, h, add_sub_cancel_left]
  exact (mode_dot_bound _ δb).trans
    (mul_le_mul_of_nonneg_right (S.decoder_stability u hs hmin) (modeNorm_nonneg _))

theorem causal_wedge_rank_zero [Fintype M] [Fintype N] [DecidableEq N]
    (S : RetainedSVD M N 0) (u : N → ℂ)
    (hu : u ᵥ* (1 - S.pseudoInverse * S.sample) = 0) :
    u = 0 ∧ ∀ b : M → ℂ, (u ᵥ* S.pseudoInverse) ⬝ᵥ b = 0 := by
  have h := S.exact_decoder u hu
  rw [S.sample_rank_zero, vecMul_zero] at h
  subst u
  simp

theorem causal_wedge_reconstruction_of_limits [Fintype M] {n r : ℕ}
    (S : RetainedSVD M (Fin n) r) (Δ : ℝ) (f : M → Fin n → ℝ → ℂ)
    (hf : ∀ i j, Tendsto (fun x : ℝ => ((x ^ Δ : ℝ) : ℂ) * f i j x)
      atTop (𝓝 (S.sample i j)))
    (u c : Fin n → ℂ) (δb : M → ℂ)
    (hu : u ᵥ* (1 - S.pseudoInverse * S.sample) = 0)
    {σmin : ℝ} (hs : 0 < σmin) (hmin : ∀ j, σmin ≤ S.σ j) :
    let K := u ᵥ* S.pseudoInverse
    let b := S.sample *ᵥ c
    (∀ i, Tendsto (fun x : ℝ => ((x ^ Δ : ℝ) : ℂ) * ∑ j, c j * f i j x) atTop (𝓝 (b i))) ∧
      K ⬝ᵥ b = u ⬝ᵥ c ∧
      ‖K ⬝ᵥ (b + δb) - u ⬝ᵥ c‖ ≤ (modeNorm u / σmin) * modeNorm δb := by
  refine ⟨fun i => ?_, causal_wedge_reconstruction S u c δb hu hs hmin⟩
  exact boundary_mode_sum Δ (f i) (S.sample i) c (hf i)

end QBDMathlib.Ch16
