import QBD.Core.Graph

namespace QBD

universe u

/-- Enumerate all lists of entries from a finite alphabet up to a length bound. -/
def boundedLists {α : Type u} (alphabet : List α) : Nat → List (List α)
  | 0 => [[]]
  | bound + 1 => [] :: alphabet.flatMap (fun a => (boundedLists alphabet bound).map (a :: ·))

theorem mem_boundedLists {n bound : Nat} {xs : List (Fin n)} (length : xs.length ≤ bound) :
    xs ∈ boundedLists (List.finRange n) bound := by
  induction bound generalizing xs with
  | zero => simp [List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero length), boundedLists]
  | succ bound ih =>
    cases xs with
    | nil => simp [boundedLists]
    | cons v rest =>
      exact List.mem_cons_of_mem _ (List.mem_flatMap.mpr ⟨v, List.mem_finRange v,
        List.mem_map.mpr ⟨rest, ih (by simpa using length), rfl⟩⟩)

theorem nodup_fin_length {n : Nat} {xs : List (Fin n)} (distinct : xs.Nodup) : xs.length ≤ n := by
  simpa using distinct.length_le_of_subset (fun v _ => List.mem_finRange v)

instance finForallDecidable {n : Nat} (P : Fin n → Prop) [DecidablePred P] : Decidable (∀ v, P v) :=
  decidable_of_iff (∀ v ∈ List.finRange n, P v)
    ⟨fun all v => all v (List.mem_finRange v), fun all v _ => all v⟩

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

/-- More observations than an injective finite state code can represent force recurrence. -/
theorem finite_trajectory_recurrence {S : Type u} (m : Nat) (encode : S → Fin m)
    (injective : ∀ ⦃a b⦄, encode a = encode b → a = b) (trajectory : Fin (m + 1) → S) :
    ∃ i j, i < j ∧ trajectory i = trajectory j := by
  obtain ⟨i, j, ordered, collision⟩ := finite_pigeonhole m (fun t => encode (trajectory t))
  exact ⟨i, j, ordered, injective collision⟩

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
def offDiagonalIndex : {N : Nat} → OffDiagonal N → Fin (N * (N - 1))
  | 0, edge => Fin.elim0 edge.source
  | _n + 1, edge => productIndex edge.source (removeIndex edge.source edge.target edge.different)

-- Recover the source and the target from an off-diagonal coordinate.
def offDiagonalAt : {N : Nat} → Fin (N * (N - 1)) → OffDiagonal N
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
theorem offDiagonal_at_index {N : Nat} (edge : OffDiagonal N) :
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
theorem offDiagonal_index_at {N : Nat} (i : Fin (N * (N - 1))) :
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

/-- Encode each off-diagonal adjacency bit into a finite state index. -/
def loopFreeAdjacencyCode (N : Nat) (adjacency : LoopFreeAdjacency N) : Fin (2 ^ (N * (N - 1))) :=
  bitVectorCode _ (fun i => adjacency (offDiagonalAt i))

theorem loopFreeAdjacencyCode_injective {N : Nat} {a b : LoopFreeAdjacency N}
    (equal : loopFreeAdjacencyCode N a = loopFreeAdjacencyCode N b) : a = b := by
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

-- An unordered pair of distinct vertices, represented in canonical increasing order.
structure OrderedPair (N : Nat) where
  source : Fin N
  target : Fin N
  ordered : source.val < target.val

-- Enumerate all strictly increasing vertex pairs in `Fin N`.
def orderedPairs : (N : Nat) → List (OrderedPair N)
  | 0 => []
  | n + 1 =>
    (orderedPairs n).map (fun p => ⟨p.source.castSucc, p.target.castSucc, p.ordered⟩) ++
      (List.finRange n).map (fun i => ⟨i.castSucc, Fin.last n, i.isLt⟩)

private theorem mul_succ_step (k : Nat) : (k + 2) * (k + 1) = (k + 1) * k + 2 * (k + 1) := by
  calc
    (k + 2) * (k + 1) = (k + 1) * (k + 2) := Nat.mul_comm _ _
    _ = (k + 1) * k + (k + 1) * 2 := Nat.mul_add (k + 1) k 2
    _ = (k + 1) * k + 2 * (k + 1) := by rw [Nat.mul_comm (k + 1) 2]

