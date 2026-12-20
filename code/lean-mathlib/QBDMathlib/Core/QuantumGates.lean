module

public import Mathlib.Data.Matrix.Basic
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.Complex.Basic

@[expose] public section

namespace QBDMathlib.Core.QuantumGates

/-- Pauli `X`: the bit-flip gate on a logical qubit. -/
def pauliX : Matrix (Fin 2) (Fin 2) ℂ := !![0, 1; 1, 0]

/-- Pauli `Z`: the phase-flip gate on a logical qubit. -/
def pauliZ : Matrix (Fin 2) (Fin 2) ℂ := !![1, 0; 0, -1]

/-- The Hadamard gate on a logical qubit. -/
noncomputable def hadamard : Matrix (Fin 2) (Fin 2) ℂ :=
  ((Real.sqrt 2 : ℂ)⁻¹) • !![1, 1; 1, -1]

/-- The `|+⟩` qubit state. -/
noncomputable def ketPlus : Fin 2 → ℂ :=
  ![((Real.sqrt 2 : ℂ)⁻¹), ((Real.sqrt 2 : ℂ)⁻¹)]

/-- `i` times the Pauli `Y` matrix on a logical qubit. -/
def iY : Matrix (Fin 2) (Fin 2) ℂ := !![0, 1; -1, 0]

end QBDMathlib.Core.QuantumGates
