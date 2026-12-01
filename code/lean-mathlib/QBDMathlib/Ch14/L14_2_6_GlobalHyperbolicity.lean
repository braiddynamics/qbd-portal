module

public import QBD.Ch14.L14_2_6_GlobalHyperbolicityCore
public import Mathlib.Geometry.Manifold.ContMDiff.Basic
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Order.OrderClosed

@[expose] public section

open Set
open scoped ContDiff Manifold

namespace QBDMathlib.Ch14

/-- The curve predicate specifies the future-directed causal curves in the comparison.
Each interval carries its own curve predicate so monotonicity is imposed there. -/
def IsGlobalTime {M : Type*} (causal : ℝ → ℝ → (ℝ → M) → Prop) (T : M → ℝ) : Prop :=
  ∀ a b γ, causal a b γ → StrictMonoOn (T ∘ γ) (Icc a b)

def IsSmoothGlobalTime {M : Type*} [NormedAddCommGroup M] [NormedSpace ℝ M]
    (causal : ℝ → ℝ → (ℝ → M) → Prop) (T : M → ℝ) : Prop :=
  ContDiff ℝ ∞ T ∧ IsGlobalTime causal T

theorem globalTime_lt_of_causal_curve {M : Type*}
    {causal : ℝ → ℝ → (ℝ → M) → Prop} {T : M → ℝ}
    (hT : IsGlobalTime causal T) {a b : ℝ} {γ : ℝ → M} (hγ : causal a b γ) (hab : a < b) :
    T (γ a) < T (γ b) :=
  hT a b γ hγ (left_mem_Icc.mpr hab.le) (right_mem_Icc.mpr hab.le) hab

theorem no_closed_causal_curve {M : Type*} {causal : ℝ → ℝ → (ℝ → M) → Prop} {T : M → ℝ}
    (hT : IsGlobalTime causal T) {a b : ℝ} {γ : ℝ → M} (hγ : causal a b γ) (hab : a < b) :
    γ a ≠ γ b := by
  intro heq
  have h := globalTime_lt_of_causal_curve hT hγ hab
  rw [heq] at h
  exact (lt_irrefl _) h

theorem compact_diamond_of_closed_comparison {M : Type*} [TopologicalSpace M]
    {diamond cylinder : Set M} (hclosed : IsClosed diamond)
    (hcylinder : IsCompact cylinder) (hcontained : diamond ⊆ cylinder) : IsCompact diamond :=
  hcylinder.of_isClosed_subset hclosed hcontained

theorem compact_diamond_time_slab {M : Type*} [TopologicalSpace M]
    (diamond : Set M) (hd : IsCompact diamond) (T : M → ℝ) (hT : Continuous T)
    (t₀ t₁ : ℝ) : IsCompact (diamond ∩ T ⁻¹' Icc t₀ t₁) :=
  hd.inter_right (isClosed_Icc.preimage hT)

section Manifold

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
    [TopologicalSpace M] [ChartedSpace H M] (I : ModelWithCorners ℝ E H)

/-- Smooth global time on a manifold with the specified smooth model. -/
def IsSmoothManifoldGlobalTime
    (causal : ℝ → ℝ → (ℝ → M) → Prop) (T : M → ℝ) : Prop :=
  ContMDiff I 𝓘(ℝ, ℝ) ∞ T ∧ IsGlobalTime causal T

theorem manifold_compact_diamond_time_slab
    {causal : ℝ → ℝ → (ℝ → M) → Prop} {T : M → ℝ}
    (hT : IsSmoothManifoldGlobalTime I causal T)
    (diamond : Set M) (hd : IsCompact diamond) (t₀ t₁ : ℝ) :
    IsCompact (diamond ∩ T ⁻¹' Icc t₀ t₁) :=
  compact_diamond_time_slab diamond hd T hT.1.continuous t₀ t₁

end Manifold

theorem finite_causal_diamond_compact {V : Type} [TopologicalSpace V] (r : V → V → Prop)
    (p q : V) (s : Set V) (hs : s.Finite) :
    IsCompact (s ∩ {x | QBD.Ch14.causalDiamond r p q x}) :=
  (hs.subset inter_subset_left).isCompact

end QBDMathlib.Ch14
