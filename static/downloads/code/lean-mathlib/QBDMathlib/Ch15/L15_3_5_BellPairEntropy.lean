module

public import QBDMathlib.Ch15.Defs
public import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog

@[expose] public section

namespace QBDMathlib.Ch15

open Matrix
open scoped BigOperators Topology

abbrev BellString (n : ℕ) := Fin n → Bool

noncomputable def bellEigenvalue (n : ℕ) (_ : BellString n) : ℝ := (2 : ℝ)⁻¹ ^ n

noncomputable def bellReduced (n : ℕ) : Matrix (BellString n) (BellString n) ℂ :=
  (2 : ℂ)⁻¹ ^ n • 1

theorem bell_string_card (n : ℕ) : Fintype.card (BellString n) = 2 ^ n := by simp

theorem bell_eigenvalue_mass (n : ℕ) : ∑ s, bellEigenvalue n s = 1 := by
  simp [bellEigenvalue, nsmul_eq_mul, inv_pow]

theorem bell_reduced_trace (n : ℕ) : (bellReduced n).trace = 1 := by
  simp [bellReduced, Matrix.trace_smul, Matrix.trace_one, smul_eq_mul, inv_pow]

theorem bell_pair_entropy (n : ℕ) :
    -(∑ s, bellEigenvalue n s * Real.log (bellEigenvalue n s)) = (n : ℝ) * Real.log 2 := by
  have hlog (s : BellString n) : Real.log (bellEigenvalue n s) = -((n : ℝ) * Real.log 2) := by
    simp [bellEigenvalue, Real.log_pow, Real.log_inv]
  simp_rw [hlog, ← Finset.sum_mul, bell_eigenvalue_mass, one_mul, neg_neg]

noncomputable def throatArea (ℓ : ℝ) (n : ℕ) : ℝ := 4 * ℓ ^ 2 * n * Real.log 2

theorem calibrated_throat_area (ℓ : ℝ) (hℓ : 0 < ℓ) (n : ℕ) :
    throatArea ℓ n / (4 * ℓ ^ 2) = (n : ℝ) * Real.log 2 := by
  unfold throatArea
  field_simp

theorem entropy_adjoin_zeros {α β : Type*} [Fintype α] [Fintype β] (p : α → ℝ) :
    -(∑ s : α ⊕ β, Sum.elim p (fun _ => 0) s * Real.log (Sum.elim p (fun _ => 0) s)) =
      -(∑ s : α, p s * Real.log (p s)) := by
  simp [Fintype.sum_sum_type]

theorem entropy_term_at_zero :
    Filter.Tendsto (fun p : ℝ => p * Real.log p) (𝓝[>] 0) (𝓝 0) := by
  have h := (Real.continuous_mul_log.continuousAt (x := (0 : ℝ))).tendsto
  simpa only [zero_mul] using h.mono_left (nhdsWithin_le_nhds (s := Set.Ioi (0 : ℝ)))

end QBDMathlib.Ch15
