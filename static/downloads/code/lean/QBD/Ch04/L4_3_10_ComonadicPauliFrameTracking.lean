module

public import QBD.Ch04.L4_3_6_FunctorialityOfAwareness
public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem transport_observation {V : Type} (E F : Graph V) :
    transport E F (observe E) = observe F := by
  funext p i
  dsimp [transport, add]
  cases observe E p i <;> cases observe F p i <;> rfl

theorem transport_comp_and_involution {V : Type} (E F G : Graph V) (b : Field V) :
    transport F G (transport E F b) = transport E G b ∧
      transport F E (transport E F b) = b :=
  ⟨transport_composition E F G b,
    (transport_composition E F E b).trans (transport_identity E b)⟩

private theorem observe_edge_flip_bit {V : Type} [DecidableEq V] (E : Graph V)
    (e x y : Edge V) :
    xor (updateAt E e (!E e) x) (updateAt E e (!E e) y) =
      if (x = e ∧ y ≠ e) ∨ (x ≠ e ∧ y = e) then !(xor (E x) (E y))
      else xor (E x) (E y) := by
  by_cases hx : x = e <;> by_cases hy : y = e
  · subst x
    subst y
    cases E e <;> simp [updateAt]
  · subst x
    cases E e <;> cases hy' : E y <;> simp [updateAt, hy, hy']
  · subst y
    cases hx' : E x <;> cases E e <;> simp [updateAt, hx, hx']
  · simp [updateAt, hx, hy]

/-- Each bit flips when its two input positions contain exactly one occurrence of the changed edge. -/
theorem edge_flip_syndrome_locality {V : Type} [DecidableEq V] (E : Graph V)
    (e : Edge V) (f : Field V) (a b c : V) :
    let F := updateAt E e (!E e)
    let p := (a, b, c)
    let flips := fun (x y : Edge V) => (x = e ∧ y ≠ e) ∨ (x ≠ e ∧ y = e)
    (e ≠ (a, b) → e ≠ (b, c) → e ≠ (c, a) →
      observe F p = observe E p ∧ transport E F f p = f p) ∧
    (flips (a, b) (b, c) → observe F p 0 = !(observe E p 0)) ∧
    (flips (b, c) (c, a) → observe F p 1 = !(observe E p 1)) ∧
    (flips (c, a) (a, b) → observe F p 2 = !(observe E p 2)) := by
  dsimp only
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro hab hbc hca
    have obs : observe (updateAt E e (!E e)) (a, b, c) = observe E (a, b, c) := by
      funext i
      obtain ⟨i, hi⟩ := i
      match i with
      | 0 => simp [observe, updateAt, Ne.symm hab, Ne.symm hbc]
      | 1 => simp [observe, updateAt, Ne.symm hbc, Ne.symm hca]
      | 2 => simp [observe, updateAt, Ne.symm hca, Ne.symm hab]
      | n + 3 => omega
    refine ⟨obs, ?_⟩
    funext i
    have bit := congrFun obs i
    dsimp [transport, add]
    rw [bit]
    cases f (a, b, c) i <;> cases observe E (a, b, c) i <;> rfl
  · intro h
    exact (observe_edge_flip_bit E e (a, b) (b, c)).trans (ite_eq_left h)
  · intro h
    exact (observe_edge_flip_bit E e (b, c) (c, a)).trans (ite_eq_left h)
  · intro h
    exact (observe_edge_flip_bit E e (c, a) (a, b)).trans (ite_eq_left h)

end QBD.Ch04

#print axioms QBD.Ch04.transport_observation
#print axioms QBD.Ch04.transport_comp_and_involution
#print axioms QBD.Ch04.edge_flip_syndrome_locality
