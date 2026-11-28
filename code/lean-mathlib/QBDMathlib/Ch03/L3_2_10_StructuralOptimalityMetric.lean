import Mathlib.Analysis.SpecialFunctions.Log.Base

namespace QBDMathlib.Ch03

noncomputable section

def autScore (autCard : ℕ) : ℝ := Real.logb 2 autCard

def orbitEntropy {m : ℕ} (N : ℕ) (orbits : Fin m → ℕ) : ℝ :=
  - ∑ j, ((orbits j : ℝ) / N) * Real.logb 2 ((orbits j : ℝ) / N)

def structuralOptimalityScore (weight A H : ℝ) : ℝ := weight * A + (1 - weight) * H

theorem autScore_nonneg {autCard : ℕ} (positive : 1 ≤ autCard) : 0 ≤ autScore autCard :=
  Real.logb_nonneg (by norm_num) (by exact_mod_cast positive)

theorem orbitEntropy_nonneg {m N : ℕ} (orbits : Fin m → ℕ) (positive : ∀ j, 0 < orbits j)
    (total : ∑ j, orbits j = N) : 0 ≤ orbitEntropy N orbits := by
  apply neg_nonneg.mpr
  apply Finset.sum_nonpos
  intro j _
  have size : orbits j ≤ N := total ▸ Finset.single_le_sum (fun _ _ => Nat.zero_le _) (Finset.mem_univ j)
  have Npos : (0 : ℝ) < N := by exact_mod_cast (positive j).trans_le size
  have fraction₀ : (0 : ℝ) ≤ (orbits j : ℝ) / N := by positivity
  have fraction₁ : (orbits j : ℝ) / N ≤ 1 := (div_le_one Npos).2 (by exact_mod_cast size)
  exact mul_nonpos_of_nonneg_of_nonpos fraction₀ (Real.logb_nonpos (by norm_num) fraction₀ fraction₁)

theorem structuralOptimalityScore_endpoints (A H : ℝ) :
    structuralOptimalityScore 0 A H = H ∧ structuralOptimalityScore 1 A H = A ∧
    structuralOptimalityScore (1 / 2) A H = (A + H) / 2 := by
  unfold structuralOptimalityScore
  constructor
  · ring
  constructor <;> ring

theorem structuralOptimalityScore_sandwich {weight A H : ℝ} (h₀ : 0 ≤ weight) (h₁ : weight ≤ 1) :
    (H ≤ A → H ≤ structuralOptimalityScore weight A H ∧ structuralOptimalityScore weight A H ≤ A) ∧
    (A ≤ H → A ≤ structuralOptimalityScore weight A H ∧ structuralOptimalityScore weight A H ≤ H) := by
  unfold structuralOptimalityScore
  constructor <;> intro order <;> constructor <;> nlinarith
    [mul_nonneg h₀ (sub_nonneg.mpr order), mul_nonneg (sub_nonneg.mpr h₁) (sub_nonneg.mpr order)]

theorem structuralOptimalityScore_monotonicity (A H : ℝ) :
    (H ≤ A → MonotoneOn (fun weight => structuralOptimalityScore weight A H) (Set.Icc 0 1)) ∧
    (A ≤ H → AntitoneOn (fun weight => structuralOptimalityScore weight A H) (Set.Icc 0 1)) := by
  constructor <;> intro order x _ y _ le <;> unfold structuralOptimalityScore <;>
    nlinarith [mul_nonneg (sub_nonneg.mpr le) (sub_nonneg.mpr order)]

end

end QBDMathlib.Ch03

#print axioms QBDMathlib.Ch03.autScore_nonneg
#print axioms QBDMathlib.Ch03.orbitEntropy_nonneg
#print axioms QBDMathlib.Ch03.structuralOptimalityScore_endpoints
#print axioms QBDMathlib.Ch03.structuralOptimalityScore_sandwich
#print axioms QBDMathlib.Ch03.structuralOptimalityScore_monotonicity
