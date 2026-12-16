module

public import QBDMathlib.Ch17.GroupedPopulationDefs

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G B : Type*} [Fintype G] [Fintype B] [DecidableEq G] [DecidableEq B]

omit [Fintype B] in
theorem group_perturbation {P : Table G G} {g : G → B} {i j y w : G}
    (hij : i ≠ j) (hd : g y ≠ g w) (hy : Shared P i j y) (hw : Shared P i j w) :
    ∃ Φ Ψ : Channel G G, Calibrated P Φ ∧ Calibrated P Ψ ∧
      IsDensity (equalPair i j) ∧
      groupMass g (Φ.map (equalPair i j)) (g y) ≠
        groupMass g (Ψ.map (equalPair i j)) (g y) := by
  have hyw : y ≠ w := fun e => hd (congrArg g e)
  obtain ⟨t, ht, h⟩ := opposite_perturbations hij hyw hy hw
  obtain ⟨Φ, hΦ, eΦ⟩ := realize_measurement h
  obtain ⟨Ψ, hΨ, eΨ⟩ := realize_measurement (diagonal_measurement P)
  refine ⟨Φ, Ψ, hΦ, hΨ, equal_pair_density hij, ?_⟩
  rw [← sub_ne_zero, groupMass, groupMass, ← Finset.sum_sub_distrib]
  rw [Finset.sum_eq_single y]
  · rw [channel_population, channel_population, eΦ, eΨ, superposition_shift P hij hyw]
    simp [ht.ne']
  · intro z hz hzy
    have hzw : z ≠ w := fun e => hd ((Finset.mem_filter.mp hz).2.symm.trans (congrArg g e))
    rw [channel_population, channel_population, eΦ, eΨ]
    simp [perturbed, hzy, hzw]
  · simp

omit [Fintype B] in
theorem agreement_overlap {P : Table G G} {g : G → B} (h : GroupAgreement P g) :
    GroupOverlap P g := by
  intro i j hij y w hy hw
  by_contra hd
  obtain ⟨Φ, Ψ, hΦ, hΨ, hρ, hn⟩ := group_perturbation hij hd hy hw
  exact hn (congrFun (h Φ Ψ hΦ hΨ _ _ hρ hρ rfl) (g y))

end
end QBDMathlib.Ch17

