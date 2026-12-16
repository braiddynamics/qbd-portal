module

public import QBDMathlib.Ch17.T17_7_2_SectorwiseTransferOfLogicalAccess
public import QBDMathlib.Ch17.T17_6_2_PredictableMovingMinimum
public import QBDMathlib.Ch16.T16_7_2_RecordedSectorEntropy

@[expose] public section
namespace QBDMathlib.Ch17.Relay.Entropy
open Matrix Marked QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped Kronecker ComplexOrder
noncomputable section
set_option maxHeartbeats 1200000

def bitCost := Real.log 2
def binary (q : ℝ) := -(q * Real.log q + (1-q) * Real.log (1-q))
def J (q : ℝ) := binary q + q * Real.log 3
def eta (r : Region) : ℝ := if onY r then -1 else 1
def fine (q : ℝ) (h : Label → History) (s : Tag) :=
  if s.2 = h s.1 then weight q none s.1 else 0
def blank (_ : Label) : History := (0,none)
def record (loc : Holder) (y : Label) := (Relay.tag loc false y).2

def forget {F I : Type} [Fintype F] (X : Op (F × I)) : Op I :=
  ∑ f, X.submatrix (Prod.mk f) (Prod.mk f)

def pin {I : Type} [DecidableEq I] (i : I) (X : Op Payload) : Op (I × Payload) :=
  fun u v => if u.1 = i ∧ v.1 = i then X u.2 v.2 else 0

def initial (X : Op Payload) : State := pin (.inl none, (0,none)) X
def tick {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1) (loc : Holder) (X : Op Payload) :=
  layer h₀ h₁ loc false (pin none X)

def regional (r : Region) (X : State) :=
  let b := crossing r
  if onY r then vonNeumannEntropy (retained (code b) (pack b X))
  else vonNeumannEntropy (retained (exchange (code b)) (flipOp (code b) (pack b X)))

def change {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1) (loc : Holder) (r : Region)
    (X : Op Payload) := regional r (tick h₀ h₁ loc X) - regional r (initial X)

def dataS (r : Region) (X : Op Payload) (c : Bool) :=
  if onY r then vonNeumannEntropy (yData (crossing r) c X)
  else vonNeumannEntropy (wData (crossing r) c X)

def conditional (r : Region) (X : Op Payload) :=
  dataS r X (onY r) - dataS r X (!onY r)

end
end QBDMathlib.Ch17.Relay.Entropy
