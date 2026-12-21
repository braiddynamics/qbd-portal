module

public import QBD.Ch09.L9_2_7_DiagonalEncodedAction

@[expose] public section

namespace QBD.Ch09

theorem decode_encode (e : Encoding Word) (v : State (Fin 5)) :
    decode e (encode e v) = v := funext (encode_apply e v)

noncomputable def codeProjection (e : Encoding Word) (v : State Word) : State Word :=
  encode e (decode e v)

theorem codeProjection_idempotent (e : Encoding Word) (v : State Word) :
    codeProjection e (codeProjection e v) = codeProjection e v := by
  simp [codeProjection, decode_encode]

theorem zero_off_code (e : Encoding Word) (k : Fin 4) (v : State (Fin 5)) :
    (fun w => diagonal (imbalance e k) (encode e v) w -
      codeProjection e (diagonal (imbalance e k) (encode e v)) w) = fun _ => 0 := by
  rw [diagonal_intertwining]
  funext w
  simp only [codeProjection, decode_encode]
  exact Rat.sub_self

end QBD.Ch09
