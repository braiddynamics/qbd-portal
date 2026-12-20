module

public import QBD.Ch02.L2_6_5_FailureOfAsymmetry

@[expose] public section

namespace QBD.Ch02

universe u

/-- A rooted ball uses distance in the undirected support of the snapshot. -/
def InRootedBall {V : Type u} (G : RelTimestampedGraph V) (root : V) (r : Nat) (x : V) : Prop :=
  ∃ path, DirectedEdgePath (fun e => G.edges e ∨ G.edges e.swap) root x path ∧ path.length ≤ r

/-- Equality of rooted vertex sets and induced directed edges and active heights. -/
def SameRootedBall {V : Type u} (G H : RelTimestampedGraph V) (root : V) (r : Nat) : Prop :=
  (∀ x, InRootedBall G root r x ↔ InRootedBall H root r x) ∧
  ∀ a b, InRootedBall G root r a → InRootedBall G root r b →
    (G.edges (a, b) ↔ H.edges (a, b)) ∧ (G.edges (a, b) → G.height (a, b) = H.height (a, b))

private abbrev Ring (r : Nat) := Fin (2 * (r + 2))

private def ringVertex (r i : Nat) : Ring r := wrapVertex _ (by omega) i

private def closedRing (r : Nat) : RelTimestampedGraph (Ring r) :=
  ⟨fun e => e.2 = ringVertex r (e.1.val + 1), fun e => e.1.val % (r + 2)⟩

private def openRing (r : Nat) : RelTimestampedGraph (Ring r) :=
  ⟨fun e => (closedRing r).edges e ∧ e.1.val ≠ r + 1, (closedRing r).height⟩

private def ringDistance {r : Nat} (v : Ring r) : Nat := min v.val (2 * (r + 2) - v.val)

private def openRank {r : Nat} (v : Ring r) : Nat :=
  if v.val < r + 2 then v.val + r + 2 else v.val - (r + 2)

private theorem ring_successor {r : Nat} {a b : Ring r} (edge : (closedRing r).edges (a, b)) :
    b.val = a.val + 1 ∨ (a.val + 1 = 2 * (r + 2) ∧ b.val = 0) := by
  have bValue : b.val = (a.val + 1) % (2 * (r + 2)) := congrArg Fin.val edge
  have within := a.isLt
  by_cases last : a.val + 1 = 2 * (r + 2)
  · exact Or.inr ⟨last, by simpa [last] using bValue⟩
  · exact Or.inl (bValue.trans (Nat.mod_eq_of_lt (by omega)))

private theorem ring_distance_step {r : Nat} {a b : Ring r} (edge : (closedRing r).edges (a, b)) :
    ringDistance b ≤ ringDistance a + 1 ∧ ringDistance a ≤ ringDistance b + 1 := by
  rcases ring_successor edge with next | ⟨last, zero⟩ <;>
    simp only [ringDistance, Nat.min_def] <;> split <;> split <;> omega

private theorem ring_distance_walk {r : Nat} {a b : Ring r} {path : List (Edge (Ring r))}
    (walk : DirectedEdgePath (fun e => (closedRing r).edges e ∨ (closedRing r).edges e.swap) a b path) :
    ringDistance b ≤ ringDistance a + path.length := by
  induction path generalizing a with
  | nil =>
    have equal : a = b := walk
    simp [equal]
  | cons e rest ih =>
    have next : ringDistance e.2 ≤ ringDistance a + 1 := by
      rw [← walk.2.1]
      exact walk.1.elim (fun edge => (ring_distance_step edge).1) (fun edge => (ring_distance_step edge).2)
    have tail := ih walk.2.2
    simp only [List.length_cons]
    omega

private theorem open_walk {r : Nat} {a b : Ring r} {path : List (Edge (Ring r))}
    (walk : DirectedEdgePath (fun e => (closedRing r).edges e ∨ (closedRing r).edges e.swap) a b path)
    (budget : ringDistance a + path.length ≤ r) :
    DirectedEdgePath (fun e => (openRing r).edges e ∨ (openRing r).edges e.swap) a b path := by
  induction path generalizing a with
  | nil => exact walk
  | cons e rest ih =>
    have far (x : Ring r) (value : x.val = r + 1) : ringDistance x = r + 1 := by
      simp only [ringDistance, Nat.min_def, value]
      split <;> omega
    obtain ⟨edge, source, tail⟩ := walk
    have step : ringDistance e.2 ≤ ringDistance a + 1 := by
      rw [← source]
      exact edge.elim (fun edge => (ring_distance_step edge).1) (fun edge => (ring_distance_step edge).2)
    have smaller : ringDistance e.2 + rest.length ≤ r := by
      simp only [List.length_cons] at budget
      omega
    refine ⟨?_, source, ih tail smaller⟩
    rcases edge with forward | reverse
    · exact Or.inl ⟨forward, fun equal => by
        have distance := far e.1 equal
        rw [source] at distance
        omega⟩
    · exact Or.inr ⟨reverse, fun equal => by have distance := far e.2 equal; omega⟩

