module

public import QBD.Ch06.Defs
public import Mathlib.Analysis.SpecialFunctions.Log.Basic

@[expose] public section

namespace QBDMathlib.Ch06

noncomputable section

/-- §6.3.1. Real crossing cost for a minimal Artin diagram. -/
def CrossingComplexity (unitCost : ℝ) (minimalCrossings : Nat) : ℝ :=
  unitCost * minimalCrossings

/-- §6.3.2. Real torsional cost at a specified writhe coordinate. -/
def TorsionalComplexity (unitCost writhe : ℝ) : ℝ := unitCost * writhe ^ 2

def configurationalEntropy (boltzmann : ℝ) (degeneracy : Nat) : ℝ :=
  boltzmann * Real.log degeneracy

def helmholtz (energy entropy temperature : ℝ) : ℝ := energy - temperature * entropy

def boltzmannWeight (multiplicity energy temperature : ℝ) : ℝ :=
  multiplicity * Real.exp (-(energy / temperature))

/-- §6.4.1. A path whose topology-changing traversal has a real progress coordinate. -/
inductive Traversal (advance : ℝ) : Nat → ℝ → ℝ → Prop where
  | nil : Traversal advance 0 x x
  | cons : |y - x| ≤ advance → Traversal advance count y z →
      Traversal advance (count + 1) x z

/-- The cost accounting of a specified escape path with per-step conditional weights. -/
structure EscapePath (advance length : ℝ) where
  weights : List ℝ
  traversal : Traversal advance weights.length 0 length

def EscapePath.weight (path : EscapePath advance length) : ℝ := path.weights.prod

end

end QBDMathlib.Ch06
