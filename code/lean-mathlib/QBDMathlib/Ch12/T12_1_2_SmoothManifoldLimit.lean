module

public import QBDMathlib.Ch12.L12_1_4_HeatKernelAsymptotics
public import QBDMathlib.Ch12.L12_1_5_SmoothnessViaEllipticRegularity
public import QBDMathlib.Ch12.L12_1_6_OllivierRicciAsymptoticLimit

@[expose] public section

open Filter MeasureTheory
open scoped Topology ContDiff

namespace QBDMathlib.Ch12

/-- The spectral and heat comparisons and elliptic gain apply on a common smooth comparison. -/
theorem smooth_manifold_limit {X Y : Type*}
    [NormedAddCommGroup X] [NormedSpace ℝ X]
    [NormedAddCommGroup Y] [NormedSpace ℝ Y]
    (q t r K ε : ℕ → ℝ) (q₀ : ℝ) (f : X → Y) (H : ℕ → Prop) (s₀ : ℕ)
    (J cov : Matrix (Fin 4) (Fin 4) ℝ)
    (ht : ∀ i, 0 < t i) (he : Tendsto ε atTop (𝓝 0))
    (hq : ∀ i, |q i - q₀| ≤ ε i * |q₀|)
    (hheat : ∀ i, |K i - gaussianKernel 4 (t i) (r i)| ≤ ε i * gaussianKernel 4 (t i) (r i))
    (hbase : H s₀) (hgain : ∀ s, H s → H (s + 2))
    (hembed : ∀ s k : ℕ, k + 2 < s → H s → ContDiff ℝ k f)
    (hJ : Function.Injective J.vecMul) (hcov : cov.PosDef)
    {M : Type*} [MeasurableSpace M] (ν : Measure M) (ρ : M → ℝ)
    (Ric : M → Fin 4 → Fin 4 → ℝ) (σ : M → Measure (Fin 4 → ℝ))
    (hint : ∀ x i j, Integrable (fun n => n i * n j) (σ x))
    (hiso : ∀ x i j, ∫ n, n i * n j ∂σ x = if i = j then (4 : ℝ)⁻¹ else 0) :
    Tendsto q atTop (𝓝 q₀) ∧
      Tendsto (fun i => K i / gaussianKernel 4 (t i) (r i)) atTop (𝓝 1) ∧
      ContDiff ℝ ∞ f ∧ (inverseMetric J cov).PosDef ∧
      (∃! g, inverseMetric J cov * g = 1) ∧
      (∫ x, ρ x * ((∫ n, ∑ i, ∑ j, Ric x i j * (n i * n j) ∂σ x) / (2 * (4 + 2))) ∂ν) =
        (1 / (2 * 4 * (4 + 2))) * ∫ x, ρ x * (∑ i, Ric x i i) ∂ν :=
  ⟨rayleigh_tendsto_of_relative_error q q₀ ε he hq,
    gaussianKernel_relative_tendsto 4 t r K ε ht he hheat,
    smooth_of_sobolev_gain f H s₀ hbase hgain hembed,
    inverseMetric_posDef J cov hJ hcov, metric_unique J cov hJ hcov,
    continuum_action_of_isotropic_moments ν 4 ρ Ric σ hint hiso⟩

end QBDMathlib.Ch12
