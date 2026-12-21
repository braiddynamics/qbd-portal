module

public import QBD.Ch01.L1_3_5_FiniteInformationSubstrate
public import QBD.Ch01.L1_5_5_RelationalVertexEmergence
public import QBD.Ch02.Defs
public import QBD.Ch03.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

universe u

/-- §4.1.1. Snapshot morphisms are typed directed edge lists. -/
abbrev CausHom {V : Type u} (G : RelTimestampedGraph V) (a b : V) :=
  {p : List (Edge V) // DirectedEdgePath G.edges a b p}

def causId {V : Type u} (G : RelTimestampedGraph V) (a : V) : CausHom G a a := ⟨[], rfl⟩

def causComp {V : Type u} {G : RelTimestampedGraph V} {a b c : V}
    (p : CausHom G a b) (q : CausHom G b c) : CausHom G a c :=
  ⟨p.val ++ q.val, p.property.append q.property⟩

/-- §4.1.2. Historical objects are predicates on immutable creation occurrences. -/
abbrev History (N : Nat) := CreationOccurrence N → Prop

def HistoricalInclusion {α : Type u} (A B : α → Prop) : Prop := ∀ e, A e → B e

def historyInclude {α : Type u} {A B : α → Prop} (h : HistoricalInclusion A B)
    (x : Subtype A) : Subtype B := ⟨x.val, h x.val x.property⟩

def historySupport {N : Nat} (A : History N) (e : Edge (Fin N)) : Prop :=
  ∃ w, A w ∧ w.edge = e

/-- §4.2.8. Eligible morphisms encode mediated influence. -/
abbrev EffectiveHom {V : Type u} (G : RelTimestampedGraph V) (a b : V) :=
  {p : CausHom G a b // IsMediatedPath G a b p.val}

/-- §4.3.1. An annotated graph has a global three-bit diagnostic at each ordered triple. -/
abbrev Graph (V : Type) := Edge V → Bool
abbrev Field (V : Type) := (V × V × V) → Fin 3 → Bool

def add {V : Type} (a b : Field V) : Field V :=
  fun p i => xor (a p i) (b p i)

def observe {V : Type} (E : Graph V) : Field V :=
  fun p i => match i.val with
    | 0 => xor (E (p.1, p.2.1)) (E (p.2.1, p.2.2))
    | 1 => xor (E (p.2.1, p.2.2)) (E (p.2.2, p.1))
    | _ => xor (E (p.2.2, p.1)) (E (p.1, p.2.1))

def edgeDifference {V : Type} (E F : Graph V) : Graph V :=
  fun e => xor (E e) (F e)

def transport {V : Type} (E F : Graph V) (b : Field V) : Field V :=
  add b (add (observe E) (observe F))

/-- §4.3.2. The awareness lift transports diagnostics along the graph change. -/
def lift {V A B : Type} (E F : Graph V) (k : A → B)
    (x : A × Field V) : B × Field V :=
  (k x.1, transport E F x.2)

/-- §4.3.3. Context extraction is projection to the base. -/
def extract {A S : Type} (x : A × S) : A := x.1

/-- §4.3.4. The meta-check copies the same diagnostic field. -/
def duplicate {A S : Type} (x : A × S) : (A × S) × S := (x, x.2)

abbrev BitVector (n : Nat) := Fin n → Bool
def zeroVec (n : Nat) : BitVector n := fun _ => false
def xorVec {n : Nat} (a b : BitVector n) : BitVector n := fun i => xor (a i) (b i)
def shiftOp {n : Nat} (offset x : BitVector n) : BitVector n := xorVec x offset
def IsAffineShift {n : Nat} (k : BitVector n → BitVector n) (offset : BitVector n) : Prop :=
  k (zeroVec n) = offset ∧ ∀ x y, k (xorVec x y) = xorVec (k x) y

/-- §4.5.3. Addition candidates are absent return chords with PUC and AEC checks. -/
def AdditionMode {N : Nat} (G : TimestampedGraph (Fin N)) (v w u : Fin N) : Prop :=
  GeometricConstructibility G.toDiGraph v w u ∧
    Ch02.ThreeDistinct v w u ∧ ¬ G.edges (u, v) ∧
    AcyclicEffectiveCausality ((addRecordedEdge (u, v) (newCreationHeight G u) G).toRel)

/-- §4.5.4. Deletion candidates are old directed triangles. -/
def DeletionMode {N : Nat} (G : TimestampedGraph (Fin N)) (v w u : Fin N) : Prop :=
  Ch02.ThreeDistinct v w u ∧ G.toDiGraph.ThreeCycle v w u

def vertexStress {N : Nat} (G : TimestampedGraph (Fin N)) (v : Fin N) : Nat :=
  finSum fun middle => ((canonicalTrianglesThrough G.E middle).filter
    (fun (first, last) => decide (v = first ∨ v = middle ∨ v = last))).length

def additionStress {N : Nat} (G : TimestampedGraph (Fin N)) (v w u : Fin N) : Nat :=
  vertexStress G v + vertexStress G w + vertexStress G u

def deletionStress {N : Nat} (G : TimestampedGraph (Fin N)) (v w u : Fin N) : Nat :=
  additionStress G v w u - 1

/-- §4.5.1. The discrete scan yields candidates with data for weighting the frozen proposals. -/
structure UniversalConstructor {N : Nat} (G : TimestampedGraph (Fin N)) where
  additions : (Fin N × Fin N × Fin N) → Prop
  deletions : (Fin N × Fin N × Fin N) → Prop
  additions_spec : ∀ v w u, additions (v, w, u) ↔ AdditionMode G v w u
  deletions_spec : ∀ v w u, deletions (v, w, u) ↔ DeletionMode G v w u

def scanConstructor {N : Nat} (G : TimestampedGraph (Fin N)) : UniversalConstructor G where
  additions p := AdditionMode G p.1 p.2.1 p.2.2
  deletions p := DeletionMode G p.1 p.2.1 p.2.2
  additions_spec _ _ _ := Iff.rfl
  deletions_spec _ _ _ := Iff.rfl

def IsLegalAdditionSet {V : Type u} (E A : Edge V → Prop) : Prop := ∀ e, A e → ¬ E e
def IsLegalDeletionSet {V : Type u} (E D : Edge V → Prop) : Prop := ∀ e, D e → E e

def merge_edge {V : Type u} (E : Edge V → Prop) (e : Edge V) : Edge V → Prop :=
  fun x => E x ∨ x = e

/-- §4.6.1. Reciprocal winners cancel before frozen deletions are applied. -/
def retainedAdditions {V : Type u} (A : Edge V → Prop) (e : Edge V) : Prop :=
  A e ∧ ¬ A (e.2, e.1)

def evolutionEdges {V : Type u} (E A D : Edge V → Prop) (e : Edge V) : Prop :=
  (E e ∨ A e) ∧ ¬ D e

noncomputable def evolutionOperator {N : Nat} (G : TimestampedGraph (Fin N))
    (A D : Edge (Fin N) → Prop) : TimestampedGraph (Fin N) := by
  classical
  exact ⟨fun e => decide (evolutionEdges G.edges (retainedAdditions A) D e),
    fun e => if retainedAdditions A e then newCreationHeight G e.1
      else if G.edges e ∧ ¬ D e then G.H e else 0⟩

/-- Apply the realization to the substrate, appending a record for each retained birth. -/
noncomputable def evolveSubstrate {N : Nat} (G : CausalGraphSubstrate N)
    (A D : Edge (Fin N) → Prop) : CausalGraphSubstrate N := by
  classical
  let new := (List.finRange N).flatMap fun u =>
    (List.finRange N).filterMap fun v =>
      if retainedAdditions A (u, v) then
        some (CreationOccurrence.mk (u, v) (G.tick + 1) (newCreationHeight G.snapshot u))
      else none
  exact ⟨G.tick + 1, evolutionOperator G.snapshot A D,
    fun e => if retainedAdditions A e then G.tick + 1 else G.activeBirth e,
    G.ledger ++ new⟩

end QBD.Ch04