private theorem even_mul_pred (n : Nat) : 2 ∣ n * (n - 1) := by
  induction n with
  | zero => exact ⟨0, rfl⟩
  | succ k ih =>
    cases k with
    | zero => exact ⟨0, rfl⟩
    | succ m =>
      obtain ⟨q, hq⟩ := ih
      refine ⟨q + (m + 1), ?_⟩
      simp only [Nat.succ_sub_one] at hq ⊢
      rw [mul_succ_step, hq]
      omega

-- There are exactly `N * (N - 1) / 2` unordered pairs of distinct vertices.
theorem orderedPairs_length (N : Nat) : (orderedPairs N).length = N * (N - 1) / 2 := by
  induction N with
  | zero => rfl
  | succ n ih =>
    simp only [orderedPairs, List.length_append, List.length_map, List.length_finRange, ih,
      Nat.succ_sub_one]
    cases n with
    | zero => rfl
    | succ k =>
      obtain ⟨q, hq⟩ := even_mul_pred (k + 1)
      simp only [Nat.succ_sub_one] at hq ⊢
      rw [mul_succ_step, hq, ← Nat.mul_add, Nat.mul_div_cancel_left _ (by decide : 0 < 2),
        Nat.mul_div_cancel_left _ (by decide : 0 < 2)]

-- Every strictly increasing pair appears in the canonical enumeration.
theorem orderedPairs_complete {N : Nat} (p : OrderedPair N) : p ∈ orderedPairs N := by
  induction N with
  | zero => exact Fin.elim0 p.source
  | succ n ih =>
    simp only [orderedPairs, List.mem_append, List.mem_map, List.mem_finRange, true_and]
    by_cases hLast : p.target.val = n
    · right
      have hsLt : p.source.val < n := by have := p.ordered; omega
      refine ⟨⟨p.source.val, hsLt⟩, ?_⟩
      cases p with
      | mk s t ord =>
        have hs : (⟨s.val, hsLt⟩ : Fin n).castSucc = s := Fin.ext rfl
        have ht : Fin.last n = t := Fin.ext hLast.symm
        cases hs; cases ht; rfl
    · left
      have htLt : p.target.val < n := by
        have := p.target.isLt
        omega
      have hsLt : p.source.val < n := Nat.lt_trans p.ordered htLt
      refine ⟨⟨⟨p.source.val, hsLt⟩, ⟨p.target.val, htLt⟩, p.ordered⟩, ih _, ?_⟩
      cases p; rfl

-- Encode a list of ternary digits into `Fin (3 ^ digits.length)`.
private def ternaryListCode : (digits : List (Fin 3)) → Fin (3 ^ digits.length)
  | [] => ⟨0, by decide⟩
  | d :: rest =>
    let tailCode := ternaryListCode rest
    ⟨d.val + 3 * tailCode.val, by
      have hd := d.isLt
      have ht := tailCode.isLt
      rw [List.length_cons, Nat.pow_succ, Nat.mul_comm (3 ^ rest.length)]
      omega⟩

