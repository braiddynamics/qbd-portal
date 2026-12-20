module

public import QBDMathlib.Ch05.L5_4_3_GlobalStability
public import QBDMathlib.Ch05.L5_2_6_EntropicCatalyticDecay

@[expose] public section

open QBDMathlib.Ch04 QBDMathlib.Ch05 Set

namespace QBDMathlib.Ch06

/-- §6.1.4. The reference current is strictly negative above its balanced density. -/
theorem catalyzed_instability {drive root density : ℝ}
    (source : 0 ≤ drive) (rootNonneg : 0 ≤ root) (above : root < density)
    (balance : TranscendentalBalance drive frictionCoefficient catalysisCoefficient root) :
    netFlux drive frictionCoefficient catalysisCoefficient density < 0 := by
  let F := netFlux drive frictionCoefficient catalysisCoefficient
  have continuous : Continuous F := by
    unfold F netFlux creationFlux baselineDeletionFlux additionTension
    fun_prop
  have decreasing : StrictAntiOn F (Ici 0) :=
    strictAntiOn_of_deriv_neg (convex_Ici _) continuous.continuousOn
      (fun _ h => reference_flux_deriv_neg source (interior_subset h))
  have h := decreasing rootNonneg (rootNonneg.trans above.le) above
  exact h.trans_le (sub_eq_zero.mpr balance).le

theorem catalytic_component_dominates_baseline {catalysis density : ℝ}
    (hd : 0 < density) (threshold : 1 < 6 * catalysis * density) :
    (1 / 2 : ℝ) * density < 3 * catalysis * density ^ 2 ∧
      baselineDeletionFlux catalysis density = (1 / 2) * density + 3 * catalysis * density ^ 2 := by
  refine ⟨?_, entropic_catalytic_decay _ _⟩
  nlinarith [mul_pos (sub_pos.mpr threshold) hd]

end QBDMathlib.Ch06

#print axioms QBDMathlib.Ch06.catalyzed_instability
#print axioms QBDMathlib.Ch06.catalytic_component_dominates_baseline
