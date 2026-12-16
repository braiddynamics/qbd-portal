module

public import QBDMathlib.Ch17.PopulationDefs
public import Mathlib.Analysis.Matrix.Order

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G Y : Type*} [Fintype G] [Fintype Y] [DecidableEq G]

variable [DecidableEq Y]

def measurePrepare (E : Y → Operator G) : Operator G →ₗ[ℂ] Operator Y where
  toFun M := diagonal fun y => (M * E y).trace
  map_add' A B := by
    ext i j
    by_cases h : i = j <;> simp [add_mul, h]
  map_smul' c A := by
    ext i j
    simp [diagonal_apply]

theorem measure_prepare_cp {E : Y → Operator G} (h : ∀ y, (E y).PosSemidef)
    (n : ℕ) (M : Operator (Fin n × G)) (hm : M.PosSemidef) :
    (amplify (measurePrepare E) n M).PosSemidef := by
  -- The Schur product weights each input block by the transposed effect.
  -- Compress by the output selector to sum its entries, giving trace(M_ab E_y).
  let B (y : Y) : Matrix (Fin n × G) (Fin n × Y) ℂ :=
    fun a b => if a.1 = b.1 ∧ b.2 = y then 1 else 0
  let A (y : Y) := M.hadamard ((E y)ᵀ.submatrix Prod.snd Prod.snd)
  have hp (y : Y) : (A y).PosSemidef :=
    hm.hadamard ((h y).transpose.submatrix Prod.snd)
  suffices he : amplify (measurePrepare E) n M = ∑ y, (B y)ᴴ * A y * B y by
    rw [he]
    exact posSemidef_sum _ fun y _ => (hp y).conjTranspose_mul_mul_same _
  ext ⟨a,u⟩ ⟨b,v⟩
  rw [Matrix.sum_apply]
  have term (y : Y) : ((B y)ᴴ * A y * B y) (a,u) (b,v) =
      if v = y then if u = y then
        ((M.submatrix (Prod.mk a) (Prod.mk b)) * E y).trace else 0 else 0 := by
    simp only [Matrix.mul_apply, Matrix.conjTranspose_apply]
    by_cases hv : v = y <;> by_cases hu : u = y <;>
      simp [Matrix.mul_apply, Fintype.sum_prod_type, B, A, hadamard_apply, hv, hu, trace]
    rw [Finset.sum_comm]
  simp_rw [term]
  simp [amplify, measurePrepare, diagonal_apply]
  split <;> simp_all

theorem measure_prepare_tp {E : Y → Operator G} (h : ∑ y, E y = 1)
    (M : Operator G) : (measurePrepare E M).trace = M.trace := by
  change (diagonal fun y => (M * E y).trace).trace = _
  rw [trace_diagonal, ← trace_sum, ← Matrix.mul_sum, h, Matrix.mul_one]

def measurementChannel {P : Table G Y} {E : Y → Operator G} (h : IsMeasurement P E) :
    Channel G Y where
  map := measurePrepare E
  cp := measure_prepare_cp h.positive
  tp := measure_prepare_tp h.complete

theorem measurement_effect {P : Table G Y} {E : Y → Operator G} (h : IsMeasurement P E) :
    channelEffect (measurementChannel h) = E := by
  funext y
  ext i j
  simp [channelEffect, measurementChannel, measurePrepare, trace_single_mul]

theorem realize_measurement {P : Table G Y} {E : Y → Operator G} (h : IsMeasurement P E) :
    ∃ Φ : Channel G Y, Calibrated P Φ ∧ channelEffect Φ = E := by
  refine ⟨measurementChannel h, ?_, measurement_effect h⟩
  intro i y
  change channelEffect (measurementChannel h) y i i = _
  rw [measurement_effect, h.calibrated]

end
end QBDMathlib.Ch17
