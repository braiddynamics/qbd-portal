module

public import QBDMathlib.Ch17.GroupedPopulationDefs

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G B : Type*} [Fintype G] [Fintype B] [DecidableEq G] [DecidableEq B]

omit [Fintype B] in
theorem group_cancellation {P : Table G G} {g : G → B} {E : G → Operator G}
    (h : IsMeasurement P E) (hs : GroupOverlap P g) (b : B) :
    (∑ y with g y = b, E y) = diagonal fun i => (groupRow P g i b : ℂ) := by
  ext i j
  rw [Matrix.sum_apply]
  by_cases hij : i = j
  · subst j
    simp [groupRow, h.calibrated]
  rw [diagonal_apply_ne _ hij]
  by_cases hx : ∃ y, g y = b ∧ Shared P i j y
  · obtain ⟨y, hy, hp⟩ := hx
    have hc := congrArg (fun A : Operator G => A i j) h.complete
    simp [Matrix.sum_apply, hij] at hc
    rw [Finset.sum_filter]
    refine Eq.trans (Finset.sum_congr rfl ?_) hc
    intro w _
    split
    · rfl
    · exact (entry_zero_of_not_shared h (fun hw => by
        exact ‹g w ≠ b› ((hs i j hij w y hw hp).trans hy))).symm
  · exact Finset.sum_eq_zero fun w hw => entry_zero_of_not_shared h
      (fun hp => hx ⟨w, (Finset.mem_filter.mp hw).2, hp⟩)

omit [Fintype B] in
theorem forced_group_mass {P : Table G G} {g : G → B} {Φ : Channel G G}
    (h : Calibrated P Φ) (hs : GroupOverlap P g) (ρ : Operator G) (b : B) :
    groupMass g (Φ.map ρ) b = ∑ i, ρ i i * (groupRow P g i b : ℂ) := by
  unfold groupMass
  simp_rw [channel_population]
  rw [← Matrix.trace_sum, ← Finset.mul_sum, group_cancellation (channel_measurement h) hs]
  simp [trace]

end
end QBDMathlib.Ch17

