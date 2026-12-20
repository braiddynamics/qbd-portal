module

public import QBD.Ch03.L3_3_4_EquivarianceOfSiteDefinition
public import QBD.Ch03.L3_3_5_ConflictResolution
public import QBD.Ch03.L3_3_6_CovariantConflictResolution
public import QBD.Ch03.L3_3_7_ScalabilityOfScheduler
public import QBD.Ch03.L3_3_8_ConditionalConflictDiameterTail

@[expose] public section

namespace QBD.Ch03

universe u

theorem equivariant_preserves_symmetry {Γ X : Type u} (act : Γ → X → X) (f : X → X)
    (equivariant : ∀ g x, f (act g x) = act g (f x)) {g : Γ} {x : X}
    (fixed : act g x = x) : act g (f x) = f x := by rw [← equivariant, fixed]

/-- At a fixed state, eligibility is invariant under the site relabeling. -/
theorem formalSymmetryFramework_eligible_invariant {Symmetry State Site Footprint Proposal : Type u}
    (F : FormalSymmetryFramework Symmetry State Site Footprint Proposal) {g : Symmetry} {x : State}
    (fixed : F.relabelState g x = x) (s : Site) :
    F.eligible x (F.relabelSite g s) ↔ F.eligible x s := by
  simpa only [fixed] using F.eligibility_equivariant g x s

/-- A joint update along an invariant selection preserves the symmetry of the input state. -/
theorem formalSymmetryFramework_preserves_automorphism
    {Symmetry State Site Footprint Proposal : Type u}
    (F : FormalSymmetryFramework Symmetry State Site Footprint Proposal) {g : Symmetry} {x : State}
    (fixed : F.relabelState g x = x) (selected : Site → Prop)
    (invariant : ∀ s, selected (F.relabelSite g s) ↔ selected s) :
    F.relabelState g (F.update x selected) = F.update x selected := by
  rw [F.joint_equivariant, fixed]
  congr 1
  funext s
  apply propext
  constructor
  · rintro ⟨t, chosen, rfl⟩
    exact (invariant t).mpr chosen
  · intro chosen
    obtain ⟨t, rfl⟩ := (F.site_bijective g).2 s
    exact ⟨t, (invariant t).mp chosen, rfl⟩

/-- Selecting every eligible site preserves each symmetry of the input state. -/
theorem formalSymmetryFramework_all_eligible_preserves_automorphism
    {Symmetry State Site Footprint Proposal : Type u}
    (F : FormalSymmetryFramework Symmetry State Site Footprint Proposal) {g : Symmetry} {x : State}
    (fixed : F.relabelState g x = x) :
    F.relabelState g (F.update x (F.eligible x)) = F.update x (F.eligible x) :=
  formalSymmetryFramework_preserves_automorphism F fixed (F.eligible x)
    (formalSymmetryFramework_eligible_invariant F fixed)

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

/-- Relabel each vertex of the ordered support of a geometric site. -/
def AnnotatedAutomorphism.actSite {N nv ne : Nat} {S : AnnotatedStateSpace N nv ne}
    (φ : AnnotatedAutomorphism S) (s : Fin N × Fin N × Fin N) : Fin N × Fin N × Fin N :=
  (φ.perm s.1, φ.perm s.2.1, φ.perm s.2.2)

/-- Eligibility and strict priority selection against proposed conflicts are invariant under relabeling. -/
theorem automorphism_preserves_sites_and_retained {N nv ne : Nat} {S : AnnotatedStateSpace N nv ne}
    (φ : AnnotatedAutomorphism S)
    (proposed : (Fin N × Fin N × Fin N) → Prop)
    (conflict : (Fin N × Fin N × Fin N) → (Fin N × Fin N × Fin N) → Prop)
    (score : (Fin N × Fin N × Fin N) → Nat)
    (proposalEquivariant : ∀ s, proposed (φ.actSite s) ↔ proposed s)
    (conflictEquivariant : ∀ s t, conflict (φ.actSite s) (φ.actSite t) ↔ conflict s t)
    (priorityEquivariant : ∀ s t, score (φ.actSite s) < score (φ.actSite t) ↔ score s < score t)
    (s : Fin N × Fin N × Fin N) :
    (GeometricSite S.snapshot.edges (φ.actSite s).1 (φ.actSite s).2.1 (φ.actSite s).2.2 ↔
      GeometricSite S.snapshot.edges s.1 s.2.1 s.2.2) ∧
    (Retained (fun s t => proposed t ∧ conflict s t) score (φ.actSite s) ↔
      Retained (fun s t => proposed t ∧ conflict s t) score s) := by
  refine ⟨annotated_site_equivariance φ s.1 s.2.1 s.2.2, ?_⟩
  have surjective (t : Fin N × Fin N × Fin N) : ∃ u, φ.actSite u = t := by
    obtain ⟨a, b, c⟩ := t
    obtain ⟨x, rfl⟩ := φ.bijective.2 a
    obtain ⟨y, rfl⟩ := φ.bijective.2 b
    obtain ⟨z, rfl⟩ := φ.bijective.2 c
    exact ⟨(x, y, z), rfl⟩
  constructor
  · intro keep t ht
    exact (priorityEquivariant t s).mp
      (keep (φ.actSite t) ⟨(proposalEquivariant t).mpr ht.1, (conflictEquivariant s t).mpr ht.2⟩)
  · intro keep t ht
    obtain ⟨u, rfl⟩ := surjective t
    exact (priorityEquivariant u s).mpr
      (keep u ⟨(proposalEquivariant u).mp ht.1, (conflictEquivariant s u).mp ht.2⟩)

end QBD.Ch03

#print axioms QBD.Ch03.equivariant_preserves_symmetry
#print axioms QBD.Ch03.formalSymmetryFramework_eligible_invariant
#print axioms QBD.Ch03.formalSymmetryFramework_preserves_automorphism
#print axioms QBD.Ch03.formalSymmetryFramework_all_eligible_preserves_automorphism
#print axioms QBD.Ch03.orbit_complete_addition_preserves_automorphism
#print axioms QBD.Ch03.orbit_splitting_breaks_automorphism
#print axioms QBD.Ch03.preservation_of_automorphisms
#print axioms QBD.Ch03.automorphism_preserves_sites_and_retained
