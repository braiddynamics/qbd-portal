module

public import QBDMathlib.Ch17.L17_5_11_SecondOffset

@[expose] public section

namespace QBDMathlib.Ch17.Offset
open Matrix QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped ComplexOrder
noncomputable section

def iY : Op Bit := fun i j => if i = j then 0 else sign i
def coeff (p : ℝ) : ℝ := 2*p*(1-p)*Real.log 2 ^ 2

theorem bracket (p : Weight) :
    K p false * K p true - K p true * K p false = (coeff p.val : ℂ) • iY := by
  rw [firstOffset, secondOffset]
  ext i j
  rw [Matrix.sub_apply, Matrix.mul_apply, Matrix.mul_apply]
  cases i <;> cases j <;>
    simp [iY, Xlog, Zlog, sign, gap, tilt, coeff] <;> ring

theorem interior (p : Weight) (lo : 0 < p.val) (hi : p.val < 1) :
    K p false * K p true - K p true * K p false ≠ 0 := by
  rw [bracket]
  have h : 0 < coeff p.val := by
    have := Real.log_pos (show (1 : ℝ) < 2 by norm_num)
    have := sub_pos.mpr hi
    unfold coeff
    positivity
  intro e
  have z := congrArg (fun M : Op Bit => M false true) e
  simp [iY, sign, h.ne'] at z

theorem third : coeff (1/3) = 4/9 * Real.log 2 ^ 2 := by unfold coeff; ring

theorem endpoint (p : Weight) (b : Bool) (h : tilt p.val b = 0) :
    K p b = centerTerm p • (1 : Op Bit) := by
  cases b
  · rw [firstOffset]; simp [gap,h]
  rw [secondOffset]; simp [gap,h]

/-- One physical isometry, expressed in the two cut bases. Each model has
singleton data legs, so the two decoded entries are the same reference block.
Channel laws are independent of the logical input. -/
theorem noncommutingCentralOffsets (p : Weight) (lo : 0 < p.val) (hi : p.val < 1) :
    ∃ E : Matrix World Bit ℂ, Eᴴ * E = 1 ∧
      (∀ b, coordinates p b = (E * basis b).submatrix (order b) (Equiv.refl Bit)) ∧
      (∀ b (F : Type) [Fintype F] [DecidableEq F] (ρ : Op (F × Logical (model p b)))
          (s : Bit) (f g : F),
        let c := model p b
        let a : L c s := (0 : Fin 1)
        let j : R c s := (0 : Fin 1)
        let u := ρ (f,label p b s) (g,label p b s)
        (liftRef (decode c (pointA p b) s) (sideA c ρ) (f,a) (g,a),
         liftRef (decode (exchange c) (pointB p b) s) (sideB c ρ) (f,j) (g,j)) = (u,u)) ∧
      (∀ b, K p b ∈ algebra b ∩ commutant (algebra b)) ∧
      (∀ b, basis b * (offset (model p b)).submatrix (label p b) (label p b) * (basis b)ᴴ =
        K p b) ∧
      K p false * K p true - K p true * K p false = (coeff p.val : ℂ) • iY ∧
      K p false * K p true - K p true * K p false ≠ 0 :=
  ⟨physical p, flaggedIsometry p, spectralExchange p, fun b _ _ _ => referenceRecovery p b,
    central p, offsetCoordinates p, bracket p, interior p lo hi⟩

end
end QBDMathlib.Ch17.Offset

