module

public import QBD.Ch03.L3_5_6_StabilizerCommutativity
public import QBD.Ch03.L3_1_5_ExclusionOfReflexivityAndReciprocity

@[expose] public section

namespace QBD.Ch03

variable {N : Nat}

def Codespace (F : GeneralizedStabilizerFormulation N) :=
  {ψ : Diagonal N // ∀ x, ¬ F.Valid x → ψ x = 0}

theorem valid_basis_fixed (F : GeneralizedStabilizerFormulation N) (x : F.Configurations) :
    ∀ e, actDiagonal (cycleProjector e) (occupancyBasis x.val) = occupancyBasis x.val ∧
      actDiagonal (localityProjector F e) (occupancyBasis x.val) = occupancyBasis x.val := by
  intro e
  have keep := (hard_constraint_validity F x.val).mp x.property e
  constructor
  · rw [occupancy_basis_eigenvector]; simp [cycleProjector, keep.1]
  · rw [occupancy_basis_eigenvector]; simp [localityProjector, keep.2]

theorem codespace_nontriviality (F : GeneralizedStabilizerFormulation N)
    (G : VacuumTopology N) (locality : ∀ e, F.forbidden e = true → G.E (e.source, e.target) = false) :
    ∃ ψ : Codespace F, ψ.val (fun e => G.E (e.source, e.target)) = 1 ∧
      ∀ e, actDiagonal (cycleProjector e) ψ.val = ψ.val ∧ actDiagonal (localityProjector F e) ψ.val = ψ.val := by
  classical
  let x : LoopFreeAdjacency N := fun e => G.E (e.source, e.target)
  have valid : F.Valid x := by
    refine ⟨?_, locality⟩
    intro edge forward
    cases backward : x edge.reverse
    · rfl
    · exact False.elim (G.no_reciprocal _ _ forward backward)
  let basis : Codespace F := ⟨occupancyBasis x, fun y invalid => by
    have different : y ≠ x := fun eq => invalid (eq ▸ valid)
    simp [occupancyBasis, different]⟩
  refine ⟨basis, ?_, valid_basis_fixed F ⟨x, valid⟩⟩
  change occupancyBasis x x = 1
  simp [occupancyBasis]

end QBD.Ch03

#print axioms QBD.Ch03.valid_basis_fixed
#print axioms QBD.Ch03.codespace_nontriviality
#print axioms QBD.Ch03.stabilizer_generator_zero_syndrome
