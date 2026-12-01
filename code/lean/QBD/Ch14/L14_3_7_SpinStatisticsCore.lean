module

public import QBD.Ch14.L14_3_6_MicrocausalityCore

@[expose] public section

namespace QBD.Ch14

def spinParity (twoSpin : Nat) : Nat := twoSpin % 2

theorem spinParity_cases (n : Nat) : spinParity n = 0 ∨ spinParity n = 1 := by
  unfold spinParity
  omega

theorem spinParity_self_sign (n : Nat) :
    koszulSign (spinParity n) (spinParity n) = (-1 : Int) ^ spinParity n := by
  rcases spinParity_cases n with h | h <;> simp [h, koszulSign]

theorem spinParity_sign (n : Nat) : (-1 : Int) ^ spinParity n = (-1 : Int) ^ n := by
  have hn : n = 2 * (n / 2) + n % 2 := by omega
  calc
    (-1 : Int) ^ spinParity n = (-1 : Int) ^ (2 * (n / 2) + n % 2) := by
      rw [Int.pow_add, Int.pow_mul]
      simp [spinParity, Int.one_pow]
    _ = (-1 : Int) ^ n := congrArg (fun k : Nat => (-1 : Int) ^ k) hn.symm

theorem integer_spin_sign (n : Nat) : koszulSign (spinParity (2 * n)) (spinParity (2 * n)) = 1 := by
  rw [spinParity_self_sign, spinParity_sign, Int.pow_mul]
  simp [Int.one_pow]

theorem half_integer_spin_sign (n : Nat) :
    koszulSign (spinParity (2 * n + 1)) (spinParity (2 * n + 1)) = -1 := by
  rw [spinParity_self_sign, spinParity_sign, Int.pow_add, Int.pow_mul]
  simp [Int.one_pow]

end QBD.Ch14
