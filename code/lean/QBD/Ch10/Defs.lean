module

public import QBD.Ch03.BinaryPauli
public import Std

@[expose] public section

namespace QBD.Ch10

abbrev WritheTriple := Int × Int × Int
def wZero : WritheTriple := (-1, -1, -1)
def wOne : WritheTriple := (-2, -1, 0)
def totalWrithe (w : WritheTriple) : Int := w.1 + w.2.1 + w.2.2
def electricCharge (w : WritheTriple) : Rat := (totalWrithe w : Rat) / 3

def writheAt (w : WritheTriple) (i : Fin 3) : Int :=
  if i = 0 then w.1 else if i = 1 then w.2.1 else w.2.2

/-- A permutation of the three ribbon positions, with its inverse. -/
structure RibbonPerm where
  toFun : Fin 3 → Fin 3
  invFun : Fin 3 → Fin 3
  left_inv : ∀ i, invFun (toFun i) = i
  right_inv : ∀ i, toFun (invFun i) = i

def RibbonPerm.act (p : RibbonPerm) (w : WritheTriple) : WritheTriple :=
  (writheAt w (p.invFun 0), writheAt w (p.invFun 1), writheAt w (p.invFun 2))

abbrev Support (n : Nat) := Fin n → Bool
abbrev PauliOp (n : Nat) := Ch03.PauliOp n
abbrev CycleIncidence (m n : Nat) := Fin m → Support n

def pureX (x : Support n) : PauliOp n := ⟨x, fun _ => false⟩
def pureZ (z : Support n) : PauliOp n := ⟨fun _ => false, z⟩
def single (e : Fin n) : Support n := fun f => decide (f = e)
def singleX (e : Fin n) : PauliOp n := pureX (single e)
def singleZ (e : Fin n) : PauliOp n := pureZ (single e)
def singleY (e : Fin n) : PauliOp n := ⟨single e, single e⟩
def pauliWeight (a : PauliOp n) : Nat :=
  ((List.finRange n).filter (fun e => a.x e || a.z e)).length

/-- Parity of the number of marked positions. -/
def parityOn (p : α → Bool) : List α → Bool
  | [] => false
  | e :: es => Bool.xor (p e) (parityOn p es)

def symplecticInner (a b : PauliOp n) : Bool :=
  parityOn (fun e => Bool.xor (a.x e && b.z e) (a.z e && b.x e)) (List.finRange n)

def pauliCommutes (a b : PauliOp n) : Prop := symplecticInner a b = false

def overlapSize (a b : Support n) : Nat :=
  ((List.finRange n).filter (fun e => a e && b e)).length

/-- Enumerated undirected simple graph. Edge slots have distinct unordered endpoints. -/
structure SimpleGraph (V : Type) (n : Nat) where
  src : Fin n → V
  dst : Fin n → V
  loopless : ∀ e, src e ≠ dst e
  simple : ∀ e f, (src e = src f ∧ dst e = dst f) ∨
    (src e = dst f ∧ dst e = src f) → e = f

def SimpleGraph.Adj (G : SimpleGraph V n) (u v : V) : Prop :=
  ∃ e, (G.src e = u ∧ G.dst e = v) ∨ (G.src e = v ∧ G.dst e = u)

theorem SimpleGraph.adj_irrefl (G : SimpleGraph V n) (v : V) : ¬ G.Adj v v := by
  rintro ⟨e, h | h⟩
  all_goals exact G.loopless e (h.1.trans h.2.symm)

theorem SimpleGraph.adj_symm (G : SimpleGraph V n) : G.Adj u v → G.Adj v u := by
  rintro ⟨e, h⟩
  exact ⟨e, h.symm⟩

def SimpleGraph.star [DecidableEq V] (G : SimpleGraph V n) (v : V) : Support n :=
  fun e => decide (v = G.src e ∨ v = G.dst e)

def SimpleGraph.vertexCheck [DecidableEq V] (G : SimpleGraph V n) (v : V) :
    PauliOp n := pureX (G.star v)

/-- Closed plaquette boundary, specified by its local degrees. -/
structure RibbonPlaquette [DecidableEq V] (G : SimpleGraph V n) where
  edges : Support n
  degree : ∀ v, overlapSize edges (G.star v) = 0 ∨ overlapSize edges (G.star v) = 2

/-- Zero-based internal rungs use plaquettes i and i+1. -/
structure RibbonStrip (k n : Nat) where
  incidence : CycleIncidence (k + 1) n
  rung : Fin k → Fin n
  adjacent : ∀ i j, incidence j (rung i) = decide (j = i.castSucc ∨ j = i.succ)

end QBD.Ch10
