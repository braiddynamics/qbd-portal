module

public import QBDMathlib.Ch17.L17_2_6_OppositePerturbations

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G Y : Type*} [Fintype G] [Fintype Y] [DecidableEq G]

def equalPair (i j : G) : Operator G :=
  let v : G → ℂ := fun k => (if k = i then 1 else 0) + (if k = j then 1 else 0)
  (2 : ℂ)⁻¹ • vecMulVec v (star v)

theorem equal_pair_density {i j : G} (hij : i ≠ j) : IsDensity (equalPair i j) := by
  constructor
  · have h : (0 : ℂ) ≤ (2 : ℂ)⁻¹ := by simp
    exact (posSemidef_vecMulVec_self_star _).smul h
  · simp [equalPair, trace, vecMulVec, mul_add, Finset.sum_add_distrib,
      hij, Ne.symm hij]
    norm_num

theorem equal_pair_exchange {i j : G} (hij : i ≠ j) :
    (equalPair i j * exchange i j).trace = 1 := by
  rw [trace_mul_comm, exchange, add_mul, trace_add, trace_single_mul, trace_single_mul]
  norm_num [equalPair, vecMulVec, hij, Ne.symm hij]

theorem superposition_shift [DecidableEq Y] (P : Table G Y) {i j : G} {y w : Y}
    (hij : i ≠ j) (hyw : y ≠ w) (t : ℝ) :
    (equalPair i j * perturbed P i j y w t y).trace =
      (equalPair i j * populationDiagonal P y).trace + (t : ℂ) := by
  simp [perturbed, hyw, mul_add, equal_pair_exchange hij]

end
end QBDMathlib.Ch17
