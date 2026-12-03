module
public import QBDMathlib.Ch17.L17_1_3_MinimumActionDirectedPaths
public import QBDMathlib.Ch17.L17_1_4_LinearFluxTubeBounds
public import QBDMathlib.Ch17.L17_1_5_AuxiliaryMetricElimination
public import QBDMathlib.Ch17.L17_1_6_CalibratedAreaLimit
@[expose] public section

open Filter
open scoped BigOperators Topology

namespace QBDMathlib.Ch17

theorem nambu_goto_action_equivalence {ι : Type*} (cells : ℕ → Finset ι)
    (h g : ℕ → ι → SymmetricMetric) (ε weight : ℕ → ι → ℝ) (T A : ℝ)
    (hT : T ≠ 0)
    (hh : ∀ j p, (h j p).det < 0)
    (hc : ∀ j p, 0 < (h j p).inverse.contraction (g j p) / 2)
    (hs : ∀ j p δ, deriv (fun t =>
      polyakov T (affineInverseMetric (h j p).inverse δ t).inverse (g j p)) 0 = 0)
    (he : Tendsto (fun j => ∑ p ∈ cells j,
      |ε j p - T * (weight j p * Real.sqrt (-(g j p).det))|) atTop (𝓝 0))
    (ha : Tendsto (fun j => ∑ p ∈ cells j,
      weight j p * Real.sqrt (-(g j p).det)) atTop (𝓝 A)) :
    (∀ j, (∑ p ∈ cells j, weight j p * polyakov T (h j p) (g j p)) =
      -T * ∑ p ∈ cells j, weight j p * Real.sqrt (-(g j p).det)) ∧
    Tendsto (fun j => -(∑ p ∈ cells j, ε j p)) atTop (𝓝 (-T*A)) := by
  refine ⟨?_, calibrated_area_limit cells ε _ T A he ha⟩
  intro j
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro p _
  rw [on_shell_area T _ _ _ (hh j p) (hc j p)
    (stationary_polyakov T _ _ hT (hh j p) (hs j p))]
  ring

end QBDMathlib.Ch17
