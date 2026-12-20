module

public import QBD.Ch03.Defs

@[expose] public section

namespace QBD.Ch03.VacuumTopology

universe u

variable {N : Nat} (G : VacuumTopology N)

-- Weak connectivity (§3.1.8).
/-- Reverse the root path to the first vertex, append the root path to the
second vertex, and erase loops to obtain a simple undirected path. -/
theorem weakly_connected (x y : Fin N) : ∃ p : Walk G.undirected x y, p.vertices.Nodup := by
  obtain ⟨px, _⟩ := G.reachable x
  obtain ⟨py, _⟩ := G.reachable y
  have ux : Walk G.undirected G.r x := px.map (H := G.undirected) (fun _ _ h => Or.inl h)
  have uy : Walk G.undirected G.r y := py.map (H := G.undirected) (fun _ _ h => Or.inl h)
  have symmetric (a b : Fin N) (h : G.U a b) : G.U b a := h.symm
  exact ((ux.reverse (G := G.undirected) (fun a b h => symmetric a b h)).append uy).exists_simple

end QBD.Ch03.VacuumTopology

#print axioms QBD.Ch03.VacuumTopology.weakly_connected
