module

public import QBDMathlib.Ch14.L14_3_3_PoincareCovariance
public import QBDMathlib.Ch14.L14_3_4_VacuumInvariance
public import QBDMathlib.Ch14.L14_3_5_SpectralCondition
public import QBDMathlib.Ch14.L14_3_7_SpinStatisticsRelation

@[expose] public section

open Filter Set
open scoped Topology InnerProductSpace Matrix

namespace QBDMathlib.Ch14

abbrev ComponentTest (ι : Type*) := MinkowskiVector → ι → ℂ

def IsStronglyContinuousPoincareAction {H : Type*}
    [NormedAddCommGroup H] [InnerProductSpace ℂ H] (U : Poincare → (H ≃ₗᵢ[ℂ] H)) : Prop :=
  (∀ ψ, U 1 ψ = ψ) ∧ (∀ g h ψ, U (g * h) ψ = U g (U h ψ)) ∧
    (∀ ψ, Continuous (fun g => U g ψ))

variable {ι H : Type*} [Fintype ι] [NormedAddCommGroup H] [InnerProductSpace ℂ H]

/-- A locality comparison on the common dense domain, expressed in matrix elements
of the two ordered products. -/
structure LocalProductComparison (D : Set H) (twoSpin : ℕ) (AB BA : H → H) where
  ordered : ℕ → H → H → ℂ
  reversed : ℕ → H → H → ℂ
  separated : ∀ t ψ χ, ψ ∈ D → χ ∈ D →
    ordered t ψ χ = ((QBD.Ch14.koszulSign (QBD.Ch14.spinParity twoSpin)
      (QBD.Ch14.spinParity twoSpin) : ℤ) : ℂ) * reversed t ψ χ
  orderedLimit : ∀ ψ χ, ψ ∈ D → χ ∈ D →
    Tendsto (fun t => ordered t ψ χ) atTop (𝓝 (⟪ψ, AB χ⟫_ℂ))
  reversedLimit : ∀ ψ χ, ψ ∈ D → χ ∈ D →
    Tendsto (fun t => reversed t ψ χ) atTop (𝓝 (⟪ψ, BA χ⟫_ℂ))

/-- The field conditions verified on a represented Minkowski sector. Field operators
are evaluated on the common invariant domain for all covariance and locality statements. -/
structure WightmanCompliance {E : Type*} [Zero E]
    (field : ComponentTest ι → H → H) (U : Poincare → (H ≃ₗᵢ[ℂ] H))
    (S : Poincare → Matrix ι ι ℂ) (P : Set MinkowskiVector → E)
    (D : Set H) (vac : H) (twoSpin : ℕ) : Prop where
  representation : IsStronglyContinuousPoincareAction U
  fieldDomain : ∀ f χ, χ ∈ D → field f χ ∈ D
  covariance : ∀ g f ψ χ, ψ ∈ D → χ ∈ D →
    ⟪ψ, U g (field f ((U g).symm χ))⟫_ℂ = ⟪ψ, field (transformTest g (S g) f) χ⟫_ℂ
  spectrum : SpectralSupport P ⊆ forwardCone
  vacuumInvariant : ∀ g, U g vac = vac
  vacuumCyclic : IsCyclicVacuum field vac
  vacuumUnique : ∀ ψ : H, ‖ψ‖ = 1 → (∀ g, U g ψ = ψ) →
    ∃ z : ℂ, ‖z‖ = 1 ∧ ψ = z • vac
  locality : ∀ f g : ComponentTest ι, SpacelikeSupports f g → ∀ χ ∈ D,
    field f (field g χ) - ((-1 : ℂ)^twoSpin) • field g (field f χ) = 0
  exchangePhase : ∀ k : ℤ, Complex.exp (-2 * (Real.pi : ℂ) * Complex.I *
    (-(twoSpin : ℂ)/2 + (k : ℂ))) = (-1 : ℂ)^twoSpin

