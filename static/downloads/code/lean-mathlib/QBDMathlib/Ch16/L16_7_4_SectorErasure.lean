module

public import QBDMathlib.Ch16.L16_7_3_EncoderIsometry

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open QBDMathlib.Core.Matrix
open Matrix
open scoped Kronecker
noncomputable section

open scoped ComplexOrder
variable {S A B : Type*} [Fintype S] [DecidableEq S] [Fintype A] [Fintype B]
variable (c : Code S A B)

/-- Retained entry of the encoded matrix unit |x⟩⟨y|. -/
def unitEntry (a b : A) (x y : Logical c) : ℂ :=
  ∑ z, star (encoder c (b,z) y) * encoder c (a,z) x

omit [Fintype S] [DecidableEq S] in
theorem cross_erasure (a b : A) (x y : Logical c) (h : x.1 ≠ y.1) :
    unitEntry c a b x y = 0 := by
  unfold unitEntry encoder
  rw [contract (c.V y.1) (c.V x.1) (fun k => (y.2.2,k)) (fun k => (x.2.2,k))
    (fun k => amp c y.1 k * c.W y.1 b (y.2.1,k))
    (fun k => amp c x.1 k * c.W x.1 a (x.2.1,k)), c.rightOrth _ _ h.symm]
  simp

omit [Fintype S] [DecidableEq S] in
private theorem same (a b : A) (s : S) (i m : L c s) (j n : R c s) :
    unitEntry c a b ⟨s,i,j⟩ ⟨s,m,n⟩ =
    if j = n then ∑ k, c.W s a (i,k) * (c.μ s k : ℂ) * star (c.W s b (m,k)) else 0 := by
  unfold unitEntry encoder
  rw [contract (c.V s) (c.V s) (fun k => (n,k)) (fun k => (j,k))
    (fun k => amp c s k * c.W s b (m,k))
    (fun k => amp c s k * c.W s a (i,k)), c.right]
  by_cases h : j = n
  · subst j
    rw [ite_eq_left rfl]
    apply Finset.sum_congr rfl
    intro k _
    simp [Matrix.one_apply, star_mul]
    rw [← amplitude_sq c s k]
    simp only [starRingEnd_apply]
    ring
  · simp [h, Ne.symm h]

omit [DecidableEq S] in
theorem retained_entries (ρ : Op (Logical c)) (a b : A) :
    retained c ρ a b = ∑ y, ∑ x, ρ x y * unitEntry c a b x y := by
  simp only [retained, partialTrace, Matrix.mul_apply, conjTranspose_apply, Finset.sum_mul,
    unitEntry, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro y _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro x _
  apply Finset.sum_congr rfl
  intro z _
  ring

omit [DecidableEq S] in
theorem block_reduction (ρ : Op (Logical c)) :
    retained c ρ = ∑ s, c.W s * (marginal c ρ s ⊗ₘ ancilla c s) * (c.W s)ᴴ := by
  classical
  ext a b
  rw [retained_entries, Fintype.sum_sigma, Matrix.sum_apply]
  apply Finset.sum_congr rfl
  intro s _
  have row (m : L c s) (n : R c s) :
      (∑ x, ρ x ⟨s,m,n⟩ * unitEntry c a b x ⟨s,m,n⟩) =
      ∑ i, ∑ k, ρ ⟨s,i,n⟩ ⟨s,m,n⟩ *
        (c.W s a (i,k) * (c.μ s k : ℂ) * star (c.W s b (m,k))) := by
    rw [Fintype.sum_sigma, Finset.sum_eq_single s]
    · simp [Fintype.sum_prod_type, same, Finset.mul_sum]
    · intro t _ ht
      exact Finset.sum_eq_zero fun x _ => by rw [cross_erasure c a b _ _ ht, mul_zero]
    · simp
  rw [Fintype.sum_prod_type]
  simp_rw [row]
  simp only [Matrix.mul_apply, Fintype.sum_prod_type, kroneckerMap_apply, ancilla,
    diagonal_apply, conjTranspose_apply, Finset.sum_mul]
  simp only [mul_ite, ite_mul, mul_zero, zero_mul, Finset.sum_ite_eq', Finset.mem_univ,
    ite_true]
  apply Finset.sum_congr rfl
  intro m _
  rw [Finset.sum_comm]
  conv_rhs => rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.sum_comm]
  simp only [marginal, Matrix.sum_apply, submatrix_apply, Finset.sum_mul, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k _
  apply Finset.sum_congr rfl
  intro n _
  ring

end
end QBDMathlib.Ch16.Cut
