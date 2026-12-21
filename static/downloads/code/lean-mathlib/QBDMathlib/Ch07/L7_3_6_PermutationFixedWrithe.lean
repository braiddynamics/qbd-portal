module

public import QBDMathlib.Ch07.Defs
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Logic.Equiv.Basic

@[expose] public section

open QBD.Ch07

namespace QBDMathlib.Ch07

def permute (σ : Equiv.Perm (Fin 3)) (w : WritheVector) : WritheVector :=
  fun i => w (σ.symm i)

def PermutationFixed (w : WritheVector) : Prop := ∀ σ, permute σ w = w

/-- Fixed configurations are precisely the constant writhe vectors. -/
theorem fixed_configurations (w : WritheVector) :
    PermutationFixed w ↔ ∃ k : Int, w = uniform k := by
  constructor
  · intro h
    refine ⟨w 0, ?_⟩
    funext i
    have hs := congrFun (h (Equiv.swap (0 : Fin 3) i)) i
    simpa [permute, uniform] using hs.symm
  · rintro ⟨k, rfl⟩ σ
    rfl

theorem total_writhe_eq_sum (w : WritheVector) : totalWrithe w = ∑ i, w i := by
  simp [totalWrithe, Fin.sum_univ_succ, add_assoc]

theorem charge_permutation_invariant (σ : Equiv.Perm (Fin 3)) (w : WritheVector) :
    charge (permute σ w) = charge w := by
  unfold charge
  rw [total_writhe_eq_sum, total_writhe_eq_sum]
  exact congrArg (fun n : Int => (n : ℚ) / 3) (Equiv.sum_comp σ.symm w)

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.fixed_configurations
#print axioms QBDMathlib.Ch07.total_writhe_eq_sum
#print axioms QBDMathlib.Ch07.charge_permutation_invariant
