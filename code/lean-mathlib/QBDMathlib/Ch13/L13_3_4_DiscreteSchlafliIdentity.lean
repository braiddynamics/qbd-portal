module

public import QBDMathlib.Ch13.Defs
public import Mathlib.Algebra.Order.GroupWithZero.OrderIso
public import Mathlib.Topology.Algebra.Order.Field

@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch13

open QBD.Ch11 QBDMathlib.Ch11 Filter
open scoped Topology

variable {V : Type} [Fintype V]

theorem W1_scale (d : V → V → ℝ) (μ ν : Distribution V)
    (hd : ∀ x y, 0 ≤ d x y) {c : ℝ} (hc : 0 < c) :
    W1 (fun x y => c * d x y) μ ν = c * W1 d μ ν := by
  let : Nonempty (Coupling μ ν) := ⟨Coupling.independent μ ν⟩
  have hb : BddBelow (Set.range fun π : Coupling μ ν => transportCost d π) := by
    refine ⟨0, ?_⟩
    rintro _ ⟨π, rfl⟩
    exact Finset.sum_nonneg fun x _ => Finset.sum_nonneg fun y _ =>
      mul_nonneg (hd x y) (π.nonneg x y)
  unfold W1
  calc
    _ = ⨅ π : Coupling μ ν, c * transportCost d π := by
      congr 1
      funext π
      simp only [transportCost, Finset.mul_sum, mul_assoc]
    _ = _ := ((OrderIso.mulLeft₀ c hc).map_ciInf hb).symm

theorem curvature_scale (d : V → V → ℝ) (μ : V → Distribution V)
    (hd : ∀ x y, 0 ≤ d x y) {c : ℝ} (hc : 0 < c) (u v : V) :
    curvature (fun x y => c * d x y) μ u v = curvature d μ u v := by
  simp only [curvature, W1_scale d _ _ hd hc, mul_div_mul_left _ _ hc.ne']

theorem action_scale (G : CausalGraph V) (d : V → V → ℝ) (μ : V → Distribution V)
    (hd : ∀ x y, 0 ≤ d x y) {c : ℝ} (hc : 0 < c) :
    action G (fun x y => c * d x y) μ = action G d μ := by
  simp only [action, curvature_scale d μ hd hc]

theorem weighted_curvature_variation_tendsto {E : ℕ → Type*} [∀ t, Fintype (E t)]
    (N δK : ∀ t, E t → ℝ) (ℓ₀ variationNorm : ℕ → ℝ) {C M : ℝ} (hC : 0 ≤ C)
    (hℓ : Tendsto ℓ₀ atTop (𝓝 0))
    (hbound : ∀ t, |∑ e, N t e * δK t e| ≤ C * ℓ₀ t ^ 2 * variationNorm t)
    (hvar : ∀ t, variationNorm t ≤ M) :
    Tendsto (fun t => ∑ e, N t e * δK t e) atTop (𝓝 0) := by
  apply (tendsto_zero_iff_abs_tendsto_zero _).mpr
  refine squeeze_zero (g := fun t => C * ℓ₀ t ^ 2 * M)
    (fun _ => abs_nonneg _) (fun t => (hbound t).trans ?_) ?_
  · exact mul_le_mul_of_nonneg_left (hvar t) (mul_nonneg hC (sq_nonneg _))
  · simpa using ((hℓ.pow 2).const_mul C).mul_const M

end QBDMathlib.Ch13
