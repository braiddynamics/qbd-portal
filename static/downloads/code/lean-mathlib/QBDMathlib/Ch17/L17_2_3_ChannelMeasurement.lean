module

public import QBDMathlib.Ch17.PopulationDefs

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G Y : Type*} [Fintype G] [Fintype Y] [DecidableEq G]

/-- Compress the amplified image of the unnormalized entangled projector. -/
theorem channel_effect_positive (Φ : Channel G Y) (y : Y) :
    (channelEffect Φ y).PosSemidef := by
  let e := Fintype.equivFin G
  let v : Fin (Fintype.card G) × G → ℂ := fun a => if a.2 = e.symm a.1 then 1 else 0
  have h := (Φ.cp _ _ (posSemidef_vecMulVec_self_star v)).transpose.submatrix
    (fun i => (e i, y))
  convert h using 1
  ext i j
  change Φ.map (Matrix.single j i 1) y y =
    Φ.map ((vecMulVec v (star v)).submatrix (Prod.mk (e j)) (Prod.mk (e i))) y y
  apply congrArg (fun A => Φ.map A y y)
  ext a b
  simp [vecMulVec, v, Matrix.single_apply, ite_and]
  grind

theorem channel_effect_complete (Φ : Channel G Y) :
    ∑ y, channelEffect Φ y = 1 := by
  ext i j
  rw [Matrix.sum_apply]
  change (Φ.map (Matrix.single j i 1)).trace = _
  rw [Φ.tp]
  by_cases h : j = i
  · subst j
    simp
  · simp [h, Ne.symm h]

theorem channel_measurement {P : Table G Y} {Φ : Channel G Y} (h : Calibrated P Φ) :
    IsMeasurement P (channelEffect Φ) :=
  ⟨channel_effect_positive Φ, channel_effect_complete Φ, h⟩

end
end QBDMathlib.Ch17
