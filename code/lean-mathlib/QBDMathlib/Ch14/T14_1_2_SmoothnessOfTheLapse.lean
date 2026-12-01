module

public import QBDMathlib.Ch14.L14_1_3_LocalCausalAverages
public import QBDMathlib.Ch14.L14_1_4_SobolevConvergence
public import QBDMathlib.Ch12.L12_1_5_SmoothnessViaEllipticRegularity

@[expose] public section

open Filter Topology
open scoped BigOperators ContDiff

namespace QBDMathlib.Ch14

/-- The Sobolev model supplies a common realization and its embedding estimates.
The calibrated vertex ratios have a uniform positive lower bound. -/
theorem smoothness_of_the_lapse {X E : Type*} {V : ℕ → Type*}
    [NormedAddCommGroup X] [NormedSpace ℝ X] [∀ n, Fintype (V n)]
    [NormedAddCommGroup E] [CompleteSpace E]
    (u : ℕ → E) (realize : E → X → ℝ) (f : ∀ n, V n → ℝ) (ψ : ∀ n, X → V n → ℝ)
    (hsteps : Summable fun n => ‖u (n + 1) - u n‖)
    (hrealize : ∀ x, Continuous (fun e => realize e x))
    (happrox : ∀ n, realize (u n) = localCausalAverage (ψ n) (f n))
    (hweight : ∀ n x v, 0 ≤ ψ n x v) (hnormalized : ∀ n x, ∑ v, ψ n x v = 1)
    {c : ℝ} (hc : 0 < c) (hbound : ∀ n v, c ≤ f n v)
    (H : E → ℕ → Prop) (s₀ : ℕ)
    (hbase : ∀ l, Tendsto u atTop (𝓝 l) → H l s₀)
    (hgain : ∀ l s, H l s → H l (s + 2))
    (hembed : ∀ l (s k : ℕ), k + 2 < s → H l s → ContDiff ℝ k (realize l)) :
    ∃ l, Tendsto u atTop (𝓝 l) ∧ (∀ x, c ≤ realize l x ∧ 0 < realize l x) ∧
      ContDiff ℝ ∞ (realize l) := by
  obtain ⟨l, hl, _⟩ := (sobolev_limit_of_summable_steps u hsteps).2
  refine ⟨l, hl, ?_, QBDMathlib.Ch12.smooth_of_sobolev_gain
    (realize l) (H l) s₀ (hbase l hl) (hgain l) (hembed l)⟩
  intro x
  have hlim : Tendsto (fun n => realize (u n) x) atTop (𝓝 (realize l x)) :=
    (hrealize x).tendsto l |>.comp hl
  have hcl : c ≤ realize l x := ge_of_tendsto hlim (Eventually.of_forall fun n => by
    change c ≤ realize (u n) x
    rw [happrox n]
    exact localCausalAverage_lower _ _ (hweight n) (hnormalized n) (hbound n) x)
  exact ⟨hcl, hc.trans_le hcl⟩

end QBDMathlib.Ch14
