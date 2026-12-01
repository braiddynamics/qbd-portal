module

public import QBDMathlib.Ch14.L14_4_2_FirstLawEntanglementEquilibrium
public import QBDMathlib.Ch14.L14_4_3_SakharovInducedMetricElasticity
public import QBDMathlib.Ch14.L14_4_4_RaychaudhuriHorizonFocusing
public import QBDMathlib.Ch14.L14_3_3_PoincareCovariance
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.Data.Fin.VecNotation

@[expose] public section

open Matrix Set Filter MeasureTheory
open scoped Matrix Topology BigOperators Interval

namespace QBDMathlib.Ch14

theorem entropy_equilibrium_coupling {c hbar G IR IT : ℝ}
    (hc : 0 < c) (hh : 0 < hbar) (hG : 0 < G) :
    0 = -(c^3/(4*hbar*G))*IR + (2*Real.pi/(hbar*c))*IT ↔
      IR = einsteinCoupling c G * IT := by
  unfold einsteinCoupling
  constructor <;> intro h <;> field_simp [hc.ne', hh.ne', hG.ne'] at h ⊢
  all_goals linear_combination h

noncomputable def pencilAverage (f : ℝ → ℝ) (L : ℝ) : ℝ :=
  2/L^2 * ∫ t in (0 : ℝ)..L, t * f t

theorem shrinking_pencil_limit (f : ℝ → ℝ) (hf : Continuous f) :
    Tendsto (pencilAverage f) (𝓝[>] 0) (𝓝 (f 0)) := by
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  obtain ⟨δ, hδ, hclose⟩ := Metric.continuousAt_iff.mp (hf.continuousAt (x := 0)) (ε/2) (by positivity)
  have hev : ∀ᶠ L : ℝ in 𝓝[>] (0 : ℝ), L ∈ Ioo (0 : ℝ) δ :=
    Ioo_mem_nhdsGT hδ
  filter_upwards [hev] with L hL
  have hint := (continuous_id.mul hf).intervalIntegrable (μ := volume) 0 L
  have hic := (continuous_id.mul (continuous_const (y := f 0))).intervalIntegrable (μ := volume) 0 L
  have hconst : (∫ t in (0 : ℝ)..L, t * f 0) = f 0 * L^2/2 := by
    rw [intervalIntegral.integral_mul_const, integral_id]
    ring
  have heq : pencilAverage f L - f 0 =
      (2/L^2) * ∫ t in (0 : ℝ)..L, t * (f t - f 0) := by
    unfold pencilAverage
    simp_rw [mul_sub]
    rw [intervalIntegral.integral_sub (f := fun t => t * f t)
      (g := fun t => t * f 0) hint hic, hconst]
    field_simp [hL.1.ne']
  have hb : (∫ t in (0 : ℝ)..L, (ε/2)*t) = (ε/2)*L^2/2 := by
    rw [intervalIntegral.integral_const_mul, integral_id]
    ring
  have hbound : |∫ t in (0 : ℝ)..L, t * (f t - f 0)| ≤ (ε/2)*L^2/2 := by
    rw [← hb]
    apply abs_interval_integral_le_of_le hL.1.le
      ((continuous_id.mul (hf.sub continuous_const)).intervalIntegrable _ _)
      ((continuous_const.mul continuous_id).intervalIntegrable _ _)
    intro t ht
    change |t * (f t - f 0)| ≤ (ε/2)*t
    rw [abs_mul, abs_of_nonneg ht.1, mul_comm (ε/2)]
    apply mul_le_mul_of_nonneg_left _ ht.1
    exact (by
      simpa [Real.dist_eq, abs_of_nonneg ht.1] using hclose (x := t) (by
        simpa [Real.dist_eq, abs_of_nonneg ht.1] using ht.2.trans_lt hL.2) :
      |f t - f 0| < ε/2).le
  rw [Real.dist_eq, heq, abs_mul, abs_of_nonneg (by positivity)]
  apply lt_of_le_of_lt (mul_le_mul_of_nonneg_left hbound (by positivity))
  have he : (2/L^2) * ((ε/2)*L^2/2) = ε/2 := by field_simp [hL.1.ne']
  linarith

theorem pencil_equilibrium_at_tip (R T : ℝ → ℝ) (hR : Continuous R) (hT : Continuous T)
    {c hbar G : ℝ} (hc : 0 < c) (hh : 0 < hbar) (hG : 0 < G)
    (heq : ∀ᶠ L in 𝓝[>] (0 : ℝ),
      0 = -(c^3/(4*hbar*G))*(∫ t in (0 : ℝ)..L, t * R t) +
        (2*Real.pi/(hbar*c))*(∫ t in (0 : ℝ)..L, t * T t)) :
    R 0 = einsteinCoupling c G * T 0 := by
  apply tendsto_nhds_unique (shrinking_pencil_limit R hR)
  refine (tendsto_const_nhds.mul (shrinking_pencil_limit T hT)).congr' ?_
  filter_upwards [heq] with L hL
  unfold pencilAverage
  rw [(entropy_equilibrium_coupling hc hh hG).mp hL, mul_left_comm]

theorem pencil_equilibrium_at_tip_with_error (R T opticalError : ℝ → ℝ)
    (hR : Continuous R) (hT : Continuous T)
    {c hbar G C : ℝ} (hc : 0 < c) (hh : 0 < hbar) (hG : 0 < G)
    (herr : ∀ᶠ L in 𝓝[>] (0 : ℝ), |opticalError L| ≤ C*L^3)
    (heq : ∀ᶠ L in 𝓝[>] (0 : ℝ),
      opticalError L = -(c^3/(4*hbar*G))*(∫ t in (0 : ℝ)..L, t * R t) +
        (2*Real.pi/(hbar*c))*(∫ t in (0 : ℝ)..L, t * T t)) :
    R 0 = einsteinCoupling c G * T 0 := by
  have hlim := ((shrinking_pencil_limit R hR).const_mul (-(c^3/(4*hbar*G)))).add
    ((shrinking_pencil_limit T hT).const_mul (2*Real.pi/(hbar*c)))
  have he' : (fun L : ℝ => (2/L^2)*opticalError L) =ᶠ[𝓝[>] 0]
      (fun L => -(c^3/(4*hbar*G))*pencilAverage R L + (2*Real.pi/(hbar*c))*pencilAverage T L) := by
    filter_upwards [heq] with L hL
    dsimp [pencilAverage]
    rw [hL]
    ring
  have hlim' := (focusing_normalized_limit opticalError C herr).congr' he'
  exact (entropy_equilibrium_coupling hc hh hG).mp (tendsto_nhds_unique hlim' hlim)

private theorem quadratic_fin_four (B : LorentzMatrix) (u : MinkowskiVector) :
    quadraticForm B u =
      ∑ i : SpacetimeIndex, ∑ j : SpacetimeIndex, u i * (B i j * u j) := by
  simp [quadraticForm, mulVec, dotProduct, Finset.mul_sum]

theorem minkowski_null_cone_tensor (B : LorentzMatrix) (hB : Bᵀ = B)
    (hnull : ∀ k, quadraticForm minkowski k = 0 → quadraticForm B k = 0) :
    B = (-B 0 0) • minkowski := by
  have hs (i j : SpacetimeIndex) : B j i = B i j := congrFun (congrFun hB i) j
  have htest (k : MinkowskiVector) (hk : -(k 0)^2 + (k 1)^2 + (k 2)^2 + (k 3)^2 = 0) :=
    hnull k (by rw [minkowski_quadratic]; simpa [Fin.sum_univ_three, add_assoc] using hk)
  have h1 := htest ![1,1,0,0] (by norm_num)
  have h2 := htest ![1,-1,0,0] (by norm_num)
  have h3 := htest ![1,0,1,0] (by norm_num)
  have h4 := htest ![1,0,-1,0] (by norm_num)
  have h5 := htest ![1,0,0,1] (by norm_num)
  have h6 := htest ![1,0,0,-1] (by norm_num)
  have h7 := htest ![√2,1,1,0] (by simp [Real.sq_sqrt]; norm_num)
  have h8 := htest ![√2,1,0,1] (by simp [Real.sq_sqrt]; norm_num)
  have h9 := htest ![√2,0,1,1] (by simp [Real.sq_sqrt]; norm_num)
  norm_num [quadratic_fin_four, Fin.sum_univ_four, hs 0 1, hs 0 2, hs 0 3, hs 1 2,
    hs 1 3, hs 2 3, mul_comm (√2)] at h1 h2 h3 h4 h5 h6 h7 h8 h9
  have h01 : B 0 1 = 0 := by linarith
  have h02 : B 0 2 = 0 := by linarith
  have h03 : B 0 3 = 0 := by linarith
  have h11 : B 1 1 = -B 0 0 := by linarith
  have h22 : B 2 2 = -B 0 0 := by linarith
  have h33 : B 3 3 = -B 0 0 := by linarith
  have hsq : (√2 : ℝ) * √2 = 2 := by rw [← sq, Real.sq_sqrt (by norm_num)]
  have h12 : B 1 2 = 0 := by
    simp [h01, h02, h11, h22] at h7
    nlinarith [congrArg (fun x : ℝ => B 0 0 * x) hsq]
  have h13 : B 1 3 = 0 := by
    simp [h01, h03, h11, h33] at h8
    nlinarith [congrArg (fun x : ℝ => B 0 0 * x) hsq]
  have h23 : B 2 3 = 0 := by
    simp [h02, h03, h22, h33] at h9
    nlinarith [congrArg (fun x : ℝ => B 0 0 * x) hsq]
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [minkowski, h01, h02, h03, h11, h22, h33, h12, h13, h23,
      hs 0 1, hs 0 2, hs 0 3, hs 1 2, hs 1 3, hs 2 3]

theorem lorentzian_null_cone_tensor (e g B : LorentzMatrix)
    (he : IsUnit e.det) (hg : g = eᵀ * minkowski * e) (hB : Bᵀ = B)
    (hnull : ∀ k, quadraticForm g k = 0 → quadraticForm B k = 0) :
    ∃! f : ℝ, B = f • g := by
  let D := e⁻¹
  have hED : e * D = 1 := mul_nonsing_inv e he
  have hDE : D * e = 1 := nonsing_inv_mul e he
  have hDT : Dᵀ * eᵀ = 1 := by rw [← transpose_mul, hED, transpose_one]
  have hET : eᵀ * Dᵀ = 1 := by rw [← transpose_mul, hDE, transpose_one]
  have hcancel (A : LorentzMatrix) : eᵀ * (Dᵀ * A * D) * e = A := by
    calc
      _ = (eᵀ * Dᵀ) * A * (D * e) := by simp [Matrix.mul_assoc]
      _ = A := by rw [hET, hDE, Matrix.one_mul, Matrix.mul_one]
  have hpull : Dᵀ * g * D = minkowski := by
    rw [hg]
    calc
      _ = (Dᵀ * eᵀ) * minkowski * (e*D) := by simp [Matrix.mul_assoc]
      _ = _ := by rw [hDT, hED, Matrix.one_mul, Matrix.mul_one]
  have hsym : (Dᵀ * B * D)ᵀ = Dᵀ * B * D := by
    simp [transpose_mul, hB, Matrix.mul_assoc]
  have hprop := minkowski_null_cone_tensor _ hsym (by
    intro k hk
    rw [quadratic_pullback]
    apply hnull
    rwa [← quadratic_pullback, hpull])
  let f := -(Dᵀ * B * D) 0 0
  have hf : B = f • g := by
    rw [← hcancel B, hprop, hg, Matrix.mul_smul, Matrix.smul_mul]
  refine ⟨f, hf, fun a ha => ?_⟩
  have h := congrArg (fun A : LorentzMatrix => (Dᵀ * A * D) 0 0) (ha.symm.trans hf)
  simpa [Matrix.mul_smul, Matrix.smul_mul, hpull, minkowski] using h

noncomputable def einsteinTensorAt (g Ric : LorentzMatrix) (scalar : ℝ) : LorentzMatrix :=
  Ric - (scalar/2) • g

theorem covariant_closure {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    (U : Set X) (ho : IsOpen U) (hc : IsPreconnected U)
    (f scalar : X → ℝ) (hf : DifferentiableOn ℝ f U) (hs : DifferentiableOn ℝ scalar U)
    (divRic divStress : X → X →L[ℝ] ℝ) (κ : ℝ)
    (hBianchi : ∀ x ∈ U, divRic x = (1/2 : ℝ) • fderiv ℝ scalar x)
    (hConserved : ∀ x ∈ U, divStress x = 0)
    (hDivergence : ∀ x ∈ U, divRic x + fderiv ℝ f x = κ • divStress x) :
    ∃ Λ : ℝ, ∀ x ∈ U, f x + scalar x / 2 = Λ := by
  let F := fun x => f x + (1/2 : ℝ) • scalar x
  have hF : DifferentiableOn ℝ F U := fun x hx =>
    (hf x hx).add (((hs x hx).hasFDerivWithinAt.const_smul (1/2 : ℝ)).differentiableWithinAt)
  have hzero (x : X) (hx : x ∈ U) : fderiv ℝ F x = 0 := by
    have hd := hDivergence x hx
    rw [hBianchi x hx, hConserved x hx, smul_zero, add_comm] at hd
    have hdf := (hf x hx).differentiableAt (ho.mem_nhds hx)
    have hds := (hs x hx).differentiableAt (ho.mem_nhds hx)
    exact (hdf.hasFDerivAt.add (hds.hasFDerivAt.const_smul (1/2 : ℝ))).fderiv.trans hd
  obtain ⟨Λ, hΛ⟩ := ho.exists_is_const_of_fderiv_eq_zero hc hF hzero
  refine ⟨Λ, fun x hx => ?_⟩
  calc
    _ = F x := by dsimp [F]; ring
    _ = Λ := hΛ x hx

theorem trace_reversed_einstein (g Ric T : LorentzMatrix) (scalar f Λ κ : ℝ)
    (heq : Ric + f • g = κ • T) (hΛ : f + scalar/2 = Λ) :
    einsteinTensorAt g Ric scalar + Λ • g = κ • T := by
  rw [← hΛ, einsteinTensorAt, add_smul, ← heq]
  abel

noncomputable def vacuumStress (g : LorentzMatrix) (V₀ : ℝ) : LorentzMatrix := (-V₀) • g

noncomputable def restMetric (g : LorentzMatrix) (u : MinkowskiVector) : LorentzMatrix :=
  g + vecMulVec (g *ᵥ u) (g *ᵥ u)

noncomputable def vacuumPressure (g : LorentzMatrix) (u : MinkowskiVector) (V₀ : ℝ) : ℝ :=
  (1/3) * Matrix.trace (g⁻¹ * restMetric g u * g⁻¹ * vacuumStress g V₀)

theorem homogeneous_vacuum_pressure (g : LorentzMatrix) (u : MinkowskiVector) (V₀ : ℝ)
    (hg : IsUnit g.det) (hu : quadraticForm g u = -1) :
    quadraticForm (vacuumStress g V₀) u = V₀ ∧ vacuumPressure g u V₀ = -V₀ := by
  constructor
  · unfold vacuumStress quadraticForm at *
    rw [Matrix.smul_mulVec, dotProduct_smul, hu]
    ring
  · unfold vacuumPressure vacuumStress restMetric
    rw [Matrix.mul_smul, Matrix.mul_assoc (g⁻¹ * (g + vecMulVec (g *ᵥ u) (g *ᵥ u))),
      nonsing_inv_mul _ hg, Matrix.mul_one, Matrix.trace_smul, Matrix.mul_add,
      nonsing_inv_mul _ hg, Matrix.mul_vecMulVec, Matrix.mulVec_mulVec, nonsing_inv_mul _ hg,
      Matrix.one_mulVec, Matrix.trace_add, Matrix.trace_one, Matrix.trace_vecMulVec]
    unfold quadraticForm at hu
    rw [hu]
    norm_num
    ring

theorem homogeneous_vacuum_equation_of_state (g : LorentzMatrix) (u : MinkowskiVector) (V₀ : ℝ)
    (hg : IsUnit g.det) (hu : quadraticForm g u = -1) (hV : V₀ ≠ 0) :
    vacuumPressure g u V₀ / quadraticForm (vacuumStress g V₀) u = -1 := by
  obtain ⟨hρ, hp⟩ := homogeneous_vacuum_pressure g u V₀ hg hu
  rw [hρ, hp, neg_div, div_self hV]

theorem homogeneous_vacuum_shear (g : LorentzMatrix) (u : MinkowskiVector) (V₀ : ℝ)
    (hg : IsUnit g.det) (hu : quadraticForm g u = -1) :
    vacuumStress g V₀ - V₀ • vecMulVec (g *ᵥ u) (g *ᵥ u) -
      vacuumPressure g u V₀ • restMetric g u = 0 := by
  rw [(homogeneous_vacuum_pressure g u V₀ hg hu).2]
  simp only [vacuumStress, restMetric, neg_smul, smul_add]
  abel

theorem homogeneous_vacuum_shift (g E T : LorentzMatrix) (Λ κ V₀ : ℝ)
    (h : E + Λ • g = κ • (T + vacuumStress g V₀)) :
    E + (Λ + κ*V₀) • g = κ • T := by
  rw [add_smul, ← add_assoc, h, vacuumStress, smul_add, smul_smul, mul_neg, neg_smul]
  abel

theorem einstein_field_equations (U : Set MinkowskiVector) (ho : IsOpen U) (hc : IsPreconnected U)
    (g Ric stress : MinkowskiVector → LorentzMatrix) (scalar : MinkowskiVector → ℝ)
    (κ : ℝ) (hscalar : DifferentiableOn ℝ scalar U)
    (hframe : ∀ x ∈ U, ∃ e : LorentzMatrix, IsUnit e.det ∧ g x = eᵀ * minkowski * e)
    (hsymm : ∀ x ∈ U, (Ric x - κ • stress x)ᵀ = Ric x - κ • stress x)
    (hnull : ∀ x ∈ U, ∀ k, quadraticForm (g x) k = 0 →
      quadraticForm (Ric x - κ • stress x) k = 0)
    (f : MinkowskiVector → ℝ) (hf : DifferentiableOn ℝ f U)
    (hcalibratedTrace : ∀ x ∈ U, ∀ a : ℝ, Ric x - κ • stress x = a • g x → f x = -a)
    (divRic divStress : MinkowskiVector → MinkowskiVector →L[ℝ] ℝ)
    (hBianchi : ∀ x ∈ U, divRic x = (1/2 : ℝ) • fderiv ℝ scalar x)
    (hConserved : ∀ x ∈ U, divStress x = 0)
    (hCompatibility : ∀ x ∈ U, Ric x + f x • g x = κ • stress x →
      divRic x + fderiv ℝ f x = κ • divStress x) :
    ∃ Λ : ℝ, ∀ x ∈ U, einsteinTensorAt (g x) (Ric x) (scalar x) + Λ • g x = κ • stress x := by
  have hfield x (hx : x ∈ U) : Ric x + f x • g x = κ • stress x := by
    obtain ⟨e, he, hg⟩ := hframe x hx
    obtain ⟨a, ha, _⟩ := lorentzian_null_cone_tensor e (g x) _ he hg (hsymm x hx) (hnull x hx)
    rw [hcalibratedTrace x hx a ha, neg_smul, ← ha]
    abel
  obtain ⟨Λ, hΛ⟩ := covariant_closure U ho hc f scalar hf hscalar divRic divStress κ
    hBianchi hConserved (fun x hx => hCompatibility x hx (hfield x hx))
  exact ⟨Λ, fun x hx => trace_reversed_einstein _ _ _ _ _ _ _ (hfield x hx) (hΛ x hx)⟩

end QBDMathlib.Ch14
