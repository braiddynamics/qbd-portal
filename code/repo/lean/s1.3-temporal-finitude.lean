-- Chapter 1, Task 1B: the finitary core of Temporal Finitude (§1.3).

universe u

-- Compress the indices of `Fin (n + 1)` after removing one index.
private def removeIndex {n : Nat} (hole x : Fin (n + 1)) (different : x ≠ hole) : Fin n :=
  if below : x.val < hole.val then ⟨x.val, Nat.lt_of_lt_of_le below (Nat.le_of_lt_succ hole.isLt)⟩
  else ⟨x.val - 1, by
    have ne : x.val ≠ hole.val := fun eq => different (Fin.ext eq)
    have bound := x.isLt
    omega⟩

-- Expand a compressed index, skipping the removed index.
private def insertIndex {n : Nat} (hole : Fin (n + 1)) (x : Fin n) : Fin (n + 1) :=
  if x.val < hole.val then ⟨x.val, by omega⟩ else ⟨x.val + 1, by omega⟩

-- The expanded index lies outside the hole.
/-- The retained index is below the hole or its successor is strictly above it. -/
private theorem insertIndex_ne {n : Nat} (hole : Fin (n + 1)) (x : Fin n) :
    insertIndex hole x ≠ hole := by
  intro eq
  have values := congrArg Fin.val eq
  unfold insertIndex at values
  split at values <;> simp only at values <;> omega

-- Expansion recovers every original index other than the hole.
/-- Compression subtracts one only above the deleted index, where expansion adds it back. -/
private theorem insert_removeIndex {n : Nat} (hole x : Fin (n + 1)) (different : x ≠ hole) :
    insertIndex hole (removeIndex hole x different) = x := by
  have ne : x.val ≠ hole.val := fun eq => different (Fin.ext eq)
  apply Fin.ext
  unfold removeIndex
  split <;> rename_i side
  · unfold insertIndex
    simp only [ite_eq_left side]
  · have notBelow : ¬ x.val - 1 < hole.val := by omega
    unfold insertIndex
    simp only [ite_eq_right notBelow]
    omega

-- Compression recovers the index used to expand outside the hole.
/-- Expanding and then deleting the skipped index leaves a compressed index unchanged. -/
private theorem remove_insertIndex {n : Nat} (hole : Fin (n + 1)) (x : Fin n) :
    removeIndex hole (insertIndex hole x) (insertIndex_ne hole x) = x := by
  apply Fin.ext
  by_cases below : x.val < hole.val
  · have expandedBelow : (insertIndex hole x).val < hole.val := by
      simpa only [insertIndex, ite_eq_left below] using below
    rw [removeIndex, dite_eq_left expandedBelow]
    simp only [insertIndex, ite_eq_left below]
  · have expandedNotBelow : ¬ (insertIndex hole x).val < hole.val := by
      simp only [insertIndex, ite_eq_right below]
      omega
    rw [removeIndex, dite_eq_right expandedNotBelow]
    change (insertIndex hole x).val - 1 = x.val
    simp only [insertIndex, ite_eq_right below]
    omega

-- Injecting into a finite index type cannot increase its cardinality.
/-- Delete the last source index and its image, then apply induction on the target size. -/
theorem injective_history_capacity {h M : Nat} (encode : Fin h → Fin M)
    (injective : ∀ ⦃i j⦄, encode i = encode j → i = j) : h ≤ M := by
  induction M generalizing h with
  | zero =>
    cases h with
    | zero => exact Nat.le_refl _
    | succ h => exact Fin.elim0 (encode ⟨0, Nat.zero_lt_succ h⟩)
  | succ M ih =>
    cases h with
    | zero => exact Nat.zero_le _
    | succ h =>
      let hole := encode (Fin.last h)
      have avoids (i : Fin h) : encode i.castSucc ≠ hole := by
        intro eq
        have same := congrArg Fin.val (injective eq)
        exact (Nat.ne_of_lt i.isLt) same
      let reduced (i : Fin h) := removeIndex hole (encode i.castSucc) (avoids i)
      have reducedInjective : ∀ ⦃i j⦄, reduced i = reduced j → i = j := by
        intro i j eq
        have expanded := congrArg (insertIndex hole) eq
        change insertIndex hole (removeIndex hole _ _) = insertIndex hole (removeIndex hole _ _) at expanded
        rw [insert_removeIndex, insert_removeIndex] at expanded
        have same := congrArg Fin.val (injective expanded)
        exact Fin.ext same
      exact Nat.succ_le_succ (ih reduced reducedInjective)

-- Pigeonhole collisions can be given in increasing observation order.
/-- If all distinct indices had distinct images, capacity would imply `m + 1 ≤ m`. -/
theorem finite_pigeonhole (m : Nat) (f : Fin (m + 1) → Fin m) :
    ∃ i j, i < j ∧ f i = f j := by
  classical
  by_cases collision : ∃ i j, i < j ∧ f i = f j
  · exact collision
  · have injective : ∀ ⦃i j⦄, f i = f j → i = j := by
      intro i j same
      rcases Nat.lt_trichotomy i.val j.val with before | equal | after
      · exact False.elim (collision ⟨i, j, before, same⟩)
      · exact Fin.ext equal
      · exact False.elim (collision ⟨j, i, after, same.symm⟩)
    exact False.elim ((Nat.not_succ_le_self m) (injective_history_capacity f injective))