private theorem same_ring_balls (r : Nat) : SameRootedBall (closedRing r) (openRing r) (ringVertex r 0) r := by
  have rootDistance : ringDistance (ringVertex r 0) = 0 := by simp [ringDistance, ringVertex, wrapVertex]
  constructor
  · intro x
    constructor
    · rintro ⟨p, walk, length⟩
      exact ⟨p, open_walk walk (by simpa [rootDistance] using length), length⟩
    · rintro ⟨p, walk, length⟩
      have liftWalk (a b : Ring r) {edges : List (Edge (Ring r))}
          (w : DirectedEdgePath (fun e => (openRing r).edges e ∨ (openRing r).edges e.swap) a b edges) :
          DirectedEdgePath (fun e => (closedRing r).edges e ∨ (closedRing r).edges e.swap) a b edges := by
        induction edges generalizing a with
        | nil => exact w
        | cons _ _ ih => exact ⟨w.1.imp And.left And.left, w.2.1, ih _ w.2.2⟩
      exact ⟨p, liftWalk _ _ walk, length⟩
  · intro a b aBall _
    obtain ⟨p, walk, length⟩ := aBall
    have close := ring_distance_walk walk
    have inside : ringDistance a ≤ r := by omega
    have notRemoved : a.val ≠ r + 1 := by
      intro equal
      simp only [ringDistance, equal, Nat.min_def] at inside
      split at inside <;> omega
    exact ⟨⟨fun edge => ⟨edge, notRemoved⟩, And.left⟩, fun _ => rfl⟩

private theorem open_rank_step {r : Nat} {a b : Ring r} (edge : (openRing r).edges (a, b)) :
    openRank b = openRank a + 1 := by
  obtain ⟨present, cut⟩ := edge
  change a.val ≠ r + 1 at cut
  have aBound := a.isLt
  have bBound := b.isLt
  rcases ring_successor present with next | ⟨last, zero⟩ <;>
    simp only [openRank] <;> split <;> split <;> omega

private theorem open_rank_walk {r : Nat} {a b : Ring r} {path : List (Edge (Ring r))}
    (walk : DirectedEdgePath (openRing r).edges a b path) : openRank b = openRank a + path.length := by
  induction path generalizing a with
  | nil =>
    have equal : a = b := walk
    simp [equal]
  | cons e rest ih =>
    have step := open_rank_step walk.1
    rw [walk.2.1] at step
    have tail := ih walk.2.2
    simp only [List.length_cons]
    omega

private theorem open_ring_acyclic (r : Nat) : AcyclicEffectiveCausality (openRing r) := by
  have rises : StrictCausalMonotonicity (Mediated (openRing r)) openRank := by
    rintro a b ⟨p, length, directed, _, _⟩
    have distance := open_rank_walk directed
    omega
  exact rises.dag

private theorem closed_ring_arc (r start : Nat) (half : start = 0 ∨ start = r + 2) :
    Mediated (closedRing r) (ringVertex r start) (ringVertex r (start + (r + 2))) := by
  let p := perimeterArc (2 * (r + 2)) (by omega) start (r + 2)
  refine ⟨p, by simp [p, perimeterArc], ?_, ?_, ?_⟩
  · have directed := perimeter_arc_directed (L := 2 * (r + 2)) (by omega) start (r + 2)
    have transport {a b : Ring r} {path : List (Edge (Ring r))}
        (walk : DirectedEdgePath (timestampedPerimeter (2 * (r + 2)) (by omega)).edges a b path) :
        DirectedEdgePath (closedRing r).edges a b path := by
      induction path generalizing a with
      | nil => exact walk
      | cons e rest ih =>
        exact ⟨(perimeter_edge (by omega) e.1 e.2).mp walk.1, walk.2.1, ih walk.2.2⟩
    exact transport directed
  · unfold IsEdgePathMonotone
    apply List.pairwise_map.mpr
    apply (List.pairwise_lt_range' (s := start) (n := r + 2)).imp_of_mem
    intro i j hi hj order
    obtain ⟨iLo, _⟩ := List.mem_range'_1.mp hi
    obtain ⟨_, jHi⟩ := List.mem_range'_1.mp hj
    change (i % (2 * (r + 2))) % (r + 2) < (j % (2 * (r + 2))) % (r + 2)
    rw [Nat.mod_eq_of_lt (by omega : i < 2 * (r + 2)), Nat.mod_eq_of_lt (by omega : j < 2 * (r + 2))]
    rcases half with zero | midpoint
    · rwa [Nat.mod_eq_of_lt (by omega : i < r + 2), Nat.mod_eq_of_lt (by omega : j < r + 2)]
    · rw [Nat.mod_eq_sub_mod (by omega : r + 2 ≤ i), Nat.mod_eq_sub_mod (by omega : r + 2 ≤ j)]
      rw [Nat.mod_eq_of_lt (by omega : i - (r + 2) < r + 2),
        Nat.mod_eq_of_lt (by omega : j - (r + 2) < r + 2)]
      omega
  · exact perimeter_arc_simple (by omega) (by omega) (by omega)

/-- §2.7.3. Deleting a single perimeter edge outside the observed ball changes Axiom 3. -/
theorem finite_radius_indistinguishability (r : Nat) (_positive : 1 ≤ r) :
    ∃ (closed opened : RelTimestampedGraph (Fin (2 * r + 4))) (root : Fin (2 * r + 4)),
      SameRootedBall closed opened root r ∧ AcyclicEffectiveCausality opened ∧
      Reachable (Mediated closed) root root := by
  have first := closed_ring_arc r 0 (Or.inl rfl)
  rw [Nat.zero_add] at first
  have second := closed_ring_arc r (r + 2) (Or.inr rfl)
  have closes : ringVertex r (r + 2 + (r + 2)) = ringVertex r 0 := by
    apply Fin.ext
    have length : r + 2 + (r + 2) = 2 * (r + 2) := by omega
    simp [ringVertex, wrapVertex, length]
  have loop : Reachable (Mediated (closedRing r)) (ringVertex r 0) (ringVertex r 0) :=
    .tail (.single first) (closes ▸ second)
  have size : 2 * r + 4 = 2 * (r + 2) := by omega
  rw [size]
  exact ⟨closedRing r, openRing r, ringVertex r 0, same_ring_balls r, open_ring_acyclic r, loop⟩

end QBD.Ch02

#print axioms QBD.Ch02.finite_radius_indistinguishability
