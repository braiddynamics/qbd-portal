module

public import QBDMathlib.Ch17.MarkedNetworkDefs

@[expose] public section

namespace QBDMathlib.Ch17.Marked
open Matrix
noncomputable section

inductive Node where
  | X | Y | Z | W | U
open Node

/-- Y's side is true. Complementary cuts give the same partition. -/
def side (r : Region) (relay : Bool) : Node → Bool
  | X => decide (k r = 0)
  | Y => true
  | Z => decide (k r = 1)
  | W => false
  | U => relay

structure Removal (n : ℕ) where
  xy : Bool
  yu : Finset (Fin n)
  uw : Finset (Fin 2)

variable {n : ℕ}

def cost (s : Removal n) := s.xy.toNat + s.yu.card + s.uw.card

inductive Link (s : Removal n) : Node → Node → Prop where
  | xy : s.xy = false → Link s X Y
  | yu : s.yu ≠ Finset.univ → Link s Y U
  | uw : s.uw ≠ Finset.univ → Link s U W

def Adj (s : Removal n) (x y : Node) := Link s x y ∨ Link s y x

def Separates (r : Region) (s : Removal n) :=
  ∀ x y, x ≠ U → y ≠ U → Relation.ReflTransGen (Adj s) x y →
    side r false x = side r false y

theorem whole {r : Region} {s : Removal n} (h : Separates r s) :
    s.yu = Finset.univ ∨ s.uw = Finset.univ := by
  by_contra! bad
  have p : Relation.ReflTransGen (Adj s) Y W :=
    .tail (.single (.inl (.yu bad.1))) (.inl (.uw bad.2))
  exact Bool.noConfusion (h Y W (by intro e; cases e) (by intro e; cases e) p)

theorem compulsory {r : Region} {s : Removal n} (h : Separates r s) :
    k r ≤ s.xy.toNat := by
  cases he : s.xy
  · have eq := h X Y (by intro e; cases e) (by intro e; cases e) (.single (.inl (.xy he)))
    cases r <;> simp [side, k] at *
  · cases r <;> decide

theorem coloring {r : Region} {s : Removal n} (t : Bool)
    (hc : ∀ x y, Link s x y → side r t x = side r t y) : Separates r s := by
  have same (x : Node) (hx : x ≠ U) : side r false x = side r t x := by
    cases x <;> first | rfl | contradiction
  intro x y hx hy p
  rw [same x hx, same y hy]
  clear hx hy
  induction p with
  | refl => rfl
  | tail _ e ih => exact ih.trans (e.elim (hc _ _) (fun b => (hc _ _ b).symm))

end
end QBDMathlib.Ch17.Marked

