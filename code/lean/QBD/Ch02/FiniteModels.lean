module

public import QBD.Ch02.Defs

@[expose] public section

namespace QBD.Ch02

variable {n : Nat} {V : Type}

/-- The finite raw universe permits loops and reciprocal edges for independence tests. -/
abbrev FinTimestampedGraph (n : Nat) := TimestampedGraph (Fin n)

def graphFrom (edges : List (Edge (Fin n) × Nat)) : FinTimestampedGraph n :=
  TimestampedGraph.ofOptionalHeights fun e => (edges.find? (fun row => decide (row.1 = e))).map Prod.snd

abbrev insertFiniteChord (G : FinTimestampedGraph n) (chord : Edge (Fin n)) (height : Nat) :=
  Ch01.addRecordedEdge chord height G

abbrev creationHeight (G : FinTimestampedGraph n) (source : Fin n) := Ch01.newCreationHeight G source

abbrev FinSimpleCycle (G : FinTimestampedGraph n) := IsSimpleCycle G.edges

instance [DecidableEq V] (v w u : V) : Decidable (ThreeDistinct v w u) := by
  unfold ThreeDistinct
  infer_instance

abbrev FinitePUC (G : FinTimestampedGraph n) := IsCompliant2Path G.toDiGraph.Adj

instance (G : FinTimestampedGraph n) (v w u : Fin n) : Decidable (FinitePUC G v w u) := by
  unfold FinitePUC IsCompliant2Path UniqueTwoPathSupport TimestampedGraph.toDiGraph
  infer_instance

-- Every simple two-path passes the same PUC test.
def AllSimple2PathsCompliant (G : FinTimestampedGraph n) : Prop :=
  ∀ v w u, ThreeDistinct v w u → G.edges (v, w) → G.edges (w, u) → FinitePUC G v w u

-- Axiom 1 combines irreflexivity and asymmetry on active edges.
abbrev SatisfiesAxiom1 (G : FinTimestampedGraph n) := DirectedCausalLink G.toDiGraph.Adj

-- The static diagnostic allows only triangles among cycles of length at least two.
def SatisfiesStaticAxiom2 (G : FinTimestampedGraph n) : Prop :=
  (∀ cycle, FinSimpleCycle G cycle → 2 ≤ cycle.length → cycle.length = 3) ∧
    AllSimple2PathsCompliant G

-- Constructive accretion starts without multivertex cycles and forbids newly created long cycles.
inductive SatisfiesConstructiveAxiom2 : FinTimestampedGraph n → Prop where
  | base {G} (noCycle : ∀ c, FinSimpleCycle G c → 2 ≤ c.length → False)
      (puc : AllSimple2PathsCompliant G) : SatisfiesConstructiveAxiom2 G
  | accrete {G} (old : SatisfiesConstructiveAxiom2 G) (v w u : Fin n)
      (distinct : ThreeDistinct v w u) (puc : FinitePUC G v w u)
      (fresh : ¬ G.edges (u, v))
      (noNewLong : ∀ c, FinSimpleCycle (insertFiniteChord G (u, v) (creationHeight G u)) c →
        (u, v) ∈ cycleEdges c → 4 ≤ c.length → False) :
      SatisfiesConstructiveAxiom2 (insertFiniteChord G (u, v) (creationHeight G u))

abbrev FinMediatedPath (G : FinTimestampedGraph n) := IsMediatedPath G.toRel
abbrev FinMediated (G : FinTimestampedGraph n) := Mediated G.toRel
abbrev SatisfiesAxiom3 (G : FinTimestampedGraph n) := AcyclicEffectiveCausality G.toRel

-- Enumerate distinct vertex lists up to a finite length bound.
def vertexLists (n : Nat) : Nat → List (List (Fin n))
  | 0 => [[]]
  | bound + 1 => [] :: (List.finRange n).flatMap (fun v =>
      ((vertexLists n bound).filter (fun rest => decide (v ∉ rest))).map (v :: ·))

-- Completeness of bounded vertex lists.
/-- Each distinct vertex list occurs in the enumeration at every bound at least its length. -/
theorem mem_vertexLists {bound : Nat} {path : List (Fin n)} (len : path.length ≤ bound)
    (distinct : path.Nodup) :
    path ∈ vertexLists n bound := by
  induction bound generalizing path with
  | zero =>
    have empty := List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero len)
    simp [empty, vertexLists]
  | succ bound ih =>
    cases path with
    | nil => simp [vertexLists]
    | cons v rest =>
      obtain ⟨fresh, tailDistinct⟩ := List.nodup_cons.mp distinct
      exact List.mem_cons_of_mem _ (List.mem_flatMap.mpr ⟨v, List.mem_finRange v,
        List.mem_map.mpr ⟨rest, List.mem_filter.mpr
          ⟨ih (by simpa using len) tailDistinct, decide_eq_true fresh⟩, rfl⟩⟩)

