module

public import QBD.Ch01.Defs

@[expose] public section

namespace QBD.Ch01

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

end QBD.Ch01

#print axioms QBD.Ch01.comb_history_capacity
#print axioms QBD.Ch01.binary_history_capacity
