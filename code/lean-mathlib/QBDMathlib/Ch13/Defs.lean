module

public import QBDMathlib.Ch11.L11_3_6_ActionComplexityProportionality

@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch13

open QBD.Ch11 QBDMathlib.Ch11

variable {V Ω : Type} [Fintype Ω]

/-- Outcomes of the complete accepted tick. Both times use the same potential slots;
outside that set both occupations are false. -/
structure SlotTick (V Ω : Type) [Fintype Ω] where
  law : Distribution Ω
  potential : V → V → Prop
  before : Ω → V → V → Bool
  after : Ω → V → V → Bool
  unused : ∀ ω a b, ¬ potential a b → before ω a b = false ∧ after ω a b = false

def indicator (b : Bool) : ℝ := if b then 1 else 0

noncomputable def pAdd (tick : SlotTick V Ω) (a b : V) : ℝ :=
  expectation tick.law fun ω => indicator (!tick.before ω a b && tick.after ω a b)

noncomputable def pDel (tick : SlotTick V Ω) (a b : V) : ℝ :=
  expectation tick.law fun ω => indicator (tick.before ω a b && !tick.after ω a b)

noncomputable def stressEnergy (tick : SlotTick V Ω) (a b : V) : ℝ :=
  pAdd tick a b - pDel tick a b

noncomputable def skewCurrent (tick : SlotTick V Ω) (a b : V) : ℝ :=
  stressEnergy tick a b - stressEnergy tick b a

variable [Fintype V]

def totalDegree (occupied : Ω → V → V → Bool) (ω : Ω) (a : V) : ℝ :=
  ∑ b, (indicator (occupied ω a b) + indicator (occupied ω b a))

open Classical in
/-- The reverse orientation of a realized link has the same ground distance one.
The vacuum formula also defines the extension to the remaining pairs. -/
noncomputable def einsteinTensor (G : CausalGraph V) (a b : V) : ℝ :=
  (1 / 2) * if G.edge a b then curvature (graphCost G) (causalDistribution G) a b
    else 1 - W1 (graphCost G) (causalDistribution G a) (causalDistribution G b)

open Classical in
/-- §13.3.1. Sum the Einstein tensor over the undirected one-hop neighborhood. -/
noncomputable def einsteinDivergence (G : CausalGraph V) (a : V) : ℝ :=
  ∑ b ∈ Finset.univ.filter (G.undirAdj a), einsteinTensor G a b

end QBDMathlib.Ch13
