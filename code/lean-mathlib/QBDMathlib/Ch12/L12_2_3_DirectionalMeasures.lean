module

public import QBDMathlib.Ch12.Defs
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Integral.IntegrableOn

@[expose] public section

open MeasureTheory

namespace QBDMathlib.Ch12

/-- Weighted samples with a positive total mass. -/
structure EdgeWeights (E : Type*) [Fintype E] where
  weight : E → ℝ
  nonneg : ∀ e, 0 ≤ weight e
  total_pos : 0 < ∑ e, weight e

namespace EdgeWeights

variable {E : Type*} [Fintype E] (W : EdgeWeights E)

noncomputable def prob (e : E) : ℝ := W.weight e / ∑ e, W.weight e

theorem prob_nonneg (e : E) : 0 ≤ W.prob e := div_nonneg (W.nonneg e) W.total_pos.le

theorem sum_prob : ∑ e, W.prob e = 1 := by
  unfold prob
  rw [← Finset.sum_div, div_self W.total_pos.ne']

end EdgeWeights

noncomputable def secondMoment {E : Type*} [Fintype E] {d : ℕ}
    (W : EdgeWeights E) (n : E → Fin d → ℝ) (i j : Fin d) : ℝ :=
  ∑ e, W.prob e * (n e i * n e j)

def reflect {d : ℕ} (i : Fin d) (n : Fin d → ℝ) : Fin d → ℝ :=
  fun j => if j = i then -n j else n j

theorem isotropic_second_moment {d : ℕ} (σ : Measure (Fin d → ℝ))
    [IsProbabilityMeasure σ]
    (hsphere : ∀ᵐ n ∂σ, ∑ i, n i ^ 2 = 1)
    (hrefl : ∀ i : Fin d, MeasurePreserving (reflect i) σ σ)
    (hperm : ∀ p : Equiv.Perm (Fin d),
      MeasurePreserving (fun (n : Fin d → ℝ) j => n (p j)) σ σ)
    (i j : Fin d) :
    ∫ n, n i * n j ∂σ = if i = j then (d : ℝ)⁻¹ else 0 := by
  classical
  have hint (i j : Fin d) : Integrable (fun n : Fin d → ℝ => n i * n j) σ := by
    apply Integrable.of_bound
      ((continuous_apply i).mul (continuous_apply j)).aestronglyMeasurable 1
    filter_upwards [hsphere] with n hn
    have hc (k : Fin d) : |n k| ≤ 1 := by
      apply (sq_le_sq₀ (abs_nonneg _) zero_le_one).mp
      have hk : n k ^ 2 ≤ ∑ l, n l ^ 2 :=
        Finset.single_le_sum (fun l _ => sq_nonneg (n l)) (Finset.mem_univ k)
      rw [hn] at hk
      simpa using hk
    rw [Real.norm_eq_abs, abs_mul]
    calc
      _ ≤ |n i| * 1 := mul_le_mul_of_nonneg_left (hc j) (abs_nonneg _)
      _ ≤ _ := by simpa using hc i
  by_cases hij : i = j
  · subst j
    rw [ite_eq_left rfl]
    have hdiag (j : Fin d) : (∫ n, n j * n j ∂σ) = ∫ n, n i * n i ∂σ := by
      let p := hperm (Equiv.swap i j)
      have hh := (integral_map p.measurable.aemeasurable
        ((p.map_eq.symm ▸ hint i i).aestronglyMeasurable)).symm
      rw [p.map_eq] at hh
      simpa [Equiv.swap_apply_left] using hh
    have hsum : (∑ j : Fin d, ∫ n, n j * n j ∂σ) = 1 := by
      rw [← integral_finsetSum _ (fun j _ => hint j j)]
      rw [integral_congr_ae (g := fun _ => (1 : ℝ))
        (hsphere.mono fun n hn => by simpa only [pow_two] using hn)]
      simp
    simp only [hdiag, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at hsum
    have hd : (d : ℝ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt (Nat.zero_lt_of_lt i.isLt))
    rw [← one_div]
    exact (eq_div_iff hd).2 (by rw [mul_comm]; exact hsum)
  · rw [ite_eq_right hij]
    let p := hrefl i
    have h := (integral_map p.measurable.aemeasurable
      ((p.map_eq.symm ▸ hint i j).aestronglyMeasurable)).symm
    rw [p.map_eq] at h
    simp only [reflect, ite_true, ite_eq_right (Ne.symm hij), neg_mul,
      integral_neg] at h
    linarith

end QBDMathlib.Ch12
