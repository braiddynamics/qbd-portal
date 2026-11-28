import QBD.Ch03.L3_5_4_HardConstraintValidity
import QBD.Ch03.BinaryPauli

namespace QBD.Ch03

variable {N : Nat}

def pauliZ (e : OffDiagonal N) : Diagonal N := fun x => if x e then -1 else 1

def pairProductCheck (e f : OffDiagonal N) : Diagonal N := fun x => pauliZ e x * pauliZ f x

/-- Diagonal operators commute by multiplication of their basis eigenvalues. -/
theorem stabilizer_commutativity (a b ψ : Diagonal N) :
    actDiagonal a (actDiagonal b ψ) = actDiagonal b (actDiagonal a ψ) := by
  funext x
  change a x * (b x * ψ x) = b x * (a x * ψ x)
  rw [← Rat.mul_assoc, ← Rat.mul_assoc, Rat.mul_comm (a x) (b x)]

/-- Every occupancy basis vector has an eigenvalue for every diagonal operator. -/
theorem occupancy_basis_eigenvector (a : Diagonal N) (x : LoopFreeAdjacency N) :
    actDiagonal a (occupancyBasis x) = fun y => a x * occupancyBasis x y := by
  classical
  funext y
  by_cases same : y = x
  · subst y; rfl
  · simp [actDiagonal, occupancyBasis, same]

theorem hard_projections_idempotent (F : GeneralizedStabilizerFormulation N) (e : OffDiagonal N)
    (ψ : Diagonal N) :
    actDiagonal (cycleProjector e) (actDiagonal (cycleProjector e) ψ) = actDiagonal (cycleProjector e) ψ ∧
    actDiagonal (localityProjector F e) (actDiagonal (localityProjector F e) ψ) =
      actDiagonal (localityProjector F e) ψ := by
  constructor <;> funext x
  · cases keep : GeneralizedStabilizerFormulation.cycleKeeps x e <;> simp [actDiagonal, cycleProjector, keep]
  · cases keep : F.localityKeeps x e <;> simp [actDiagonal, localityProjector, keep]

end QBD.Ch03

#print axioms QBD.Ch03.stabilizer_commutativity
#print axioms QBD.Ch03.occupancy_basis_eigenvector
#print axioms QBD.Ch03.hard_projections_idempotent
#print axioms QBD.Ch03.stabilizer_group_closure
#print axioms QBD.Ch03.extract_syndrome_homomorphism
