module

public import QBDMathlib.Ch07.L7_3_4_GaugeSymmetry
public import QBDMathlib.Ch07.L7_3_5_ConservationOfTotalWrithe
public import QBDMathlib.Ch07.L7_3_6_PermutationFixedWrithe
public import QBDMathlib.Ch07.L7_3_7_FixedChargeUniqueness
public import QBDMathlib.Ch07.L7_3_8_LowComplexityLeptonSpectrum
public import QBDMathlib.Ch07.L7_3_9_QuarkChargeSolutions
public import QBDMathlib.Ch07.L7_3_10_ChargeNormalization

@[expose] public section

open QBD.Ch07

namespace QBDMathlib.Ch07

/-- Integer and fractional eigencharges follow from the selected writhe labels.
A writhe-preserving evolution respects the same global phase grading. -/
theorem emergence_of_electric_charge (w : WritheVector) (angle : ℝ)
    (kernel : WritheVector → WritheVector → ℂ)
    (preserves : ∀ out input, totalWrithe out ≠ totalWrithe input → kernel out input = 0) :
    ((∃ n : Int, charge w = (n : ℚ)) ↔ totalWrithe w % 3 = 0) ∧
    (∀ k : Int, (PermutationFixed w ∧ charge w = k) ↔ w = uniform k) ∧
    (PermutationFixed w → complexity w ≤ 3 → charge w = -1 ∨ charge w = 0 ∨ charge w = 1) ∧
    charge (triplet (-1) 0 0) = -1 / 3 ∧ charge (triplet 1 1 0) = 2 / 3 ∧
    (∀ source target amount, charge (transferTwist w source target amount) = charge w) ∧
    (∀ out input, (writhePhase angle out : ℂ) * kernel out input *
      ((writhePhase angle input)⁻¹ : Circle) = kernel out input) :=
  ⟨charge_integral_iff w, fixed_charge w, selected_charges w, fractional_quark_charges.1,
    fractional_quark_charges.2.1, local_transfer_charge_conserved w, gauge_symmetry angle kernel preserves⟩

/-- In the capped sectors, minimizing the down-label cost selects the
single-unit orbit, while every up label belongs to the two-unit orbit. -/
theorem selected_quark_sectors (down up : WritheVector)
    (downCap : UnitCapped down) (upCap : UnitCapped up)
    (downWrithe : totalWrithe down = -1) (upWrithe : totalWrithe up = 2) :
    (writheComplexity down = 1 ↔ down ∈ unitOrbit (-1)) ∧
    up ∈ twoUnitOrbit 1 ∧ writheComplexity up = 2 ∧
    charge down = -1 / 3 ∧ charge up = 2 / 3 := by
  have upOrbit := (capped_two_writhe_orbit up (s := 1) (.inl rfl)).mp
    ⟨upCap, by simpa using upWrithe⟩
  refine ⟨?_, upOrbit, two_unit_complexity up (.inl rfl) upOrbit, ?_, ?_⟩
  · obtain ⟨one, cost⟩ | ⟨_, cost⟩ :=
      capped_unit_minimum down (.inr rfl) downCap downWrithe
    · exact ⟨fun _ => one, fun _ => cost⟩
    · constructor
      · omega
      · intro one
        have downMin : writheComplexity down = 1 := by
          simp only [unitOrbit, List.mem_cons, List.not_mem_nil, or_false] at one
          rcases one with rfl | rfl | rfl <;> rfl
        exact downMin
  · norm_num [charge, downWrithe]
  · norm_num [charge, upWrithe]

/-- The selected fractional sectors are characterized by global minima
on the full lattice of integer ribbon labels. -/
theorem unbounded_quark_sector_minima (w : WritheVector) {s : Int} (sign : s = 1 ∨ s = -1) :
    (totalWrithe w = s →
      (1 ≤ writheComplexity w ∧ (writheComplexity w = 1 ↔ w ∈ unitOrbit s)) ∧
      (1 ≤ quadEnergy w ∧ (quadEnergy w = 1 ↔ w ∈ unitOrbit s))) ∧
    (totalWrithe w = 2 * s → 2 ≤ quadEnergy w ∧ (quadEnergy w = 2 ↔ w ∈ twoUnitOrbit s)) ∧
    writheComplexity (triplet (2 * s) 0 0) = 2 ∧ quadEnergy (triplet (2 * s) 0 0) = 4 :=
  ⟨fun total => ⟨global_unit_writhe_min_complexity w sign total,
      global_unit_writhe_min_quad w sign total⟩,
    global_two_writhe_min_quad w sign, double_coordinate_costs sign⟩

/-- Orbit sizes, doublet shifts, and conjugation for the selected generation labels. -/
theorem first_generation_quantum_numbers :
    (∀ k : Int, (s3Orbit (uniform k)).card = 1) ∧
    (∀ s : Int, s = 1 ∨ s = -1 → ∀ w : WritheVector,
      (w ∈ unitOrbit s → (s3Orbit w).card = 3) ∧
      (w ∈ twoUnitOrbit s → (s3Orbit w).card = 3)) ∧
    shiftPlusOne (uniform (-1)) = uniform 0 ∧
    (∀ w : WritheVector, w ∈ unitOrbit (-1) ↔ shiftPlusOne w ∈ twoUnitOrbit 1) ∧
    (∀ w : WritheVector, charge (shiftPlusOne w) = charge w + 1 ∧
      charge (conjugate w) = -charge w ∧ quadEnergy (conjugate w) = quadEnergy w ∧
      (s3Orbit (conjugate w)).card = (s3Orbit w).card) :=
  ⟨singlet_orbit_card, fun _ sign w => ⟨unit_orbit_card sign w, two_unit_orbit_card sign w⟩,
    shiftPlusOne_lepton_doublet, shiftPlusOne_quark_doublet,
    fun w => ⟨charge_shiftPlusOne w, charge_conjugate w, quadEnergy_conjugate w, s3Orbit_card_conjugate w⟩⟩

/-- The generation charge sum weighted by the actual finite orbit sizes. -/
theorem generation_orbit_weighted_neutrality :
    ((s3Orbit (uniform 0)).card : ℚ) * charge (uniform 0) +
    ((s3Orbit (uniform (-1))).card : ℚ) * charge (uniform (-1)) +
    ((s3Orbit (triplet 1 1 0)).card : ℚ) * charge (triplet 1 1 0) +
    ((s3Orbit (triplet (-1) 0 0)).card : ℚ) * charge (triplet (-1) 0 0) = 0 := by
  rw [singlet_orbit_card, singlet_orbit_card,
    two_unit_orbit_card (.inl rfl) (triplet 1 1 0) (by simp [twoUnitOrbit]),
    unit_orbit_card (.inr rfl) (triplet (-1) 0 0) (by simp [unitOrbit])]
  simpa only [Nat.cast_one, Nat.cast_ofNat, one_mul] using generation_charge_neutrality

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.emergence_of_electric_charge
#print axioms QBDMathlib.Ch07.selected_quark_sectors
#print axioms QBDMathlib.Ch07.unbounded_quark_sector_minima
#print axioms QBDMathlib.Ch07.first_generation_quantum_numbers
#print axioms QBDMathlib.Ch07.generation_orbit_weighted_neutrality
