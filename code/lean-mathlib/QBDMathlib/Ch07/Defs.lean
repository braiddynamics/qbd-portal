import QBD.Ch07.Defs
import QBDMathlib.Ch06.Defs
import Mathlib.Analysis.Complex.Circle
import Mathlib.LinearAlgebra.Finsupp.LSum
import Mathlib.Data.Matrix.Basic

open QBD.Ch07

namespace QBDMathlib.Ch07

noncomputable section

/-- §7.1.1. The product of Pauli Z checks on the finite-support rung basis. -/
def SpinOperator (n : Nat) : ((Fin n → Bool) →₀ ℂ) →ₗ[ℂ] ((Fin n → Bool) →₀ ℂ) :=
  Finsupp.lsum ℂ fun bits =>
    LinearMap.smulRight LinearMap.id (Finsupp.single bits (spinSign (List.ofFn bits) : ℂ))

/-- §7.3.1. Rational charge in the normalization of the electron label. -/
def charge (w : WritheVector) : ℚ := (totalWrithe w : ℚ) / 3

def braidCharge (b : QBD.Ch06.TripartiteBraid) : ℚ := charge (writheLabels b)

/-- §7.3.1. Diagonal charge operator on the finite-support writhe basis. -/
def ChargeOperator : (WritheVector →₀ ℚ) →ₗ[ℚ] (WritheVector →₀ ℚ) :=
  Finsupp.lsum ℚ fun w => LinearMap.smulRight LinearMap.id (Finsupp.single w (charge w))

/-- §7.4.1. Conversion from a registered cycle count to the mass unit. -/
def massFromQuanta (conversion : ℝ) (count : Nat) : ℝ := conversion * count

def thermalMass (conversion boltzmann temperature : ℝ) (count degeneracy : Nat) : ℝ :=
  conversion * QBDMathlib.Ch06.helmholtz count
    (QBDMathlib.Ch06.configurationalEntropy boltzmann degeneracy) temperature

abbrev Spinor := Fin 2 → ℂ

def pauliX : Matrix (Fin 2) (Fin 2) ℂ := fun i j => if i = j then 0 else 1

def pauliZ : Matrix (Fin 2) (Fin 2) ℂ :=
  Matrix.diagonal fun i => if i = 0 then 1 else -1

def spinorRotation (angle : ℝ) : Matrix (Fin 2) (Fin 2) ℂ :=
  Matrix.diagonal fun i => (Circle.exp (if i = 0 then -(angle / 2) else angle / 2) : ℂ)

end

end QBDMathlib.Ch07
