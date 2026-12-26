module

public import QBD.Ch01.L1_4_6_TimestampIrreflexivity
public import QBD.Ch01.L1_4_7_TransitiveCausalMonotonicity
public import QBD.Ch01.L1_4_8_LeastAdmissibleHeight

@[expose] public section

namespace QBD.Ch01

universe u

variable {Ω : Type u}

-- The order and least-labeling conclusions of Monotonicity of History.
structure HistoryMonotonicity (birth : Ω → Nat) (D : Ω → Ω → Prop) (h : Ω → Nat) : Prop where
  chain_height_increasing : ∀ {k : Nat} {chain : Fin k → Ω}, DirectDependencyChain D chain →
    ∀ {i j : Fin k}, i < j → h (chain i) + (j.val - i.val) ≤ h (chain j) ∧ h (chain i) < h (chain j)
  height_increasing : ∀ {ω η}, Reachable D ω η → h ω < h η
  irreflexive : ∀ ω, ¬ Reachable D ω ω
  asymmetric : ∀ {ω η}, Reachable D ω η → ¬ Reachable D η ω
  transitive : ∀ {ω η ζ}, Reachable D ω η → Reachable D η ζ → Reachable D ω ζ
  well_founded : WellFounded (Reachable D)
  least : PointwiseLeastAdmissible birth D h
  unique_least : ∀ c, PointwiseLeastAdmissible birth D c → ∀ η, h η = c η

-- Theorem 1.4.5 and §1.4.9 on creation-occurrence dependencies.
/-- The closure is a well-founded strict order under the height measure, and the
    source-maximum recurrence supplies the unique pointwise least admissible height. -/
theorem monotonicity_of_history {birth : Ω → Nat} {D : Ω → Ω → Prop} {h : Ω → Nat}
    (birthRules : CausalBirthRules birth D) (source : SourceMaximumHeight birth D h) :
    HistoryMonotonicity birth D h := by
  have admissible := source_max_is_admissible birthRules source
  have increases : ∀ {ω η}, Reachable D ω η → h ω < h η := dplus_height_strict_increase admissible
  have least : PointwiseLeastAdmissible birth D h :=
    source_max_least_admissible birthRules source
  refine ⟨?_, @increases, ?_, ?_, @Reachable.trans Ω D, ?_, least, ?_⟩
  · intro k chain dependencies i j order
    exact chain_height_strict_mono (source_max_chain_creation birthRules source dependencies) order
  · have strict : StrictCausalMonotonicity D h := fun _ _ step => admissible.2 _ _ step
    exact dependency_irreflexive strict
  · intro ω η forward backward
    exact Nat.lt_asymm (increases forward) (increases backward)
  · exact Subrelation.wf (fun path => increases path) (measure h).wf
  · intro c candidate η
    exact Nat.le_antisymm (least.2 c candidate.1 η) (candidate.2 h admissible η)

end QBD.Ch01

#print axioms QBD.Ch01.monotonicity_of_history
