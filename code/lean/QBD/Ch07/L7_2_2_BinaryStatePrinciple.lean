module

public import QBD.Ch07.Defs

@[expose] public section

namespace QBD.Ch07

def edgeOccupancy (x : LoopFreeAdjacency N) (e : OffDiagonal N) : Nat := (x e).toNat

def flipEdge (x : LoopFreeAdjacency N) (e : OffDiagonal N) : LoopFreeAdjacency N :=
  fun f => if f.source = e.source ∧ f.target = e.target then !(x f) else x f

theorem edge_occupancy_binary (x : LoopFreeAdjacency N) (e : OffDiagonal N) :
    edgeOccupancy x e = 0 ∨ edgeOccupancy x e = 1 := by
  cases h : x e <;> simp [edgeOccupancy, h]

theorem edge_presence_idempotent (x : LoopFreeAdjacency N) (e : OffDiagonal N) :
    edgeOccupancy x e * edgeOccupancy x e = edgeOccupancy x e := by
  rcases edge_occupancy_binary x e with h | h <;> simp [h]

theorem flip_edge_twice (x : LoopFreeAdjacency N) (e : OffDiagonal N) :
    flipEdge (flipEdge x e) e = x := by
  funext f
  by_cases h : f.source = e.source ∧ f.target = e.target <;> simp [flipEdge, h]

end QBD.Ch07

#print axioms QBD.Ch07.edge_occupancy_binary
#print axioms QBD.Ch07.edge_presence_idempotent
#print axioms QBD.Ch07.flip_edge_twice
