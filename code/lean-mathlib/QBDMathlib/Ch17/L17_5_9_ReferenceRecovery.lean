module

public import QBDMathlib.Ch17.L17_5_8_SpectralExchange

@[expose] public section

namespace QBDMathlib.Ch17.Offset
open Matrix QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped ComplexOrder
noncomputable section

variable (p : Weight) (b : Bool)

def pointA : Data (model p b) := ⟨false,(0 : Fin 1)⟩
def pointB : Data (exchange (model p b)) := ⟨false,(0 : Fin 1)⟩

/-- Both logical legs are singletons. The input is in cut basis coordinates. -/
theorem referenceRecovery {F : Type*} [Fintype F] [DecidableEq F]
    (ρ : Op (F × Logical (model p b))) (s : Bool) (f g : F) :
    let c := model p b
    let a : L c s := (0 : Fin 1)
    let j : R c s := (0 : Fin 1)
    let u := ρ (f,label p b s) (g,label p b s)
    (liftRef (decode c (pointA p b) s) (sideA c ρ) (f,a) (g,a),
     liftRef (decode (exchange c) (pointB p b) s) (sideB c ρ) (f,j) (g,j)) = (u,u) := by
  have h := sectorwiseComplementaryRecovery (model p b) (pointA p b) (pointB p b) ρ s f g
  have z := congrArg (fun v => (v.1 (0 : Fin 1) (0 : Fin 1), v.2 (0 : Fin 1) (0 : Fin 1))) h
  refine z.trans ?_
  let _ : Unique (R (model p b) s) := inferInstanceAs (Unique (Fin 1))
  let _ : Unique (R (exchange (model p b)) s) := inferInstanceAs (Unique (Fin 1))
  unfold marginal
  rw [Fintype.sum_unique, Fintype.sum_unique]
  rfl

def both (d : Bool) := if d then exchange (model p b) else model p b

def fallbackPoint (d : Bool) : Data (both p b d) := by
  cases d
  · exact pointA p b
  exact pointB p b

theorem channelTP (d : Bool) (X : Op Side) :
    ∑ s, (decode (both p b d) (fallbackPoint p b d) s X).trace = X.trace :=
  decode_tp _ _ _

theorem channelCP (d : Bool) {F : Type*} [Fintype F] (X : Op (F × Side))
    (h : X.PosSemidef) (s : Bool) :
    (liftRef (decode (both p b d) (fallbackPoint p b d) s) X).PosSemidef :=
  decode_cp _ _ _ h _

end
end QBDMathlib.Ch17.Offset

