module

public import QBDMathlib.Ch07.L7_3_9_QuarkChargeSolutions

@[expose] public section

open QBD.Ch07

namespace QBDMathlib.Ch07

theorem electron_charge_normalization (scale : ℚ)
    (electron : scale * (totalWrithe (uniform (-1)) : ℚ) = -1) : scale = 1 / 3 := by
  norm_num [totalWrithe, uniform] at electron
  linarith

theorem charge_quantized (w : WritheVector) : ∃ n : Int, charge w = (n : ℚ) / 3 :=
  ⟨totalWrithe w, rfl⟩

theorem charge_integral_iff (w : WritheVector) :
    (∃ n : Int, charge w = (n : ℚ)) ↔ totalWrithe w % 3 = 0 := by
  constructor
  · rintro ⟨n, hn⟩
    have h : (totalWrithe w : ℚ) = 3 * (n : ℚ) := by
      dsimp only [charge] at hn
      linarith
    have equality : totalWrithe w = 3 * n := by exact_mod_cast h
    omega
  · intro divisible
    let n := totalWrithe w / 3
    have h : totalWrithe w = 3 * n := by dsimp [n]; omega
    refine ⟨n, ?_⟩
    rw [charge, h]
    push_cast
    ring

/-- The explicit unpaired selection has vanishing linear sum and a nonzero cubic sum. -/
theorem unpaired_charge_sums :
    let charges := (uniform 0 :: uniform (-1) :: (twoUnitOrbit 1 ++ unitOrbit (-1))).map charge
    charges.sum = 0 ∧ (charges.map (· ^ 3)).sum = -2 / 9 := by
  norm_num [charge, totalWrithe, unitOrbit, twoUnitOrbit, uniform, triplet]

theorem charge_shiftPlusOne (w : WritheVector) : charge (shiftPlusOne w) = charge w + 1 := by
  unfold charge totalWrithe shiftPlusOne
  push_cast
  ring

theorem charge_conjugate (w : WritheVector) : charge (conjugate w) = -charge w := by
  unfold charge totalWrithe conjugate
  push_cast
  ring

theorem generation_charge_neutrality :
    charge (uniform 0) + charge (uniform (-1)) + 3 * charge (triplet 1 1 0) +
      3 * charge (triplet (-1) 0 0) = 0 := by
  norm_num [charge_uniform, fractional_quark_charges.1, fractional_quark_charges.2.1]

/-- Pairing every label with its orientation reverse cancels the odd charge
moments, including after a common rescaling. -/
theorem conjugate_charge_sums (labels : List WritheVector) (scale : ℚ) :
    let charges := (labels ++ labels.map (fun w i => -w i)).map (fun w => scale * charge w)
    charges.sum = 0 ∧ (charges.map (· ^ 3)).sum = 0 := by
  have negCharge (w : WritheVector) : charge (fun i => -w i) = -charge w :=
    charge_conjugate w
  simp only [List.map_append, List.map_map, Function.comp_def, negCharge, List.sum_append]
  induction labels with
  | nil => simp
  | cons w tail ih =>
    simp only [List.map_cons, List.sum_cons]
    exact ⟨by linarith [ih.1], by linear_combination ih.2⟩

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.charge_integral_iff
#print axioms QBDMathlib.Ch07.charge_shiftPlusOne
#print axioms QBDMathlib.Ch07.charge_conjugate
#print axioms QBDMathlib.Ch07.generation_charge_neutrality
#print axioms QBDMathlib.Ch07.conjugate_charge_sums
