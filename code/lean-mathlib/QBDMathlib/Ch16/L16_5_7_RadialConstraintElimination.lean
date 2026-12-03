module

public import QBDMathlib.Ch16.Defs
public import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
public import Mathlib.Analysis.Calculus.MeanValue

@[expose] public section

namespace QBDMathlib.Ch16
open Filter Set
open scoped Topology

theorem radial_integrating_factor {f : ℝ → ℝ} {z p : ℝ} (hz : 0 < z)
    (hf : DifferentiableAt ℝ f z) (hODE : deriv f z - (p / z) * f z = 0) :
    HasDerivAt (fun x : ℝ => x ^ (-p) * f x) 0 z := by
  have h := (Real.hasDerivAt_rpow_const (p := -p) (Or.inl hz.ne')).mul hf.hasDerivAt
  convert h using 1
  rw [show -p - 1 = -p - (1 : ℝ) by rfl, Real.rpow_sub_one hz.ne',
    sub_eq_zero.mp hODE]
  ring

theorem radial_factor_constant (f : ℝ → ℝ) (p : ℝ)
    (hf : ∀ z > 0, DifferentiableAt ℝ f z)
    (hODE : ∀ z > 0, deriv f z - (p / z) * f z = 0) :
    ∃ c, ∀ z > 0, z ^ (-p) * f z = c := by
  have h (z : ℝ) (hz : z ∈ Ioi (0 : ℝ)) := radial_integrating_factor hz (hf z hz) (hODE z hz)
  exact isOpen_Ioi.exists_is_const_of_deriv_eq_zero (convex_Ioi (0 : ℝ)).isPreconnected
    (fun z hz => (h z hz).differentiableAt.differentiableWithinAt)
    (fun z hz => (h z hz).deriv)

theorem radial_constraint_vanishes (f : ℝ → ℝ) (p : ℝ)
    (hf : ∀ z > 0, DifferentiableAt ℝ f z)
    (hODE : ∀ z > 0, deriv f z - (p / z) * f z = 0)
    (hboundary : Tendsto (fun z : ℝ => z ^ (-p) * f z) (𝓝[>] 0) (𝓝 0)) :
    ∀ z > 0, f z = 0 := by
  obtain ⟨c, hc⟩ := radial_factor_constant f p hf hODE
  have hlim : Tendsto (fun z : ℝ => z ^ (-p) * f z) (𝓝[>] 0) (𝓝 c) := by
    apply tendsto_const_nhds.congr'
    filter_upwards [self_mem_nhdsWithin (a := (0 : ℝ)) (s := Ioi 0)] with z hz
    exact (hc z hz).symm
  have hc₀ := tendsto_nhds_unique hlim hboundary
  intro z hz
  exact (mul_eq_zero.mp ((hc z hz).trans hc₀)).resolve_left
    (Real.rpow_pos_of_pos hz _).ne'

theorem unscaled_decay_counterexample {p : ℝ} (hp : 0 < p) :
    (∀ z : ℝ, 0 < z →
      deriv (fun x : ℝ => x ^ p) z - (p / z) * z ^ p = 0) ∧
    Tendsto (fun z : ℝ => z ^ p) (𝓝[>] 0) (𝓝 0) ∧
    (∀ z : ℝ, 0 < z → 0 < z ^ p ∧ z ^ (-p) * z ^ p = 1) := by
  refine ⟨?_, ?_, ?_⟩
  · intro z hz
    rw [(Real.hasDerivAt_rpow_const (p := p) (Or.inl hz.ne')).deriv, Real.rpow_sub_one hz.ne']
    ring
  · simpa [Real.zero_rpow hp.ne'] using
      (Real.continuousAt_rpow_const 0 p (Or.inr hp.le)).tendsto.mono_left
        (nhdsWithin_le_nhds (a := (0 : ℝ)) (s := Ioi 0))
  · intro z hz
    exact ⟨Real.rpow_pos_of_pos hz _, by rw [← Real.rpow_add hz, neg_add_cancel, Real.rpow_zero]⟩

end QBDMathlib.Ch16
