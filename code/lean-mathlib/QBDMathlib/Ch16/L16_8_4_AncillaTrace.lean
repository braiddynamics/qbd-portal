module

public import QBDMathlib.Ch16.L16_8_3_Compression

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open Matrix
open scoped Kronecker ComplexOrder
noncomputable section

variable {S A B : Type*} [Fintype S] [Fintype A] [Fintype B] (c : Code S A B)

theorem strip_retained (ρ : Op (Logical c)) (s : S) :
    strip c (retained c ρ) s = marginal c ρ s := by
  rw [strip, compress_retained]
  ext i j
  simp [partialTrace, kroneckerMap_apply, ancilla, ← Finset.mul_sum, ← Complex.ofReal_sum, c.norm]

omit [Fintype S] in
theorem success_map (X : Op A) (s : S) :
    (∑ k, success c s k * X * (success c s k)ᴴ) = strip c X s := by
  ext i j
  simp [strip, partialTrace, compress, success, Matrix.sum_apply, Matrix.mul_apply]

end
end QBDMathlib.Ch16.Cut
