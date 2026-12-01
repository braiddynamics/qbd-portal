module

public import QBDMathlib.Ch10.Defs
public import Mathlib.Analysis.SpecialFunctions.Exp

@[expose] public section

namespace QBDMathlib.Ch10

open scoped BigOperators

/-- Diagonal presentation of a finite Hamiltonian in a sector-adapted
orthonormal eigenbasis. The two index types select logical and leakage modes. -/
structure GappedHamiltonian (C L : Type) where
  logicalEnergy : C → ℝ
  leakageEnergy : L → ℝ
  ceiling : ℝ
  gap : ℝ
  gap_pos : 0 < gap
  logical_le : ∀ i, logicalEnergy i ≤ ceiling
  leakage_ge : ∀ j, ceiling + gap ≤ leakageEnergy j

noncomputable def GappedHamiltonian.matrix (H : GappedHamiltonian C L)
    [DecidableEq (C ⊕ L)] : Matrix (C ⊕ L) (C ⊕ L) ℂ :=
  Matrix.diagonal (Sum.elim (fun i => (H.logicalEnergy i : ℂ))
    (fun j => (H.leakageEnergy j : ℂ)))

theorem hamiltonian_preserves_logical_sector (H : GappedHamiltonian C L)
    [DecidableEq (C ⊕ L)] (i : C) (j : L) :
    H.matrix (.inr j) (.inl i) = 0 := by
  simp [GappedHamiltonian.matrix]

theorem spectral_energy_separation (H : GappedHamiltonian C L) (i : C) (j : L) :
    H.gap ≤ H.leakageEnergy j - H.logicalEnergy i := by
  linarith [H.logical_le i, H.leakage_ge j]

theorem normalized_energy_separation [Fintype C] [Fintype L]
    (H : GappedHamiltonian C L) (ψ : C → ℂ) (η : L → ℂ)
    (hψ : ∑ i, Complex.normSq (ψ i) = 1) (hη : ∑ j, Complex.normSq (η j) = 1) :
    H.gap ≤ (∑ j, Complex.normSq (η j) * H.leakageEnergy j) -
      ∑ i, Complex.normSq (ψ i) * H.logicalEnergy i := by
  have h₁ : (∑ i, Complex.normSq (ψ i) * H.logicalEnergy i) ≤ H.ceiling := by
    calc
      _ ≤ ∑ i, Complex.normSq (ψ i) * H.ceiling :=
        Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (H.logical_le i) (Complex.normSq_nonneg _)
      _ = H.ceiling := by rw [← Finset.sum_mul, hψ, one_mul]
  have h₂ : H.ceiling + H.gap ≤ ∑ j, Complex.normSq (η j) * H.leakageEnergy j := by
    calc
      _ = ∑ j, Complex.normSq (η j) * (H.ceiling + H.gap) := by
        rw [← Finset.sum_mul, hη, one_mul]
      _ ≤ _ := Finset.sum_le_sum fun j _ =>
        mul_le_mul_of_nonneg_left (H.leakage_ge j) (Complex.normSq_nonneg _)
  linarith

noncomputable def escapeEnvelope (Γ₀ S : ℝ) : ℝ := Γ₀ * Real.exp (-S)

theorem escape_envelope_strictAnti {Γ₀ : ℝ} (hΓ : 0 < Γ₀) :
    StrictAnti (escapeEnvelope Γ₀) := by
  intro a b hab
  exact mul_lt_mul_of_pos_left (Real.exp_lt_exp.mpr (neg_lt_neg hab)) hΓ

theorem escape_rate_suppression {Γ Γ₀ S barrier : ℝ}
    (hΓ : 0 < Γ₀) (rate : Γ ≤ escapeEnvelope Γ₀ S) (action : barrier ≤ S) :
    Γ ≤ escapeEnvelope Γ₀ barrier :=
  rate.trans ((escape_envelope_strictAnti hΓ).antitone action)

end QBDMathlib.Ch10
