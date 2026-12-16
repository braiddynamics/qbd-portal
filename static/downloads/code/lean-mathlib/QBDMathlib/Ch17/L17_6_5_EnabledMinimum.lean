module

public import QBDMathlib.Ch17.L17_6_4_Separator

@[expose] public section

namespace QBDMathlib.Ch17.Marked
open Matrix
noncomputable section

def candidate (n : ℕ) (r : Region) (t : Bool) : Removal n :=
  ⟨decide (k r = 1), if t then ∅ else Finset.univ, if t then Finset.univ else ∅⟩

theorem feasible (n : ℕ) (r : Region) (t : Bool) : Separates r (candidate n r t) := by
  apply coloring t
  intro x y e
  cases e with
  | xy h => cases r <;> simp [candidate, side, k] at *
  | yu h => cases t <;> simp [candidate, side] at *
  | uw h => cases t <;> simp [candidate, side] at *

theorem price (n : ℕ) (r : Region) (t : Bool) :
    cost (candidate n r t) = k r + (if t then 2 else n) := by
  cases t <;> cases r <;> simp [cost, candidate, k]

theorem minimum (n : ℕ) (r : Region) :
    IsLeast (cost '' {s : Removal n | Separates r s}) (k r + min n 2) := by
  constructor
  · by_cases h : n ≤ 2
    · exact ⟨_, feasible n r false, by simp [price, min_eq_left h]⟩
    · exact ⟨_, feasible n r true, by simp [price, min_eq_right (le_of_not_ge h)]⟩
  · rintro _ ⟨s, hs, rfl⟩
    change Separates r s at hs
    have := compulsory hs
    unfold cost
    rcases whole hs with h | h <;> rw [h, Finset.card_univ, Fintype.card_fin] <;> omega

def enabled (g : Label) := 1 + 2 * (closed g).toNat

theorem enabled_minimum (r : Region) (g : Label) :
    IsLeast (cost '' {s : Removal (enabled g) | Separates r s}) (lanes r g) := by
  have h := minimum (enabled g) r
  unfold enabled at *
  unfold lanes
  revert h
  cases closed g <;> exact id

theorem strict_switch (r : Region) (g : Label) :
    cost (candidate (enabled g) r (closed g)) <
      cost (candidate (enabled g) r (!(closed g))) := by
  rw [price, price]
  unfold enabled
  cases closed g <;> simp

theorem rival_tie (r : Region) : cost (candidate 2 r false) = cost (candidate 2 r true) := by
  simp [price]

end
end QBDMathlib.Ch17.Marked
