module

public import QBDMathlib.Ch09.Defs
public import Mathlib.Data.Matrix.Block

@[expose] public section

namespace QBDMathlib.Ch09

open Matrix
open scoped Matrix

attribute [local instance 100] LieRing.ofAssociativeRing

noncomputable section

def dualMatrix (T : M5) : M5 := -T.transpose

theorem dualMatrix_mem_su5 {T : M5} (hT : T ∈ su5) : dualMatrix T ∈ su5 := by
  have h : T.conjTranspose = -T ∧ T.trace = 0 := hT
  change (dualMatrix T).conjTranspose = -dualMatrix T ∧ (dualMatrix T).trace = 0
  constructor
  · simp [dualMatrix, Matrix.conjTranspose_transpose_eq_transpose_conjTranspose, h.1]
  · simp [dualMatrix, h.2]

theorem dualMatrix_lie (T U : M5) : dualMatrix ⁅T, U⁆ = ⁅dualMatrix T, dualMatrix U⁆ := by
  change -(T * U - U * T).transpose = -T.transpose * -U.transpose - -U.transpose * -T.transpose
  simp

def antiFundamental : su5 →ₗ⁅ℝ⁆ su5 where
  toFun T := ⟨dualMatrix T.val, dualMatrix_mem_su5 T.property⟩
  map_add' T U := Subtype.ext (by simp [dualMatrix, add_comm])
  map_smul' r T := Subtype.ext (by simp [dualMatrix])
  map_lie' {T U} := Subtype.ext (dualMatrix_lie T.val U.val)

abbrev Color := Fin 3
abbrev Weak := Fin 2
abbrev StandardModelIndex := Color ⊕ Weak

def standardModelCoordinates :
    (Fin 5 → ℂ) ≃ₗ[ℂ] (Color → ℂ) × (Weak → ℂ) where
  toFun v := (fun i : Color => v (finSumFinEquiv (.inl i : StandardModelIndex)),
    fun i : Weak => v (finSumFinEquiv (.inr i : StandardModelIndex)))
  invFun v := fun i => Sum.elim v.1 v.2 (finSumFinEquiv.symm i)
  left_inv v := by
    funext i
    obtain ⟨j, rfl⟩ := (finSumFinEquiv : StandardModelIndex ≃ Fin 5).surjective i
    cases j <;> simp
  right_inv v := by
    apply Prod.ext
    · funext i
      change Sum.elim v.1 v.2 (finSumFinEquiv.symm (finSumFinEquiv (.inl i : StandardModelIndex))) = _
      rw [Equiv.symm_apply_apply]
      rfl
    · funext i
      change Sum.elim v.1 v.2 (finSumFinEquiv.symm (finSumFinEquiv (.inr i : StandardModelIndex))) = _
      rw [Equiv.symm_apply_apply]
      rfl
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem antiFundamental_dimensions :
    Module.finrank ℂ (Color → ℂ) = 3 ∧ Module.finrank ℂ (Weak → ℂ) = 2 ∧
    Module.finrank ℂ (Fin 5 → ℂ) = 5 := by simp

/-- In split coordinates the color and weak actions are the two dual blocks. -/
theorem antiFundamental_blocks (C : Matrix Color Color ℂ) (L : Matrix Weak Weak ℂ)
    (v : Color → ℂ) (w : Weak → ℂ) :
    (-(Matrix.fromBlocks C 0 0 L).transpose) *ᵥ Sum.elim v w =
      Sum.elim ((-C.transpose) *ᵥ v) ((-L.transpose) *ᵥ w) := by
  ext i
  cases i <;> simp [Matrix.mulVec, dotProduct, Fintype.sum_sum_type]

def weakPairing : Matrix Weak Weak ℂ := !![0, 1; -1, 0]

theorem weak_pairing_equivariant (L : Matrix Weak Weak ℂ) (hL : L.trace = 0) :
    L * weakPairing = weakPairing * (-L.transpose) := by
  have h : L 0 0 + L 1 1 = 0 := by simpa [Matrix.trace, Fin.sum_univ_two] using hL
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [weakPairing, Matrix.mul_apply, Fin.sum_univ_two] <;> first | linear_combination h | linear_combination -h

def hypercharge : M5 :=
  Matrix.diagonal (fun i => if i.val < 3 then (-1 / 3 : ℂ) else 1 / 2)

theorem antiFundamental_hypercharge :
    dualMatrix hypercharge =
      Matrix.diagonal (fun i => if i.val < 3 then (1 / 3 : ℂ) else -1 / 2) := by
  ext i j
  by_cases hij : i = j
  · subst j
    by_cases hi : i.val < 3 <;> simp [dualMatrix, hypercharge, hi, neg_div]
  · simp [dualMatrix, hypercharge, Matrix.diagonal_apply_ne, hij]

end

end QBDMathlib.Ch09
