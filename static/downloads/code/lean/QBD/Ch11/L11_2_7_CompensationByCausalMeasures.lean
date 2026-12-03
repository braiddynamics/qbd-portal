module

public import QBD.Ch11.L11_2_4_MeasureValidity
public import QBD.Ch11.L11_2_6_MetricNecessity

@[expose] public section

namespace QBD.Ch11

def CausalGraph.reverse (G : CausalGraph V) : CausalGraph V where
  edge u v := G.edge v u
  irrefl := G.irrefl
  asymm u v := G.asymm v u

theorem reversal_preserves_measure (G : CausalGraph V) (e : Enumeration V)
    (a b : Rat) (u x : V) :
    lazyMeasure G.reverse e a b u x = lazyMeasure G e a b u x := by
  unfold lazyMeasure
  change _ + sector e u (G.future u) b x + sector e u (G.past u) b x =
    _ + sector e u (G.past u) b x + sector e u (G.future u) b x
  grind

theorem reversal_preserves_distance (G : CausalGraph V) (u v : V) :
    G.reverse.distance u v = G.distance u v := by
  have h : G.reverse.undirAdj = G.undirAdj := by
    funext x y
    exact propext or_comm
  unfold CausalGraph.distance
  rw [h]

open Classical in
theorem future_sector_recovers_edge (G : CausalGraph V) (e : Enumeration V)
    {b : Rat} (hb : 0 < b) {u x : V} (hx : x ≠ u) :
    sector e u (G.future u) b x ≠ 0 ↔ G.edge u x := by
  have hm (he : G.edge u x) : x ∈ neighbors e (G.future u) := by
    simp [neighbors, e.complete, CausalGraph.future, he]
  unfold sector
  by_cases he : G.edge u x
  · have hh : (neighbors e (G.future u)).isEmpty = false := by
      cases h : neighbors e (G.future u) with
      | nil => have := hm he; simp [h] at this
      | cons => rfl
    have hl : (neighbors e (G.future u)).length ≠ 0 := by
      cases h : neighbors e (G.future u) with
      | nil => have := hm he; simp [h] at this
      | cons => simp
    simp only [hh, Bool.false_eq_true, ite_false, CausalGraph.future, he, ite_true, iff_true]
    have hc : ((neighbors e (G.future u)).length : Rat) ≠ 0 := by
      intro hz
      apply hl
      simpa using congrArg Rat.num hz
    intro hz
    have heq := Rat.div_mul_cancel (a := b) hc
    rw [hz, Rat.zero_mul] at heq
    grind
  · simp [CausalGraph.future, he, pointMass, hx]

theorem measures_do_not_determine_direction (e : Enumeration Bool) :
    singleEdge.edge ≠ singleEdge.reverse.edge ∧
      lazyMeasure singleEdge e = lazyMeasure singleEdge.reverse e := by
  constructor
  · intro h
    have hf : singleEdge.edge false true := ⟨rfl, rfl⟩
    rw [h] at hf
    exact Bool.noConfusion hf.1
  · funext a b u x
    exact (reversal_preserves_measure singleEdge e a b u x).symm

/-- The directed three-vertex chain of §11.2.7.1. -/
def threeChain : CausalGraph (Fin 3) where
  edge u v := v.val = u.val + 1
  irrefl := by intro u; omega
  asymm := by intro u v h k; omega

def threeVertices : Enumeration (Fin 3) where
  vertices := [0, 1, 2]
  nodup := by decide
  complete x := by
    have h : x = 0 ∨ x = 1 ∨ x = 2 := by
      have hb := x.isLt
      rcases (show x.val = 0 ∨ x.val = 1 ∨ x.val = 2 by omega) with h | h | h
      · exact Or.inl (Fin.ext h)
      · exact Or.inr (Or.inl (Fin.ext h))
      · exact Or.inr (Or.inr (Fin.ext h))
    rcases h with rfl | rfl | rfl <;> decide

theorem threeChain_boundary_and_interior :
    let μ := lazyMeasure threeChain threeVertices (1/3) (1/3)
    (μ 0 0, μ 0 1, μ 0 2) = (2/3, 1/3, 0) ∧
    (μ 1 0, μ 1 1, μ 1 2) = (1/3, 1/3, 1/3) := by
  have h00 : neighbors threeVertices (threeChain.past 0) = [] := by
    simp [neighbors, threeVertices, threeChain, CausalGraph.past]
  have h01 : neighbors threeVertices (threeChain.future 0) = [1] := by
    simp [neighbors, threeVertices, threeChain, CausalGraph.future]
  have h10 : neighbors threeVertices (threeChain.past 1) = [0] := by
    simp [neighbors, threeVertices, threeChain, CausalGraph.past]
  have h11 : neighbors threeVertices (threeChain.future 1) = [2] := by
    simp [neighbors, threeVertices, threeChain, CausalGraph.future]
  simp only [lazyMeasure, sector, h00, h01, h10, h11]
  simp [pointMass, CausalGraph.past, CausalGraph.future, threeChain]
  grind

end QBD.Ch11
