module

public import QBDMathlib.Ch16.CutSectorDefs

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open Matrix
open scoped Kronecker
noncomputable section

open scoped ComplexOrder
variable {S A B : Type*} [Fintype S] [DecidableEq S] [Fintype A] [Fintype B]
variable (c : Code S A B)

omit [Fintype S] [DecidableEq S] in
theorem amplitude_sq (s : S) (k : D c s) :
    star (amp c s k) * amp c s k = (c.μ s k : ℂ) := by
  simp [amp, ← Complex.ofReal_mul, Real.mul_self_sqrt (c.nonneg s k)]

omit [Fintype S] [DecidableEq S] in
theorem contract {I J K M : Type*} [Fintype I] [Fintype J]
    (U : Matrix A K ℂ) (V : Matrix A M ℂ) (i : I → K) (j : J → M)
    (u : I → ℂ) (v : J → ℂ) :
    (∑ a, star (∑ k, u k * U a (i k)) * (∑ l, v l * V a (j l))) =
    ∑ k, ∑ l, star (u k) * v l * (Uᴴ * V) (i k) (j l) := by
  simp only [star_sum, Finset.sum_mul]
  simp only [Finset.mul_sum, Matrix.mul_apply, conjTranspose_apply]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro k _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro l _
  apply Finset.sum_congr rfl
  intro a _
  rw [star_mul]
  ring

omit [Fintype S] in
theorem encoder_isometry : (encoder c)ᴴ * encoder c = 1 := by
  ext ⟨s,i,j⟩ ⟨t,m,n⟩
  rw [Matrix.mul_apply, Fintype.sum_prod_type_right]
  simp only [conjTranspose_apply, encoder]
  have reorder (s : S) (i : L c s) (j : R c s) (a : A) (b : B) (k : D c s) :
      amp c s k * c.W s a (i,k) * c.V s b (j,k) =
      (amp c s k * c.V s b (j,k)) * c.W s a (i,k) := by ring
  simp_rw [reorder]
  by_cases h : s = t
  · subst t
    have step (b : B) :
        (∑ a, star (∑ k, amp c s k * c.V s b (j,k) * c.W s a (i,k)) *
          (∑ k, amp c s k * c.V s b (n,k) * c.W s a (m,k))) =
        ∑ k, if i = m then (c.μ s k : ℂ) * (star (c.V s b (j,k)) * c.V s b (n,k)) else 0 := by
      rw [contract (c.W s) (c.W s) (fun k => (i,k)) (fun k => (m,k))
        (fun k => amp c s k * c.V s b (j,k)) (fun k => amp c s k * c.V s b (n,k)), c.left]
      apply Finset.sum_congr rfl
      intro k _
      by_cases e : i = m
      · subst m
        simp [Matrix.one_apply, star_mul]
        rw [← amplitude_sq c s k]
        simp only [starRingEnd_apply]
        ring
      · simp [e]
    simp_rw [step]
    rw [Finset.sum_comm]
    have hv (k : D c s) : (∑ b, star (c.V s b (j,k)) * c.V s b (n,k)) =
        if j = n then 1 else 0 := by
      have eq := congrArg (fun T => T (j,k) (n,k)) (c.right s)
      simpa [Matrix.mul_apply, Matrix.one_apply] using eq
    have hn : ∑ k, (c.μ s k : ℂ) = 1 := by rw [← Complex.ofReal_sum, c.norm, Complex.ofReal_one]
    by_cases e : i = m
    · simp only [ite_eq_left e, ← Finset.mul_sum, hv]
      by_cases f : j = n
      · subst m; subst n; simp [hn]
      · simp [f]
    · simp [e]
  · have hz (b : B) := contract (c.W s) (c.W t) (fun k => (i,k)) (fun k => (m,k))
        (fun k => amp c s k * c.V s b (j,k)) (fun k => amp c t k * c.V t b (n,k))
    simp_rw [hz, c.leftOrth s t h]
    simp [h]

end
end QBDMathlib.Ch16.Cut
