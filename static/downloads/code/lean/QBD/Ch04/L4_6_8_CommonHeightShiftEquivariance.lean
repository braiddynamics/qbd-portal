module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

def CommonHeightShift {N : Nat} (G G' : TimestampedGraph (Fin N)) (c : Int) : Prop :=
  G.E = G'.E ∧ ∀ e, G.edges e → (G'.H e : Int) = (G.H e : Int) + c

theorem active_comparisons_shift {N : Nat} {G G' : TimestampedGraph (Fin N)} {c : Int}
    (shift : CommonHeightShift G G' c) {e f : Edge (Fin N)} (he : G.edges e) (hf : G.edges f) :
    G'.H e < G'.H f ↔ G.H e < G.H f := by
  have first := shift.2 e he
  have second := shift.2 f hf
  omega

private theorem incoming_maximum_attained {N : Nat} (G : TimestampedGraph (Fin N)) (u : Fin N)
    (nonempty : ∃ x, G.edges (x, u)) :
    ∃ x, G.edges (x, u) ∧ G.incomingMaximum u = G.H (x, u) := by
  rcases (G.incomingMaximum_spec u).2 with zero | attained
  · obtain ⟨x, hx⟩ := nonempty
    have bound := (G.incomingMaximum_spec u).1 x hx
    change G.H (x, u) ≤ G.incomingMaximum u at bound
    exact ⟨x, hx, by omega⟩
  · exact attained

theorem new_height_shift {N : Nat} {G G' : TimestampedGraph (Fin N)} {c : Int}
    (shift : CommonHeightShift G G' c) (u : Fin N) (incoming : ∃ x, G.edges (x, u)) :
    (newCreationHeight G' u : Int) = (newCreationHeight G u : Int) + c := by
  obtain ⟨x, hx, maxX⟩ := incoming_maximum_attained G u incoming
  have same (y : Fin N) : G'.edges (y, u) ↔ G.edges (y, u) := by
    change G'.E (y, u) = true ↔ G.E (y, u) = true
    rw [shift.1]
  obtain ⟨y, hy, maxY⟩ := incoming_maximum_attained G' u
    (let ⟨z, hz⟩ := incoming; ⟨z, (same z).2 hz⟩)
  have lower := (G'.incomingMaximum_spec u).1 x ((same x).2 hx)
  have upper := (G.incomingMaximum_spec u).1 y ((same y).1 hy)
  change G'.H (x, u) ≤ G'.incomingMaximum u at lower
  change G.H (y, u) ≤ G.incomingMaximum u at upper
  have sx := shift.2 (x, u) hx
  have sy := shift.2 (y, u) ((same y).1 hy)
  unfold newCreationHeight
  omega

theorem evolution_height_shift {N : Nat} {G G' : TimestampedGraph (Fin N)} {c : Int}
    (shift : CommonHeightShift G G' c) (A D : Edge (Fin N) → Prop)
    (incoming : ∀ e, retainedAdditions A e → ∃ x, G.edges (x, e.1)) :
    CommonHeightShift (evolutionOperator G A D) (evolutionOperator G' A D) c := by
  classical
  have same : G.edges = G'.edges := congrArg (fun p => fun e => p e = true) shift.1
  constructor
  · unfold evolutionOperator
    simp only [same]
  · intro e active
    change decide (evolutionEdges G.edges (retainedAdditions A) D e) = true at active
    have present := of_decide_eq_true active
    by_cases added : retainedAdditions A e
    · simpa [evolutionOperator, added] using new_height_shift shift e.1 (incoming e added)
    · have old : G.edges e ∧ ¬ D e := ⟨present.1.resolve_right added, present.2⟩
      have old' : G'.edges e ∧ ¬ D e :=
        ⟨(congrFun same e).mp old.1, old.2⟩
      simpa only [evolutionOperator, ite_eq_right added, ite_eq_left old,
        ite_eq_left old'] using shift.2 e old.1

def normalizeActiveHeights {N : Nat} (G : TimestampedGraph (Fin N)) (minHeight : Nat) :
    TimestampedGraph (Fin N) :=
  ⟨G.E, fun e => if G.E e then G.H e - minHeight else 0⟩

theorem bounded_shift_representative {N : Nat} (G : TimestampedGraph (Fin N)) (minHeight span : Nat)
    (within : ∀ e, G.edges e → minHeight ≤ G.H e ∧ G.H e ≤ minHeight + span) :
    CommonHeightShift G (normalizeActiveHeights G minHeight) (-(minHeight : Int)) ∧
    ∀ e, (normalizeActiveHeights G minHeight).edges e →
      (normalizeActiveHeights G minHeight).H e ≤ span := by
  have height (e : Edge (Fin N)) (active : G.edges e) :
      (normalizeActiveHeights G minHeight).H e = G.H e - minHeight := by
    unfold normalizeActiveHeights
    exact ite_eq_left active
  refine ⟨⟨rfl, fun e active => ?_⟩, fun e active => ?_⟩
  · rw [height e active]
    have lower := (within e active).1
    omega
  · rw [height e active]
    have upper := (within e active).2
    omega

end QBD.Ch04

#print axioms QBD.Ch04.active_comparisons_shift
#print axioms QBD.Ch04.new_height_shift
#print axioms QBD.Ch04.evolution_height_shift
#print axioms QBD.Ch04.bounded_shift_representative
