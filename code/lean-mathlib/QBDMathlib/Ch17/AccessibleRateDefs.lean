module

public import QBDMathlib.Ch17.PopulationDefs
public import Mathlib.Analysis.SpecialFunctions.Exponential
public import Mathlib.Analysis.CStarAlgebra.Matrix
public import Mathlib.Analysis.Calculus.Deriv.Star
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Analysis.Calculus.Deriv.Comp

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix NormedSpace
open scoped Matrix.Norms.L2Operator ComplexOrder InnerProductSpace
noncomputable section

variable {D : Type*} [Fintype D] [DecidableEq D]

def RayState (ρ : Operator D) : Prop :=
  ∃ x : D → ℂ, ρ = vecMulVec x (star x) ∧ ρ.trace = 1

def AgreeOn (S : Set (Operator D)) (ρ σ : Operator D) : Prop :=
  ∀ B ∈ S, (ρ * B).trace = (σ * B).trace

def Predicts (P : Operator D → Prop) (S : Set (Operator D)) (f : Operator D → ℂ) : Prop :=
  ∀ ρ σ, P ρ → P σ → AgreeOn S ρ σ → f ρ = f σ

def evolution (H : Operator D) (t : ℝ) := exp (t • ((-Complex.I) • H))

def evolved (H K : Operator D) (t : ℝ) := (evolution H t)ᴴ * K * evolution H t

def rate (H K : Operator D) := Complex.I • (H * K - K * H)

def initialMean (H K ρ : Operator D) :=
  deriv (fun t : ℝ => (ρ * evolved H K t).trace) 0

omit [DecidableEq D] in
theorem ray_density {ρ : Operator D} (h : RayState ρ) : IsDensity ρ := by
  obtain ⟨x, rfl, ht⟩ := h
  exact ⟨posSemidef_vecMulVec_self_star _, ht⟩

end
end QBDMathlib.Ch17
