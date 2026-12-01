module

public import QBD.Ch14
public import QBDMathlib.Ch14.L14_2_5_LightConeAlignment
public import QBDMathlib.Ch14.L14_2_6_GlobalHyperbolicity
public import QBDMathlib.Ch14.L14_2_7_GeodesicMotion

@[expose] public section

open Filter Set Matrix
open scoped Topology ContDiff Matrix
open QBD.Ch14

namespace QBDMathlib.Ch14

noncomputable def admField (N : Coordinates → ℝ) (β : Coordinates → SpatialIndex → ℝ)
    (h : Coordinates → Matrix SpatialIndex SpatialIndex ℝ) (x : Coordinates) :
    Matrix SpacetimeIndex SpacetimeIndex ℝ :=
  admMetric (N x) (β x) (h x)

/-- Conclusions for the calibrated coordinate comparison and its represented events. -/
structure LorentzianComparison {V : Type} (G : QBD.Ch11.CausalGraph V)
    (r : Coordinates → Coordinates → Prop) (S : Set Coordinates) (φ : V → S)
    (causal : ℝ → ℝ → (ℝ → Coordinates) → Prop) (T : Coordinates → ℝ)
    (g : Coordinates → Matrix SpacetimeIndex SpacetimeIndex ℝ) : Prop where
  strictOrder : (∀ x, ¬ CausalOrder G x x) ∧
    (∀ x y, CausalOrder G x y → ¬ CausalOrder G y x) ∧
    (∀ x y z, CausalOrder G x y → CausalOrder G y z → CausalOrder G x z)
  signature : ∀ x, ∃ e : Matrix SpacetimeIndex SpacetimeIndex ℝ,
    IsUnit e ∧ eᵀ * minkowski * e = g x
  determinant : ∀ x, (g x).det < 0
  orderIso : ∃ iso : OrderIsomorphism (CausalOrder G) (fun x y : S => r x y),
    iso.toFun = φ
  preservesDiamonds : ∀ p q (z : S),
    (∃ x, causalDiamond (CausalOrder G) p q x ∧ φ x = z) ↔
      causalDiamond r (φ p : Coordinates) (φ q : Coordinates) z
  nullLimit : ∀ (x : Coordinates) (k : SpacetimeIndex → ℝ)
    (gn : ℕ → Matrix SpacetimeIndex SpacetimeIndex ℝ) (kn : ℕ → SpacetimeIndex → ℝ),
    Tendsto gn atTop (𝓝 (g x)) → Tendsto kn atTop (𝓝 k) →
    Tendsto (fun n => quadraticForm (gn n) (kn n)) atTop (𝓝 0) → quadraticForm (g x) k = 0
  timeOrdersCausality : ∀ x y, r x y → T x < T y
  noClosedCurves : ∀ a b γ, a < b → causal a b γ → γ a ≠ γ b
  compactDiamonds : ∀ p q, IsCompact {x | causalDiamond r p q x}
  compactTimeSlabs : ∀ p q a b, IsCompact ({x | causalDiamond r p q x} ∩ T ⁻¹' Icc a b)
  connection : ∀ x, ∃! C : SpacetimeIndex → SpacetimeIndex → SpacetimeIndex → ℝ,
    (∀ i j k, C i j k = C i k j) ∧
    (∀ i j k, C i j k + C k j i = metricPartial g x j i k)
  geodesics : ∀ a b c, a ≤ b → ∀ γ v : ℝ → Coordinates,
    ContDiff ℝ 1 γ → ContDiff ℝ 1 v → (∀ t, HasDerivAt γ (v t) t) →
    HasTimelikeSpeed g γ v a b c →
    IsStationary (properTimeLagrangian g) a b γ v → ∀ t ∈ Ioo a b,
    deriv v t + (g (γ t))⁻¹ *ᵥ christoffelForce g (γ t) (v t) = 0

/-- The graph order, compact reference cylinders, and stationary action enter as
comparison hypotheses on the given smooth ADM field. -/
theorem emergent_lorentzian_manifold {V : Type} (G : QBD.Ch11.CausalGraph V)
    (hacyclic : IsAcyclic G)
    (r : Coordinates → Coordinates → Prop) (S : Set Coordinates) (φ : V → S)
    (hinj : Function.Injective φ) (hsurj : Function.Surjective φ)
    (hrel : ∀ x y, CausalOrder G x y ↔ r (φ x) (φ y))
    (causal : ℝ → ℝ → (ℝ → Coordinates) → Prop) (T : Coordinates → ℝ)
    (hT : IsSmoothGlobalTime causal T)
    (hcurve : ∀ x y, r x y → ∃ a b γ, a < b ∧ causal a b γ ∧ γ a = x ∧ γ b = y)
    (hclosed : ∀ p q, IsClosed {x | causalDiamond r p q x})
    (hcompact : ∀ p q, ∃ cylinder : Set Coordinates, IsCompact cylinder ∧
      {x | causalDiamond r p q x} ⊆ cylinder)
    (N : Coordinates → ℝ) (β : Coordinates → SpatialIndex → ℝ)
    (h : Coordinates → Matrix SpatialIndex SpatialIndex ℝ)
    (hN : ∀ x, 0 < N x) (hpos : ∀ x, (h x).PosDef)
    (hsmooth : ∀ i j, ContDiff ℝ 2 (fun x => admField N β h x i j)) :
    LorentzianComparison G r S φ causal T (admField N β h) := by
  let iso := causalIsomorphism (CausalOrder G) (fun x y : S => r x y) φ hinj hsurj hrel
  have hiso : iso.toFun = φ := rfl
  have hsig (x : Coordinates) := adm_lorentzian_signature (hN x) (β x) (h x) (hpos x)
  have hdet (x : Coordinates) := adm_metric_det_neg (hN x) (β x) (h x) (hpos x)
  have hsymm (x : Coordinates) (i j : SpacetimeIndex) :
      admField N β h x i j = admField N β h x j i := by
    obtain ⟨e, _, he⟩ := hsig x
    unfold admField
    rw [← he]
    have hm : minkowskiᵀ = minkowski := Matrix.diagonal_transpose _
    have ht : (eᵀ * minkowski * e)ᵀ = eᵀ * minkowski * e := by
      simp only [transpose_mul, transpose_transpose, hm, Matrix.mul_assoc]
    exact (congrFun (congrFun ht i) j).symm
  have hcd (p q : Coordinates) : IsCompact {x | causalDiamond r p q x} := by
    obtain ⟨cylinder, hc, hd⟩ := hcompact p q
    exact compact_diamond_of_closed_comparison (hclosed p q) hc hd
  exact
    { strictOrder := causalOrder_strict G hacyclic
      signature := hsig
      determinant := hdet
      orderIso := ⟨iso, hiso⟩
      preservesDiamonds := fun p q z => by
        simpa only [hiso, causalDiamond, causalPast, causalFuture, Subtype.coe_inj] using
          iso.diamond_image p q z
      nullLimit := fun _ _ _ _ => limiting_lightlike
      timeOrdersCausality := fun x y hr => by
        obtain ⟨a, b, γ, hab, hc, rfl, rfl⟩ := hcurve x y hr
        exact globalTime_lt_of_causal_curve hT.2 hc hab
      noClosedCurves := fun _ _ _ hab hc => no_closed_causal_curve hT.2 hc hab
      compactDiamonds := hcd
      compactTimeSlabs := fun p q => compact_diamond_time_slab _ (hcd p q) T hT.1.continuous
      connection := lowered_christoffel_unique _ hsymm
      geodesics := fun _ _ _ hab γ v hc hv hvel hspeed hs _ ht =>
        proper_time_geodesic _ hsmooth hsymm (fun x => (hdet x).ne) hab γ v hc hv hvel hspeed hs ht }

end QBDMathlib.Ch14
