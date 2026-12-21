module

public import QBDMathlib.Ch15.L15_3_2_IsoperimetricDeficit
public import QBDMathlib.Ch15.L15_3_3_MinCutOptimality
public import QBDMathlib.Ch15.L15_3_4_WassersteinContraction
public import QBDMathlib.Ch15.L15_3_5_BellPairEntropy

@[expose] public section

namespace QBDMathlib.Ch15

open QBD.Ch15 Filter
open scoped BigOperators Topology

theorem transport_cost_reduction {V : Type*} [Fintype V] {adj : V → V → Prop}
    {S A B : V → Prop} {k : ℕ} (hs : Separates S A B) (hcard : (cutEdges adj S).card = k)
    (start finish : Fin k → V) (P : ∀ i, CutWalk adj (start i) (finish i))
    (ha : ∀ i, A (start i)) (hb : ∀ i, B (finish i))
    (hdisjoint : ∀ i j, i ≠ j → ∀ e ∈ CutWalk.pathEdges (P i),
      e ∉ CutWalk.pathEdges (P j))
    {π d d' : V → V → ℝ}
    (left right : V → ℝ) (hp : IsCoupling left right π)
    (hopt : IsLeast (couplingCosts left right d) (transportCost d π))
    (h₀ : ∀ x y, 0 ≤ d' x y) (hle : ∀ x y, d' x y ≤ d x y)
    {δ : ℝ} (hδ : 0 < δ) (hgap : ∀ x y, d' x y < d x y → δ ≤ d x y - d' x y)
    (hm : 0 < shortenedMass d d' π)
    {D c ℓ : ℝ} (hD : 1 < D) (hc : 0 < c) (hℓ : 0 < ℓ)
    (N : ℕ → ℝ) (hN : Tendsto N atTop atTop) :
    wasserstein left right d' < wasserstein left right d ∧
      IsLeast {n | ∃ S, Separates S A B ∧ (cutEdges adj S).card = n} k ∧
      Tendsto (fun j => (k : ℝ) / (c * (N j) ^ ((D - 1) / D))) atTop (𝓝 0) ∧
      -(∑ s, bellEigenvalue k s * Real.log (bellEigenvalue k s)) =
        throatArea ℓ k / (4 * ℓ ^ 2) := by
  exact ⟨wasserstein_contraction hp hopt h₀ hle hδ hgap hm,
    cut_capacity_minimum hs hcard start finish P ha hb hdisjoint,
    isoperimetric_deficit_limit hD hc N (fun _ => k) hN (fun _ => by positivity) (fun _ => le_rfl),
    (bell_pair_entropy k).trans (calibrated_throat_area ℓ hℓ k).symm⟩

end QBDMathlib.Ch15
