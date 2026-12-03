module
public import QBDMathlib.Ch17.Defs
@[expose] public section

namespace QBDMathlib.Ch17

def bcCharge (weight : ℝ) : ℝ := -2 * (6 * weight^2 - 6 * weight + 1)

theorem bc_wick_coefficient (weight : ℝ) :
    -(1-weight)^2 - weight^2 + 4*weight*(1-weight) = bcCharge weight / 2 := by
  unfold bcCharge
  ring

theorem bcCharge_two : bcCharge 2 = -26 := by norm_num [bcCharge]

theorem ghostJacobi (m n k : ℝ) :
    (m-n)*(m+n-k) + (n-k)*(n+k-m) + (k-m)*(k+m-n) = 0 := by ring

noncomputable def bosonicCoefficient (c a m : ℝ) : ℝ :=
  (c - 26) / 12 * (m^3 - m) + 2 * (a - 1) * m

theorem bosonic_coefficient_criterion (c a : ℝ) :
    (∀ m : ℕ, 1 ≤ m → bosonicCoefficient c a m = 0) ↔ c = 26 ∧ a = 1 := by
  constructor
  · intro h
    have h₁ := h 1 (by decide)
    have h₂ := h 2 (by decide)
    norm_num [bosonicCoefficient] at h₁ h₂
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩ m _
    simp [bosonicCoefficient]

end QBDMathlib.Ch17
