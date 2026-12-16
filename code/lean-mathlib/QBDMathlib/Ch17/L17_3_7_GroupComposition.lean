module

public import QBDMathlib.Ch17.GroupedPopulationDefs

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G B : Type*} [Fintype G] [Fintype B] [DecidableEq G] [DecidableEq B]

omit [DecidableEq G] in
theorem group_composition {g : G → B} {F H : Operator G → Operator G}
    {M N : Matrix B B ℂ}
    (hf : ∀ ρ, groupMass g (F ρ) = groupMass g ρ ᵥ* M)
    (hh : ∀ ρ, groupMass g (H ρ) = groupMass g ρ ᵥ* N) (ρ : Operator G) :
    groupMass g (H (F ρ)) = groupMass g ρ ᵥ* (M * N) := by
  rw [hh, hf, vecMul_vecMul]

theorem group_iteration {P : Table G G} {g : G → B} {M : Matrix B B ℂ}
    (h : ∀ Φ : TestedStep P, ∀ ρ, groupMass g (Φ.val.map ρ) = groupMass g ρ ᵥ* M)
    (xs : List (TestedStep P)) (ρ : Operator G) :
    groupMass g (evolve xs ρ) = groupMass g ρ ᵥ* (M ^ xs.length) := by
  induction xs generalizing ρ with
  | nil => simp [evolve]
  | cons Φ xs ih =>
    rw [List.length_cons, pow_succ']
    exact group_composition (h Φ) ih ρ

end
end QBDMathlib.Ch17

