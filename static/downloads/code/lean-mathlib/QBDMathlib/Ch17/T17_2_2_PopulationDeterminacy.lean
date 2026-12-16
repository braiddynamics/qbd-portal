module

public import QBDMathlib.Ch17.L17_2_5_SingleOverlap
public import QBDMathlib.Ch17.L17_2_7_MeasurePrepare
public import QBDMathlib.Ch17.L17_2_8_Superposition

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G Y : Type*} [Fintype G] [Fintype Y] [DecidableEq G]

theorem two_shared_witness {P : Table G Y} {i j : G} {y w : Y}
    (hij : i ≠ j) (hyw : y ≠ w) (hy : Shared P i j y) (hw : Shared P i j w) :
    ∃ Φ Ψ : Channel G Y, Calibrated P Φ ∧ Calibrated P Ψ ∧
      IsDensity (equalPair i j) ∧ Φ.map (equalPair i j) y y ≠ Ψ.map (equalPair i j) y y := by
  classical
  obtain ⟨t, ht, h⟩ := opposite_perturbations hij hyw hy hw
  obtain ⟨Φ, hΦ, eΦ⟩ := realize_measurement h
  obtain ⟨Ψ, hΨ, eΨ⟩ := realize_measurement (diagonal_measurement P)
  refine ⟨Φ, Ψ, hΦ, hΨ, equal_pair_density hij, ?_⟩
  rw [channel_population, channel_population, eΦ, eΨ, superposition_shift P hij hyw]
  simp [ht.ne']

theorem population_determinacy (P : Table G Y) :
    PopulationDetermined P ↔ SingleOverlap P := by
  constructor
  · intro h i j hij y w hy hw
    by_contra hyw
    obtain ⟨Φ, Ψ, hΦ, hΨ, hρ, hn⟩ := two_shared_witness hij hyw hy hw
    exact hn (h Φ Ψ hΦ hΨ _ hρ y)
  · intro hs Φ Ψ hΦ hΨ ρ _ y
    rw [forced_population hΦ hs, forced_population hΨ hs]

end
end QBDMathlib.Ch17
