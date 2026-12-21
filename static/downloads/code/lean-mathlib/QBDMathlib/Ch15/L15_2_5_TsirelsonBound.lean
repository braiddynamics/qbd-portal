module

public import QBDMathlib.Ch15.L15_2_3_StabilizerMatchedCorrelation
public import QBDMathlib.Ch15.L15_2_4_LandauOperatorIdentity
public import Mathlib.Analysis.InnerProductSpace.Adjoint

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.Matrix
open QBDMathlib.Core.QuantumGates
open Matrix QBD.Ch15
open scoped BigOperators

theorem involution_norm_le_one {A : Type*} [NormedRing A] [StarRing A] [CStarRing A]
    [NormOneClass A] (a : A) (ha : star a = a) (h : a * a = 1) : ‖a‖ ≤ 1 := by
  have e := CStarRing.norm_star_mul_self (x := a)
  rw [ha, h, norm_one] at e
  nlinarith [norm_nonneg a]

theorem commutator_norm_le_two {A : Type*} [NormedRing A] (a b : A)
    (ha : ‖a‖ ≤ 1) (hb : ‖b‖ ≤ 1) : ‖QBD.Ch15.commutator a b‖ ≤ 2 := by
  have ab := (norm_mul_le a b).trans (mul_le_mul ha hb (norm_nonneg b) zero_le_one)
  have ba := (norm_mul_le b a).trans (mul_le_mul hb ha (norm_nonneg a) zero_le_one)
  unfold QBD.Ch15.commutator
  linarith [norm_sub_le (a * b) (b * a)]

theorem tsirelson_norm {A : Type*} [NormedRing A] [StarRing A] [CStarRing A] [NormOneClass A]
    (a₁ a₂ b₁ b₂ : A) (sa₁ : star a₁ = a₁) (sa₂ : star a₂ = a₂)
    (sb₁ : star b₁ = b₁) (sb₂ : star b₂ = b₂)
    (ha₁ : a₁ * a₁ = 1) (ha₂ : a₂ * a₂ = 1)
    (hb₁ : b₁ * b₁ = 1) (hb₂ : b₂ * b₂ = 1)
    (h₁₁ : a₁ * b₁ = b₁ * a₁) (h₁₂ : a₁ * b₂ = b₂ * a₁)
    (h₂₁ : a₂ * b₁ = b₁ * a₂) (h₂₂ : a₂ * b₂ = b₂ * a₂) :
    ‖chsh a₁ a₂ b₁ b₂‖ ≤ 2 * Real.sqrt 2 := by
  have sa : star (chsh a₁ a₂ b₁ b₂) = chsh a₁ a₂ b₁ b₂ := by
    simp only [chsh, star_add, star_sub, star_mul, sa₁, sa₂, sb₁, sb₂,
      mul_add, mul_sub, h₁₁, h₁₂, h₂₁, h₂₂]
  have hA := commutator_norm_le_two a₁ a₂
    (involution_norm_le_one a₁ sa₁ ha₁) (involution_norm_le_one a₂ sa₂ ha₂)
  have hB := commutator_norm_le_two b₁ b₂
    (involution_norm_le_one b₁ sb₁ hb₁) (involution_norm_le_one b₂ sb₂ hb₂)
  have two : ‖(1 + 1 : A)‖ ≤ 2 := by simpa [norm_one, one_add_one_eq_two] using norm_add_le (1 : A) 1
  have four : ‖(4 * 1 : A)‖ ≤ 4 := by
    rw [mul_one, show (4 : A) = (1 + 1) + (1 + 1) by norm_num]
    linarith [norm_add_le (1 + 1 : A) (1 + 1)]
  have hsq : ‖chsh a₁ a₂ b₁ b₂‖ * ‖chsh a₁ a₂ b₁ b₂‖ ≤ 8 := by
    rw [← CStarRing.norm_star_mul_self, sa,
      landau_identity _ _ _ _ ha₁ ha₂ hb₁ hb₂ h₁₁ h₁₂ h₂₁ h₂₂]
    have hm := (norm_mul_le (QBD.Ch15.commutator a₁ a₂) (QBD.Ch15.commutator b₁ b₂)).trans
      (mul_le_mul hA hB (norm_nonneg _) (by norm_num))
    linarith [norm_sub_le (4 * 1 : A) (QBD.Ch15.commutator a₁ a₂ * QBD.Ch15.commutator b₁ b₂)]
  have hr := Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)
  by_contra! bad
  nlinarith [norm_nonneg (chsh a₁ a₂ b₁ b₂), Real.sqrt_nonneg 2,
    mul_pos (sub_pos.mpr bad) (show 0 < ‖chsh a₁ a₂ b₁ b₂‖ + 2 * Real.sqrt 2 by positivity)]

