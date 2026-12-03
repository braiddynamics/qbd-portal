module

public import Init.Grind.Ring.Basic

@[expose] public section

namespace QBD.Ch15

def listProd [Mul A] [OfNat A 1] : List A → A
  | [] => 1
  | a :: as => a * listProd as

abbrev GridPoint (L : Nat) := Fin L × Fin L

def GridStep (p q : GridPoint L) : Prop :=
  ((p.1.val + 1 = q.1.val ∨ q.1.val + 1 = p.1.val) ∧ p.2 = q.2) ∨
  (p.1 = q.1 ∧ (p.2.val + 1 = q.2.val ∨ q.2.val + 1 = p.2.val))

theorem gridStep_symm {p q : GridPoint L} (h : GridStep p q) : GridStep q p := by
  rcases h with ⟨h, e⟩ | ⟨e, h⟩
  · exact Or.inl ⟨h.symm, e.symm⟩
  · exact Or.inr ⟨e.symm, h.symm⟩

inductive Path (adj : V → V → Prop) : V → V → Nat → Prop
  | nil (p) : Path adj p p 0
  | cons : adj p q → Path adj q r n → Path adj p r (n + 1)

theorem Path.append {adj : V → V → Prop} (first : Path adj p q n)
    (second : Path adj q r m) : Path adj p r (n + m) := by
  induction first with
  | nil => simpa using second
  | cons edge _ ih => simpa [Nat.succ_add] using Path.cons edge (ih second)

def Shortest (adj : V → V → Prop) (p q : V) (n : Nat) : Prop :=
  Path adj p q n ∧ ∀ m, Path adj p q m → n ≤ m

end QBD.Ch15
