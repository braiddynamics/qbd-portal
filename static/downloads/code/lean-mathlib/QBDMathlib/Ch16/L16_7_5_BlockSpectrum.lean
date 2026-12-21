module

public import QBDMathlib.Ch16.L16_7_4_SectorErasure

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open QBDMathlib.Core.Matrix
open Matrix
open scoped Kronecker
noncomputable section

open scoped ComplexOrder
variable {S A B : Type*} [Fintype S] [DecidableEq S] [Fintype A] [Fintype B]
variable (c : Code S A B)

omit [Fintype S] [DecidableEq S] in
theorem marginal_psd {ρ : Op (Logical c)} (h : ρ.PosSemidef) (s : S) :
    (marginal c ρ s).PosSemidef :=
  posSemidef_sum _ fun j _ => h.submatrix (fun i => ⟨s,i,j⟩)

variable {ρ : Op (Logical c)}

omit [Fintype S] [DecidableEq S] in
theorem trace_mass (h : ρ.PosSemidef) (s : S) :
    (marginal c ρ s).trace = (mass c ρ s : ℂ) := by
  have ht := (marginal_psd c h s).isHermitian.trace_eq_sum_eigenvalues
  unfold mass
  rw [ht]
  simp [Complex.re_sum]

omit [Fintype S] [DecidableEq S] in
theorem mass_nonneg (h : ρ.PosSemidef) (s : S) : 0 ≤ mass c ρ s := by
  have hp := (marginal_psd c h s).trace_nonneg
  rw [trace_mass c h s] at hp
  exact_mod_cast hp

/-- The zero branch is just a zero matrix for uniform indexing. -/
def base (ρ : Op (Logical c)) (s : S) : Op (L c s) :=
  if hp : 0 < mass c ρ s then normalized c ρ s hp else 0

omit [Fintype S] [DecidableEq S] in
theorem base_psd (h : ρ.PosSemidef) (s : S) : (base c ρ s).PosSemidef := by
  unfold base
  split
  · rename_i hp
    unfold normalized
    exact (marginal_psd c h s).smul (inv_nonneg.mpr (by exact_mod_cast hp.le))
  · exact PosSemidef.zero

