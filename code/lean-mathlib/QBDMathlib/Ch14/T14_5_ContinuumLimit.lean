module

public import Mathlib.Topology.MetricSpace.GromovHausdorff
public import QBDMathlib.Ch11.T11_3_2_CurvatureMonotonicity
public import QBDMathlib.Ch12.T12_1_2_SmoothManifoldLimit
public import QBDMathlib.Ch13.T13_3_2_DiscreteDivergenceFreeGeometry
public import QBDMathlib.Ch14.T14_1_2_SmoothnessOfTheLapse
public import QBDMathlib.Ch14.T14_2_2_EmergentLorentzianManifold
public import QBDMathlib.Ch14.T14_3_2_WightmanCompliance
public import QBDMathlib.Ch14.T14_4_1_EinsteinFieldEquations

@[expose] public section

open Filter Set Matrix MeasureTheory Metric GromovHausdorff
open scoped Matrix Topology ContDiff BigOperators InnerProductSpace Interval
open QBD.Ch14 QBDMathlib.Ch11

namespace QBDMathlib.Ch14

structure LapseComparisonInput (E : Type*) [NormedAddCommGroup E]
    (V : ℕ → Type*) [∀ n, Fintype (V n)] where
  u : ℕ → E
  realize : E → Coordinates → ℝ
  clock : ∀ n, V n → ℝ
  kernel : ∀ n, Coordinates → V n → ℝ
  steps : Summable fun n => ‖u (n+1) - u n‖
  evaluation : ∀ x, Continuous (fun l => realize l x)
  approximation : ∀ n, realize (u n) = localCausalAverage (kernel n) (clock n)
  nonnegative : ∀ n x v, 0 ≤ kernel n x v
  normalized : ∀ n x, ∑ v, kernel n x v = 1
  lower : ℝ
  lowerPos : 0 < lower
  lowerBound : ∀ n v, lower ≤ clock n v
  sobolev : E → ℕ → Prop
  start : ℕ
  base : ∀ l, Tendsto u atTop (𝓝 l) → sobolev l start
  gain : ∀ l s, sobolev l s → sobolev l (s+2)
  embed : ∀ l (s k : ℕ), k+2 < s → sobolev l s → ContDiff ℝ k (realize l)

structure CausalComparisonInput {V : Type} (G : QBD.Ch11.CausalGraph V)
    (r : Coordinates → Coordinates → Prop) (S : Set Coordinates) (φ : V → S)
    (causal : ℝ → ℝ → (ℝ → Coordinates) → Prop) (T : Coordinates → ℝ) : Prop where
  acyclic : IsAcyclic G
  injective : Function.Injective φ
  surjective : Function.Surjective φ
  order : ∀ x y, CausalOrder G x y ↔ r (φ x) (φ y)
  time : IsSmoothGlobalTime causal T
  curves : ∀ x y, r x y → ∃ a b γ, a < b ∧ causal a b γ ∧ γ a = x ∧ γ b = y
  closedDiamonds : ∀ p q, IsClosed {x | causalDiamond r p q x}
  compactContainment : ∀ p q, ∃ K : Set Coordinates, IsCompact K ∧ {x | causalDiamond r p q x} ⊆ K

