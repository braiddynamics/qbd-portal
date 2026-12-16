module

public import Mathlib.Analysis.Matrix.PosDef
public import Mathlib.Analysis.InnerProductSpace.LinearMap
public import Mathlib.Analysis.Normed.Module.Normalize

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped InnerProductSpace ComplexOrder
noncomputable section

abbrev Operator (I : Type*) := Matrix I I ℂ

structure Table (G Y : Type*) [Fintype Y] where
  p : G → Y → ℝ
  nonneg : ∀ g y, 0 ≤ p g y
  row : ∀ g, ∑ y, p g y = 1

inductive Holder where
  | retained
  | environment

/-- G indexes just the legal snapshots in this layer. None means inactive.
The accepted event set may depend on the entire snapshot. -/
structure Layer (G Y Edge Ξ : Type*) where
  height : G → Edge → Option ℕ
  accepted : G → Finset Ξ
  next : G → Ξ → Y

/-- General coherent event data. The history factor may be entangled with D. -/
structure Events (G Y Edge Ξ D H : Type*) extends Layer G Y Edge Ξ where
  holder : Holder
  amp : G → Ξ → ℂ
  action : G → Ξ → Matrix (D × H) D ℂ

abbrev Branches (G Y D H : Type*) := Y → G → Matrix (D × H) D ℂ

variable {G Y Edge Ξ D H : Type*}

def Events.branches [DecidableEq Y] (e : Events G Y Edge Ξ D H) : Branches G Y D H :=
  fun y g => ∑ ξ ∈ e.accepted g, if e.next g ξ = y then e.amp g ξ • e.action g ξ else 0

def assembled (B : Branches G Y D H) : Matrix (Y × D × H) (G × D) ℂ :=
  fun out x => B out.1 x.1 out.2 x.2

def inputBlock (M : Operator (G × D)) (g' g : G) : Operator D :=
  M.submatrix (Prod.mk g') (Prod.mk g)

def successorProjection [DecidableEq Y] [DecidableEq D] [DecidableEq H] (y : Y) :
    Operator (Y × D × H) := diagonal fun out => if out.1 = y then 1 else 0

variable [Fintype Y] [Fintype D] [Fintype H]

def effect [DecidableEq Y] [DecidableEq D] [DecidableEq H]
    (B : Branches G Y D H) (y : Y) : Operator (G × D) :=
  (assembled B)ᴴ * successorProjection y * assembled B

def probability [DecidableEq D] (B : Branches G Y D H) (g : G) (y : Y)
    (ψ : EuclideanSpace ℂ D) : ℝ := ‖(B y g).toEuclideanLin ψ‖ ^ 2

def Compatible [DecidableEq G] [DecidableEq D] (P : Table G Y) (B : Branches G Y D H) :=
  (assembled B)ᴴ * assembled B = 1 ∧
  ∀ g y ψ, ‖ψ‖ = 1 → probability B g y ψ = P.p g y

def GramLaw [DecidableEq G] [DecidableEq D] (B : Branches G Y D H) :=
  ∀ g' g, (∑ y, (B y g')ᴴ * B y g) = if g' = g then 1 else 0

def WeightLaw [DecidableEq D] (P : Table G Y) (B : Branches G Y D H) :=
  ∀ g y, (B y g)ᴴ * B y g = (P.p g y : ℂ) • (1 : Operator D)

/-- The external observer retains Y and D but loses the history register. -/
def forgetHistory (M : Operator (Y × D × H)) : Operator (Y × D) :=
  fun a b => ∑ h, M (a.1,a.2,h) (b.1,b.2,h)

/-- Fine-label channel interface for §17.2. Complete positivity is tested on
all finite matrix amplifications. No fixed dilation or record is required. -/
def amplify (Φ : Operator G →ₗ[ℂ] Operator Y) (n : ℕ)
    (M : Operator (Fin n × G)) : Operator (Fin n × Y) :=
  fun a b => Φ (M.submatrix (Prod.mk a.1) (Prod.mk b.1)) a.2 b.2

structure Channel (G Y : Type*) [Fintype G] [Fintype Y] where
  map : Operator G →ₗ[ℂ] Operator Y
  cp : ∀ n (M : Operator (Fin n × G)), M.PosSemidef → (amplify map n M).PosSemidef
  tp : ∀ M, (map M).trace = M.trace

variable [Fintype G] [DecidableEq G]

def channelEffect (Φ : Channel G Y) (y : Y) : Operator G :=
  fun i j => Φ.map (Matrix.single j i 1) y y

def Calibrated (P : Table G Y) (Φ : Channel G Y) :=
  ∀ g y, Φ.map (Matrix.single g g 1) y y = (P.p g y : ℂ)

def fineEffect [DecidableEq Y] [DecidableEq H] (B : Branches G Y Unit H) (y : Y) :
    Operator G := (effect B y).submatrix (fun g => (g,())) (fun g => (g,()))

end
end QBDMathlib.Ch17
