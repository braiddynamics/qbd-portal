module

public import QBD.Ch15.Defs

@[expose] public section

namespace QBD.Ch15

open Lean.Grind

def commutator [Mul A] [Sub A] (a b : A) : A := a * b - b * a

def chsh [Mul A] [Add A] [Sub A] (a₁ a₂ b₁ b₂ : A) :=
  a₁ * (b₁ + b₂) + a₂ * (b₁ - b₂)

theorem landau_identity [Ring A] (a₁ a₂ b₁ b₂ : A)
    (ha₁ : a₁ * a₁ = 1) (ha₂ : a₂ * a₂ = 1)
    (hb₁ : b₁ * b₁ = 1) (hb₂ : b₂ * b₂ = 1)
    (h₁₁ : a₁ * b₁ = b₁ * a₁) (h₁₂ : a₁ * b₂ = b₂ * a₁)
    (h₂₁ : a₂ * b₁ = b₁ * a₂) (h₂₂ : a₂ * b₂ = b₂ * a₂) :
    chsh a₁ a₂ b₁ b₂ * chsh a₁ a₂ b₁ b₂ =
      4 * 1 - commutator a₁ a₂ * commutator b₁ b₂ := by
  let p := b₁ + b₂
  let q := b₁ - b₂
  have p₁ : p * a₁ = a₁ * p := by
    dsimp [p]
    simp only [Semiring.right_distrib, Semiring.left_distrib, ← h₁₁, ← h₁₂]

  have p₂ : p * a₂ = a₂ * p := by
    dsimp [p]
    simp only [Semiring.right_distrib, Semiring.left_distrib, ← h₂₁, ← h₂₂]

  have q₁ : q * a₁ = a₁ * q := by
    dsimp [q]
    simp only [Ring.sub_eq_add_neg, Semiring.right_distrib, Semiring.left_distrib,
      Ring.neg_mul, Ring.mul_neg, ← h₁₁, ← h₁₂]
  have q₂ : q * a₂ = a₂ * q := by
    dsimp [q]
    simp only [Ring.sub_eq_add_neg, Semiring.right_distrib, Semiring.left_distrib,
      Ring.neg_mul, Ring.mul_neg, ← h₂₁, ← h₂₂]
  have pair (a x b y : A) (h : x * b = b * x) :
      (a * x) * (b * y) = (a * b) * (x * y) := by
    simp only [Semiring.mul_assoc]
    rw [← Semiring.mul_assoc x b, h, Semiring.mul_assoc]
  have pp : p * p = (1 + 1) + (b₁ * b₂ + b₂ * b₁) := by
    dsimp [p]
    simp only [Semiring.right_distrib, Semiring.left_distrib, hb₁, hb₂]
    grind

  have qq : q * q = (1 + 1) - (b₁ * b₂ + b₂ * b₁) := by
    dsimp [q]
    simp only [Ring.sub_eq_add_neg, Semiring.right_distrib, Semiring.left_distrib,
      Ring.neg_mul, Ring.mul_neg, hb₁, hb₂]
    grind
  have pq : p * q = -commutator b₁ b₂ := by
    dsimp [p, q, commutator]
    simp only [Ring.sub_eq_add_neg, Semiring.right_distrib, Semiring.left_distrib,
      Ring.mul_neg, hb₁, hb₂]
    grind
  have qp : q * p = commutator b₁ b₂ := by
    dsimp [p, q, commutator]
    simp only [Ring.sub_eq_add_neg, Semiring.right_distrib, Semiring.left_distrib,
      Ring.neg_mul, hb₁, hb₂]
    grind
  change (a₁ * p + a₂ * q) * (a₁ * p + a₂ * q) = _
  rw [Semiring.right_distrib (a₁ * p) (a₂ * q),
    Semiring.left_distrib (a₁ * p), Semiring.left_distrib (a₂ * q),
    pair _ _ _ _ p₁, pair _ _ _ _ p₂, pair _ _ _ _ q₁, pair _ _ _ _ q₂,
    ha₁, ha₂, Semiring.one_mul, Semiring.one_mul, pp, qq, pq, qp]
  have four : (4 : A) = (1 + 1) + (1 + 1) := by
    have two : (2 : A) = 1 + 1 := Semiring.ofNat_add 1 1
    rw [← two]
    exact Semiring.ofNat_add 2 2
  rw [four, Semiring.mul_one]
  simp only [commutator, Ring.sub_eq_add_neg, Ring.mul_neg, Semiring.right_distrib, Ring.neg_mul]
  grind

end QBD.Ch15
