module

public import QBD.Ch03.L3_5_4_HardConstraintValidity
public import Mathlib.Analysis.InnerProductSpace.PiL2

@[expose] public section

open QBD QBD.Ch03
open scoped InnerProductSpace

namespace QBDMathlib.Ch03

noncomputable section

instance offDiagonalFintype (N : ℕ) : Fintype (OffDiagonal N) :=
  Fintype.ofEquiv (Fin (N * (N - 1)))
    ⟨offDiagonalAt, offDiagonalIndex, offDiagonal_index_at, offDiagonal_at_index⟩

instance occupancyFintype (N : ℕ) : Fintype (LoopFreeAdjacency N) := Fintype.ofFinite _

instance configurationsFintype {N : ℕ} (F : GeneralizedStabilizerFormulation N) :
    Fintype F.Configurations := Fintype.ofFinite _

abbrev OccupancyHilbert (N : ℕ) := EuclideanSpace ℂ (LoopFreeAdjacency N)

abbrev ConfigurationHilbert {N : ℕ} (F : GeneralizedStabilizerFormulation N) :=
  EuclideanSpace ℂ F.Configurations

variable {N : ℕ}

theorem occupancy_inner_sum {ι : Type*} [Fintype ι] (ψ φ : EuclideanSpace ℂ ι) :
    ⟪ψ, φ⟫_ℂ = ∑ x, star (ψ x) * φ x := by
  simp only [PiLp.inner_apply, RCLike.inner_apply]
  exact Finset.sum_congr rfl (fun _ _ => mul_comm _ _)

def extend (F : GeneralizedStabilizerFormulation N) (ψ : ConfigurationHilbert F)
    (x : LoopFreeAdjacency N) : ℂ := by
  classical
  exact if valid : F.Valid x then ψ ⟨x, valid⟩ else 0

def hilbertExtensionLinear (F : GeneralizedStabilizerFormulation N) :
    ConfigurationHilbert F →ₗ[ℂ] OccupancyHilbert N where
  toFun ψ := WithLp.toLp 2 (extend F ψ)
  map_add' ψ φ := by
    ext x
    change extend F (ψ + φ) x = extend F ψ x + extend F φ x
    by_cases valid : F.Valid x <;> simp [extend, valid]
  map_smul' a ψ := by
    ext x
    change extend F (a • ψ) x = a * extend F ψ x
    by_cases valid : F.Valid x <;> simp [extend, valid, smul_eq_mul]

theorem extensionLinear_inner (F : GeneralizedStabilizerFormulation N)
    (ψ φ : ConfigurationHilbert F) :
    ⟪hilbertExtensionLinear F ψ, hilbertExtensionLinear F φ⟫_ℂ = ⟪ψ, φ⟫_ℂ := by
  classical
  simp only [occupancy_inner_sum]
  change ∑ x, star (extend F ψ x) * extend F φ x = _
  trans ∑ x ∈ Finset.univ.filter (F.Valid), star (extend F ψ x) * extend F φ x
  · rw [Finset.sum_filter]
    apply Finset.sum_congr rfl
    intro x _
    by_cases valid : F.Valid x <;> simp [extend, valid]
  · rw [← Finset.sum_subtype_eq_sum_filter, Finset.subtype_univ]
    apply Finset.sum_congr rfl
    intro x _
    simp [extend, x.property]

def hilbertExtension (F : GeneralizedStabilizerFormulation N) :
    ConfigurationHilbert F →ₗᵢ[ℂ] OccupancyHilbert N :=
  (hilbertExtensionLinear F).isometryOfInner (extensionLinear_inner F)

theorem hilbert_extension_inner (F : GeneralizedStabilizerFormulation N)
    (ψ φ : ConfigurationHilbert F) :
    ⟪hilbertExtension F ψ, hilbertExtension F φ⟫_ℂ = ⟪ψ, φ⟫_ℂ :=
  extensionLinear_inner F ψ φ

def constraintProjector (keep : LoopFreeAdjacency N → Bool) :
    OccupancyHilbert N →ₗ[ℂ] OccupancyHilbert N where
  toFun ψ := WithLp.toLp 2 (fun x => if keep x then ψ x else 0)
  map_add' ψ φ := by
    ext x
    change (if keep x then ψ x + φ x else 0) =
      (if keep x then ψ x else 0) + (if keep x then φ x else 0)
    cases keep x <;> simp
  map_smul' a ψ := by
    ext x
    change (if keep x then a * ψ x else 0) = a * (if keep x then ψ x else 0)
    cases keep x <;> simp

