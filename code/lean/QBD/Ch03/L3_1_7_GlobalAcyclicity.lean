module

public import QBD.Ch03.L3_1_9_PathUniquenessAndSparsity

@[expose] public section

namespace QBD.Ch03.VacuumTopology

universe u

variable {N : Nat} (G : VacuumTopology N)

-- Finite bounds on logical depth.
/-- Every vertex has a depth between zero and the maximum simple-path length. -/
theorem depth_bounds (v : Fin N) : 0 ≤ G.depth v ∧ G.depth v ≤ N - 1 :=
  ⟨Nat.zero_le _, (G.all_directed_walks_simple_and_bounded (G.rootPath v)).2⟩

-- The root is at depth zero.
/-- The trivial walk is the unique walk from the root to itself. -/
theorem depth_root : G.depth G.r = 0 := by
  exact (G.root_path_length_eq_depth (Walk.nil G.r)).symm

-- A directed edge adds one to the depth.
/-- Extending the root path to the parent gives the unique root path to the child. -/
theorem depth_step {x y : Fin N} (h : G.D x y) : G.depth y = G.depth x + 1 := by
  exact (G.root_path_length_eq_depth ((G.rootPath x).snoc h)).symm.trans
    (Walk.length_snoc (G := G.directed) (G.rootPath x) h)

-- Strict edge monotonicity.
/-- Along each directed edge the logical depth strictly increases. -/
theorem depth_lt_of_edge {x y : Fin N} (h : G.D x y) : G.depth x < G.depth y := by
  rw [G.depth_step h]
  exact Nat.lt_succ_self _

-- Global depth certificate (§3.1.7).
/-- A directed walk increases logical depth by exactly its edge count. -/
theorem depth_along_walk {x y : Fin N} (p : Walk G.directed x y) :
    G.depth y = G.depth x + p.length := by
  induction p with
  | nil => rfl
  | cons step rest ih =>
    rw [ih, G.depth_step step, Walk.length]
    omega

theorem vacuum_dag : G.directed.DAG :=
  (show StrictCausalMonotonicity G.D G.depth from fun _ _ edge => G.depth_lt_of_edge edge).dag

end QBD.Ch03.VacuumTopology

#print axioms QBD.Ch03.VacuumTopology.depth_bounds
#print axioms QBD.Ch03.VacuumTopology.depth_root
#print axioms QBD.Ch03.VacuumTopology.depth_step
#print axioms QBD.Ch03.VacuumTopology.depth_along_walk
#print axioms QBD.Ch03.VacuumTopology.vacuum_dag
