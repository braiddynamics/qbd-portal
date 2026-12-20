module

@[expose] public section

namespace QBD

universe u

/-- An ordered pair of vertices. -/
abbrev Edge (V : Type u) := V × V

/-- A directed graph on the vertex type `V`. -/
structure DiGraph (V : Type u) where
  Adj : V → V → Prop

/-- A Boolean adjacency table on a fixed finite vertex set. -/
abbrev FinDiGraph (n : Nat) := Edge (Fin n) → Bool

def FinDiGraph.toDiGraph {n : Nat} (G : FinDiGraph n) : DiGraph (Fin n) :=
  ⟨fun u v => G (u, v) = true⟩

def DiGraph.HasEdge {V : Type u} (G : DiGraph V) (e : Edge V) : Prop := G.Adj e.1 e.2

def DiGraph.Bipartite {V : Type u} (G : DiGraph V) : Prop :=
  ∃ side : V → Bool, ∀ ⦃u v⦄, G.Adj u v → side u ≠ side v

def DiGraph.TwoPath {V : Type u} (G : DiGraph V) (v w u : V) : Prop :=
  v ≠ w ∧ w ≠ u ∧ v ≠ u ∧ G.Adj v w ∧ G.Adj w u

def DiGraph.TwoCycle {V : Type u} (G : DiGraph V) (u v : V) : Prop :=
  u ≠ v ∧ G.Adj u v ∧ G.Adj v u

def DiGraph.ThreeCycle {V : Type u} (G : DiGraph V) (v w u : V) : Prop :=
  G.TwoPath v w u ∧ G.Adj u v

/-- Nonempty directed reachability for an arbitrary relation. -/
inductive Reachable {V : Type u} (adj : V → V → Prop) : V → V → Prop where
  | single {u v} : adj u v → Reachable adj u v
  | tail {u v w} : Reachable adj u v → adj v w → Reachable adj u w

/-- No nonempty directed walk returns to its start. -/
def DiGraph.DAG {V : Type u} (G : DiGraph V) : Prop :=
  ∀ v, ¬ Reachable G.Adj v v

/-- The active adjacency excludes self-edges and opposite orientations. -/
def CausalAdjacency {n : Nat} (G : FinDiGraph n) : Prop :=
  (∀ x, G (x, x) = false) ∧ (∀ u v, G (u, v) = true → G (v, u) = false)

/-- The ordered pairs of different vertices. -/
structure OffDiagonal (N : Nat) where
  source : Fin N
  target : Fin N
  different : target ≠ source

abbrev LoopFreeAdjacency (N : Nat) := OffDiagonal N → Bool

def OffDiagonal.reverse {N : Nat} (edge : OffDiagonal N) : OffDiagonal N :=
  ⟨edge.target, edge.source, Ne.symm edge.different⟩

/-- Replace a single coordinate of a function. -/
def updateAt {α : Type u} {β : Type v} [DecidableEq α]
    (f : α → β) (key : α) (value : β) : α → β :=
  fun x => if x = key then value else f x

-- The incoming neighbors of a vertex in ambient vertex order.
def inNeighbors {N : Nat} (G : FinDiGraph N) (x : Fin N) : List (Fin N) :=
  (List.finRange N).filter (fun y => G (y, x))

-- The outgoing neighbors of a vertex in ambient vertex order.
def outNeighbors {N : Nat} (G : FinDiGraph N) (x : Fin N) : List (Fin N) :=
  (List.finRange N).filter (fun y => G (x, y))

-- Incoming degree counts the sources of present incoming edges.
def d_in {N : Nat} (G : FinDiGraph N) (x : Fin N) : Nat := (inNeighbors G x).length

-- Outgoing degree counts the targets of present outgoing edges.
def d_out {N : Nat} (G : FinDiGraph N) (x : Fin N) : Nat := (outNeighbors G x).length

-- Total incidence degree is the sum of the incoming and outgoing degrees.
def d_tot {N : Nat} (G : FinDiGraph N) (x : Fin N) : Nat := d_in G x + d_out G x

-- An active vertex has positive total incidence degree.
def V_act {N : Nat} (G : FinDiGraph N) (x : Fin N) : Prop := 0 < d_tot G x

end QBD
