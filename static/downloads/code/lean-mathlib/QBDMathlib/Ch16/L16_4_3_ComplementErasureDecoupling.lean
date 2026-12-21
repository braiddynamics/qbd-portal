module

public import QBDMathlib.Ch16.L16_1_5_CodeModelEntropy

@[expose] public section

namespace QBDMathlib.Ch16
open QBDMathlib.Core.Matrix
open Matrix

noncomputable def appendBell [DecidableEq L] [DecidableEq R] (D : ℕ) :
    Matrix ((L × Fin D) × (R × Fin D)) (L × R) ℂ :=
  fun i j => if i.1.1 = j.1 ∧ i.2.1 = j.2 then bellVector D (i.1.2, i.2.2) else 0

noncomputable def cutEncoder [Fintype L] [Fintype R] [DecidableEq L] [DecidableEq R]
    (D : ℕ) (W : Matrix A (L × Fin D) ℂ) (V : Matrix Ac (R × Fin D) ℂ) :
    Matrix (A × Ac) (L × R) ℂ := (W ⊗ₘ V) * appendBell D

theorem tensor_sandwich_mul [Fintype a] [Fintype b] [Fintype c] [Fintype d]
    (W : Matrix a c ℂ) (V : Matrix b d ℂ) (M : Matrix a a ℂ) (N : Matrix b b ℂ) :
    (W ⊗ₘ V)ᴴ * (M ⊗ₘ N) * (W ⊗ₘ V) = (Wᴴ * M * W) ⊗ₘ (Vᴴ * N * V) := by
  rw [tensor_adjoint, ← mul_kronecker_mul, ← mul_kronecker_mul]

theorem partialTrace_tensor_right [Fintype B] (M : Matrix A A ℂ) (N : Matrix B B ℂ) :
    partialTrace (M ⊗ₘ N) = N.trace • M := by
  ext i j
  simp [partialTrace, kroneckerMap_apply, trace, Finset.mul_sum, mul_comm]

theorem trace_partialTrace [Fintype A] [Fintype B]
    (M : Matrix (A × B) (A × B) ℂ) : (partialTrace M).trace = M.trace := by
  simp [trace, partialTrace, Fintype.sum_prod_type]

