module
public import QBDMathlib.Ch17.Defs
@[expose] public section

open Filter
open scoped BigOperators Topology

namespace QBDMathlib.Ch17

theorem calibration_bound {ι : Type*} (cells : Finset ι) (ε a : ι → ℝ) (T A : ℝ) :
    |-(∑ p ∈ cells, ε p) + T*A| ≤
      (∑ p ∈ cells, |ε p - T*a p|) + |T| * |(∑ p ∈ cells, a p) - A| := by
  have he : -(∑ p ∈ cells, ε p) + T*A =
      -(∑ p ∈ cells, (ε p - T*a p)) + T*(A - ∑ p ∈ cells, a p) := by
    rw [Finset.sum_sub_distrib, ← Finset.mul_sum]
    ring
  rw [he]
  refine (abs_add_le ..).trans ?_
  rw [abs_neg, abs_mul, abs_sub_comm A]
  exact add_le_add (Finset.abs_sum_le_sum_abs (fun p => ε p - T*a p) cells) le_rfl

theorem calibrated_area_limit {ι : Type*} (cells : ℕ → Finset ι)
    (ε a : ℕ → ι → ℝ) (T A : ℝ)
    (he : Tendsto (fun j => ∑ p ∈ cells j, |ε j p - T*a j p|) atTop (𝓝 0))
    (ha : Tendsto (fun j => ∑ p ∈ cells j, a j p) atTop (𝓝 A)) :
    Tendsto (fun j => -(∑ p ∈ cells j, ε j p)) atTop (𝓝 (-T*A)) := by
  have hz := (ha.sub (tendsto_const_nhds (x := A))).abs
  rw [sub_self, abs_zero] at hz
  have hh := he.add ((tendsto_const_nhds (x := |T|)).mul hz)
  rw [mul_zero, add_zero] at hh
  apply tendsto_iff_dist_tendsto_zero.mpr
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hh
    (fun _ => dist_nonneg) ?_
  intro j
  dsimp only
  rw [Real.dist_eq, show -(∑ p ∈ cells j, ε j p) - -T * A =
    -(∑ p ∈ cells j, ε j p) + T*A by ring]
  exact calibration_bound (cells j) (ε j) (a j) T A

theorem uniform_calibration (M : ℕ → ℕ) (ε a : ℕ → ℝ) (T A : ℝ)
    (hp : ∀ j, 0 < a j)
    (ha : Tendsto (fun j => (M j : ℝ)*a j) atTop (𝓝 A))
    (hε : Tendsto (fun j => ε j / a j) atTop (𝓝 T)) :
    Tendsto (fun j => -((M j : ℝ)*ε j)) atTop (𝓝 (-T*A)) := by
  have heq : (fun j => -((M j : ℝ)*ε j)) =
      fun j => -(ε j / a j * ((M j : ℝ) * a j)) := by
    funext j
    field_simp [(hp j).ne']
  rw [heq]
  simpa only [neg_mul] using (hε.mul ha).neg

end QBDMathlib.Ch17
