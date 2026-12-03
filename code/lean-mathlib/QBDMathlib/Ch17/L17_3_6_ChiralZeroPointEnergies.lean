module
public import QBDMathlib.Ch17.Defs
public import Mathlib.NumberTheory.LSeries.HurwitzZetaValues
@[expose] public section

namespace QBDMathlib.Ch17

noncomputable section

def bernoulli₂ (x : ℂ) : ℂ := x^2 - x + 1/6

theorem hurwitz_minus_one (x : ℝ) (hx : x ∈ Set.Icc (0 : ℝ) 1) :
    HurwitzZeta.hurwitzZeta x (-1) = -bernoulli₂ (x : ℂ) / 2 := by
  have h := HurwitzZeta.hurwitzZeta_neg_nat (k := 1) (by decide) hx
  norm_num [Polynomial.bernoulli_def, Finset.sum_range_succ, bernoulli₂,
    bernoulli_zero, bernoulli_one, bernoulli_two] at h ⊢
  linear_combination h

theorem zeta_frequencies :
    HurwitzZeta.hurwitzZeta (1 : ℝ) (-1) = -1/12 ∧
    HurwitzZeta.hurwitzZeta (↑(1/2 : ℝ)) (-1) = 1/24 := by
  constructor
  · rw [hurwitz_minus_one 1 (by norm_num)]
    norm_num [bernoulli₂]
  · rw [hurwitz_minus_one (1/2) (by norm_num)]
    norm_num [bernoulli₂]

def leftVacuumEnergy : ℂ := 24 * (HurwitzZeta.hurwitzZeta (1 : ℝ) (-1) / 2)
def ramondVacuumEnergy : ℂ :=
  8 * (HurwitzZeta.hurwitzZeta (1 : ℝ) (-1) / 2 - HurwitzZeta.hurwitzZeta (1 : ℝ) (-1) / 2)
def nsVacuumEnergy : ℂ :=
  8 * (HurwitzZeta.hurwitzZeta (1 : ℝ) (-1) / 2 -
    HurwitzZeta.hurwitzZeta (↑(1/2 : ℝ)) (-1) / 2)

theorem chiral_vacuum_energies :
    leftVacuumEnergy = -1 ∧ nsVacuumEnergy = -1/2 ∧ ramondVacuumEnergy = 0 := by
  norm_num [leftVacuumEnergy, nsVacuumEnergy, ramondVacuumEnergy,
    zeta_frequencies.1, zeta_frequencies.2]

end

end QBDMathlib.Ch17
