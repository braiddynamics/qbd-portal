module

public import QBD.Ch03.L3_1_7_GlobalAcyclicity
public import QBD.Ch03.L3_1_5_ExclusionOfReflexivityAndReciprocity

@[expose] public section

namespace QBD.Ch03

variable {N : Nat}

/-- The chosen root-to-grandchild path on the initial tree. -/
structure RootSeed (G : VacuumTopology N) where
  middle : Fin N
  endpoint : Fin N
  root_leg : G.D G.r middle
  second_leg : G.D middle endpoint

def RootSeed.snapshot {G : VacuumTopology N} (seed : RootSeed G) : TimestampedGraph (Fin N) :=
  Ch01.addRecordedEdge (seed.endpoint, G.r) 1 G.initialSnapshot

theorem RootSeed.endpoint_depth {G : VacuumTopology N} (seed : RootSeed G) : G.depth seed.endpoint = 2 := by
  rw [G.depth_step seed.second_leg, G.depth_step seed.root_leg, G.depth_root]

theorem RootSeed.distinct {G : VacuumTopology N} (seed : RootSeed G) :
    G.r ≠ seed.middle ∧ seed.middle ≠ seed.endpoint ∧ G.r ≠ seed.endpoint := by
  have first := G.depth_lt_of_edge seed.root_leg
  have second := G.depth_lt_of_edge seed.second_leg
  exact ⟨fun eq => Nat.lt_irrefl _ (eq ▸ first), fun eq => Nat.lt_irrefl _ (eq ▸ second),
    fun eq => Nat.lt_irrefl _ (eq ▸ Nat.lt_trans first second)⟩

theorem RootSeed.edge_iff {G : VacuumTopology N} (seed : RootSeed G) (e : Edge (Fin N)) :
    seed.snapshot.edges e ↔ G.E e = true ∨ e = (seed.endpoint, G.r) := by
  by_cases same : e = (seed.endpoint, G.r) <;>
    simp [RootSeed.snapshot, Ch01.addRecordedEdge, TimestampedGraph.edges, updateAt, same,
      VacuumTopology.initialSnapshot]

theorem RootSeed.height_one_of_initial_maximum {G : VacuumTopology N} (seed : RootSeed G) :
    Ch01.newCreationHeight G.initialSnapshot seed.endpoint = 1 ∧ seed.snapshot.H (seed.endpoint, G.r) = 1 := by
  have attained := (G.initialSnapshot.incomingMaximum_spec seed.endpoint).2
  have zero : G.initialSnapshot.incomingMaximum seed.endpoint = 0 := by
    rcases attained with zero | ⟨_, _, zero⟩ <;> exact zero
  exact ⟨by simp [Ch01.newCreationHeight, zero], by simp [RootSeed.snapshot, Ch01.addRecordedEdge, updateAt]⟩

/-- The seed alone closes the original support into a directed triangle. -/
theorem first_geometric_quantum {G : VacuumTopology N} (seed : RootSeed G) :
    seed.snapshot.toDiGraph.ThreeCycle G.r seed.middle seed.endpoint := by
  obtain ⟨first, second, ends⟩ := seed.distinct
  exact ⟨⟨first, second, ends, (seed.edge_iff _).mpr (Or.inl seed.root_leg),
    (seed.edge_iff _).mpr (Or.inl seed.second_leg)⟩, (seed.edge_iff _).mpr (Or.inr rfl)⟩

end QBD.Ch03

#print axioms QBD.Ch03.RootSeed.height_one_of_initial_maximum
#print axioms QBD.Ch03.first_geometric_quantum
