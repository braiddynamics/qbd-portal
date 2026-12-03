module
public import Init
@[expose] public section

namespace QBD.Ch16

/-- A directed map with a specified reverse map. No inverse laws are built in. -/
structure AdjointPair (A : Type u) (B : Type v) where
  forward : A → B
  backward : B → A

namespace AdjointPair

def adjoint (w : AdjointPair A B) : AdjointPair B A := ⟨w.backward, w.forward⟩

def identity (A : Type u) : AdjointPair A A := ⟨id, id⟩

def comp (v : AdjointPair B C) (w : AdjointPair A B) : AdjointPair A C :=
  ⟨v.forward ∘ w.forward, w.backward ∘ v.backward⟩

def IsIsometry (w : AdjointPair A B) : Prop := ∀ x, w.backward (w.forward x) = x

end AdjointPair

def colorChange (x y : Bool) : Nat := if x = y then 0 else 1

def sumOver (xs : List A) (f : A → Nat) : Nat := (xs.map f).sum

theorem sumOver_add (xs : List A) (f g : A → Nat) :
    sumOver xs (fun x => f x + g x) = sumOver xs f + sumOver xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [sumOver, List.map_cons, List.sum_cons] at ih ⊢
    omega

theorem sumOver_congr (xs : List A) {f g : A → Nat} (h : ∀ x ∈ xs, f x = g x) :
    sumOver xs f = sumOver xs g := congrArg List.sum (List.map_congr_left h)

theorem sumOver_const (xs : List A) (n : Nat) :
    sumOver xs (fun _ => n) = xs.length * n := by
  induction xs with
  | nil => simp [sumOver]
  | cons x xs ih =>
    simp only [sumOver, List.map_cons, List.sum_cons, List.length_cons] at ih ⊢
    rw [ih, Nat.add_mul, Nat.one_mul, Nat.add_comm]

theorem sumOver_swap (xs : List A) (ys : List B) (f : A → B → Nat) :
    sumOver xs (fun x => sumOver ys (f x)) = sumOver ys (fun y => sumOver xs (fun x => f x y)) := by
  induction xs with
  | nil =>
    change 0 = sumOver ys (fun _ => 0)
    simp [sumOver_const]
  | cons x xs ih =>
    change sumOver ys (f x) + sumOver xs (fun z => sumOver ys (f z)) =
      sumOver ys (fun y => f x y + sumOver xs (fun z => f z y))
    rw [sumOver_add, ih]

theorem sumOver_countP (xs : List A) (p : A → Bool) :
    sumOver xs (fun x => if p x then 1 else 0) = xs.countP p := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change (if p x then 1 else 0) + sumOver xs (fun x => if p x then 1 else 0) =
      (x :: xs).countP p
    rw [ih]
    cases hp : p x <;> simp [hp, Nat.add_comm]

end QBD.Ch16
