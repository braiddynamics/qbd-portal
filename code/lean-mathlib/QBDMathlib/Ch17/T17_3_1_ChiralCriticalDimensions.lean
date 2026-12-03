module
public import QBDMathlib.Ch17.L17_3_2_RealCliffordTriality
public import QBDMathlib.Ch17.L17_3_3_TripartiteModeSpaceSaturation
public import QBDMathlib.Ch17.L17_3_5_SuperstringBRSTNilpotency
public import QBDMathlib.Ch17.L17_3_6_ChiralZeroPointEnergies
public import QBDMathlib.Ch17.L17_3_7_HeteroticLevelMatchingGSO
public import QBDMathlib.Ch17.L17_3_8_DiagonalCliffordPhasesTGate
@[expose] public section

namespace QBDMathlib.Ch17

theorem chiral_critical_dimensions (DL DR a : ℝ) :
    ((∀ m : ℕ, 1 ≤ m → bosonicCoefficient DL a m = 0) ∧
      ∀ r : ℝ, superCoefficient (DR * (3/2)) r = 0) ↔
    DL = 26 ∧ DR = 10 ∧ a = 1 := by
  rw [bosonic_coefficient_criterion]
  constructor
  · rintro ⟨⟨hL, ha⟩, hR⟩
    exact ⟨hL, (right_critical_dimension _).1
      ((super_spin_sector_criteria _).1.mp (hR (3/2))), ha⟩
  · rintro ⟨rfl, rfl, rfl⟩
    refine ⟨⟨rfl, rfl⟩, fun r => ?_⟩
    norm_num [superCoefficient]

theorem critical_intercepts_and_massless_levels (NL halfP2 : ℕ) :
    leftVacuumEnergy = -1 ∧ nsVacuumEnergy = -1/2 ∧ ramondVacuumEnergy = 0 ∧
    ((NL : ℝ) + halfP2 - 1 = 0 ↔
      (NL = 1 ∧ halfP2 = 0) ∨ (NL = 0 ∧ halfP2 = 1)) :=
  ⟨chiral_vacuum_energies.1, chiral_vacuum_energies.2.1, chiral_vacuum_energies.2.2,
    massless_left_levels NL halfP2⟩

end QBDMathlib.Ch17
