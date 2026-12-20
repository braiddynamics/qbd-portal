module

public import QBD.Ch08.L8_4_3_ChiralStability
public import QBDMathlib.Ch08.L8_4_4_WeakAlgebraEmergence
public import QBDMathlib.Ch08.L8_4_5_RightHandedRejection
public import QBDMathlib.Ch08.L8_4_6_TopologicalParityViolation
public import QBD.Ch08.L8_4_7_MirrorPUCViolation

@[expose] public section

open QBD QBD.Ch08

namespace QBDMathlib.Ch08

theorem chiral_symmetry_and_parity_violation (G : DiGraph V) (height : Edge V → Nat)
    {v w u mirrorV mirrorW mirrorU : V} (monotone : height (v,w) < height (w,u))
    (firstMirrored : height (mirrorV, mirrorW) = height (w,u))
    (secondMirrored : height (mirrorW, mirrorU) = height (v,w))
    (alternate : G.Adj mirrorV mirrorU ∨
      ∃ x, x ≠ mirrorW ∧ G.Adj mirrorV x ∧ G.Adj x mirrorU) :
    pathChirality height v w u = -1 ∧ pathChirality height mirrorV mirrorW mirrorU = 1 ∧
      generated 2 = su 2 ∧ ¬ QBD.Ch02.GeometricConstructibility G mirrorV mirrorW mirrorU ∧
      QBDMathlib.Core.QuantumGates.pauliX * leftProjector * QBDMathlib.Core.QuantumGates.pauliX = rightProjector ∧
      leftProjector * rightProjector = 0 := by
  have left := monotone_precursor_left monotone
  refine ⟨left, ?_, weak_algebra_emergence.1, mirror_puc_violation G alternate,
    parity_swaps_projectors, chiral_projectors.2.2⟩
  unfold pathChirality
  rw [firstMirrored, secondMirrored, mirror_reverses_chirality]
  change -pathChirality height v w u = 1
  rw [left]
  decide

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.chiral_symmetry_and_parity_violation
