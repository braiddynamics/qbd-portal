module

public import QBD.Ch07.L7_2_2_BinaryStatePrinciple
public import QBD.Ch03.L3_5_4_HardConstraintValidity

@[expose] public section

open QBD.Ch03

namespace QBD.Ch07

theorem reciprocal_slot_capacity (x : LoopFreeAdjacency N) (legal : AsymmetricAdjacency x)
    (e : OffDiagonal N) : edgeOccupancy x e + edgeOccupancy x e.reverse ≤ 1 := by
  cases active : x e
  · cases h : x e.reverse <;> simp [edgeOccupancy, active, h]
  · have reverse := legal e active
    simp [edgeOccupancy, active, reverse]

/-- The double slot is killed by the Chapter 3 hard-constraint projector. -/
theorem double_slot_projected_out (x : LoopFreeAdjacency N) (e : OffDiagonal N)
    (both : edgeOccupancy x e + edgeOccupancy x e.reverse = 2) :
    actDiagonal (cycleProjector e) (occupancyBasis x) = fun _ => 0 := by
  have h : x e = true ∧ x e.reverse = true := by
    cases a : x e <;> cases b : x e.reverse <;> simp [edgeOccupancy, a, b] at both ⊢
  exact cycle_projector_annihilates x e h.1 h.2

end QBD.Ch07

#print axioms QBD.Ch07.reciprocal_slot_capacity
#print axioms QBD.Ch07.double_slot_projected_out
