module

public import QBDMathlib.Ch16.Defs

@[expose] public section

namespace QBDMathlib.Ch16
open QBDMathlib.Core.Matrix
open Matrix

theorem tensor_adjoint (A : Matrix m n ℂ) (B : Matrix p q ℂ) :
    (A ⊗ₘ B)ᴴ = Aᴴ ⊗ₘ Bᴴ := by
  ext i j
  simp [tensor, kroneckerMap_apply]

theorem matrix_isometry_mul [Fintype a] [Fintype b] [Fintype c] [DecidableEq a] [DecidableEq b]
    (W : Matrix c b ℂ) (U : Matrix b a ℂ) (hW : Wᴴ * W = 1) (hU : Uᴴ * U = 1) :
    (W * U)ᴴ * (W * U) = 1 := by
  rw [conjTranspose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc Wᴴ W U, hW, Matrix.one_mul, hU]

theorem matrix_isometry_tensor [Fintype m] [Fintype p] [DecidableEq n] [DecidableEq q]
    (A : Matrix m n ℂ) (B : Matrix p q ℂ) (hA : Aᴴ * A = 1) (hB : Bᴴ * B = 1) :
    (A ⊗ₘ B)ᴴ * (A ⊗ₘ B) = 1 := by
  rw [tensor_adjoint, ← mul_kronecker_mul, hA, hB, one_kronecker_one]

/-- Bundled factors can be tensored repeatedly over the resulting product indices. -/
structure IsometricMatrix (a b : Type*) [Fintype b] [DecidableEq a] where
  matrix : Matrix b a ℂ
  isometry : matrixᴴ * matrix = 1

def IsometricMatrix.tensor [Fintype b] [Fintype d] [DecidableEq a] [DecidableEq c]
    (W : IsometricMatrix a b) (V : IsometricMatrix c d) :
    IsometricMatrix (a × c) (b × d) :=
  ⟨W.matrix ⊗ₘ V.matrix, matrix_isometry_tensor _ _ W.isometry V.isometry⟩

/-- A product index for the first `n` tensor factors, with the last factor first. -/
def tensorIndex (H : ℕ → Type u) : ℕ → Type u
  | 0 => PUnit
  | n + 1 => H n × tensorIndex H n

instance tensorIndexFintype (H : ℕ → Type u) [∀ j, Fintype (H j)] :
    (n : ℕ) → Fintype (tensorIndex H n)
  | 0 => inferInstanceAs (Fintype PUnit)
  | n + 1 =>
    letI := tensorIndexFintype H n
    inferInstanceAs (Fintype (H n × tensorIndex H n))

instance tensorIndexDecidableEq (H : ℕ → Type u) [∀ j, DecidableEq (H j)] :
    (n : ℕ) → DecidableEq (tensorIndex H n)
  | 0 => inferInstanceAs (DecidableEq PUnit)
  | n + 1 =>
    letI := tensorIndexDecidableEq H n
    inferInstanceAs (DecidableEq (H n × tensorIndex H n))

/-- Tensoring every local factor gives the isometry of the whole coarse-to-fine layer. -/
def tensorProductFactors {a : ℕ → Type u} {b : ℕ → Type v}
    [∀ j, DecidableEq (a j)] [∀ j, Fintype (b j)]
    (factor : (j : ℕ) → IsometricMatrix (a j) (b j)) :
    (n : ℕ) → IsometricMatrix (tensorIndex a n) (tensorIndex b n)
  | 0 => by
    let M : Matrix PUnit.{v + 1} PUnit.{u + 1} ℂ := fun _ _ => 1
    refine ⟨M, ?_⟩
    change Mᴴ * M = (1 : Matrix PUnit.{u + 1} PUnit.{u + 1} ℂ)
    ext i j
    rw [Matrix.mul_apply]
    simp_rw [Matrix.conjTranspose_apply]
    change (∑ _ : PUnit.{v + 1}, star (1 : ℂ) * 1) = _
    simp
  | n + 1 => (factor n).tensor (tensorProductFactors factor n)

def matrixEncoding {H : ℕ → Type*} [∀ j, Fintype (H j)] [DecidableEq (H 0)]
    (layer : (j : ℕ) → Matrix (H (j + 1)) (H j) ℂ) :
    (n : ℕ) → Matrix (H n) (H 0) ℂ
  | 0 => 1
  | j + 1 => layer j * matrixEncoding layer j

theorem matrixEncoding_isometry {H : ℕ → Type*} [∀ j, Fintype (H j)]
    [∀ j, DecidableEq (H j)] (layer : (j : ℕ) → Matrix (H (j + 1)) (H j) ℂ)
    (hl : ∀ j, (layer j)ᴴ * layer j = 1) (n : ℕ) :
    (matrixEncoding layer n)ᴴ * matrixEncoding layer n = 1 := by
  induction n with
  | zero => simp [matrixEncoding]
  | succ j ih => exact matrix_isometry_mul _ _ (hl j) ih

theorem matrix_range_projector [Fintype a] [Fintype b] [DecidableEq a]
    (W : Matrix b a ℂ) (hW : Wᴴ * W = 1) :
    let P := W * Wᴴ
    Pᴴ = P ∧ P * P = P ∧ P * W = W := by
  dsimp
  have hfix : (W * Wᴴ) * W = W := by rw [Matrix.mul_assoc, hW, Matrix.mul_one]
  exact ⟨by simp, by rw [← Matrix.mul_assoc, hfix], hfix⟩

theorem matrixInner_mulVec [Fintype a] [Fintype b] [DecidableEq a]
    (W : Matrix b a ℂ) (hW : Wᴴ * W = 1) (x y : a → ℂ) :
    matrixInner (W *ᵥ x) (W *ᵥ y) = matrixInner x y := by
  unfold matrixInner
  rw [star_mulVec, dotProduct_mulVec, vecMul_vecMul, hW, vecMul_one]

end QBDMathlib.Ch16