private theorem appendBell_complement_step [Fintype L] [Fintype R] [DecidableEq L] [DecidableEq R]
    (D : ℕ) (X : Matrix (R × Fin D) (R × Fin D) ℂ) (l l' : L) (s s' : R) (a b : Fin D) :
    (((1 : Matrix (L × Fin D) (L × Fin D) ℂ) ⊗ₘ X) *
      (appendBell D : Matrix ((L × Fin D) × (R × Fin D)) (L × R) ℂ))
      ((l, a), (s, b)) (l', s') =
      if l = l' then X (s, b) (s', a) * bellVector D (a, a) else 0 := by
  classical
  rw [Matrix.mul_apply]
  simp only [Fintype.sum_prod_type, kroneckerMap_apply, Matrix.one_apply, Prod.mk.injEq]
  rw [Finset.sum_eq_single l]
  · rw [Finset.sum_eq_single a]
    · by_cases hl : l = l'
      · subst l'
        simp only [true_and, eq_self, ite_true, one_mul, appendBell, bellVector]
        rw [Finset.sum_eq_single s']
        · simp [mul_ite]
        · intro u _ hu
          simp [hu]
        · simp
      · simp [appendBell, hl]
    · intro i _ hi
      simp [Ne.symm hi]
    · simp
  · intro i _ hi
    simp [Ne.symm hi]
  · simp

theorem bell_complement_compression [Fintype L] [Fintype R] [DecidableEq L] [DecidableEq R]
    (D : ℕ) (X : Matrix (R × Fin D) (R × Fin D) ℂ) :
    (appendBell D : Matrix ((L × Fin D) × (R × Fin D)) (L × R) ℂ)ᴴ *
      (((1 : Matrix (L × Fin D) (L × Fin D) ℂ) ⊗ₘ X) * appendBell D) =
      (1 : Matrix L L ℂ) ⊗ₘ ((D : ℂ)⁻¹ • partialTrace X) := by
  ext i j
  obtain ⟨l, s⟩ := i
  obtain ⟨l', s'⟩ := j
  rw [Matrix.mul_apply, Fintype.sum_prod_type]
  simp only [Fintype.sum_prod_type, appendBell_complement_step D X, Matrix.conjTranspose_apply,
    appendBell, kroneckerMap_apply, Matrix.one_apply, Matrix.smul_apply, smul_eq_mul, partialTrace]
  have hb (a b : Fin D) :
      star (bellVector D (a, b)) * (X (s, b) (s', a) * bellVector D (a, a)) =
        if a = b then (D : ℂ)⁻¹ * X (s, a) (s', a) else 0 := by
    by_cases ha : a = b
    · subst b
      have hv := bellDensity_outer D (a, a) (a, a)
      simp only [bellDensity, eq_self, and_self, ite_true] at hv
      rw [ite_eq_left rfl, hv]
      ring
    · simp [bellVector, ha]
  rw [Finset.sum_eq_single l]
  · by_cases h : l = l'
    · subst l'
      simp only [eq_self, true_and, ite_true, one_mul]
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [Finset.sum_eq_single s]
      · simp only [eq_self, ite_true]
        change (∑ b, star (bellVector D (a, b)) *
          (X (s, b) (s', a) * bellVector D (a, a))) = _
        simp_rw [hb, Finset.sum_ite_eq, Finset.mem_univ, ite_true]
      · intro u _ hu
        simp [hu]
      · simp
    · simp [h]
  · intro i _ hi
    simp [hi]
  · simp

theorem appendBell_density [Fintype L] [Fintype R] [DecidableEq L] [DecidableEq R]
    (D : ℕ) (ρ : Matrix (L × R) (L × R) ℂ) :
    appendBell D * ρ * (appendBell D)ᴴ = logicalBell ρ D := by
  have hleft (l : L) (s : R) (a b : Fin D) (j : L × R) :
      ((appendBell D : Matrix ((L × Fin D) × (R × Fin D)) (L × R) ℂ) * ρ)
        ((l, a), (s, b)) j = bellVector D (a, b) * ρ (l, s) j := by
    rw [Matrix.mul_apply, Finset.sum_eq_single (l, s)]
    · simp [appendBell]
    · intro i _ hi
      have hn : ¬ (l = i.1 ∧ s = i.2) := fun h => hi (Prod.ext h.1.symm h.2.symm)
      simp [appendBell, hn]
    · simp
  ext i j
  obtain ⟨⟨l, a⟩, ⟨s, b⟩⟩ := i
  obtain ⟨⟨l', a'⟩, ⟨s', b'⟩⟩ := j
  rw [Matrix.mul_apply, Finset.sum_eq_single (l', s')]
  · rw [hleft, conjTranspose_apply]
    simp only [appendBell, eq_self, and_self, ite_true, logicalBell, bellDensity_outer]
    ring
  · intro i _ hi
    have hn : ¬ (l' = i.1 ∧ s' = i.2) := fun h => hi (Prod.ext h.1.symm h.2.symm)
    simp [conjTranspose_apply, appendBell, hn]
  · simp

theorem cutEncoder_marginal [Fintype L] [Fintype R] [Fintype Ac]
    [DecidableEq L] [DecidableEq R]
    (D : ℕ) (W : Matrix A (L × Fin D) ℂ) (V : Matrix Ac (R × Fin D) ℂ) (hV : Vᴴ * V = 1)
    (ρ : Matrix (L × R) (L × R) ℂ) :
    partialTrace (cutEncoder D W V * ρ * (cutEncoder D W V)ᴴ) =
      W * (partialTrace ρ ⊗ₘ ((D : ℂ)⁻¹ • (1 : Matrix (Fin D) (Fin D) ℂ))) * Wᴴ := by
  rw [cutEncoder, conjTranspose_mul, Matrix.mul_assoc ((W ⊗ₘ V) * appendBell D) ρ,
    Matrix.mul_assoc (W ⊗ₘ V), ← Matrix.mul_assoc _ ρ, ← Matrix.mul_assoc _ (appendBell D)ᴴ,
    appendBell_density, tensor_adjoint]
  simpa only [Matrix.mul_assoc] using factored_encoding_partialTrace ρ D W V hV

theorem complement_compression [Fintype L] [Fintype R] [Fintype A] [Fintype Ac]
    [DecidableEq L] [DecidableEq R] [DecidableEq A]
    (D : ℕ) (W : Matrix A (L × Fin D) ℂ) (V : Matrix Ac (R × Fin D) ℂ)
    (hW : Wᴴ * W = 1) (E : Matrix Ac Ac ℂ) :
    (cutEncoder D W V)ᴴ * ((1 : Matrix A A ℂ) ⊗ₘ E) * cutEncoder D W V =
      (1 : Matrix L L ℂ) ⊗ₘ ((D : ℂ)⁻¹ • partialTrace (Vᴴ * E * V)) := by
  unfold cutEncoder
  rw [conjTranspose_mul]
  simp only [Matrix.mul_assoc]
  have h := tensor_sandwich_mul W V (1 : Matrix A A ℂ) E
  rw [Matrix.mul_one, hW, Matrix.mul_assoc] at h
  rw [← Matrix.mul_assoc (1 ⊗ₘ E) (W ⊗ₘ V), ← Matrix.mul_assoc ((W ⊗ₘ V)ᴴ), h]
  rw [Matrix.mul_assoc Vᴴ E]
  exact bell_complement_compression (L := L) D (Vᴴ * (E * V))

theorem complement_commutes [Fintype L] [Fintype R] [Fintype A] [Fintype Ac]
    [DecidableEq L] [DecidableEq R] [DecidableEq A]
    (D : ℕ) (W : Matrix A (L × Fin D) ℂ) (V : Matrix Ac (R × Fin D) ℂ)
    (hW : Wᴴ * W = 1) (O : Matrix L L ℂ) (E : Matrix Ac Ac ℂ) :
    let C := (cutEncoder D W V)ᴴ * ((1 : Matrix A A ℂ) ⊗ₘ E) * cutEncoder D W V
    (O ⊗ₘ (1 : Matrix R R ℂ)) * C = C * (O ⊗ₘ (1 : Matrix R R ℂ)) := by
  dsimp only
  rw [complement_compression D W V hW E, ← mul_kronecker_mul, ← mul_kronecker_mul]
  simp

end QBDMathlib.Ch16