-- Row-major indexing of a product of two finite index types.
private def productIndex {m n : Nat} (row : Fin m) (column : Fin n) : Fin (m * n) :=
  ⟨row.val * n + column.val, by
    have up := Nat.mul_le_mul_right n (Nat.succ_le_of_lt row.isLt)
    rw [Nat.succ_mul] at up
    omega⟩

-- Quotient and remainder recover both coordinates of a product index.
/-- The column is strictly less than the row width, so it cannot carry into the row. -/
private theorem productIndex_injective {m n : Nat} {a c : Fin m} {b d : Fin n}
    (equal : productIndex a b = productIndex c d) : a = c ∧ b = d := by
  have positive := Nat.lt_of_le_of_lt (Nat.zero_le _) b.isLt
  have values : a.val * n + b.val = c.val * n + d.val := congrArg Fin.val equal
  have columns := congrArg (· % n) values
  rw [Nat.mul_add_mod_self_right, Nat.mul_add_mod_self_right,
    Nat.mod_eq_of_lt b.isLt, Nat.mod_eq_of_lt d.isLt] at columns
  refine ⟨Fin.ext ?_, Fin.ext columns⟩
  have rows := congrArg (· / n) values
  rw [Nat.add_comm (a.val * n), Nat.add_comm (c.val * n),
    Nat.add_mul_div_right _ _ positive, Nat.add_mul_div_right _ _ positive,
    Nat.div_eq_of_lt b.isLt, Nat.div_eq_of_lt d.isLt, Nat.zero_add, Nat.zero_add] at rows
  exact rows

-- The ordered pairs of different vertices.
structure OffDiagonal (N : Nat) where
  source : Fin N
  target : Fin N
  different : target ≠ source

-- A loop-free directed adjacency stores one bit per off-diagonal ordered pair.
abbrev LoopFreeAdjacency (N : Nat) := OffDiagonal N → Bool

-- Reverse an off-diagonal ordered pair.
def OffDiagonal.reverse {N : Nat} (edge : OffDiagonal N) : OffDiagonal N :=
  ⟨edge.target, edge.source, Ne.symm edge.different⟩

-- The two endpoints determine an off-diagonal pair.
/-- Proofs of different endpoints identify the same edge once its endpoints agree. -/
private theorem offDiagonal_ext {N : Nat} {a b : OffDiagonal N}
    (source : a.source = b.source) (target : a.target = b.target) : a = b := by
  cases a
  cases b
  cases source
  cases target
  rfl

-- Index each source row by the targets remaining after removing its diagonal entry.
private def offDiagonalIndex : {N : Nat} → OffDiagonal N → Fin (N * (N - 1))
  | 0, edge => Fin.elim0 edge.source
  | _n + 1, edge => productIndex edge.source (removeIndex edge.source edge.target edge.different)

-- Recover the source and the target from an off-diagonal coordinate.
private def offDiagonalAt : {N : Nat} → Fin (N * (N - 1)) → OffDiagonal N
  | 0, i => Fin.elim0 i
  | n + 1, i =>
    have positive : 0 < n := by
      have bound := i.isLt
      change i.val < (n + 1) * n at bound
      by_cases zero : n = 0
      · simp [zero] at bound
      · omega
    let source : Fin (n + 1) := ⟨i.val / n, (Nat.div_lt_iff_lt_mul positive).2 i.isLt⟩
    let column : Fin n := ⟨i.val % n, Nat.mod_lt _ positive⟩
    ⟨source, insertIndex source column, insertIndex_ne source column⟩

-- Every ordered pair is recovered from its coordinate.
/-- Quotient and remainder recover the compressed position, then expansion skips the diagonal. -/
private theorem offDiagonal_at_index {N : Nat} (edge : OffDiagonal N) :
    offDiagonalAt (offDiagonalIndex edge) = edge := by
  cases N with
  | zero => exact Fin.elim0 edge.source
  | succ n =>
    obtain ⟨source, target, different⟩ := edge
    let column := removeIndex source target different
    have positive := Nat.lt_of_le_of_lt (Nat.zero_le _) column.isLt
    have row : (source.val * n + column.val) / n = source.val := by
      rw [Nat.add_comm, Nat.add_mul_div_right _ _ positive, Nat.div_eq_of_lt column.isLt, Nat.zero_add]
    have col : (source.val * n + column.val) % n = column.val := Nat.mul_add_mod_of_lt column.isLt
    have sameSource : (offDiagonalAt (offDiagonalIndex ⟨source, target, different⟩)).source = source :=
      Fin.ext row
    have sameColumn : (⟨(source.val * n + column.val) % n, Nat.mod_lt _ positive⟩ : Fin n) = column :=
      Fin.ext col
    have sameTarget : (offDiagonalAt (offDiagonalIndex ⟨source, target, different⟩)).target = target := by
      change insertIndex (offDiagonalAt (offDiagonalIndex ⟨source, target, different⟩)).source
        ⟨(source.val * n + column.val) % n, Nat.mod_lt _ positive⟩ = target
      rw [sameSource, sameColumn, insert_removeIndex]
    exact offDiagonal_ext sameSource sameTarget

-- Every coordinate is recovered from its ordered pair.
/-- Deleting the expanded target position recovers the remainder in the division algorithm. -/
private theorem offDiagonal_index_at {N : Nat} (i : Fin (N * (N - 1))) :
    offDiagonalIndex (offDiagonalAt i) = i := by
  cases N with
  | zero => exact Fin.elim0 i
  | succ n =>
    have positive : 0 < n := by
      have bound := i.isLt
      change i.val < (n + 1) * n at bound
      by_cases zero : n = 0
      · simp [zero] at bound
      · omega
    let source := (offDiagonalAt i).source
    let column : Fin n := ⟨i.val % n, Nat.mod_lt _ positive⟩
    change productIndex source (removeIndex source (insertIndex source column) (insertIndex_ne _ _)) = i
    rw [remove_insertIndex]
    apply Fin.ext
    change i.val / n * n + i.val % n = i.val
    rw [Nat.mul_comm, Nat.add_comm, Nat.mod_add_div]

