module

public import QBDMathlib.Ch09.L9_1_2_RankConditions

@[expose] public section

namespace QBDMathlib.Ch09

theorem lower_rank_exclusion {H : Type*} [AddCommGroup H] [Module ℝ H]
    [FiniteDimensional ℝ H] (h : Module.finrank ℝ H < 4) :
    ¬ ∃ φ : smCartan →ₗ[ℝ] H, Function.Injective φ :=
  fun ⟨φ, hφ⟩ => (Nat.not_le_of_lt h) (cartan_rank_bound φ hφ)

/-- The simple types below rank four, with the isomorphic labels B₂ and C₂
represented by B₂. The catalog is the low-rank classification input. -/
inductive LowerRankType
  | A₁ | A₂ | B₂ | G₂ | A₃ | B₃ | C₃

def LowerRankType.rank : LowerRankType → ℕ
  | .A₁ => 1
  | .A₂ | .B₂ | .G₂ => 2
  | .A₃ | .B₃ | .C₃ => 3

theorem LowerRankType.rank_lt_four (t : LowerRankType) : t.rank < 4 := by
  cases t <;> decide

theorem lower_rank_type_exclusion (t : LowerRankType)
    {H : Type*} [AddCommGroup H] [Module ℝ H] [FiniteDimensional ℝ H]
    (h : Module.finrank ℝ H = t.rank) :
    ¬ ∃ φ : smCartan →ₗ[ℝ] H, Function.Injective φ :=
  lower_rank_exclusion (h ▸ t.rank_lt_four)

end QBDMathlib.Ch09
