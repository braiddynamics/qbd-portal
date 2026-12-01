module

public import Std

@[expose] public section

namespace QBD.Ch11

structure CausalGraph (V : Type) where
  edge : V → V → Prop
  irrefl : ∀ u, ¬ edge u u
  asymm : ∀ u v, edge u v → ¬ edge v u

/-- A finite vertex enumeration, with each vertex counted exactly once. -/
structure Enumeration (V : Type) where
  vertices : List V
  nodup : vertices.Nodup
  complete : ∀ x : V, x ∈ vertices

namespace CausalGraph

variable {V : Type}

def past (G : CausalGraph V) (u x : V) : Prop := G.edge x u

def future (G : CausalGraph V) (u x : V) : Prop := G.edge u x

theorem sectors_disjoint (G : CausalGraph V) (u x : V) :
    (G.past u x → x ≠ u) ∧ (G.future u x → x ≠ u) ∧
    (G.past u x → ¬ G.future u x) :=
  ⟨fun h e => G.irrefl u (e ▸ h), fun h e => G.irrefl u (e ▸ h), G.asymm x u⟩

def undirAdj (G : CausalGraph V) (u v : V) : Prop := G.edge u v ∨ G.edge v u

/-- Walks suffice for shortest paths: any repeated segment can be omitted. -/
inductive Walk (adj : V → V → Prop) : V → V → Nat → Prop
  | nil (u) : Walk adj u u 0
  | cons {u v w n} : adj u v → Walk adj v w n → Walk adj u w (n + 1)

abbrev UndirPath (G : CausalGraph V) := Walk G.undirAdj
abbrev DirPath (G : CausalGraph V) := Walk G.edge

theorem exists_shortest {adj : V → V → Prop} {u v : V}
    (h : ∃ n, Walk adj u v n) :
    ∃ n, Walk adj u v n ∧ ∀ m, Walk adj u v m → n ≤ m := by
  obtain ⟨n, hn⟩ := h
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases shorter : ∃ m, m < n ∧ Walk adj u v m
    · obtain ⟨m, hm, hw⟩ := shorter
      exact ih m hm hw
    · exact ⟨n, hn, fun m hw => Nat.le_of_not_gt fun hm => shorter ⟨m, hm, hw⟩⟩

open Classical in
/-- The value `none` represents infinite distance between components. -/
noncomputable def shortestDistance (adj : V → V → Prop) (u v : V) : Option Nat :=
  if h : ∃ n, Walk adj u v n then some (Classical.choose (exists_shortest h)) else none

noncomputable abbrev distance (G : CausalGraph V) := shortestDistance G.undirAdj

theorem shortestDistance_eq_some {adj : V → V → Prop} {u v : V} {n : Nat} :
    shortestDistance adj u v = some n ↔
      Walk adj u v n ∧ ∀ m, Walk adj u v m → n ≤ m := by
  classical
  unfold shortestDistance
  split
  · rename_i h
    have hs := Classical.choose_spec (exists_shortest h)
    simp only [Option.some.injEq]
    constructor
    · rintro rfl
      exact hs
    · intro hn
      exact Nat.le_antisymm (hs.2 n hn.1) (hn.2 _ hs.1)
  · rename_i h
    simp [show ¬ Walk adj u v n from fun hw => h ⟨n, hw⟩]

theorem shortestDistance_eq_none {adj : V → V → Prop} {u v : V} :
    shortestDistance adj u v = none ↔ ¬ ∃ n, Walk adj u v n := by
  classical
  unfold shortestDistance
  split <;> simp_all

end CausalGraph

open Classical in
noncomputable def neighbors (e : Enumeration V) (p : V → Prop) : List V :=
  e.vertices.filter (fun x => decide (p x))

open Classical in
noncomputable def pointMass (u : V) (a : Rat) (x : V) : Rat :=
  if x = u then a else 0

open Classical in
/-- An empty sector returns its entire weight to the center. -/
noncomputable def sector (e : Enumeration V) (u : V) (p : V → Prop) (a : Rat) (x : V) :
    Rat :=
  if (neighbors e p).isEmpty then pointMass u a x
  else if p x then a / ((neighbors e p).length : Rat) else 0

noncomputable def lazyMeasure (G : CausalGraph V) (e : Enumeration V)
    (alpha beta : Rat) (u x : V) : Rat :=
  pointMass u alpha x + sector e u (G.past u) beta x + sector e u (G.future u) beta x

end QBD.Ch11
