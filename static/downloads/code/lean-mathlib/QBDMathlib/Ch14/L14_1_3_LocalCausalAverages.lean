module

public import QBDMathlib.Ch14.Defs
public import Mathlib.Data.Finset.Lattice.Fold

@[expose] public section

open scoped BigOperators ContDiff

namespace QBDMathlib.Ch14

variable {X V : Type*} [Fintype V]

noncomputable def localCausalAverageLinear (ψ : X → V → ℝ) : (V → ℝ) →ₗ[ℝ] (X → ℝ) where
  toFun := localCausalAverage ψ
  map_add' f g := by
    funext x
    simp [localCausalAverage, mul_add, Finset.sum_add_distrib]
  map_smul' c f := by
    funext x
    change (∑ v, ψ x v * (c * f v)) = c * ∑ v, ψ x v * f v
    simp [Finset.mul_sum, mul_left_comm]

theorem localCausalAverage_const (ψ : X → V → ℝ)
    (hnormalized : ∀ x, ∑ v, ψ x v = 1) (c : ℝ) (x : X) :
    localCausalAverage ψ (fun _ => c) x = c := by
  rw [localCausalAverage, ← Finset.sum_mul, hnormalized, one_mul]

theorem localCausalAverage_bounds (ψ : X → V → ℝ) (f : V → ℝ)
    (hnonneg : ∀ x v, 0 ≤ ψ x v) (hnormalized : ∀ x, ∑ v, ψ x v = 1)
    {lo hi : ℝ} (hlow : ∀ v, lo ≤ f v) (hhigh : ∀ v, f v ≤ hi) (x : X) :
    lo ≤ localCausalAverage ψ f x ∧ localCausalAverage ψ f x ≤ hi := by
  constructor
  · rw [← localCausalAverage_const ψ hnormalized lo x]
    exact Finset.sum_le_sum fun v _ => mul_le_mul_of_nonneg_left (hlow v) (hnonneg x v)
  · rw [← localCausalAverage_const ψ hnormalized hi x]
    exact Finset.sum_le_sum fun v _ => mul_le_mul_of_nonneg_left (hhigh v) (hnonneg x v)

theorem localCausalAverage_lower (ψ : X → V → ℝ) (f : V → ℝ)
    (hnonneg : ∀ x v, 0 ≤ ψ x v) (hnormalized : ∀ x, ∑ v, ψ x v = 1)
    {c : ℝ} (hc : ∀ v, c ≤ f v) (x : X) : c ≤ localCausalAverage ψ f x := by
  rw [← localCausalAverage_const ψ hnormalized c x]
  exact Finset.sum_le_sum fun v _ => mul_le_mul_of_nonneg_left (hc v) (hnonneg x v)

theorem localCausalAverage_positive (ψ : X → V → ℝ) (f : V → ℝ)
    (hnonneg : ∀ x v, 0 ≤ ψ x v) (hnormalized : ∀ x, ∑ v, ψ x v = 1)
    {c : ℝ} (hc : 0 < c) (hf : ∀ v, c ≤ f v) (x : X) :
    0 < localCausalAverage ψ f x :=
  hc.trans_le (localCausalAverage_lower ψ f hnonneg hnormalized hf x)

/-- Normalize the kernel wherever the total sample weight is positive. -/
noncomputable def normalizedKernel (ψ : X → V → ℝ) (x : X) (v : V) : ℝ :=
  ψ x v / ∑ j, ψ x j

theorem normalizedKernel_partition (ψ : X → V → ℝ) (x : X)
    (hnonneg : ∀ v, 0 ≤ ψ x v) (hpos : 0 < ∑ v, ψ x v) :
    (∀ v, 0 ≤ normalizedKernel ψ x v) ∧ ∑ v, normalizedKernel ψ x v = 1 := by
  refine ⟨fun v => div_nonneg (hnonneg v) hpos.le, ?_⟩
  simpa only [normalizedKernel, div_eq_mul_inv, ← Finset.sum_mul] using div_self hpos.ne'

theorem normalizedKernel_smooth [NormedAddCommGroup X] [NormedSpace ℝ X]
    (ψ : X → V → ℝ) (hψ : ∀ v, ContDiff ℝ ∞ (fun x => ψ x v))
    (hpos : ∀ x, 0 < ∑ j, ψ x j) (v : V) :
    ContDiff ℝ ∞ (fun x => normalizedKernel ψ x v) :=
  (hψ v).div (ContDiff.sum fun j _ => hψ j) (fun x => (hpos x).ne')

theorem localCausalAverage_min_max [Nonempty V] (ψ : X → V → ℝ) (f : V → ℝ)
    (hnonneg : ∀ x v, 0 ≤ ψ x v) (hnormalized : ∀ x, ∑ v, ψ x v = 1) (x : X) :
    Finset.univ.inf' Finset.univ_nonempty f ≤ localCausalAverage ψ f x ∧
      localCausalAverage ψ f x ≤ Finset.univ.sup' Finset.univ_nonempty f :=
  localCausalAverage_bounds ψ f hnonneg hnormalized
    (fun v => Finset.inf'_le f (Finset.mem_univ v))
    (fun v => Finset.le_sup' f (Finset.mem_univ v)) x

theorem localCausalAverage_smooth [NormedAddCommGroup X] [NormedSpace ℝ X]
    (ψ : X → V → ℝ) (f : V → ℝ) (hψ : ∀ v, ContDiff ℝ ∞ (fun x => ψ x v)) :
    ContDiff ℝ ∞ (localCausalAverage ψ f) :=
  ContDiff.sum fun v _ => (hψ v).mul contDiff_const

end QBDMathlib.Ch14
