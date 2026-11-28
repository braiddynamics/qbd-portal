import QBD.Ch03.L3_2_3_ExclusionOfCyclicTopologies
import QBD.Ch03.L3_2_4_ExclusionOfShortRangeLoops
import QBD.Ch03.L3_2_5_ExclusionOfDisconnectedStates
import QBD.Ch03.L3_2_6_ExclusionOfRedundantDAGs
import QBD.Ch03.L3_2_7_SiteMaximality
import QBD.Ch03.L3_2_8_DegreeRegularity
import QBD.Ch03.L3_2_9_OrbitTransitivity
import QBD.Ch03.L3_2_11_QuantitativeSupremacy
import QBD.Ch03.L3_2_13_SimplicialClosureConstraint
import QBD.Ch03.L3_2_14_ExtensiveLeafBoundary
import QBD.Ch03.L3_2_15_FullTriangleIncidenceCheck
import QBD.Ch03.L3_1_5_ExclusionOfReflexivityAndReciprocity

namespace QBD.Ch03.VacuumTopology

variable {N : Nat} (G : VacuumTopology N)

/-- Rooted candidate topology passes the structural exclusion filters of §3.2. -/
theorem vacuum_exclusion_filters :
    (∀ v (p : Walk G.directed v v), ¬0 < p.length) ∧
    (∀ ⦃m : Nat⦄, 3 ≤ m → ∀ vertex : Fin m → Fin N,
      (∀ ⦃i j⦄, vertex i = vertex j → i = j) →
      (∀ i, G.U (vertex i) (vertex (cycleNext i))) → False) ∧
    (∀ x y, G.D x y → ¬G.D y x) ∧
    (∀ v, ∃ p : Walk G.undirected G.r v, p.vertices.Nodup) ∧
    G.edgeCount = N - 1 ∧ ¬N - 1 < G.edgeCount :=
  ⟨G.no_directed_cycle, fun {_} => G.no_undirected_simple_cycle, G.no_reciprocal,
    G.weakly_connected G.r, G.exclusion_of_redundant_dags⟩

end QBD.Ch03.VacuumTopology

namespace QBD.Ch03

/-- The finite census and affine score bound for the ten-vertex comparison. -/
theorem optimal_vacuum (log3 weight : Rat) (logNonnegative : 0 ≤ log3) (logUpper : log3 < 2)
    (weightLower : 2 / 5 ≤ weight) (_weightUpper : weight ≤ 3 / 5) :
    (∀ code, skeletonCandidate code = true →
      (skeletonIsomorphic code starSkeleton || skeletonIsomorphic code pathSkeleton) = true) ∧
    skeletonCandidate starSkeleton = true ∧ skeletonCandidate pathSkeleton = true ∧
    skeletonIsomorphic starSkeleton pathSkeleton = false ∧
    attachmentPermutationCount starSkeleton = 48 ∧ attachmentPermutationCount pathSkeleton = 8 ∧
    expandedOrbitSizes starSkeleton = [1,3,6] ∧ (expandedOrbitSizes pathSkeleton).Perm [2,2,2,4] ∧
    3 / 5 < structuralScoreGap log3 weight := by
  obtain ⟨census, star, path, distinct⟩ := four_vertex_skeleton_census
  obtain ⟨_, _, _, _, starCount, pathCount⟩ := ten_vertex_symmetry_factors
  obtain ⟨starOrbits, pathOrbits⟩ := ten_vertex_orbit_sizes
  exact ⟨census, star, path, distinct, starCount, pathCount, starOrbits, pathOrbits,
    quantitative_supremacy log3 weight logNonnegative logUpper weightLower⟩

/-- Regularity gives the exact local site and leaf counts and level-transitive symmetry. -/
theorem regular_fragment_certificates {N d : Nat} {G : VacuumTopology N} (regular : RegularBetheFragment G d) :
    G.simpleTwoPathCount = N - 4 ∧ G.leafCount = G.internalCount + 2 ∧
    ∀ u v, G.depth u = G.depth v →
      ∃ φ : GraphAutomorphism (Fin N) (fun e => G.E e = true), φ.perm u = v ∧ φ.perm G.r = G.r := by
  obtain ⟨_, _, count, simple⟩ := G.site_maximality regular.branching
  have leaves := (G.bethe_handshaking regular.branching).leaf_count
  exact ⟨simple.trans count, by omega, orbit_transitivity regular⟩

end QBD.Ch03

#print axioms QBD.Ch03.VacuumTopology.vacuum_exclusion_filters
#print axioms QBD.Ch03.optimal_vacuum
#print axioms QBD.Ch03.regular_fragment_certificates
