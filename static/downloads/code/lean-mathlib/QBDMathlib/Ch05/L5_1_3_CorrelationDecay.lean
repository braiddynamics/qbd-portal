module

public import QBDMathlib.Ch05.Defs
public import Mathlib.Analysis.SpecificLimits.Basic

@[expose] public section

namespace QBDMathlib.Ch05

/-- Index zero stands for the first admissible length. -/
theorem geometric_envelope (terms : ℕ → ℝ) (quantity amplitude ratio : ℝ) (start : ℕ)
    (hr : 0 ≤ ratio) (subcritical : ratio < 1) (summable : Summable terms)
    (domination : quantity ≤ ∑' n, terms n)
    (perLength : ∀ n, terms n ≤ amplitude * ratio ^ (start + n)) :
    quantity ≤ amplitude * ratio ^ start / (1 - ratio) := by
  have geo := summable_geometric_of_lt_one hr subcritical
  have majorant : Summable (fun n => amplitude * ratio ^ (start + n)) := by
    simpa only [pow_add, ← mul_assoc] using geo.mul_left (amplitude * ratio ^ start)
  calc
    quantity ≤ ∑' n, terms n := domination
    _ ≤ ∑' n, amplitude * ratio ^ (start + n) := summable.tsum_le_tsum perLength majorant
    _ = _ := by
      simp_rw [pow_add, ← mul_assoc, tsum_mul_left, tsum_geometric_of_lt_one hr subcritical,
        div_eq_mul_inv]

theorem correlation_decay (terms : ℕ → ℝ) (quantity A D p : ℝ) (start : ℕ)
    (Dlarge : 2 ≤ D) (pnonneg : 0 ≤ p) (subcritical : (D - 1) * p < 1)
    (summable : Summable terms) (domination : quantity ≤ ∑' n, terms n)
    (perLength : ∀ n, terms n ≤ D * (D - 1) ^ (start + n) * (A * p ^ (start + n + 1))) :
    quantity ≤ A * D * p * ((D - 1) * p) ^ start / (1 - (D - 1) * p) := by
  apply geometric_envelope terms quantity (A * D * p) ((D - 1) * p) start
    (mul_nonneg (by linarith) pnonneg) subcritical summable domination
  intro n
  convert perLength n using 1
  rw [mul_pow, pow_succ p]
  ring

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.geometric_envelope
#print axioms QBDMathlib.Ch05.correlation_decay
