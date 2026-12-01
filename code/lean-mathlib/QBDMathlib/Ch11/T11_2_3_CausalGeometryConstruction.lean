module

public import QBDMathlib.Ch11.L11_2_5_EntropyMaximization
public import QBDMathlib.Ch11.L11_2_8_CombinatorialReifenbergFlatness

@[expose] public section

open QBD.Ch11
open scoped BigOperators

namespace QBDMathlib.Ch11

variable {V : Type} [Fintype V]

theorem edge_transport_bounds (G : CausalGraph V) {u v : V} (he : G.edge u v) :
    0 ≤ W1 (graphCost G) (causalDistribution G u) (causalDistribution G v) ∧
      W1 (graphCost G) (causalDistribution G u) (causalDistribution G v) ≤ 3 := by
  let μ := causalDistribution G u
  let ν := causalDistribution G v
  let π := Coupling.independent μ ν
  have hd (x y : V) : 0 ≤ graphCost G x y := Nat.cast_nonneg _
  constructor
  · simpa using (dual_le_W1 (μ := μ) (ν := ν) (f := fun _ => 0)
      (d := graphCost G) (by simpa using hd))
  · refine (W1_le_cost hd π).trans ?_
    calc
      transportCost (graphCost G) π ≤ ∑ x, ∑ y, 3 * π.mass x y := by
        unfold transportCost
        apply Finset.sum_le_sum
        intro x _
        apply Finset.sum_le_sum
        intro y _
        by_cases hx : μ.mass x = 0
        · simp [π, Coupling.independent, hx]
        by_cases hy : ν.mass y = 0
        · simp [π, Coupling.independent, hy]
        have hx' : lazyMeasure G (enumeration V) (1/3) (1/3) u x ≠ 0 :=
          fun h => hx (by change (↑(lazyMeasure G (enumeration V) (1/3) (1/3) u x) : ℝ) = 0; rw [h, Rat.cast_zero])
        have hy' : lazyMeasure G (enumeration V) (1/3) (1/3) v y ≠ 0 :=
          fun h => hy (by change (↑(lazyMeasure G (enumeration V) (1/3) (1/3) v y) : ℝ) = 0; rw [h, Rat.cast_zero])
        obtain ⟨n, hn, hd⟩ := G.support_distance_le_three (enumeration V) _ _ he hx' hy'
        apply mul_le_mul_of_nonneg_right _ (π.nonneg x y)
        unfold graphCost
        rw [hd]
        exact_mod_cast hn
      _ = 3 := by simp only [← Finset.mul_sum, π.total, mul_one]

theorem causal_geometry_construction (G : CausalGraph V) {u v : V} (he : G.edge u v) :
    G.distance u v = some 1 ∧
    causalDistribution G.reverse u = causalDistribution G u ∧
    -2 ≤ curvature (graphCost G) (causalDistribution G) u v ∧
    curvature (graphCost G) (causalDistribution G) u v ≤ 1 := by
  have h := G.distance_edge he
  have hcost : graphCost G u v = 1 := by simp [graphCost, h]
  obtain ⟨hlo, hhi⟩ := edge_transport_bounds G he
  refine ⟨h, ?_, ?_, ?_⟩
  · have hm : (causalDistribution G.reverse u).mass = (causalDistribution G u).mass := by
      funext x
      exact congrArg (fun r : Rat => (r : ℝ))
        (reversal_preserves_measure G (enumeration V) _ _ u x)
    exact Distribution.ext_mass hm
  · unfold curvature
    rw [hcost, div_one]
    linarith
  · unfold curvature
    rw [hcost, div_one]
    linarith

end QBDMathlib.Ch11
