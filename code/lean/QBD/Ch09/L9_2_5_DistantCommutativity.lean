module

public import QBD.Ch09.Defs

@[expose] public section

namespace QBD.Ch09

def strandSwap (i : Generator) (x : Fin 5) : Fin 5 :=
  if x = i.castSucc then i.succ else if x = i.succ then i.castSucc else x

def strandAction (w : BraidWord) : Fin 5 → Fin 5 :=
  w.foldr (fun letter next x => strandSwap letter.index (next x)) id

private theorem strandAction_append (u v : BraidWord) (x : Fin 5) :
    strandAction (u ++ v) x = strandAction u (strandAction v x) := by
  induction u with
  | nil => rfl
  | cons a u ih =>
    change strandSwap a.1 (strandAction (u ++ v) x) = _
    rw [ih]
    rfl

theorem braidEq_strandAction {u v : BraidWord} (h : BraidEq u v) :
    ∀ x, strandAction u x = strandAction v x := by
  induction h with
  | refl => exact fun _ => rfl
  | symm _ ih => exact fun x => (ih x).symm
  | trans _ _ ih₁ ih₂ => exact fun x => (ih₁ x).trans (ih₂ x)
  | append _ _ ih₁ ih₂ =>
    intro x
    rw [strandAction_append, strandAction_append, ih₂, ih₁]
  | cancel i s =>
    exact (by decide : ∀ (i : Fin 4) (x : Fin 5), strandSwap i (strandSwap i x) = x) i
  | distant i j hij =>
    exact (by decide : ∀ i j, Distant i j → ∀ x,
      strandAction [positive i, positive j] x = strandAction [positive j, positive i] x) i j hij
  | adjacent i =>
    exact (by decide : ∀ (i : Fin 3) x,
      strandAction [positive i.castSucc, positive i.succ, positive i.castSucc] x =
      strandAction [positive i.succ, positive i.castSucc, positive i.succ] x) i

theorem artin_commute_iff (i j : Generator) (hne : i ≠ j) :
    BraidEq [positive i, positive j] [positive j, positive i] ↔ Distant i j := by
  constructor
  · intro h
    exact (by decide : ∀ (i j : Fin 4), i ≠ j →
      (∀ x, strandAction [positive i, positive j] x =
        strandAction [positive j, positive i] x) → Distant i j) i j hne (braidEq_strandAction h)
  · exact BraidEq.distant i j

/-- Disjoint register actions, with unrelated input and output of each block. -/
theorem independent_registers_commute (f : α → α) (g : β → β) :
    (fun p : α × β => (f (p.1), p.2)) ∘ (fun p : α × β => (p.1, g (p.2))) =
    (fun p : α × β => (p.1, g (p.2))) ∘ (fun p : α × β => (f (p.1), p.2)) := rfl

end QBD.Ch09
