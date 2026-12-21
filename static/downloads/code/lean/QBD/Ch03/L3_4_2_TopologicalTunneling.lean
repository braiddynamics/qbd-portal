module

public import QBD.Ch03.L3_1_8_GlobalConnectivity
public import QBD.Ch03.L3_1_11_ExclusionOfOddCycles
public import QBD.Ch03.L3_4_4_FirstGeometricQuantum

@[expose] public section

namespace QBD.Ch03

variable {N : Nat}

/-- Every new triangle contains an edge joining vertices of the same initial parity. -/
theorem triangle_requires_same_parity_edge (G : VacuumTopology N) {H : DiGraph (Fin N)} {a b c : Fin N}
    (triangle : H.ThreeCycle a b c) :
    ∃ x y, H.Adj x y ∧ G.color x = G.color y ∧ ¬ G.D x y := by
  obtain ⟨⟨_, _, _, ab, bc⟩, ca⟩ := triangle
  have same (x y : Fin N) (edge : H.Adj x y) (color : G.color x = G.color y) :
      ∃ x y, H.Adj x y ∧ G.color x = G.color y ∧ ¬ G.D x y :=
    ⟨x, y, edge, color, fun old => G.color_flip (G.depth_parity_bipartition.directed x y old) color⟩
  by_cases first : G.color a = G.color b
  · exact same a b ab first
  · by_cases second : G.color b = G.color c
    · exact same b c bc second
    · apply same c a ca
      cases ha : G.color a <;> cases hb : G.color b <;> cases hc : G.color c <;> simp_all

private theorem added_edge_iff (G : VacuumTopology N) (u v a b : Fin N) :
    (Ch01.addAdjacency u v G.E) (a, b) = true ↔ G.D a b ∨ (a, b) = (u, v) := by
  by_cases changed : (a, b) = (u, v) <;> simp [Ch01.addAdjacency, updateAt, changed, VacuumTopology.D]

/-- A single insertion creates a triangle precisely when it closes an existing directed two-path. -/
theorem one_edge_tunneling (G : VacuumTopology N) (u v : Fin N) (_fresh : ¬ G.D u v) :
    (∃ a b c, (Ch01.addAdjacency u v G.E).toDiGraph.ThreeCycle a b c) ↔
      ∃ w, G.directed.TwoPath v w u := by
  constructor
  · rintro ⟨a, b, c, ⟨ab, bc, ac, edgeAB, edgeBC⟩, edgeCA⟩
    have first := (added_edge_iff G u v a b).mp edgeAB
    have second := (added_edge_iff G u v b c).mp edgeBC
    have third := (added_edge_iff G u v c a).mp edgeCA
    rcases first with oldAB | rflEq <;> rcases second with oldBC | secondEq <;>
      rcases third with oldCA | thirdEq
    · exact False.elim (G.vacuum_no_triangle a b c ⟨Or.inl oldAB, Or.inl oldBC, Or.inl oldCA⟩)
    · obtain ⟨rfl, rfl⟩ := Prod.mk.injEq .. |>.mp thirdEq
      exact ⟨b, ab, bc, ac, oldAB, oldBC⟩
    · obtain ⟨rfl, rfl⟩ := Prod.mk.injEq .. |>.mp secondEq
      exact ⟨a, ac.symm, ab, bc.symm, oldCA, oldAB⟩
    · exact False.elim (bc (congrArg Prod.fst (secondEq.trans thirdEq.symm)))
    · obtain ⟨rfl, rfl⟩ := Prod.mk.injEq .. |>.mp rflEq
      exact ⟨c, bc, ac.symm, ab.symm, oldBC, oldCA⟩
    · exact False.elim (ac (congrArg Prod.fst (rflEq.trans thirdEq.symm)))
    · exact False.elim (ab (congrArg Prod.fst (rflEq.trans secondEq.symm)))
    · exact False.elim (ab (congrArg Prod.fst (rflEq.trans secondEq.symm)))
  · rintro ⟨w, vw, wu, vu, left, right⟩
    exact ⟨v, w, u, ⟨⟨vw, wu, vu, (added_edge_iff ..).mpr (Or.inl left),
      (added_edge_iff ..).mpr (Or.inl right)⟩, (added_edge_iff ..).mpr (Or.inr rfl)⟩⟩

/-- A same-color insertion gives a length-one connection and closes an odd undirected cycle. -/
theorem same_parity_insertion_odd_cycle (G : VacuumTopology N) {u v : Fin N}
    (_distinct : u ≠ v) (same : G.color u = G.color v) :
    let A := Ch01.addAdjacency u v G.E
    let H : DiGraph (Fin N) := ⟨fun a b => A (a,b) = true ∨ A (b,a) = true⟩
    (∃ p : Walk H u v, p.length = 1) ∧ ∃ p : Walk H u u, p.IsCycle ∧ p.length % 2 = 1 := by
  dsimp only
  let A := Ch01.addAdjacency u v G.E
  let H : DiGraph (Fin N) := ⟨fun a b => A (a,b) = true ∨ A (b,a) = true⟩
  have added : A (u,v) = true := (added_edge_iff ..).mpr (Or.inr rfl)
  obtain ⟨p, simple⟩ := G.weakly_connected u v
  let lift : ∀ a b, G.U a b → H.Adj a b := fun a b h => h.imp
    (fun old => (added_edge_iff G u v a b).mpr (Or.inl old))
    (fun old => (added_edge_iff G u v b a).mpr (Or.inl old))
  let path := p.map (G := G.undirected) (H := H) (fun a b step => lift a b step)
  have sameData : path.length = p.length ∧ path.vertices = p.vertices :=
    ⟨Walk.length_map (G := G.undirected) (H := H) (fun a b step => lift a b step) p,
     Walk.vertices_map (G := G.undirected) (H := H) (fun a b step => lift a b step) p⟩
  have even := (VacuumTopology.walk_color_parity G.color
    (fun a b h => G.color_flip (G.depth_parity_bipartition.undirected a b h)) p).mp same
  let closed := path.snoc (G := H) (Or.inr added : H.Adj v u)
  have length : closed.length = p.length + 1 := (Walk.length_snoc ..).trans (congrArg (· + 1) sameData.1)
  refine ⟨⟨.cons (Or.inl added) (.nil v), rfl⟩, closed, ⟨by omega, ?_⟩, by omega⟩
  simp [closed, Walk.vertices_snoc, sameData.2, simple]

end QBD.Ch03

#print axioms QBD.Ch03.triangle_requires_same_parity_edge
#print axioms QBD.Ch03.one_edge_tunneling
#print axioms QBD.Ch03.same_parity_insertion_odd_cycle