/-- Optical and modular comparisons identify the tips of the two pencil profiles
with the corresponding null contractions of the continuum tensors. -/
structure EinsteinComparisonInput (U : Set Coordinates)
    (g Ric stress : Coordinates → LorentzMatrix) (scalar : Coordinates → ℝ)
    (c hbar G : ℝ) where
  scalarDiff : DifferentiableOn ℝ scalar U
  symmetry : ∀ x ∈ U, (Ric x - einsteinCoupling c G • stress x)ᵀ =
    Ric x - einsteinCoupling c G • stress x
  pencils : ∀ x ∈ U, ∀ k, quadraticForm (g x) k = 0 →
    ∃ (R T opticalError : ℝ → ℝ) (C : ℝ), Continuous R ∧ Continuous T ∧
      R 0 = quadraticForm (Ric x) k ∧ T 0 = quadraticForm (stress x) k ∧
      (∀ᶠ L in 𝓝[>] (0 : ℝ), |opticalError L| ≤ C*L^3) ∧
      ∀ᶠ L in 𝓝[>] (0 : ℝ),
        opticalError L = -(c^3/(4*hbar*G))*(∫ t in (0 : ℝ)..L, t*R t) +
          (2*Real.pi/(hbar*c))*(∫ t in (0 : ℝ)..L, t*T t)
  traceFunction : Coordinates → ℝ
  traceDiff : DifferentiableOn ℝ traceFunction U
  traceIdentification : ∀ x ∈ U, ∀ a : ℝ,
    Ric x - einsteinCoupling c G • stress x = a • g x → traceFunction x = -a
  divRic : Coordinates → Coordinates →L[ℝ] ℝ
  divStress : Coordinates → Coordinates →L[ℝ] ℝ
  bianchi : ∀ x ∈ U, divRic x = (1/2 : ℝ) • fderiv ℝ scalar x
  conserved : ∀ x ∈ U, divStress x = 0
  compatible : ∀ x ∈ U, Ric x + traceFunction x • g x = einsteinCoupling c G • stress x →
    divRic x + fderiv ℝ traceFunction x = einsteinCoupling c G • divStress x

theorem verify_einstein_comparison (U : Set Coordinates) (ho : IsOpen U) (hcU : IsPreconnected U)
    (g Ric stress : Coordinates → LorentzMatrix) (scalar : Coordinates → ℝ)
    {c hbar G : ℝ} (hc : 0 < c) (hh : 0 < hbar) (hG : 0 < G)
    (hframe : ∀ x ∈ U, ∃ e : LorentzMatrix, IsUnit e.det ∧ g x = eᵀ * minkowski * e)
    (P : EinsteinComparisonInput U g Ric stress scalar c hbar G) :
    ∃ Λ : ℝ, ∀ x ∈ U, einsteinTensorAt (g x) (Ric x) (scalar x) + Λ • g x =
      einsteinCoupling c G • stress x := by
  refine einstein_field_equations U ho hcU g Ric stress scalar _ P.scalarDiff hframe P.symmetry
    ?_ P.traceFunction P.traceDiff P.traceIdentification P.divRic P.divStress
    P.bianchi P.conserved P.compatible
  intro x hx k hk
  obtain ⟨R, T, err, C, hR, hT, h₁, h₂, herr, hP⟩ := P.pencils x hx k hk
  have h := pencil_equilibrium_at_tip_with_error R T err hR hT hc hh hG herr hP
  rw [h₁, h₂] at h
  unfold quadraticForm at h ⊢
  rw [Matrix.sub_mulVec, Matrix.smul_mulVec, dotProduct_sub, dotProduct_smul, h]
  simp

theorem smooth_adm_field (N : Coordinates → ℝ) (β : Coordinates → SpatialIndex → ℝ)
    (h : Coordinates → Matrix SpatialIndex SpatialIndex ℝ)
    (hN : ContDiff ℝ ∞ N) (hβ : ∀ i, ContDiff ℝ ∞ (fun x => β x i))
    (hh : ∀ i j, ContDiff ℝ ∞ (fun x => h x i j)) :
    ∀ i j, ContDiff ℝ ∞ (fun x => admField N β h x i j) := by
  intro i j
  obtain ⟨i, rfl⟩ := spacetimeIndex.surjective i
  obtain ⟨j, rfl⟩ := spacetimeIndex.surjective j
  cases i <;> cases j <;>
    simp only [admField, admMetric, admBlocks, Matrix.reindex_apply, Matrix.submatrix_apply,
      Equiv.symm_apply_apply, Matrix.fromBlocks_apply₁₁, Matrix.fromBlocks_apply₁₂,
      Matrix.fromBlocks_apply₂₁, Matrix.fromBlocks_apply₂₂, Matrix.add_apply, timeBlock,
      Matrix.of_apply, Matrix.mul_apply, Matrix.transpose_apply, shiftColumn] <;> fun_prop