private theorem ternaryListCode_injective :
    ∀ {a b : List (Fin 3)}, a.length = b.length →
      (ternaryListCode a).val = (ternaryListCode b).val → a = b
  | [], [], _, _ => rfl
  | _ :: _, [], h, _ => by simp at h
  | [], _ :: _, h, _ => by simp at h
  | da :: ra, db :: rb, hLen, hVal => by
    have hLen' : ra.length = rb.length := by simpa using hLen
    change da.val + 3 * (ternaryListCode ra).val = db.val + 3 * (ternaryListCode rb).val at hVal
    have hda := da.isLt
    have hdb := db.isLt
    have hDigit : da.val = db.val := by omega
    have hTail : (ternaryListCode ra).val = (ternaryListCode rb).val := by omega
    rw [Fin.ext hDigit, ternaryListCode_injective hLen' hTail]

-- Canonical forward and reverse off-diagonal edges of a strictly increasing pair.
private def OrderedPair.forward {N : Nat} (p : OrderedPair N) : OffDiagonal N :=
  ⟨p.source, p.target, fun h => Nat.ne_of_gt p.ordered (congrArg Fin.val h)⟩

private def OrderedPair.backward {N : Nat} (p : OrderedPair N) : OffDiagonal N :=
  ⟨p.target, p.source, fun h => Nat.ne_of_lt p.ordered (congrArg Fin.val h)⟩

-- Ternary state of an unordered pair under an asymmetric adjacency: 0 absent, 1 forward, 2 reverse.
def pairOrientationState {N : Nat} (adjacency : LoopFreeAdjacency N) (p : OrderedPair N) : Fin 3 :=
  if adjacency p.forward then ⟨1, by decide⟩
  else if adjacency p.backward then ⟨2, by decide⟩
  else ⟨0, by decide⟩

/-- Encode an asymmetric loop-free adjacency into `Fin (3 ^ (N * (N - 1) / 2))`. -/
def asymmetricAdjacencyCode (N : Nat) (adjacency : LoopFreeAdjacency N) :
    Fin (3 ^ (N * (N - 1) / 2)) :=
  let digits := (orderedPairs N).map (pairOrientationState adjacency)
  have hLen : digits.length = N * (N - 1) / 2 := by
    simp [digits, orderedPairs_length]
  Fin.cast (congrArg (3 ^ ·) hLen) (ternaryListCode digits)

theorem asymmetricAdjacencyCode_injective {N : Nat} {a b : LoopFreeAdjacency N}
    (ha : AsymmetricAdjacency a) (hb : AsymmetricAdjacency b)
    (equal : asymmetricAdjacencyCode N a = asymmetricAdjacencyCode N b) : a = b := by
  have hVal : (ternaryListCode ((orderedPairs N).map (pairOrientationState a))).val =
      (ternaryListCode ((orderedPairs N).map (pairOrientationState b))).val := by
    simpa [asymmetricAdjacencyCode] using congrArg Fin.val equal
  have hList : (orderedPairs N).map (pairOrientationState a) =
      (orderedPairs N).map (pairOrientationState b) :=
    ternaryListCode_injective (by simp) hVal
  have hPair : ∀ p : OrderedPair N, pairOrientationState a p = pairOrientationState b p := by
    intro p
    have hMem := orderedPairs_complete p
    have hEq : ∀ (xs : List (OrderedPair N)),
        xs.map (pairOrientationState a) = xs.map (pairOrientationState b) →
        ∀ x ∈ xs, pairOrientationState a x = pairOrientationState b x := by
      intro xs
      induction xs with
      | nil => intro _ _ h; cases h
      | cons y ys ih =>
        intro h x hx
        simp only [List.map_cons, List.cons.injEq] at h
        rcases List.mem_cons.1 hx with rfl | hTail
        · exact h.1
        · exact ih h.2 x hTail
    exact hEq (orderedPairs N) hList p hMem
  funext edge
  obtain ⟨u, v, hne⟩ := edge
  have hLtOrGt : u.val < v.val ∨ v.val < u.val := by
    have : v.val ≠ u.val := fun h => hne (Fin.ext h)
    omega
  rcases hLtOrGt with hlt | hgt
  · let p : OrderedPair N := ⟨u, v, hlt⟩
    have hEdge : (⟨u, v, hne⟩ : OffDiagonal N) = p.forward := rfl
    rw [hEdge]
    have hp := congrArg Fin.val (hPair p)
    unfold pairOrientationState at hp
    cases hau : a p.forward <;> cases hbu : b p.forward
    · rfl
    · simp only [hau, hbu, Bool.false_eq_true, ↓reduceIte] at hp
      split at hp <;> simp at hp
    · simp only [hau, hbu, Bool.false_eq_true, ↓reduceIte] at hp
      split at hp <;> simp at hp
    · rfl
  · let p : OrderedPair N := ⟨v, u, hgt⟩
    have hEdge : (⟨u, v, hne⟩ : OffDiagonal N) = p.backward := rfl
    rw [hEdge]
    have hp := congrArg Fin.val (hPair p)
    unfold pairOrientationState at hp
    cases hau : a p.backward <;> cases hbu : b p.backward
    · rfl
    · have hbRev : b p.forward = false := hb p.backward hbu
      simp only [hau, hbu, hbRev, Bool.false_eq_true, ↓reduceIte] at hp
      split at hp <;> simp at hp
    · have haRev : a p.forward = false := ha p.backward hau
      simp only [hau, hbu, haRev, Bool.false_eq_true, ↓reduceIte] at hp
      split at hp <;> simp at hp
    · rfl

-- Sum a natural quantity over the vertices or other indices of a finite type.
def finSum {n : Nat} (f : Fin n → Nat) : Nat := ((List.finRange n).map f).sum

end QBD
