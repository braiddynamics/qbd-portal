module

public import QBD.Ch13.Defs
public import QBD.Ch11.L11_2_6_MetricNecessity

@[expose] public section

namespace QBD.Ch13

open QBD.Ch11

namespace CausalAutomorphism

variable {V : Type} {G : CausalGraph V} (φ : CausalAutomorphism G)

protected def symm : CausalAutomorphism G where
  toFun := φ.invFun
  invFun := φ.toFun
  left_inv := φ.right_inv
  right_inv := φ.left_inv
  edge_iff x y := by
    simpa only [φ.right_inv] using (φ.edge_iff (φ.invFun x) (φ.invFun y)).symm

theorem toFun_injective {x y : V} (h : φ.toFun x = φ.toFun y) : x = y := by
  simpa only [φ.left_inv] using congrArg φ.invFun h

theorem undirAdj_iff (u v : V) : G.undirAdj (φ.toFun u) (φ.toFun v) ↔ G.undirAdj u v := by
  simp only [CausalGraph.undirAdj, φ.edge_iff]

private theorem map_walk {u v : V} {n : Nat} (h : G.UndirPath u v n) :
    G.UndirPath (φ.toFun u) (φ.toFun v) n := by
  induction h with
  | nil => exact .nil _
  | cons h _ ih => exact .cons ((φ.undirAdj_iff _ _).2 h) ih

theorem undirPath_iff (u v : V) (n : Nat) :
    G.UndirPath (φ.toFun u) (φ.toFun v) n ↔ G.UndirPath u v n := by
  constructor
  · intro h
    simpa only [CausalAutomorphism.symm, φ.left_inv] using φ.symm.map_walk h
  · exact φ.map_walk

theorem distance_eq (u v : V) : G.distance (φ.toFun u) (φ.toFun v) = G.distance u v := by
  cases h : G.distance u v with
  | none =>
    apply CausalGraph.shortestDistance_eq_none.mpr
    simpa only [φ.undirPath_iff] using CausalGraph.shortestDistance_eq_none.mp h
  | some n =>
    apply CausalGraph.shortestDistance_eq_some.mpr
    simpa only [φ.undirPath_iff] using CausalGraph.shortestDistance_eq_some.mp h

private theorem neighbors_length (e : Enumeration V) {p q : V → Prop}
    (hp : ∀ x, q (φ.toFun x) ↔ p x) : (neighbors e q).length = (neighbors e p).length := by
  classical
  have perm : (e.vertices.map φ.toFun).Perm e.vertices := by
    apply (List.perm_ext_iff_of_nodup ?_ e.nodup).mpr
    · intro y
      exact iff_of_true (List.mem_map.mpr ⟨φ.invFun y, e.complete _, φ.right_inv y⟩) (e.complete y)
    · exact e.nodup.map φ.toFun (fun _ _ h he => h (φ.toFun_injective he))
  have hl := (perm.filter fun x => decide (q x)).length_eq
  simpa only [List.filter_map, List.length_map, Function.comp_def, hp, neighbors] using hl.symm

theorem past_card (e : Enumeration V) (u : V) :
    (neighbors e (G.past (φ.toFun u))).length = (neighbors e (G.past u)).length :=
  φ.neighbors_length e (fun x => φ.edge_iff x u)

theorem future_card (e : Enumeration V) (u : V) :
    (neighbors e (G.future (φ.toFun u))).length = (neighbors e (G.future u)).length :=
  φ.neighbors_length e (fun x => φ.edge_iff u x)

theorem lazyMeasure_eq (e : Enumeration V) (alpha beta : Rat) (u x : V) :
    lazyMeasure G e alpha beta (φ.toFun u) (φ.toFun x) =
      lazyMeasure G e alpha beta u x := by
  classical
  have he : φ.toFun x = φ.toFun u ↔ x = u :=
    ⟨φ.toFun_injective, congrArg φ.toFun⟩
  simp only [lazyMeasure, sector, pointMass, List.isEmpty_iff_length_eq_zero, he,
    φ.past_card, φ.future_card, CausalGraph.past, CausalGraph.future, φ.edge_iff]
  rfl

end CausalAutomorphism
end QBD.Ch13