omit [Fintype S] [DecidableEq S] in
theorem rescale (h : ρ.PosSemidef) (s : S) :
    (mass c ρ s : ℂ) • base c ρ s = marginal c ρ s := by
  rcases (mass_nonneg c h s).eq_or_lt with hz | hp
  · have hm := (marginal_psd c h s).trace_eq_zero_iff.mp (by rw [trace_mass c h, ← hz]; simp)
    rw [← hz, Complex.ofReal_zero, zero_smul, hm]
  · simp only [base, dite_eq_left hp, normalized, smul_smul]
    rw [mul_inv_cancel₀ (by exact_mod_cast hp.ne'), one_smul]

def logicalWeights (h : ρ.PosSemidef) (s : S) := (base_psd c h s).isHermitian.eigenvalues
def U (h : ρ.PosSemidef) (s : S) : Op (L c s) :=
  (base_psd c h s).isHermitian.eigenvectorUnitary
def modes (h : ρ.PosSemidef) (s : S) := c.W s * (U c h s ⊗ₘ (1 : Op (D c s)))
def weights (h : ρ.PosSemidef) (s : S) (x : L c s × D c s) :=
  logicalWeights c h s x.1 * c.μ s x.2

omit [Fintype S] [DecidableEq S] in
theorem logical_sum (h : ρ.PosSemidef) (s : S) (hp : 0 < mass c ρ s) :
    ∑ i, logicalWeights c h s i = 1 := by
  have ht := (base_psd c h s).isHermitian.trace_eq_sum_eigenvalues
  have hb : (base c ρ s).trace = 1 := by
    simp only [base, dite_eq_left hp, normalized, trace_smul, trace_mass c h, smul_eq_mul]
    exact inv_mul_cancel₀ (by exact_mod_cast hp.ne')
  rw [hb] at ht
  apply Complex.ofReal_injective
  rw [Complex.ofReal_sum, Complex.ofReal_one]
  exact ht.symm

omit [Fintype S] [DecidableEq S] in
theorem modes_iso (h : ρ.PosSemidef) (s : S) :
    (modes c h s)ᴴ * modes c h s = 1 := by
  have hu : (U c h s)ᴴ * U c h s = 1 :=
    Unitary.coe_star_mul_self (base_psd c h s).isHermitian.eigenvectorUnitary
  exact matrix_isometry_mul _ _ (c.left s) (matrix_isometry_tensor _ _ hu (by simp))

omit [Fintype S] [DecidableEq S] in
theorem modes_orth (h : ρ.PosSemidef) (s t : S) (hne : s ≠ t) :
    (modes c h s)ᴴ * modes c h t = 0 := by
  unfold modes
  rw [conjTranspose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc (c.W s)ᴴ, c.leftOrth _ _ hne,
    Matrix.zero_mul, Matrix.mul_zero]

omit [Fintype S] [DecidableEq S] in
theorem block_diagonal (h : ρ.PosSemidef) (s : S) :
    c.W s * (base c ρ s ⊗ₘ ancilla c s) * (c.W s)ᴴ =
    modes c h s * diagonal (fun x => (weights c h s x : ℂ)) * (modes c h s)ᴴ := by
  let Δ := diagonal (fun i => (logicalWeights c h s i : ℂ))
  have hb : base c ρ s = U c h s * Δ * (U c h s)ᴴ := by
    simpa [U, Δ, logicalWeights, Matrix.star_eq_conjTranspose, Matrix.mul_assoc, Function.comp_def]
      using (base_psd c h s).isHermitian.spectral_theorem
  have hd : Δ ⊗ₘ ancilla c s = diagonal (fun x => (weights c h s x : ℂ)) := by
    unfold Δ ancilla weights tensor
    rw [diagonal_kronecker_diagonal]
    simp
  let Z := U c h s ⊗ₘ (1 : Op (D c s))
  have eq : Z * (Δ ⊗ₘ ancilla c s) * Zᴴ = base c ρ s ⊗ₘ ancilla c s := by
    unfold Z
    rw [tensor_adjoint, ← mul_kronecker_mul, ← mul_kronecker_mul, ← hb]
    simp
  rw [← hd, ← eq, modes, conjTranspose_mul]
  simp only [Z, Matrix.mul_assoc]

omit [Fintype S] [DecidableEq S] in
theorem iso_card {I : Type*} [Fintype I] [DecidableEq I] (W : Matrix A I ℂ)
    (hw : Wᴴ * W = 1) : Fintype.card I ≤ Fintype.card A := by
  have he := (Matrix.rank_mul_le_right Wᴴ W).trans W.rank_le_card_height
  rwa [hw, Matrix.rank_one] at he

/- Spectrum of the normalized summand of block_reduction. -/
omit [Fintype S] [DecidableEq S] in
private theorem summand_spectrum [DecidableEq A] (h : ρ.PosSemidef) (s : S) (hp : 0 < mass c ρ s) :
    (c.W s * (normalized c ρ s hp ⊗ₘ ancilla c s) * (c.W s)ᴴ).charpoly =
      Polynomial.X ^ (Fintype.card A - Fintype.card (L c s × D c s)) *
        ∏ x, (Polynomial.X - Polynomial.C (weights c h s x : ℂ)) := by
  have hb := block_diagonal c h s
  rw [show base c ρ s = normalized c ρ s hp by simp [base, hp]] at hb
  rw [hb]
  exact isometric_diagonal_spectrum _ (modes_iso c h s) _ (iso_card _ (modes_iso c h s))

omit [DecidableEq S] in
theorem retained_sector (ρ : Op (Logical c)) (s : S) :
    leftRange c s * retained c ρ * leftRange c s =
      c.W s * (marginal c ρ s ⊗ₘ ancilla c s) * (c.W s)ᴴ := by
  classical
  rw [block_reduction, Matrix.mul_sum, Matrix.sum_mul, Finset.sum_eq_single s]
  · have h1 : leftRange c s * c.W s = c.W s := by
      rw [leftRange, Matrix.mul_assoc, c.left, Matrix.mul_one]
    have h2 : (c.W s)ᴴ * leftRange c s = (c.W s)ᴴ := by
      rw [leftRange, ← Matrix.mul_assoc, c.left, Matrix.one_mul]
    rw [← Matrix.mul_assoc, ← Matrix.mul_assoc, h1, Matrix.mul_assoc _ (c.W s)ᴴ, h2]
  · intro t _ ht
    have hz : leftRange c s * c.W t = 0 := by
      rw [leftRange, Matrix.mul_assoc, c.leftOrth _ _ (Ne.symm ht), Matrix.mul_zero]
    rw [← Matrix.mul_assoc, ← Matrix.mul_assoc, hz]
    simp
  · simp

omit [DecidableEq S] in
theorem block_spectrum [DecidableEq A] (h : ρ.PosSemidef) (s : S) (hp : 0 < mass c ρ s) :
    ((mass c ρ s : ℂ)⁻¹ • (leftRange c s * retained c ρ * leftRange c s)).charpoly =
      Polynomial.X ^ (Fintype.card A - Fintype.card (L c s × D c s)) *
        ∏ x, (Polynomial.X - Polynomial.C (weights c h s x : ℂ)) := by
  rw [retained_sector, ← Matrix.smul_mul, ← Matrix.mul_smul, ← smul_kronecker]
  exact summand_spectrum c h s hp

end
end QBDMathlib.Ch16.Cut
