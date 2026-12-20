module

public import QBD.Ch03.L3_1_4_ExistenceAndFiniteness
public import QBD.Ch03.L3_1_5_ExclusionOfReflexivityAndReciprocity
public import QBD.Ch03.L3_1_6_ExclusionOfCyclicPaths
public import QBD.Ch03.L3_1_7_GlobalAcyclicity
public import QBD.Ch03.L3_1_8_GlobalConnectivity
public import QBD.Ch03.L3_1_9_PathUniquenessAndSparsity
public import QBD.Ch03.L3_1_10_DepthParityBipartition
public import QBD.Ch03.L3_1_11_ExclusionOfOddCycles
public import QBD.Ch03.L3_2_3_ExclusionOfCyclicTopologies

@[expose] public section

namespace QBD.Ch03.VacuumTopology

universe u

variable {N : Nat} (G : VacuumTopology N)

-- Conclusions of the vacuum structure theorem (§3.1.3 and §3.1.12).
structure Certified : Prop where
  finite : N ≤ branchingBudget G.branching G.horizon
  directed_link : Ch02.DirectedCausalLink G.D
  dag : G.directed.DAG
  undirected_acyclic : ∀ ⦃m : Nat⦄, 3 ≤ m → ∀ vertex : Fin m → Fin N,
    (∀ ⦃i j⦄, vertex i = vertex j → i = j) →
    (∀ i, G.U (vertex i) (vertex (cycleNext i))) → False
  acyclic : ∀ v (p : Walk G.directed v v), ¬0 < p.length
  simple_bounded : ∀ {x y} (p : Walk G.directed x y), p.vertices.Nodup ∧ p.length ≤ N - 1
  depth_bounds : ∀ v, 0 ≤ G.depth v ∧ G.depth v ≤ N - 1
  depth_root : G.depth G.r = 0
  depth_step : ∀ {x y}, G.D x y → G.depth y = G.depth x + 1
  connected : ∀ x y, ∃ p : Walk G.undirected x y, p.vertices.Nodup
  indegrees : G.indegree G.r = 0 ∧ ∀ v, v ≠ G.r → G.indegree v = 1
  edge_count : G.edgeCount = N - 1
  root_paths : ∀ v, ∃ p : Walk G.directed G.r v, p.vertices.Nodup ∧
    ∀ q : Walk G.directed G.r v, q = p
  bipartition : G.DepthParityBipartition
  no_odd_cycle : ∀ v,
    (∀ p : Walk G.directed v v, p.length % 2 = 0) ∧ (∀ p : Walk G.undirected v v, p.length % 2 = 0)
  no_triangle : ∀ x y z, ¬(G.U x y ∧ G.U y z ∧ G.U z x)

-- Vacuum Structure Theorem (§3.1.3 and §3.1.12).
/-- The vacuum is a finite outward rooted tree with exact tree sparsity, a
depth-parity bipartition, and no odd cycles or triangles. -/
theorem vacuum_structure : G.Certified where
  finite := G.existence_and_finiteness.2
  directed_link := G.vacuum_directed_causal_link
  dag := G.vacuum_dag
  undirected_acyclic := fun {_} => G.no_undirected_simple_cycle
  acyclic := G.no_directed_cycle
  simple_bounded := G.all_directed_walks_simple_and_bounded
  depth_bounds := G.depth_bounds
  depth_root := G.depth_root
  depth_step := G.depth_step
  connected := G.weakly_connected
  indegrees := G.nonroot_indegree_one
  edge_count := G.tree_edge_count.1.trans G.tree_edge_count.2
  root_paths := G.unique_root_path
  bipartition := G.depth_parity_bipartition
  no_odd_cycle := G.vacuum_no_odd_cycle
  no_triangle := G.vacuum_no_triangle

end QBD.Ch03.VacuumTopology

#print axioms QBD.Ch03.VacuumTopology.vacuum_structure
