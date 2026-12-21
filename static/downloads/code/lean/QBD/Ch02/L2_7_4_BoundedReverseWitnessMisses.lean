module

public import QBD.Ch02.Defs
public import Init.Data.Rat
public import Init.Grind.Ordered.Rat

@[expose] public section

namespace QBD.Ch02

/-- The cutoff used in the bounded reverse search. -/
def reverseWitnessCutoff (N : Nat) : Nat := Nat.log2 N + 3

def reverseWitnessMissBound (N : Nat) (p : Rat) : Rat :=
  18 * (N : Rat) * (2 * p) ^ reverseWitnessCutoff N / (1 - 2 * p)

/-- A finite sum over indices from zero to `terms - 1`. -/
def rationalPrefixSum (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | terms + 1 => rationalPrefixSum f terms + f terms

variable {N : Nat}

/-- Checkable hypotheses on a degree-three undirected support. -/
structure DegreeThreeSupport (neighbors : Fin N → List (Fin N)) : Prop where
  distinct : ∀ v, (neighbors v).Nodup
  degree : ∀ v, (neighbors v).length ≤ 3
  symmetric : ∀ {u v}, v ∈ neighbors u → u ∈ neighbors v

/-- After the first edge, exclude the immediately preceding vertex. -/
def reverseExtensions (neighbors : Fin N → List (Fin N)) (previous current : Fin N) :
    Nat → List (List (Fin N))
  | 0 => [[]]
  | length + 1 => ((neighbors current).erase previous).flatMap fun next =>
      (reverseExtensions neighbors current next length).map (next :: ·)

def reverseRouteCatalog (neighbors : Fin N → List (Fin N)) (root : Fin N) :
    Nat → List (List (Fin N))
  | 0 => [[]]
  | length + 1 => (neighbors root).flatMap fun next =>
      (reverseExtensions neighbors root next length).map (next :: ·)

/-- A site starts with an ordered pair of distinct neighbors of a middle vertex. -/
def candidateSiteCatalog (neighbors : Fin N → List (Fin N)) : List (Fin N × Fin N × Fin N) :=
  (List.finRange N).flatMap fun middle => (neighbors middle).flatMap fun v =>
    ((neighbors middle).erase v).map fun u => (v, middle, u)

private theorem flatMap_length_bound {α β : Type} (xs : List α) (branch : α → List β) (width : Nat)
    (bounded : ∀ x ∈ xs, (branch x).length ≤ width) :
    (xs.flatMap branch).length ≤ xs.length * width := by
  induction xs with
  | nil => simp
  | cons x rest ih =>
    have current := bounded x (by simp)
    have remaining := ih (fun y member => bounded y (List.mem_cons_of_mem _ member))
    simp only [List.flatMap_cons, List.length_append, List.length_cons, Nat.succ_mul]
    omega

private theorem DegreeThreeSupport.erase_length {neighbors : Fin N → List (Fin N)}
    (support : DegreeThreeSupport neighbors) {v previous : Fin N} (present : previous ∈ neighbors v) :
    ((neighbors v).erase previous).length ≤ 2 := by
  rw [List.length_erase_of_mem present]
  have degree := support.degree v
  omega

private theorem reverse_extension_count {neighbors : Fin N → List (Fin N)}
    (support : DegreeThreeSupport neighbors) (length : Nat) {previous current : Fin N}
    (edge : previous ∈ neighbors current) :
      (reverseExtensions neighbors previous current length).length ≤ 2 ^ length := by
  induction length generalizing previous current with
  | zero => simp [reverseExtensions]
  | succ length ih =>
    have branches := flatMap_length_bound ((neighbors current).erase previous)
      (fun next => (reverseExtensions neighbors current next length).map (next :: ·)) (2 ^ length)
      (fun next member => by
        rw [List.length_map]
        exact ih (support.symmetric (List.mem_of_mem_erase member)))
    exact Nat.le_trans branches (by
      rw [Nat.pow_succ']
      exact Nat.mul_le_mul_right _ (support.erase_length edge))

/-- Degree three bounds the first step by three, each extension by two, and sites by `6N`. -/
theorem degree_three_catalog_bounds {neighbors : Fin N → List (Fin N)}
    (support : DegreeThreeSupport neighbors) :
    (candidateSiteCatalog neighbors).length ≤ 6 * N ∧
    ∀ root length, (reverseRouteCatalog neighbors root (length + 1)).length ≤ 3 * 2 ^ length := by
  constructor
  · have budget := flatMap_length_bound (List.finRange N) (fun middle =>
      (neighbors middle).flatMap fun v => ((neighbors middle).erase v).map fun u => (v, middle, u)) 6
      (fun middle _ => by
        apply Nat.le_trans (flatMap_length_bound (neighbors middle) _ 2 ?_)
        · exact Nat.mul_le_mul_right _ (support.degree middle)
        · intro v member
          simpa using support.erase_length member)
    simpa [candidateSiteCatalog, Nat.mul_comm] using budget
  · intro root length
    apply Nat.le_trans (flatMap_length_bound (neighbors root) _ (2 ^ length) ?_)
    · exact Nat.mul_le_mul_right _ (support.degree root)
    · intro next member
      rw [List.length_map]
      exact reverse_extension_count support length (support.symmetric member)

private theorem reverse_extension_complete {neighbors : Fin N → List (Fin N)}
    (support : DegreeThreeSupport neighbors) {E : Edge (Fin N) → Prop}
    (covered : ∀ a b, E (a, b) → b ∈ neighbors a) {previous current finish : Fin N} {ds : List (Fin N)}
    (walk : DirectedEdgePath E current finish (edgesFrom current ds))
    (distinct : (previous :: current :: ds).Nodup) :
    ds ∈ reverseExtensions neighbors previous current ds.length := by
  induction ds generalizing previous current with
  | nil => simp [reverseExtensions]
  | cons next rest ih =>
    have different : next ≠ previous := fun eq => (List.nodup_cons.mp distinct).1 (by simp [← eq])
    have choice := (support.distinct current).mem_erase_iff.mpr ⟨different, covered _ _ walk.1⟩
    exact List.mem_flatMap.mpr ⟨next, choice,
      List.mem_map.mpr ⟨rest, ih walk.2.2 (List.nodup_cons.mp distinct).2, rfl⟩⟩

/-- Every directed simple path on the support is represented in the route catalog. -/
theorem simple_route_in_catalog {neighbors : Fin N → List (Fin N)}
    (support : DegreeThreeSupport neighbors) {E : Edge (Fin N) → Prop}
    (covered : ∀ a b, E (a, b) → b ∈ neighbors a) {a b : Fin N} {path : List (Edge (Fin N))}
    (walk : DirectedEdgePath E a b path) (simple : IsSimple a path) :
    path.map Prod.snd ∈ reverseRouteCatalog neighbors a path.length := by
  have rebuilt := walk.edgesFrom_rebuild
  have directed : DirectedEdgePath E a b (edgesFrom a (path.map Prod.snd)) := rebuilt.symm ▸ walk
  have length : (path.map Prod.snd).length = path.length := List.length_map Prod.snd
  rw [← length]
  unfold IsSimple at simple
  generalize path.map Prod.snd = ds at directed simple ⊢
  cases ds with
  | nil => simp [reverseRouteCatalog]
  | cons next rest =>
    exact List.mem_flatMap.mpr ⟨next, covered _ _ directed.1,
      List.mem_map.mpr ⟨rest, reverse_extension_complete support covered directed.2.2 simple, rfl⟩⟩

/-- The site catalog contains each simple two-path in the directed support. -/
theorem candidate_in_site_catalog {neighbors : Fin N → List (Fin N)}
    (support : DegreeThreeSupport neighbors) {G : DiGraph (Fin N)}
    (covered : ∀ a b, G.Adj a b → b ∈ neighbors a) {v w u : Fin N} (path : G.TwoPath v w u) :
    (v, w, u) ∈ candidateSiteCatalog neighbors := by
  obtain ⟨_, _, different, first, second⟩ := path
  refine List.mem_flatMap.mpr ⟨w, List.mem_finRange _, List.mem_flatMap.mpr ⟨v, ?_, ?_⟩⟩
  · exact support.symmetric (covered _ _ first)
  · exact List.mem_map.mpr ⟨u, (support.distinct w).mem_erase_iff.mpr
      ⟨different.symm, covered _ _ second⟩, rfl⟩

/-- A conditional comparison bound compounds along an exposed prefix. -/
theorem comparison_prefix_probability (mass : Nat → Rat) (p : Rat) (pNonneg : 0 ≤ p)
    (initial : mass 0 ≤ 1) (conditional : ∀ j, mass (j + 1) ≤ p * mass j) (k : Nat) :
    mass k ≤ p ^ k := by
  induction k with
  | zero => simpa using initial
  | succ k ih =>
    rw [Rat.pow_succ, Rat.mul_comm]
    exact Rat.le_trans (conditional k) (Rat.mul_le_mul_of_nonneg_left ih pNonneg)

theorem rational_sum_mono {f g : Nat → Rat} {terms : Nat}
    (bound : ∀ j, j < terms → f j ≤ g j) : rationalPrefixSum f terms ≤ rationalPrefixSum g terms := by
  induction terms with
  | zero => exact Rat.le_refl
  | succ terms ih =>
    have initial := ih (fun j h => bound j (Nat.lt_trans h (Nat.lt_succ_self _)))
    have last := bound terms (Nat.lt_succ_self _)
    change rationalPrefixSum f terms + f terms ≤ rationalPrefixSum g terms + g terms
    grind

theorem rational_sum_mul (c : Rat) (f : Nat → Rat) (terms : Nat) :
    rationalPrefixSum (fun j => c * f j) terms = c * rationalPrefixSum f terms := by
  induction terms with
  | zero => simp [rationalPrefixSum]
  | succ _ ih => simp only [rationalPrefixSum, ih, Rat.mul_add]

private theorem rational_sum_const (c : Rat) (terms : Nat) :
    rationalPrefixSum (fun _ => c) terms = (terms : Rat) * c := by
  induction terms with
  | zero => simp [rationalPrefixSum]
  | succ terms ih =>
    change rationalPrefixSum (fun _ => c) terms + c = ((terms + 1 : Nat) : Rat) * c
    rw [ih, Rat.natCast_add]
    grind

private theorem geometric_sum_identity (q : Rat) (start terms : Nat) :
    (1 - q) * rationalPrefixSum (fun j => q ^ (start + j)) terms + q ^ (start + terms) = q ^ start := by
  induction terms with
  | zero => simp [rationalPrefixSum, Rat.zero_add]
  | succ terms ih =>
    rw [rationalPrefixSum, ← Nat.add_assoc, Rat.pow_succ, Rat.mul_add]
    grind

/-- The finite geometric sum is bounded by the stated tail with no limit argument. -/
theorem finite_geometric_tail (q : Rat) (nonnegative : 0 ≤ q) (belowOne : q < 1) (start terms : Nat) :
    rationalPrefixSum (fun j => q ^ (start + j)) terms ≤ q ^ start / (1 - q) := by
  have positive : 0 < 1 - q := by grind
  have nonzero : 1 - q ≠ 0 := by grind
  have tail := geometric_sum_identity q start terms
  have residual := Rat.pow_nonneg (n := start + terms) nonnegative
  apply Rat.le_of_mul_le_mul_right (c := 1 - q) _ positive
  rw [Rat.div_mul_cancel nonzero, Rat.mul_comm _ (1 - q)]
  grind

theorem list_mass_le (weights : List Rat) (bound : Rat)
    (each : ∀ w ∈ weights, w ≤ bound) : weights.sum ≤ (weights.length : Rat) * bound := by
  induction weights with
  | nil => simp
  | cons w rest ih =>
    have current := each w (by simp)
    have remaining := ih (fun x hx => each x (List.mem_cons_of_mem _ hx))
    simp only [List.sum_cons, List.length_cons, Rat.natCast_add]
    grind

private theorem rat_mul_pow (a b : Rat) (k : Nat) : (a * b) ^ k = a ^ k * b ^ k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Rat.pow_succ, Rat.pow_succ a, Rat.pow_succ b, ih]
    grind

/-- §2.7.4. A finite union estimate using the site count, path counts, and conditional prefix bounds.
    Each list holds the reverse-witness probabilities at one site and one length above the cutoff. -/
theorem bounded_reverse_witness_misses (N sites terms : Nat) (p miss : Rat)
    (pPositive : 0 < p) (pSmall : p < 1 / 4)
    (weights : Nat → Nat → List Rat) (siteCount : sites ≤ 6 * N)
    (pathCount : ∀ s j, s < sites → j < terms →
      (weights s j).length ≤ 3 * 2 ^ (reverseWitnessCutoff N + j))
    (pathProb : ∀ s j, s < sites → j < terms →
      ∀ w ∈ weights s j, w ≤ p ^ (reverseWitnessCutoff N + j))
    (unionBound : miss ≤ rationalPrefixSum
      (fun s => rationalPrefixSum (fun j => (weights s j).sum) terms) sites) :
    miss ≤ reverseWitnessMissBound N p := by
  let q : Rat := 2 * p
  let K := reverseWitnessCutoff N
  let tail := q ^ K / (1 - q)
  have pNonneg : 0 ≤ p := Rat.le_of_lt pPositive
  have qNonneg : 0 ≤ q := by dsimp [q]; grind
  have qLt : q < 1 := by dsimp [q]; grind
  have tailNonneg : 0 ≤ tail := by
    have finite := finite_geometric_tail q qNonneg qLt K 0
    exact finite
  have perLength (s j : Nat) (hs : s < sites) (hj : j < terms) :
      (weights s j).sum ≤ 3 * q ^ (K + j) := by
    calc
      _ ≤ ((weights s j).length : Rat) * p ^ (K + j) := list_mass_le _ _ (pathProb s j hs hj)
      _ ≤ ((3 * 2 ^ (K + j) : Nat) : Rat) * p ^ (K + j) :=
        Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.mpr (pathCount s j hs hj))
          (Rat.pow_nonneg pNonneg)
      _ = 3 * q ^ (K + j) := by
        rw [Rat.natCast_mul, Rat.natCast_pow, rat_mul_pow]
        exact Rat.mul_assoc ..
  have perSite (s : Nat) (hs : s < sites) :
      rationalPrefixSum (fun j => (weights s j).sum) terms ≤ 3 * tail := by
    apply Rat.le_trans (rational_sum_mono (perLength s · hs ·))
    rw [rational_sum_mul]
    exact Rat.mul_le_mul_of_nonneg_left (finite_geometric_tail q qNonneg qLt K terms) (by decide)
  calc
    miss ≤ rationalPrefixSum (fun s => rationalPrefixSum (fun j => (weights s j).sum) terms) sites := unionBound
    _ ≤ rationalPrefixSum (fun _ => 3 * tail) sites := rational_sum_mono perSite
    _ = (sites : Rat) * (3 * tail) := rational_sum_const _ _
    _ ≤ ((6 * N : Nat) : Rat) * (3 * tail) :=
      Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.mpr siteCount)
        (Rat.mul_nonneg (by decide) tailNonneg)
    _ = reverseWitnessMissBound N p := by
      unfold reverseWitnessMissBound tail K q
      rw [Rat.natCast_mul, Rat.div_def, Rat.div_def]
      grind

