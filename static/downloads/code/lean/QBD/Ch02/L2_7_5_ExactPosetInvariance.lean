module

public import QBD.Ch02.Defs
public import QBD.Ch01.T1_4_5_HistoryMonotonicity

@[expose] public section

namespace QBD.Ch02

variable {Ω : Type}

-- An occurrence's creation snapshot bounds all recorded predecessor heights.
def UsesSourceMaximum (D : Ω → Ω → Prop) (height : Ω → Nat) : Prop :=
  ∀ η, ∃ maximum : Nat, height η = maximum + 1 ∧
    AttainedHeightMaximum (fun ω => D ω η) height maximum

-- RelationChain lengths are always positive.
/-- Every recorded chain contains at least one relation step. -/
private theorem chain_positive {R : V → V → Prop} {m : Nat} {a b : V}
    (chain : RelationChain R m a b) : 0 < m := by
  cases chain <;> omega

-- Height increase for one recorded dependency.
/-- A dependency belongs to the creation maximum's incoming set, so its height is smaller. -/
theorem source_maximum_dependency_strict {D : Ω → Ω → Prop} {height : Ω → Nat}
    (maximum : UsesSourceMaximum D height) {ω η : Ω} (edge : D ω η) :
    height ω < height η := by
  obtain ⟨bound, eq, upper, _⟩ := maximum η
  have le := upper ω edge
  omega

-- Quantitative increase along recorded dependency chains.
/-- A chain of m dependencies increases causal height by at least m. -/
theorem dependency_chain_height {D : Ω → Ω → Prop} {height : Ω → Nat}
    (strict : ∀ ω η, D ω η → height ω < height η) {m : Nat} {ω η : Ω}
    (chain : RelationChain D m ω η) : height ω + m ≤ height η := by
  induction chain with
  | one edge => have lt := strict _ _ edge; omega
  | cons edge _ ih => have lt := strict _ _ edge; omega

/-- The occurrence-order conclusion is independent of the spatial search horizon. -/
theorem exact_poset_invariance {D : Ω → Ω → Prop} {height : Ω → Nat}
    (strict : ∀ ω η, D ω η → height ω < height η) :
    (∀ ω η, Reachable D ω η → height ω < height η) ∧
    (∀ ω η θ, Reachable D ω η → Reachable D η θ → Reachable D ω θ) ∧
    (∀ ω, ¬ Reachable D ω ω) ∧ (∀ ω η, Reachable D ω η → ¬ Reachable D η ω) := by
  have rising : StrictCausalMonotonicity D height := fun _ _ step => strict _ _ step
  have chainRising := rising.onReachable
  exact ⟨fun _ _ step => chainRising step, fun _ _ _ => Reachable.trans, rising.dag,
    fun _ _ forward backward => Nat.lt_asymm (chainRising forward) (chainRising backward)⟩

theorem source_maximum_poset_invariance {birth : Ω → Nat} {D : Ω → Ω → Prop} {height : Ω → Nat}
    (rules : CausalBirthRules birth D) (source : SourceMaximumHeight birth D height) :
    Ch01.HistoryMonotonicity birth D height := Ch01.monotonicity_of_history rules source

end QBD.Ch02

#print axioms QBD.Ch02.source_maximum_dependency_strict
#print axioms QBD.Ch02.dependency_chain_height
#print axioms QBD.Ch02.exact_poset_invariance
#print axioms QBD.Ch02.source_maximum_poset_invariance
