module

public import Mathlib.Analysis.Normed.Group.Completeness
public import Mathlib.Topology.Algebra.InfiniteSum.Real

@[expose] public section

open Filter Topology

namespace QBDMathlib.Ch14

variable {E F : Type*} [NormedAddCommGroup E] [NormedAddCommGroup F]

theorem cauchySeq_of_summable_steps (u : ℕ → E)
    (h : Summable fun n => ‖u (n + 1) - u n‖) : CauchySeq u := by
  apply cauchySeq_of_summable_dist
  have heq : (fun n => dist (u n) (u n.succ)) = fun n => ‖u (n + 1) - u n‖ := by
    funext n
    rw [dist_comm, dist_eq_norm]
  rwa [heq]

theorem sobolev_limit_unique [CompleteSpace E] (u : ℕ → E) (h : CauchySeq u) :
    ∃! l, Tendsto u atTop (𝓝 l) := by
  obtain ⟨l, hl⟩ := cauchySeq_tendsto_of_complete h
  exact ⟨l, hl, fun _ hk => tendsto_nhds_unique hk hl⟩

theorem sobolev_limit_of_summable_steps [CompleteSpace E] (u : ℕ → E)
    (h : Summable fun n => ‖u (n + 1) - u n‖) :
    CauchySeq u ∧ ∃! l, Tendsto u atTop (𝓝 l) :=
  ⟨cauchySeq_of_summable_steps u h, sobolev_limit_unique u (cauchySeq_of_summable_steps u h)⟩

theorem sobolev_limit_compatible (embed : E → F) (he : Continuous embed)
    {u : ℕ → E} {v : ℕ → F} {l : E} {m : F}
    (hlevels : ∀ n, embed (u n) = v n)
    (hu : Tendsto u atTop (𝓝 l)) (hv : Tendsto v atTop (𝓝 m)) : embed l = m := by
  apply tendsto_nhds_unique _ hv
  simpa [Function.comp_def, hlevels] using (he.tendsto l).comp hu

/-- A common sequence represented in each Sobolev level has a unique compatible
limit at each level, with compatibility supplied by the continuous inclusions. -/
theorem sobolev_ladder_limits (H : ℕ → Type*) [∀ k, NormedAddCommGroup (H k)]
    [∀ k, CompleteSpace (H k)] (u : ∀ k, ℕ → H k)
    (embed : ∀ k, H (k + 1) → H k) (he : ∀ k, Continuous (embed k))
    (hseq : ∀ k n, embed k (u (k + 1) n) = u k n)
    (hsteps : ∀ k, Summable fun n => ‖u k (n + 1) - u k n‖) :
    ∃! l : ∀ k, H k, (∀ k, Tendsto (u k) atTop (𝓝 (l k))) ∧
      (∀ k, embed k (l (k + 1)) = l k) := by
  classical
  choose l hl huniq using fun k => (sobolev_limit_of_summable_steps (u k) (hsteps k)).2
  refine ⟨l, ⟨hl, fun k => sobolev_limit_compatible (embed k) (he k)
    (hseq k) (hl (k + 1)) (hl k)⟩, ?_⟩
  intro m hm
  funext k
  exact huniq k (m k) (hm.1 k)

end QBDMathlib.Ch14