abbrev DoubleStarGain (p q : ℕ) : Prop :=
  let G₀ := orientedDoubleStar p q
  let G₁ := nucleate G₀ (centerEdge p q)
  curvature (graphCost G₀) (causalDistribution G₀) .leftCenter .rightCenter <
    curvature (graphCost G₁) (causalDistribution G₁) (some .leftCenter) (some .rightCenter)

variable {E : Type*} [NormedAddCommGroup E] {V : ℕ → Type*} [∀ n, Fintype (V n)]
variable {ι H SP : Type*} [Fintype ι] [NormedAddCommGroup H] [InnerProductSpace ℂ H] [Zero SP]

structure ContinuumLimitTheorem {W : Type} (G : QBD.Ch11.CausalGraph W)
    (r : Coordinates → Coordinates → Prop) (S : Set Coordinates) (φ : W → S)
    (causal : ℝ → ℝ → (ℝ → Coordinates) → Prop) (time : Coordinates → ℝ)
    (spaces : Set GHSpace) (divergenceNorm : ℕ → ℝ) (L : LapseComparisonInput E V)
    (β : Coordinates → SpatialIndex → ℝ) (h : Coordinates → Matrix SpatialIndex SpatialIndex ℝ)
    (field : ComponentTest ι → H → H) (action : Poincare → (H ≃ₗᵢ[ℂ] H))
    (spinAction : Poincare → Matrix ι ι ℂ) (spectral : Set MinkowskiVector → SP)
    (D : Set H) (vac : H) (twoSpin : ℕ) (U : Set Coordinates)
    (Ric stress : Coordinates → LorentzMatrix) (scalar : Coordinates → ℝ)
    (c hbar ell rho : ℝ) : Prop where
  compactness : IsCompact (closure spaces)
  curvatureGain : ∀ p q, DoubleStarGain p q
  spatialSmoothness : ∀ i j, ContDiff ℝ ∞ (fun x => h x i j)
  divergenceLimit : Tendsto divergenceNorm atTop (𝓝 0)
  recoveredSpacetime : ∃ l, Tendsto L.u atTop (𝓝 l) ∧
    (∀ x, 0 < L.realize l x) ∧ ContDiff ℝ ∞ (L.realize l) ∧
    let g := admField (L.realize l) β h
    (∀ i j, ContDiff ℝ ∞ (fun x => g x i j)) ∧
    LorentzianComparison G r S φ causal time g ∧
    WightmanCompliance field action spinAction spectral D vac twoSpin ∧
    ∃ Λ : ℝ, ∀ x ∈ U, einsteinTensorAt (g x) (Ric x) (scalar x) + Λ • g x =
      einsteinCoupling c (benchmarkNewton c hbar ell rho) • stress x

