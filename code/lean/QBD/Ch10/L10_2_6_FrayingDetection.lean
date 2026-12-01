module

public import QBD.Ch10.L10_2_4_BitFlipLocalization

@[expose] public section

namespace QBD.Ch10

def rungSyndrome (S : RibbonStrip k n) (i : Fin k) : Support (k + 1) :=
  bitSyndrome S.incidence (S.rung i)

theorem rung_syndrome_pair (S : RibbonStrip k n) (i : Fin k) (j : Fin (k + 1)) :
    rungSyndrome S i j = true ↔ j = i.castSucc ∨ j = i.succ := by
  simp [rungSyndrome, bit_syndrome_column, S.adjacent]

theorem rung_syndrome_injective (S : RibbonStrip k n) {i j : Fin k}
    (h : rungSyndrome S i = rungSyndrome S j) : i = j := by
  have hj := (rung_syndrome_pair S j i.castSucc).mp
    (congrFun h i.castSucc ▸ (rung_syndrome_pair S i i.castSucc).mpr (Or.inl rfl))
  have hi := (rung_syndrome_pair S i j.castSucc).mp
    (congrFun h.symm j.castSucc ▸ (rung_syndrome_pair S j j.castSucc).mpr (Or.inl rfl))
  apply Fin.ext
  rcases hi with hi | hi <;> rcases hj with hj | hj <;>
    have h₁ := congrArg Fin.val hi <;> have h₂ := congrArg Fin.val hj <;>
    simp only [Fin.val_castSucc, Fin.val_succ] at h₁ h₂ <;> omega

end QBD.Ch10
