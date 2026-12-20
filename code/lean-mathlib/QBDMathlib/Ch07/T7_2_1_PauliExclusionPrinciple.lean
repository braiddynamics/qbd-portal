module

public import QBD.Ch07.L7_2_2_BinaryStatePrinciple
public import QBDMathlib.Ch07.L7_2_3_ForbiddenOccupancy

@[expose] public section

open QBD QBD.Ch03 QBD.Ch07

namespace QBDMathlib.Ch07

theorem pauli_exclusion_principle (x : LoopFreeAdjacency N) (legal : AsymmetricAdjacency x)
    (e : OffDiagonal N) (ψ χ : Label → ℂ) :
    edgeOccupancy x e * edgeOccupancy x e = edgeOccupancy x e ∧
    edgeOccupancy x e + edgeOccupancy x e.reverse ≤ 1 ∧
    (edgeOccupancy x e + edgeOccupancy x e.reverse = 2 →
      actDiagonal (cycleProjector e) (occupancyBasis x) = fun _ => 0) ∧
    antisymmetrize ψ ψ = 0 ∧ ∀ i, ‖antisymmetrize ψ χ i i‖ ^ 2 = 0 :=
  ⟨edge_presence_idempotent x e, reciprocal_slot_capacity x legal e, double_slot_projected_out x e,
    identical_fermion_state_vanishes ψ, identical_mode_probability_zero ψ χ⟩

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.pauli_exclusion_principle
