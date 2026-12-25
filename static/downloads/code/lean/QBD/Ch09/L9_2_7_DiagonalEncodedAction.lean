module

public import QBD.Ch09.Defs

@[expose] public section

namespace QBD.Ch09

structure Encoding (Word : Type) where
  word : Fin 5 → Word
  distinguish : ∀ i j, word i = word j → i = j
  occupancy : Fin 5 → Word → Rat
  occupancy_word : ∀ r j, occupancy r (word j) = if r = j then 1 else 0

def occupationNumber (r : Fin 5) (w : OccupationWord) : Rat :=
  if w r then 1 else 0

def rungNumber (r : Fin 5) (w : RungWord) : Rat :=
  (((List.finRange 8).map fun m => (1 - rungSign m * bitSign (w r m)) / 2).sum) / 8

theorem occupation_number_word (r j : Fin 5) :
    occupationNumber r (occupationWord j) = if r = j then 1 else 0 := by
  by_cases h : r = j <;> simp [occupationNumber, occupationWord, marked, h]

theorem rung_number_word (r j : Fin 5) :
    rungNumber r (rungWord j) = if r = j then 1 else 0 := by
  by_cases h : r = j
  · simp only [rungNumber, rungWord, marked, h, decide_true, ite_true]
    decide +kernel
  · simp only [rungNumber, rungWord, marked, h, decide_false, ite_false]
    decide +kernel

def occupationEncoding : Encoding OccupationWord where
  word := occupationWord
  occupancy := occupationNumber
  occupancy_word := occupation_number_word
  distinguish i j h := by
    have hh := congrArg (occupationNumber i) h
    rw [occupation_number_word, occupation_number_word, ite_eq_left rfl] at hh
    by_cases hn : i = j
    · exact hn
    · rw [ite_eq_right hn] at hh
      exact False.elim ((by decide : (1 : Rat) ≠ 0) hh)

def rungEncoding : Encoding RungWord where
  word := rungWord
  occupancy := rungNumber
  occupancy_word := rung_number_word
  distinguish i j h := by
    have hh := congrArg (rungNumber i) h
    rw [rung_number_word, rung_number_word, ite_eq_left rfl] at hh
    by_cases hn : i = j
    · exact hn
    · rw [ite_eq_right hn] at hh
      exact False.elim ((by decide : (1 : Rat) ≠ 0) hh)

abbrev State (Word : Type) := Word → Rat

def diagonal (d : State Word) (v : State Word) : State Word := fun w => d w * v w

def ket [DecidableEq Word] (w : Word) : State Word := fun x => if x = w then 1 else 0

noncomputable def encode (e : Encoding Word) (v : State (Fin 5)) : State Word := by
  classical
  exact fun w => if h : ∃ j, e.word j = w then v (Classical.choose h) else 0

def decode (e : Encoding Word) (v : State Word) : State (Fin 5) :=
  fun j => v (e.word j)

theorem encode_apply (e : Encoding Word) (v : State (Fin 5)) (j : Fin 5) :
    encode e v (e.word j) = v j := by
  classical
  have h : ∃ i, e.word i = e.word j := ⟨j, rfl⟩
  rw [encode, dite_eq_left h, e.distinguish _ _ (Classical.choose_spec h)]

def imbalance (e : Encoding Word) (k : Fin 4) : State Word :=
  fun w => e.occupancy k.castSucc w - e.occupancy k.succ w

def logicalImbalance (k : Fin 4) : State (Fin 5) :=
  fun j => (if k.castSucc = j then 1 else 0) - (if k.succ = j then 1 else 0)

theorem occupation_ket [DecidableEq Word] (e : Encoding Word) (r j : Fin 5) :
    diagonal (e.occupancy r) (ket (e.word j)) =
      fun w => (if r = j then 1 else 0) * ket (e.word j) w := by
  funext w
  by_cases h : w = e.word j
  · subst w
    rw [diagonal, e.occupancy_word]
  · simp [diagonal, ket, h]

theorem diagonal_intertwining (e : Encoding Word) (k : Fin 4) (v : State (Fin 5)) :
    diagonal (imbalance e k) (encode e v) = encode e (diagonal (logicalImbalance k) v) := by
  classical
  funext w
  by_cases h : ∃ j, e.word j = w
  · obtain ⟨j, rfl⟩ := h
    simp [diagonal, encode_apply, imbalance, logicalImbalance, e.occupancy_word]
  · simp [diagonal, encode, h]

-- Directed edge predicate of the 35-vertex 5-ribbon occupation graph.
def occEdge (j : Fin 5) (u v : Fin 35) : Bool :=
  let r := u.val / 7
  let t := u.val % 7
  let bgChain := t < 6 && v.val == u.val + 1
  let bgBridge := r < 4 && t == 0 && v.val == 7 * (r + 1)
  let fixedFace := 2 ≤ t && t < 6 && v.val + 2 == u.val
  let markedFace := r == j.val && t == 6 && v.val == 7 * r + 4
  bgChain || bgBridge || fixedFace || markedFace

-- Readout of the 5-bit occupation word from the active faces of a 35-vertex graph.
def occReadout (e : Fin 35 → Fin 35 → Bool) : OccupationWord :=
  fun r => e ⟨7 * r.val + 6, by omega⟩ ⟨7 * r.val + 4, by omega⟩

