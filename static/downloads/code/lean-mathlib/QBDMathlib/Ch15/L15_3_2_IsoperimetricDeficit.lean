module

public import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch15

open Filter
open scoped Topology

noncomputable def ballVolume (D ω r : ℝ) : ℝ := ω * r ^ D

theorem ball_volume_derivative {D ω r : ℝ} (hr : 0 < r) :
    HasDerivAt (ballVolume D ω) (D * ω * r ^ (D - 1)) r := by
  have hm : HasDerivAt (fun x : ℝ => ω * x) ω (r ^ D) := hasDerivAt_const_mul ω
  have h := hm.comp r (Real.hasDerivAt_rpow_const (p := D) (Or.inl hr.ne'))
  change HasDerivAt (fun x : ℝ => ω * x ^ D) (ω * (D * r ^ (D - 1))) r at h
  rw [show D * ω * r ^ (D - 1) = ω * (D * r ^ (D - 1)) by ring]
  exact h

theorem ball_boundary_area {D ω r : ℝ} (hD : 1 < D) (hω : 0 < ω) (hr : 0 < r) :
    D * ω * r ^ (D - 1) = D * ω ^ (1 / D) * (ballVolume D ω r) ^ ((D - 1) / D) := by
  have hDn : D ≠ 0 := by linarith
  unfold ballVolume
  rw [Real.mul_rpow hω.le (Real.rpow_nonneg hr.le _), ← Real.rpow_mul hr.le]
  rw [show D * ((D - 1) / D) = D - 1 by field_simp]
  calc
    _ = D * ω ^ ((1 / D) + ((D - 1) / D)) * r ^ (D - 1) := by
      rw [← add_div, show (1 + (D - 1) : ℝ) = D by ring, div_self hDn, Real.rpow_one]
    _ = _ := by rw [Real.rpow_add hω]; ring

theorem deficit_threshold {D c K k N ε : ℝ}
    (hD : 1 < D) (hc : 0 < c) (hε : 0 < ε) (hk : 0 ≤ k) (hK : k ≤ K)
    (hN : (K / (c * ε)) ^ (D / (D - 1)) < N) :
    k / (c * N ^ ((D - 1) / D)) < ε := by
  have hD₀ : 0 < D := by linarith
  have hDm : 0 < D - 1 := sub_pos.mpr hD
  have hbase : 0 ≤ K / (c * ε) := div_nonneg (hk.trans hK) (by positivity)
  have hpos := (Real.rpow_nonneg hbase (D / (D - 1))).trans_lt hN
  have hpow := Real.rpow_lt_rpow (Real.rpow_nonneg hbase _) hN
    (div_pos hDm hD₀)
  rw [← Real.rpow_mul hbase, show D / (D - 1) * ((D - 1) / D) = 1 by field_simp,
    Real.rpow_one] at hpow
  have hK' := (div_lt_iff₀ (mul_pos hc hε)).mp hpow
  apply (div_lt_iff₀ (mul_pos hc (Real.rpow_pos_of_pos hpos _))).mpr
  exact hK.trans_lt (by convert hK' using 1; ring)

theorem isoperimetric_deficit_limit {D c K : ℝ} (hD : 1 < D) (hc : 0 < c)
    (N k : ℕ → ℝ) (hN : Tendsto N atTop atTop)
    (hk : ∀ j, 0 ≤ k j) (hK : ∀ j, k j ≤ K) :
    Tendsto (fun j => k j / (c * (N j) ^ ((D - 1) / D))) atTop (𝓝 0) := by
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  filter_upwards [hN.eventually_gt_atTop ((K / (c * ε)) ^ (D / (D - 1)))] with j hj
  have hn : 0 < N j := (Real.rpow_nonneg (div_nonneg ((hk j).trans (hK j)) (by positivity)) _).trans_lt hj
  rw [Real.dist_eq, sub_zero, abs_of_nonneg (div_nonneg (hk j) (mul_nonneg hc.le (Real.rpow_nonneg hn.le _)))]
  exact deficit_threshold hD hc hε (hk j) (hK j) hj

end QBDMathlib.Ch15
