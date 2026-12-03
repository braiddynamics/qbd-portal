module

public import Std

@[expose] public section

namespace QBD.Ch12

def sobolevOrder (s₀ m : Nat) : Nat := s₀ + 2 * m

theorem sobolevOrder_succ (s₀ m : Nat) :
    sobolevOrder s₀ (m + 1) = sobolevOrder s₀ m + 2 := by
  unfold sobolevOrder
  omega

theorem exists_sobolevOrder_gt (s₀ k : Nat) :
    ∃ m, k + 2 < sobolevOrder s₀ m := by
  refine ⟨k + 2, ?_⟩
  unfold sobolevOrder
  omega

end QBD.Ch12
