import QBD.Ch04.Defs
import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.LinearAlgebra.Matrix.Notation

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04
open scoped Matrix

namespace QBDMathlib.Ch04

noncomputable section

/-- §4.4. Dimensionless reference coordinates for the constitutive model. -/
def informationModulus : ℝ := Real.log 2
def BernoulliReference : ℝ := 1 / 2
def channelEnergy : ℝ := informationModulus / 3
def geometricSelfEnergy : ℝ := (1 / 2 : ℝ) ^ 6
def catalysisCoefficient : ℝ := Real.exp 1 - 1
def frictionCoefficient : ℝ := 1 / Real.sqrt (2 * Real.pi)

/-- §4.5. Thermodynamic and operational weights. -/
def freeEnergy (temperature energy entropy : ℝ) : ℝ := energy - temperature * entropy
def thermoAcceptance (temperature energy entropy : ℝ) : ℝ :=
  min 1 (Real.exp (-(freeEnergy temperature energy entropy) / temperature))

def additionTension (friction stress : ℝ) : ℝ := Real.exp (-friction * stress)
def deletionTension (friction catalysis stress : ℝ) : ℝ :=
  (1 + catalysis * stress) * additionTension friction stress

def additionProbability (friction stress : ℝ) : ℝ := additionTension friction stress
def deletionProbability (friction catalysis stress : ℝ) : ℝ :=
  min 1 ((1 / 2) * deletionTension friction catalysis stress)

def weightedAddition {N : ℕ} (G : TimestampedGraph (Fin N)) (friction : ℝ)
    (v w u : Fin N) : ℝ := additionProbability friction (additionStress G v w u)

def weightedDeletion {N : ℕ} (G : TimestampedGraph (Fin N)) (friction catalysis : ℝ)
    (v w u : Fin N) : ℝ := deletionProbability friction catalysis (deletionStress G v w u)

def triangleDeletionWeight (q : ℝ) : Option (Fin 3) → ℝ
  | none => 1 - q
  | some _ => q / 3

/-- §4.6. A finite outcome law with real probabilities. -/
structure FiniteLaw (Ω : Type*) [Fintype Ω] where
  weight : Ω → ℝ
  nonneg : ∀ x, 0 ≤ weight x
  total : ∑ x, weight x = 1

def pushWeight {Ω X : Type*} [Fintype Ω] [DecidableEq X] (realize : Ω → X) (w : Ω → ℝ)
    (x : X) : ℝ := ∑ ω, if realize ω = x then w ω else 0

def shannonEntropy {X : Type*} [Fintype X] (p : X → ℝ) : ℝ :=
  ∑ x, -(p x * Real.log (p x))

def finiteKL {X : Type*} [Fintype X] (p q : X → ℝ) : ℝ :=
  ∑ x, p x * Real.log (p x / q x)

def rowStep {X Y : Type*} [Fintype X] (p : X → ℝ) (K : X → Y → ℝ) (y : Y) : ℝ :=
  ∑ x, p x * K x y

/-- §4.7. Survival and conditioning for a finite killed transition. -/
def mass {X : Type*} [Fintype X] (p : X → ℝ) : ℝ := ∑ x, p x

def conditioned {X : Type*} [Fintype X] (p : X → ℝ) (x : X) : ℝ := p x / mass p

def QuasiStationary {X : Type*} [Fintype X] (Q : Matrix X X ℝ) (p : FiniteLaw X) : Prop :=
  0 < mass (p.weight ᵥ* Q) ∧ conditioned (p.weight ᵥ* Q) = p.weight

def totalVariation {X : Type*} [Fintype X] (p q : X → ℝ) : ℝ :=
  (∑ x, |p x - q x|) / 2

end

end QBDMathlib.Ch04
