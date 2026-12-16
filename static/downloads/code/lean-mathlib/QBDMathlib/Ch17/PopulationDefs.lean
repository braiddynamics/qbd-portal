module

public import QBDMathlib.Ch17.T17_1_2_CompatibleIsometricLift

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G Y : Type*} [Fintype G] [Fintype Y] [DecidableEq G]

def IsDensity (ρ : Operator G) : Prop := ρ.PosSemidef ∧ ρ.trace = 1

def PopulationDetermined (P : Table G Y) : Prop :=
  ∀ Φ Ψ : Channel G Y, Calibrated P Φ → Calibrated P Ψ →
    ∀ ρ : Operator G, IsDensity ρ → ∀ y, Φ.map ρ y y = Ψ.map ρ y y

def Shared (P : Table G Y) (i j : G) (y : Y) : Prop :=
  0 < P.p i y ∧ 0 < P.p j y

def SingleOverlap (P : Table G Y) : Prop :=
  ∀ i j, i ≠ j → ∀ y w, Shared P i j y → Shared P i j w → y = w

structure IsMeasurement (P : Table G Y) (E : Y → Operator G) : Prop where
  positive : ∀ y, (E y).PosSemidef
  complete : ∑ y, E y = 1
  calibrated : ∀ i y, E y i i = (P.p i y : ℂ)

def populationDiagonal (P : Table G Y) (y : Y) : Operator G :=
  diagonal fun i => (P.p i y : ℂ)

omit [Fintype G] in
theorem diagonal_measurement (P : Table G Y) : IsMeasurement P (populationDiagonal P) where
  positive y := PosSemidef.diagonal fun i => Complex.zero_le_real.mpr (P.nonneg i y)
  complete := by
    ext i j
    by_cases h : i = j
    · subst j
      simp [Matrix.sum_apply, populationDiagonal, ← Complex.ofReal_sum, P.row]
    · simp [Matrix.sum_apply, populationDiagonal, h]
  calibrated i y := by simp [populationDiagonal]

end
end QBDMathlib.Ch17
