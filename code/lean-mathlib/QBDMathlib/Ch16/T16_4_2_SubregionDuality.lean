module

public import QBDMathlib.Ch16.L16_4_4_WedgeOperatorPushing

@[expose] public section

namespace QBDMathlib.Ch16
open QBDMathlib.Core.Matrix
open Matrix

def referenceBlock (τ : Matrix (F × A) (F × A) ℂ) (f f' : F) : Matrix A A ℂ :=
  fun a b => τ (f, a) (f', b)

def referenceRecovery [Fintype L] [Fintype A] [DecidableEq A] (D : ℕ)
    (W : Matrix A (L × Fin D) ℂ) (σ : Matrix L L ℂ)
    (τ : Matrix (F × A) (F × A) ℂ) : Matrix (F × L) (F × L) ℂ :=
  fun i j => wedgeRecovery D W σ (referenceBlock τ i.1 j.1) i.2 j.2

private theorem referenceBlock_left [Fintype F] [DecidableEq F] [Fintype a]
    (W : Matrix A a ℂ) (τ : Matrix (F × a) (F × B) ℂ) (f f' : F) :
    Matrix.of (fun i j => (((1 : Matrix F F ℂ) ⊗ₘ W) * τ) (f, i) (f', j)) =
      W * Matrix.of (fun i j => τ (f, i) (f', j)) := by
  ext i j
  simp only [Matrix.of_apply]
  rw [Matrix.mul_apply, Fintype.sum_prod_type, Matrix.mul_apply]
  simp only [kroneckerMap_apply, Matrix.one_apply, ite_mul, one_mul, zero_mul]
  rw [Finset.sum_eq_single f]
  · simp
  · intro g _ hg
    simp [Ne.symm hg]
  · simp

private theorem referenceBlock_right [Fintype F] [DecidableEq F] [Fintype a]
    (W : Matrix a A ℂ) (τ : Matrix (F × B) (F × a) ℂ) (f f' : F) :
    Matrix.of (fun i j => (τ * ((1 : Matrix F F ℂ) ⊗ₘ W)) (f, i) (f', j)) =
      Matrix.of (fun i j => τ (f, i) (f', j)) * W := by
  ext i j
  simp only [Matrix.of_apply]
  rw [Matrix.mul_apply, Fintype.sum_prod_type, Matrix.mul_apply]
  simp only [kroneckerMap_apply, Matrix.one_apply, ite_mul, mul_ite, one_mul, zero_mul, mul_zero]
  rw [Finset.sum_eq_single f']
  · simp
  · intro g _ hg
    simp [hg]
  · simp

theorem reference_erasure_recovery [Fintype F] [DecidableEq F] [Fintype L] [DecidableEq L]
    [Fintype A] [DecidableEq A] {D : ℕ} (hD : 0 < D)
    (W : Matrix A (L × Fin D) ℂ) (hW : Wᴴ * W = 1) (σ : Matrix L L ℂ)
    (ρ : Matrix (F × L) (F × L) ℂ) :
    let Q := ((D : ℂ)⁻¹ • (1 : Matrix (Fin D) (Fin D) ℂ))
    let X : Matrix (F × (L × Fin D)) (F × (L × Fin D)) ℂ :=
      fun i j => ρ (i.1, i.2.1) (j.1, j.2.1) * Q i.2.2 j.2.2
    referenceRecovery D W σ
      (((1 : Matrix F F ℂ) ⊗ₘ W) * X * ((1 : Matrix F F ℂ) ⊗ₘ Wᴴ)) = ρ := by
  dsimp only
  ext i j
  obtain ⟨f, l⟩ := i
  obtain ⟨f', l'⟩ := j
  let Q := ((D : ℂ)⁻¹ • (1 : Matrix (Fin D) (Fin D) ℂ))
  let X : Matrix (F × (L × Fin D)) (F × (L × Fin D)) ℂ :=
    fun i j => ρ (i.1, i.2.1) (j.1, j.2.1) * Q i.2.2 j.2.2
  let W₀ := ((1 : Matrix F F ℂ) ⊗ₘ W)
  change wedgeRecovery D W σ (Matrix.of (fun i j =>
    (W₀ * X * ((1 : Matrix F F ℂ) ⊗ₘ Wᴴ)) (f, i) (f', j))) l l' = ρ (f, l) (f', l')
  rw [referenceBlock_right]
  unfold W₀
  rw [referenceBlock_left]
  exact congrFun (congrFun (wedgeRecovery_encoded hD W hW σ
    (fun a b => ρ (f, a) (f', b))) l) l'

/-- The reference is included with the retained logical system before encoding. -/
theorem joint_reference_recovery [Fintype F] [DecidableEq F] [Fintype L] [DecidableEq L]
    [Fintype R] [DecidableEq R] [Fintype A] [DecidableEq A] [Fintype Ac]
    {D : ℕ} (hD : 0 < D) (W : Matrix A (L × Fin D) ℂ)
    (V : Matrix Ac (R × Fin D) ℂ) (hW : Wᴴ * W = 1) (hV : Vᴴ * V = 1)
    (σ : Matrix L L ℂ) (ρ : Matrix ((F × L) × R) ((F × L) × R) ℂ) :
    let K := ((1 : Matrix F F ℂ) ⊗ₘ W).submatrix id (Equiv.prodAssoc F L (Fin D))
    let I := cutEncoder D K V
    referenceRecovery D W σ (partialTrace (I * ρ * Iᴴ)) = partialTrace ρ := by
  dsimp only
  let e := Equiv.prodAssoc F L (Fin D)
  let W₀ := ((1 : Matrix F F ℂ) ⊗ₘ W)
  let K := W₀.submatrix id e
  let Q := ((D : ℂ)⁻¹ • (1 : Matrix (Fin D) (Fin D) ℂ))
  let X : Matrix (F × (L × Fin D)) (F × (L × Fin D)) ℂ :=
    fun i j => partialTrace ρ (i.1, i.2.1) (j.1, j.2.1) * Q i.2.2 j.2.2
  change referenceRecovery D W σ
      (partialTrace (cutEncoder D K V * ρ * (cutEncoder D K V)ᴴ)) = partialTrace ρ
  rw [cutEncoder_marginal D K V hV ρ]
  change referenceRecovery D W σ (K * X.submatrix e e * Kᴴ) = partialTrace ρ
  have htransport : K * X.submatrix e e * Kᴴ = W₀ * X * W₀ᴴ := by
    unfold K
    rw [conjTranspose_submatrix, submatrix_mul_equiv, submatrix_mul_equiv, submatrix_id_id]
  rw [htransport]
  unfold W₀
  rw [tensor_adjoint, conjTranspose_one]
  exact reference_erasure_recovery hD W hW σ (partialTrace ρ)

theorem subregion_subregion_duality [Fintype F] [DecidableEq F] [Fintype L] [Fintype R]
    [DecidableEq L] [DecidableEq R] [Fintype A] [Fintype Ac] [DecidableEq A] [DecidableEq Ac]
    {D : ℕ} (hD : 0 < D) (W : Matrix A (L × Fin D) ℂ) (V : Matrix Ac (R × Fin D) ℂ)
    (hW : Wᴴ * W = 1) (hV : Vᴴ * V = 1) (σ : Matrix L L ℂ) (hσ : σ.trace = 1) :
    let E := cutEncoder D W V
    (∀ O : Matrix L L ℂ, (wedgeOperator D W O ⊗ₘ (1 : Matrix Ac Ac ℂ)) * E =
      E * (O ⊗ₘ (1 : Matrix R R ℂ))) ∧
    (∀ Y : Matrix Ac Ac ℂ, Eᴴ * ((1 : Matrix A A ℂ) ⊗ₘ Y) * E =
      (1 : Matrix L L ℂ) ⊗ₘ ((D : ℂ)⁻¹ • partialTrace (Vᴴ * Y * V))) ∧
    (∀ τ : Matrix A A ℂ, (wedgeRecovery D W σ τ).trace = τ.trace) ∧
    (∀ ρ : Matrix ((F × L) × R) ((F × L) × R) ℂ,
      let K := ((1 : Matrix F F ℂ) ⊗ₘ W).submatrix id (Equiv.prodAssoc F L (Fin D))
      let I := cutEncoder D K V
      referenceRecovery D W σ (partialTrace (I * ρ * Iᴴ)) = partialTrace ρ) :=
  ⟨wedge_intertwines D W V hW, complement_compression D W V hW,
    wedgeRecovery_trace D W σ hσ, joint_reference_recovery hD W V hW hV σ⟩

end QBDMathlib.Ch16
