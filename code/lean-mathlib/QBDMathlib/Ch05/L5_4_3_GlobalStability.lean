module

public import QBDMathlib.Ch05.Defs
public import Mathlib.Analysis.Calculus.Deriv.MeanValue
public import Mathlib.Analysis.Complex.ExponentialBounds
public import Mathlib.Analysis.Real.Pi.Bounds
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv

@[expose] public section

open Set Filter QBDMathlib.Ch04
open scoped Topology

namespace QBDMathlib.Ch05

noncomputable section

def polynomialDrift (quadratic linear density : ℝ) : ℝ :=
  quadratic * density ^ 2 - linear * density

theorem drift_poly_factorization (quadratic linear density : ℝ) :
    polynomialDrift quadratic linear density = density * (quadratic * density - linear) := by
  unfold polynomialDrift
  ring

theorem extinction_basin_negative {quadratic linear density : ℝ}
    (positive : 0 < density) (subcritical : quadratic * density - linear < 0) :
    polynomialDrift quadratic linear density < 0 := by
  rw [drift_poly_factorization]
  exact mul_neg_of_pos_of_neg positive subcritical

theorem gradient_dominance_implies_stability {creation deletion : ℝ}
    (dominates : creation < deletion) : creation - deletion < 0 :=
  sub_neg.mpr dominates

theorem perturbation_restoration_velocity {creation deletion perturbation : ℝ}
    (stable : creation - deletion < 0) (positive : 0 < perturbation) :
    perturbation * (creation - deletion) < 0 :=
  mul_neg_of_pos_of_neg positive stable

private theorem friction_lower : (19 / 8 : ℝ) ≤ 6 * frictionCoefficient := by
  have hs := Real.sqrt_pos.2 (show 0 < 2 * Real.pi by positivity)
  have hs' := Real.sq_sqrt (show 0 ≤ 2 * Real.pi by positivity)
  unfold frictionCoefficient
  rw [mul_one_div, le_div_iff₀ hs]
  nlinarith [Real.pi_lt_d2, sq_nonneg (Real.sqrt (2 * Real.pi) - 48 / 19)]

private theorem catalysis_lower : (10 : ℝ) ≤ 6 * catalysisCoefficient := by
  unfold catalysisCoefficient
  linarith [Real.exp_one_gt_d9]

private theorem flux_deriv (drive friction catalysis density : ℝ) :
    HasDerivAt (netFlux drive friction catalysis)
      ((18 * density - (drive + 9 * density ^ 2) * (6 * friction)) *
        Real.exp (-(6 * friction) * density) - (1 / 2 + 6 * catalysis * density)) density := by
  have x := hasDerivAt_id density
  have expRule := ((x.const_mul (-(6 * friction))).exp)
  have cre := ((x.pow 2).const_mul (9 : ℝ)).const_add drive
  have del := (x.const_mul (1 / 2 : ℝ)).mul ((x.const_mul (6 * catalysis)).const_add 1)
  convert (cre.mul expRule).sub del using 1
  · ext r
    simp [netFlux, creationFlux, baselineDeletionFlux, additionTension]
    ring_nf; simp
  · simp only [id_eq, Pi.pow_apply]
    ring

private theorem reference_flux_deriv_bound {drive density : ℝ}
    (source : 0 ≤ drive) (hr : 0 ≤ density) :
    deriv (netFlux drive frictionCoefficient catalysisCoefficient) density < -(1 / 1000) := by
  rw [(flux_deriv _ _ _ _).deriv]
  let a := 6 * frictionCoefficient
  let b := 6 * catalysisCoefficient
  change (18 * density - (drive + 9 * density ^ 2) * a) * Real.exp (-a * density) -
    (1 / 2 + b * density) < -(1 / 1000)
  have ha : 19 / 8 ≤ a := friction_lower
  have hb : 10 ≤ b := catalysis_lower
  have hax : (19 / 8 : ℝ) * density ≤ a * density :=
    mul_le_mul_of_nonneg_right ha hr
  have ex : 0 < Real.exp (a * density) := Real.exp_pos _
  have negExp : Real.exp (-a * density) = (Real.exp (a * density))⁻¹ := by
    rw [neg_mul, Real.exp_neg]
  have hden : 1 + (19 / 8 : ℝ) * density ≤ Real.exp (a * density) := by
    linarith [Real.add_one_le_exp (a * density)]
  have hdel : (1 / 2 : ℝ) + 10 * density - 1 / 1000 ≤ 1 / 2 + b * density - 1 / 1000 := by
    linarith [mul_le_mul_of_nonneg_right hb hr]
  have prod := mul_le_mul hdel hden (by positivity) (by linarith [mul_nonneg (show 0 ≤ b by linarith) hr])
  have small : 18 * density <
      ((1 / 2 : ℝ) + 10 * density - 1 / 1000) * (1 + 19 / 8 * density) := by
    nlinarith [sq_nonneg (density - 287 / 2000)]
  rw [negExp, ← div_eq_mul_inv, sub_lt_iff_lt_add, div_lt_iff₀ ex]
  have dropped : 0 ≤ (drive + 9 * density ^ 2) * a := by
    exact mul_nonneg (by positivity) (by linarith)
  nlinarith

