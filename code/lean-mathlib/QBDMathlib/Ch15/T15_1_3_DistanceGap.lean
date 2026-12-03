module

public import QBDMathlib.Ch15.L15_1_4_StabilizerCommutation
public import QBDMathlib.Ch15.L15_1_5_BellStabilizerCertification
public import QBDMathlib.Ch15.L15_1_6_DirectionalMomentSuppression
public import QBDMathlib.Ch15.L15_1_7_GeodesicScreeningStability
public import QBD.Ch15.T15_1_3_GridDistanceGapCore
public import Mathlib.Order.Filter.AtTopBot.Field

@[expose] public section

namespace QBDMathlib.Ch15

open Set Filter MeasureTheory
open scoped ComplexOrder RealInnerProductSpace
open QBD.Ch15

theorem distance_gap {Curve V : Type*} [Nonempty Curve] (u v : Curve → ℝ)
    (adj : V → V → Prop) (x y : V) {ε c ℓ : ℝ} {bulk topo d₀ : ℕ}
    (hε₀ : 0 ≤ ε) (hε : ε < 1) (hc : 0 < c) (hℓ : 0 < ℓ)
    (ht : Shortest adj x y topo) (hbridge : Path adj x y d₀) (ht₀ : 0 < topo)
    (hu : ∀ γ, 0 ≤ u γ)
    (h : ∀ γ, Real.sqrt (1 - ε) * u γ ≤ v γ ∧ v γ ≤ Real.sqrt (1 + ε) * u γ)
    (calibration : c * ℓ * bulk ≤ sInf (range u)) :
    Real.sqrt (1 - ε) * (c * ℓ * bulk) ≤ sInf (range v) ∧ topo ≤ d₀ ∧
      Real.sqrt (1 - ε) * c * (bulk : ℝ) / d₀ ≤ sInf (range v) / (ℓ * topo) := by
  have hlo := Real.sqrt_nonneg (1 - ε)
  have hhi : 0 < Real.sqrt (1 + ε) := Real.sqrt_pos.mpr (by linarith)
  have dist := (mul_le_mul_of_nonneg_left calibration hlo).trans
    (length_infimum_comparison u v hlo hhi hu h).1
  have hops := ht.2 _ hbridge
  refine ⟨dist, hops, ?_⟩
  have ht' : 0 < (topo : ℝ) := by exact_mod_cast ht₀
  have hd : (topo : ℝ) ≤ d₀ := by exact_mod_cast hops
  calc
    _ ≤ Real.sqrt (1 - ε) * c * (bulk : ℝ) / topo :=
      div_le_div_of_nonneg_left (by positivity) ht' hd
    _ ≤ _ := by
      rw [le_div_iff₀ (mul_pos hℓ ht')]
      convert dist using 1
      field_simp

theorem distance_ratio_diverges {ι : Type*} {l : Filter ι} {bulk ratio ε : ι → ℝ}
    {c d₀ εmax : ℝ} (hc : 0 < c) (hd : 0 < d₀) (he : εmax < 1)
    (hbulk : Tendsto bulk l atTop) (hpos : ∀ᶠ x in l, 0 ≤ bulk x)
    (hε : ∀ᶠ x in l, ε x ≤ εmax)
    (hbound : ∀ᶠ x in l, Real.sqrt (1 - ε x) * c * bulk x / d₀ ≤ ratio x) :
    Tendsto ratio l atTop := by
  have k : 0 < Real.sqrt (1 - εmax) * c / d₀ :=
    div_pos (mul_pos (Real.sqrt_pos.mpr (by linarith)) hc) hd
  refine tendsto_atTop_mono' l ?_ (hbulk.const_mul_atTop k)
  filter_upwards [hpos, hε, hbound] with x hx he hb
  calc
    _ = Real.sqrt (1 - εmax) * c * bulk x / d₀ := by ring
    _ ≤ Real.sqrt (1 - ε x) * c * bulk x / d₀ :=
      div_le_div_of_nonneg_right
        (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (Real.sqrt_le_sqrt (by linarith)) hc.le) hx)
        hd.le
    _ ≤ _ := hb

theorem grid_bridge_certifies_bell {L : ℕ} (hL : 2 ≤ L) (U ρ : TwoQubit)
    (hu : star U * U = 1) (hxU : U * XX = XX * U) (hzU : U * ZZ = ZZ * U)
    (hρ : ρ.PosSemidef) (ht : ρ.trace = 1)
    (hx : (ρ * XX).trace = 1) (hz : (ρ * ZZ).trace = 1) :
    Shortest GridStep (origin hL) (corner hL) (2 * (L - 1)) ∧
      Shortest (BridgeStep hL) (origin hL) (corner hL) 1 ∧
      U * ρ * star U = rhoPhiPlus := by
  refine ⟨bulk_shortest hL, topo_shortest hL, bell_stabilizer_certification _ ?_ ?_ ?_ ?_⟩
  · simpa only [Matrix.star_eq_conjTranspose] using hρ.mul_mul_conjTranspose_same U
  · rwa [Matrix.trace_mul_comm, ← Matrix.mul_assoc, hu, Matrix.one_mul]
  · rwa [conserved_expectation U ρ XX hu hxU]
  · rwa [conserved_expectation U ρ ZZ hu hzU]

theorem moment_screened_grid_distance {L : ℕ} (hL : 2 ≤ L)
    {E Curve T ι κ : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [Nonempty Curve]
    [MeasurableSpace T] (μ : Measure T) [Fintype ι] [Nonempty ι] [Fintype κ] [Nonempty κ]
    (n : ι → E) (b : κ → E) (hn : ∀ i, ‖n i‖ = 1) (hb : ∀ i, ‖b i‖ = 1)
    (velocity : Curve → T → E) (g g' : Curve → T → ℝ) {m k c ℓ : ℝ}
    (hm : 0 < m) (hk : 0 ≤ k) (hc : 0 < c) (hℓ : 0 < ℓ)
    (hε : k * bridgeFraction (Fintype.card κ) (Fintype.card ι) / m < 1)
    (hg : ∀ γ, Integrable (fun t => Real.sqrt (g γ t)) μ)
    (hg' : ∀ γ, Integrable (fun t => Real.sqrt (g' γ t)) μ)
    (hcoercive : ∀ γ, ∀ᵐ t ∂μ, m * ‖velocity γ t‖ ^ 2 ≤ g γ t)
    (hperturb : ∀ γ, ∀ᵐ t ∂μ, |g' γ t - g γ t| ≤
      k * ‖blend (bridgeFraction (Fintype.card κ) (Fintype.card ι)) (momentMean b) (momentMean n) -
        momentMean n‖ * ‖velocity γ t‖ ^ 2)
    (calibration : c * ℓ * (↑(2 * (L - 1)) : ℝ) ≤
      sInf (range fun γ => ∫ t, Real.sqrt (g γ t) ∂μ)) :
    let f := bridgeFraction (Fintype.card κ) (Fintype.card ι)
    let ε := k * f / m
    let distance := sInf (range fun γ => ∫ t, Real.sqrt (g' γ t) ∂μ)
    Real.sqrt (1 - ε) * (c * ℓ * (↑(2 * (L - 1)) : ℝ)) ≤ distance ∧
      Real.sqrt (1 - ε) * c * (↑(2 * (L - 1)) : ℝ) ≤ distance / ℓ := by
  dsimp only
  let f := bridgeFraction (Fintype.card κ) (Fintype.card ι)
  have hf : 0 ≤ f := by dsimp [f, bridgeFraction]; positivity
  have hD := bridge_operator_norm n b hn hb hf
  have compare γ := integral_length_comparison hε (hg γ) (hg' γ) (by
    filter_upwards [hcoercive γ, hperturb γ] with t hgt hpt
    have hq : 0 ≤ ‖velocity γ t‖ ^ 2 := sq_nonneg _
    have hp := hpt.trans (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hD hk) hq)
    have h := metric_comparison hm (mul_nonneg hk hf) hgt hp
    exact ⟨(mul_nonneg hm.le hq).trans hgt, h.1, h.2⟩)
  have result := distance_gap (fun γ => ∫ t, Real.sqrt (g γ t) ∂μ)
    (fun γ => ∫ t, Real.sqrt (g' γ t) ∂μ) (BridgeStep hL) (origin hL) (corner hL)
    (div_nonneg (mul_nonneg hk hf) hm.le) hε hc hℓ (topo_shortest hL) (topo_shortest hL).1
    (by decide) (fun γ => integral_nonneg fun _ => Real.sqrt_nonneg _) compare calibration
  exact ⟨result.1, by simpa using result.2.2⟩

end QBDMathlib.Ch15
