import QBD.Core

namespace QBD.Ch01

universe u v

/-- §1.2.1 Directed acyclic graph. -/
abbrev DirectedAcyclicGraph {V : Type u} (G : DiGraph V) := G.DAG

/-- §1.2.2 Bipartite graph. -/
abbrev BipartiteGraph {V : Type u} (G : DiGraph V) := G.Bipartite

/-- §1.2.3 Directed path, including paths of length zero. -/
abbrev DirectedPath {V : Type u} (G : DiGraph V) (a b : V) := Walk G a b

/-- §1.2.4 Directed path with no repeated vertex. -/
abbrev SimplePath {V : Type u} {G : DiGraph V} {a b : V} (path : DirectedPath G a b) :=
  path.IsSimple

/-- §1.2.5 Simple directed two-path. -/
abbrev TwoPath {V : Type u} (G : DiGraph V) (a b c : V) := G.TwoPath a b c

/-- §1.2.6 Positive-length closed path, simple before returning to its start. -/
abbrev Cycle {V : Type u} {G : DiGraph V} {a : V} (path : DirectedPath G a a) := path.IsCycle

/-- §1.2.7 Directed two-cycle. -/
abbrev TwoCycle {V : Type u} (G : DiGraph V) (a b : V) := G.TwoCycle a b

/-- §1.2.8 Directed three-cycle. -/
abbrev ThreeCycle {V : Type u} (G : DiGraph V) (a b c : V) := G.ThreeCycle a b c

/-- §1.3.2 Proper duration from the path length and its edge heights in path order. -/
def emergentPhysicalTime {V : Type u} {Duration : Type v} {a b : V}
    (G : TimestampedGraph V) (f : Nat → List Nat → Duration)
    (path : DirectedPath G.toDiGraph a b) : Duration :=
  f path.length (path.edges.map G.H)

/-- §1.3.3 Global logical time counts forward updates from zero. -/
abbrev LogicalTime := Nat

/-- §1.3.3 The forward trajectory from a fixed initial state. -/
def forwardTrajectory {State : Type u} (update : State → State) (initial : State) : LogicalTime → State
  | 0 => initial
  | tick + 1 => update (forwardTrajectory update initial tick)

/-- §1.4.2 A persistent abstract event in a fixed ambient vertex type. -/
abbrev AbstractEvent (N : Nat) := Fin N

/-- An edge creation record, with separate birth tick and causal height. -/
structure CreationOccurrence (N : Nat) where
  edge : Edge (AbstractEvent N)
  birth : LogicalTime
  height : Nat
  deriving DecidableEq

/-- §1.4.1 The active graph, its birth coordinates, and the retained creation ledger. -/
structure CausalGraphSubstrate (N : Nat) where
  tick : LogicalTime
  snapshot : TimestampedGraph (AbstractEvent N)
  activeBirth : Edge (AbstractEvent N) → LogicalTime
  ledger : List (CreationOccurrence N)