-- Encode a finite Boolean vector by adding the last bit as the least significant digit.
private def bitVectorCode : (n : Nat) → (Fin n → Bool) → Fin (2 ^ n)
  | 0, _ => ⟨0, by decide⟩
  | n + 1, bits =>
    let earlier := bitVectorCode n (fun i => bits i.castSucc)
    let digit := (bits (Fin.last n)).toNat
    ⟨2 * earlier.val + digit, by
      have digitBound : digit < 2 := by
        dsimp [digit]
        cases bits (Fin.last n) <;> decide
      have prefixBound := earlier.isLt
      rw [Nat.pow_succ, Nat.mul_comm (2 ^ n)]
      omega⟩

-- Boolean vector codes distinguish all coordinates.
/-- Equality of codes gives equality of the final bit and of the two prefix codes. -/
private theorem bitVectorCode_injective (n : Nat) {a b : Fin n → Bool}
    (same : bitVectorCode n a = bitVectorCode n b) : a = b := by
  induction n with
  | zero => funext i; exact Fin.elim0 i
  | succ n ih =>
    have values := congrArg Fin.val same
    change 2 * (bitVectorCode n (fun i => a i.castSucc)).val + (a (Fin.last n)).toNat =
      2 * (bitVectorCode n (fun i => b i.castSucc)).val + (b (Fin.last n)).toNat at values
    have digitBound (digit : Bool) : digit.toNat < 2 := by cases digit <;> decide
    have aDigit := digitBound (a (Fin.last n))
    have bDigit := digitBound (b (Fin.last n))
    have digits : (a (Fin.last n)).toNat = (b (Fin.last n)).toNat := by omega
    have sameLast : a (Fin.last n) = b (Fin.last n) := by
      revert digits
      cases a (Fin.last n) <;> cases b (Fin.last n) <;> decide
    have sameEarlier : (bitVectorCode n (fun i => a i.castSucc)).val =
        (bitVectorCode n (fun i => b i.castSucc)).val := by omega
    have prefixes := ih (Fin.ext sameEarlier)
    funext i
    exact Fin.lastCases sameLast (fun j => congrFun prefixes j) i

-- More observations than possible adjacency vectors force recurrence.
/-- Encode the off-diagonal coordinates and apply finite pigeonhole counting to the codes. -/
theorem finite_state_recurrence (N : Nat)
    (observations : Fin (2 ^ (N * (N - 1)) + 1) → LoopFreeAdjacency N) :
    ∃ i j, i < j ∧ observations i = observations j := by
  obtain ⟨i, j, ordered, equal⟩ := finite_pigeonhole (2 ^ (N * (N - 1)))
    (fun t => bitVectorCode _ (fun e => observations t (offDiagonalAt e)))
  refine ⟨i, j, ordered, ?_⟩
  funext edge
  have bits := congrFun (bitVectorCode_injective _ equal) (offDiagonalIndex edge)
  simpa only [offDiagonal_at_index] using bits

-- The active ordered pairs of an adjacency, listed in coordinate order.
def activeEdges {N : Nat} (adjacency : LoopFreeAdjacency N) : List (OffDiagonal N) :=
  (List.ofFn (fun i : Fin (N * (N - 1)) => offDiagonalAt i)).filter adjacency

-- Count the active ordered pairs at a snapshot.
def edgeCount {N : Nat} (adjacency : LoopFreeAdjacency N) : Nat := (activeEdges adjacency).length

-- An active edge excludes the reversed edge at the same snapshot.
def AsymmetricAdjacency {N : Nat} (adjacency : LoopFreeAdjacency N) : Prop :=
  ∀ edge, adjacency edge = true → adjacency edge.reverse = false

-- The active list is duplicate-free and contains precisely the present edges.
/-- The off-diagonal coordinates enumerate distinct edges, and filtering preserves distinctness. -/
private theorem activeEdges_spec {N : Nat} (adjacency : LoopFreeAdjacency N) :
    (activeEdges adjacency).Nodup ∧ ∀ edge, edge ∈ activeEdges adjacency ↔ adjacency edge = true := by
  constructor
  · have allDistinct : (List.ofFn (fun i : Fin (N * (N - 1)) => offDiagonalAt i)).Nodup := by
      apply List.nodup_iff_eq_of_getElem_eq.2
      intro i j hi hj eq
      simp only [List.getElem_ofFn] at eq
      have indices := congrArg offDiagonalIndex eq
      rw [offDiagonal_index_at, offDiagonal_index_at] at indices
      exact congrArg Fin.val indices
    exact allDistinct.filter _
  · intro edge
    unfold activeEdges
    rw [List.mem_filter]
    refine ⟨And.right, fun present => ⟨?_, present⟩⟩
    exact List.mem_ofFn.2 ⟨offDiagonalIndex edge, offDiagonal_at_index edge⟩

-- An asymmetric loop-free graph uses at most half the off-diagonal pairs.
/-- Assign each active edge both its own coordinate and the unused reverse coordinate.
    Asymmetry separates the two classes, and reversal is injective. -/
