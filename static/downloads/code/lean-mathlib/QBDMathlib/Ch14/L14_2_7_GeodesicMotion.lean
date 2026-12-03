module

public import QBDMathlib.Ch14.Defs
public import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
public import Mathlib.Analysis.Calculus.ContDiff.Deriv
public import Mathlib.Analysis.Calculus.Deriv.Prod
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.Distribution.AEEqOfIntegralContDiff
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
public import Mathlib.MeasureTheory.Measure.OpenPos
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

@[expose] public section

open Filter MeasureTheory Set Matrix
open scoped Topology ContDiff BigOperators Matrix

namespace QBDMathlib.Ch14

abbrev Coordinates := SpacetimeIndex → ℝ
abbrev PhasePoint := Coordinates × Coordinates

def coordinateVector (i : SpacetimeIndex) : Coordinates := Pi.single i 1

/-- Vary the position and velocity in the same coordinate direction, with velocity
variation given by the derivative of the scalar test function. -/
noncomputable def variedAction (L : PhasePoint → ℝ) (a b : ℝ)
    (γ v : ℝ → Coordinates) (i : SpacetimeIndex) (φ : ℝ → ℝ) (ε : ℝ) : ℝ :=
  ∫ t in a..b, L (γ t + (ε * φ t) • coordinateVector i,
                  v t + (ε * deriv φ t) • coordinateVector i)

def IsStationary (L : PhasePoint → ℝ) (a b : ℝ) (γ v : ℝ → Coordinates) : Prop :=
  ∀ i (φ : ℝ → ℝ), ContDiff ℝ ∞ φ → HasCompactSupport φ → tsupport φ ⊆ Ioo a b →
    deriv (variedAction L a b γ v i φ) 0 = 0

noncomputable def positionPartial (L : PhasePoint → ℝ) (p : PhasePoint) (i : SpacetimeIndex) : ℝ :=
  fderiv ℝ L p (coordinateVector i, 0)

noncomputable def velocityPartial (L : PhasePoint → ℝ) (p : PhasePoint) (i : SpacetimeIndex) : ℝ :=
  fderiv ℝ L p (0, coordinateVector i)

