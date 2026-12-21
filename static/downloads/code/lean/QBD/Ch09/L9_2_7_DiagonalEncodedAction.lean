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

end QBD.Ch09