theorem unit_vector_operator_bound {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (T : H →L[ℂ] H) {v : H} (hv : ‖v‖ = 1) :
    ‖inner ℂ v (T v)‖ ≤ ‖T‖ := by
  simpa [hv] using (norm_inner_le_norm (𝕜 := ℂ) v (T v)).trans
    (mul_le_mul_of_nonneg_left (T.le_opNorm v) (norm_nonneg v))

theorem convex_expectation_bound {ι H : Type*} [Fintype ι] [NormedAddCommGroup H]
    [InnerProductSpace ℂ H] (T : H →L[ℂ] H) (p : ι → ℝ) (ψ : ι → H)
    (hp : ∀ i, 0 ≤ p i) (hp₁ : ∑ i, p i = 1) (hψ : ∀ i, ‖ψ i‖ = 1)
    (hT : ‖T‖ ≤ 2 * Real.sqrt 2) :
    ‖∑ i, (p i : ℂ) * inner ℂ (ψ i) (T (ψ i))‖ ≤ 2 * Real.sqrt 2 := by
  apply (norm_sum_le _ _).trans
  calc
    _ ≤ ∑ i, p i * (2 * Real.sqrt 2) := by
      apply Finset.sum_le_sum
      intro i _
      rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (hp i)]
      exact mul_le_mul_of_nonneg_left ((unit_vector_operator_bound T (hψ i)).trans hT) (hp i)
    _ = _ := by rw [← Finset.sum_mul, hp₁, one_mul]

noncomputable def bob₁ : OneQubit := bellScale • (pauliZ + pauliX)
noncomputable def bob₂ : OneQubit := bellScale • (pauliZ - pauliX)

theorem bob_observables :
    star bob₁ = bob₁ ∧ star bob₂ = bob₂ ∧ bob₁ * bob₁ = 1 ∧ bob₂ * bob₂ = 1 := by
  have halfTwice : (1 / 2 : ℂ) • (1 + 1 : OneQubit) = 1 := by
    rw [← two_smul ℂ, smul_smul]
    norm_num
  refine ⟨by simp [bob₁, star_smul, bellScale_star, pauliZ_star, pauliX_star],
    by simp [bob₂, star_smul, bellScale_star, pauliZ_star, pauliX_star], ?_, ?_⟩
  · rw [bob₁, Matrix.smul_mul, Matrix.mul_smul, smul_smul, bellScale_mul_self]
    simp only [Matrix.add_mul, Matrix.mul_add, pauliZ_sq, pauliX_sq, pauliZ_mul_X]
    convert halfTwice using 2
    abel
  · rw [bob₂, Matrix.smul_mul, Matrix.mul_smul, smul_smul, bellScale_mul_self]
    simp only [Matrix.sub_mul, Matrix.mul_sub, pauliZ_sq, pauliX_sq, pauliZ_mul_X]
    convert halfTwice using 2
    abel

private theorem exp_add (A B : TwoQubit) :
    expectation phiPlus (A + B) = expectation phiPlus A + expectation phiPlus B := by
  simp [expectation, Matrix.add_mulVec, dotProduct_add]

private theorem exp_sub (A B : TwoQubit) :
    expectation phiPlus (A - B) = expectation phiPlus A - expectation phiPlus B := by
  simp [expectation, Matrix.sub_mulVec, dotProduct_sub]

private theorem exp_smul (A : TwoQubit) (c : ℂ) :
    expectation phiPlus (c • A) = c * expectation phiPlus A := by
  simp [expectation, Matrix.smul_mulVec, dotProduct_smul, smul_eq_mul]

