module

public import QBD.Ch02.Defs

@[expose] public section

namespace QBD.Ch02

universe u

-- Define a Causal Relation as a binary predicate mapping pairs to a Proposition
def CausalRelation (V : Type) := V → V → Prop

-- Define standard mathematical Antisymmetry
def IsAntisymmetric (V : Type) (R : CausalRelation V) : Prop :=
  ∀ u v : V, R u v → R v u → u = v

-- Define Strict Irreflexivity
def IsIrreflexive (V : Type) (R : CausalRelation V) : Prop :=
  ∀ v : V, ¬ R v v

-- Define Strict Asymmetry
def IsAsymmetric (V : Type) (R : CausalRelation V) : Prop :=
  ∀ u v : V, R u v → ¬ R v u

/--
THEOREM 2: Asymmetry Implies Irreflexivity
Proves the internal cohesion of Axiom 1: if a relation is asymmetric,
it is topologically impossible for an event to act as its own antecedent.
-/
theorem asymmetry_implies_irreflexivity (R : CausalRelation V) (h_asym : IsAsymmetric V R) :
    IsIrreflexive V R := by
  intro v h_loop
  -- Asymmetry on the same node (v, v) yields a direct contradiction
  exact h_asym v v h_loop h_loop

/--
THEOREM 3: Relational Completeness of the Primitive
Formally seals the logic of Chapter 2 by proving that Asymmetry is the exact
algebraic conjunction of Irreflexivity and Antisymmetry.
-/
theorem asymmetry_equiv_irreflexive_and_antisymmetric (R : CausalRelation V) :
    IsAsymmetric V R ↔ (IsIrreflexive V R ∧ IsAntisymmetric V R) := by
  constructor
  · intro h_asym
    constructor
    · -- Forward Direction: Asymmetry implies Irreflexivity
      intro v h_loop
      exact h_asym v v h_loop h_loop
    · -- Forward Direction: Asymmetry implies Antisymmetry vacuously via contradiction
      intro u v h_fwd h_rev
      have h_contra : False := h_asym u v h_fwd h_rev
      exact False.elim h_contra
  · intro h_conj
    intro u v h_fwd h_rev
    -- Reverse Direction: Unpack the conjunction
    have h_irref := h_conj.left
    have h_anti  := h_conj.right
    -- Antisymmetry forces the endpoints to be identical
    have h_eq : u = v := h_anti u v h_fwd h_rev
    rw [h_eq] at h_fwd
    -- Irreflexivity annihilates the resulting self-loop
    exact h_irref v h_fwd

/-- A self-edge is a simple closed walk of length one. -/
theorem self_loop_is_one_cycle {V : Type u} (G : DiGraph V) (x : V) (loop : G.Adj x x) :
    ∃ walk : Walk G x x, walk.IsCycle ∧ walk.length = 1 := by
  exact ⟨.cons loop (.nil x), ⟨Nat.zero_lt_succ 0, by simp [Walk.vertices]⟩, rfl⟩

theorem dag_excludes_self_loop {V : Type u} {G : DiGraph V} (dag : G.DAG) (x : V) : ¬ G.Adj x x := by
  intro loop
  obtain ⟨walk, cycle, _⟩ := self_loop_is_one_cycle G x loop
  exact Walk.no_cycle_in_dag dag walk cycle

end QBD.Ch02

#print axioms QBD.Ch02.self_loop_is_one_cycle
#print axioms QBD.Ch02.dag_excludes_self_loop
#print axioms QBD.Ch02.asymmetry_implies_irreflexivity
#print axioms QBD.Ch02.asymmetry_equiv_irreflexive_and_antisymmetric