theorem action_first_variation (L : PhasePoint → ℝ) (hL : ContDiff ℝ 2 L)
    (a b : ℝ) (γ v : ℝ → Coordinates) (hγ : ContDiff ℝ 1 γ) (hv : ContDiff ℝ 1 v)
    (i : SpacetimeIndex) (φ : ℝ → ℝ) (hφ : ContDiff ℝ ∞ φ) :
    HasDerivAt (variedAction L a b γ v i φ)
      (∫ t in a..b, positionPartial L (γ t, v t) i * φ t +
          velocityPartial L (γ t, v t) i * deriv φ t) 0 := by
  let W : ℝ → PhasePoint := fun t => (φ t • coordinateVector i, deriv φ t • coordinateVector i)
  let F : ℝ → ℝ → ℝ := fun ε t => L ((γ t, v t) + ε • W t)
  have hφ' : ContDiff ℝ 1 (deriv φ) := ContDiff.deriv' (hφ.of_le (show (1 : ℕ∞ω) + 1 ≤ ∞ by simp))
  have hW : ContDiff ℝ 1 W := by
    dsimp [W]
    exact ((hφ.of_le (by simp)).smul contDiff_const).prodMk (hφ'.smul contDiff_const)
  have hF : ContDiff ℝ 1 F.uncurry := by
    change ContDiff ℝ 1 (fun p : ℝ × ℝ => L ((γ p.2, v p.2) + p.1 • W p.2))
    exact (hL.of_le (by norm_num)).comp
      (((hγ.prodMk hv).comp contDiff_snd).add (contDiff_fst.smul (hW.comp contDiff_snd)))
  have hdiff t : HasDerivAt (fun ε => F ε t) (fderiv ℝ L (γ t, v t) (W t)) 0 := by
    have hline : HasDerivAt (fun ε : ℝ => (γ t, v t) + ε • W t) (W t) 0 := by
      simpa using ((hasDerivAt_id (0 : ℝ)).smul_const (W t)).const_add (γ t, v t)
    have h := (hL.differentiable (by norm_num) (γ t, v t)).hasFDerivAt
    exact h.comp_hasDerivAt_of_eq 0 hline (by simp)
  have hfd : Continuous (fun t => fderiv ℝ (fun ε => F ε t) 0) := by
    have heq : (fun t => fderiv ℝ (fun ε => F ε t) 0) =
        fun t => ContinuousLinearMap.smulRight (1 : ℝ →L[ℝ] ℝ)
          (fderiv ℝ L (γ t, v t) (W t)) := by
      funext t
      exact (hdiff t).hasFDerivAt.fderiv
    rw [heq]
    apply (ContinuousLinearMap.smulRightL ℝ ℝ ℝ (1 : ℝ →L[ℝ] ℝ)).continuous.comp
    exact (((hL.fderiv_right (m := 0) (by norm_num)).continuous.comp
      (hγ.continuous.prodMk hv.continuous)).clm_apply hW.continuous)
  have hintegral := (intervalIntegral.hasFDerivAt_integral_of_contDiffOn
    (μ := volume) (a := a) (b := b) (u := univ) (x₀ := (0 : ℝ)) univ_mem hF.contDiffOn).hasDerivAt
  rw [ContinuousLinearMap.intervalIntegral_apply (hfd.intervalIntegrable _ _)] at hintegral
  have hval (t : ℝ) : (fderiv ℝ (fun ε => F ε t) 0) 1 =
      positionPartial L (γ t, v t) i * φ t + velocityPartial L (γ t, v t) i * deriv φ t := by
    change deriv (fun ε => F ε t) 0 = _
    rw [(hdiff t).deriv]
    have hw : W t = φ t • (coordinateVector i, 0) + deriv φ t • (0, coordinateVector i) := by
      ext <;> simp [W]
    rw [hw, map_add, map_smul, map_smul]
    simp [positionPartial, velocityPartial, smul_eq_mul, mul_comm]
  simp_rw [hval] at hintegral
  convert hintegral using 1
  ext ε
  unfold variedAction F W
  simp [mul_smul]

/-- Fixed-endpoint stationarity implies the classical Euler–Lagrange equation
on the interior of the interval. -/
theorem euler_lagrange (L : PhasePoint → ℝ) (hL : ContDiff ℝ 2 L)
    {a b : ℝ} (γ v : ℝ → Coordinates)
    (hγ : ContDiff ℝ 1 γ) (hv : ContDiff ℝ 1 v)
    (hs : IsStationary L a b γ v) (i : SpacetimeIndex) :
    EqOn (fun t => deriv (fun s => velocityPartial L (γ s, v s) i) t)
      (fun t => positionPartial L (γ t, v t) i) (Ioo a b) := by
  let P := fun t => velocityPartial L (γ t, v t) i
  let Q := fun t => positionPartial L (γ t, v t) i
  have hd := (hL.fderiv_right (m := 1) (by norm_num)).comp (hγ.prodMk hv)
  have hP : ContDiff ℝ 1 P := hd.clm_apply contDiff_const
  have hQ : ContDiff ℝ 1 Q := hd.clm_apply contDiff_const
  have hp' : Continuous (deriv P) := hP.continuous_deriv_one
  have hR : Continuous (fun t => Q t - deriv P t) := hQ.continuous.sub hp'
  have hae := isOpen_Ioo.ae_eq_zero_of_integral_contDiff_smul_eq_zero
    (μ := volume) (hR.locallyIntegrable.locallyIntegrableOn (s := Ioo a b)) (by
      intro φ hφ hcompact hsupp
      have hae0 : (∫ t in a..b, Q t * φ t + P t * deriv φ t) = 0 :=
        (action_first_variation L hL a b γ v hγ hv i φ hφ).deriv.symm.trans
          (hs i φ hφ hcompact hsupp)
      have hφ' : Continuous (deriv φ) := hφ.continuous_deriv (by simp)
      have hφa : φ a = 0 := by
        by_contra h
        exact (lt_irrefl a) (hsupp (subset_tsupport _ h)).1
      have hφb : φ b = 0 := by
        by_contra h
        exact (lt_irrefl b) (hsupp (subset_tsupport _ h)).2
      have hibp := intervalIntegral.integral_mul_deriv_eq_deriv_mul_of_hasDerivAt
        hP.continuous.continuousOn hφ.continuous.continuousOn
        (fun t _ => (hP.differentiable (by norm_num) t).hasDerivAt)
        (fun t _ => (hφ.differentiable (by simp) t).hasDerivAt)
        (hp'.intervalIntegrable a b) (hφ'.intervalIntegrable a b)
      rw [hφa, hφb, mul_zero, mul_zero, sub_self, zero_sub] at hibp
      have hsum := intervalIntegral.integral_add
        (μ := volume) (f := fun t => Q t * φ t) (g := fun t => P t * deriv φ t)
        (hQ.continuous.mul hφ.continuous |>.intervalIntegrable a b)
        (hP.continuous.mul hφ' |>.intervalIntegrable a b)
      rw [hsum, hibp] at hae0
      rw [← intervalIntegral.integral_eq_integral_of_support_subset (a := a) (b := b)
        (f := fun t => φ t • (Q t - deriv P t)) (by
          intro t ht
          have hφt : t ∈ Function.support φ := by
            intro hz
            exact ht (by simp [hz])
          exact Ioo_subset_Ioc_self (hsupp (subset_tsupport _ hφt)))]
      simp only [smul_eq_mul, mul_sub]
      rw [intervalIntegral.integral_sub (μ := volume) (f := fun t => φ t * Q t) (g := fun t => φ t * deriv P t)
        (hφ.continuous.mul hQ.continuous |>.intervalIntegrable a b)
        (hφ.continuous.mul hp' |>.intervalIntegrable a b)]
      simpa only [mul_comm (φ _) (Q _), mul_comm (φ _) (deriv P _), sub_eq_add_neg] using hae0)
  have heq : EqOn (fun t => Q t - deriv P t) (fun _ => 0) (Ioo a b) :=
    Measure.eqOn_open_of_ae_eq ((ae_restrict_iff' measurableSet_Ioo).mpr hae) isOpen_Ioo
      hR.continuousOn continuousOn_const
  intro t ht
  exact (sub_eq_zero.mp (heq ht)).symm

noncomputable def kineticLagrangian
    (g : Coordinates → Matrix SpacetimeIndex SpacetimeIndex ℝ) (p : PhasePoint) : ℝ :=
  (1 / 2) * quadraticForm (g p.1) p.2

noncomputable def properTimeLagrangian
    (g : Coordinates → Matrix SpacetimeIndex SpacetimeIndex ℝ) (p : PhasePoint) : ℝ :=
  Real.sqrt (-quadraticForm (g p.1) p.2)

def HasTimelikeSpeed (g : Coordinates → Matrix SpacetimeIndex SpacetimeIndex ℝ)
    (γ v : ℝ → Coordinates) (a b c : ℝ) : Prop :=
  0 < c ∧ ∀ t ∈ Icc a b, quadraticForm (g (γ t)) (v t) = -(c ^ 2)

theorem kinetic_contDiff {n : ℕ∞ω} (g : Coordinates → Matrix SpacetimeIndex SpacetimeIndex ℝ)
    (hg : ∀ i j, ContDiff ℝ n (fun x => g x i j)) : ContDiff ℝ n (kineticLagrangian g) := by
  unfold kineticLagrangian quadraticForm dotProduct Matrix.mulVec
  refine contDiff_const.mul (ContDiff.sum fun i _ => ?_)
  exact ((contDiff_pi.mp contDiff_snd) i).mul
    (ContDiff.sum fun j _ => ((hg i j).comp contDiff_fst).mul ((contDiff_pi.mp contDiff_snd) j))

noncomputable def metricPartial (g : Coordinates → Matrix SpacetimeIndex SpacetimeIndex ℝ)
    (x : Coordinates) (i j k : SpacetimeIndex) : ℝ :=
  fderiv ℝ (fun y => g y j k) x (coordinateVector i)

private theorem directional_derivative (L : PhasePoint → ℝ) {p w : PhasePoint}
    (hL : DifferentiableAt ℝ L p) :
    HasDerivAt (fun ε : ℝ => L (p + ε • w)) (fderiv ℝ L p w) 0 := by
  have hline : HasDerivAt (fun ε : ℝ => p + ε • w) w 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).smul_const w).const_add p
  exact hL.hasFDerivAt.comp_hasDerivAt_of_eq 0 hline (by simp)

theorem kinetic_positionPartial (g : Coordinates → Matrix SpacetimeIndex SpacetimeIndex ℝ)
    (hg : ∀ i j, ContDiff ℝ 1 (fun x => g x i j)) (x v : Coordinates) (i : SpacetimeIndex) :
    positionPartial (kineticLagrangian g) (x, v) i =
      (1 / 2) * ∑ j, ∑ k, v j * (metricPartial g x i j k * v k) := by
  have hdg j k : HasDerivAt (fun ε : ℝ => g (x + ε • coordinateVector i) j k)
      (metricPartial g x i j k) 0 := by
    have hline : HasDerivAt (fun ε : ℝ => x + ε • coordinateVector i) (coordinateVector i) 0 := by
      simpa using ((hasDerivAt_id (0 : ℝ)).smul_const (coordinateVector i)).const_add x
    exact ((hg j k).differentiable (by norm_num) x).hasFDerivAt.comp_hasDerivAt_of_eq
      0 hline (by simp)
  have hd := (HasDerivAt.fun_sum (u := Finset.univ) fun j _ =>
    HasDerivAt.fun_sum (u := Finset.univ) fun k _ =>
      ((hdg j k).mul_const (v k)).const_mul (v j)).const_mul (1 / 2)
  have hl := directional_derivative (kineticLagrangian g) (p := (x, v))
    (w := (coordinateVector i, 0)) ((kinetic_contDiff g hg).differentiable (by norm_num) _)
  apply hl.unique
  simpa [kineticLagrangian, quadraticForm, dotProduct, Matrix.mulVec, Finset.mul_sum] using hd

theorem kinetic_velocityPartial (g : Coordinates → Matrix SpacetimeIndex SpacetimeIndex ℝ)
    (hg : ∀ i j, ContDiff ℝ 1 (fun x => g x i j))
    (hsymm : ∀ x i j, g x i j = g x j i) (x v : Coordinates) (i : SpacetimeIndex) :
    velocityPartial (kineticLagrangian g) (x, v) i = ∑ j, g x i j * v j := by
  let e := coordinateVector i
  have hdv j : HasDerivAt (fun ε : ℝ => v j + ε * e j) (e j) 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).mul_const (e j)).const_add (v j)
  have hd := (HasDerivAt.fun_sum (u := Finset.univ) fun j _ =>
    HasDerivAt.fun_sum (u := Finset.univ) fun k _ =>
      (hdv j).mul ((hdv k).const_mul (g x j k))).const_mul (1 / 2)
  have hl := directional_derivative (kineticLagrangian g) (p := (x, v)) (w := (0, e))
    ((kinetic_contDiff g hg).differentiable (by norm_num) _)
  have hderiv : HasDerivAt (fun ε : ℝ => kineticLagrangian g ((x, v) + ε • (0, e)))
      ((1 / 2) * ∑ j, ∑ k, (e j * (g x j k * v k) + v j * (g x j k * e k))) 0 := by
    convert hd using 1
    · funext ε
      simp [kineticLagrangian, quadraticForm, dotProduct, Matrix.mulVec, Finset.mul_sum]
    · simp
  change fderiv ℝ (kineticLagrangian g) (x, v) (0, e) = _
  rw [hl.unique hderiv]
  have h₁ : (∑ j, ∑ k, e j * (g x j k * v k)) = ∑ k, g x i k * v k := by
    simp only [e, coordinateVector, Pi.single_apply, ite_mul, one_mul, zero_mul]
    rw [Finset.sum_comm]
    simp
  have h₂ : (∑ j, ∑ k, v j * (g x j k * e k)) = ∑ j, g x i j * v j := by
    simp only [e, coordinateVector, Pi.single_apply, mul_ite, mul_one, mul_zero]
    simp only [Finset.sum_ite_eq', Finset.mem_univ, ite_true]
    exact Finset.sum_congr rfl fun j _ => by rw [hsymm x j i, mul_comm]
  simp only [Finset.sum_add_distrib, h₁, h₂]
  ring

/-- Contraction of the Christoffel symbols of the first kind with the two velocities.
The symmetric terms in the two velocity indices have the same contraction. -/
noncomputable def christoffelForce
    (g : Coordinates → Matrix SpacetimeIndex SpacetimeIndex ℝ)
    (x v : Coordinates) : Coordinates := fun i =>
  (∑ j, fderiv ℝ (fun y => g y i j) x v * v j) -
    (1 / 2) * ∑ j, ∑ k, v j * (metricPartial g x i j k * v k)

/-- Christoffel symbols of the first kind in the coordinate frame. -/
noncomputable def loweredChristoffel
    (g : Coordinates → Matrix SpacetimeIndex SpacetimeIndex ℝ)
    (x : Coordinates) (i j k : SpacetimeIndex) : ℝ :=
  (metricPartial g x j i k + metricPartial g x k i j - metricPartial g x i j k) / 2

theorem christoffelForce_eq_contraction
    (g : Coordinates → Matrix SpacetimeIndex SpacetimeIndex ℝ)
    (x v : Coordinates) (i : SpacetimeIndex) :
    christoffelForce g x v i = ∑ j, ∑ k, loweredChristoffel g x i j k * v j * v k := by
  have hv : (∑ j, v j • coordinateVector j) = v := by
    funext k
    simp [coordinateVector, Pi.single_apply, Finset.sum_apply, Pi.smul_apply,
      smul_eq_mul, mul_ite]
  have hd k : fderiv ℝ (fun y => g y i k) x v =
      ∑ j, v j * metricPartial g x j i k := by
    conv_lhs => rw [← hv]
    simp [metricPartial, map_sum, smul_eq_mul]
  unfold christoffelForce
  simp only [hd, loweredChristoffel, Finset.sum_mul]
  rw [Finset.sum_comm (f := fun j k => v k * metricPartial g x k i j * v j)]
  simp only [sub_mul, add_mul, div_mul_eq_mul_div, mul_div_assoc, Finset.sum_sub_distrib,
    Finset.sum_add_distrib, ← Finset.sum_div]
  rw [show (∑ j, ∑ k, metricPartial g x k i j * v j * v k) =
      ∑ j, ∑ k, metricPartial g x j i k * v j * v k by
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun k _ => by ring]
  have h₁ : (∑ j, ∑ k, v j * metricPartial g x j i k * v k) =
      ∑ j, ∑ k, metricPartial g x j i k * v j * v k :=
    Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun k _ => by ring
  have h₂ : (∑ j, ∑ k, v j * (metricPartial g x i j k * v k)) =
      ∑ j, ∑ k, metricPartial g x i j k * v j * v k :=
    Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun k _ => by ring
  rw [h₁, h₂]
  ring

theorem lowered_christoffel_unique
    (g : Coordinates → Matrix SpacetimeIndex SpacetimeIndex ℝ)
    (hsymm : ∀ x i j, g x i j = g x j i) (x : Coordinates) :
    ∃! C : SpacetimeIndex → SpacetimeIndex → SpacetimeIndex → ℝ,
      (∀ i j k, C i j k = C i k j) ∧
      (∀ i j k, C i j k + C k j i = metricPartial g x j i k) := by
  have hsym j i k : metricPartial g x j i k = metricPartial g x j k i := by
    unfold metricPartial
    rw [show (fun y => g y i k) = fun y => g y k i from funext fun y => hsymm y i k]
  refine ⟨loweredChristoffel g x, ⟨?_, ?_⟩, ?_⟩
  · intro i j k
    unfold loweredChristoffel
    rw [hsym i j k]
    ring
  · intro i j k
    unfold loweredChristoffel
    rw [← hsym j i k, ← hsym i j k, ← hsym k i j]
    ring
  · intro C hC
    funext i j k
    unfold loweredChristoffel
    have h₁ := hC.2 i j k
    have h₂ := hC.2 i k j
    have h₃ := hC.2 j i k
    rw [hC.1 i k j, hC.1 j k i] at h₂
    rw [hC.1 k i j] at h₃
    linarith

/-- Inverse metric contraction raises the free index in the geodesic equation. -/
theorem kinetic_geodesic (g : Coordinates → Matrix SpacetimeIndex SpacetimeIndex ℝ)
    (hg : ∀ i j, ContDiff ℝ 2 (fun x => g x i j))
    (hsymm : ∀ x i j, g x i j = g x j i) (hdet : ∀ x, (g x).det ≠ 0)
    {a b : ℝ} (γ v : ℝ → Coordinates)
    (hγ : ContDiff ℝ 1 γ) (hv : ContDiff ℝ 1 v) (hvelocity : ∀ t, HasDerivAt γ (v t) t)
    (hs : IsStationary (kineticLagrangian g) a b γ v) {t : ℝ} (ht : t ∈ Ioo a b) :
    deriv v t + (g (γ t))⁻¹ *ᵥ christoffelForce g (γ t) (v t) = 0 := by
  have hg₁ i j := (hg i j).of_le (show (1 : ℕ∞ω) ≤ 2 by norm_num)
  have hel := fun i => euler_lagrange _ (kinetic_contDiff g hg) γ v hγ hv hs i ht
  simp only [kinetic_velocityPartial g hg₁ hsymm, kinetic_positionPartial g hg₁] at hel
  have hlow : g (γ t) *ᵥ deriv v t + christoffelForce g (γ t) (v t) = 0 := by
    funext i
    have hdg j := ((hg₁ i j).differentiable (by norm_num) (γ t)).hasFDerivAt.comp_hasDerivAt
      t (hvelocity t)
    have hdv j := (hasDerivAt_pi.mp ((hv.differentiable (by norm_num) t).hasDerivAt)) j
    have hs' := (HasDerivAt.fun_sum (u := Finset.univ) fun j _ => (hdg j).mul (hdv j)).deriv
    have hsum : deriv (fun s => ∑ j, g (γ s) i j * v s j) t =
        ∑ j, (fderiv ℝ (fun x => g x i j) (γ t) (v t) * v t j + g (γ t) i j * deriv v t j) :=
      hs'
    have hi := (hsum.symm.trans (hel i))
    simp only [Pi.add_apply, Pi.zero_apply, Matrix.mulVec, dotProduct, christoffelForce,
      Finset.sum_add_distrib] at hi ⊢
    linarith
  have h := congrArg (fun z => (g (γ t))⁻¹ *ᵥ z) hlow
  rwa [mulVec_add, mulVec_mulVec, nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr (hdet _)),
    one_mulVec, mulVec_zero] at h

theorem constant_metric_geodesic
    (g : Matrix SpacetimeIndex SpacetimeIndex ℝ) (hsymm : ∀ i j, g i j = g j i)
    (hdet : g.det ≠ 0) {a b : ℝ} (γ v : ℝ → Coordinates)
    (hγ : ContDiff ℝ 1 γ) (hv : ContDiff ℝ 1 v) (hvelocity : ∀ t, HasDerivAt γ (v t) t)
    (hs : IsStationary (kineticLagrangian (fun _ => g)) a b γ v) :
    ∀ t ∈ Ioo a b, deriv v t = 0 := by
  intro t ht
  have h := kinetic_geodesic (fun _ => g) (fun _ _ => contDiff_const)
    (fun _ => hsymm) (fun _ => hdet) γ v hγ hv hvelocity hs ht
  have hf : christoffelForce (fun _ => g) (γ t) (v t) = 0 := by
    funext i
    simp [christoffelForce, metricPartial]
  simpa [hf] using h

theorem affine_of_zero_acceleration {a b : ℝ} (γ v : ℝ → Coordinates)
    (hv : Differentiable ℝ v) (hvelocity : ∀ t, HasDerivAt γ (v t) t)
    (hacc : ∀ t ∈ Ioo a b, deriv v t = 0) {s t : ℝ} (hs : s ∈ Ioo a b) (ht : t ∈ Ioo a b) :
    γ t = γ s + (t - s) • v s := by
  have hvconst : ∀ u ∈ Ioo a b, v u = v s := fun u hu =>
    isOpen_Ioo.is_const_of_deriv_eq_zero (convex_Ioo a b).isPreconnected hv.differentiableOn
      hacc hu hs
  let f : ℝ → Coordinates := fun u => γ u - (u - s) • v s
  have hf (u : ℝ) : HasDerivAt f (v u - v s) u := by
    have hline : HasDerivAt (fun y : ℝ => (y - s) • v s) (v s) u := by
      simpa only [id_eq, one_smul] using ((hasDerivAt_id u).sub_const s).smul_const (v s)
    exact (hvelocity u).sub hline
  have hz : EqOn (deriv f) 0 (Ioo a b) := fun u hu => by rw [(hf u).deriv, hvconst u hu, sub_self]; rfl
  have heq := isOpen_Ioo.is_const_of_deriv_eq_zero (convex_Ioo a b).isPreconnected
    (fun u _ => (hf u).differentiableAt.differentiableWithinAt) hz ht hs
  have ha : f t = γ s := by simpa [f] using heq
  exact sub_eq_iff_eq_add.mp ha

/-- At constant timelike speed, the proper-time and kinetic actions have first
variations proportional by the nonzero scalar `-1 / c`. -/
theorem proper_time_first_variation
    (g : Coordinates → Matrix SpacetimeIndex SpacetimeIndex ℝ)
    (hg : ∀ i j, ContDiff ℝ 2 (fun x => g x i j))
    {a b c : ℝ} (hab : a ≤ b) (γ v : ℝ → Coordinates)
    (hγ : ContDiff ℝ 1 γ) (hv : ContDiff ℝ 1 v)
    (hspeed : HasTimelikeSpeed g γ v a b c)
    (i : SpacetimeIndex) (φ : ℝ → ℝ) (hφ : ContDiff ℝ ∞ φ) :
    HasDerivAt (variedAction (properTimeLagrangian g) a b γ v i φ)
      ((-1 / c) * deriv (variedAction (kineticLagrangian g) a b γ v i φ) 0) 0 := by
  let W : ℝ → PhasePoint := fun t => (φ t • coordinateVector i, deriv φ t • coordinateVector i)
  let F : ℝ → ℝ → ℝ := fun ε t => kineticLagrangian g ((γ t, v t) + ε • W t)
  let H : ℝ → ℝ → ℝ := fun ε t => Real.sqrt (-2 * F ε t)
  have hW : ContDiff ℝ 1 W := by
    dsimp [W]
    exact ((hφ.of_le (by simp)).smul contDiff_const).prodMk
      ((ContDiff.deriv' (hφ.of_le (show (1 : ℕ∞ω) + 1 ≤ ∞ by simp))).smul contDiff_const)
  have hk : ContDiff ℝ 1 (kineticLagrangian g) :=
    (kinetic_contDiff g hg).of_le (by norm_num)
  have hF : ContDiff ℝ 1 F.uncurry :=
    hk.comp (((hγ.prodMk hv).comp contDiff_snd).add (contDiff_fst.smul (hW.comp contDiff_snd)))
  have hvalue (t : ℝ) (ht : t ∈ (uIcc a b)) : -2 * F 0 t = c ^ 2 := by
    rw [uIcc_of_le hab] at ht
    simp [F, kineticLagrangian, hspeed.2 t ht]
  let O : Set (ℝ × ℝ) := {p | 0 < -2 * F p.1 p.2}
  have hO : IsOpen O := isOpen_lt continuous_const (continuous_const.mul hF.continuous)
  obtain ⟨U, V, hU, _, hU₀, hV, hUV⟩ :=
    generalized_tube_lemma (isCompact_singleton (x := (0 : ℝ))) (isCompact_uIcc (a := a) (b := b)) hO (by
      rintro ⟨ε, t⟩ ⟨hε, ht⟩
      have he : ε = 0 := hε
      subst ε
      change 0 < -2 * F 0 t
      rw [hvalue t ht]
      exact pow_pos hspeed.1 2)
  have h₀ : U ∈ 𝓝 (0 : ℝ) := hU.mem_nhds (hU₀ (mem_singleton 0))
  have hH : ContDiffOn ℝ 1 H.uncurry (U ×ˢ (uIcc a b)) := by
    apply (contDiff_const.mul hF).contDiffOn.sqrt
    intro p hp
    exact ne_of_gt (show 0 < -2 * F p.1 p.2 from hUV ⟨hp.1, hV hp.2⟩)
  have hIF := intervalIntegral.hasFDerivAt_integral_of_contDiffOn
    (μ := volume) (a := a) (b := b) (u := U) h₀ hF.contDiffOn
  have hIH := intervalIntegral.hasFDerivAt_integral_of_contDiffOn
    (μ := volume) (a := a) (b := b) (u := U) h₀ hH
  have hderiv : EqOn (fun t => fderiv ℝ (fun ε => H ε t) 0)
      (fun t => (-1 / c) • fderiv ℝ (fun ε => F ε t) 0) (uIcc a b) := by
    intro t ht
    have hd : Differentiable ℝ (fun ε => F ε t) :=
      (hF.comp (contDiff_prodMk_left t)).differentiable (by norm_num)
    have hsq : √(c ^ 2) = c := Real.sqrt_sq hspeed.1.le
    have hpos : -2 * F 0 t ≠ 0 := by rw [hvalue t ht]; exact pow_ne_zero _ hspeed.1.ne'
    have hh := ((hd 0).hasDerivAt.const_mul (-2)).sqrt hpos
    have hh' : HasDerivAt (fun ε => H ε t) ((-1 / c) * deriv (fun ε => F ε t) 0) 0 := by
      convert hh using 1
      rw [hvalue t ht, hsq]
      field_simp
    change fderiv ℝ (fun ε => H ε t) 0 = (-1 / c) • fderiv ℝ (fun ε => F ε t) 0
    rw [hh'.hasFDerivAt.fderiv, (hd 0).hasDerivAt.hasFDerivAt.fderiv]
    ext
    simp [smul_eq_mul]
  rw [intervalIntegral.integral_congr hderiv, intervalIntegral.integral_smul] at hIH
  have hproper : variedAction (properTimeLagrangian g) a b γ v i φ =
      fun ε => ∫ t in a..b, H ε t := by
    funext ε
    apply intervalIntegral.integral_congr
    intro t _
    simp [H, F, W, properTimeLagrangian, kineticLagrangian, mul_smul]
  have hkinetic : variedAction (kineticLagrangian g) a b γ v i φ =
      fun ε => ∫ t in a..b, F ε t := by
    funext ε
    simp [variedAction, F, W, mul_smul]
  rw [hproper, hkinetic, hIF.hasDerivAt.deriv]
  simpa using hIH.hasDerivAt

theorem proper_time_geodesic (g : Coordinates → Matrix SpacetimeIndex SpacetimeIndex ℝ)
    (hg : ∀ i j, ContDiff ℝ 2 (fun x => g x i j))
    (hsymm : ∀ x i j, g x i j = g x j i) (hdet : ∀ x, (g x).det ≠ 0)
    {a b c : ℝ} (hab : a ≤ b) (γ v : ℝ → Coordinates)
    (hγ : ContDiff ℝ 1 γ) (hv : ContDiff ℝ 1 v) (hvelocity : ∀ t, HasDerivAt γ (v t) t)
    (hspeed : HasTimelikeSpeed g γ v a b c)
    (hs : IsStationary (properTimeLagrangian g) a b γ v) {t : ℝ} (ht : t ∈ Ioo a b) :
    deriv v t + (g (γ t))⁻¹ *ᵥ christoffelForce g (γ t) (v t) = 0 := by
  apply kinetic_geodesic g hg hsymm hdet γ v hγ hv hvelocity _ ht
  intro i φ hφ hcompact hsupport
  have h := (proper_time_first_variation g hg hab γ v hγ hv hspeed i φ hφ).deriv
  rw [hs i φ hφ hcompact hsupport] at h
  have hc : (-1 : ℝ) / c ≠ 0 := div_ne_zero (by norm_num) hspeed.1.ne'
  exact (mul_eq_zero.mp h.symm).resolve_left hc

end QBDMathlib.Ch14
