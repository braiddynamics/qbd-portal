module

public import QBD.Ch03.L3_4_2_TopologicalTunneling
public import QBD.Ch03.L3_4_3_NucleationOfCompliantSites
public import QBD.Ch03.L3_4_4_FirstGeometricQuantum
public import QBD.Ch03.L3_4_5_IgnitionProbability
public import QBD.Ch03.L3_4_6_OneTickSeedSectorSurvival

@[expose] public section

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

/-- Either cross-branch chord creates a distinct triangle that survives either original-leg deletion. -/
theorem general_seed_one_tick_triangle_survival {N : Nat} {G : VacuumTopology N}
    (seed : RootSeed G) (regular : G.RegularBranching 3) :
    ∃ a b, a ≠ b ∧
      ∀ c : Fin N, c = a ∨ c = b →
        GeometricSite seed.snapshot.edges seed.endpoint G.r c ∧ c ≠ seed.middle ∧
        ¬ seed.snapshot.toDiGraph.ThreeCycle seed.endpoint G.r c ∧
        let added : DiGraph (Fin N) :=
          ⟨fun u v => seed.snapshot.edges (u, v) ∨ (u, v) = (c, seed.endpoint)⟩
        added.ThreeCycle seed.endpoint G.r c ∧
        (∀ deleted : Edge (Fin N), deleted = (G.r, seed.middle) ∨
            deleted = (seed.middle, seed.endpoint) →
          (⟨fun u v => added.Adj u v ∧ (u, v) ≠ deleted⟩ : DiGraph (Fin N)).ThreeCycle
            seed.endpoint G.r c) := by
  obtain ⟨a, b, distinct, otherA, otherB, first, second⟩ := two_cross_branch_sites seed regular
  refine ⟨a, b, distinct, ?_⟩
  intro c hc
  have site : GeometricSite seed.snapshot.edges seed.endpoint G.r c := by
    rcases hc with rfl | rfl
    · exact first.1
    · exact second.1
  have other : c ≠ seed.middle := by
    rcases hc with rfl | rfl
    · exact otherA
    · exact otherB
  obtain ⟨⟨endRoot, rootC, endC, returnEdge, branchEdge⟩, _, _⟩ := site.1
  refine ⟨site, other, fun old => site.2 old.2, ?_, ?_⟩
  · exact ⟨⟨endRoot, rootC, endC, Or.inl returnEdge, Or.inl branchEdge⟩, Or.inr rfl⟩
  · intro deleted hd
    have avoids : (seed.endpoint, G.r) ≠ deleted ∧ (G.r, c) ≠ deleted ∧
        (c, seed.endpoint) ≠ deleted := by
      have ⟨rootMiddle, middleEnd, _⟩ := seed.distinct
      rcases hd with rfl | rfl
      · simp [Prod.mk.injEq, endRoot, rootC.symm, other]
      · simp [Prod.mk.injEq, middleEnd.symm, rootMiddle, other]
    exact ⟨⟨endRoot, rootC, endC, ⟨Or.inl returnEdge, avoids.1⟩,
      ⟨Or.inl branchEdge, avoids.2.1⟩⟩, ⟨Or.inr rfl, avoids.2.2⟩⟩

end QBD.Ch03

#print axioms QBD.Ch03.seeded_geometrogenesis
#print axioms QBD.Ch03.general_seed_one_tick_triangle_survival
