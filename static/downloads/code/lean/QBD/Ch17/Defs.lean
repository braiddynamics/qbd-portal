module
public import Init
@[expose] public section

namespace QBD.Ch17

/-- Paths record the directed edges traversed between fixed endpoints. -/
inductive DirectedPath {V : Type u} (edge : V → V → Prop) : V → V → Type u
  | nil (v : V) : DirectedPath edge v v
  | cons : edge s u → DirectedPath edge u t → DirectedPath edge s t

def DirectedPath.length : DirectedPath edge s t → Nat
  | .nil _ => 0
  | .cons _ p => p.length + 1

def pathAction (μ : Nat) (p : DirectedPath edge s t) : Nat := μ * p.length

inductive Diamond
  | s | u | v | t
  deriving DecidableEq

def diamond : Diamond → Diamond → Nat
  | .s, .u | .s, .v | .u, .t | .v, .t => 1
  | _, _ => 0

def diamondMul (A B : Diamond → Diamond → Nat) (i j : Diamond) : Nat :=
  A i .s * B .s j + A i .u * B .u j + A i .v * B .v j + A i .t * B .t j

def chargeSwap (p : Int × Int) : Int × Int := (p.2, p.1)

def cutoff (K : Nat) (p : Int × Int) : Prop :=
  p.1.natAbs ≤ K ∧ p.2.natAbs ≤ K

/-- Residues are indexed from rank one, as in the even Clifford table. -/
def cliffordResidue (n : Nat) : Nat :=
  match n with
  | 0 => 1
  | 1 => 2
  | 2 | 3 => 4
  | _ => 8

def cliffordDim (N : Nat) : Nat :=
  if N = 0 then 0 else 16 ^ ((N - 1) / 8) * cliffordResidue ((N - 1) % 8)

def ghostCharge (weight : Int) : Int := -2 * (6 * weight^2 - 6 * weight + 1)

def bosonicAnomaly (c a m : Int) : Int :=
  (c - 26) * (m^3 - m) + 24 * (a - 1) * m

/-- Twice the commuting ghost charge at weight k/2. -/
def twiceSuperghostCharge (k : Int) : Int := 6 * k^2 - 12 * k + 4

def nsParityProjector (fermions : Nat) (x : Int) : Int :=
  if fermions % 2 = 1 then x else 0

end QBD.Ch17