theorem reference_flux_deriv_neg {drive density : ℝ} (source : 0 ≤ drive) (hr : 0 ≤ density) :
    deriv (netFlux drive frictionCoefficient catalysisCoefficient) density < 0 :=
  (reference_flux_deriv_bound source hr).trans (by norm_num)

theorem global_stability {drive : ℝ} (source : 0 < drive) :
    ∃! density : ℝ, 0 < density ∧
      TranscendentalBalance drive frictionCoefficient catalysisCoefficient density ∧
      deriv (netFlux drive frictionCoefficient catalysisCoefficient) density < 0 := by
  let F := netFlux drive frictionCoefficient catalysisCoefficient
  have continuous : Continuous F := continuous_iff_continuousAt.mpr
    (fun _ => (flux_deriv _ _ _ _).continuousAt)
  have decreasing : StrictAntiOn F (Ici 0) :=
    strictAntiOn_of_deriv_neg (convex_Ici _) continuous.continuousOn
      (fun _ hx => reference_flux_deriv_neg source.le (interior_subset hx))
  have zero : F 0 = drive := by simp [F, netFlux, creationFlux, baselineDeletionFlux, additionTension]
  let R := drive + 1
  have rpos : 0 < R := by dsimp [R]; linarith
  have large : F R < 0 := by
    let a := 6 * frictionCoefficient
    let b := 6 * catalysisCoefficient
    have ax := mul_le_mul_of_nonneg_right (show 19 / 8 ≤ a from friction_lower) rpos.le
    have bx := mul_le_mul_of_nonneg_right (show 10 ≤ b from catalysis_lower) rpos.le
    have ee : 1 + (19 / 8 : ℝ) * R ≤ Real.exp (a * R) := by
      linarith [Real.add_one_le_exp (a * R)]
    have dd : (1 / 2 : ℝ) * R * (1 + 10 * R) ≤ (1 / 2) * R * (1 + b * R) :=
      mul_le_mul_of_nonneg_left (by linarith) (by positivity)
    have pp := mul_le_mul dd ee (by positivity)
      (mul_nonneg (by positivity) (by linarith [mul_nonneg (show 0 ≤ b by linarith [catalysis_lower]) rpos.le]))
    have small : drive + 9 * R ^ 2 < (1 / 2 : ℝ) * R * (1 + 10 * R) * (1 + 19 / 8 * R) := by
      have rone : 1 ≤ R := by dsimp [R]; linarith
      have hh := mul_nonneg (sq_nonneg R) (sub_nonneg.mpr rone)
      have hh' := mul_nonneg rpos.le (sub_nonneg.mpr rone)
      nlinarith [show drive = R - 1 by dsimp [R]; ring]
    change (drive + 9 * R ^ 2) * Real.exp (-frictionCoefficient * (6 * R)) -
      (1 / 2) * R * (1 + b * R) < 0
    rw [show -frictionCoefficient * (6 * R) = -(a * R) by dsimp [a]; ring,
      Real.exp_neg, ← div_eq_mul_inv, sub_neg, div_lt_iff₀ (Real.exp_pos _)]
    exact small.trans_le pp
  obtain ⟨root, hr, balance⟩ := intermediate_value_Icc' rpos.le continuous.continuousOn
    (show 0 ∈ Icc (F R) (F 0) from ⟨large.le, zero ▸ source.le⟩)
  have positive : 0 < root := by
    refine lt_of_le_of_ne hr.1 ?_
    intro eq
    rw [← eq, zero] at balance
    exact source.ne' balance
  have balance_iff (r : ℝ) : TranscendentalBalance drive frictionCoefficient catalysisCoefficient r ↔
      F r = 0 := sub_eq_zero.symm
  refine ⟨root, ⟨positive, (balance_iff root).mpr balance, reference_flux_deriv_neg source.le positive.le⟩, ?_⟩
  intro other h
  exact decreasing.injOn h.1.le positive.le ((balance_iff other).mp h.2.1 |>.trans balance.symm)