-- Local background directed edges inside one 26-vertex rung gadget block.
def rungLocalEdges : List (Nat × Nat) :=
  [(2, 6), (6, 7), (7, 3), (6, 0), (6, 1), (7, 8), (8, 4), (7, 9), (9, 5),
   (0, 10), (10, 11), (1, 12), (12, 13),
   (2, 14), (14, 15), (15, 16), (16, 17), (17, 18), (18, 19),
   (3, 20), (20, 21), (21, 22), (22, 23), (23, 24), (24, 25)]

-- Fixed feedback directed edges inside one 26-vertex rung gadget block.
def rungFeedbackEdges : List (Nat × Nat) :=
  [(3, 6), (7, 2), (4, 7), (5, 7), (13, 1), (25, 23), (23, 21), (21, 3)]

-- Active (switched) vertex pair inside a 26-vertex block for each rung readout bit.
def rungActivePair : Fin 8 → Nat × Nat
  | 0 => (0, 2) | 1 => (0, 3) | 2 => (1, 2) | 3 => (1, 3)
  | 4 => (2, 4) | 5 => (2, 5) | 6 => (3, 4) | 7 => (3, 5)

-- Directed edge predicate of the 130-vertex signed-rung graph for basis state j.
def rungEdge (j : Fin 5) (u v : Fin 130) : Bool :=
  let r := u.val / 26
  let a := u.val % 26
  let sameBlock := v.val / 26 == r
  let b := v.val % 26
  let bridge := r < 4 && a == 6 && v.val == 26 * (r + 1) + 6
  let localOrFb := sameBlock &&
    (rungLocalEdges.contains (a, b) || rungFeedbackEdges.contains (a, b))
  let switched :=
    if r == j.val then [(0, 3), (1, 2), (2, 5), (3, 4)]
    else [(0, 2), (1, 3), (2, 4), (3, 5)]
  let active := sameBlock && switched.contains (a, b)
  bridge || localOrFb || active

-- Readout of the 5x8-bit rung word from the active edges of a 130-vertex graph.
def rungReadout (e : Fin 130 → Fin 130 → Bool) : RungWord :=
  fun r m =>
    have hp : (rungActivePair m).1 < 26 ∧ (rungActivePair m).2 < 26 := by
      revert m; decide
    e ⟨26 * r.val + (rungActivePair m).1, by omega⟩
      ⟨26 * r.val + (rungActivePair m).2, by omega⟩

/-- Reading the active faces of the 35-vertex occupation graph recovers `occupationWord j`. -/
theorem occ_readout_eq (j : Fin 5) : occReadout (occEdge j) = occupationWord j := by
  funext r
  revert j r
  decide

/-- Reading the active edges of the 130-vertex signed-rung graph recovers `rungWord j`. -/
theorem rung_readout_eq (j : Fin 5) : rungReadout (rungEdge j) = rungWord j := by
  funext r m
  revert j r m
  decide

/-- XORing the 130-vertex rung readout with the reference pattern `0x99` isolates state `j`. -/
theorem rung_readout_xor_reference (j r : Fin 5) (m : Fin 8) :
    xor (rungReadout (rungEdge j) r m) (referenceBit m) = marked r j := by
  rw [rung_readout_eq, rungWord]
  cases referenceBit m <;> cases marked r j <;> rfl

/-- The occupation number operator acts as `δ_{r,j}` on the 35-vertex graph readout. -/
theorem occ_graph_number (r j : Fin 5) :
    occupationNumber r (occReadout (occEdge j)) = if r = j then 1 else 0 := by
  rw [occ_readout_eq, occupation_number_word]

/-- The rung number operator acts as `δ_{r,j}` on the 130-vertex graph readout. -/
theorem rung_graph_number (r j : Fin 5) :
    rungNumber r (rungReadout (rungEdge j)) = if r = j then 1 else 0 := by
  rw [rung_readout_eq, rung_number_word]

/-- Diagonal occupation action on the 35-vertex graph basis ket yields eigenvalue `δ_{r,j}`. -/
theorem occ_graph_ket [DecidableEq OccupationWord] (r j : Fin 5) :
    diagonal (occupationEncoding.occupancy r) (ket (occReadout (occEdge j))) =
      fun w => (if r = j then 1 else 0) * ket (occReadout (occEdge j)) w := by
  rw [occ_readout_eq]
  exact occupation_ket occupationEncoding r j

/-- Diagonal rung action on the 130-vertex graph basis ket yields eigenvalue `δ_{r,j}`. -/
theorem rung_graph_ket [DecidableEq RungWord] (r j : Fin 5) :
    diagonal (rungEncoding.occupancy r) (ket (rungReadout (rungEdge j))) =
      fun w => (if r = j then 1 else 0) * ket (rungReadout (rungEdge j)) w := by
  rw [rung_readout_eq]
  exact occupation_ket rungEncoding r j

/-- Imbalance on the 35-vertex graph readout matches the logical operator `Z_k`. -/
theorem occ_graph_imbalance (k : Fin 4) (j : Fin 5) :
    imbalance occupationEncoding k (occReadout (occEdge j)) = logicalImbalance k j := by
  rw [occ_readout_eq]
  simp [imbalance, logicalImbalance, occupationEncoding, occupation_number_word]

/-- Imbalance on the 130-vertex graph readout matches the logical operator `Z_k`. -/
theorem rung_graph_imbalance (k : Fin 4) (j : Fin 5) :
    imbalance rungEncoding k (rungReadout (rungEdge j)) = logicalImbalance k j := by
  rw [rung_readout_eq]
  simp [imbalance, logicalImbalance, rungEncoding, rung_number_word]

#print axioms occ_readout_eq
#print axioms rung_readout_eq
#print axioms occ_graph_ket
#print axioms rung_graph_ket

end QBD.Ch09