theorem asymmetric_adjacency_edge_bound {N : Nat} (adjacency : LoopFreeAdjacency N)
    (asymmetric : AsymmetricAdjacency adjacency) :
    2 * edgeCount adjacency ≤ N * (N - 1) ∧ edgeCount adjacency ≤ N * (N - 1) / 2 := by
  let edges := activeEdges adjacency
  let count := edgeCount adjacency
  have posInList (i : Fin (2 * count)) : i.val / 2 < edges.length := by
    change i.val / 2 < count
    have bound := i.isLt
    omega
  let edgeAt (i : Fin (2 * count)) := edges[i.val / 2]'(posInList i)
  let oriented (i : Fin (2 * count)) := if i.val % 2 = 0 then edgeAt i else (edgeAt i).reverse
  have present (i : Fin (2 * count)) : adjacency (edgeAt i) = true :=
    (activeEdges_spec adjacency).2 _ |>.1 (List.getElem_mem (posInList i))
  have sameEdgeIndex {i j : Fin (2 * count)} (eq : edgeAt i = edgeAt j) : i.val / 2 = j.val / 2 :=
    (activeEdges_spec adjacency).1.eq_of_getElem_eq (posInList i) (posInList j) eq
  have sameOrientation {i j : Fin (2 * count)} (eq : oriented i = oriented j) : i = j := by
    have orientation (k : Fin (2 * count)) : adjacency (oriented k) = decide (k.val % 2 = 0) := by
      by_cases even : k.val % 2 = 0
      · simpa [oriented, even] using present k
      · simpa [oriented, even] using asymmetric (edgeAt k) (present k)
    have parityTest := congrArg adjacency eq
    rw [orientation, orientation] at parityTest
    have parity : i.val % 2 = j.val % 2 := by
      by_cases even : i.val % 2 = 0 <;> by_cases other : j.val % 2 = 0 <;>
        simp [even, other] at parityTest <;> omega
    have original : edgeAt i = edgeAt j := by
      by_cases even : i.val % 2 = 0
      · have other : j.val % 2 = 0 := parity ▸ even
        simpa [oriented, even, other] using eq
      · have other : ¬ j.val % 2 = 0 := parity ▸ even
        have reversed : (edgeAt i).reverse = (edgeAt j).reverse := by
          simpa [oriented, even, other] using eq
        exact congrArg OffDiagonal.reverse reversed
    have positions := sameEdgeIndex original
    apply Fin.ext
    omega
  have doubled : 2 * count ≤ N * (N - 1) :=
    injective_history_capacity (fun i => offDiagonalIndex (oriented i)) (by
      intro i j eq
      exact sameOrientation (by simpa only [offDiagonal_at_index] using congrArg offDiagonalAt eq))
  exact ⟨doubled, (Nat.le_div_iff_mul_le (by decide : 0 < 2)).2
    (by rwa [Nat.mul_comm count 2])⟩

-- A cumulative ledger extends by appending the fresh records at each tick.
structure OccurrenceLedger (Ω : Type u) where
  occurrences : Nat → List Ω
  increments : Nat → List Ω
  nodup : ∀ t, (occurrences t).Nodup
  append_tick : ∀ t, occurrences (t + 1) = occurrences t ++ increments t

-- A fixed-vertex edit history with one retained record per insertion.
structure TemporalEditHistory (Ω : Type u) (N : Nat) where
  ledger : OccurrenceLedger Ω
  adjacency : Nat → LoopFreeAdjacency N
  asymmetric : ∀ t, AsymmetricAdjacency (adjacency t)
  insertions : Nat → Nat
  deletions : Nat → Nat
  records_per_insertion : ∀ t, insertions t = (ledger.increments t).length
  balance : ∀ t, edgeCount (adjacency (t + 1)) + deletions t = edgeCount (adjacency t) + insertions t

