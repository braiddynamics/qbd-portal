module

public import QBDMathlib.Core.QuantumGates
public import QBDMathlib.Ch10.L10_6_3_TopologicalDegeneracy
public import QBDMathlib.Ch10.L10_5_3_ColorPhase
public import Mathlib.Analysis.Real.Sqrt

@[expose] public section

namespace QBDMathlib.Ch10

open Matrix Filter
open QBDMathlib.Core.QuantumGates
open scoped Topology
noncomputable section

def invSqrtTwo : ℂ := ((Real.sqrt 2)⁻¹ : ℝ)

theorem invSqrtTwo_square : invSqrtTwo ^ 2 = (1 : ℂ) / 2 := by
  have h : (Real.sqrt 2)^2 = 2 := Real.sq_sqrt (by norm_num)
  have h' : ((Real.sqrt 2)⁻¹)^2 = (2 : ℝ)⁻¹ := by rw [inv_pow, h]
  rw [invSqrtTwo, ← Complex.ofReal_pow, h', Complex.ofReal_inv, Complex.ofReal_ofNat, one_div]

theorem hadamard_unfold : hadamard = invSqrtTwo • !![1, 1; 1, -1] := by
  rw [hadamard, invSqrtTwo, ← Complex.ofReal_inv]

theorem ketPlus_unfold : ketPlus = invSqrtTwo • (ket0 + ket1) := by
  ext i
  fin_cases i <;> simp [ketPlus, ket0, ket1, invSqrtTwo, Complex.ofReal_inv]

theorem hadamard_hermitian : hadamard.conjTranspose = hadamard := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [hadamard_unfold, invSqrtTwo]

theorem hadamard_square : hadamard * hadamard = 1 := by
  rw [hadamard_unfold, Matrix.smul_mul, Matrix.mul_smul, smul_smul, ← pow_two, invSqrtTwo_square]
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_two]

theorem hadamard_basis :
    hadamard *ᵥ ket0 = ketPlus ∧ hadamard *ᵥ ket1 = invSqrtTwo • (ket0 - ket1) := by
  constructor <;> funext i <;> fin_cases i <;>
    simp [hadamard_unfold, ketPlus_unfold, ket0, ket1, Matrix.mulVec, dotProduct, Fin.sum_univ_two]

theorem hadamard_conjugates_x : hadamard * σX * hadamard = σZ := by
  rw [hadamard_unfold, Matrix.smul_mul, Matrix.smul_mul, Matrix.mul_smul, smul_smul,
    ← pow_two, invSqrtTwo_square]
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [σX, σZ, Matrix.mul_apply, Fin.sum_univ_two]

theorem hadamard_conjugates_z : hadamard * σZ * hadamard = σX := by
  rw [← hadamard_conjugates_x]
  simp only [Matrix.mul_assoc, ← Matrix.mul_assoc hadamard hadamard, hadamard_square,
    Matrix.one_mul]
  exact Matrix.mul_one _

theorem hadamard_gate (initial τ : ℝ) (hi : 0 < initial) (ht : 0 < τ)
    (base coupling : ℝ) :
    hadamard.conjTranspose * hadamard = 1 ∧
    (hadamard *ᵥ ket0 = ketPlus ∧ hadamard *ᵥ ket1 = invSqrtTwo • (ket0 - ket1)) ∧
    hadamard * σX * hadamard = σZ ∧ hadamard * σZ * hadamard = σX ∧
    StrictAnti (coolingExcess initial τ) ∧
    quadraticWritheEnergy base coupling QBD.Ch10.wZero 0 =
      quadraticWritheEnergy base coupling QBD.Ch10.wOne 2 :=
  ⟨by rw [hadamard_hermitian, hadamard_square], hadamard_basis,
    hadamard_conjugates_x, hadamard_conjugates_z, cooling_strictAnti hi ht,
    logical_writhe_degenerate base coupling⟩

theorem hadamard_thermal_conditions (initial τ rate barrier base coupling β : ℝ)
    (hi : 0 < initial) (ht : 0 < τ) (hr : 0 < rate) (hb : 0 < barrier) :
    StrictAnti (coolingExcess initial τ) ∧
    Tendsto (coolingExcess initial τ) atTop (𝓝 0) ∧
    StrictAntiOn (coherenceTime rate barrier) (Set.Ioi 0) ∧
    gibbsPair β (quadraticWritheEnergy base coupling QBD.Ch10.wZero 0)
      (quadraticWritheEnergy base coupling QBD.Ch10.wOne 2) = 1 / 2 ∧
    gibbsPair β (quadraticWritheEnergy base coupling QBD.Ch10.wOne 2)
      (quadraticWritheEnergy base coupling QBD.Ch10.wZero 0) = 1 / 2 :=
  ⟨cooling_strictAnti hi ht, cooling_tendsto_zero initial ht,
    coherence_time_strictAntiOn hr hb, logical_writhe_gibbs base coupling β⟩

end
end QBDMathlib.Ch10
