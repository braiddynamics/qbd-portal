module

public import QBD.Ch03.L3_4_4_FirstGeometricQuantum
public import QBD.Ch03.L3_3_4_EquivarianceOfSiteDefinition
public import QBD.Ch02.L2_6_2_EffectiveInfluence

@[expose] public section

namespace QBD.Ch03

variable {N : Nat}

private theorem terminal_edge {V : Type} {E : Edge V → Prop} {a b : V}
    {initial : List (Edge V)} {last : Edge V} (path : DirectedEdgePath E a b (initial ++ [last])) :
    E last ∧ last.2 = b := by
  obtain ⟨_, _, tail⟩ := Ch02.directed_split path
  exact ⟨tail.1, tail.2.2⟩

/-- At another root child, the two-path passes PUC, the return edge is fresh,
    and no strictly increasing reverse witness exists even without a cutoff. -/
theorem cross_branch_compliant {G : VacuumTopology N} (seed : RootSeed G) {w : Fin N}
    (rootChild : G.D G.r w) (other : w ≠ seed.middle) :
    GeometricSite seed.snapshot.edges seed.endpoint G.r w ∧
      ¬ Ch02.Mediated seed.snapshot.toRel seed.endpoint w := by
  obtain ⟨_, _, rootEndpoint⟩ := seed.distinct
  have rootW : G.r ≠ w := fun equal => G.no_self_loop G.r (equal ▸ rootChild)
  have wDepth : G.depth w = 1 := by rw [G.depth_step rootChild, G.depth_root]
  have endpointW : seed.endpoint ≠ w := fun equal => by
    have depth := seed.endpoint_depth
    rw [equal, wDepth] at depth
    contradiction
  have incoming (a : Fin N) (edge : seed.snapshot.edges (a,w)) : a = G.r := by
    rcases (seed.edge_iff _).mp edge with old | added
    · exact G.non_reconvergence _ _ _ old rootChild
    · exact False.elim (rootW (congrArg Prod.snd added).symm)
  have fresh : ¬ seed.snapshot.edges (w,seed.endpoint) := by
    intro edge
    rcases (seed.edge_iff _).mp edge with old | added
    · exact other (G.non_reconvergence _ _ _ old seed.second_leg)
    · exact rootEndpoint (congrArg Prod.snd added).symm
  have seedEdge := (seed.edge_iff (seed.endpoint,G.r)).mpr (Or.inr rfl)
  have rootEdge := (seed.edge_iff (G.r,w)).mpr (Or.inl rootChild)
  refine ⟨⟨⟨⟨rootEndpoint.symm, rootW, endpointW, seedEdge, rootEdge⟩, ?_⟩, fresh⟩, ?_⟩
  · exact ⟨fun edge => rootEndpoint (incoming _ edge).symm, fun x pair => incoming x pair.2⟩
  · rintro ⟨path, length, directed, rises, _⟩
    have nonempty : path ≠ [] := List.length_pos_iff.mp (by omega)
    let last := path.getLast nonempty
    have ending : path.getLast? = some last := List.getLast?_eq_some_getLast nonempty
    obtain ⟨initial, equal⟩ := List.getLast?_eq_some_iff.mp ending
    rw [equal] at directed rises length
    obtain ⟨active, endpoint⟩ := terminal_edge directed
    have source : last.1 = G.r := incoming _ (by simpa [← endpoint] using active)
    have lastEq : last = (G.r,w) := Prod.ext source endpoint
    have oldHeight : seed.snapshot.height last = 0 := by
      rw [lastEq]
      have different : (G.r,w) ≠ (seed.endpoint,G.r) := fun same => rootEndpoint (congrArg Prod.fst same)
      simp [RootSeed.snapshot, Ch01.addRecordedEdge, TimestampedGraph.height, updateAt, different,
        VacuumTopology.initialSnapshot]
    obtain ⟨first, member⟩ := List.exists_mem_of_ne_nil initial (fun empty => by simp [empty] at length)
    have comparison := (List.pairwise_append.mp rises).2.2 first member last (List.mem_cons_self ..)
    change seed.snapshot.height first < seed.snapshot.height last at comparison
    rw [oldHeight] at comparison
    exact Nat.not_lt_zero _ comparison

/-- The trivalent root has two distinct children outside the seed branch. -/
theorem two_cross_branch_sites {G : VacuumTopology N} (seed : RootSeed G) (regular : G.RegularBranching 3) :
    ∃ a b, a ≠ b ∧ a ≠ seed.middle ∧ b ≠ seed.middle ∧
      (GeometricSite seed.snapshot.edges seed.endpoint G.r a ∧
        ¬ Ch02.Mediated seed.snapshot.toRel seed.endpoint a) ∧
      (GeometricSite seed.snapshot.edges seed.endpoint G.r b ∧
        ¬ Ch02.Mediated seed.snapshot.toRel seed.endpoint b) := by
  have middleMem : seed.middle ∈ G.children G.r := by
    simpa [VacuumTopology.children, outNeighbors] using seed.root_leg
  have childrenNodup : (G.children G.r).Nodup := (List.nodup_finRange _).filter _
  let other := (G.children G.r).erase seed.middle
  have count : other.length = 2 := by
    change ((G.children G.r).erase seed.middle).length = 2
    rw [List.length_erase_of_mem middleMem]
    exact congrArg (· - 1) regular.root_degree
  obtain ⟨a, b, cover⟩ : ∃ a b, other = [a,b] :=
    ⟨_, _, List.eq_getElem_of_length_eq_two other count⟩
  have nodup : other.Nodup := childrenNodup.erase _
  rw [cover] at nodup
  have different : a ≠ b := fun equal => (List.nodup_cons.mp nodup).1 (by simp [equal])
  have ha : a ∈ other := by simp [cover]
  have hb : b ∈ other := by simp [cover]
  obtain ⟨otherA, edgeA⟩ := childrenNodup.mem_erase_iff.mp ha
  obtain ⟨otherB, edgeB⟩ := childrenNodup.mem_erase_iff.mp hb
  exact ⟨a, b, different, otherA, otherB,
    cross_branch_compliant seed (by simpa [VacuumTopology.children, outNeighbors] using edgeA) otherA,
    cross_branch_compliant seed (by simpa [VacuumTopology.children, outNeighbors] using edgeB) otherB⟩

end QBD.Ch03

#print axioms QBD.Ch03.cross_branch_compliant
#print axioms QBD.Ch03.two_cross_branch_sites
