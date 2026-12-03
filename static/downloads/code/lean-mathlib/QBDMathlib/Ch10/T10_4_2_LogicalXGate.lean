module

public import QBD.Ch10.L10_4_4_ChargeConservation
public import QBDMathlib.Ch10.L10_1_5_StateControllability

@[expose] public section

namespace QBDMathlib.Ch10

open QBD.Ch10 Matrix
noncomputable section

theorem pauliX_hermitian : σX.conjTranspose = σX := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [σX]

theorem pauliX_square : σX * σX = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [σX, Matrix.mul_apply, Fin.sum_univ_two]

theorem pauliX_unitary : σX.conjTranspose * σX = 1 := by
  rw [pauliX_hermitian, pauliX_square]

theorem pauliX_swaps_basis : σX *ᵥ ket0 = ket1 ∧ σX *ᵥ ket1 = ket0 := by
  constructor <;> funext i <;> fin_cases i <;>
    simp [σX, ket0, ket1, Matrix.mulVec, dotProduct, Fin.sum_univ_two]

theorem logical_x_gate [Fintype N] [DecidableEq N] (W : Matrix N (Fin 2) ℂ)
    (hW : W.conjTranspose * W = 1) (total charge : Matrix N N ℂ)
    (hw : total * W = (-3 : ℂ) • W) (hq : charge * W = (-1 : ℂ) • W) :
    encodedControl W σX * W = W * σX ∧
    (1 - W * W.conjTranspose) * (encodedControl W σX * W) = 0 ∧
    total * (encodedControl W σX * W) = (-3 : ℂ) • (encodedControl W σX * W) ∧
    charge * (encodedControl W σX * W) = (-1 : ℂ) • (encodedControl W σX * W) ∧
    applyShuffles [logicalShuffle] wZero = wOne ∧
    (∀ path, totalWrithe (applyShuffles path wZero) = -3 ∧
      electricCharge (applyShuffles path wZero) = -1) := by
  obtain ⟨hleak, htotal⟩ := encoded_control_preserves_code_and_writhe W hW total hw σX
  refine ⟨encoded_control_restriction W hW σX, hleak, htotal, ?_, logical_shuffle_path.1,
    fun path => ⟨(shuffles_preserve_writhe path wZero).trans logical_labels.2.2.1,
      logical_shuffle_charge path (Or.inl rfl)⟩⟩
  rw [encoded_control_restriction W hW, ← Matrix.mul_assoc, hq, Matrix.smul_mul]

end
end QBDMathlib.Ch10
