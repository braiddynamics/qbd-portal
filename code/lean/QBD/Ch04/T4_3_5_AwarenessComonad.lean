module

public import QBD.Ch04.L4_3_6_FunctorialityOfAwareness
public import QBD.Ch04.L4_3_7_NaturalityOfTransformations
public import QBD.Ch04.L4_3_8_AxiomSatisfaction
public import QBD.Ch04.L4_3_10_ComonadicPauliFrameTracking
public import QBD.Ch04.L4_3_9_AlgebraicRigidity

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem awareness_comonad {V A B C : Type} (E F G : Graph V)
    (k : A → B) (l : B → C) (x : A × Field V) :
    lift E E id x = x ∧
    lift F G l (lift E F k x) = lift E G (l ∘ k) x ∧
    extract (lift E F k x) = k (extract x) ∧
    duplicate (lift E F k x) = lift E F (lift E F k) (duplicate x) ∧
    extract (duplicate x) = x ∧ lift E E extract (duplicate x) = x ∧
    duplicate (duplicate x) = lift E E duplicate (duplicate x) ∧
    transport E F (observe E) = observe F :=
  ⟨lift_identity E x, lift_composition E F G k l x, extract_natural E F k x,
    duplicate_natural E F k x, counit_left x, counit_right E x, coassociative E x,
    transport_observation E F⟩

theorem awareness_rigid_tracking {n : Nat} (k : BitVector n → BitVector n) (u : BitVector n)
    (affine : IsAffineShift k u) (x : BitVector n) : k x = shiftOp u x ∧ k (k x) = x := by
  rw [affine_shift_uniquely_determined k u affine]
  exact ⟨rfl, comonad_shift_involution u x⟩

theorem awareness_comonad_field_rigidity {V : Type} [DecidableEq V] (E : Graph V)
    (e : Edge V) (T : Field V → Field V)
    (anchored : T (observe E) = observe (updateAt E e (!E e)))
    (equivariant : ∀ b c, T (add b c) = add (T b) c) (f : Field V) (a b c : V) :
    let F := updateAt E e (!E e)
    let p := (a, b, c)
    let flips := fun (x y : Edge V) => (x = e ∧ y ≠ e) ∨ (x ≠ e ∧ y = e)
    T = transport E F ∧
    (e ≠ (a, b) → e ≠ (b, c) → e ≠ (c, a) → observe F p = observe E p ∧ T f p = f p) ∧
    (flips (a, b) (b, c) → observe F p 0 = !(observe E p 0)) ∧
    (flips (b, c) (c, a) → observe F p 1 = !(observe E p 1)) ∧
    (flips (c, a) (a, b) → observe F p 2 = !(observe E p 2)) := by
  have unique := transport_unique_equivariant E _ T anchored equivariant
  refine ⟨unique, ?_⟩
  rw [unique]
  exact edge_flip_syndrome_locality E e f a b c

end QBD.Ch04

#print axioms QBD.Ch04.awareness_comonad
#print axioms QBD.Ch04.awareness_rigid_tracking
#print axioms QBD.Ch04.awareness_comonad_field_rigidity
