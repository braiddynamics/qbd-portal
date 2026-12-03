module

public import QBDMathlib.Ch16.Defs
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
public import Mathlib.Topology.ContinuousMap.Weierstrass
public import Mathlib.Analysis.Calculus.Deriv.Pow
public import Mathlib.Analysis.Calculus.Deriv.Mul

@[expose] public section

namespace QBDMathlib.Ch16
open Set Filter MeasureTheory Matrix
open scoped Interval Topology

private theorem primitive_derivative {g : ℝ → ℝ} (hg : Continuous g) (R : ℝ) :
    HasDerivAt (fun t => ∫ r in (0 : ℝ)..t, g r) (g R) R :=
  intervalIntegral.integral_hasDerivAt_right (hg.intervalIntegrable _ _)
    hg.aestronglyMeasurable.stronglyMeasurableAtFilter hg.continuousAt

theorem ball_radius_derivative {g : ℝ → ℝ} (hg : Continuous g) (R : ℝ) :
    HasDerivAt (fun t => ∫ r in (0 : ℝ)..t, (t ^ 2 - r ^ 2) * g r)
      (2 * R * ∫ r in (0 : ℝ)..R, g r) R := by
  have hc : Continuous (fun r : ℝ => r ^ 2 * g r) := (continuous_id.pow 2).mul hg
  have eq (t : ℝ) : (∫ r in (0 : ℝ)..t, (t ^ 2 - r ^ 2) * g r) =
      t ^ 2 * (∫ r in (0 : ℝ)..t, g r) - ∫ r in (0 : ℝ)..t, r ^ 2 * g r := by
    simp_rw [sub_mul]
    have hcg : Continuous (fun r => t ^ 2 * g r) := hg.const_mul _
    rw [intervalIntegral.integral_sub (hcg.intervalIntegrable _ _)
      (hc.intervalIntegrable _ _), intervalIntegral.integral_const_mul]
  simp_rw [eq]
  convert (HasDerivAt.mul ((hasDerivAt_id R).pow 2) (primitive_derivative hg R)).sub
    (primitive_derivative hc R) using 1
  · rfl
  · norm_num [id]

theorem vanishing_ball_integrals {g : ℝ → ℝ} (hg : Continuous g)
    (h : ∀ R > 0, (∫ r in (0 : ℝ)..R, (R ^ 2 - r ^ 2) * g r) = 0) :
    ∀ R > 0, (∫ r in (0 : ℝ)..R, g r) = 0 ∧ g R = 0 := by
  have hvol (R : ℝ) (hR : 0 < R) : (∫ r in (0 : ℝ)..R, g r) = 0 := by
    have he : (fun t => ∫ r in (0 : ℝ)..t, (t ^ 2 - r ^ 2) * g r) =ᶠ[𝓝 R] fun _ => 0 := by
      filter_upwards [lt_mem_nhds hR] with x hx using h x hx
    have hd := (ball_radius_derivative hg R).deriv
    rw [he.deriv_eq, deriv_const] at hd
    exact (mul_eq_zero.mp hd.symm).resolve_left (by positivity)
  intro R hR
  have he : (fun t => ∫ r in (0 : ℝ)..t, g r) =ᶠ[𝓝 R] fun _ => 0 := by
    filter_upwards [lt_mem_nhds hR] with x hx using hvol x hx
  have hd := (primitive_derivative hg R).deriv
  rw [he.deriv_eq, deriv_const] at hd
  exact ⟨hvol R hR, hd.symm⟩

theorem continuous_moments_unique {h : ℝ → ℝ} (hc : ContinuousOn h (Icc 0 1))
    (hm : ∀ j : ℕ, (∫ x in (0 : ℝ)..1, x ^ j * h x) = 0) :
    ∀ x ∈ Icc (0 : ℝ) 1, h x = 0 := by
  have poly (p : Polynomial ℝ) : (∫ x in (0 : ℝ)..1, p.eval x * h x) = 0 := by
    classical
    have expanded (x : ℝ) : p.eval x * h x =
        ∑ j ∈ p.support, p.coeff j * (x ^ j * h x) := by
      rw [Polynomial.eval_eq_sum, Polynomial.sum, Finset.sum_mul]
      exact Finset.sum_congr rfl fun j _ => mul_assoc _ _ _
    simp_rw [expanded]
    rw [intervalIntegral.integral_finsetSum]
    · simp_rw [intervalIntegral.integral_const_mul, hm, mul_zero]
      exact Finset.sum_const_zero
    · intro j _
      have hp : ContinuousOn (fun x : ℝ => p.coeff j * (x ^ j * h x)) (Icc 0 1) :=
        continuousOn_const.mul ((continuous_id.pow j).continuousOn.mul hc)
      exact hp.intervalIntegrable_of_Icc (by norm_num)
  have hi (f : ℝ → ℝ) (hf : ContinuousOn f (Icc 0 1)) :
      IntervalIntegrable f volume (0 : ℝ) 1 := hf.intervalIntegrable_of_Icc (by norm_num)
  let A := ∫ x in (0 : ℝ)..1, h x * h x
  let B := ∫ x in (0 : ℝ)..1, |h x|
  have hB : 0 ≤ B := intervalIntegral.integral_nonneg (by norm_num) fun x _ => abs_nonneg _
  have hA : A = 0 := by
    by_contra hne
    have hpos : 0 < A :=
      lt_of_le_of_ne (intervalIntegral.integral_nonneg (by norm_num) fun x _ => mul_self_nonneg _) (Ne.symm hne)
    let ε := A / (B + 1)
    obtain ⟨p, hp⟩ := exists_polynomial_near_of_continuousOn 0 1 h hc ε (by positivity)
    have hcont : ContinuousOn (fun x => (h x - p.eval x) * h x) (Icc 0 1) :=
      (hc.sub p.continuous.continuousOn).mul hc
    have eq : (∫ x in (0 : ℝ)..1, (h x - p.eval x) * h x) = A := by
      simp_rw [sub_mul]
      have h₁ : IntervalIntegrable (fun x => h x * h x) volume (0 : ℝ) 1 := hi _ (hc.mul hc)
      have h₂ : IntervalIntegrable (fun x => p.eval x * h x) volume (0 : ℝ) 1 :=
        hi _ (p.continuous.continuousOn.mul hc)
      rw [intervalIntegral.integral_sub h₁ h₂, poly, sub_zero]
    have hle : A ≤ ε * B := calc
      _ = |∫ x in (0 : ℝ)..1, (h x - p.eval x) * h x| := by rw [eq, abs_of_pos hpos]
      _ ≤ ∫ x in (0 : ℝ)..1, |(h x - p.eval x) * h x| :=
        intervalIntegral.abs_integral_le_integral_abs (by norm_num)
      _ ≤ ∫ x in (0 : ℝ)..1, ε * |h x| := by
        refine intervalIntegral.integral_mono_on (by norm_num) (hi _ hcont.abs)
          (hi _ (continuousOn_const.mul hc.abs)) (fun x hx => ?_)
        rw [abs_mul, abs_sub_comm (h x)]
        exact mul_le_mul_of_nonneg_right (hp x hx).le (abs_nonneg _)
      _ = _ := intervalIntegral.integral_const_mul ε (fun x => |h x|)
    have he : ε * (B + 1) = A := div_mul_cancel₀ _ (by positivity)
    have hp' : 0 < ε := by positivity
    linarith
  intro x hx
  by_contra hne
  have hp := intervalIntegral.integral_pos (a := (0 : ℝ)) (b := 1) (by norm_num)
    (hc.mul hc) (fun q _ => mul_self_nonneg (h q)) ⟨x, hx, mul_self_pos.mpr hne⟩
  exact hp.ne' hA

