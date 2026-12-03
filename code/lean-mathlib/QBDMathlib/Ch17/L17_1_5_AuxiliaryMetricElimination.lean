module
public import QBDMathlib.Ch17.Defs
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.Calculus.Deriv.Add
public import Mathlib.Analysis.Calculus.Deriv.Inv
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Analysis.Calculus.Deriv.Pow
@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch17

open SymmetricMetric

/-- The covariant first variation obtained by multiplying the differentiated
inverse identity by the covariant metric. -/
theorem inverse_metric_variation (h dh dk : SymmetricMetric) (hh : h.det ≠ 0)
    (hprod : ∀ i j : Fin 2,
      ∑ k, (dh.entry i k * h.inverse.entry k j + h.entry i k * dk.entry k j) = 0)
    (i j : Fin 2) :
    dh.entry i j = -(∑ k : Fin 2, ∑ l : Fin 2,
      h.entry i k * dk.entry k l * h.entry l j) := by
  have ha := hprod 0 0
  have hb := hprod 0 1
  have hc := hprod 1 0
  have hd := hprod 1 1
  simp [entry, inverse, Fin.sum_univ_two] at ha hb hc hd
  field_simp [hh] at ha hb hc hd
  unfold det at ha hb hc hd
  fin_cases i <;> fin_cases j <;> simp [entry, Fin.sum_univ_two] <;>
    apply mul_left_cancel₀ hh <;> unfold det
  · linear_combination h.1 * ha + h.2.1 * hb
  · linear_combination h.2.1 * ha + h.2.2 * hb
  · linear_combination h.1 * hc + h.2.1 * hd
  · linear_combination h.2.1 * hc + h.2.2 * hd

/-- The first-variation functional with respect to an independent symmetric
inverse-metric variation. -/
noncomputable def metricFirstVariation (T : ℝ) (h g δ : SymmetricMetric) : ℝ :=
  -T / 2 * Real.sqrt (-h.det) *
    (δ.contraction g - h.inverse.contraction g / 2 * δ.contraction h)

theorem stationary_metric_proportional (T : ℝ) (h g : SymmetricMetric)
    (hT : T ≠ 0) (hh : h.det < 0)
    (hstat : ∀ δ, metricFirstVariation T h g δ = 0) :
    g = h.scale (h.inverse.contraction g / 2) := by
  have hp : -T / 2 * Real.sqrt (-h.det) ≠ 0 :=
    mul_ne_zero (div_ne_zero (neg_ne_zero.mpr hT) (by norm_num))
      (Real.sqrt_pos.2 (neg_pos.mpr hh)).ne'
  have hz (δ : SymmetricMetric) :
      δ.contraction g - h.inverse.contraction g / 2 * δ.contraction h = 0 :=
    (mul_eq_zero.mp (hstat δ)).resolve_left hp
  have h₁ := hz (1, 0, 0)
  have h₂ := hz (0, 1, 0)
  have h₃ := hz (0, 0, 1)
  simp only [contraction, one_mul, mul_one, mul_zero, zero_mul, add_zero, zero_add] at h₁ h₂ h₃
  apply Prod.ext
  · exact sub_eq_zero.mp h₁
  · apply Prod.ext
    · simp only [scale, contraction]
      nlinarith only [h₂]
    · exact sub_eq_zero.mp h₃

theorem on_shell_area (T c : ℝ) (h g : SymmetricMetric) (hh : h.det < 0)
    (hc : 0 < c) (hg : g = h.scale c) :
    polyakov T h g = -T * Real.sqrt (-g.det) := by
  subst g
  have hd : (h.scale c).det = c^2 * h.det := by
    unfold det scale
    ring
  have ht : h.inverse.contraction (h.scale c) = 2*c := by
    unfold contraction inverse scale
    field_simp [hh.ne]
    unfold det
    ring
  rw [polyakov, ht, hd, show -(c^2 * h.det) = c^2 * (-h.det) by ring,
    Real.sqrt_mul (sq_nonneg c), Real.sqrt_sq hc.le]
  ring

theorem stationary_positive_branch (T : ℝ) (h g : SymmetricMetric)
    (hT : T ≠ 0) (hh : h.det < 0) (hc : 0 < h.inverse.contraction g / 2)
    (hs : ∀ δ, metricFirstVariation T h g δ = 0) :
    polyakov T h g = -T * Real.sqrt (-g.det) :=
  on_shell_area T _ h g hh hc (stationary_metric_proportional T h g hT hh hs)

theorem metric_inverse_det (h : SymmetricMetric) (_hh : h.det ≠ 0) :
    h.inverse.det = h.det⁻¹ := by
  unfold inverse det at *
  field_simp

theorem metric_inverse_inverse (h : SymmetricMetric) (hh : h.det ≠ 0) :
    h.inverse.inverse = h := by
  change (h.inverse.2.2 / h.inverse.det, -h.inverse.2.1 / h.inverse.det,
    h.inverse.1 / h.inverse.det) = h
  rw [metric_inverse_det h hh]
  rcases h with ⟨a, b, c⟩
  simp [inverse, div_eq_mul_inv, hh]

def affineInverseMetric (k δ : SymmetricMetric) (t : ℝ) : SymmetricMetric :=
  (k.1 + t * δ.1, k.2.1 + t * δ.2.1, k.2.2 + t * δ.2.2)

