import QBD.Ch03.L3_4_2_TopologicalTunneling
import QBD.Ch03.L3_4_3_NucleationOfCompliantSites
import QBD.Ch03.L3_4_4_FirstGeometricQuantum
import QBD.Ch03.L3_4_5_IgnitionProbability
import QBD.Ch03.L3_4_6_OneTickSeedSectorSurvival

namespace QBD.Ch03

/-- One root return creates the seed triangle and two guarded sites, with positive one-tick survival. -/
theorem seeded_geometrogenesis {N : Nat} {G : VacuumTopology N} (seed : RootSeed G)
    (regular : G.RegularBranching 3) (p q : Rat) (positive : 0 < p) (pBound : p ≤ 1)
    (qNonnegative : 0 ≤ q) (qBound : q ≤ 1) :
    (∀ a b c, ¬ G.directed.ThreeCycle a b c) ∧ ¬ G.D seed.endpoint G.r ∧
    seed.snapshot.toDiGraph.ThreeCycle G.r seed.middle seed.endpoint ∧
    (∃ a b, a ≠ b ∧
      (GeometricSite seed.snapshot.edges seed.endpoint G.r a ∧
        ¬ Ch02.Mediated seed.snapshot.toRel seed.endpoint a) ∧
      (GeometricSite seed.snapshot.edges seed.endpoint G.r b ∧
        ¬ Ch02.Mediated seed.snapshot.toRel seed.endpoint b)) ∧
    seedEventMass p q descendantSurvives = (1 - (1 - p) ^ (2 : Nat)) * (1 - q / 3) ∧
    0 < seedEventMass p q descendantSurvives ∧ (∀ r, 0 ≤ seedOutcomeWeight p q r) ∧
    seedEventMass p q someNamedTriangleSurvives = (1 - q) + (2 * q / 3) * (2 * p - p ^ (2 : Nat)) := by
  obtain ⟨a, b, distinct, _, _, first, second⟩ := two_cross_branch_sites seed regular
  have noInitialTriangle (a b c : Fin N) (triangle : G.directed.ThreeCycle a b c) : False :=
    G.vacuum_no_triangle a b c ⟨Or.inl triangle.1.2.2.2.1, Or.inl triangle.1.2.2.2.2, Or.inl triangle.2⟩
  have fresh : ¬ G.D seed.endpoint G.r := by simp [VacuumTopology.D, G.root_no_incoming]
  exact ⟨noInitialTriangle, fresh, first_geometric_quantum seed, ⟨a, b, distinct, first, second⟩,
    ignition_probability p q, ignition_probability_positive p q positive pBound qBound,
    seed_outcome_weight_nonnegative p q (Rat.le_of_lt positive) pBound qNonnegative qBound,
    one_tick_seed_sector_survival p q⟩

end QBD.Ch03

#print axioms QBD.Ch03.seeded_geometrogenesis