def boostBasis {d : ℕ} (i : Fin d) (v : ℝ) : Fin d → ℝ := Pi.single i v

def boostQuadratic {d : ℕ} (T : Matrix (Fin d) (Fin d) ℝ) (u : Fin d → ℝ) : ℝ :=
  u ⬝ᵥ (T *ᵥ u)

private theorem boost_two {d : ℕ} (T : Matrix (Fin d) (Fin d) ℝ)
    (i j : Fin d) (a b : ℝ) :
    boostQuadratic T (boostBasis i a + boostBasis j b) =
      a ^ 2 * T i i + a * b * (T i j + T j i) + b ^ 2 * T j j := by
  simp only [boostQuadratic, boostBasis, mulVec_add, add_dotProduct, dotProduct_add,
    single_dotProduct, mulVec_single, Pi.smul_apply, op_smul_eq_mul, col_apply]
  ring

theorem boost_polarization {d : ℕ} (t : Fin d) (T : Matrix (Fin d) (Fin d) ℝ)
    (hsym : Tᵀ = T) {v w : ℝ} (hv : 0 < v) (hw : 0 < w)
    (ht : boostQuadratic T (boostBasis t 1) = 0)
    (hplus : ∀ i, i ≠ t → boostQuadratic T (boostBasis t 1 + boostBasis i v) = 0)
    (hminus : ∀ i, i ≠ t → boostQuadratic T (boostBasis t 1 + boostBasis i (-v)) = 0)
    (hmix : ∀ i j, i ≠ t → j ≠ t → i ≠ j →
      boostQuadratic T (boostBasis t 1 + (boostBasis i w + boostBasis j w)) = 0) :
    T = 0 := by
  have sym (i j : Fin d) : T j i = T i j := congrFun (congrFun hsym i) j
  have htt : T t t = 0 := by simpa [boostQuadratic, boostBasis, mulVec_single] using ht
  have colzero (i : Fin d) (hi : i ≠ t) : T t i = 0 ∧ T i i = 0 := by
    have hp := hplus i hi
    have hm := hminus i hi
    rw [boost_two, htt, sym t i] at hp hm
    constructor
    · have h : v * T t i = 0 := by linear_combination (hp - hm) / 4
      exact (mul_eq_zero.mp h).resolve_left hv.ne'
    · have h : v ^ 2 * T i i = 0 := by linear_combination (hp + hm) / 2
      exact (mul_eq_zero.mp h).resolve_left (pow_ne_zero _ hv.ne')
  ext i j
  change T i j = 0
  by_cases hi : i = t
  · subst i
    by_cases hj : j = t
    · simpa [hj] using htt
    · exact (colzero j hj).1
  by_cases hj : j = t
  · subst j
    exact (sym t i).trans (colzero i hi).1
  by_cases hij : i = j
  · subst j
    exact (colzero i hi).2
  have hh := hmix i j hi hj hij
  simp only [boostQuadratic, boostBasis, mulVec_add, add_dotProduct, dotProduct_add,
    single_dotProduct, mulVec_single, Pi.smul_apply, op_smul_eq_mul, col_apply] at hh
  rw [htt, (colzero i hi).1, (colzero j hj).1, sym t i, sym t j, (colzero i hi).1,
    (colzero j hj).1, (colzero i hi).2, (colzero j hj).2, sym i j] at hh
  have hz : w ^ 2 * T i j = 0 := by linear_combination hh / 2
  exact (mul_eq_zero.mp hz).resolve_left (pow_ne_zero _ hw.ne')

end QBDMathlib.Ch16