/-- §1.4.3 A causal relation is an ordered pair present in the active graph. -/
abbrev CausalRelation {N : Nat} (G : CausalGraphSubstrate N) :=
  {e : Edge (AbstractEvent N) // G.snapshot.E e = true}

/-- §1.4.4 The height of the active occurrence of a causal relation. -/
def creationTimestamp {N : Nat} (G : CausalGraphSubstrate N) (e : CausalRelation G) : Nat :=
  G.snapshot.H e.val

def CausalGraphSubstrate.activeOccurrence {N : Nat} (G : CausalGraphSubstrate N)
    (e : CausalRelation G) : CreationOccurrence N :=
  ⟨e.val, G.activeBirth e.val, creationTimestamp G e⟩

/-- The spatial and historical invariants of a well-formed substrate snapshot. -/
def CausalGraphSubstrate.Valid {N : Nat} (G : CausalGraphSubstrate N) : Prop :=
  CausalAdjacency G.snapshot.E ∧
  (∀ e, G.snapshot.E e = false → G.snapshot.H e = 0) ∧
  (∀ e : CausalRelation G, G.activeOccurrence e ∈ G.ledger) ∧
  (G.ledger.map (fun ω => (ω.edge, ω.birth))).Nodup ∧
  (∀ ω ∈ G.ledger, ω.birth ≤ G.tick) ∧
  (∀ ω ∈ G.ledger, ω.birth = 0 → ω.height = 0)

/-- §1.4.4 Height assigned to a new edge from `source`, using the input snapshot. -/
def newCreationHeight {N : Nat} (G : TimestampedGraph (AbstractEvent N))
    (source : AbstractEvent N) : Nat :=
  1 + G.incomingMaximum source

def addRecordedEdge {V : Type u} [DecidableEq V] (e : Edge V) (height : Nat)
    (G : TimestampedGraph V) : TimestampedGraph V :=
  ⟨updateAt G.E e true, updateAt G.H e height⟩

def deleteRecordedEdge {V : Type u} [DecidableEq V] (e : Edge V)
    (G : TimestampedGraph V) : TimestampedGraph V × Nat :=
  (⟨updateAt G.E e false, updateAt G.H e 0⟩, G.H e)

def addAdjacency {N : Nat} (u v : Fin N) (G : FinDiGraph N) : FinDiGraph N :=
  updateAt G (u, v) true

def delAdjacency {N : Nat} (u v : Fin N) (G : FinDiGraph N) : FinDiGraph N :=
  updateAt G (u, v) false

inductive VacuumTask (N : Nat) where
  | add (u v : AbstractEvent N)
  | del (u v : AbstractEvent N)

def VacuumTask.result {N : Nat} (task : VacuumTask N) (G : FinDiGraph N) : FinDiGraph N :=
  match task with
  | .add u v => addAdjacency u v G
  | .del u v => delAdjacency u v G

def VacuumTask.Legal {N : Nat} (task : VacuumTask N) (G : FinDiGraph N) : Prop :=
  match task with
  | .add u v => u ≠ v ∧ G (u, v) = false ∧ G (v, u) = false
  | .del u v => u ≠ v ∧ G (u, v) = true

/-- §1.5.1 Elementary tasks admissible at the input snapshot. -/
abbrev ElementaryTaskSpace {N : Nat} (G : CausalGraphSubstrate N) :=
  {task : VacuumTask N // task.Legal G.snapshot.E}

/-- §1.5.2 Insert one edge with its source-side height and append its creation record. -/
def edgeAdditionTask {N : Nat} (G : CausalGraphSubstrate N) (u v : AbstractEvent N)
    (_legal : (VacuumTask.add u v).Legal G.snapshot.E) : CausalGraphSubstrate N :=
  let height := newCreationHeight G.snapshot u
  let birth := G.tick + 1
  { tick := birth
    snapshot := addRecordedEdge (u, v) height G.snapshot
    activeBirth := updateAt G.activeBirth (u, v) birth
    ledger := G.ledger ++ [⟨(u, v), birth, height⟩] }

/-- §1.5.3 Delete an active edge while retaining its record in the ledger. -/
def edgeDeletionTask {N : Nat} (G : CausalGraphSubstrate N) (u v : AbstractEvent N)
    (_legal : (VacuumTask.del u v).Legal G.snapshot.E) : CausalGraphSubstrate N :=
  { tick := G.tick + 1
    snapshot := (deleteRecordedEdge (u, v) G.snapshot).1
    activeBirth := updateAt G.activeBirth (u, v) 0
    ledger := G.ledger }

def ElementaryTaskSpace.apply {N : Nat} {G : CausalGraphSubstrate N} :
    ElementaryTaskSpace G → CausalGraphSubstrate N
  | ⟨.add u v, legal⟩ => edgeAdditionTask G u v legal
  | ⟨.del u v, legal⟩ => edgeDeletionTask G u v legal

end QBD.Ch01
