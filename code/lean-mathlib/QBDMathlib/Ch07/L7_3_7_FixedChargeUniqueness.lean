module

public import QBDMathlib.Ch07.L7_3_6_PermutationFixedWrithe

@[expose] public section

open QBD.Ch07

namespace QBDMathlib.Ch07

theorem charge_uniform (k : Int) : charge (uniform k) = k := by
  unfold charge totalWrithe uniform
  push_cast
  ring

/-- A fixed label of integer charge k is exactly the constant vector k. -/
theorem fixed_charge (w : WritheVector) (k : Int) :
    (PermutationFixed w ∧ charge w = k) ↔ w = uniform k := by
  constructor
  · rintro ⟨fixed, selected⟩
    obtain ⟨a, rfl⟩ := (fixed_configurations w).mp fixed
    have h : (a : ℚ) = (k : ℚ) := by simpa [charge_uniform] using selected
    have same : a = k := by exact_mod_cast h
    rw [same]
  · rintro rfl
    exact ⟨(fixed_configurations (uniform k)).mpr ⟨k, rfl⟩, charge_uniform k⟩

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.charge_uniform
#print axioms QBDMathlib.Ch07.fixed_charge
