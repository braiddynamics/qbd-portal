module

public import QBDMathlib.Ch17.PopulationDefs

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G Y : Type*} [Fintype G] [Fintype Y] [DecidableEq G]

omit [DecidableEq G] in
theorem zero_diagonal_entry {A : Operator G} (h : A.PosSemidef) {i j : G}
    (hz : A i i = 0 ∨ A j j = 0) : A i j = 0 := by
  classical
  have col (k l : G) (hk : A k k = 0) : A l k = 0 := by
    have hzero : A *ᵥ Pi.single k (1 : ℂ) = 0 :=
      h.dotProduct_mulVec_zero_iff.mp (by simp [hk])
    simpa using congrFun hzero l
  rcases hz with hi | hj
  · rw [← h.isHermitian.apply, col i j hi, star_zero]
  · exact col j i hj

end
end QBDMathlib.Ch17