-- Sum a tick quantity over a finite window given its start and length.
def tickSumFrom (f : Nat → Nat) (a : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => tickSumFrom f a n + f (a + n)

-- Sum a tick quantity over the half-open interval `[a, b)`.
def tickSum (f : Nat → Nat) (a b : Nat) : Nat := tickSumFrom f a (b - a)

-- A natural indicator for a tick with at least one event of the specified kind.
def positiveTick (n : Nat) : Nat := if 0 < n then 1 else 0

-- Count ticks with an insertion or a deletion, counting a tick with both once.
def activeTickCount {Ω : Type u} {N : Nat} (history : TemporalEditHistory Ω N) (a b : Nat) : Nat :=
  tickSum (fun t => positiveTick (history.insertions t + history.deletions t)) a b

-- Appending inserts precisely the disjoint increment at each step.
/-- The appended ledger is duplicate-free, so no occurrence in the new increment is already present. -/
theorem ledger_increment_fresh {Ω : Type u} (ledger : OccurrenceLedger Ω) (t : Nat) :
    (ledger.increments t).Nodup ∧
    ∀ ω, ω ∈ ledger.increments t → ω ∉ ledger.occurrences t := by
  have distinct := ledger.nodup (t + 1)
  rw [ledger.append_tick] at distinct
  obtain ⟨_, incrementDistinct, disjoint⟩ := List.nodup_append.1 distinct
  exact ⟨incrementDistinct, fun ω fresh old => disjoint ω old ω fresh rfl⟩

-- Every earlier ledger is included in every later ledger.
/-- Induction across ticks preserves each member of the earlier ledger through the append steps. -/
theorem ledger_monotone {Ω : Type u} (ledger : OccurrenceLedger Ω) {a b : Nat} (ordered : a ≤ b)
    {ω : Ω} (member : ω ∈ ledger.occurrences a) : ω ∈ ledger.occurrences b := by
  have retain : ∀ n, ω ∈ ledger.occurrences (a + n) := by
    intro n
    induction n with
    | zero => exact member
    | succ n ih =>
      change ω ∈ ledger.occurrences (a + n + 1)
      rw [ledger.append_tick]
      exact List.mem_append_left _ ih
  rw [← Nat.add_sub_of_le ordered]
  exact retain (b - a)

-- Increments at different ticks are disjoint.
/-- An occurrence added earlier is already present when the later fresh increment is appended. -/
theorem ledger_increments_disjoint {Ω : Type u} (ledger : OccurrenceLedger Ω) {s t : Nat}
    (ordered : s < t) {ω : Ω} (member : ω ∈ ledger.increments s) : ω ∉ ledger.increments t := by
  have recorded : ω ∈ ledger.occurrences (s + 1) := by
    rw [ledger.append_tick]
    exact List.mem_append_right _ member
  exact fun later => (ledger_increment_fresh ledger t).2 ω later (ledger_monotone ledger ordered recorded)

-- Pointwise comparison of tick quantities gives comparison of their interval totals.
/-- At each induction step, add the inequality for the newly included tick. -/
private theorem tickSum_mono {f g : Nat → Nat} (pointwise : ∀ t, f t ≤ g t) (a b : Nat) :
    tickSum f a b ≤ tickSum g a b := by
  unfold tickSum
  induction b - a with
  | zero => exact Nat.le_refl _
  | succ n ih => exact Nat.add_le_add ih (pointwise (a + n))

-- A tick sum distributes over addition of tick quantities.
/-- The sum of total insertions and total deletions counts the two edit kinds across the window. -/
private theorem tickSum_add (f g : Nat → Nat) (a b : Nat) :
    tickSum (fun t => f t + g t) a b = tickSum f a b + tickSum g a b := by
  unfold tickSum
  induction b - a with
  | zero => rfl
  | succ n ih =>
    simp only [tickSumFrom, ih]
    omega

-- The indicator for an active tick is bounded by its number of events.
/-- A positive natural is at least one, and the indicator is zero otherwise. -/
private theorem positiveTick_le (n : Nat) : positiveTick n ≤ n := by
  unfold positiveTick
  split <;> omega

-- The ledger size grows by the sum of the sizes of the increments.
/-- Induction sums the lengths of the disjoint appends over any ordered finite window. -/
theorem occurrence_growth {Ω : Type u} (ledger : OccurrenceLedger Ω) {a b : Nat} (ordered : a ≤ b) :
    (ledger.occurrences b).length = (ledger.occurrences a).length +
      tickSum (fun t => (ledger.increments t).length) a b := by
  have growth : ∀ n, (ledger.occurrences (a + n)).length = (ledger.occurrences a).length +
      tickSumFrom (fun t => (ledger.increments t).length) a n := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      change (ledger.occurrences (a + n + 1)).length = _
      rw [ledger.append_tick, List.length_append, ih, tickSumFrom, Nat.add_assoc]
  calc
    (ledger.occurrences b).length = (ledger.occurrences (a + (b - a))).length := by
      rw [Nat.add_sub_of_le ordered]
    _ = _ := growth (b - a)

-- At least one new record at each counted tick gives at least that much growth.
/-- The sum of the positive-increment indicators is bounded by the total size of the increments. -/
theorem occurrence_growth_lower_bound {Ω : Type u} (ledger : OccurrenceLedger Ω) {a b K : Nat}
    (ordered : a ≤ b)
    (counted : K ≤ tickSum (fun t => positiveTick (ledger.increments t).length) a b) :
    K ≤ (ledger.occurrences b).length - (ledger.occurrences a).length := by
  rw [occurrence_growth ledger ordered, Nat.add_sub_cancel_left]
  exact Nat.le_trans counted (tickSum_mono (fun t => positiveTick_le (ledger.increments t).length) a b)

-- Total insertions equal the increase in the cumulative ledger size.
/-- One recorded occurrence per insertion identifies the insertion sum with occurrence growth. -/
theorem insertion_total_eq_growth {Ω : Type u} {N : Nat} (history : TemporalEditHistory Ω N)
    {a b : Nat} (ordered : a ≤ b) :
    tickSum history.insertions a b =
      (history.ledger.occurrences b).length - (history.ledger.occurrences a).length := by
  rw [occurrence_growth history.ledger ordered, Nat.add_sub_cancel_left]
  have counts : history.insertions = fun t => (history.ledger.increments t).length :=
    funext history.records_per_insertion
  rw [counts]

-- The per-tick edge-count balance telescopes over the window.
/-- Add the next edit balance to the induction hypothesis and cancel the intermediate edge count. -/
theorem edge_count_telescopes {Ω : Type u} {N : Nat} (history : TemporalEditHistory Ω N)
    {a b : Nat} (ordered : a ≤ b) :
    edgeCount (history.adjacency b) + tickSum history.deletions a b =
      edgeCount (history.adjacency a) + tickSum history.insertions a b := by
  have telescope : ∀ n,
      edgeCount (history.adjacency (a + n)) + tickSumFrom history.deletions a n =
      edgeCount (history.adjacency a) + tickSumFrom history.insertions a n := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      have step := history.balance (a + n)
      change edgeCount (history.adjacency (a + n + 1)) + tickSumFrom history.deletions a (n + 1) = _
      simp only [tickSumFrom]
      omega
  have total := telescope (b - a)
  rwa [Nat.add_sub_of_le ordered] at total

-- Active ticks are bounded by the total number of edits.
/-- Counting at most one per tick is bounded by counting all insertions and deletions. -/
theorem active_ticks_le_edits {Ω : Type u} {N : Nat} (history : TemporalEditHistory Ω N) (a b : Nat) :
    activeTickCount history a b ≤ tickSum history.insertions a b + tickSum history.deletions a b := by
  rw [← tickSum_add]
  exact tickSum_mono (fun t => positiveTick_le (history.insertions t + history.deletions t)) a b

-- The active-tick bound retains the final edge count before weakening to ledger growth.
/-- Balance removes total deletions, leaving the start count and twice the number of insertions. -/
theorem active_tick_bound {Ω : Type u} {N : Nat} (history : TemporalEditHistory Ω N)
    {a b : Nat} (ordered : a ≤ b) :
    (activeTickCount history a b + edgeCount (history.adjacency b) ≤
      edgeCount (history.adjacency a) + 2 * tickSum history.insertions a b) ∧
    (activeTickCount history a b ≤ edgeCount (history.adjacency a) +
      2 * ((history.ledger.occurrences b).length - (history.ledger.occurrences a).length)) := by
  have edits := active_ticks_le_edits history a b
  have balance := edge_count_telescopes history ordered
  have growth := insertion_total_eq_growth history ordered
  constructor <;> omega

-- The observation ledger gives a uniform bound on every finite preceding window.
/-- The initial adjacency occupies at most one direction per pair, and growth is at most
    the size `B` of the complete observation ledger. -/
theorem observation_active_tick_bound {Ω : Type u} {N : Nat} (history : TemporalEditHistory Ω N)
    {a b B : Nat} (ordered : a ≤ b) (observationSize : (history.ledger.occurrences b).length = B) :
    activeTickCount history a b ≤ N * (N - 1) / 2 + 2 * B := by
  have active := (active_tick_bound history ordered).2
  have edges := (asymmetric_adjacency_edge_bound _ (history.asymmetric a)).2
  omega

-- A newly recorded occurrence distinguishes even snapshots with equal adjacency.
/-- Equality of the snapshot-ledger pairs would preserve membership in their second components. -/
theorem ledger_separates_recurrent_adjacency {Ω : Type u} {N : Nat} (earlier later : LoopFreeAdjacency N)
    (oldLedger newLedger : List Ω) (ω : Ω) (recorded : ω ∈ newLedger) (fresh : ω ∉ oldLedger) :
    (earlier, oldLedger) ≠ (later, newLedger) := by
  intro equal
  have sameLedger : oldLedger = newLedger := congrArg Prod.snd equal
  exact fresh (sameLedger.symm ▸ recorded)

-- An occurrence in the two-vertex deletion and reinsertion example.
structure ThreeTickOccurrence where
  edge : OffDiagonal 2
  birth : Nat
  height : Nat

-- The ordered edge used for both occurrences in the example.
def threeTickEdge : OffDiagonal 2 := ⟨0, 1, by decide⟩

-- The initial occurrence, with its initial height zero.
def threeTickInitial : ThreeTickOccurrence := ⟨threeTickEdge, 0, 0⟩

-- The fresh occurrence born when the edge is reinserted at tick two.
def threeTickRecreated : ThreeTickOccurrence := ⟨threeTickEdge, 2, 1⟩

-- The active edge is absent at the middle tick and present at both endpoints.
def threeTickAdjacency (tick : Fin 3) : LoopFreeAdjacency 2 := fun edge =>
  if tick.val = 1 then false else decide (edge.source = threeTickEdge.source ∧ edge.target = threeTickEdge.target)

-- The deletion leaves the ledger intact, and the reinsertion appends its occurrence.
def threeTickLedger (tick : Fin 3) : List ThreeTickOccurrence :=
  if tick.val = 2 then [threeTickInitial, threeTickRecreated] else [threeTickInitial]

-- The three-tick example has recurrent adjacency and distinct cumulative ledgers.
/-- Reinsertion restores the active pair at tick two, while the birth tick distinguishes the
    new occurrence and its append distinguishes the endpoint snapshots with their ledgers. -/
theorem three_tick_ledger_example :
    (∀ edge, threeTickAdjacency 0 edge =
      decide (edge.source = threeTickEdge.source ∧ edge.target = threeTickEdge.target)) ∧
    (∀ edge, threeTickAdjacency 1 edge = false) ∧
    threeTickLedger 0 = [threeTickInitial] ∧ threeTickLedger 1 = [threeTickInitial] ∧
    threeTickLedger 2 = [threeTickInitial, threeTickRecreated] ∧ threeTickInitial ≠ threeTickRecreated ∧
    threeTickAdjacency 0 = threeTickAdjacency 2 ∧ threeTickLedger 0 ≠ threeTickLedger 2 ∧
    (threeTickAdjacency 0, threeTickLedger 0) ≠ (threeTickAdjacency 2, threeTickLedger 2) := by
  have different : threeTickInitial ≠ threeTickRecreated := by
    intro equal
    have birth := congrArg ThreeTickOccurrence.birth equal
    cases birth
  have fresh : threeTickRecreated ∉ threeTickLedger 0 := by
    simp [threeTickLedger, Ne.symm different]
  have recorded : threeTickRecreated ∈ threeTickLedger 2 := by simp [threeTickLedger]
  have differentLedger : threeTickLedger 0 ≠ threeTickLedger 2 := by
    intro equal
    exact fresh (equal.symm ▸ recorded)
  exact ⟨fun _ => rfl, fun _ => rfl, rfl, rfl, rfl, different, rfl, differentLedger,
    ledger_separates_recurrent_adjacency _ _ _ _ _ recorded fresh⟩

-- Ordered, nonoverlapping intervals with a common minimum duration.
structure OrderedStepIntervals (A B τ m : Nat) where
  start : Fin m → Nat
  finish : Fin m → Nat
  first : ∀ j, j.val = 0 → A ≤ start j
  last : ∀ j, j.val + 1 = m → finish j ≤ B
  order : ∀ i j, i.val + 1 = j.val → finish i ≤ start j
  duration : ∀ j, start j + τ ≤ finish j

-- All step durations fit within the available physical duration.
/-- Each interval end is at least the observation start plus the accumulated duration floors.
    Applying the end bound at the last interval gives the result, with zero steps vacuous. -/
theorem supertask_duration_sum {A B τ m : Nat} (_observation : A ≤ B)
    (steps : OrderedStepIntervals A B τ m) : m * τ ≤ B - A := by
  have accumulated : ∀ (j : Nat) (inRange : j < m), A + (j + 1) * τ ≤ steps.finish ⟨j, inRange⟩ := by
    intro j
    induction j with
    | zero =>
      intro inRange
      have first := steps.first ⟨0, inRange⟩ rfl
      have duration := steps.duration ⟨0, inRange⟩
      rw [Nat.one_mul]
      omega
    | succ j ih =>
      intro inRange
      let previous : Fin m := ⟨j, Nat.lt_trans (Nat.lt_succ_self j) inRange⟩
      let current : Fin m := ⟨j + 1, inRange⟩
      have earlier := ih previous.isLt
      have gap := steps.order previous current rfl
      have duration := steps.duration current
      change A + (j + 1) * τ ≤ steps.finish previous at earlier
      change A + (j + 1 + 1) * τ ≤ steps.finish current
      rw [Nat.succ_mul]
      omega
  cases m with
  | zero => simp
  | succ m =>
    have finish := steps.last ⟨m, Nat.lt_succ_self m⟩ rfl
    have total := accumulated m (Nat.lt_succ_self m)
    omega

-- A positive minimum duration bounds the number of sequential steps.
/-- Natural division takes the floor of the available duration divided by the minimum. -/
theorem supertask_step_bound {A B τ m : Nat} (observation : A ≤ B) (positive : 0 < τ)
    (steps : OrderedStepIntervals A B τ m) : m ≤ (B - A) / τ :=
  (Nat.le_div_iff_mul_le positive).2 (supertask_duration_sum observation steps)

-- One more than the finite step bound cannot fit.
/-- A family with `floor ((B - A) / τ) + 1` steps would violate the duration bound. -/
theorem supertask_impossibility {A B τ : Nat} (observation : A ≤ B) (positive : 0 < τ) :
    OrderedStepIntervals A B τ ((B - A) / τ + 1) → False := by
  intro steps
  exact (Nat.not_succ_le_self _) (supertask_step_bound observation positive steps)

-- A comb trace continues at branch `j` exactly when `j` precedes its stop index.
def combTrace {K : Nat} (stop : Fin (K + 1)) : Fin K → Bool :=
  fun branch => decide (branch.val < stop.val)

-- A retained comb history is a trace of one of the possible stop indices.
def CombHistory (K : Nat) := {trace : Fin K → Bool // ∃ stop : Fin (K + 1), trace = combTrace stop}

-- The `K` stops and the final continuing trace are pairwise distinct.
/-- At the earlier of two distinct stop indices, that trace terminates and the other continues. -/
theorem comb_traces_distinct {K : Nat} {i j : Fin (K + 1)} (equal : combTrace i = combTrace j) : i = j := by
  have disagree {p q : Fin (K + 1)} (before : p.val < q.val) (same : combTrace p = combTrace q) : False := by
    let branch : Fin K := ⟨p.val, by have bound := q.isLt; omega⟩
    have atBranch := congrFun same branch
    change decide (p.val < p.val) = decide (p.val < q.val) at atBranch
    simp [before] at atBranch
  rcases Nat.lt_trichotomy i.val j.val with before | same | after
  · exact False.elim (disagree before equal)
  · exact Fin.ext same
  · exact False.elim (disagree after equal.symm)

-- Encoding every retained comb trace requires at least `K + 1` states.
/-- Compose the distinct stop traces with the encoding, then apply finite capacity. -/
theorem comb_history_capacity {K M : Nat} (encode : CombHistory K → Fin M)
    (injective : ∀ ⦃i j⦄, encode i = encode j → i = j) : K + 1 ≤ M ∧ K ≤ M - 1 := by
  let history (stop : Fin (K + 1)) : CombHistory K := ⟨combTrace stop, ⟨stop, rfl⟩⟩
  have states := injective_history_capacity (fun s => encode (history s)) (by
    intro i j equal
    exact comb_traces_distinct (congrArg Subtype.val (injective equal)))
  exact ⟨states, by omega⟩

-- Finite levels of a continuing-prefix tree with two selected children per parent.
structure BinaryPrefixTree (K : Nat) where
  levelSize : Nat → Nat
  root : levelSize 0 = 1
  parent : ∀ j, j < K → Fin (levelSize (j + 1)) → Fin (levelSize j)
  children : ∀ j, j < K → Fin (levelSize j) → Fin 2 → Fin (levelSize (j + 1))
  parent_of_child : ∀ j (within : j < K) p b, parent j within (children j within p b) = p
  distinct_children : ∀ j (within : j < K) p {a b},
    children j within p a = children j within p b → a = b

-- Distinct parents and branch choices contribute distinct children.
/-- The parent map recovers the parent index, and within that parent the two children differ. -/
theorem binary_prefix_level_doubles {K : Nat} (tree : BinaryPrefixTree K) {j : Nat} (within : j < K) :
    2 * tree.levelSize j ≤ tree.levelSize (j + 1) := by
  let parentIndex (i : Fin (2 * tree.levelSize j)) : Fin (tree.levelSize j) :=
    ⟨i.val / 2, by have bound := i.isLt; omega⟩
  let branch (i : Fin (2 * tree.levelSize j)) : Fin 2 := ⟨i.val % 2, by omega⟩
  refine injective_history_capacity (fun i => tree.children j within (parentIndex i) (branch i)) ?_
  intro i l equal
  have sameParent := congrArg (tree.parent j within) equal
  rw [tree.parent_of_child, tree.parent_of_child] at sameParent
  have sameBranch : branch i = branch l := by
    rw [sameParent] at equal
    exact tree.distinct_children j within (parentIndex l) equal
  have rows : i.val / 2 = l.val / 2 := congrArg Fin.val sameParent
  have columns : i.val % 2 = l.val % 2 := congrArg Fin.val sameBranch
  exact Fin.ext (by omega)

-- Every level up to the depth has at least the corresponding power of two prefixes.
/-- Start with one root and multiply the lower bound by two at each continuing level. -/
theorem binary_prefix_level_bound {K : Nat} (tree : BinaryPrefixTree K) {j : Nat} (within : j ≤ K) :
    2 ^ j ≤ tree.levelSize j := by
  induction j with
  | zero => rw [tree.root]; exact Nat.le_refl _
  | succ j ih =>
    rw [Nat.pow_succ, Nat.mul_comm (2 ^ j)]
    exact Nat.le_trans (Nat.mul_le_mul_left 2 (ih (Nat.le_of_succ_le within)))
      (binary_prefix_level_doubles tree (Nat.lt_of_succ_le within))

-- Encoding all depth-`K` prefixes requires at least `2 ^ K` states.
/-- Depth growth and injective capacity give the power bound, hence the floor-logarithm bound. -/
theorem binary_history_capacity {K M : Nat} (tree : BinaryPrefixTree K)
    (encode : Fin (tree.levelSize K) → Fin M)
    (injective : ∀ ⦃i j⦄, encode i = encode j → i = j) :
    2 ^ K ≤ M ∧ (1 ≤ M → K ≤ Nat.log2 M) := by
  have states := Nat.le_trans (binary_prefix_level_bound tree (Nat.le_refl K))
    (injective_history_capacity encode injective)
  exact ⟨states, fun positive => (Nat.le_log2 (Nat.ne_of_gt positive)).2 states⟩

-- The finite-capacity conclusions of Theorem 1.3.4 at a fixed state count.
structure TemporalFinitude (M : Nat) : Prop where
  histories : ∀ {h : Nat} (encode : Fin h → Fin M),
    (∀ ⦃i j⦄, encode i = encode j → i = j) → h ≤ M
  comb : ∀ {K : Nat} (encode : CombHistory K → Fin M),
    (∀ ⦃i j⦄, encode i = encode j → i = j) → K + 1 ≤ M ∧ K ≤ M - 1
  binary : ∀ {K : Nat} (tree : BinaryPrefixTree K) (encode : Fin (tree.levelSize K) → Fin M),
    (∀ ⦃i j⦄, encode i = encode j → i = j) → 2 ^ K ≤ M ∧ (1 ≤ M → K ≤ Nat.log2 M)

-- Theorem 1.3.4, assembled from finite capacity and the two branch counts.
/-- An injective present-state encoding bounds arbitrary histories, the comb depth, and the
    full continuing binary depth by their respective capacity inequalities. -/
theorem temporal_finitude (M : Nat) : TemporalFinitude M :=
  ⟨injective_history_capacity, comb_history_capacity, binary_history_capacity⟩

-- The zero-indexed action rule for the accumulating Grim Reaper schedule.
structure GrimReaperConsistency (acts : Nat → Bool) : Prop where
  none_forces_first : (∀ n, acts n = false) → acts 0 = true
  action_rules : ∀ n, acts n = true →
    (∀ m, n < m → acts m = false) ∧ ((∀ m, n + 1 < m → acts m = false) → acts (n + 1) = true)

-- No schedule satisfies the two action consistency conditions.
/-- Any action both forbids and forces the next indexed action. This makes all actions false,
    which in turn forces the first action. -/
theorem grim_reaper_unsatisfiable : ¬ ∃ acts : Nat → Bool, GrimReaperConsistency acts := by
  intro ⟨acts, consistent⟩
  have none (n : Nat) : acts n = false := by
    cases action : acts n with
    | false => rfl
    | true =>
      obtain ⟨earlierNone, successorMustAct⟩ := consistent.action_rules n action
      have forbidden := earlierNone (n + 1) (Nat.lt_succ_self n)
      have forced := successorMustAct (fun m earlier => earlierNone m (Nat.lt_trans (Nat.lt_succ_self n) earlier))
      rw [forbidden] at forced
      contradiction
  have forced := consistent.none_forces_first none
  rw [none 0] at forced
  contradiction

#print axioms temporal_finitude
#print axioms finite_state_recurrence
#print axioms observation_active_tick_bound
#print axioms supertask_impossibility
#print axioms grim_reaper_unsatisfiable
