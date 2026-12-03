module

public import QBDMathlib.Ch09.L9_2_13_AntisymmetricMultiplet
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

@[expose] public section

namespace QBDMathlib.Ch09

open scoped BigOperators

attribute [local instance 100] LieRing.ofAssociativeRing

noncomputable section

def smCartanCoefficients : Fin 4 → Fin 5 → ℝ :=
  ![![1, -1, 0, 0, 0], ![0, 1, -1, 0, 0], ![0, 0, 0, 1, -1],
    ![-1 / 3, -1 / 3, -1 / 3, 1 / 2, 1 / 2]]

def smCartanGenerator (j : Fin 4) : M5 :=
  Matrix.diagonal (fun i => Complex.I * (smCartanCoefficients j i : ℂ))

theorem smCartan_hypercharge : smCartanGenerator 3 = Complex.I • hypercharge := by
  ext i j
  by_cases h : i = j
  · subst j
    fin_cases i <;> norm_num [smCartanGenerator, smCartanCoefficients, hypercharge]
  · simp [smCartanGenerator, hypercharge, Matrix.diagonal_apply_ne, h]

theorem smCartan_generator_mem (j : Fin 4) : smCartanGenerator j ∈ su5 := by
  apply imaginary_diagonal_mem
  fin_cases j <;> norm_num [smCartanCoefficients, Fin.sum_univ_succ]

theorem smCartan_generators_commute (j k : Fin 4) :
    ⁅smCartanGenerator j, smCartanGenerator k⁆ = 0 := by
  change smCartanGenerator j * smCartanGenerator k -
    smCartanGenerator k * smCartanGenerator j = 0
  simp [smCartanGenerator, Matrix.diagonal_mul_diagonal, mul_comm]

theorem smCartan_generators_independent : LinearIndependent ℝ smCartanGenerator := by
  rw [Fintype.linearIndependent_iff]
  intro c hc j
  have entry (i : Fin 5) : (∑ k, c k * smCartanCoefficients k i) = 0 := by
    have h := congrArg (fun A : M5 => (A i i).im) hc
    simpa [smCartanGenerator, Matrix.sum_apply, Complex.real_smul,
      Complex.mul_im, Complex.I_re, Complex.I_im, Complex.ofReal_re, Complex.ofReal_im] using h
  have h₀ := entry 0
  have h₁ := entry 1
  have h₂ := entry 2
  have h₃ := entry 3
  have h₄ := entry 4
  norm_num [smCartanCoefficients, Fin.sum_univ_succ] at h₀ h₁ h₂ h₃ h₄
  fin_cases j
  · change c 0 = 0
    linarith
  · change c 1 = 0
    linarith
  · change c 2 = 0
    linarith
  · change c 3 = 0
    linarith

def smCartan : Submodule ℝ M5 := Submodule.span ℝ (Set.range smCartanGenerator)

theorem smCartan_le_su5 : smCartan ≤ su5.toSubmodule :=
  Submodule.span_le.mpr (by rintro _ ⟨j, rfl⟩; exact smCartan_generator_mem j)

theorem smCartan_abelian {X Y : M5} (hX : X ∈ smCartan) (hY : Y ∈ smCartan) :
    ⁅X, Y⁆ = 0 := by
  refine Submodule.span_induction₂ (p := fun X Y _ _ => ⁅X, Y⁆ = 0)
    ?_ (by simp) (by simp) ?_ ?_ ?_ ?_ hX hY
  · rintro _ _ ⟨i, rfl⟩ ⟨j, rfl⟩
    exact smCartan_generators_commute i j
  all_goals intros; simp [*, add_lie, lie_add, smul_lie, lie_smul]

theorem smCartan_finrank : Module.finrank ℝ smCartan = 4 := by
  rw [smCartan, finrank_span_eq_card smCartan_generators_independent, Fintype.card_fin]

theorem cartan_rank_bound {H : Type*} [AddCommGroup H] [Module ℝ H]
    [FiniteDimensional ℝ H] (φ : smCartan →ₗ[ℝ] H) (hφ : Function.Injective φ) :
    4 ≤ Module.finrank ℝ H := by
  rw [← smCartan_finrank]
  exact LinearMap.finrank_le_finrank_of_injective hφ

end

end QBDMathlib.Ch09
