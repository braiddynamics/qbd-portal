module

public import Mathlib.Topology.MetricSpace.GromovHausdorff
public import Mathlib.Topology.MetricSpace.Completion
public import Mathlib.Topology.Sets.VietorisTopology

@[expose] public section

open Filter GromovHausdorff Metric Set TopologicalSpace
open scoped Topology

namespace QBDMathlib.Ch05

attribute [local instance] GromovHausdorff.AuxGluingStruct.metric

set_option backward.isDefEq.respectTransparency false in
/-- The successive optimal gluing construction used in Mathlib's completeness
proof, restricted to the compact closure of the union of the embedded copies. -/
theorem controlled_common_compact_realization (spaces : ℕ → GHSpace)
    (controlled : ∀ n, dist (spaces n) (spaces (n + 1)) ≤ (1 / 2 : ℝ) ^ n) :
    ∃ (Z : Type) (metric : MetricSpace Z),
      letI := metric
      ∃ _ : CompactSpace Z, ∀ n, ∃ f : (spaces n).Rep → Z, Isometry f := by
  let X n := (spaces n).Rep
  let Y := auxGluing X
  have E (n : ℕ) :
      GlueSpace (Y n).isom (isometry_optimalGHInjl (X n) (X (n + 1))) = (Y (n + 1)).Space := by
    dsimp only [Y, auxGluing]
  let castSpace n := cast (E n)
  have castIsometry (n : ℕ) : Isometry (castSpace n) := fun x y => by
    dsimp only [Y, auxGluing]
    exact rfl
  let step (n : ℕ) : (Y n).Space → (Y (n + 1)).Space :=
    castSpace n ∘ toGlueL (Y n).isom (isometry_optimalGHInjl (X n) (X (n + 1)))
  have stepIsometry (n : ℕ) : Isometry (step n) :=
    (castIsometry n).comp (toGlueL_isometry _ _)
  let Z₀ := Metric.InductiveLimit stepIsometry
  let Z := UniformSpace.Completion Z₀
  let Φ := toInductiveLimit stepIsometry
  let complete := ((↑) : Z₀ → Z)
  let embed (n : ℕ) := complete ∘ Φ n ∘ (Y n).embed
  have isometry (n : ℕ) : Isometry (embed n) :=
    UniformSpace.Completion.coe_isometry.comp ((toInductiveLimit_isometry _ _).comp (Y n).isom)
  let copies (n : ℕ) : NonemptyCompacts Z :=
    ⟨⟨range (embed n), isCompact_range (isometry n).continuous⟩, range_nonempty _⟩
  have oldRange (n : ℕ) : range (embed n) =
      range ((complete ∘ Φ n.succ ∘ castSpace n ∘ toGlueR (Y n).isom
        (isometry_optimalGHInjl (X n) (X n.succ))) ∘ optimalGHInjl (X n) (X n.succ)) := by
    simp only [embed, Φ]
    rw [← toInductiveLimit_commute stepIsometry]
    simp only [step, ← toGlue_commute, Function.comp_assoc]
  have newRange (n : ℕ) : range (embed n.succ) =
      range ((complete ∘ Φ n.succ ∘ castSpace n ∘ toGlueR (Y n).isom
        (isometry_optimalGHInjl (X n) (X n.succ))) ∘ optimalGHInjr (X n) (X n.succ)) := rfl
  have copiesCauchy : CauchySeq copies := by
    apply cauchySeq_of_le_geometric (1 / 2) 1 (by norm_num)
    intro n
    change hausdorffDist (range (embed n)) (range (embed n.succ)) ≤ 1 * (1 / 2 : ℝ) ^ n
    rw [one_mul, oldRange n, newRange n, range_comp, range_comp, hausdorffDist_image,
      hausdorffDist_optimal, ← dist_ghDist]
    · exact controlled n
    · exact UniformSpace.Completion.coe_isometry.comp
        ((toInductiveLimit_isometry _ _).comp ((castIsometry n).comp (toGlueR_isometry _ _)))
  let K := ⋃ A ∈ closure (range copies), (A : Set Z)
  have compact : IsCompact K := NonemptyCompacts.isCompact_biUnion_coe_of_isCompact
    (copiesCauchy.totallyBounded_range.closure.isCompact_of_isClosed isClosed_closure)
  have mem (n : ℕ) (x : X n) : embed n x ∈ K :=
    mem_iUnion₂.mpr ⟨copies n, subset_closure (mem_range_self n), mem_range_self x⟩
  refine ⟨K, inferInstance, isCompact_iff_compactSpace.mp compact, fun n => ?_⟩
  exact ⟨fun x => ⟨embed n x, mem n x⟩, fun x y => isometry n x y⟩

/-- From ordinary Gromov–Hausdorff precompactness extract a subsequence of
isometric representatives in a common compact metric space. -/
theorem common_compact_realization (spaces : ℕ → GHSpace)
    (compact : IsCompact (closure (range spaces))) :
    ∃ subseq : ℕ → ℕ, StrictMono subseq ∧
      ∃ (Z : Type) (metric : MetricSpace Z),
        letI := metric
        ∃ _ : CompactSpace Z, ∀ n, ∃ f : (spaces (subseq n)).Rep → Z, Isometry f := by
  obtain ⟨_, _, first, firstMono, converges⟩ :=
    compact.tendsto_subseq (fun n => subset_closure (mem_range_self n))
  obtain ⟨second, secondMono, close⟩ := exists_subseq_bounded_of_cauchySeq
    (spaces ∘ first) converges.cauchySeq (fun n => (1 / 2 : ℝ) ^ n) (fun n => by positivity)
  refine ⟨first ∘ second, firstMono.comp secondMono, ?_⟩
  apply controlled_common_compact_realization (spaces ∘ first ∘ second)
  intro n
  rw [dist_comm]
  exact (close n (second (n + 1)) (secondMono.monotone (Nat.le_succ n))).le

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.controlled_common_compact_realization
#print axioms QBDMathlib.Ch05.common_compact_realization
