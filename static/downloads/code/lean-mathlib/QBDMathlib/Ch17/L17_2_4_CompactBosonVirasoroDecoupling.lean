module
public import QBDMathlib.Ch17.Defs
@[expose] public section

namespace QBDMathlib.Ch17

theorem compact_halfSum (R α n w : ℝ) :
    (pLeft R α n w ^ 2 + pRight R α n w ^ 2) / 2 = compactMass R α n w := by
  unfold pLeft pRight compactMass
  ring

theorem compact_difference (R α n w : ℝ) (hR : R ≠ 0) (hα : α ≠ 0) :
    α / 4 * (pLeft R α n w ^ 2 - pRight R α n w ^ 2) = n * w := by
  unfold pLeft pRight
  field_simp
  ring

theorem virasoro_decoupling (R α n w m left right : ℝ) (hR : R ≠ 0) (hα : α ≠ 0) :
    (-α * m / 4 + α * pLeft R α n w ^ 2 / 4 + left = 0 ∧
      -α * m / 4 + α * pRight R α n w ^ 2 / 4 + right = 0) ↔
      m = massSquared R α n w left right ∧ n * w + left - right = 0 := by
  have hs := compact_halfSum R α n w
  have hd := compact_difference R α n w hR hα
  have hm : α * massSquared R α n w left right =
      α * compactMass R α n w + 2 * (left + right) := by
    unfold massSquared
    field_simp
  constructor
  · rintro ⟨h₁, h₂⟩
    refine ⟨mul_left_cancel₀ hα ?_, by linarith only [h₁, h₂, hd]⟩
    rw [hm]
    nlinarith only [h₁, h₂, congrArg (fun x => α * x) hs]
  · rintro ⟨rfl, h⟩
    have hs' := congrArg (fun x => α * x) hs
    constructor <;> nlinarith only [hm, hs', hd, h]

end QBDMathlib.Ch17