theorem wightman_compliance {E : Type*} [Zero E]
    (field : ComponentTest ι → H → H) (U : Poincare → (H ≃ₗᵢ[ℂ] H))
    (S : Poincare → Matrix ι ι ℂ) (P : Set MinkowskiVector → E)
    (D : Set H) (hD : Dense D) (vac : H) (twoSpin : ℕ)
    (hrep : IsStronglyContinuousPoincareAction U)
    (hfieldDomain : ∀ f χ, χ ∈ D → field f χ ∈ D)
    (components : H → H → ComponentTest ι)
    (hfield : ∀ f ψ χ, ψ ∈ D → χ ∈ D → ⟪ψ, field f χ⟫_ℂ = smear (components ψ χ) f)
    (hUdomain : ∀ g ψ, ψ ∈ D → (U g).symm ψ ∈ D)
    (hpoint : ∀ g ψ χ, ψ ∈ D → χ ∈ D → ∀ x,
      components ((U g).symm ψ) ((U g).symm χ) x = S g *ᵥ components ψ χ (g.act x))
    (henergy : ∀ O ⊆ {q : MinkowskiVector | q 0 < 0}, P O = 0)
    (hboost : ∀ (A : ProperLorentz) (O : Set MinkowskiVector),
      P ((fun q => A.matrix *ᵥ q) '' O) = 0 → P O = 0)
    (hfixed : ∀ g, U g vac = vac) (hnorm : ‖vac‖ = 1) (hcyclic : IsCyclicVacuum field vac)
    (hline : ∀ ψ : H, (∀ g, U g ψ = ψ) → ψ ∈ ℂ ∙ vac)
    (hlocal : ∀ f g : ComponentTest ι, SpacelikeSupports f g →
      LocalProductComparison D twoSpin (field f ∘ field g) (field g ∘ field f)) :
    WightmanCompliance field U S P D vac twoSpin := by
  refine ⟨hrep, hfieldDomain, ?_, spectral_measure_confinement P henergy hboost, hfixed, hcyclic,
    fun ψ hψ hinv => vacuum_unique_up_to_phase hnorm hψ (hline ψ hinv), ?_,
    rotation_exchange_phase twoSpin⟩
  · intro g f ψ χ hp hx
    calc
      _ = ⟪(U g).symm ψ, field f ((U g).symm χ)⟫_ℂ := by
        have h := (U g).inner_map_map ((U g).symm ψ) (field f ((U g).symm χ))
        rwa [(U g).apply_symm_apply] at h
      _ = smear (components ((U g).symm ψ) ((U g).symm χ)) f :=
        hfield _ _ _ (hUdomain g ψ hp) (hUdomain g χ hx)
      _ = smear (components ψ χ) (transformTest g (S g) f) :=
        smeared_covariance g (S g) _ _ _ (hpoint g ψ χ hp hx)
      _ = _ := (hfield _ _ _ hp hx).symm
  · intro f g hs
    let L := hlocal f g hs
    exact represented_spin_locality D hD twoSpin _ _ L.ordered L.reversed L.separated
      L.orderedLimit L.reversedLimit

structure WightmanComparisonInput {E : Type*} [Zero E]
    (field : ComponentTest ι → H → H) (U : Poincare → (H ≃ₗᵢ[ℂ] H))
    (S : Poincare → Matrix ι ι ℂ) (P : Set MinkowskiVector → E)
    (D : Set H) (vac : H) (twoSpin : ℕ) where
  denseDomain : Dense D
  representation : IsStronglyContinuousPoincareAction U
  fieldDomain : ∀ f χ, χ ∈ D → field f χ ∈ D
  components : H → H → ComponentTest ι
  fieldPairing : ∀ f ψ χ, ψ ∈ D → χ ∈ D → ⟪ψ, field f χ⟫_ℂ = smear (components ψ χ) f
  invariantDomain : ∀ g ψ, ψ ∈ D → (U g).symm ψ ∈ D
  pointCovariance : ∀ g ψ χ, ψ ∈ D → χ ∈ D → ∀ x,
    components ((U g).symm ψ) ((U g).symm χ) x = S g *ᵥ components ψ χ (g.act x)
  positiveEnergy : ∀ O ⊆ {q : MinkowskiVector | q 0 < 0}, P O = 0
  boostCovariance : ∀ (A : ProperLorentz) (O : Set MinkowskiVector),
    P ((fun q => A.matrix *ᵥ q) '' O) = 0 → P O = 0
  fixedVacuum : ∀ g, U g vac = vac
  unitVacuum : ‖vac‖ = 1
  cyclicVacuum : IsCyclicVacuum field vac
  invariantLine : ∀ ψ : H, (∀ g, U g ψ = ψ) → ψ ∈ ℂ ∙ vac
  localProducts : ∀ f g : ComponentTest ι, SpacelikeSupports f g →
    LocalProductComparison D twoSpin (field f ∘ field g) (field g ∘ field f)

theorem WightmanComparisonInput.verify {E : Type*} [Zero E]
    {field : ComponentTest ι → H → H} {U : Poincare → (H ≃ₗᵢ[ℂ] H)}
    {S : Poincare → Matrix ι ι ℂ} {P : Set MinkowskiVector → E}
    {D : Set H} {vac : H} {twoSpin : ℕ} (W : WightmanComparisonInput field U S P D vac twoSpin) :
    WightmanCompliance field U S P D vac twoSpin :=
  wightman_compliance field U S P D W.denseDomain vac twoSpin W.representation W.fieldDomain W.components W.fieldPairing
    W.invariantDomain W.pointCovariance W.positiveEnergy W.boostCovariance W.fixedVacuum
    W.unitVacuum W.cyclicVacuum W.invariantLine W.localProducts

end QBDMathlib.Ch14
