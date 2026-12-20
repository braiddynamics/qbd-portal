module

public import QBDMathlib.Ch10.L10_7_2_SyndromeCoupling
public import QBDMathlib.Ch10.L10_7_3_ControlDynamics

@[expose] public section

namespace QBDMathlib.Ch10

open QBDMathlib.Core.QuantumGates

open Matrix
open scoped Kronecker
noncomputable section

theorem cz_diagonal : CZ = Matrix.diagonal (fun p : PointerIndex =>
    if p.1 = 1 ∧ p.2 = 1 then (-1 : ℂ) else 1) := by
  ext ⟨a,b⟩ ⟨c,d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    norm_num [CZ, P₁₁, P₁, Matrix.one_apply, Matrix.diagonal_apply]

theorem cz_hermitian : CZ.conjTranspose = CZ := by
  rw [cz_diagonal]
  ext ⟨a,b⟩ ⟨c,d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp

theorem cz_square : CZ * CZ = 1 := by
  rw [cz_diagonal, Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]
  congr
  funext p
  split <;> simp_all

theorem cz_unitary : CZ.conjTranspose * CZ = 1 := by rw [cz_hermitian, cz_square]

def twoBasis (a b : Fin 2) : PointerIndex → ℂ :=
  fun p => if p = (a, b) then 1 else 0

theorem cz_basis (a b : Fin 2) :
    CZ *ᵥ twoBasis a b = (-1 : ℂ) ^ (a.val * b.val) • twoBasis a b := by
  rw [cz_diagonal]
  funext p
  rw [Matrix.mulVec_diagonal]
  by_cases h : p = (a,b)
  · subst p
    fin_cases a <;> fin_cases b <;> norm_num [twoBasis]
  · simp [twoBasis, h]

theorem cz_plus_entries (p : PointerIndex) :
    (CZ *ᵥ tensorKet ketPlus ketPlus) p =
      if p.1 = 1 ∧ p.2 = 1 then (-1 : ℂ) / 2 else 1 / 2 := by
  rw [cz_diagonal, Matrix.mulVec_diagonal]
  obtain ⟨a,b⟩ := p
  fin_cases a <;> fin_cases b <;>
    simp [tensorKet, ketPlus_unfold, ket0, ket1, ← pow_two, invSqrtTwo_square, neg_div]

theorem cz_entangles :
    ¬ ∃ u v : Fin 2 → ℂ, CZ *ᵥ tensorKet ketPlus ketPlus = tensorKet u v := by
  rintro ⟨u, v, h⟩
  have hentry (a b : Fin 2) := congrFun h (a,b)
  simp only [cz_plus_entries, tensorKet] at hentry
  have h00 : u 0 * v 0 = (1 : ℂ) / 2 := by simpa using (hentry 0 0).symm
  have h01 : u 0 * v 1 = (1 : ℂ) / 2 := by simpa using (hentry 0 1).symm
  have h10 : u 1 * v 0 = (1 : ℂ) / 2 := by simpa using (hentry 1 0).symm
  have h11 : u 1 * v 1 = (-1 : ℂ) / 2 := by simpa using (hentry 1 1).symm
  have hc : (1 : ℂ) / 2 * ((-1 : ℂ) / 2) = 1 / 2 * (1 / 2) := by
    calc
      _ = (u 0 * v 0) * (u 1 * v 1) := congrArg₂ (· * ·) h00.symm h11.symm
      _ = (u 0 * v 1) * (u 1 * v 0) := by ring
      _ = _ := congrArg₂ (· * ·) h01 h10
  norm_num at hc

theorem controlled_z_gate (J t : ℝ) (h : J * t = Real.pi) :
    NormedSpace.exp ((-Complex.I * ((J : ℂ) * t)) • P₁₁) = CZ ∧
    CZ.conjTranspose = CZ ∧ CZ.conjTranspose * CZ = 1 ∧ CZ * CZ = 1 ∧
    (∀ a b, CZ *ᵥ twoBasis a b = (-1 : ℂ) ^ (a.val * b.val) • twoBasis a b) ∧
    (¬ ∃ u v : Fin 2 → ℂ, CZ *ᵥ tensorKet ketPlus ketPlus = tensorKet u v) ∧
    dotProduct (star (syndromePointer 1 (Real.pi / 4))) (syndromePointer (-1) (Real.pi / 4)) = 0 :=
  ⟨calibrated_controlled_phase J t h, cz_hermitian, cz_unitary, cz_square,
    cz_basis, cz_entangles, syndrome_pointers_orthogonal⟩

end
end QBDMathlib.Ch10
