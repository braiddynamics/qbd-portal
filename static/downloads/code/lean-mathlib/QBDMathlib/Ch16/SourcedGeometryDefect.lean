module

public import QBDMathlib.Ch16.SourcedGeometryVolume
public import QBDMathlib.Ch16.L16_6_5_CorrectedEntropyDefect

@[expose] public section

namespace QBDMathlib.Ch16.Sourced.Geometry
open Filter MeasureTheory Matrix
open scoped Topology
noncomputable section

variable {d : ℕ} {X C : Type*} [MeasurableSpace X]

/-- The geometric matching and regulator data are inputs. The contraction
and annihilation of tangent vectors are constructed from the volume form. -/
structure LocalCharge (P : Data d X C) (b : Ball d C) where
  plane : Event X → Plane d
  orientation : ∀ p, Oriented (plane p)
  raised : Event X → Ambient d
  pairing : ∀ᵐ p ∂P.μ b, (plane p).g (raised p) ((plane p).basis 0) = density P P.F b p
  outer : ℝ → ℝ
  inner : ℝ → ℝ
  dχ : ℝ → ℝ
  J : ℝ → ℝ
  stokes : ∀ ε > 0, outer ε - inner ε = dχ ε
  offShell : ∀ ε > 0, dχ ε = -2 * J ε / (16 * Real.pi * P.G)
  boundary : Tendsto outer (𝓝[>] 0) (𝓝 (P.h b))
  horizon : Tendsto inner (𝓝[>] 0) (𝓝 (((2 * Real.pi) / (8 * Real.pi * P.G)) * P.area b))
  pullback : Tendsto J (𝓝[>] 0) (𝓝 (∫ p,
    pull (plane p) (raised p) / pull (plane p) ((plane p).basis 0) ∂P.μ b))

structure Dictionaries (P : Data d X C) where
  localCharge : ∀ b, Test P b → LocalCharge P b
  finiteF : ∀ b, Test P b → Integrable (density P P.F b) (P.μ b)
  finiteT : ∀ b, Test P b → Integrable (density P P.T b) (P.μ b)
  corrected : ∀ b, Test P b → P.entropy b = a P b + P.bulk b + P.extra b
  modular : ∀ b, Test P b → P.bulk b = B P P.T b

variable {P : Data d X C} {b : Ball d C}

def LocalCharge.toCharge (l : LocalCharge P b) : Charge P b where
  slice p := asSlice (l.plane p) (l.orientation p)
  raised := l.raised
  pairing := l.pairing
  outer := l.outer
  inner := l.inner
  dχ := l.dχ
  J := l.J
  stokes := l.stokes
  offShell := l.offShell
  boundary := l.boundary
  horizon := l.horizon
  pullback := l.pullback

def Matched (P : Data d X C) := ∀ b, Test P b → P.extra b = 0

def Dictionaries.matching (m : Dictionaries P) (h : Matched P) : Comparison P where
  charge b hb := (m.localCharge b hb).toCharge
  finiteF := m.finiteF
  finiteT := m.finiteT
  corrected := m.corrected
  modular := m.modular
  cancellation := h

theorem residual_flux (hf : Integrable (density P P.F b) (P.μ b))
    (ht : Integrable (density P P.T b) (P.μ b)) :
    B P (E P) b = B P P.F b - k P * B P P.T b := by
  unfold B
  rw [← integral_const_mul, ← integral_sub hf (ht.const_mul _)]
  apply integral_congr_ae
  filter_upwards with p
  change P.weight b p * boostQuadratic (P.F.1 p - k P • P.T.1 p) b.1 = _
  simp only [density, boostQuadratic, sub_mulVec, smul_mulVec, dotProduct_sub,
    dotProduct_smul, smul_eq_mul]
  ring

theorem unmatched_defect (m : Dictionaries P) (hb : Test P b) :
    P.h b - P.entropy b = B P (E P) b / k P - P.extra b := by
  have hk : 0 < k P := by unfold k; have := P.positive; positivity
  rw [m.corrected b hb, m.modular b hb, residual_flux (m.finiteF b hb) (m.finiteT b hb),
    sub_div, mul_div_cancel_left₀ _ hk.ne',
    ← oriented_charge_identity (m.localCharge b hb).toCharge]
  ring

theorem matched_defect (m : Dictionaries P) (hb : Test P b) (h : P.extra b = 0) :
    P.h b - P.entropy b = B P (E P) b / k P := by
  rw [unmatched_defect m hb, h, sub_zero]

theorem law_iff_flux (m : Dictionaries P) :
    FirstLaw P ↔ ∀ b, Test P b → B P (E P) b = k P * P.extra b := by
  have hk : 0 < k P := by unfold k; have := P.positive; positivity
  unfold FirstLaw
  apply forall_congr'
  intro b
  apply forall_congr'
  intro hb
  rw [← sub_eq_zero, unmatched_defect m hb, sub_eq_zero, div_eq_iff hk.ne', mul_comm (P.extra b)]

theorem tangential_flux_zero (h : Tangential P) (b : Ball d C) : B P (E P) b = 0 := by
  unfold Tangential at h
  simp [B, density, h, boostQuadratic]

theorem law_iff_matched (m : Dictionaries P) (h : Tangential P) :
    FirstLaw P ↔ Matched P := by
  have hk : 0 < k P := by unfold k; have := P.positive; positivity
  rw [law_iff_flux m]
  simp only [tangential_flux_zero h, eq_comm (a := (0 : ℝ)), mul_eq_zero,
    hk.ne', false_or, Matched]

theorem tangential_reverse (m : Dictionaries P) (hc : Matched P) (h : Tangential P) :
    FirstLaw P := (law_iff_matched m h).mpr hc

theorem comparison_reverse (m : Comparison P) (h : Tangential P) : FirstLaw P := by
  intro b hb
  apply sub_eq_zero.mp
  rw [corrected_entropy_defect m hb, tangential_flux_zero h, zero_div]

end
end QBDMathlib.Ch16.Sourced.Geometry
