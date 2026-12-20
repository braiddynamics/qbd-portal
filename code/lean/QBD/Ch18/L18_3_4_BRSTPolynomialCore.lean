module

public import QBD.Ch18.Defs
public import Lean

@[expose] public section

namespace QBD.Ch18

theorem ghostCharge_two : ghostCharge 2 = -26 := rfl

theorem cubicGhost_jacobi (m n k : Int) :
    (m-n)*(m+n-k) + (n-k)*(n+k-m) + (k-m)*(k+m-n) = 0 := by
  grind

theorem bosonicAnomaly_vanishes (c a : Int) :
    (∀ m : Int, 1 ≤ m → bosonicAnomaly c a m = 0) ↔ c = 26 ∧ a = 1 := by
  constructor
  · intro h
    have h₁ := h 1 (by decide)
    have h₂ := h 2 (by decide)
    unfold bosonicAnomaly at h₁ h₂
    change (c - 26) * 0 + 24 * (a - 1) * 1 = 0 at h₁
    change (c - 26) * 6 + 24 * (a - 1) * 2 = 0 at h₂
    omega
  · rintro ⟨rfl, rfl⟩ m _
    simp [bosonicAnomaly]

theorem superghost_charge : twiceSuperghostCharge 3 = 2 * 11 := rfl

theorem combinedGhost_charge : ghostCharge 2 + 11 = -15 := rfl

theorem rightDimension (D : Int) : 3 * D = 2 * 15 ↔ D = 10 := by omega

end QBD.Ch18
