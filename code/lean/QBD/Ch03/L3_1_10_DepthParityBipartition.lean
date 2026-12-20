module

public import QBD.Ch03.L3_1_7_GlobalAcyclicity

@[expose] public section

namespace QBD.Ch03.VacuumTopology

universe u

variable {N : Nat} (G : VacuumTopology N)

-- The even depth class.
def V_even (v : Fin N) : Prop := G.depth v % 2 = 0

-- The odd depth class.
def V_odd (v : Fin N) : Prop := G.depth v % 2 = 1

-- Endpoint membership in opposite depth classes.
def OppositeParity (x y : Fin N) : Prop :=
  (G.V_even x ∧ G.V_odd y) ∨ (G.V_odd x ∧ G.V_even y)

-- The partition and both adjacency conditions.
structure DepthParityBipartition : Prop where
  partition : ∀ v, (G.V_even v ∧ ¬G.V_odd v) ∨ (G.V_odd v ∧ ¬G.V_even v)
  directed : ∀ x y, G.D x y → G.OppositeParity x y
  undirected : ∀ x y, G.U x y → G.OppositeParity x y

-- Depth-parity bipartition (§3.1.10).
/-- Depth modulo two partitions the vertices. Each edge changes depth by one in
its directed orientation, and the opposite-parity condition is symmetric. -/
theorem depth_parity_bipartition : G.DepthParityBipartition := by
  have directed : ∀ x y, G.D x y → G.OppositeParity x y := by
    intro x y h
    unfold OppositeParity V_even V_odd
    rw [G.depth_step h]
    omega
  refine ⟨?_, directed, ?_⟩
  · intro v
    unfold V_even V_odd
    omega
  · intro x y h
    rcases h with h | h
    · exact directed x y h
    · rcases directed y x h with ⟨hy, hx⟩ | ⟨hy, hx⟩
      · exact Or.inr ⟨hx, hy⟩
      · exact Or.inl ⟨hx, hy⟩

end QBD.Ch03.VacuumTopology

#print axioms QBD.Ch03.VacuumTopology.depth_parity_bipartition