/-- The degree-three catalogs and conditional prefix controls supply the one-tick estimate. -/
theorem bounded_reverse_witness_misses_from_catalogs {neighbors : Fin N → List (Fin N)}
    (support : DegreeThreeSupport neighbors) (sites terms : Nat) (p miss : Rat)
    (pPositive : 0 < p) (pSmall : p < 1 / 4) (rootOf : Nat → Fin N)
    (weights : Nat → Nat → List Rat) (siteCover : sites ≤ (candidateSiteCatalog neighbors).length)
    (pathCover : ∀ s j, s < sites → j < terms → (weights s j).length ≤
      (reverseRouteCatalog neighbors (rootOf s) (reverseWitnessCutoff N + j + 1)).length)
    (conditional : ∀ s j, s < sites → j < terms → ∀ w ∈ weights s j,
      ∃ prefixMass : Nat → Rat, prefixMass 0 ≤ 1 ∧
        (∀ k, prefixMass (k + 1) ≤ p * prefixMass k) ∧
        w ≤ prefixMass (reverseWitnessCutoff N + j))
    (unionBound : miss ≤ rationalPrefixSum
      (fun s => rationalPrefixSum (fun j => (weights s j).sum) terms) sites) :
    miss ≤ reverseWitnessMissBound N p := by
  obtain ⟨siteCount, paths⟩ := degree_three_catalog_bounds support
  refine bounded_reverse_witness_misses N sites terms p miss pPositive pSmall weights
    (Nat.le_trans siteCover siteCount) (fun s j hs hj => Nat.le_trans (pathCover s j hs hj) (paths _ _))
    ?_ unionBound
  intro s j hs hj w member
  obtain ⟨prefixMass, initial, comparison, weightBound⟩ := conditional s j hs hj w member
  exact Rat.le_trans weightBound
    (comparison_prefix_probability prefixMass p (Rat.le_of_lt pPositive) initial comparison _)

/-- Apply the one-tick bound under uniform conditional control across a finite horizon. -/
theorem reverse_witness_misses_over_ticks (N ticks : Nat) (p miss : Rat) (tickMass : Nat → Rat)
    (perTick : ∀ t, t < ticks → tickMass t ≤ reverseWitnessMissBound N p)
    (unionBound : miss ≤ rationalPrefixSum tickMass ticks) :
    miss ≤ (ticks : Rat) * reverseWitnessMissBound N p := by
  apply Rat.le_trans unionBound
  rw [← rational_sum_const]
  exact rational_sum_mono perTick

end QBD.Ch02

#print axioms QBD.Ch02.comparison_prefix_probability
#print axioms QBD.Ch02.degree_three_catalog_bounds
#print axioms QBD.Ch02.bounded_reverse_witness_misses
#print axioms QBD.Ch02.bounded_reverse_witness_misses_from_catalogs
#print axioms QBD.Ch02.reverse_witness_misses_over_ticks
