module

public import QBD.Ch06.L6_3_4_LinearScalingOfCrossings
public import QBD.Ch06.L6_3_5_QuadraticScalingOfTorsion
public import QBDMathlib.Ch06.L6_3_6_EntropyNegligibility
public import Mathlib.Data.Nat.Choose.Basic

@[expose] public section

open QBD.Ch06
open scoped Topology

namespace QBDMathlib.Ch06

/-- With mass modeled by the converted free energy, the one-state sector
has precisely the baseline-subtracted crossing cost plus the torsional cost. -/
theorem topological_mass (b : TripartiteBraid) (diagram : BraidWord 3)
    (represents : BraidEquiv b.word diagram) (minimal : IsMinimalCrossingDiagram diagram)
    (crossingUnit torsionUnit baseline : Nat) (conversion boltzmann temperature : ℝ) :
    let energy := ((crossingQuanta crossingUnit baseline diagram - baseline : Nat) : ℝ) +
      (torsionQuanta torsionUnit b.diagramWrithe.natAbs : ℝ)
    conversion * helmholtz energy (configurationalEntropy boltzmann 1) temperature =
      conversion * (CrossingComplexity crossingUnit diagram.length +
        TorsionalComplexity torsionUnit (writhe diagram)) ∧
      ∀ other, BraidEquiv b.word other → diagram.length ≤ other.length := by
  dsimp only
  refine ⟨?_, fun other h => minimal other (represents.symm.trans h)⟩
  rw [(entropy_negligibility boltzmann _ temperature).2, linear_scaling_of_crossings,
    Nat.add_sub_cancel_left, torsion_quanta_eq_complexity]
  have same : b.diagramWrithe = writhe diagram := represents.writhe_eq
  rw [same]
  simp [QBD.Ch06.CrossingComplexity, QBD.Ch06.TorsionalComplexity,
    CrossingComplexity, TorsionalComplexity, sq_abs]

theorem distinct_twist_pairs_choose (w : Nat) :
    (distinctTwistPairs w).length = w.choose 2 := by
  induction w with
  | zero => rfl
  | succ w ih =>
    rw [distinctTwistPairs, List.length_append, List.length_map, List.length_range,
      ih, Nat.choose_succ_succ w 1, Nat.choose_one_right, Nat.add_comm]

theorem twist_pair_choose_balance (w : Nat) : 2 * w.choose 2 + w = w ^ 2 := by
  rw [← distinct_twist_pairs_choose]
  exact distinct_twist_pair_balance w

open Filter in
/-- For a fixed positive crossing diagram, the minimum crossing cost is exact.
As the torsion coordinate grows, free energy divided by the model energy tends to one. -/
theorem positive_word_mass_asymptotic {word : BraidWord n} (positive : IsPositiveWord word)
    (k : Nat) {C crossingUnit torsionUnit kB temperature : ℝ}
    (Cpos : 0 < C) (crossingNonneg : 0 ≤ crossingUnit) (torsionPos : 0 < torsionUnit)
    (kBnonneg : 0 ≤ kB) (tempNonneg : 0 ≤ temperature) (Ω : Nat → ℝ)
    (lower : ∀ w, 1 ≤ Ω w) (upper : ∀ w, Ω w ≤ C * ((w : ℝ) + 1) ^ k) :
    IsMinimalCrossingDiagram word ∧
    let energy := fun w : Nat =>
      CrossingComplexity crossingUnit word.length + TorsionalComplexity torsionUnit w
    Tendsto (fun w : Nat => helmholtz (energy w) (kB * Real.log (Ω w)) temperature / energy w)
      atTop (𝓝 1) := by
  refine ⟨positive_word_minimal positive, ?_⟩
  let energy := fun w : Nat =>
    CrossingComplexity crossingUnit word.length + TorsionalComplexity torsionUnit w
  change Tendsto (fun w : Nat => helmholtz (energy w) (kB * Real.log (Ω w)) temperature / energy w)
    atTop (𝓝 1)
  have correction := polynomial_multiplicity_entropy_negligible (a := CrossingComplexity crossingUnit word.length)
    k Cpos torsionPos kBnonneg tempNonneg Ω lower upper
  change Tendsto (fun w : Nat => temperature * (kB * Real.log (Ω w)) / energy w) atTop (𝓝 0) at correction
  have main : Tendsto (fun w : Nat => 1 - temperature * (kB * Real.log (Ω w)) / energy w) atTop (𝓝 1) := by
    simpa only [sub_zero] using
      (tendsto_const_nhds : Tendsto (fun _ : Nat => (1 : ℝ)) atTop (𝓝 1)).sub correction
  apply main.congr'
  filter_upwards [eventually_ge_atTop (1 : Nat)] with w hw
  have wpos : (0 : ℝ) < w := by exact_mod_cast (show 0 < w by omega)
  have energyPos : 0 < energy w := by
    unfold energy CrossingComplexity TorsionalComplexity
    positivity
  rw [helmholtz, sub_div, div_self energyPos.ne']

end QBDMathlib.Ch06

#print axioms QBDMathlib.Ch06.topological_mass
#print axioms QBDMathlib.Ch06.distinct_twist_pairs_choose
#print axioms QBDMathlib.Ch06.twist_pair_choose_balance
#print axioms QBDMathlib.Ch06.positive_word_mass_asymptotic
