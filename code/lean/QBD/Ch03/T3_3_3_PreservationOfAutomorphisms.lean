import QBD.Ch03.L3_3_4_EquivarianceOfSiteDefinition
import QBD.Ch03.L3_3_5_ConflictResolution
import QBD.Ch03.L3_3_6_CovariantConflictResolution
import QBD.Ch03.L3_3_7_ScalabilityOfScheduler
import QBD.Ch03.L3_3_8_ConditionalConflictDiameterTail

namespace QBD.Ch03

universe u

theorem equivariant_preserves_symmetry {Γ X : Type u} (act : Γ → X → X) (f : X → X)
    (equivariant : ∀ g x, f (act g x) = act g (f x)) {g : Γ} {x : X}
    (fixed : act g x = x) : act g (f x) = f x := by rw [← equivariant, fixed]

/-- Selection is invariant precisely when it is constant on the induced orbits. -/
theorem invariant_iff_union_of_orbits {Γ S : Type u} (act : Γ → S → S) (selected : S → Prop) :
    (∀ g s, selected (act g s) ↔ selected s) ↔
      (∀ s t, (∃ g, act g s = t) → (selected t ↔ selected s)) :=
  ⟨fun h s _ ⟨g, equal⟩ => equal ▸ h g s, fun h g s => h s (act g s) ⟨g, rfl⟩⟩

/-- Orbit-complete additions preserve every corresponding graph automorphism. -/
theorem orbit_complete_addition_preserves_automorphism {V : Type u} (E A : Edge V → Prop)
    (φ : GraphAutomorphism V E) (equivariant : ∀ u v, A (φ.perm u, φ.perm v) ↔ A (u, v)) :
    ∀ u v, (E (φ.perm u, φ.perm v) ∨ A (φ.perm u, φ.perm v)) ↔ (E (u, v) ∨ A (u, v)) :=
  fun u v => or_congr (φ.preserves_edges u v) (equivariant u v)

/-- A fresh distinguishable addition breaks successor symmetry when its image is omitted. -/
theorem orbit_splitting_breaks_automorphism {V : Type u} (E A : Edge V → Prop)
    (φ : GraphAutomorphism V E) (u v : V) (fresh : ¬ E (u, v)) (chosen : A (u, v))
    (omitted : ¬ A (φ.perm u, φ.perm v)) :
    ¬ (∀ u v, (E (φ.perm u, φ.perm v) ∨ A (φ.perm u, φ.perm v)) ↔ (E (u, v) ∨ A (u, v))) := by
  intro successor
  rcases (successor u v).mpr (Or.inr chosen) with edge | selected
  · exact fresh ((φ.preserves_edges u v).mp edge)
  · exact omitted selected

/-- Invariant choices preserve an equivariant deterministic merge and the corresponding finite kernel. -/
theorem preservation_of_automorphisms {State Outcome : Type u} [DecidableEq State]
    (law : State → List (Outcome × Rat)) (merge : State → Outcome → State)
    (stateMap : State → State) (outcomeMap : Outcome → Outcome) (injective : Function.Injective stateMap)
    (lawMap : ∀ G, (law (stateMap G)).Perm ((law G).map fun row => (outcomeMap row.1, row.2)))
    (mergeMap : ∀ G o, merge (stateMap G) (outcomeMap o) = stateMap (merge G o)) :
    (∀ G o, stateMap G = G → outcomeMap o = o → stateMap (merge G o) = merge G o) ∧
    (∀ G F, transitionMass law merge (stateMap G) (stateMap F) = transitionMass law merge G F) := by
  exact ⟨fun G o fixedG fixedO => by rw [← mergeMap, fixedG, fixedO],
    covariant_conflict_resolution law merge stateMap outcomeMap injective lawMap mergeMap⟩

end QBD.Ch03

#print axioms QBD.Ch03.equivariant_preserves_symmetry
#print axioms QBD.Ch03.invariant_iff_union_of_orbits
#print axioms QBD.Ch03.orbit_complete_addition_preserves_automorphism
#print axioms QBD.Ch03.orbit_splitting_breaks_automorphism
#print axioms QBD.Ch03.preservation_of_automorphisms
