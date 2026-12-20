module

public import QBD.Core.Walk
public import QBDMathlib.Ch08.Defs
public import Mathlib.Analysis.Complex.Circle

@[expose] public section

namespace QBDMathlib.Ch08

noncomputable def fluxPotential (segments : Nat) (excess : ℝ) : ℝ := (segments : ℝ) * excess

theorem flux_tube_confinement (segments : Nat) {segmentLength excess : ℝ}
    (lengthPos : 0 < segmentLength) (excessPos : 0 < excess) :
    fluxPotential segments excess = (excess / segmentLength) * ((segments : ℝ) * segmentLength) ∧
    0 < excess / segmentLength := by
  refine ⟨?_, div_pos excessPos lengthPos⟩
  unfold fluxPotential
  field_simp [lengthPos.ne']

theorem flux_transport_phase (segments : Nat) (g : ℝ) :
    (Circle.exp (g * Real.pi / 4)) ^ segments =
      Circle.exp ((segments : ℝ) * (g * Real.pi / 4)) := by
  rw [Circle.exp_natCast_mul]

theorem walk_flux_potential_geodesic_bound {V : Type*} {G : QBD.DiGraph V} {u v : V}
    (p : QBD.Walk G u v) {d : Nat} (geodesic : d ≤ p.length) {L E : ℝ}
    (stepPos : 0 < L) (energyPos : 0 < E) :
    (E / L) * ((d : ℝ) * L) ≤ fluxPotential p.length E ∧
      (p.length = d → (E / L) * ((d : ℝ) * L) = fluxPotential p.length E) := by
  rw [← (flux_tube_confinement d stepPos energyPos).1]
  exact ⟨mul_le_mul_of_nonneg_right (by exact_mod_cast geodesic) energyPos.le,
    fun h => by rw [h]⟩

theorem flux_potential_unbounded {V : Type*} (G : QBD.DiGraph V) {E : ℝ}
    (energyPos : 0 < E) (M : ℝ) :
    ∃ D : Nat, ∀ {u v : V} (p : QBD.Walk G u v), D ≤ p.length →
      M < fluxPotential p.length E := by
  obtain ⟨D, hD⟩ := exists_nat_gt (M / E)
  refine ⟨D, fun p hp => ?_⟩
  exact ((div_lt_iff₀ energyPos).mp hD).trans_le
    (mul_le_mul_of_nonneg_right (by exact_mod_cast hp) energyPos.le)

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.flux_tube_confinement
#print axioms QBDMathlib.Ch08.flux_transport_phase
#print axioms QBDMathlib.Ch08.walk_flux_potential_geodesic_bound
#print axioms QBDMathlib.Ch08.flux_potential_unbounded