/-- Conditional five-stage synthesis on the prescribed comparison. The Chapter 5
covering hypotheses enter through the Gromov–Hausdorff compactness criterion.
The field sector and the horizon pencils enter through their comparison data. -/
theorem continuum_limit [CompleteSpace E] {W : Type} (G : QBD.Ch11.CausalGraph W)
    (r : Coordinates → Coordinates → Prop) (S : Set Coordinates) (φ : W → S)
    (causal : ℝ → ℝ → (ℝ → Coordinates) → Prop) (time : Coordinates → ℝ)
    (causality : CausalComparisonInput G r S φ causal time)
    (spaces : Set GHSpace) {diameter : ℝ} {radius : ℕ → ℝ} {number : ℕ → ℕ}
    (shrinks : Tendsto radius atTop (𝓝 0))
    (bounded : ∀ p ∈ spaces, Metric.diam (univ : Set p.Rep) ≤ diameter)
    (covers : ∀ p ∈ spaces, ∀ n : ℕ, ∃ s : Set p.Rep,
      Cardinal.mk s ≤ number n ∧ univ ⊆ ⋃ x ∈ s, ball x (radius n))
    (L : LapseComparisonInput E V)
    (β : Coordinates → SpatialIndex → ℝ) (h : Coordinates → Matrix SpatialIndex SpatialIndex ℝ)
    (hβ : ∀ i, ContDiff ℝ ∞ (fun x => β x i)) (hpos : ∀ x, (h x).PosDef)
    (Reg : SpatialIndex → SpatialIndex → ℕ → Prop) (s₀ : ℕ)
    (hbase : ∀ i j, Reg i j s₀) (hgain : ∀ i j s, Reg i j s → Reg i j (s+2))
    (hembed : ∀ i j (s k : ℕ), k+2 < s → Reg i j s → ContDiff ℝ k (fun x => h x i j))
    (divergenceNorm mesh graphSize : ℕ → ℝ) (C₁ C₂ : ℝ)
    (hmesh : Tendsto mesh atTop (𝓝 0)) (hsize : Tendsto graphSize atTop atTop)
    (hdiv : ∀ n, 0 ≤ divergenceNorm n)
    (herr : ∀ n, divergenceNorm n ≤ C₁ * mesh n ^ 2 +
      C₂ * (Real.log (graphSize n)^2 / Real.sqrt (graphSize n)))
    (field : ComponentTest ι → H → H) (action : Poincare → (H ≃ₗᵢ[ℂ] H))
    (spinAction : Poincare → Matrix ι ι ℂ) (spectral : Set MinkowskiVector → SP)
    (D : Set H) (vac : H) (twoSpin : ℕ)
    (qft : WightmanComparisonInput field action spinAction spectral D vac twoSpin)
    (U : Set Coordinates) (ho : IsOpen U) (hU : IsPreconnected U)
    (Ric stress : Coordinates → LorentzMatrix) (scalar : Coordinates → ℝ)
    {c hbar ell rho : ℝ} (hc : 0 < c) (hh : 0 < hbar) (he : 0 < ell) (hρ : 0 < rho)
    (pencils : ∀ l, Tendsto L.u atTop (𝓝 l) → EinsteinComparisonInput U
      (admField (L.realize l) β h) Ric stress scalar c hbar (benchmarkNewton c hbar ell rho)) :
    ContinuumLimitTheorem G r S φ causal time spaces divergenceNorm L β h
      field action spinAction spectral D vac twoSpin U Ric stress scalar c hbar ell rho := by
  have hspace i j := QBDMathlib.Ch12.smooth_of_sobolev_gain (fun x => h x i j)
    (Reg i j) s₀ (hbase i j) (hgain i j) (hembed i j)
  obtain ⟨l, hl, hp, hs⟩ := smoothness_of_the_lapse L.u L.realize L.clock L.kernel L.steps
    L.evaluation L.approximation L.nonnegative L.normalized L.lowerPos L.lowerBound
    L.sobolev L.start L.base L.gain L.embed
  have hN x := (hp x).2
  have hmetric := smooth_adm_field (L.realize l) β h hs hβ hspace
  have geom := emergent_lorentzian_manifold G causality.acyclic r S φ causality.injective
    causality.surjective causality.order causal time causality.time causality.curves
    causality.closedDiamonds causality.compactContainment (L.realize l) β h hN hpos
    (fun i j => (hmetric i j).of_le (by simp))
  have hframe x (_ : x ∈ U) : ∃ e : LorentzMatrix, IsUnit e.det ∧
      admField (L.realize l) β h x = eᵀ * minkowski * e := by
    obtain ⟨e, hu, heq⟩ := geom.signature x
    exact ⟨e, (Matrix.isUnit_iff_isUnit_det _).mp hu, heq.symm⟩
  have hcompact := (GromovHausdorff.totallyBounded shrinks bounded covers).closure.isCompact_of_isClosed
    isClosed_closure
  refine ⟨hcompact,
    fun p q => (orientedDoubleStar_curvature_monotonicity p q).1, hspace,
    QBDMathlib.Ch13.bianchi_error_scaling divergenceNorm mesh graphSize C₁ C₂ hmesh hsize hdiv herr,
    l, hl, hN, hs, hmetric, geom, qft.verify, ?_⟩
  exact verify_einstein_comparison U ho hU _ Ric stress scalar hc hh
    (sakharov_benchmark hc hh he hρ).1 hframe (pencils l hl)

end QBDMathlib.Ch14
