module

public import QBD.Ch02.Defs

@[expose] public section

namespace QBD.Ch02

variable {n : Nat} {V : Type}

-- A simple cycle starts at its least vertex, so cyclic rotations are counted once.
def IsCanonicalCycle (cycle : List (Fin n)) : Prop :=
  cycle.Nodup ∧ ∃ start rest, cycle = start :: rest ∧ ∀ v ∈ rest, start.val ≤ v.val

-- Check simplicity and the canonical starting vertex on the finite list.
def simpleCycleCheck (cycle : List (Fin n)) : Bool :=
  decide cycle.Nodup && match cycle with
    | [] => false
    | start :: rest => rest.all (fun v => decide (start.val ≤ v.val))

-- Include the closing edge by taking successor indices modulo the cycle length.
def indexedCycleEdges (cycle : List V) : List (Edge V) :=
  List.ofFn fun i : Fin cycle.length =>
    (cycle[i.val], cycle[(i.val + 1) % cycle.length]'(Nat.mod_lt _ (Nat.zero_lt_of_lt i.isLt)))

-- The finite catalog enumerates all canonical simple cycles on the fixed vertex set.
def cycleCatalog (n : Nat) : List (List (Fin n)) :=
  (boundedLists (List.finRange n) n).filter simpleCycleCheck

-- Detect whether a cycle uses a particular edge.
def usesEdge (e : Edge (Fin n)) (cycle : List (Fin n)) : Bool :=
  decide (e ∈ indexedCycleEdges cycle)

-- A cycle is active exactly when all of its edges are present.
def activeCycles (edges : List (Edge (Fin n))) : List (List (Fin n)) :=
  (cycleCatalog n).filter (fun cycle => (indexedCycleEdges cycle).all (fun e => decide (e ∈ edges)))

-- Restrict the active cycles to one length.
def cyclesAt (edges : List (Edge (Fin n))) (length : Nat) : List (List (Fin n)) :=
  (activeCycles edges).filter (fun cycle => decide (cycle.length = length))

-- The longest active simple-cycle length is zero on an empty cycle list.
def longestCycle (edges : List (Edge (Fin n))) : Nat :=
  ((activeCycles edges).map List.length).max?.getD 0

-- The potential records the longest length and the number of active cycles of that length.
def potential (edges : List (Edge (Fin n))) : Nat × Nat :=
  (longestCycle edges, (cyclesAt edges (longestCycle edges)).length)

/-- Cycle potential compares maximal length, then the number at that length. -/
abbrev CyclePotentialLess : (Nat × Nat) → (Nat × Nat) → Prop := Prod.Lex (· < ·) (· < ·)

/--
THEOREM 2: Lexicographic Descent is Admissible
Proves that any update step reducing either the maximum cycle length
or its multiplicity transitions the state space along a strictly decreasing chain.
-/
theorem lexicographic_descent_admissible :
    ∀ (L1 N1 L2 N2 : Nat),
    (L2 < L1 ∨ (L2 = L1 ∧ N2 < N1)) →
    Prod.Lex (fun (a b : Nat) => a < b) (fun (a b : Nat) => a < b) (L2, N2) (L1, N1) := by
  intro L1 N1 L2 N2 h
  cases h with
  | inl h_left =>
    exact Prod.Lex.left N2 N1 h_left
  | inr h_right_and =>
    cases h_right_and with
    | intro h_eq h_right =>
      subst h_eq
      exact Prod.Lex.right _ h_right

end QBD.Ch02

#print axioms QBD.Ch02.lexicographic_descent_admissible
