module

public import QBD.Ch04.Defs
public import QBD.Ch02.L2_7_7_LoopErasureOfReverseWitnesses

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem new_edge_strictly_dominates_parent {N : Nat} (G : TimestampedGraph (Fin N))
    {x u : Fin N} (incoming : G.edges (x, u)) : G.H (x, u) < newCreationHeight G u := by
  have bound := (G.incomingMaximum_spec u).1 x incoming
  simpa only [newCreationHeight, Nat.add_comm 1] using Nat.lt_succ_of_le bound

theorem edge_path_monotonicity_transitive {V : Type} (H : Edge V → Nat)
    (first last : Edge V) (rest : List (Edge V))
    (increasing : IsAdjacentHeightIncreasing H (first :: rest ++ [last])) :
    H first < H last := by
  rw [← edge_monotone_iff_adjacent] at increasing
  exact (List.pairwise_cons.mp increasing).1 last (List.mem_append_right _ (by simp))

end QBD.Ch04

#print axioms QBD.Ch04.new_edge_strictly_dominates_parent
#print axioms QBD.Ch04.edge_path_monotonicity_transitive
