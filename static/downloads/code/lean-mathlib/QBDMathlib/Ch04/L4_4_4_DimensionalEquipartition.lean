module

public import QBDMathlib.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem dimensional_equipartition (a b c : ℝ) (ab : a = b) (bc : b = c)
    (total : a + b + c = informationModulus) :
    a = channelEnergy ∧ b = channelEnergy ∧ c = channelEnergy := by
  unfold channelEnergy
  constructor
  · linarith
  exact ⟨by linarith, by linarith⟩

theorem cyclic_invariant_equipartition (f : Fin 3 → ℝ)
    (cyclic : ∀ i : Fin 3, f (i + 1) = f i)
    (total : ∑ i : Fin 3, f i = informationModulus) :
    ∀ i, f i = informationModulus / 3 := by
  have ab : f 0 = f 1 := (cyclic 0).symm
  have bc : f 1 = f 2 := (cyclic 1).symm
  rw [Fin.sum_univ_three] at total
  obtain ⟨a, b, c⟩ := dimensional_equipartition _ _ _ ab bc total
  intro i
  fin_cases i
  · exact a
  · exact b
  · exact c

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.dimensional_equipartition
#print axioms QBDMathlib.Ch04.cyclic_invariant_equipartition