theorem bell_correlators :
    expectation phiPlus (tensor pauliZ bob₁) = bellScale ∧
    expectation phiPlus (tensor pauliZ bob₂) = bellScale ∧
    expectation phiPlus (tensor pauliX bob₁) = bellScale ∧
    expectation phiPlus (tensor pauliX bob₂) = -bellScale := by
  have smul (A B : OneQubit) : tensor A (bellScale • B) = bellScale • tensor A B :=
    Matrix.kronecker_smul _ _ _
  have add (A B C : OneQubit) : tensor A (B + C) = tensor A B + tensor A C :=
    Matrix.kronecker_add _ _ _
  have ex : expectation phiPlus (tensor pauliX pauliX) = 1 := bell_expect_XX
  have ez : expectation phiPlus (tensor pauliZ pauliZ) = 1 := bell_expect_ZZ
  simp only [bob₁, bob₂, smul, add, tensor_sub_right, exp_add, exp_sub, exp_smul,
    ex, ez, bell_expect_XZ, bell_expect_ZX]
  simp

theorem bellScale_four : (4 : ℂ) * bellScale = (2 * Real.sqrt 2 : ℝ) := by
  have hs : (0 : ℝ) < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  have hsq := Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)
  have he : 4 * (Real.sqrt 2)⁻¹ = 2 * Real.sqrt 2 := by
    field_simp
    nlinarith
  change (4 : ℂ) * ((Real.sqrt 2 : ℝ) : ℂ)⁻¹ = ((2 * Real.sqrt 2 : ℝ) : ℂ)
  exact_mod_cast he

theorem bell_chsh_score :
    expectation phiPlus (tensor pauliZ bob₁) + expectation phiPlus (tensor pauliZ bob₂) +
      expectation phiPlus (tensor pauliX bob₁) - expectation phiPlus (tensor pauliX bob₂) =
      (2 * Real.sqrt 2 : ℝ) := by
  obtain ⟨h₁, h₂, h₃, h₄⟩ := bell_correlators
  rw [h₁, h₂, h₃, h₄, ← bellScale_four]
  ring

theorem bell_chsh_eigenvector :
    tensorCHSH pauliZ pauliX bob₁ bob₂ *ᵥ phiPlus = (2 * Real.sqrt 2 : ℝ) • phiPlus := by
  have p : bob₁ + bob₂ = (2 * bellScale) • pauliZ := by
    rw [bob₁, bob₂, ← smul_add, mul_comm (2 : ℂ), mul_smul, two_smul]
    congr 1
    abel
  have m : bob₁ - bob₂ = (2 * bellScale) • pauliX := by
    rw [bob₁, bob₂, ← smul_sub, mul_comm (2 : ℂ), mul_smul, two_smul]
    congr 1
    abel
  have smul (A B : OneQubit) : tensor A ((2 * bellScale) • B) = (2 * bellScale) • tensor A B :=
    Matrix.kronecker_smul _ _ _
  have x : tensor pauliX pauliX *ᵥ phiPlus = phiPlus := phiPlus_XX
  have z : tensor pauliZ pauliZ *ᵥ phiPlus = phiPlus := phiPlus_ZZ
  simp only [tensorCHSH, p, m, smul, Matrix.add_mulVec, Matrix.smul_mulVec, x, z, ← add_smul]
  rw [show 2 * bellScale + 2 * bellScale = 4 * bellScale by ring, bellScale_four]
  ext i
  rfl

theorem bell_balanced_marginals (M : OneQubit)
    (h : M = pauliZ ∨ M = pauliX ∨ M = bob₁ ∨ M = bob₂) :
    (M * partialTraceA rhoPhiPlus).trace = 0 ∧ (M * partialTraceB rhoPhiPlus).trace = 0 := by
  rcases h with rfl | rfl | rfl | rfl <;>
    simp [bell_partial_traceA, bell_partial_traceB,
      bob₁, bob₂, Matrix.trace_add, Matrix.trace_sub, pauliX_trace, pauliZ_trace]

end QBDMathlib.Ch15
