import QBD.Core

namespace QBD.Ch06

/-- Signed adjacent Artin generators on `n` strands. -/
structure Crossing (n : Nat) where
  index : Fin (n - 1)
  positive : Bool
  deriving DecidableEq, Repr

def Crossing.inverse (g : Crossing n) : Crossing n :=
  ⟨g.index, !g.positive⟩

def Crossing.sign (g : Crossing n) : Int := if g.positive then 1 else -1

abbrev BraidWord (n : Nat) := List (Crossing n)

def generator (i : Fin (n - 1)) : Crossing n := ⟨i, true⟩

/-- Artin equivalence, with every relation allowed inside a word. -/
inductive BraidEquiv : BraidWord n → BraidWord n → Prop where
  | refl (word) : BraidEquiv word word
  | symm : BraidEquiv a b → BraidEquiv b a
  | trans : BraidEquiv a b → BraidEquiv b c → BraidEquiv a c
  | cons (g) : BraidEquiv a b → BraidEquiv (g :: a) (g :: b)
  | cancel (g) (tail) : BraidEquiv (g :: g.inverse :: tail) tail
  | braid (i j : Fin (n - 1)) (adjacent : i.val + 1 = j.val) (tail) :
      BraidEquiv (generator i :: generator j :: generator i :: tail)
        (generator j :: generator i :: generator j :: tail)
  | commute (i j : Fin (n - 1)) (apart : i.val + 1 < j.val) (tail) :
      BraidEquiv (generator i :: generator j :: tail) (generator j :: generator i :: tail)

/-- The Artin presentation of the braid group. -/
def ArtinBraid (n : Nat) := Quot (@BraidEquiv n)

def writhe : BraidWord n → Int
  | [] => 0
  | g :: tail => g.sign + writhe tail

/-- §6.2.1. A three-strand braid diagram with integer framing on the input ribbons. -/
structure TripartiteBraid where
  word : BraidWord 3
  twist : Fin 3 → Int

def TripartiteBraid.braid (b : TripartiteBraid) : ArtinBraid 3 := Quot.mk _ b.word

def TripartiteBraid.diagramWrithe (b : TripartiteBraid) : Int := writhe b.word

/-- The crossing number in the Artin presentation, expressed as a minimum predicate. -/
def IsMinimalCrossingDiagram (word : BraidWord n) : Prop :=
  ∀ other, BraidEquiv word other → word.length ≤ other.length

/-- §6.3.1. Crossing complexity evaluated at a minimal crossing count. -/
def CrossingComplexity (unitCost minimalCrossings : Nat) : Nat :=
  unitCost * minimalCrossings

/-- §6.3.2. Exact torsional complexity in an integral writhe coordinate. -/
def TorsionalComplexity (unitCost : Nat) (w : Int) : Nat :=
  unitCost * w.natAbs ^ 2

/-- A finite directed edge set, represented by a duplicate-free list. -/
structure TaskGraph (V : Type) where
  edges : List (Edge V)
  distinct : edges.Nodup

def TaskGraph.toDiGraph (G : TaskGraph V) : DiGraph V :=
  ⟨fun u v => (u, v) ∈ G.edges⟩

def TaskGraph.add (G : TaskGraph V) (e : Edge V) (fresh : e ∉ G.edges) : TaskGraph V :=
  ⟨e :: G.edges, List.nodup_cons.mpr ⟨fresh, G.distinct⟩⟩

def TaskGraph.delete [DecidableEq V] (G : TaskGraph V) (e : Edge V) : TaskGraph V :=
  ⟨G.edges.erase e, G.distinct.erase e⟩

/-- A legal addition excludes loops and an existing directed channel of length one or two. -/
structure LegalAdd (G : TaskGraph V) (e : Edge V) : Prop where
  notLoop : e.1 ≠ e.2
  fresh : e ∉ G.edges
  noTwoPath : ¬ ∃ w, G.toDiGraph.TwoPath e.1 w e.2

inductive Task [DecidableEq V] : TaskGraph V → TaskGraph V → Type where
  | add {G : TaskGraph V} (e) (legal : LegalAdd G e) : Task G (G.add e legal.fresh)
  | del {G : TaskGraph V} (e) (present : e ∈ G.edges) : Task G (G.delete e)

def Task.edge [DecidableEq V] {G H : TaskGraph V} : Task G H → Edge V
  | .add e _ | .del e _ => e

/-- The supplied footprint may include read sites as well as modified endpoints. -/
def Task.HorizonSupported [DecidableEq V] {G H : TaskGraph V}
    (dist : V → V → Nat) (radius : Nat) (footprint : V → Prop) (task : Task G H) : Prop :=
  footprint task.edge.1 ∧ footprint task.edge.2 ∧
    ∀ v, footprint v → dist task.edge.1 v ≤ radius ∨ dist task.edge.2 v ≤ radius

inductive TaskWord [DecidableEq V] : TaskGraph V → TaskGraph V → Type where
  | nil (G) : TaskWord G G
  | cons : Task G H → TaskWord H K → TaskWord G K

def Task.isAddition [DecidableEq V] {G H : TaskGraph V} : Task G H → Bool
  | .add .. => true
  | .del .. => false

def TaskWord.additions [DecidableEq V] {G H : TaskGraph V} : TaskWord G H → Nat
  | .nil _ => 0
  | .cons t tail => tail.additions + t.isAddition.toNat

def TaskWord.deletions [DecidableEq V] {G H : TaskGraph V} : TaskWord G H → Nat
  | .nil _ => 0
  | .cons t tail => tail.deletions + (!t.isAddition).toNat

def TaskWord.Respects [DecidableEq V] {G H : TaskGraph V}
    (allowed : ∀ {G H : TaskGraph V}, Task G H → Prop) : TaskWord G H → Prop
  | .nil _ => True
  | .cons t tail => allowed t ∧ tail.Respects allowed

/-- §6.1.1. A legal, horizon-supported rewrite to a simpler configuration, preserving
the registered invariant. The caller supplies the graph realization of the invariant
and the predicate selecting vacuum representatives. -/
def LocalReducibility [DecidableEq V] {I : Type}
    (horizon : ∀ {G H : TaskGraph V}, Task G H → Prop)
    (invariant : TaskGraph V → I) (vacuum : TaskGraph V → Prop)
    (cycleCount : TaskGraph V → Nat) (G : TaskGraph V) : Prop :=
  ∃ (H : TaskGraph V) (word : TaskWord G H), word.Respects horizon ∧
    (H.edges.length < G.edges.length ∨ cycleCount H < cycleCount G) ∧
    invariant H = invariant G ∧ vacuum H

/-- §6.4.1. The minimum cost of an admitted topology-changing path, when attained. -/
def IsUnwindingCost {Path : Type} (admitted : Path → Prop) (cost : Path → Nat)
    (minimum : Nat) : Prop :=
  (∃ p, admitted p ∧ cost p = minimum) ∧ ∀ p, admitted p → minimum ≤ cost p

/-- §6.4.1. A linear lower bound on admitted unwinding costs above the horizon. -/
def LinearBarrier {Path : Type} (admitted : Path → Prop) (cost : Path → Nat)
    (scale complexity horizon : Nat) : Prop :=
  0 < scale ∧ horizon < scale * complexity ∧
    ∀ p, admitted p → scale * complexity ≤ cost p

end QBD.Ch06
