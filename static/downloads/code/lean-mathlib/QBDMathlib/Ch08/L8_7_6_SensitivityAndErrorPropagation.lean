module

public import QBDMathlib.Ch05.T5_4_2_VacuumStability
public import QBDMathlib.Ch08.L8_7_3_BosonMassPrediction
public import QBDMathlib.Ch08.L8_7_4_DimensionfulVEVScaling
public import QBDMathlib.Ch08.Defs
public import Mathlib.Analysis.Calculus.Deriv.Prod
public import Mathlib.Analysis.Calculus.Deriv.Comp
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Log.Deriv

@[expose] public section

open scoped Topology

namespace QBDMathlib.Ch08

theorem implicit_density_sensitivity (current : ℝ × ℝ → ℝ) (density : ℝ → ℝ)
    {x rate : ℝ} (D : (ℝ × ℝ) →L[ℝ] ℝ)
    (gradient : HasFDerivAt current D (x, density x)) (path : HasDerivAt density rate x)
    (balance : ∀ᶠ t in 𝓝 x, current (t, density t) = 0)
    (simple : D (0, 1) ≠ 0) : rate = -D (1, 0) / D (0, 1) := by
  have joint := (hasDerivAt_id x).prodMk path
  have derivative : HasDerivAt (fun t => current (t, density t)) (D (1, rate)) x :=
    gradient.comp_hasDerivAt x joint
  have zero : HasDerivAt (fun t => current (t, density t)) 0 x :=
    (hasDerivAt_const x (0 : ℝ)).congr_of_eventuallyEq balance
  have eq := derivative.unique zero
  rw [show (1, rate) = (1, 0) + rate • ((0, 1) : ℝ × ℝ) by ext <;> simp, map_add, map_smul] at eq
  apply (eq_div_iff simple).mpr
  change D (1, 0) + rate * D (0, 1) = 0 at eq
  linarith

theorem charged_log_sensitivity (scale : ℝ) {density rate x : ℝ} (ρ : ℝ → ℝ)
    (positive : 0 < scale) (hd : ρ x = density) (densityPos : 0 < density)
    (derivative : HasDerivAt ρ rate x) :
    HasDerivAt (fun t => Real.log (scale * ρ t)) (rate / density) x := by
  have dp : 0 < scale * ρ x := by rw [hd]; positivity
  have rule := (derivative.const_mul scale).log dp.ne'
  rw [hd, mul_div_mul_left _ _ positive.ne'] at rule
  exact rule

theorem neutral_log_sensitivity {scale x dr ds : ℝ} (ρ mixing : ℝ → ℝ)
    (positive : 0 < scale) (densityPos : 0 < ρ x) (below : mixing x < 1)
    (hρ : HasDerivAt ρ dr x) (hs : HasDerivAt mixing ds x) :
    HasDerivAt (fun t => Real.log (scale * ρ t / Real.sqrt (1 - mixing t)))
      (dr / ρ x + ds / (2 * (1 - mixing x))) x := by
  have factor := sub_pos.mpr below
  have sqrtPos := Real.sqrt_pos.mpr factor
  have hf : HasDerivAt (fun t => Real.sqrt (1 - mixing t))
      (-(ds / (2 * Real.sqrt (1 - mixing x)))) x := by
    have rule := (Real.hasDerivAt_sqrt factor.ne').comp x (hs.const_sub 1)
    convert rule using 1
    · rfl
    · ring
  have a := charged_log_sensitivity scale ρ positive rfl densityPos hρ
  have b := hf.log sqrtPos.ne'
  have expression := a.sub b
  have coefficient :
      dr / ρ x - (-(ds / (2 * Real.sqrt (1 - mixing x)))) / Real.sqrt (1 - mixing x) =
        dr / ρ x + ds / (2 * (1 - mixing x)) := by
    rw [neg_div, sub_neg_eq_add, div_div]
    have sq := Real.sq_sqrt factor.le
    rw [show 2 * Real.sqrt (1 - mixing x) * Real.sqrt (1 - mixing x) =
      2 * Real.sqrt (1 - mixing x) ^ 2 by ring, sq]
  rw [coefficient] at expression
  apply expression.congr_of_eventuallyEq
  have evρ := hρ.continuousAt.eventually (eventually_gt_nhds densityPos)
  have evs := hs.continuousAt.eventually (eventually_lt_nhds below)
  filter_upwards [evρ, evs] with t ht hs'
  exact Real.log_div (mul_ne_zero positive.ne' ht.ne') (Real.sqrt_pos.mpr (sub_pos.mpr hs')).ne'

theorem neutral_relative_error_bound (density mixing densityRate mixingRate : ℝ) :
    |densityRate / density + mixingRate / (2 * (1 - mixing))| ≤
      |densityRate / density| + |mixingRate / (2 * (1 - mixing))| :=
  abs_add_le _ _

open QBDMathlib.Ch04 QBDMathlib.Ch05 in
theorem equilibrium_jacobian_ne_zero {ρ : ℝ} (nonneg : 0 ≤ ρ) :
    deriv (netFlux geometricSelfEnergy frictionCoefficient catalysisCoefficient) ρ ≠ 0 :=
  (reference_flux_deriv_neg (by unfold geometricSelfEnergy; positivity) nonneg).ne

theorem relative_quadrature_product {c x y : ℝ} (hc : c ≠ 0) (hx : x ≠ 0) (hy : y ≠ 0)
    (σx σy : ℝ) :
    ((c * y * σx) ^ 2 + (c * x * σy) ^ 2) / (c * x * y) ^ 2 =
      (σx / x) ^ 2 + (σy / y) ^ 2 := by
  field_simp

theorem relative_quadrature_w_mass {g v : ℝ} (hg : g ≠ 0) (hv : v ≠ 0) (σg σv : ℝ) :
    (((v / 2) * σg) ^ 2 + ((g / 2) * σv) ^ 2) / wBosonMass g v ^ 2 =
      (σg / g) ^ 2 + (σv / v) ^ 2 := by
  have formula := relative_quadrature_product (c := 1 / 2) (by norm_num) hg hv σg σv
  rwa [show (1 / 2 : ℝ) * v = v / 2 by ring,
    show (1 / 2 : ℝ) * g = g / 2 by ring,
    show g / 2 * v = wBosonMass g v by unfold wBosonMass; ring] at formula

theorem relative_quadrature_vev_density {m a ρ : ℝ} {c : Nat}
    (hm : 0 < m) (ha : 0 < a) (hc : 0 < c) (hρ : 0 < ρ) (σρ : ℝ) :
    let relative := deriv (fun r => geometricReservoir m a r c) ρ * σρ / geometricReservoir m a ρ c
    relative = (1 / 2) * (σρ / ρ) ∧ relative ^ 2 = (1 / 4) * (σρ / ρ) ^ 2 := by
  have h := geometricReservoir_density_elasticity hm ha hc hρ
  have first : deriv (fun r => geometricReservoir m a r c) ρ * σρ / geometricReservoir m a ρ c =
      (1 / 2) * (σρ / ρ) := by
    rw [← h]
    field_simp [hρ.ne']
  exact ⟨first, by rw [first]; ring⟩

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.implicit_density_sensitivity
#print axioms QBDMathlib.Ch08.equilibrium_jacobian_ne_zero
#print axioms QBDMathlib.Ch08.relative_quadrature_product
#print axioms QBDMathlib.Ch08.relative_quadrature_w_mass
#print axioms QBDMathlib.Ch08.relative_quadrature_vev_density
