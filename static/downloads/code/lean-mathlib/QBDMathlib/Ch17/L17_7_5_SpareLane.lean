module

public import QBDMathlib.Ch17.RelayDefs

@[expose] public section
namespace QBDMathlib.Ch17.Relay
open Matrix Marked QBDMathlib.Ch16.Cut
open scoped Kronecker
noncomputable section

/-- Counts of Y→U, U→Y and U→W binary transmissions per encoding. -/
def directions (g : Label) : ℕ × ℕ × ℕ :=
  let n := 1 + (closed g).toNat
  (n,(closed g).toNat,n + (!closed g).toNat)

theorem spare (g : Label) :
    (directions g).1 + (directions g).2.1 = enabled g ∧
    (directions g).2.2 = 2 ∧
    (if closed g then enabled g else 2) = min (enabled g) 2 + 1 := by
  unfold directions enabled
  cases closed g <;> decide

theorem forward_obstruction (g : Label) (h : closed g = true) :
    (directions g).2.1 ≠ 0 := by simp [directions,h]

theorem match_minimum (r : Region) (g : Label) :
    cost (candidate (enabled g) r (onY r == holds r g)) <
      cost (candidate (enabled g) r (!(onY r == holds r g))) := by
  have he : (onY r == holds r g) = closed g := by
    unfold holds
    cases onY r <;> cases closed g <;> decide
  rw [he]
  exact strict_switch r g
end
end QBDMathlib.Ch17.Relay
