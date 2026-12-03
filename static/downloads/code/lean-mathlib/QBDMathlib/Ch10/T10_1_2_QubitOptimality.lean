module

public import QBD.Ch10.L10_1_4_TopologicalDistinctness
public import QBDMathlib.Ch10.L10_1_3_TopologicalStability
public import QBDMathlib.Ch10.L10_1_5_StateControllability
public import QBDMathlib.Ch10.L10_1_6_BasisMeasurability
public import Mathlib.Analysis.InnerProductSpace.l2Space

@[expose] public section

namespace QBDMathlib.Ch10

open QBD.Ch10

/-- Distinct ambient-isotopy classes follow when the label of an isotopic
configuration can change only by a ribbon permutation. -/
theorem logical_isotopy_distinct {Ω : Type*} (label : Ω → WritheTriple)
    (Isotopic : Ω → Ω → Prop)
    (label_invariant : ∀ a b, Isotopic a b → ∃ p : RibbonPerm, p.act (label a) = label b)
    {a b : Ω} (ha : label a = wZero) (hb : label b = wOne) : ¬ Isotopic a b := by
  intro h
  obtain ⟨p, hp⟩ := label_invariant a b h
  rw [ha, hb] at hp
  exact no_ribbon_permutation_maps_logical_zero_to_one p hp

/-- The closed configuration Hilbert-space sectors specified by orbit support
are orthogonal, including for states with infinite support. -/
theorem logical_configuration_orthogonality {Ω : Type*} (label : Ω → WritheTriple)
    (ψ η : lp (fun _ : Ω => ℂ) 2)
    (hψ : ∀ g, ψ g ≠ 0 → ∃ p : RibbonPerm, p.act wZero = label g)
    (hη : ∀ g, η g ≠ 0 → ∃ p : RibbonPerm, p.act wOne = label g) :
    inner ℂ ψ η = 0 := by
  rw [lp.inner_eq_tsum]
  have disjoint (g : Ω) : inner ℂ (ψ g) (η g) = 0 := by
    by_cases hz : ψ g = 0
    · simp [hz]
    by_cases ho : η g = 0
    · simp [ho]
    obtain ⟨p, hp⟩ := hψ g hz
    obtain ⟨q, hq⟩ := hη g ho
    exact (distinct_permutation_orbits p q (hp.trans hq.symm)).elim
  calc
    _ = ∑' _ : Ω, (0 : ℂ) := tsum_congr disjoint
    _ = 0 := tsum_zero

/-- The selected pair meets the stated storage, control, and readout criteria. -/
theorem qubit_optimality [Fintype C] [Fintype L] [Fintype N] [DecidableEq N]
    (H : GappedHamiltonian C L) (Γ₀ : ℝ) (hΓ : 0 < Γ₀)
    (α β : ℝ) (ha : α ≠ 0) (hb : β ≠ 0)
    (W : Matrix N (Fin 2) ℂ) (hW : W.conjTranspose * W = 1)
    (T : Matrix N N ℂ) (hT : T * W = (-3 : ℂ) • W)
    (level : ℝ) (hlevel : 0 < level) :
    (totalWrithe wZero = -3 ∧ totalWrithe wOne = -3 ∧
      electricCharge wZero = -1 ∧ electricCharge wOne = -1) ∧
    (∀ p q : RibbonPerm, p.act wZero ≠ q.act wOne) ∧
    (∀ (ψ : C → ℂ) (η : L → ℂ), (∑ i, Complex.normSq (ψ i)) = 1 →
      (∑ j, Complex.normSq (η j)) = 1 →
      H.gap ≤ (∑ j, Complex.normSq (η j) * H.leakageEnergy j) -
        ∑ i, Complex.normSq (ψ i) * H.logicalEnergy i) ∧
    StrictAnti (escapeEnvelope Γ₀) ∧
    generatedControls α β = su2 ∧ Module.finrank ℝ (generatedControls α β) = 3 ∧
    (∀ A, (1 - W * W.conjTranspose) * (encodedControl W A * W) = 0 ∧
      T * (encodedControl W A * W) = (-3 : ℂ) • (encodedControl W A * W)) ∧
    ((colorCasimir level).mulVec ket0 = 0 ∧
      (colorCasimir level).mulVec ket1 = (level : ℂ) • ket1 ∧ (0 : ℝ) ≠ level) ∧
    (pointerUnitary.conjTranspose * pointerUnitary = 1 ∧
      pointerUnitary * pointerUnitary.conjTranspose = 1) ∧
    (pointerUnitary.mulVec (tensorKet ket0 ket0) = tensorKet ket0 ket0 ∧
      pointerUnitary.mulVec (tensorKet ket1 ket0) = tensorKet ket1 ket1) :=
  ⟨logical_labels.2.2, distinct_permutation_orbits, normalized_energy_separation H,
    escape_envelope_strictAnti hΓ, generated_controls_eq_su2 α β ha hb,
    generated_controls_finrank α β ha hb, encoded_control_preserves_code_and_writhe W hW T hT,
    color_eigenbasis level hlevel, pointer_is_unitary, pointer_reads_basis⟩

end QBDMathlib.Ch10
