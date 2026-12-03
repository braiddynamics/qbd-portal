module
public import QBDMathlib.Ch17.L17_5_2_GreenSchwarzFactorization
public import QBDMathlib.Ch17.L17_5_4_DiscreteWilsonLineBreaking
@[expose] public section

open Matrix
open scoped ComplexConjugate

namespace QBDMathlib.Ch17

/-- Anomaly factorization, cancellation of the descended variation, and the
block embedding and global kernel for the indicated heterotic branch. -/
theorem heterotic_anomalies_and_embedding (r₂ r₄ r₆ u v ω : ℚ)
    (A : Matrix (Fin 3) (Fin 3) ℂ) (B : Matrix (Fin 2) (Fin 2) ℂ)
    (z : ℂ) (hz : z * conj z = 1)
    (hA : A ∈ specialUnitaryGroup _ ℂ) (hB : B ∈ specialUnitaryGroup _ ℂ) :
    anomaly12 496 r₂ r₄ r₆ (u+v) (u^2/100+v^2/100) (u^3/7200+v^3/7200) =
      greenSchwarz4 r₂ (u+v)*greenSchwarz8 r₂ r₄ (u+v) (u^2/100+v^2/100)/768 ∧
    (1/768 : ℚ) • (ω * greenSchwarz8 r₂ r₄ (u+v) (u^2/100+v^2/100)) +
      ((-1/768 : ℚ) • ω) * greenSchwarz8 r₂ r₄ (u+v) (u^2/100+v^2/100) = 0 ∧
    standardModelBlock A B z ∈ specialUnitaryGroup _ ℂ ∧
    (standardModelBlock A B z = 1 ↔ A = z^2 • 1 ∧ B = (z^3)⁻¹ • 1 ∧ z^6 = 1) := by
  have hz₀ : z ≠ 0 := by rintro rfl; simp at hz
  exact ⟨e8_pair_anomaly_factorization r₂ r₄ r₆ u v, greenSchwarz_descent _ _,
    standardModelBlock_special_unitary A B z hz hA hB,
    standardModelBlock_kernel A B z hz₀ (mem_specialUnitaryGroup_iff.mp hA).2⟩

theorem wilson_residual_special_unitary (U : Matrix (Fin 2 ⊕ Fin 1) (Fin 2 ⊕ Fin 1) ℂ) :
    (U ∈ specialUnitaryGroup _ ℂ ∧ Commute wilsonW U) ↔
      ∃ A d, U = wilsonBlock A d ∧ A ∈ unitaryGroup (Fin 2) ℂ ∧
        d ∈ unitaryGroup (Fin 1) ℂ ∧ A.det * d.det = 1 := by
  constructor
  · rintro ⟨hU, hC⟩
    obtain ⟨A, d, rfl⟩ := (wilson_commutes_iff_blocks U).mp hC
    exact ⟨A, d, rfl, (wilson_block_unitary_determinant A d).mp hU⟩
  · rintro ⟨A, d, rfl, h⟩
    exact ⟨(wilson_block_unitary_determinant A d).mpr h,
      (wilson_commutes_iff_blocks _).mpr ⟨A, d, rfl⟩⟩

end QBDMathlib.Ch17
