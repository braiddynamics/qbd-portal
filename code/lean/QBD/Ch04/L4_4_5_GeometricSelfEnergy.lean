module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

def boundary_decision_channels_per_vertex : Nat := 2

def triad_interaction_ports (num_vertices : Nat) : Nat :=
  num_vertices * boundary_decision_channels_per_vertex

theorem triad_interaction_ports_is_six :
    triad_interaction_ports 3 = 6 := by
  rfl

theorem simplicial_permittivity_scale :
    2 ^ (triad_interaction_ports 3) = 64 := by
  rfl

abbrev Chain1 (V : Type) := List (Int × V × V)

abbrev Chain2 (V : Type) := List (Int × V × V × V)

def boundary1 {V : Type} [DecidableEq V] : Chain1 V → V → Int
  | [], _ => 0
  | (k, u, v) :: rest, x =>
    (if x = v then k else 0) - (if x = u then k else 0) + boundary1 rest x

def simplexBoundary2 {V : Type} (k : Int) (a b c : V) : Chain1 V :=
  [(k, b, c), (-k, a, c), (k, a, b)]

def boundary2 {V : Type} : Chain2 V → Chain1 V
  | [] => []
  | (k, a, b, c) :: rest => simplexBoundary2 k a b c ++ boundary2 rest

theorem boundary1_append {V : Type} [DecidableEq V] (c1 c2 : Chain1 V) (x : V) :
    boundary1 (c1 ++ c2) x = boundary1 c1 x + boundary1 c2 x := by
  induction c1 with
  | nil => simp [boundary1]
  | cons hd tl ih =>
    rcases hd with ⟨k, u, v⟩
    simp [boundary1, ih]
    omega

theorem simplex_boundary1_boundary2 {V : Type} [DecidableEq V]
    (k : Int) (a b c x : V) :
    boundary1 (simplexBoundary2 k a b c) x = 0 := by
  simp [simplexBoundary2, boundary1]
  split <;> split <;> split <;> omega

theorem simplicial_boundary_cycle_closed {V : Type} [DecidableEq V]
    (c2 : Chain2 V) (x : V) :
    boundary1 (boundary2 c2) x = 0 := by
  induction c2 with
  | nil => rfl
  | cons hd tl ih =>
    rcases hd with ⟨k, a, b, c⟩
    simp [boundary2, boundary1_append, simplex_boundary1_boundary2, ih]

end QBD.Ch04

#print axioms QBD.Ch04.triad_interaction_ports_is_six
#print axioms QBD.Ch04.simplicial_permittivity_scale
#print axioms QBD.Ch04.simplicial_boundary_cycle_closed
