module

public import QBD.Ch16.Defs

@[expose] public section

namespace QBD.Ch16

theorem fg_multipliers_negative {n d : Int} (hn : 0 < n) (hnd : n < d) :
    n * (n - d) < 0 ∧ n * (n - 2 * d) < 0 := by
  exact ⟨Int.mul_neg_of_pos_of_neg hn (by omega),
    Int.mul_neg_of_pos_of_neg hn (by omega)⟩

theorem fg_multipliers_ne_zero {n d : Int} (hn : 0 < n) (hnd : n < d) :
    n * (n - d) ≠ 0 ∧ n * (n - 2 * d) ≠ 0 := by
  obtain ⟨h₁, h₂⟩ := fg_multipliers_negative hn hnd
  exact ⟨by omega, by omega⟩

/-- At an odd subcritical index, a homogeneous source gives a zero coefficient. -/
theorem fg_odd_coefficients_vanish {A : Type u} [OfNat A 0] (d : Nat)
    (coeff source : Nat → A) (solve : Nat → A → A)
    (hzero : ∀ n, solve n 0 = 0)
    (hrec : ∀ n, n % 2 = 1 → n < d → coeff n = solve n (source n))
    (hsource : ∀ n, n % 2 = 1 → n < d →
      (∀ k, k < n → k % 2 = 1 → coeff k = 0) → source n = 0) :
    ∀ n, n % 2 = 1 → n < d → coeff n = 0 := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hodd hnd
    rw [hrec n hodd hnd, hsource n hodd hnd (fun k hk hko => ih k hk hko (by omega)), hzero]

end QBD.Ch16
