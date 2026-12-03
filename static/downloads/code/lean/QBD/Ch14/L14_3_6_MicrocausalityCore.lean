module

public import QBD.Ch14.Defs

@[expose] public section

namespace QBD.Ch14

def GraphSpacelike {V : Type} (G : QBD.Ch11.CausalGraph V) (u v : V) : Prop :=
  u ≠ v ∧ ¬ CausalOrder G u v ∧ ¬ CausalOrder G v u

theorem graphSpacelike_symm {V : Type} {G : QBD.Ch11.CausalGraph V} {u v : V}
    (h : GraphSpacelike G u v) : GraphSpacelike G v u :=
  ⟨Ne.symm h.1, h.2.2, h.2.1⟩

theorem graphSpacelike_iff_no_paths {V : Type} (G : QBD.Ch11.CausalGraph V) (u v : V) :
    GraphSpacelike G u v ↔ (¬ ∃ n, G.DirPath u v n) ∧ (¬ ∃ n, G.DirPath v u n) := by
  have notPath {x y : V} (hne : x ≠ y) (horder : ¬ CausalOrder G x y) :
      ¬ ∃ n, G.DirPath x y n := by
    rintro ⟨n, path⟩
    cases path with
    | nil => exact hne rfl
    | cons edge tail => exact horder ⟨_, Nat.zero_lt_succ _, .cons edge tail⟩
  constructor
  · intro h
    exact ⟨notPath h.1 h.2.1, notPath (Ne.symm h.1) h.2.2⟩
  · rintro ⟨huv, hvu⟩
    exact ⟨fun h => by subst v; exact huv ⟨0, .nil u⟩,
      fun ⟨n, _, path⟩ => huv ⟨n, path⟩, fun ⟨n, _, path⟩ => hvu ⟨n, path⟩⟩

def koszulSign (p q : Nat) : Int := (-1) ^ (p * q)

theorem koszulSign_mul_self (p q : Nat) : koszulSign p q * koszulSign p q = 1 := by
  unfold koszulSign
  rw [← Int.pow_add, ← Nat.two_mul, Int.pow_mul]
  exact Int.one_pow

class UnitalOperatorMul (A : Type) extends Mul A, OfNat A 1 where
  unit_mul : ∀ a : A, 1 * a = a
  mul_unit : ∀ a : A, a * 1 = a

attribute [simp] UnitalOperatorMul.unit_mul UnitalOperatorMul.mul_unit

/-- A signed pure tensor of homogeneous operators. The sign is stored separately
from the two factor operators so the model needs only the Core monoid operations. -/
structure SignedPureTensor (A B : Type) where
  coeff : Int
  left : A
  right : B
  leftDegree : Nat
  rightDegree : Nat

namespace SignedPureTensor

def pure (a : A) (b : B) (p q : Nat) : SignedPureTensor A B :=
  ⟨1, a, b, p, q⟩

def scale (s : Int) (x : SignedPureTensor A B) : SignedPureTensor A B :=
  {x with coeff := s * x.coeff}

def comp [Mul A] [Mul B] (x y : SignedPureTensor A B) : SignedPureTensor A B :=
  ⟨x.coeff * y.coeff * koszulSign x.rightDegree y.leftDegree,
    x.left * y.left, x.right * y.right, x.leftDegree + y.leftDegree,
    x.rightDegree + y.rightDegree⟩

instance [Mul A] [Mul B] : Mul (SignedPureTensor A B) := ⟨comp⟩

theorem pure_mul [Mul A] [Mul B] (a c : A) (b d : B) (p q r s : Nat) :
    pure a b p q * pure c d r s =
      scale (koszulSign q r) (pure (a * c) (b * d) (p + r) (q + s)) := by
  change comp _ _ = _
  simp [comp, pure, scale]

theorem disjoint_supercommute [UnitalOperatorMul A] [UnitalOperatorMul B] (a : A) (b : B) (p q : Nat) :
    pure a 1 p 0 * pure 1 b 0 q =
      scale (koszulSign p q) (pure 1 b 0 q * pure a 1 p 0) := by
  rw [pure_mul, pure_mul]
  simp [pure, scale, koszulSign_mul_self, show koszulSign q p = koszulSign p q by
    simp [koszulSign, Nat.mul_comm], show koszulSign 0 0 = 1 by decide]

theorem disjoint_even_commute [UnitalOperatorMul A] [UnitalOperatorMul B] (a : A) (b : B) (q : Nat) :
    pure a 1 0 0 * pure 1 b 0 q = pure 1 b 0 q * pure a 1 0 0 := by
  rw [disjoint_supercommute]
  cases (pure 1 b 0 q * pure a 1 0 0)
  simp [koszulSign, scale]

end SignedPureTensor
end QBD.Ch14
