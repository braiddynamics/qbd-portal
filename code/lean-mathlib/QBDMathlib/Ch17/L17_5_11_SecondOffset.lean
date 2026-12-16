module

public import QBDMathlib.Ch17.L17_5_10_FirstOffset

@[expose] public section

namespace QBDMathlib.Ch17.Offset
open Matrix QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped ComplexOrder
noncomputable section

theorem secondOffset (p : Weight) :
    K p true = centerTerm p • (1 : Op Bit) - gap p true • Xlog := by
  have e : r^2 = 1/2 := by rw [sq, rr]
  ext i j
  rw [K, observableIn, basisStar, Matrix.mul_apply, Fintype.sum_bool,
    Matrix.mul_diagonal, Matrix.mul_diagonal]
  cases i <;> cases j <;>
    simp [basis, conditional, centerTerm, gap, Xlog, sign] <;>
    ring_nf <;> rw [e] <;> ring

end
end QBDMathlib.Ch17.Offset

