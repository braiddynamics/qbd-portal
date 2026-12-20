module

public import QBD.Ch03.L3_1_7_GlobalAcyclicity
public import QBD.Ch03.L3_1_8_GlobalConnectivity

@[expose] public section

namespace QBD.Ch03.VacuumTopology

universe u

variable {N : Nat} (G : VacuumTopology N)

-- The next position, wrapping at the end of a cyclic list.
def cycleNext {m : Nat} (i : Fin m) : Fin m :=
  if h : i.val + 1 < m then ⟨i.val + 1, h⟩ else ⟨0, by have := i.isLt; omega⟩

-- The preceding position, wrapping at the start of a cyclic list.
def cyclePrev {m : Nat} (i : Fin m) : Fin m :=
  if i.val = 0 then ⟨m - 1, by have := i.isLt; omega⟩
  else ⟨i.val - 1, by have := i.isLt; omega⟩

-- Cyclic predecessor and successor cancel.
/-- The position just before a vertex has that vertex as its successor. -/
private theorem next_prev {m : Nat} (i : Fin m) : cycleNext (cyclePrev i) = i := by
  apply Fin.ext
  unfold cyclePrev
  split <;> rename_i h <;> unfold cycleNext <;> dsimp <;> split <;> dsimp <;>
    have := i.isLt <;> omega

-- Two distinct neighbors in a cycle of length at least three.
/-- A simple cycle with at least three positions has distinct preceding and following positions. -/
private theorem prev_ne_next {m : Nat} (hm : 3 ≤ m) (i : Fin m) :
    cyclePrev i ≠ cycleNext i := by
  intro h
  have eq := congrArg Fin.val h
  unfold cyclePrev cycleNext at eq
  split at eq <;> split at eq <;> dsimp at eq <;> have := i.isLt <;> omega

-- Exclusion of undirected simple cycles (§3.2.3).
/-- At a maximum-depth vertex of a simple undirected cycle, both distinct
neighbors must point into it, contradicting non-reconvergence. -/
theorem no_undirected_simple_cycle {m : Nat} (hm : 3 ≤ m) (vertex : Fin m → Fin N)
    (distinct : ∀ ⦃i j⦄, vertex i = vertex j → i = j)
    (adjacent : ∀ i, G.U (vertex i) (vertex (cycleNext i))) : False := by
  let depths := (List.finRange m).map (fun i => G.depth (vertex i))
  have memDepth (i : Fin m) : G.depth (vertex i) ∈ depths :=
    List.mem_map.mpr ⟨i, List.mem_finRange i, rfl⟩
  have hn : depths ≠ [] := by
    intro h
    have hh := memDepth ⟨0, by omega⟩
    rw [h] at hh
    exact List.not_mem_nil hh
  obtain ⟨i, _, hi⟩ := List.mem_map.mp (List.max_mem hn)
  have deepest (j : Fin m) : G.depth (vertex j) ≤ G.depth (vertex i) := by
    change G.depth (vertex i) = depths.max hn at hi
    rw [hi]
    exact List.le_max_of_mem (memDepth j)
  have hin (j : Fin m) (hj : G.U (vertex j) (vertex i)) : G.D (vertex j) (vertex i) := by
    rcases hj with edge | edge
    · exact edge
    · exact (Nat.not_lt_of_ge (deepest j) (G.depth_lt_of_edge edge)).elim
  have left : G.U (vertex (cyclePrev i)) (vertex i) := by
    simpa only [next_prev] using adjacent (cyclePrev i)
  have right : G.U (vertex (cycleNext i)) (vertex i) := (adjacent i).symm
  exact prev_ne_next hm i (distinct (G.non_reconvergence _ _ _ (hin _ left) (hin _ right)))

end QBD.Ch03.VacuumTopology

#print axioms QBD.Ch03.VacuumTopology.no_undirected_simple_cycle
