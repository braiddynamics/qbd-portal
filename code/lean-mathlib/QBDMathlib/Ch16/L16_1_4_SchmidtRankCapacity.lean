module

public import QBDMathlib.Ch16.Defs
public import Mathlib.LinearAlgebra.Dimension.Constructions

@[expose] public section

namespace QBDMathlib.Ch16
open scoped BigOperators
open Matrix

theorem uniform_entropy {r : ℕ} (hr : 0 < r) :
    shannonEntropy (fun _ : Fin r => (r : ℝ)⁻¹) = Real.log r := by
  have hr' : (r : ℝ) ≠ 0 := by exact_mod_cast hr.ne'
  rw [shannonEntropy_eq_neg_sum, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul, Real.log_inv]
  field_simp

theorem entropy_cap {r : ℕ} (p : Fin r → ℝ) (hp : ∀ i, 0 ≤ p i)
    (hn : ∑ i, p i = 1) :
    shannonEntropy p ≤ Real.log r ∧
    (shannonEntropy p = Real.log r ↔ ∀ i, p i = (r : ℝ)⁻¹) := by
  have hr : 0 < r := by
    by_contra! h
    have : r = 0 := by omega
    subst r
    simp at hn
  have hr' : (0 : ℝ) < r := by exact_mod_cast hr
  have localBound (i : Fin r) :
      p i * Real.log ((r : ℝ)⁻¹ / p i) ≤ (r : ℝ)⁻¹ - p i := by
    rcases (hp i).eq_or_lt with hzero | hpos
    · simp [← hzero, hr'.le]
    · have h := mul_le_mul_of_nonneg_left
        (Real.log_le_sub_one_of_pos (div_pos (inv_pos.mpr hr') hpos)) hpos.le
      convert h using 1
      field_simp [hpos.ne']
  have strictBound (i : Fin r) (hi : p i ≠ (r : ℝ)⁻¹) :
      p i * Real.log ((r : ℝ)⁻¹ / p i) < (r : ℝ)⁻¹ - p i := by
    rcases (hp i).eq_or_lt with hzero | hpos
    · simp [← hzero, hr']
    · have h := mul_lt_mul_of_pos_left
        (Real.log_lt_sub_one_of_pos (div_pos (inv_pos.mpr hr') hpos)
          (fun he => hi (by simpa using ((div_eq_iff hpos.ne').1 he).symm))) hpos
      convert h using 1
      field_simp [hpos.ne']
  have leftSum : (∑ i, p i * Real.log ((r : ℝ)⁻¹ / p i)) =
      shannonEntropy p - Real.log r := by
    have each (i : Fin r) :
        p i * Real.log ((r : ℝ)⁻¹ / p i) =
          p i * (-Real.log r) - p i * Real.log (p i) := by
      by_cases hi : p i = 0
      · simp [hi]
      · rw [Real.log_div (inv_ne_zero hr'.ne') hi, Real.log_inv, mul_sub]
    simp_rw [each]
    rw [Finset.sum_sub_distrib, ← Finset.sum_mul, hn, one_mul, shannonEntropy_eq_neg_sum]
    ring
  have rightSum : (∑ i : Fin r, ((r : ℝ)⁻¹ - p i)) = 0 := by
    rw [Finset.sum_sub_distrib, hn, Finset.sum_const, Finset.card_univ,
      Fintype.card_fin, nsmul_eq_mul, mul_inv_cancel₀ hr'.ne', sub_self]
  have hle := Finset.sum_le_sum (s := Finset.univ) (fun i _ => localBound i)
  rw [leftSum, rightSum] at hle
  refine ⟨sub_nonpos.mp hle, ?_⟩
  constructor
  · intro he i
    by_contra hi
    have hlt := Finset.sum_lt_sum (fun j _ => localBound j)
      ⟨i, Finset.mem_univ i, strictBound i hi⟩
    rw [leftSum, rightSum, he, sub_self] at hlt
    exact (lt_irrefl 0) hlt
  · intro he
    have eq : p = fun _ => (r : ℝ)⁻¹ := funext he
    rw [eq, uniform_entropy hr]

theorem cut_capacity {r rL χ q : ℕ} (p : Fin r → ℝ) (hp : ∀ i, 0 < p i)
    (hn : ∑ i, p i = 1) (hc : r ≤ rL * χ ^ q) (hr : 0 < r) :
    shannonEntropy p ≤ Real.log ((rL : ℝ) * (χ : ℝ) ^ q) := by
  exact (entropy_cap p (fun i => (hp i).le) hn).1.trans
    (Real.log_le_log (by exact_mod_cast hr) (by exact_mod_cast hc))

theorem product_input_capacity {r χ q : ℕ} (p : Fin r → ℝ) (hp : ∀ i, 0 < p i)
    (hn : ∑ i, p i = 1) (hc : r ≤ χ ^ q) (hr : 0 < r) :
    shannonEntropy p ≤ q * Real.log χ := by
  simpa [Real.log_pow] using cut_capacity (rL := 1) p hp hn (by simpa using hc) hr

def reducedMatrix {D : ℕ} [Fintype B]
    (v : Fin D → A → ℂ) (w : Fin D → B → ℂ) : Matrix A A ℂ :=
  ∑ a, ∑ b, matrixInner (w b) (w a) • vecMulVec (v a) (star (v b))

def reducedOperator {D : ℕ} [Fintype A] [Fintype B]
    (v : Fin D → A → ℂ) (w : Fin D → B → ℂ) : (A → ℂ) →ₗ[ℂ] (A → ℂ) :=
  (reducedMatrix v w).mulVecLin

theorem reducedMatrix_from_partialTrace {D : ℕ} [Fintype B]
    (v : Fin D → A → ℂ) (w : Fin D → B → ℂ) :
    let ψ := fun i : A × B => ∑ a, v a i.1 * w a i.2
    partialTrace (vecMulVec ψ (star ψ)) = reducedMatrix v w := by
  dsimp only
  ext i j
  simp only [partialTrace, reducedMatrix, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
    Matrix.vecMulVec_apply, Pi.star_apply, star_sum, star_mul, matrixInner, dotProduct,
    Finset.sum_mul, Finset.mul_sum]
  calc
    _ = ∑ a, ∑ b, ∑ k, v a i * w a k * star (w b k) * star (v b j) := by
      conv_rhs => rw [Finset.sum_comm]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun b _ => ?_
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun k _ => by ring
    _ = _ := by
      exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
        Finset.sum_congr rfl fun k _ => by ring

theorem reduced_range_le {D : ℕ} [Fintype A] [Fintype B]
    (v : Fin D → A → ℂ) (w : Fin D → B → ℂ) :
    LinearMap.range (reducedOperator v w) ≤ Submodule.span ℂ (Set.range v) := by
  rintro _ ⟨x, rfl⟩
  simp only [reducedOperator, reducedMatrix, Matrix.mulVecLin_apply, Matrix.sum_mulVec,
    Matrix.smul_mulVec, Matrix.vecMulVec_mulVec, op_smul_eq_smul]
  have hv (a : Fin D) : v a ∈ Submodule.span ℂ (Set.range v) :=
    Submodule.subset_span ⟨a, rfl⟩
  exact Submodule.sum_mem _ fun a _ => Submodule.sum_mem _ fun b _ =>
    Submodule.smul_mem _ _ (Submodule.smul_mem _ _ (hv a))

theorem reduced_rank_le {D : ℕ} [Fintype A] [Fintype B]
    (v : Fin D → A → ℂ) (w : Fin D → B → ℂ) :
    Module.finrank ℂ (LinearMap.range (reducedOperator v w)) ≤ D :=
  (Submodule.finrank_mono (reduced_range_le v w)).trans
    (by
      classical
      exact (finrank_span_le_card (R := ℂ) (Set.range v)).trans
        (by rw [Set.toFinset_card]; exact (Fintype.card_range_le v).trans_eq (Fintype.card_fin D)))

end QBDMathlib.Ch16
