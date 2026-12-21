module

public import QBD.Ch16.L16_4_4_OperatorPushingCore
public import QBDMathlib.Ch16.L16_4_3_ComplementErasureDecoupling

@[expose] public section

namespace QBDMathlib.Ch16
open QBDMathlib.Core.Matrix
open Matrix

def wedgeOperator [Fintype L] (D : ℕ) (W : Matrix A (L × Fin D) ℂ)
    (O : Matrix L L ℂ) : Matrix A A ℂ :=
  W * (O ⊗ₘ (1 : Matrix (Fin D) (Fin D) ℂ)) * Wᴴ

theorem appendBell_intertwines [Fintype L] [Fintype R] [DecidableEq L] [DecidableEq R]
    (D : ℕ) (O : Matrix L L ℂ) :
    ((O ⊗ₘ (1 : Matrix (Fin D) (Fin D) ℂ)) ⊗ₘ (1 : Matrix (R × Fin D) (R × Fin D) ℂ)) *
      appendBell D =
      (appendBell D : Matrix ((L × Fin D) × (R × Fin D)) (L × R) ℂ) *
        (O ⊗ₘ (1 : Matrix R R ℂ)) := by
  ext i j
  obtain ⟨⟨l, a⟩, ⟨s, b⟩⟩ := i
  obtain ⟨l', s'⟩ := j
  simp only [Matrix.mul_apply, Fintype.sum_prod_type, kroneckerMap_apply, Matrix.one_apply,
    Prod.mk.injEq, appendBell, ite_and, mul_ite, ite_mul, mul_one, mul_zero, zero_mul]
  simp [Finset.sum_ite_eq, eq_comm, mul_comm]

theorem wedge_intertwines [Fintype L] [Fintype R] [Fintype A] [Fintype Ac]
    [DecidableEq L] [DecidableEq R] [DecidableEq Ac]
    (D : ℕ) (W : Matrix A (L × Fin D) ℂ) (V : Matrix Ac (R × Fin D) ℂ)
    (hW : Wᴴ * W = 1) (O : Matrix L L ℂ) :
    (wedgeOperator D W O ⊗ₘ (1 : Matrix Ac Ac ℂ)) * cutEncoder D W V =
      cutEncoder D W V * (O ⊗ₘ (1 : Matrix R R ℂ)) := by
  unfold cutEncoder wedgeOperator
  rw [← Matrix.mul_assoc, ← mul_kronecker_mul, Matrix.one_mul,
    Matrix.mul_assoc _ Wᴴ W, hW, Matrix.mul_one]
  have h := mul_kronecker_mul W (O ⊗ₘ (1 : Matrix (Fin D) (Fin D) ℂ)) V
    (1 : Matrix (R × Fin D) (R × Fin D) ℂ)
  rw [Matrix.mul_one] at h
  rw [h, Matrix.mul_assoc, appendBell_intertwines, ← Matrix.mul_assoc]

def wedgeRecovery [Fintype L] [Fintype A] [DecidableEq A] (D : ℕ)
    (W : Matrix A (L × Fin D) ℂ) (σ : Matrix L L ℂ) (τ : Matrix A A ℂ) :
    Matrix L L ℂ :=
  partialTrace (Wᴴ * τ * W) + ((1 - W * Wᴴ) * τ).trace • σ

theorem wedgeRecovery_trace [Fintype L] [Fintype A] [DecidableEq A] (D : ℕ)
    (W : Matrix A (L × Fin D) ℂ) (σ : Matrix L L ℂ) (hσ : σ.trace = 1)
    (τ : Matrix A A ℂ) : (wedgeRecovery D W σ τ).trace = τ.trace := by
  rw [wedgeRecovery, trace_add, trace_partialTrace, trace_smul, hσ, smul_eq_mul, mul_one,
    trace_mul_comm, ← Matrix.mul_assoc, Matrix.sub_mul, Matrix.one_mul, trace_sub]
  abel

theorem wedgeRecovery_encoded [Fintype L] [Fintype A] [DecidableEq A] [DecidableEq L]
    {D : ℕ} (hD : 0 < D) (W : Matrix A (L × Fin D) ℂ) (hW : Wᴴ * W = 1)
    (σ ρ : Matrix L L ℂ) :
    wedgeRecovery D W σ (W * (ρ ⊗ₘ ((D : ℂ)⁻¹ • (1 : Matrix (Fin D) (Fin D) ℂ))) * Wᴴ) = ρ := by
  let X := ρ ⊗ₘ ((D : ℂ)⁻¹ • (1 : Matrix (Fin D) (Fin D) ℂ))
  have hkill : (1 - W * Wᴴ) * W = 0 := by
    rw [Matrix.sub_mul, Matrix.one_mul, Matrix.mul_assoc, hW, Matrix.mul_one, sub_self]
  have hadd : Wᴴ * (W * X * Wᴴ) * W = X := by
    simp only [← Matrix.mul_assoc]
    rw [hW, Matrix.one_mul, Matrix.mul_assoc, hW, Matrix.mul_one]
  have hzero : (1 - W * Wᴴ) * (W * X * Wᴴ) = 0 := by
    simp only [← Matrix.mul_assoc, hkill, Matrix.zero_mul]
  change partialTrace (Wᴴ * (W * X * Wᴴ) * W) +
    ((1 - W * Wᴴ) * (W * X * Wᴴ)).trace • σ = ρ
  rw [hadd, hzero, trace_zero, zero_smul, add_zero]
  dsimp only [X]
  rw [partialTrace_tensor_right, trace_smul, trace_one, Fintype.card_fin, smul_eq_mul,
    inv_mul_cancel₀ (by exact_mod_cast hD.ne'), one_smul]

def wedgeKraus (W : Matrix A (L × Fin D) ℂ) (i : Fin D) : Matrix L A ℂ :=
  fun l a => Wᴴ (l, i) a

theorem wedgeKraus_complete [Fintype L] (W : Matrix A (L × Fin D) ℂ) :
    ∑ i, (wedgeKraus W i)ᴴ * wedgeKraus W i = W * Wᴴ := by
  ext a b
  simp only [Matrix.sum_apply, Matrix.mul_apply, Fintype.sum_prod_type, wedgeKraus,
    Matrix.conjTranspose_apply, star_star]
  exact Finset.sum_comm

theorem wedgeKraus_action [Fintype A] (W : Matrix A (L × Fin D) ℂ)
    (τ : Matrix A A ℂ) :
    ∑ i, wedgeKraus W i * τ * (wedgeKraus W i)ᴴ = partialTrace (Wᴴ * τ * W) := by
  ext l l'
  simp only [Matrix.sum_apply, partialTrace, Matrix.mul_apply, wedgeKraus,
    Matrix.conjTranspose_apply, star_star]

end QBDMathlib.Ch16
