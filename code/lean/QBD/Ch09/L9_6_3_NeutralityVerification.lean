import Std

namespace QBD.Ch09

theorem neutral_permutation_fixed (w₁ w₂ w₃ : Int) (h₁₂ : w₁ = w₂) (h₂₃ : w₂ = w₃)
    (neutral : w₁ + w₂ + w₃ = 0) : w₁ = 0 ∧ w₂ = 0 ∧ w₃ = 0 := by omega

theorem folded_writhe_and_mass (wPlus wMinus : Int) (foldCost massPerUnit : Nat)
    (opposite : wMinus = -wPlus) (hFold : 0 < foldCost) (hMass : 0 < massPerUnit) :
    wPlus + wMinus = 0 ∧ 0 < massPerUnit * foldCost :=
  ⟨by omega, Nat.mul_pos hMass hFold⟩

end QBD.Ch09
