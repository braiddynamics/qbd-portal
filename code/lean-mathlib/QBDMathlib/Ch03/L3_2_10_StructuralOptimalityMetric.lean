module

public import Mathlib.Algebra.BigOperators.Field
public import Mathlib.Analysis.SpecialFunctions.Log.Base
public import Mathlib.Analysis.Convex.Jensen
public import Mathlib.Analysis.Convex.SpecificFunctions.Basic

@[expose] public section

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

/-- The entropy is bounded by the logarithm of the orbit count, and hence of the vertex count. -/
theorem orbitEntropy_le_logb_card {m N : ℕ} (orbits : Fin m → ℕ) (mpos : 0 < m)
    (positive : ∀ j, 0 < orbits j) (total : ∑ j, orbits j = N) :
    orbitEntropy N orbits ≤ Real.logb 2 m ∧ orbitEntropy N orbits ≤ Real.logb 2 N := by
  have card : m ≤ N := by
    calc
      m = ∑ _j : Fin m, (1 : ℕ) := by simp
      _ ≤ ∑ j, orbits j := Finset.sum_le_sum fun j _ => positive j
      _ = N := total
  have Npos : (0 : ℝ) < N := by exact_mod_cast mpos.trans_le card
  let p := fun j => (orbits j : ℝ) / N
  have ppos (j : Fin m) : 0 < p j := div_pos (by exact_mod_cast positive j) Npos
  have normalized : ∑ j, p j = 1 := by
    have castTotal : ∑ j, (orbits j : ℝ) = N := by exact_mod_cast total
    simp [p, ← Finset.sum_div, castTotal, Npos.ne']
  have inverseMean : ∑ j, p j * (p j)⁻¹ = (m : ℝ) := by
    simp [ne_of_gt (ppos _)]
  have jensen := strictConcaveOn_log_Ioi.concaveOn.le_map_sum
    (t := Finset.univ) (w := p) (p := fun j => (p j)⁻¹)
    (fun j _ => (ppos j).le) normalized (fun j _ => inv_pos.mpr (ppos j))
  simp only [smul_eq_mul, Real.log_inv, mul_neg, Finset.sum_neg_distrib] at jensen
  rw [inverseMean] at jensen
  have entropy : orbitEntropy N orbits ≤ Real.logb 2 m := by
    change -(∑ j, p j * (Real.log (p j) / Real.log 2)) ≤ Real.log m / Real.log 2
    simp only [← mul_div_assoc, ← Finset.sum_div, ← neg_div]
    exact div_le_div_of_nonneg_right jensen (Real.log_pos (by norm_num)).le
  exact ⟨entropy, entropy.trans (Real.logb_le_logb_of_le (by norm_num)
    (by exact_mod_cast mpos) (by exact_mod_cast card))⟩

end

end QBDMathlib.Ch03

#print axioms QBDMathlib.Ch03.autScore_nonneg
#print axioms QBDMathlib.Ch03.orbitEntropy_nonneg
#print axioms QBDMathlib.Ch03.structuralOptimalityScore_endpoints
#print axioms QBDMathlib.Ch03.structuralOptimalityScore_sandwich
#print axioms QBDMathlib.Ch03.orbitEntropy_le_logb_card
