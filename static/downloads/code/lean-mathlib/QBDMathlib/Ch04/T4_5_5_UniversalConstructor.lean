module

public import QBDMathlib.Ch04.FrozenTickKernel
public import QBDMathlib.Ch04.L4_5_6_AdditionProbability
public import QBDMathlib.Ch04.L4_5_7_DeletionProbability

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem universal_constructor {T μ catalyst : ℝ} (temperature : 0 < T)
    (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) {N : ℕ} (G : TimestampedGraph (Fin N)) :
    thermoAcceptance T 0 informationModulus = 1 ∧
    thermoAcceptance T 0 (-informationModulus) = 1 / 2 ∧
    (∀ v w u, 0 < weightedAddition G μ v w u ∧ weightedAddition G μ v w u ≤ 1) ∧
    (∀ v w u, 0 < weightedDeletion G μ catalyst v w u ∧
      weightedDeletion G μ catalyst v w u ≤ 1) ∧
    deletionStress isolatedTriangle 0 1 2 = 2 :=
  ⟨addition_baseline temperature, deletion_baseline temperature,
    fun _ _ _ => addition_probability_bounds mu (by positivity),
    fun _ _ _ => deletion_probability_bounds cat (by positivity), isolated_3cycle_self_stress_eq_two⟩

open scoped Classical in
theorem universal_constructor_frozen_kernel {N : ℕ} (G : TimestampedGraph (Fin N))
    (μ catalyst : ℝ) (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) :
    let scan := scanConstructor G
    let realize := fun ξ => (⟨realizeFrozenTick G ξ, ⟨ξ, rfl⟩⟩ : FrozenSuccessor G)
    let kernel := frozenTickKernel G μ catalyst mu cat
    (∀ v w u, scan.additions (v, w, u) ↔ ∃ a : AdditionSite G, a.val = (v, w, u)) ∧
    (∀ v w u, (scan.deletions (v, w, u) ∧ v < w ∧ v < u) ↔
      ∃ c : TriangleSite G, c.val = (v, w, u)) ∧
    kernel.weight = pushWeight realize (frozenTickLaw G μ catalyst mu cat).weight ∧
    (∑ H : FrozenSuccessor G, kernel.weight H) = 1 ∧
    (∀ a : AdditionSite G, 0 < (frozenAdditionTrial G μ mu a).weight true) ∧
    (∀ (c : TriangleSite G) (j : Fin 3), 0 < (frozenDeletionTrial G μ catalyst cat c).weight (some j)) := by
  let scan := scanConstructor G
  refine ⟨?_, ?_, rfl, frozen_tick_kernel_normalized G μ catalyst mu cat,
    frozen_site_trial_weights_positive G μ catalyst mu cat⟩
  · intro v w u
    rw [scan.additions_spec]
    exact ⟨fun h => ⟨⟨(v, w, u), h⟩, rfl⟩, fun ⟨⟨_, h⟩, rfl⟩ => h⟩
  · intro v w u
    rw [scan.deletions_spec]
    exact ⟨fun h => ⟨⟨(v, w, u), h⟩, rfl⟩, fun ⟨⟨_, h⟩, rfl⟩ => h⟩

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.universal_constructor
#print axioms QBDMathlib.Ch04.universal_constructor_frozen_kernel
