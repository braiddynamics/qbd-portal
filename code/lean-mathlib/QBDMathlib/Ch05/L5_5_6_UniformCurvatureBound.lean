module

public import QBDMathlib.Ch05.Defs
public import Mathlib.Topology.MetricSpace.Pseudo.Defs

@[expose] public section

open QBDMathlib.Ch04
open scoped BigOperators

namespace QBDMathlib.Ch05

/-- Transport costs of finite couplings with the given marginals. -/
def transportCosts {X : Type*} [Fintype X] [PseudoMetricSpace X] (p q : FiniteLaw X) : Set ℝ :=
  {c | ∃ π : FiniteLaw (X × X),
    (∀ x, ∑ y, π.weight (x, y) = p.weight x) ∧
    (∀ y, ∑ x, π.weight (x, y) = q.weight y) ∧
    c = ∑ xy, π.weight xy * dist xy.1 xy.2}

theorem uniform_curvature_bound {X : Type*} [Fintype X] [PseudoMetricSpace X]
    (p q : FiniteLaw X) {u v : X} (adjacent : dist u v = 1)
    (left : ∀ x, 0 < p.weight x → dist x u ≤ 1)
    (right : ∀ y, 0 < q.weight y → dist v y ≤ 1) :
    |1 - sInf (transportCosts p q)| ≤ 2 := by
  let π : FiniteLaw (X × X) :=
    ⟨fun xy => p.weight xy.1 * q.weight xy.2,
      fun xy => mul_nonneg (p.nonneg xy.1) (q.nonneg xy.2), by
        rw [Fintype.sum_prod_type]
        simp_rw [← Finset.mul_sum, q.total, mul_one, p.total]⟩
  let cost := ∑ xy, π.weight xy * dist xy.1 xy.2
  have mem : cost ∈ transportCosts p q := by
    refine ⟨π, ?_, ?_, rfl⟩
    · intro x
      change ∑ y, p.weight x * q.weight y = p.weight x
      rw [← Finset.mul_sum, q.total, mul_one]
    · intro y
      change ∑ x, p.weight x * q.weight y = q.weight y
      rw [← Finset.sum_mul, p.total, one_mul]
  have lb : (0 : ℝ) ∈ lowerBounds (transportCosts p q) := by
    rintro c ⟨coupling, _, _, rfl⟩
    exact Finset.sum_nonneg fun xy _ => mul_nonneg (coupling.nonneg xy) dist_nonneg
  have ub : cost ≤ 3 := by
    calc
      cost ≤ ∑ xy, π.weight xy * 3 := by
        apply Finset.sum_le_sum
        intro xy _
        rcases (π.nonneg xy).eq_or_lt with zero | pos
        · simp [← zero]
        · have px := pos_of_mul_pos_left pos (q.nonneg xy.2)
          have qy := pos_of_mul_pos_right pos (p.nonneg xy.1)
          apply mul_le_mul_of_nonneg_left _ (π.nonneg xy)
          linarith [dist_triangle xy.1 u xy.2, dist_triangle u v xy.2, left _ px, right _ qy]
      _ = _ := by rw [← Finset.sum_mul, π.total, one_mul]
  exact abs_le.mpr ⟨by linarith [csInf_le ⟨0, lb⟩ mem],
    by linarith [le_csInf ⟨cost, mem⟩ lb]⟩

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.uniform_curvature_bound
