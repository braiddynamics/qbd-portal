module

public import QBDMathlib.Ch13.Defs

@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch13

open QBDMathlib.Ch11

variable {Ω V : Type} [Fintype Ω]

theorem occupation_increment (before after : Bool) :
    indicator after - indicator before =
      indicator (!before && after) - indicator (before && !after) := by
  cases before <;> cases after <;> norm_num [indicator]

theorem expectation_sub (π : Distribution Ω) (f g : Ω → ℝ) :
    expectation π (fun ω => f ω - g ω) = expectation π f - expectation π g := by
  simp only [expectation, mul_sub, Finset.sum_sub_distrib]

theorem stressEnergy_eq_expected_increment (tick : SlotTick V Ω) (a b : V) :
    stressEnergy tick a b =
      expectation tick.law (fun ω => indicator (tick.after ω a b) -
        indicator (tick.before ω a b)) := by
  unfold stressEnergy pAdd pDel
  rw [← expectation_sub]
  congr 1
  funext ω
  exact (occupation_increment _ _).symm

theorem stressEnergy_unused (tick : SlotTick V Ω) (a b : V) (h : ¬ tick.potential a b) :
    stressEnergy tick a b = 0 := by
  rw [stressEnergy_eq_expected_increment]
  simp [expectation, fun ω => (tick.unused ω a b h).1, fun ω => (tick.unused ω a b h).2]

variable [Fintype V]

theorem expected_degree_increment (tick : SlotTick V Ω) (a : V) :
    expectation tick.law (fun ω => totalDegree tick.after ω a - totalDegree tick.before ω a) =
      ∑ b, (stressEnergy tick a b + stressEnergy tick b a) := by
  simp only [totalDegree, ← Finset.sum_sub_distrib, stressEnergy_eq_expected_increment,
    expectation, ← Finset.sum_add_distrib, ← mul_add]
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm (s := (Finset.univ : Finset Ω))]
  refine Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun ω _ => ?_
  ring

theorem global_stationarity (tick : SlotTick V Ω) (a : V)
    (h : expectation tick.law (fun ω => totalDegree tick.after ω a) =
      expectation tick.law (fun ω => totalDegree tick.before ω a)) :
    ∑ b, (stressEnergy tick a b + stressEnergy tick b a) = 0 := by
  rw [← expected_degree_increment, expectation_sub, h, sub_self]

end QBDMathlib.Ch13
