module

public import QBD.Ch08.Defs

@[expose] public section

open QBD.Ch02

namespace QBD.Ch08

/-- The reflected proposal is rejected in the fixed background if a distinct
short channel already exists. -/
theorem mirror_puc_violation (G : DiGraph V) {v w u : V}
    (alternative : G.Adj v u ∨ ∃ x, x ≠ w ∧ G.Adj v x ∧ G.Adj x u) :
    ¬ GeometricConstructibility G v w u := by
  rintro ⟨_, bypass, unique⟩
  rcases alternative with direct | ⟨x, distinct, enters, exits⟩
  · exact bypass direct
  · exact distinct (unique x ⟨enters, exits⟩)

/-- A global reversal preserves the PUC test when the endpoints are reversed too. -/
theorem full_orientation_reversal_preserves_puc (G : DiGraph V) (v w u : V) :
    GeometricConstructibility (⟨fun a b => G.Adj b a⟩ : DiGraph V) u w v ↔
      GeometricConstructibility G v w u := by
  change (_ ∧ _) ↔ (_ ∧ _)
  constructor <;> rintro ⟨⟨a,b,c,e,f⟩, noDirect, unique⟩ <;>
    exact ⟨⟨b.symm, a.symm, c.symm, f, e⟩, noDirect, fun x hx => unique x ⟨hx.2,hx.1⟩⟩

end QBD.Ch08

#print axioms QBD.Ch08.mirror_puc_violation
#print axioms QBD.Ch08.full_orientation_reversal_preserves_puc