private theorem projector_apply (keep : LoopFreeAdjacency N → Bool) (ψ : OccupancyHilbert N)
    (x : LoopFreeAdjacency N) : constraintProjector keep ψ x = if keep x then ψ x else 0 := rfl

def hilbertCycleProjector (e : OffDiagonal N) : OccupancyHilbert N →ₗ[ℂ] OccupancyHilbert N :=
  constraintProjector (fun x => GeneralizedStabilizerFormulation.cycleKeeps x e)

def hilbertLocalityProjector (F : GeneralizedStabilizerFormulation N) (e : OffDiagonal N) :
    OccupancyHilbert N →ₗ[ℂ] OccupancyHilbert N :=
  constraintProjector (fun x => F.localityKeeps x e)

/-- The Boolean diagonal masks are orthogonal projections and commute for every pair of masks. -/
theorem constraint_projector_laws (keep other : LoopFreeAdjacency N → Bool)
    (ψ φ : OccupancyHilbert N) :
    ⟪constraintProjector keep ψ, φ⟫_ℂ = ⟪ψ, constraintProjector keep φ⟫_ℂ ∧
      constraintProjector keep (constraintProjector keep ψ) = constraintProjector keep ψ ∧
      constraintProjector keep (constraintProjector other ψ) =
        constraintProjector other (constraintProjector keep ψ) := by
  refine ⟨?_, ?_, ?_⟩
  · simp only [occupancy_inner_sum]
    apply Finset.sum_congr rfl
    intro x _
    cases hx : keep x <;> simp [projector_apply, hx]
  · ext x
    cases hx : keep x <;> simp [projector_apply, hx]
  · ext x
    cases hx : keep x <;> cases hy : other x <;> simp [projector_apply, hx, hy]

private theorem projector_fixed_iff (keep : LoopFreeAdjacency N → Bool) (ψ : OccupancyHilbert N) :
    constraintProjector keep ψ = ψ ↔ ∀ x, ψ x ≠ 0 → keep x = true := by
  constructor
  · intro fixed x nonzero
    have atX := congrArg (fun φ : OccupancyHilbert N => φ x) fixed
    cases hx : keep x
    · exact (nonzero (by simpa [projector_apply, hx] using atX.symm)).elim
    · rfl
  · intro kept
    ext x
    by_cases zero : ψ x = 0
    · simp [projector_apply, zero]
    · simp [projector_apply, kept x zero]

/-- The image comprises exactly the vectors fixed by all cycle and locality projections. -/
theorem hilbert_image_exactly_common_fixed (F : GeneralizedStabilizerFormulation N)
    (ψ : OccupancyHilbert N) :
    ψ ∈ (hilbertExtension F).toLinearMap.range ↔
      ∀ e, hilbertCycleProjector e ψ = ψ ∧ hilbertLocalityProjector F e ψ = ψ := by
  have fixedIff :
      (∀ e, hilbertCycleProjector e ψ = ψ ∧ hilbertLocalityProjector F e ψ = ψ) ↔
        (∀ x, ψ x ≠ 0 → F.Valid x) := by
    simp only [hilbertCycleProjector, hilbertLocalityProjector, projector_fixed_iff,
      hard_constraint_validity]
    constructor
    · intro fixed x nonzero e
      exact ⟨(fixed e).1 x nonzero, (fixed e).2 x nonzero⟩
    · intro supported e
      exact ⟨fun x nonzero => (supported x nonzero e).1, fun x nonzero => (supported x nonzero e).2⟩
  rw [fixedIff]
  constructor
  · rintro ⟨φ, rfl⟩ x nonzero
    by_contra invalid
    apply nonzero
    change extend F φ x = 0
    simp [extend, invalid]
  · intro supported
    refine ⟨WithLp.toLp 2 (fun x : F.Configurations => ψ x.val), ?_⟩
    ext x
    change extend F (WithLp.toLp 2 (fun y : F.Configurations => ψ y.val)) x = ψ x
    by_cases valid : F.Valid x
    · simp [extend, valid]
    · have zero : ψ x = 0 := by
        by_contra nonzero
        exact valid (supported x nonzero)
      simp [extend, valid, zero]

end

end QBDMathlib.Ch03

#print axioms QBDMathlib.Ch03.occupancy_inner_sum
#print axioms QBDMathlib.Ch03.hilbert_extension_inner
#print axioms QBDMathlib.Ch03.hilbertExtension
#print axioms QBDMathlib.Ch03.constraint_projector_laws
#print axioms QBDMathlib.Ch03.hilbert_image_exactly_common_fixed
