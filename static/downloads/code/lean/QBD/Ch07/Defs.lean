import QBD.Ch06.Defs

namespace QBD.Ch07

/-- §7.1.1. Eigenvalue of a Pauli Z factor on a computational basis bit. -/
def pauliSign (bit : Bool) : Int := if bit then -1 else 1

/-- §7.1.1. Diagonal eigenvalue of the product of rung checks. -/
def spinSign (rungs : List Bool) : Int := (rungs.map pauliSign).prod

/-- §7.3.1. Signed integral labels of the three input ribbons. -/
abbrev WritheVector := Fin 3 → Int

def writheLabels (b : Ch06.TripartiteBraid) : WritheVector := b.twist

def totalWrithe (w : WritheVector) : Int := w 0 + w 1 + w 2

/-- §7.3.2. Parity of an individual integer label. -/
def ribbonParity (w : WritheVector) (i : Fin 3) : Int :=
  pauliSign (decide (w i % 2 = 1))

def uniform (k : Int) : WritheVector := fun _ => k

def writheComplexity (w : WritheVector) : Nat :=
  (w 0).natAbs + (w 1).natAbs + (w 2).natAbs

/-- §7.4.1. Geometric quanta counted once in the registered configuration. -/
def informationalInertia (quanta : List Cycle) : Nat := quanta.length

/-- Registered supports with private cycles and cycles shared by exactly one pair.
The registration law makes each cycle identifier unique in the combined support. -/
structure RegisteredSupport (Cycle : Type) where
  private₀ : List Cycle
  private₁ : List Cycle
  private₂ : List Cycle
  shared₀₁ : List Cycle
  shared₀₂ : List Cycle
  shared₁₂ : List Cycle
  unique : (private₀ ++ private₁ ++ private₂ ++ shared₀₁ ++ shared₀₂ ++ shared₁₂).Nodup

def RegisteredSupport.combined (s : RegisteredSupport Cycle) : List Cycle :=
  s.private₀ ++ s.private₁ ++ s.private₂ ++ s.shared₀₁ ++ s.shared₀₂ ++ s.shared₁₂

def RegisteredSupport.isolated (s : RegisteredSupport Cycle) (i : Fin 3) : List Cycle :=
  if i = 0 then s.private₀ ++ s.shared₀₁ ++ s.shared₀₂
  else if i = 1 then s.private₁ ++ s.shared₀₁ ++ s.shared₁₂
  else s.private₂ ++ s.shared₀₂ ++ s.shared₁₂

def RegisteredSupport.savings (s : RegisteredSupport Cycle) : Nat :=
  s.shared₀₁.length + s.shared₀₂.length + s.shared₁₂.length

end QBD.Ch07
