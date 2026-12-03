module

public import QBDMathlib.Ch12.L12_2_3_DirectionalMeasures
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Finset.Lattice.Fold

@[expose] public section

open Filter
open scoped Topology

namespace QBDMathlib.Ch12

variable {E : Type*} [Fintype E] {d : ℕ}

noncomputable def tensorAverage (W : EdgeWeights E) (n : E → Fin d → ℝ)
    (S : E → ℝ) : Matrix (Fin d) (Fin d) ℝ :=
  fun i j => ∑ e, W.prob e * S e * (n e i * n e j)

theorem tensorAverage_symm (W : EdgeWeights E) (n : E → Fin d → ℝ)
    (S : E → ℝ) (i j : Fin d) :
    tensorAverage W n S i j = tensorAverage W n S j i := by
  simp only [tensorAverage, mul_comm (n _ i) (n _ j)]

theorem tensorAverage_linear (W : EdgeWeights E) (n : E → Fin d → ℝ)
    (S T : E → ℝ) (a b : ℝ) (i j : Fin d) :
    tensorAverage W n (fun e => a * S e + b * T e) i j =
      a * tensorAverage W n S i j + b * tensorAverage W n T i j := by
  simp only [tensorAverage, Finset.mul_sum, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun _ _ => by ring

noncomputable def isotropicMoment {d : ℕ} (i j : Fin d) : ℝ :=
  if i = j then (d : ℝ)⁻¹ else 0

theorem tensorAverage_error (W : EdgeWeights E) (n : E → Fin d → ℝ)
    (S : E → ℝ) (s δ : ℝ) (i j : Fin d)
    (hn : ∀ e k, |n e k| ≤ 1) (hS : ∀ e, |S e - s| ≤ δ) :
    |tensorAverage W n S i j - s * isotropicMoment i j| ≤
      δ + |s| * |secondMoment W n i j - isotropicMoment i j| := by
  have hsplit :
      tensorAverage W n S i j - s * isotropicMoment i j =
        (∑ e, W.prob e * (S e - s) * (n e i * n e j)) +
          s * (secondMoment W n i j - isotropicMoment i j) := by
    simp only [tensorAverage, secondMoment, mul_sub, sub_mul, Finset.sum_sub_distrib,
      Finset.mul_sum]
    rw [show (∑ e, W.prob e * s * (n e i * n e j)) =
      ∑ e, s * (W.prob e * (n e i * n e j)) from Finset.sum_congr rfl fun _ _ => by ring]
    ring
  rw [hsplit]
  refine (abs_add_le _ _).trans (add_le_add ?_ (by rw [abs_mul]))
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  calc
    _ ≤ ∑ e, W.prob e * δ := by
      apply Finset.sum_le_sum
      intro e _
      rw [abs_mul, abs_mul, abs_mul, abs_of_nonneg (W.prob_nonneg e)]
      exact (mul_le_of_le_one_right (mul_nonneg (W.prob_nonneg e) (abs_nonneg _))
        ((mul_le_mul_of_nonneg_left (hn e j) (abs_nonneg (n e i))).trans
          (by simpa using hn e i))).trans
          (mul_le_mul_of_nonneg_left (hS e) (W.prob_nonneg e))
    _ = δ := by rw [← Finset.sum_mul, W.sum_prob, one_mul]


theorem tensorAverage_sup_error [Nonempty E] (W : EdgeWeights E) (n : E → Fin d → ℝ)
    (S : E → ℝ) (s : ℝ) (i j : Fin d) (hunit : ∀ e, ∑ k, n e k ^ 2 = 1) :
    |tensorAverage W n S i j - s * isotropicMoment i j| ≤
      (Finset.univ.sup' Finset.univ_nonempty fun e => |S e - s|) +
        |s| * |secondMoment W n i j - isotropicMoment i j| := by
  apply tensorAverage_error
  · intro e k
    apply (sq_le_sq₀ (abs_nonneg _) zero_le_one).mp
    have hk : n e k ^ 2 ≤ ∑ j, n e j ^ 2 :=
      Finset.single_le_sum (fun j _ => sq_nonneg (n e j)) (Finset.mem_univ k)
    rw [hunit] at hk
    simpa using hk
  · intro e
    exact Finset.le_sup' (fun e => |S e - s|) (Finset.mem_univ e)

theorem tensorAverage_tendsto {s : ℝ} {i j : Fin d}
    (W : ℕ → EdgeWeights E) (n : ℕ → E → Fin d → ℝ)
    (S : ℕ → E → ℝ) (δ : ℕ → ℝ)
    (hn : ∀ t e k, |n t e k| ≤ 1) (hS : ∀ t e, |S t e - s| ≤ δ t)
    (hδ : Tendsto δ atTop (𝓝 0))
    (hM : Tendsto (fun t => secondMoment (W t) (n t) i j) atTop
      (𝓝 (isotropicMoment i j))) :
    Tendsto (fun t => tensorAverage (W t) (n t) (S t) i j) atTop
      (𝓝 (s * isotropicMoment i j)) := by
  have hz : Tendsto (fun t => tensorAverage (W t) (n t) (S t) i j - s * isotropicMoment i j)
      atTop (𝓝 0) := by
    refine squeeze_zero_norm'
      (f := fun t => tensorAverage (W t) (n t) (S t) i j - s * isotropicMoment i j)
      (a := fun t => δ t + |s| * |secondMoment (W t) (n t) i j - isotropicMoment i j|)
      (Eventually.of_forall fun t => ?_) ?_
    · simpa only [Real.norm_eq_abs] using
        tensorAverage_error (W t) (n t) (S t) s (δ t) i j (hn t) (hS t)
    · have hm : Tendsto (fun t => secondMoment (W t) (n t) i j - isotropicMoment i j)
          atTop (𝓝 0) := by
        simpa using hM.sub_const (isotropicMoment i j)
      simpa using hδ.add (hm.abs.const_mul |s|)
  simpa using hz.add_const (s * isotropicMoment i j)

end QBDMathlib.Ch12
