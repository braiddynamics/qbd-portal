module

public import QBDMathlib.Ch17.L17_2_3_ChannelMeasurement
public import QBDMathlib.Ch17.L17_2_4_ZeroDiagonal

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G Y : Type*} [Fintype G] [Fintype Y] [DecidableEq G]

theorem entry_zero_of_not_shared {P : Table G Y} {E : Y → Operator G}
    (h : IsMeasurement P E) {i j : G} {y : Y} (hn : ¬ Shared P i j y) :
    E y i j = 0 := by
  apply zero_diagonal_entry (h.positive y)
  rw [h.calibrated, h.calibrated]
  by_cases hi : 0 < P.p i y
  · exact Or.inr (by rw [le_antisymm (le_of_not_gt fun hj => hn ⟨hi, hj⟩)
      (P.nonneg j y), Complex.ofReal_zero])
  · exact Or.inl (by rw [le_antisymm (le_of_not_gt hi) (P.nonneg i y), Complex.ofReal_zero])

theorem single_overlap_diagonal {P : Table G Y} {E : Y → Operator G}
    (h : IsMeasurement P E) (hs : SingleOverlap P) (y : Y) :
    E y = populationDiagonal P y := by
  classical
  ext i j
  by_cases hij : i = j
  · subst j
    simp [populationDiagonal, h.calibrated]
  rw [populationDiagonal, diagonal_apply_ne _ hij]
  by_cases hy : Shared P i j y
  · have hc := congrArg (fun A : Operator G => A i j) h.complete
    simp [Matrix.sum_apply, hij] at hc
    rw [Finset.sum_eq_single y (fun w _ hw =>
      entry_zero_of_not_shared h (fun hp => hw (hs i j hij w y hp hy)))
      (by simp)] at hc
    exact hc
  · exact entry_zero_of_not_shared h hy

theorem forced_population {P : Table G Y} {Φ : Channel G Y}
    (h : Calibrated P Φ) (hs : SingleOverlap P) (ρ : Operator G) (y : Y) :
    Φ.map ρ y y = ∑ i, ρ i i * (P.p i y : ℂ) := by
  rw [channel_population, single_overlap_diagonal (channel_measurement h) hs]
  simp [trace, populationDiagonal]

end
end QBDMathlib.Ch17
