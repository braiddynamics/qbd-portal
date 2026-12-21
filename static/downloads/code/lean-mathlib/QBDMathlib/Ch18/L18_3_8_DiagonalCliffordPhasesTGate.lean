module
public import QBDMathlib.Core.QuantumGates
public import QBDMathlib.Ch18.Defs
public import Mathlib.Analysis.Normed.Algebra.MatrixExponential
public import Mathlib.Analysis.SpecialFunctions.Exponential
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
@[expose] public section

open QBDMathlib.Core.QuantumGates
open Complex Matrix

namespace QBDMathlib.Ch18

noncomputable section

def phase (z : ℂ) : Matrix (Fin 2) (Fin 2) ℂ := diagonal ![1, z]

def tGate : Matrix (Fin 2) (Fin 2) ℂ := phase (exp (2*(Real.pi : ℂ)*I/8))

def sGate : Matrix (Fin 2) (Fin 2) ℂ := phase I

theorem phase_power (z : ℂ) (k : ℕ) : phase z ^ k = phase (z ^ k) := by
  rw [phase, diagonal_pow]
  congr 1
  ext i
  fin_cases i <;> simp

theorem phase_eq_one (z : ℂ) : phase z = 1 ↔ z = 1 := by
  constructor
  · intro h
    simpa [phase] using congrFun (congrFun h (1 : Fin 2)) (1 : Fin 2)
  · rintro rfl
    ext i j
    fin_cases i <;> fin_cases j <;> simp [phase]

theorem tGate_power_iff (k : ℕ) : tGate ^ k = 1 ↔ 8 ∣ k := by
  rw [tGate, phase_power, phase_eq_one]
  exact (isPrimitiveRoot_exp 8 (by decide)).pow_eq_one_iff_dvd k

theorem tGate_order : tGate ^ 8 = 1 ∧ ∀ k : ℕ, 1 ≤ k → k < 8 → tGate ^ k ≠ 1 := by
  refine ⟨(tGate_power_iff 8).2 dvd_rfl, ?_⟩
  intro k hk hlt h
  exact (not_le_of_gt hlt) (Nat.le_of_dvd hk ((tGate_power_iff k).1 h))

theorem tGate_squared : tGate ^ 2 = sGate := by
  rw [tGate, phase_power, sGate, ← exp_nat_mul,
    show (2 : ℕ) * (2*(Real.pi : ℂ)*I/8) = (Real.pi : ℂ)/2*I by push_cast; ring, exp_pi_div_two_mul_I]

theorem sGate_power_iff (k : ℕ) : sGate ^ k = 1 ↔ 4 ∣ k := by
  rw [← tGate_squared, ← pow_mul, tGate_power_iff]
  omega

theorem axial_rotation :
    exp ((Real.pi : ℂ)*I/8) • NormedSpace.exp ((-(Real.pi : ℂ)*I/8 : ℂ) • pauliZ) = tGate := by
  have hZ : pauliZ = diagonal ![1, -1] := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [pauliZ, Matrix.diagonal]
  rw [hZ, ← diagonal_smul, Matrix.exp_diagonal, tGate, phase]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [← Complex.exp_eq_exp_ℂ, ← Complex.exp_add]
  · rw [show (Real.pi : ℂ) * I / 8 + (-((Real.pi : ℂ) * I) / 8) = 0 by ring, exp_zero]
  · congr 1
    ring

/-- The determinant test exhibits the two eigenvalues and their projective ratio. -/
theorem hadamard_phase_spectrum :
    ∃ eigen₁ eigen₂ : ℂ, eigen₂ ≠ 0 ∧
      (QBDMathlib.Core.QuantumGates.hadamard * sGate - eigen₁ • (1 : Matrix (Fin 2) (Fin 2) ℂ)).det = 0 ∧
      (QBDMathlib.Core.QuantumGates.hadamard * sGate - eigen₂ • (1 : Matrix (Fin 2) (Fin 2) ℂ)).det = 0 ∧
      eigen₁ / eigen₂ = exp (2*(Real.pi : ℂ)*I/3) ∧ (eigen₁ / eigen₂)^4 ≠ 1 := by
  let q : ℂ := (Real.sqrt 2 : ℂ)⁻¹
  let ω : ℂ := q * (1-I)
  have hw : ω ≠ 0 := by
    apply mul_ne_zero (inv_ne_zero (by exact_mod_cast Real.sqrt_ne_zero'.2 (by norm_num))) 
    intro h
    have := congrArg Complex.re h
    norm_num at this
  have hdet (μ : ℂ) (hμ : μ^2 - μ + 1 = 0) :
      (QBDMathlib.Core.QuantumGates.hadamard * sGate - (ω*μ) • (1 : Matrix (Fin 2) (Fin 2) ℂ)).det = 0 := by
    have hmat : QBDMathlib.Core.QuantumGates.hadamard * sGate = !![q, q*I; q, -q*I] := by
      ext i j
      fin_cases i <;> fin_cases j <;> simp [QBDMathlib.Core.QuantumGates.hadamard, sGate, phase, q, Matrix.mul_diagonal]
    rw [hmat, Matrix.det_fin_two]
    simp [ω]
    linear_combination q^2 * (1-I)^2 * hμ - q^2 * Complex.I_sq
  have hpoly (z : ℂ) (hc : z^3 = -1) (hn : z ≠ -1) : z^2-z+1 = 0 := by
    have h : (z + 1) * (z^2-z+1) = 0 := by linear_combination hc
    exact (mul_eq_zero.mp h).resolve_left (by simpa [add_eq_zero_iff_eq_neg] using hn)
  have hroot : IsPrimitiveRoot (exp (2*(Real.pi : ℂ)*I/6)) 6 := isPrimitiveRoot_exp 6 (by decide)
  let z : ℂ := exp (2*(Real.pi : ℂ)*I/6)
  have hz₀ : z ≠ 0 := exp_ne_zero _
  have hz₃ : z^3 = -1 := by
    dsimp [z]
    rw [← exp_nat_mul, show (3 : ℕ) * (2*(Real.pi : ℂ)*I/6) = (Real.pi : ℂ)*I by push_cast; ring, exp_pi_mul_I]
  have hzn : z ≠ -1 := by
    intro h
    have hd := (hroot.pow_eq_one_iff_dvd 2).1 (by change z^2 = 1; rw [h]; norm_num)
    norm_num at hd
  have hi₃ : z⁻¹^3 = -1 := by rw [inv_pow, hz₃]; norm_num
  have hin : z⁻¹ ≠ -1 := by
    intro h
    apply hzn
    simpa using congrArg Inv.inv h
  refine ⟨ω*z, ω*z⁻¹, mul_ne_zero hw (inv_ne_zero hz₀), hdet _ (hpoly _ hz₃ hzn),
    hdet _ (hpoly _ hi₃ hin), ?_, ?_⟩
  · rw [mul_div_mul_left _ _ hw, div_inv_eq_mul, ← pow_two]
    dsimp [z]
    rw [← exp_nat_mul]
    congr 1
    push_cast
    ring
  · rw [mul_div_mul_left _ _ hw, div_inv_eq_mul, ← pow_two, ← pow_mul]
    intro h
    have hd := (hroot.pow_eq_one_iff_dvd 8).1 h
    norm_num at hd

end

end QBDMathlib.Ch18
