module

public import QBDMathlib.Ch17.T17_2_2_PopulationDeterminacy

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G B : Type*} [Fintype G] [Fintype B] [DecidableEq G] [DecidableEq B]

def groupMass (g : G → B) (ρ : Operator G) (b : B) : ℂ :=
  ∑ y with g y = b, ρ y y

def groupRow (P : Table G G) (g : G → B) (i : G) (b : B) : ℝ :=
  ∑ y with g y = b, P.p i y

def GroupOverlap (P : Table G G) (g : G → B) : Prop :=
  ∀ i j, i ≠ j → ∀ y w, Shared P i j y → Shared P i j w → g y = g w

def EqualGroupRows (P : Table G G) (g : G → B) : Prop :=
  ∀ i j, g i = g j → groupRow P g i = groupRow P g j

def aggregation (g : G → B) : Matrix G B ℝ :=
  Matrix.of fun i b => if g i = b then 1 else 0

def groupKernel (Q : Table B B) : Matrix B B ℂ :=
  Matrix.of fun a b => (Q.p a b : ℂ)

abbrev TestedStep (P : Table G G) := {Φ : Channel G G // Calibrated P Φ}

def evolve {P : Table G G} (xs : List (TestedStep P)) (ρ : Operator G) : Operator G :=
  xs.foldl (fun σ Φ => Φ.val.map σ) ρ

def GroupPrediction (P : Table G G) (g : G → B) : Prop :=
  ∃ Q : Table B B, ∀ xs : List (TestedStep P), ∀ ρ, IsDensity ρ →
    groupMass g (evolve xs ρ) = groupMass g ρ ᵥ* (groupKernel Q ^ xs.length)

def GroupAgreement (P : Table G G) (g : G → B) : Prop :=
  ∀ Φ Ψ : Channel G G, Calibrated P Φ → Calibrated P Ψ →
    ∀ ρ σ, IsDensity ρ → IsDensity σ → groupMass g ρ = groupMass g σ →
      groupMass g (Φ.map ρ) = groupMass g (Ψ.map σ)

end
end QBDMathlib.Ch17

