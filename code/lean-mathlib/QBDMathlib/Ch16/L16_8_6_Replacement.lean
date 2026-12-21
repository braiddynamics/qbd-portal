module

public import QBDMathlib.Ch16.L16_8_5_SuccessEffect

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open QBDMathlib.Core.Matrix
open Matrix
open scoped Kronecker ComplexOrder
noncomputable section

variable {S A B : Type*} [Fintype S] [Fintype A] [Fintype B] (c : Code S A B)

variable [DecidableEq S] [DecidableEq A] (p : Data c)

omit [DecidableEq A] [Fintype S] in
theorem fallback_positive (s : S) : (fallback c p s).PosSemidef :=
  posSemidef_vecMulVec_self_star _

omit [DecidableEq A] in
theorem fallback_trace : (∑ s, (fallback c p s).trace) = 1 := by
  change (∑ s, ∑ i, flagVec c p s i * star (flagVec c p s i)) = 1
  rw [← Fintype.sum_sigma (fun x : Data c => flagVec c p x.1 x.2 * star (flagVec c p x.1 x.2))]
  rw [Finset.sum_eq_single p]
  · simp [flagVec]
  · intro x _ hx
    simp [flagVec, hx]
  · simp

theorem failure_effect :
    (∑ s, ∑ a, (failure c p s a)ᴴ * failure c p s a) = reject c := by
  ext b d
  have e : (reject c)ᴴ * reject c = reject c := by rw [reject_hermitian, reject_idem]
  conv_rhs => rw [← e]
  simp only [Matrix.sum_apply, Matrix.mul_apply, conjTranspose_apply, failure]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro a _
  have h := fallback_trace c p
  change (∑ s, ∑ i, flagVec c p s i * star (flagVec c p s i)) = 1 at h
  rw [← one_mul (star (reject c a b) * reject c a d), ← h]
  simp only [Finset.sum_mul, star_mul]
  exact Finset.sum_congr rfl fun s _ => Finset.sum_congr rfl fun i _ => by ring

theorem replacement_map (X : Op A) (s : S) :
    (∑ a, failure c p s a * X * (failure c p s a)ᴴ) =
      (reject c * X).trace • fallback c p s := by
  have h : (reject c * X * (reject c)ᴴ).trace = (reject c * X).trace := by
    rw [trace_mul_cycle, reject_hermitian, reject_idem]
  rw [← h]
  ext i j
  simp only [Matrix.sum_apply, Matrix.mul_apply, failure, conjTranspose_apply,
    Matrix.smul_apply, smul_eq_mul, fallback, vecMulVec_apply, Pi.star_apply,
    trace, diag_apply, Finset.sum_mul, star_mul]
  exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
    Finset.sum_congr rfl fun d _ => by ring

theorem decode_formula (X : Op A) (s : S) :
    decode c p s X = strip c X s + (reject c * X).trace • fallback c p s := by
  simp only [decode, LinearMap.coe_mk, AddHom.coe_mk, success_map, replacement_map]

theorem decode_image (ρ : Op (Logical c)) (s : S) :
    decode c p s (retained c ρ) = marginal c ρ s := by
  rw [decode_formula, strip_retained, reject_retained, trace_zero, zero_smul, add_zero]

theorem decode_tp (X : Op A) : (∑ s, (decode c p s X).trace) = X.trace := by
  have h : imageP c + reject c = 1 := by unfold reject; abel
  calc
    _ = ((imageP c + reject c) * X).trace := by
      rw [← success_effect, ← failure_effect c p]
      simp only [decode, LinearMap.coe_mk, AddHom.coe_mk, Matrix.add_mul, Matrix.sum_mul,
        trace_add, trace_sum, Finset.sum_add_distrib]
      congr 1
      · exact Finset.sum_congr rfl fun s _ => Finset.sum_congr rfl fun k _ =>
          trace_mul_cycle _ _ _
      · exact Finset.sum_congr rfl fun s _ => Finset.sum_congr rfl fun a _ =>
          trace_mul_cycle _ _ _
    _ = _ := by rw [h, Matrix.one_mul]

omit [Fintype S] [DecidableEq S] [DecidableEq A] in
theorem sandwich_entry {F I : Type*} [Fintype F] [DecidableEq F]
    (K : Matrix I A ℂ) (X : Op (F × A)) (f g : F) (i j : I) :
    (K * X.submatrix (Prod.mk f) (Prod.mk g) * Kᴴ) i j =
      (((1 : Op F) ⊗ₘ K) * X * ((1 : Op F) ⊗ₘ K)ᴴ) (f,i) (g,j) := by
  simp [Matrix.mul_apply, Fintype.sum_prod_type, Matrix.one_apply, kroneckerMap_apply, ite_mul]
  rw [Finset.sum_eq_single g]
  · simp
  · intro x _ hx
    simp [Ne.symm hx]
  · simp

theorem decode_cp {F : Type*} [Fintype F] (X : Op (F × A)) (h : X.PosSemidef) (s : S) :
    (liftRef (decode c p s) X).PosSemidef := by
  classical
  let T := fun K : Matrix (L c s) A ℂ => ((1 : Op F) ⊗ₘ K) * X * ((1 : Op F) ⊗ₘ K)ᴴ
  have e : liftRef (decode c p s) X =
      (∑ k, T (success c s k)) + ∑ a, T (failure c p s a) := by
    ext ⟨f,i⟩ ⟨g,j⟩
    simp only [liftRef, decode, LinearMap.coe_mk, AddHom.coe_mk, Matrix.add_apply,
      Matrix.sum_apply, sandwich_entry, T]
  rw [e]
  exact (posSemidef_sum _ fun k _ => h.mul_mul_conjTranspose_same _).add
    (posSemidef_sum _ fun a _ => h.mul_mul_conjTranspose_same _)

end
end QBDMathlib.Ch16.Cut
