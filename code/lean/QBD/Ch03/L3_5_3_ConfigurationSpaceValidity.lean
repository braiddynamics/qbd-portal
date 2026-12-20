module

public import QBD.Ch03.Defs
public import Init.Data.Rat

@[expose] public section

namespace QBD.Ch03

variable {N : Nat}

/-- One Boolean occupation per off-diagonal ordered pair, in the Core coordinate order. -/
def encodeOccupancy (G : LoopFreeAdjacency N) : Fin (N * (N - 1)) → Bool :=
  fun i => G (offDiagonalAt i)

def decodeOccupancy (bits : Fin (N * (N - 1)) → Bool) : LoopFreeAdjacency N :=
  fun e => bits (offDiagonalIndex e)

theorem decode_encode_occupancy (G : LoopFreeAdjacency N) : decodeOccupancy (encodeOccupancy G) = G := by
  funext e
  simp [decodeOccupancy, encodeOccupancy, offDiagonal_at_index]

theorem encode_decode_occupancy (bits : Fin (N * (N - 1)) → Bool) :
    encodeOccupancy (decodeOccupancy bits) = bits := by
  funext i
  simp [decodeOccupancy, encodeOccupancy, offDiagonal_index_at]

theorem configuration_space_validity : Function.Injective (@encodeOccupancy N) :=
  fun {a b} eq => by simpa only [decode_encode_occupancy] using congrArg decodeOccupancy eq

/-- The coefficient of basis point `x` in the occupancy vector indexed by `label`. -/
noncomputable def occupancyBasis (label x : LoopFreeAdjacency N) : Rat := by
  classical
  exact if x = label then 1 else 0

theorem distinct_occupancy_supports_are_disjoint {a b : LoopFreeAdjacency N} (different : a ≠ b)
    (x : LoopFreeAdjacency N) : occupancyBasis a x * occupancyBasis b x = 0 := by
  classical
  by_cases same : x = a
  · subst x
    simp [occupancyBasis, different]
  · simp [occupancyBasis, same]

end QBD.Ch03

#print axioms QBD.Ch03.decode_encode_occupancy
#print axioms QBD.Ch03.encode_decode_occupancy
#print axioms QBD.Ch03.configuration_space_validity
#print axioms QBD.Ch03.distinct_occupancy_supports_are_disjoint
