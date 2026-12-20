module

public import QBD.Ch09.Defs

@[expose] public section

namespace QBD.Ch09

theorem quadratic_torsional_cost (k : Int) (hk : k ≠ 0) :
    0 < k * k + (-k) * (-k) ∧ k * k + (-k) * (-k) = 2 * (k * k) := by
  have hp : 0 < k * k := by
    rcases Int.lt_or_gt_of_ne hk with h | h
    · exact Int.mul_pos_of_neg_of_neg h h
    · exact Int.mul_pos h h
  simp only [Int.neg_mul, Int.mul_neg, Int.neg_neg]
  omega

theorem neutral_permutation_fixed (w₁ w₂ w₃ : Int) (h₁₂ : w₁ = w₂) (h₂₃ : w₂ = w₃)
    (neutral : w₁ + w₂ + w₃ = 0) : w₁ = 0 ∧ w₂ = 0 ∧ w₃ = 0 := by omega

theorem folded_writhe_and_mass (wPlus wMinus : Int) (foldCost massPerUnit : Nat)
    (opposite : wMinus = -wPlus) (hFold : 0 < foldCost) (hMass : 0 < massPerUnit) :
    wPlus + wMinus = 0 ∧ 0 < massPerUnit * foldCost :=
  ⟨by omega, Nat.mul_pos hMass hFold⟩

theorem foldedBraid_opposite_neutral_singlet_massive (b : FoldedBraid) (massPerUnit : Nat)
    (opposite : ∀ i, b.minusSeg i = -b.plusSeg i)
    (uniform : b.plusSeg 0 = b.plusSeg 1 ∧ b.plusSeg 1 = b.plusSeg 2)
    (hFold : b.isNontrivial) (hMass : 0 < massPerUnit) :
    b.isNeutral ∧ b.isColorSinglet ∧ 0 < b.modeledMass massPerUnit := by
  refine ⟨?_, ?_, Nat.mul_pos hMass hFold⟩
  · unfold FoldedBraid.isNeutral FoldedBraid.netWrithe
    simp only [opposite]
    omega
  · unfold FoldedBraid.isColorSinglet
    simp only [opposite, Int.neg_inj]
    exact ⟨uniform, uniform⟩

theorem foldedBraid_minimal_complexity (b : FoldedBraid) (hFold : b.isNontrivial) :
    1 ≤ b.foldComplexity := hFold

theorem foldedBraid_minimal_witness :
    ∃ b : FoldedBraid, b.foldComplexity = 1 ∧ b.isNeutral ∧ b.isColorSinglet ∧ b.isNontrivial := by
  let b : FoldedBraid := ⟨fun _ => 1, fun _ => -1, 1⟩
  have hFold : b.isNontrivial := Nat.zero_lt_one
  obtain ⟨hNeutral, hSinglet, _⟩ :=
    foldedBraid_opposite_neutral_singlet_massive b 1 (fun _ => rfl) ⟨rfl, rfl⟩ hFold (by decide)
  exact ⟨b, rfl, hNeutral, hSinglet, hFold⟩

end QBD.Ch09
