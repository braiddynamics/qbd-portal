module

public import QBDMathlib.Ch10.Defs
public import Mathlib.LinearAlgebra.Matrix.Kronecker

@[expose] public section

namespace QBDMathlib.Ch10

noncomputable section

open Matrix
open scoped Kronecker

def P₀ : LogicalMatrix := !![1, 0; 0, 0]
def P₁ : LogicalMatrix := !![0, 0; 0, 1]
def colorCasimir (level : ℝ) : LogicalMatrix := Matrix.diagonal ![0, (level : ℂ)]

theorem color_spectral_projectors (level : ℝ) :
    P₀.conjTranspose = P₀ ∧ P₁.conjTranspose = P₁ ∧
    P₀ * P₀ = P₀ ∧ P₁ * P₁ = P₁ ∧ P₀ * P₁ = 0 ∧ P₀ + P₁ = 1 ∧
    colorCasimir level = (0 : ℂ) • P₀ + (level : ℂ) • P₁ := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [P₀, P₁, colorCasimir, Matrix.mul_apply, Fin.sum_univ_two]

abbrev PointerIndex := Fin 2 × Fin 2
abbrev PointerMatrix := Matrix PointerIndex PointerIndex ℂ

def pointerUnitary : PointerMatrix := P₀ ⊗ₖ (1 : LogicalMatrix) + P₁ ⊗ₖ σX

def tensorKet (x y : Fin 2 → ℂ) : PointerIndex → ℂ := fun ij => x ij.1 * y ij.2

theorem pointer_is_unitary :
    pointerUnitary.conjTranspose * pointerUnitary = 1 ∧
    pointerUnitary * pointerUnitary.conjTranspose = 1 := by
  have hself : pointerUnitary.conjTranspose = pointerUnitary := by
    ext ⟨i, a⟩ ⟨j, b⟩
    fin_cases i <;> fin_cases j <;> fin_cases a <;> fin_cases b <;>
      simp [pointerUnitary, P₀, P₁, σX]
  have hsq : pointerUnitary * pointerUnitary = 1 := by
    ext ⟨i, a⟩ ⟨j, b⟩
    fin_cases i <;> fin_cases j <;> fin_cases a <;> fin_cases b <;>
      simp [pointerUnitary, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two,
        P₀, P₁, σX, Matrix.one_apply]
  rw [hself]
  exact ⟨hsq, hsq⟩

theorem pointer_reads_basis :
    pointerUnitary.mulVec (tensorKet ket0 ket0) = tensorKet ket0 ket0 ∧
    pointerUnitary.mulVec (tensorKet ket1 ket0) = tensorKet ket1 ket1 := by
  constructor <;> funext ⟨i, j⟩ <;> fin_cases i <;> fin_cases j <;>
    simp [Matrix.mulVec, dotProduct, Fintype.sum_prod_type, Fin.sum_univ_two,
      pointerUnitary, P₀, P₁, σX, Matrix.one_apply, tensorKet, ket0, ket1]

theorem color_eigenbasis (level : ℝ) (hlevel : 0 < level) :
    colorCasimir level *ᵥ ket0 = 0 ∧ colorCasimir level *ᵥ ket1 = (level : ℂ) • ket1 ∧
    (0 : ℝ) ≠ level := by
  refine ⟨?_, ?_, ne_of_lt hlevel⟩ <;>
    funext i <;> fin_cases i <;>
    simp [colorCasimir, Matrix.mulVec_diagonal, ket0, ket1]

end

end QBDMathlib.Ch10
