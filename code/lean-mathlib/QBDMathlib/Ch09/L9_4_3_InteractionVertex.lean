module

public import QBDMathlib.Ch09.L9_2_12_AntiFundamentalMultiplet
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.LinearAlgebra.Matrix.Reindex

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

open Matrix
open scoped Matrix BigOperators

def sectorIndex : StandardModelIndex ≃ Fin 5 := finSumFinEquiv

def interactionVertex (B : Matrix Color Weak ℂ) : M5 :=
  Matrix.reindex sectorIndex sectorIndex (Matrix.fromBlocks 0 B B.conjTranspose 0)

theorem interaction_vertex_hermitian (B : Matrix Color Weak ℂ) :
    (interactionVertex B).conjTranspose = interactionVertex B ∧
      (interactionVertex B).trace = 0 := by
  constructor
  · rw [interactionVertex, Matrix.conjTranspose_reindex, Matrix.fromBlocks_conjTranspose]
    simp
  · unfold Matrix.trace
    apply Finset.sum_eq_zero
    intro i _
    obtain ⟨a, rfl⟩ := sectorIndex.surjective i
    cases a <;> simp [interactionVertex, Matrix.reindex_apply, Matrix.submatrix_apply]

def vertexOverlap {a b : Type*} [Fintype a] [Fintype b]
    (T : Matrix a b ℂ) (v : a → ℂ) (u : b → ℂ) : ℂ :=
  ∑ i, ∑ j, star (v i) * T i j * u j

def emissionKernel {ι : Type*} (g : ℂ) (B : Matrix Color Weak ℂ) (A : Matrix ι ι ℂ) :
    Matrix (Weak × ι) (Color × ι) ℂ :=
  Matrix.of fun i j => g * (B.conjTranspose i.1 j.1 * A i.2 j.2)

theorem interaction_vertex_factorization {ι : Type*} [Fintype ι] (g : ℂ)
    (B : Matrix Color Weak ℂ) (A : Matrix ι ι ℂ) (l : Weak → ℂ)
    (q : Color → ℂ) (x v : ι → ℂ) :
    vertexOverlap (emissionKernel g B A) (fun i => l i.1 * x i.2) (fun j => q j.1 * v j.2) =
      g * vertexOverlap B.conjTranspose l q * vertexOverlap A x v := by
  unfold vertexOverlap emissionKernel
  simp only [Matrix.of_apply, Fintype.sum_prod_type, star_mul]
  calc
    _ = ∑ i : Weak, ∑ k : ι, (g * ∑ j : Color, star (l i) * B.conjTranspose i j * q j) *
        (∑ m : ι, star (x k) * A k m * v m) := by
      apply Finset.sum_congr rfl
      intro i _
      apply Finset.sum_congr rfl
      intro k _
      calc
        _ = ∑ j : Color, ∑ m : ι, (g * (star (l i) * B.conjTranspose i j * q j)) *
            (star (x k) * A k m * v m) := by
          apply Finset.sum_congr rfl
          intro j _
          apply Finset.sum_congr rfl
          intro m _
          ring
        _ = _ := by simp only [← Finset.mul_sum, ← Finset.sum_mul]
    _ = _ := by simp only [← Finset.mul_sum, ← Finset.sum_mul]

theorem nonzero_vertex_entry_preserves_writhe {a b : Type*}
    [Fintype a] [Fintype b] [DecidableEq a] [DecidableEq b]
    (T : Matrix a b ℂ) (outW : a → ℂ) (inW : b → ℂ)
    (conserves : Matrix.diagonal outW * T = T * Matrix.diagonal inW)
    (i : a) (j : b) (nonzero : T i j ≠ 0) : outW i = inW j := by
  have h := congrFun (congrFun conserves i) j
  rw [Matrix.diagonal_mul, Matrix.mul_diagonal, mul_comm (T i j)] at h
  exact mul_right_cancel₀ nonzero h

theorem interaction_vertex_writhe {a b : Type*}
    [Fintype a] [Fintype b] [DecidableEq a] [DecidableEq b]
    (T : Matrix a b ℂ) (outW : a → ℂ) (inW : b → ℂ)
    (conserves : Matrix.diagonal outW * T = T * Matrix.diagonal inW)
    (v : a → ℂ) (u : b → ℂ) (Wout Win : ℂ)
    (hv : ∀ i, v i ≠ 0 → outW i = Wout) (hu : ∀ j, u j ≠ 0 → inW j = Win)
    (nonzero : vertexOverlap T v u ≠ 0) : Win = Wout := by
  by_contra h
  apply nonzero
  unfold vertexOverlap
  apply Finset.sum_eq_zero
  intro i _
  apply Finset.sum_eq_zero
  intro j _
  by_cases hvi : v i = 0
  · simp [hvi]
  by_cases huj : u j = 0
  · simp [huj]
  by_cases ht : T i j = 0
  · simp [ht]
  exact False.elim (h ((hu j huj).symm.trans
    ((nonzero_vertex_entry_preserves_writhe T outW inW conserves i j ht).symm.trans (hv i hvi))))

end

end QBDMathlib.Ch09