theorem polyakov_inverse_derivative (T : ℝ) (h g δ : SymmetricMetric) (hh : h.det < 0) :
    HasDerivAt (fun t => polyakov T (affineInverseMetric h.inverse δ t).inverse g)
      (metricFirstVariation T h g δ) 0 := by
  let k := h.inverse
  let d := -k.det
  let q := Real.sqrt d
  have hk : k.det = h.det⁻¹ := metric_inverse_det h hh.ne
  have hd : 0 < d := by
    change 0 < -k.det
    exact neg_pos.mpr (hk.symm ▸ inv_lt_zero'.mpr hh)
  have hq : 0 < q := Real.sqrt_pos.mpr hd
  have hsq : q^2 = d := Real.sq_sqrt hd.le
  have hs : Real.sqrt (-h.det) = q⁻¹ := by
    change Real.sqrt (-h.det) = (Real.sqrt (-k.det))⁻¹
    rw [hk, neg_inv, Real.sqrt_inv, inv_inv]
  have hcoef :
      -(k.1 * δ.2.2 + k.2.2 * δ.1 - 2 * k.2.1 * δ.2.1) =
        d * δ.contraction h := by
    unfold d
    rw [hk]
    dsimp [k, inverse, contraction]
    field_simp [hh.ne]
    ring
  have hexpand (t : ℝ) : -(affineInverseMetric k δ t).det =
      d + (d * δ.contraction h) * t - δ.det * t^2 := by
    rw [← hcoef]
    unfold affineInverseMetric d det
    ring
  have hdet : HasDerivAt (fun t => -(affineInverseMetric k δ t).det)
      (d * δ.contraction h) 0 := by
    simp_rw [hexpand]
    have h₁ : HasDerivAt (fun t : ℝ => d + d * δ.contraction h * t)
        (d * δ.contraction h) 0 := by
      exact HasDerivAt.const_add d (hasDerivAt_const_mul (d * δ.contraction h))
    have h₂ : HasDerivAt (fun t : ℝ => δ.det * t^2) 0 0 := by
      simpa only [Nat.reduceSub, pow_one, mul_zero] using
        HasDerivAt.const_mul δ.det (hasDerivAt_pow 2 (0 : ℝ))
    simpa only [sub_zero, Pi.sub_def] using HasDerivAt.sub h₁ h₂
  have hval : -(affineInverseMetric k δ 0).det = d := by simp [hexpand]
  have hroot := hdet.sqrt (by rw [hval]; exact hd.ne')
  rw [hval] at hroot
  have hrootVal : Real.sqrt (-(affineInverseMetric k δ 0).det) = q := by rw [hval]
  have hinv := hroot.inv (by rw [hrootVal]; exact hq.ne')
  rw [hrootVal] at hinv
  change HasDerivAt _ (-(d * δ.contraction h / (2 * q)) / q^2) 0 at hinv
  have hder : -(d * δ.contraction h / (2 * q)) / q^2 =
      -(δ.contraction h / (2 * q)) := by
    rw [← hsq]
    field_simp [hq.ne']
  rw [hder] at hinv
  have htr (t : ℝ) : (affineInverseMetric k δ t).contraction g =
      k.contraction g + t * δ.contraction g := by
    unfold affineInverseMetric contraction
    ring
  have htrace : HasDerivAt (fun t => (affineInverseMetric k δ t).contraction g)
      (δ.contraction g) 0 := by
    simp_rw [htr]
    exact HasDerivAt.const_add (k.contraction g) (hasDerivAt_mul_const (δ.contraction g))
  have haction := (hinv.mul htrace).const_mul (-T / 2)
  have hact := haction.congr_of_eventuallyEq (f₁ :=
    fun t => polyakov T (affineInverseMetric k δ t).inverse g) ?_
  · change HasDerivAt _ (-T / 2 *
      (-(δ.contraction h / (2 * q)) * (affineInverseMetric k δ 0).contraction g +
        (Real.sqrt (-(affineInverseMetric k δ 0).det))⁻¹ * δ.contraction g)) 0 at hact
    rw [hrootVal, htr 0, zero_mul, add_zero] at hact
    have heq : -T / 2 * (-(δ.contraction h / (2 * q)) * k.contraction g +
        q⁻¹ * δ.contraction g) = metricFirstVariation T h g δ := by
      unfold metricFirstVariation
      rw [hs]
      change -T / 2 * (-(δ.contraction h / (2 * q)) * k.contraction g +
        q⁻¹ * δ.contraction g) =
        -T / 2 * q⁻¹ * (δ.contraction g - k.contraction g / 2 * δ.contraction h)
      field_simp [hq.ne']
      ring
    rw [heq] at hact
    exact hact
  · filter_upwards [hdet.continuousAt.eventually_ne (by rw [hval]; exact hd.ne')] with t ht
    have hne : (affineInverseMetric k δ t).det ≠ 0 := neg_ne_zero.mp ht
    unfold polyakov
    rw [metric_inverse_det _ hne, metric_inverse_inverse _ hne, neg_inv, Real.sqrt_inv]
    simp only [Pi.mul_apply, Pi.inv_apply]
    ring

theorem stationary_polyakov (T : ℝ) (h g : SymmetricMetric)
    (hT : T ≠ 0) (hh : h.det < 0)
    (hstat : ∀ δ, deriv (fun t => polyakov T (affineInverseMetric h.inverse δ t).inverse g) 0 = 0) :
    g = h.scale (h.inverse.contraction g / 2) := by
  apply stationary_metric_proportional T h g hT hh
  intro δ
  rw [← (polyakov_inverse_derivative T h g δ hh).deriv, hstat δ]

end QBDMathlib.Ch17