/-- Every globally defined nonnegative solution of the reference scalar equation
converges to its equilibrium. The squared error has an exponential envelope. -/
theorem reference_solution_converges {drive root : ℝ} (source : 0 ≤ drive) (rootNonneg : 0 ≤ root)
    (balance : TranscendentalBalance drive frictionCoefficient catalysisCoefficient root)
    (solution : ℝ → ℝ) (nonneg : ∀ t ≥ 0, 0 ≤ solution t)
    (ode : ∀ t ≥ 0, HasDerivAt solution
      (netFlux drive frictionCoefficient catalysisCoefficient (solution t)) t) :
    Tendsto solution atTop (𝓝 root) := by
  let F := netFlux drive frictionCoefficient catalysisCoefficient
  let k : ℝ := 1 / 1000
  have fk (x : ℝ) : HasDerivAt (fun y => F y + k * y)
      (deriv F x + k) x := by
    have fd : HasDerivAt F (deriv F x) x := by
      rw [(flux_deriv drive frictionCoefficient catalysisCoefficient x).deriv]
      exact flux_deriv _ _ _ _
    simpa only [id_eq, mul_one, Pi.add_def] using fd.add ((hasDerivAt_id x).const_mul k)
  have decrease : StrictAntiOn (fun x => F x + k * x) (Ici 0) := by
    apply strictAntiOn_of_deriv_neg (convex_Ici _)
      (continuous_iff_continuousAt.mpr (fun x => (fk x).continuousAt)).continuousOn
    intro x hx
    rw [(fk x).deriv]
    have h := reference_flux_deriv_bound source (interior_subset hx)
    dsimp [k, F]
    linarith
  have rootZero : F root = 0 := sub_eq_zero.mpr balance
  have dissipates (x : ℝ) (hx : 0 ≤ x) : (x - root) * F x ≤ -k * (x - root) ^ 2 := by
    rcases lt_trichotomy x root with h | rfl | h
    · have bound := decrease hx rootNonneg h
      change F root + k * root < F x + k * x at bound
      rw [rootZero, zero_add] at bound
      have prod := mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr h.le)
        (show 0 ≤ F x + k * (x - root) by linarith)
      nlinarith
    · simp
    · have bound := decrease rootNonneg hx h
      change F x + k * x < F root + k * root at bound
      rw [rootZero, zero_add] at bound
      have prod := mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr h.le)
        (show F x + k * (x - root) ≤ 0 by linarith)
      nlinarith
  let energy (t : ℝ) := (solution t - root) ^ 2 * Real.exp ((2 * k) * t)
  have ed (t : ℝ) (ht : 0 ≤ t) : HasDerivAt energy
      (((2 * (solution t - root)) * F (solution t) +
        (2 * k) * (solution t - root) ^ 2) * Real.exp ((2 * k) * t)) t := by
    have rule := (((ode t ht).sub_const root).pow 2).mul
      (((hasDerivAt_id t).const_mul (2 * k)).exp)
    convert rule using 1
    · rfl
    · simp only [id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one, mul_one, Pi.pow_apply, F]
      ring
  have eAnti : AntitoneOn energy (Ici 0) := by
    apply antitoneOn_of_deriv_nonpos (convex_Ici _)
    · exact fun t ht => (ed t ht).continuousAt.continuousWithinAt
    · intro t ht
      exact (ed t (interior_subset ht)).differentiableAt.differentiableWithinAt
    · intro t ht
      have ht' : 0 ≤ t := interior_subset ht
      rw [(ed t ht').deriv]
      exact mul_nonpos_of_nonpos_of_nonneg (by nlinarith [dissipates _ (nonneg t ht')])
        (Real.exp_nonneg _)
  have envelope (t : ℝ) (ht : 0 ≤ t) :
      (solution t - root) ^ 2 ≤ (solution 0 - root) ^ 2 * Real.exp (-((2 * k) * t)) := by
    have h := eAnti (mem_Ici.mpr le_rfl) (mem_Ici.mpr ht) ht
    have ex := Real.exp_pos ((2 * k) * t)
    rw [Real.exp_neg, ← div_eq_mul_inv, le_div_iff₀ ex]
    simpa [energy] using h
  have expZero : Tendsto (fun t : ℝ => Real.exp (-((2 * k) * t))) atTop (𝓝 0) :=
    Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop (by norm_num [k]))
  have errorZero : Tendsto (fun t => (solution t - root) ^ 2) atTop (𝓝 0) :=
    squeeze_zero' (Eventually.of_forall fun _ => sq_nonneg _)
      ((eventually_ge_atTop (0 : ℝ)).mono fun t ht => envelope t ht)
      (by simpa using expZero.const_mul ((solution 0 - root) ^ 2))
  apply tendsto_iff_dist_tendsto_zero.mpr
  simpa only [Function.comp_def, Real.sqrt_sq_eq_abs, Real.sqrt_zero, Real.dist_eq] using
    (Real.continuous_sqrt.tendsto 0).comp errorZero

end

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.drift_poly_factorization
#print axioms QBDMathlib.Ch05.extinction_basin_negative
#print axioms QBDMathlib.Ch05.gradient_dominance_implies_stability
#print axioms QBDMathlib.Ch05.perturbation_restoration_velocity
#print axioms QBDMathlib.Ch05.global_stability

