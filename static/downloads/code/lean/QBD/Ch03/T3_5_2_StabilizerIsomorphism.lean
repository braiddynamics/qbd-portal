module

public import QBD.Ch03.L3_5_3_ConfigurationSpaceValidity
public import QBD.Ch03.L3_5_4_HardConstraintValidity
public import QBD.Ch03.L3_5_5_SyndromeClassificationForTriplets
public import QBD.Ch03.L3_5_6_StabilizerCommutativity
public import QBD.Ch03.L3_5_7_CodespaceNonTriviality

@[expose] public section

namespace QBD.Ch03

variable {N : Nat}

abbrev ValidBasisLabels (F : GeneralizedStabilizerFormulation N) :=
  {bits : Fin (N * (N - 1)) → Bool // F.Valid (decodeOccupancy bits)}

def encodeValid (F : GeneralizedStabilizerFormulation N) (x : F.Configurations) : ValidBasisLabels F :=
  ⟨encodeOccupancy x.val, (decode_encode_occupancy x.val).symm ▸ x.property⟩

def decodeValid (F : GeneralizedStabilizerFormulation N) (x : ValidBasisLabels F) : F.Configurations :=
  ⟨decodeOccupancy x.val, x.property⟩

def restrictAmplitudes {F : GeneralizedStabilizerFormulation N} (ψ : Codespace F) : F.Configurations → Rat :=
  fun x => ψ.val x.val

noncomputable def extendAmplitudes (F : GeneralizedStabilizerFormulation N)
    (ψ : F.Configurations → Rat) : Codespace F := by
  classical
  exact ⟨fun x => if valid : F.Valid x then ψ ⟨x,valid⟩ else 0, fun x invalid => by simp [invalid]⟩

theorem extension_preserves_linear_combination (F : GeneralizedStabilizerFormulation N)
    (a b : Rat) (ψ χ : F.Configurations → Rat) (x : LoopFreeAdjacency N) :
    (extendAmplitudes F (fun y => a * ψ y + b * χ y)).val x =
      a * (extendAmplitudes F ψ).val x + b * (extendAmplitudes F χ).val x := by
  classical
  by_cases valid : F.Valid x <;> simp [extendAmplitudes, valid, Rat.zero_add]

noncomputable def validCatalog (F : GeneralizedStabilizerFormulation N)
    (catalog : List (LoopFreeAdjacency N)) : List F.Configurations := by
  classical
  exact catalog.filterMap fun x => if valid : F.Valid x then some ⟨x,valid⟩ else none

/-- Zero extension preserves the finite rational inner product on every catalog of coordinates. -/
theorem extension_preserves_finite_inner_product (F : GeneralizedStabilizerFormulation N)
    (ψ χ : F.Configurations → Rat) (catalog : List (LoopFreeAdjacency N)) :
    (catalog.map (fun x => (extendAmplitudes F ψ).val x * (extendAmplitudes F χ).val x)).sum =
      ((validCatalog F catalog).map fun x => ψ x * χ x).sum := by
  classical
  induction catalog with
  | nil => rfl
  | cons x rest ih =>
    by_cases valid : F.Valid x <;> simp [validCatalog, extendAmplitudes, valid, List.sum_cons] at ih ⊢ <;>
      simp [ih, Rat.zero_add]

/-- The supported coefficient space is precisely the common fixed space of the hard projectors. -/
theorem codespace_exactly_common_fixed (F : GeneralizedStabilizerFormulation N) (ψ : Diagonal N) :
    (∀ x, ¬ F.Valid x → ψ x = 0) ↔
      (∀ e, actDiagonal (cycleProjector e) ψ = ψ ∧ actDiagonal (localityProjector F e) ψ = ψ) := by
  classical
  constructor
  · intro supported e
    constructor <;> funext x <;> by_cases valid : F.Valid x
    · simp [actDiagonal, cycleProjector, ((hard_constraint_validity F x).mp valid e).1]
    · simp [actDiagonal, supported x valid]
    · simp [actDiagonal, localityProjector, ((hard_constraint_validity F x).mp valid e).2]
    · simp [actDiagonal, supported x valid]
  · intro fixed x invalid
    by_cases zero : ψ x = 0
    · exact zero
    · exfalso
      refine invalid ((hard_constraint_validity F x).mpr ?_)
      intro e
      constructor
      · cases keep : GeneralizedStabilizerFormulation.cycleKeeps x e
        · exact False.elim (zero (by
            symm
            simpa [actDiagonal, cycleProjector, keep] using congrFun (fixed e).1 x))
        · rfl
      · cases keep : F.localityKeeps x e
        · exact False.elim (zero (by
            symm
            simpa [actDiagonal, localityProjector, keep] using congrFun (fixed e).2 x))
        · rfl

/-- The exact basis correspondence and zero-extension isomorphism on finite rational amplitudes. -/
theorem stabilizer_isomorphism (F : GeneralizedStabilizerFormulation N) :
    (∀ x, decodeValid F (encodeValid F x) = x) ∧ (∀ x, encodeValid F (decodeValid F x) = x) ∧
    (∀ ψ, restrictAmplitudes (extendAmplitudes F ψ) = ψ) ∧
    (∀ ψ : Codespace F, extendAmplitudes F (restrictAmplitudes ψ) = ψ) := by
  classical
  refine ⟨fun x => Subtype.ext (decode_encode_occupancy x.val),
    fun x => Subtype.ext (encode_decode_occupancy x.val), ?_, ?_⟩
  · intro ψ
    funext x
    simp [restrictAmplitudes, extendAmplitudes, x.property]
  · intro ψ
    apply Subtype.ext
    funext x
    by_cases valid : F.Valid x <;> simp [extendAmplitudes, restrictAmplitudes, valid, ψ.property]

end QBD.Ch03

#print axioms QBD.Ch03.stabilizer_isomorphism
#print axioms QBD.Ch03.extension_preserves_linear_combination
#print axioms QBD.Ch03.extension_preserves_finite_inner_product
#print axioms QBD.Ch03.codespace_exactly_common_fixed
