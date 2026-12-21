module

public import QBD.Ch03.Defs

@[expose] public section

namespace QBD.Ch03

universe u

/-- A geometric site has a unique simple support and a fresh return edge. -/
def GeometricSite {V : Type u} (E : Edge V → Prop) (v w u : V) : Prop :=
  Ch02.GeometricConstructibility ⟨fun a b => E (a,b)⟩ v w u ∧ ¬ E (u,v)

theorem equivariance_of_site_definition {V : Type u} {E : Edge V → Prop}
    (φ : GraphAutomorphism V E) (v w u : V) :
    GeometricSite E (φ.perm v) (φ.perm w) (φ.perm u) ↔ GeometricSite E v w u := by
  constructor
  · rintro ⟨⟨⟨vw, wu, vu, first, second⟩, bypass, unique⟩, fresh⟩
    refine ⟨⟨⟨fun h => vw (congrArg φ.perm h), fun h => wu (congrArg φ.perm h),
      fun h => vu (congrArg φ.perm h), (φ.preserves_edges ..).mp first, (φ.preserves_edges ..).mp second⟩,
      fun h => bypass ((φ.preserves_edges ..).mpr h), ?_⟩, fun h => fresh ((φ.preserves_edges ..).mpr h)⟩
    rintro x ⟨left, right⟩
    exact φ.bijective.1 (unique (φ.perm x) ⟨(φ.preserves_edges ..).mpr left, (φ.preserves_edges ..).mpr right⟩)
  · rintro ⟨⟨⟨vw, wu, vu, first, second⟩, bypass, unique⟩, fresh⟩
    refine ⟨⟨⟨fun h => vw (φ.bijective.1 h), fun h => wu (φ.bijective.1 h),
      fun h => vu (φ.bijective.1 h), (φ.preserves_edges ..).mpr first, (φ.preserves_edges ..).mpr second⟩,
      fun h => bypass ((φ.preserves_edges ..).mp h), ?_⟩, fun h => fresh ((φ.preserves_edges ..).mp h)⟩
    rintro y ⟨left, right⟩
    obtain ⟨x, rfl⟩ := φ.bijective.2 y
    exact congrArg φ.perm (unique x ⟨(φ.preserves_edges ..).mp left, (φ.preserves_edges ..).mp right⟩)

/-- Annotated automorphisms preserve the heights and membership of active edges. -/
theorem annotated_site_equivariance {N nv ne : Nat} {G : AnnotatedStateSpace N nv ne}
    (φ : AnnotatedAutomorphism G) (v w u : Fin N) :
    GeometricSite G.snapshot.edges (φ.perm v) (φ.perm w) (φ.perm u) ↔ GeometricSite G.snapshot.edges v w u :=
  equivariance_of_site_definition φ.toGraphAutomorphism v w u

end QBD.Ch03

#print axioms QBD.Ch03.equivariance_of_site_definition
#print axioms QBD.Ch03.annotated_site_equivariance