/-- Every simple cycle is among the vertex lists of length at most the support size. -/
theorem certify_cycles {G : FinTimestampedGraph n} {P : List (Fin n) → Prop}
    [DecidablePred P]
    (check : (vertexLists n n).all (fun c => decide (FinSimpleCycle G c → P c)) = true) :
    ∀ c, FinSimpleCycle G c → P c :=
  fun c simple => of_decide_eq_true
    (List.all_eq_true.mp check c (mem_vertexLists (nodup_fin_length simple.2.1) simple.2.1)) simple

instance (G : FinTimestampedGraph n) (a b : Fin n) (p : List (Edge (Fin n))) :
    Decidable (FinMediatedPath G a b p) := by
  unfold FinMediatedPath IsMediatedPath IsEdgePathMonotone
  change Decidable (2 ≤ p.length ∧ DirectedEdgePath G.edges a b p ∧
    p.Pairwise (fun e next => G.height e < G.height next) ∧ IsSimple a p)
  infer_instance

/-- Enumerate simple directed witnesses by their bounded lists of destinations. -/
def decideSimplePaths {E : Edge (Fin n) → Prop} (a b : Fin n) (P : List (Edge (Fin n)) → Prop)
    [DecidablePred P] (directed : ∀ p, P p → DirectedEdgePath E a b p)
    (simple : ∀ p, P p → IsSimple a p) : Decidable (∃ path, P path) :=
  decidable_of_iff
    (∃ destinations ∈ vertexLists n (n - 1), P (edgesFrom a destinations))
    ⟨fun ⟨ds, _, witness⟩ => ⟨edgesFrom a ds, witness⟩, fun ⟨path, witness⟩ => by
      have distinct := simple path witness
      have bound := nodup_fin_length (xs := a :: path.map Prod.snd) distinct
      have short : (path.map Prod.snd).length ≤ n - 1 := by
        simp only [List.length_cons] at bound
        omega
      exact ⟨path.map Prod.snd, mem_vertexLists short (List.nodup_cons.mp distinct).2,
        (directed path witness).edgesFrom_rebuild.symm ▸ witness⟩⟩

instance (G : FinTimestampedGraph n) (a b : Fin n) : Decidable (FinMediated G a b) :=
  decideSimplePaths a b (FinMediatedPath G a b) (fun _ witness => witness.2.1)
    (fun _ witness => witness.2.2.2)

-- The constructive long-cycle invariant.
/-- The base excludes all multivertex cycles. At a step, a long cycle would
either use the newly inserted chord or already be a long cycle in the previous graph. -/
theorem accretion_no_long_cycle {G : FinTimestampedGraph n} (built : SatisfiesConstructiveAxiom2 G) :
    ∀ c, FinSimpleCycle G c → 4 ≤ c.length → False := by
  induction built with
  | base noCycle _ =>
    exact fun c active length => noCycle c active (Nat.le_trans (by decide) length)
  | @accrete G old v w u distinct puc fresh noNewLong ih =>
    intro c active length
    by_cases throughChord : (u, v) ∈ cycleEdges c
    · exact noNewLong c active throughChord length
    · apply ih c ⟨active.1, active.2.1, ?_⟩ length
      intro e member
      have different : e ≠ (u, v) := fun eq => throughChord (eq ▸ member)
      have present := active.2.2 e member
      simpa [TimestampedGraph.edges, insertFiniteChord, Ch01.addRecordedEdge, updateAt, different] using present

-- Uniform-height snapshots have no mediated arrows.
/-- A path with two or more edges cannot start with a strict comparison of equal heights. -/
theorem uniform_no_mediated {G : FinTimestampedGraph n} {height : Nat}
    (uniform : ∀ a b, G.edges (a, b) → G.height (a, b) = height) :
    ∀ a b, ¬ FinMediated G a b := by
  rintro a b ⟨path, length, directed, monotone, _⟩
  rcases path with _ | ⟨first, _ | ⟨second, rest⟩⟩
  · simp at length
  · simp at length
  · have compare := (List.pairwise_cons.mp monotone).1 second (by simp)
    change G.height (first.1, first.2) < G.height (second.1, second.2) at compare
    rw [uniform first.1 first.2 directed.1, uniform second.1 second.2 directed.2.2.1] at compare
    exact Nat.lt_irrefl _ compare

theorem axiom3_of_empty {G : FinTimestampedGraph n} (empty : ∀ a b, ¬ FinMediated G a b) :
    SatisfiesAxiom3 G := by
  intro a loop
  obtain ⟨z, arrow⟩ := Reachable.first loop
  exact empty a z arrow

-- A single nonreflexive arrow is acyclic.
/-- The one-edge case cannot be diagonal and a second edge cannot follow the first. -/
theorem axiom3_of_single_arrow {G : FinTimestampedGraph n} {source target : Fin n}
    (distinct : source ≠ target)
    (only : ∀ a b, FinMediated G a b → a = source ∧ b = target) : SatisfiesAxiom3 G := by
  intro a loop
  cases loop with
  | single step =>
    obtain ⟨start, finish⟩ := only _ _ step
    exact distinct (start.symm.trans finish)
  | tail initial last =>
    obtain ⟨_, finish⟩ := only _ _ last
    obtain ⟨z, first⟩ := initial.first
    obtain ⟨start, _⟩ := only _ z first
    exact distinct (start.symm.trans finish)

end QBD.Ch02
