module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem dynamic_move_disjointness {V : Type}
    (E A_edges D : Edge V → Prop)
    (hA : IsLegalAdditionSet E A_edges)
    (hD : IsLegalDeletionSet E D) :
    ∀ e, ¬ (A_edges e ∧ D e) := by
  intro e ⟨heA, heD⟩
  have h_not_in_E : ¬ (E e) := hA e heA
  have h_in_E : E e := hD e heD
  exact h_not_in_E h_in_E

theorem dynamic_race_free_invariance {V : Type}
    (E A_edges D : Edge V → Prop)
    (hA : IsLegalAdditionSet E A_edges)
    (hD : IsLegalDeletionSet E D) :
    ∀ e, A_edges e → ((E e ∨ A_edges e) ∧ ¬ (D e)) := by
  intro e heA
  constructor
  · exact Or.inr heA
  · intro heD
    have h_disjoint := dynamic_move_disjointness E A_edges D hA hD e
    exact h_disjoint ⟨heA, heD⟩

theorem parallel_addition_commutes {V : Type}
    (E : (Edge V → Prop)) (e1 e2 : Edge V) :
    merge_edge (merge_edge E e1) e2 = merge_edge (merge_edge E e2) e1 := by
  funext x
  dsimp [merge_edge]
  apply propext
  constructor
  · intro h
    rcases h with (hE | he1) | he2
    · exact Or.inl (Or.inl hE)
    · exact Or.inr he1
    · exact Or.inl (Or.inr he2)
  · intro h
    rcases h with (hE | he2) | he1
    · exact Or.inl (Or.inl hE)
    · exact Or.inr he2
    · exact Or.inl (Or.inr he1)

theorem parallel_addition_idempotent {V : Type}
    (E : (Edge V → Prop)) (e : Edge V) :
    merge_edge (merge_edge E e) e = merge_edge E e := by
  funext x
  dsimp [merge_edge]
  apply propext
  constructor
  · intro h
    rcases h with (hE | he1) | he2
    · exact Or.inl hE
    · exact Or.inr he1
    · exact Or.inr he2
  · intro h
    rcases h with hE | he
    · exact Or.inl (Or.inl hE)
    · exact Or.inr he

theorem evolutionOperator_perm_invariant {N : Nat} (G : TimestampedGraph (Fin N))
    (As As' Ds Ds' : List (Edge (Fin N))) (adds : As'.Perm As) (deletes : Ds'.Perm Ds) :
    evolutionOperator G (· ∈ As') (· ∈ Ds') = evolutionOperator G (· ∈ As) (· ∈ Ds) := by
  have addEq : (· ∈ As') = (· ∈ As) := funext fun _ => propext adds.mem_iff
  have delEq : (· ∈ Ds') = (· ∈ Ds) := funext fun _ => propext deletes.mem_iff
  rw [addEq, delEq]

end QBD.Ch04

#print axioms QBD.Ch04.dynamic_move_disjointness
#print axioms QBD.Ch04.dynamic_race_free_invariance
#print axioms QBD.Ch04.parallel_addition_commutes
#print axioms QBD.Ch04.parallel_addition_idempotent
#print axioms QBD.Ch04.evolutionOperator_perm_invariant
