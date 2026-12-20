module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem incoming_height_bound {N : Nat} (G : TimestampedGraph (Fin N)) (u : Fin N)
    (M : Nat) (bound : ∀ e, G.edges e → G.H e ≤ M) : G.incomingMaximum u ≤ M := by
  rcases (G.incomingMaximum_spec u).2 with zero | ⟨x, active, attained⟩
  · simp [zero]
  · rw [attained]
    exact bound _ active

theorem evolution_height_bound {N : Nat} (G : TimestampedGraph (Fin N))
    (A D : Edge (Fin N) → Prop) (M : Nat) (bound : ∀ e, G.edges e → G.H e ≤ M) :
    ∀ e, (evolutionOperator G A D).H e ≤ M + 1 := by
  classical
  intro e
  unfold evolutionOperator
  dsimp
  split
  · unfold newCreationHeight
    have h := incoming_height_bound G e.1 M bound
    omega
  · split
    · rename_i old
      have h := bound e old.1
      omega
    · omega

theorem finite_horizon_height_bound {N : Nat} (G : Nat → TimestampedGraph (Fin N))
    (A D : Nat → Edge (Fin N) → Prop) (step : ∀ t, G (t + 1) = evolutionOperator (G t) (A t) (D t))
    (M : Nat) (initial : ∀ e, (G 0).edges e → (G 0).H e ≤ M) :
    ∀ t e, (G t).edges e → (G t).H e ≤ M + t := by
  intro t
  induction t with
  | zero => exact initial
  | succ t ih =>
    intro e _
    rw [step t]
    exact evolution_height_bound _ _ _ _ ih e

/-- Absent coordinates use zero, and heights zero through `B` use codes one through `B+1`. -/
def encodeBoundedActiveHeights {P : Type} (B : Nat)
    (snapshot : P → Option (Fin (B + 1))) : P → Fin (B + 2) :=
  fun e => match snapshot e with
  | none => ⟨0, by omega⟩
  | some h => ⟨h.val + 1, by have := h.isLt; omega⟩

theorem bounded_active_encoding_injective {P : Type} (B : Nat)
    {s t : P → Option (Fin (B + 1))}
    (eq : encodeBoundedActiveHeights B s = encodeBoundedActiveHeights B t) : s = t := by
  funext e
  have atE := congrArg (fun f : P → Fin (B + 2) => (f e).val) eq
  cases hs : s e <;> cases ht : t e <;> simp [encodeBoundedActiveHeights, hs, ht] at atE ⊢
  exact Fin.ext (by omega)

def boundedActiveSnapshot {N : Nat} (G : TimestampedGraph (Fin N)) (B : Nat)
    (bound : ∀ e, G.edges e → G.H e ≤ B) : Edge (Fin N) → Option (Fin (B + 1)) :=
  fun e => if h : G.E e = true then some ⟨G.H e, Nat.lt_succ_of_le (bound e h)⟩ else none

theorem bounded_snapshot_codes_determine_active_state {N B : Nat} {G H : TimestampedGraph (Fin N)}
    (gBound : ∀ e, G.edges e → G.H e ≤ B) (hBound : ∀ e, H.edges e → H.H e ≤ B)
    (codes : encodeBoundedActiveHeights B (boundedActiveSnapshot G B gBound) =
      encodeBoundedActiveHeights B (boundedActiveSnapshot H B hBound)) :
    G.E = H.E ∧ ∀ e, G.edges e → G.H e = H.H e := by
  have same := bounded_active_encoding_injective B codes
  have point (e : Edge (Fin N)) : G.E e = H.E e ∧ (G.edges e → G.H e = H.H e) := by
    have eq := congrFun same e
    cases hg : G.E e <;> cases hh : H.E e <;>
      simp [boundedActiveSnapshot, TimestampedGraph.edges, hg, hh] at eq ⊢
    exact eq
  exact ⟨funext fun e => (point e).1, fun e => (point e).2⟩

end QBD.Ch04

#print axioms QBD.Ch04.incoming_height_bound
#print axioms QBD.Ch04.evolution_height_bound
#print axioms QBD.Ch04.finite_horizon_height_bound
#print axioms QBD.Ch04.bounded_active_encoding_injective
#print axioms QBD.Ch04.bounded_snapshot_codes_determine_active_state
