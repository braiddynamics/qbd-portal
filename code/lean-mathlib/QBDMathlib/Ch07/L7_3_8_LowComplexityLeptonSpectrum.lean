module

public import QBDMathlib.Ch07.L7_3_7_FixedChargeUniqueness

@[expose] public section

open QBD.Ch07

namespace QBDMathlib.Ch07

def complexity (w : WritheVector) : Int := ∑ i, |w i|

theorem complexity_uniform (k : Int) : complexity (uniform k) = 3 * |k| := by
  simp [complexity, uniform]

theorem selected_charges (w : WritheVector) (fixed : PermutationFixed w)
    (cutoff : complexity w ≤ 3) : charge w = -1 ∨ charge w = 0 ∨ charge w = 1 := by
  obtain ⟨k, rfl⟩ := (fixed_configurations w).mp fixed
  rw [complexity_uniform] at cutoff
  have bound : |k| ≤ 1 := by omega
  have h := abs_le.mp bound
  have casesK : k = -1 ∨ k = 0 ∨ k = 1 := by omega
  rcases casesK with rfl | rfl | rfl <;> norm_num [charge_uniform]

theorem low_complexity_fixed_classification (w : WritheVector) :
    (PermutationFixed w ∧ complexity w ≤ 3) ↔
      w = uniform (-1) ∨ w = uniform 0 ∨ w = uniform 1 := by
  constructor
  · rintro ⟨fixed, cutoff⟩
    have h := selected_charges w fixed cutoff
    rcases h with h | h | h
    · exact .inl ((fixed_charge w (-1)).mp ⟨fixed, by simpa using h⟩)
    · exact .inr (.inl ((fixed_charge w 0).mp ⟨fixed, by simpa using h⟩))
    · exact .inr (.inr ((fixed_charge w 1).mp ⟨fixed, by simpa using h⟩))
  · rintro (rfl | rfl | rfl) <;>
      exact ⟨fun _ => rfl, by norm_num [complexity_uniform]⟩

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.complexity_uniform
#print axioms QBDMathlib.Ch07.selected_charges
#print axioms QBDMathlib.Ch07.low_complexity_fixed_classification
