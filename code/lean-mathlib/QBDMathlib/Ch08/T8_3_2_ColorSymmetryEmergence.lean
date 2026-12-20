module

public import QBDMathlib.Ch08.L8_3_3_BasisVerification
public import QBDMathlib.Ch08.L8_3_4_CommutatorGeneration
public import QBDMathlib.Ch08.L8_3_5_AlgebraicClosure
public import QBDMathlib.Ch08.L8_3_6_FluxTubeConfinement

@[expose] public section

namespace QBDMathlib.Ch08

theorem color_symmetry_emergence :
    generated 3 = su 3 ∧ Module.finrank ℝ (generated 3) = 8 ∧
    (∀ k, Complex.I • tripartiteBasis k ∈ su 3 ∧ Complex.I • tripartiteBasis k ∈ generated 3) ∧
    ∀ (segments : Nat) (length energy : ℝ), 0 < length → 0 < energy →
      fluxPotential segments energy = (energy / length) * ((segments : ℝ) * length) :=
  ⟨tripartite_algebraic_closure.1, tripartite_algebraic_closure.2,
    fun k => ⟨tripartite_basis_verification k, tripartite_commutator_generation k⟩,
    fun s _ _ hl he => (flux_tube_confinement s hl he).1⟩

theorem color_symmetry_geodesic_confinement {V : Type*} {G : QBD.DiGraph V} {u v : V}
    (p : QBD.Walk G u v) {d : Nat} (geodesic : d ≤ p.length) {L E : ℝ}
    (stepPos : 0 < L) (energyPos : 0 < E) :
    generated 3 = su 3 ∧ (E / L) * ((d : ℝ) * L) ≤ fluxPotential p.length E :=
  ⟨color_symmetry_emergence.1, (walk_flux_potential_geodesic_bound p geodesic stepPos energyPos).1⟩

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.color_symmetry_emergence
#print axioms QBDMathlib.Ch08.color_symmetry_geodesic_confinement
