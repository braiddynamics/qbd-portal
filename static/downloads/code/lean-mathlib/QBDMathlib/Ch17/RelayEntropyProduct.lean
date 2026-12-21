module

public import QBDMathlib.Ch17.RelayEntropyDefs

@[expose] public section
namespace QBDMathlib.Ch17.Relay.Entropy
open QBDMathlib.Core.Matrix
open Matrix Marked QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped Kronecker ComplexOrder
noncomputable section
set_option maxHeartbeats 1200000

variable {I K : Type} [Fintype I] [Fintype K]

theorem trace_perm (e : K ≃ I) (X : Op I) : (X.submatrix e e).trace = X.trace :=
  Equiv.sum_comp e (fun i => X i i)

variable [DecidableEq I] [DecidableEq K]

theorem entropy_perm (e : K ≃ I) (X : Op I) :
    vonNeumannEntropy (X.submatrix e e) = vonNeumannEntropy X := by
  have he : (X.submatrix e e).charpoly = X.charpoly := Matrix.charpoly_reindex e.symm X
  rw [vonNeumannEntropy,vonNeumannEntropy,he]

theorem diagonal_S (V : Op I) (hv : Vᴴ * V = 1) (p : I → ℝ) (hp : ∑ i, p i = 1) :
    vonNeumannEntropy (V * diagonal (fun i => (p i : ℂ)) * Vᴴ) = shannonEntropy p := by
  have h := orthogonal_mixture (I := fun _ : Unit => I) (fun _ => V) (fun _ => hv)
    (by intro s t hn; exact (hn (Subsingleton.elim _ _)).elim)
    (fun _ => 1) (fun _ => p) (by simp) (fun _ _ => hp)
  simpa [shannonEntropy] using h

theorem eig_sum {X : Op I} (hx : X.IsHermitian) (ht : X.trace = 1) :
    ∑ i, hx.eigenvalues i = 1 := by
  apply Complex.ofReal_injective
  rw [Complex.ofReal_sum, Complex.ofReal_one, ← ht]
  exact hx.trace_eq_sum_eigenvalues.symm

theorem additive {X : Op I} {Y : Op K} (hx : X.IsHermitian) (hy : Y.IsHermitian)
    (tx : X.trace = 1) (ty : Y.trace = 1) :
    vonNeumannEntropy (X ⊗ₘ Y) = vonNeumannEntropy X + vonNeumannEntropy Y := by
  let A : Op I := hx.eigenvectorUnitary
  let B : Op K := hy.eigenvectorUnitary
  let p (i : I × K) := hx.eigenvalues i.1 * hy.eigenvalues i.2
  have ax : X = A * diagonal (fun i => (hx.eigenvalues i : ℂ)) * Aᴴ := by
    simpa [A,Matrix.star_eq_conjTranspose,Matrix.mul_assoc,Function.comp_def] using hx.spectral_theorem
  have ay : Y = B * diagonal (fun i => (hy.eigenvalues i : ℂ)) * Bᴴ := by
    simpa [B,Matrix.star_eq_conjTranspose,Matrix.mul_assoc,Function.comp_def] using hy.spectral_theorem
  have h : X ⊗ₘ Y = (A ⊗ₘ B) * diagonal (fun i => (p i : ℂ)) * (A ⊗ₘ B)ᴴ := by
    have hd : diagonal (fun i => (p i : ℂ)) =
        diagonal (fun i => (hx.eigenvalues i : ℂ)) ⊗ₘ diagonal (fun i => (hy.eigenvalues i : ℂ)) := by
      unfold tensor
      rw [diagonal_kronecker_diagonal]
      simp [p]
    rw [hd,tensor_adjoint,← mul_kronecker_mul,← mul_kronecker_mul,← ax,← ay]
  have hp : ∑ i, p i = 1 := by
    simp only [p,Fintype.sum_prod_type,← Finset.mul_sum,eig_sum hy ty,mul_one,eig_sum hx tx]
  rw [h,diagonal_S _ (matrix_isometry_tensor A B
    (Unitary.coe_star_mul_self hx.eigenvectorUnitary)
    (Unitary.coe_star_mul_self hy.eigenvectorUnitary)) p hp,
    vonNeumannEntropy_eq_shannon hx,vonNeumannEntropy_eq_shannon hy]
  exact product_entropy _ _ (eig_sum hx tx) (eig_sum hy ty)

end
end QBDMathlib.Ch17.Relay.Entropy

