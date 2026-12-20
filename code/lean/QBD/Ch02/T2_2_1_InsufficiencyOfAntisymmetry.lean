module

public import QBD.Ch02.L2_2_2_PathologyOfSelfLoops
public import QBD.Ch02.L2_2_3_ThermodynamicNullity

@[expose] public section

namespace QBD.Ch02

/--
THEOREM: Insufficiency of Antisymmetry
Formal counter-model proving that order-theoretic antisymmetry is physically
insufficient: the reflexive equality relation satisfies antisymmetry yet
contains a self-loop, demonstrating that irreflexivity is an independent axiom.
-/
theorem antisymmetry_insufficient :
    ∃ (V : Type) (R : CausalRelation V), IsAntisymmetric V R ∧ ¬ (IsIrreflexive V R) := by
  exact ⟨Bool, Eq, by
    intro u v h_fwd h_rev
    exact h_fwd
  , by
    intro h_irref
    have h_loop : ¬ (true = true) := h_irref true
    exact h_loop rfl
  ⟩

/-- An antisymmetric graph can contain a simple one-edge cycle which contributes no simple open path. -/
theorem insufficiency_of_antisymmetry :
    let E : Bool → Bool → Prop := Eq
    IsAntisymmetric Bool E ∧ ¬ DirectedCausalLink E ∧
    (∃ w : Walk ⟨E⟩ true true, w.IsCycle ∧ w.length = 1) ∧
    (∀ a b p, IsSimple a p →
      (DirectedEdgePath (fun e : Edge Bool => False ∨ e = (true, true)) a b p ↔
        DirectedEdgePath (fun _ => False) a b p)) := by
  exact ⟨fun _ _ eq _ => eq, fun directed => (directed true true rfl).1 rfl,
    self_loop_is_one_cycle ⟨Eq⟩ true rfl, fun a b p simple =>
      self_loop_simple_path_equivalence (fun _ => False) true a b p simple⟩

end QBD.Ch02

#print axioms QBD.Ch02.antisymmetry_insufficient
#print axioms QBD.Ch02.insufficiency_of_antisymmetry
