module

public import QBDMathlib.Ch17.L17_7_7_HolderRecovery

@[expose] public section
namespace QBDMathlib.Ch17.Relay
open Matrix Marked QBDMathlib.Ch16.Cut
open scoped Kronecker
noncomputable section

def forget (X : Op Payload) : Op Anchors := fun i j => ∑ u, X (i,u) (j,u)

theorem no_copy (b c : Bool) (X Z : Op Payload) (h : forget X = forget Z) :
    if c then wData b c X = wData b c Z else yData b c X = yData b c Z := by
  have ht (i j : Anchors) : (∑ u, X (i,u) (j,u)) = ∑ u, Z (i,u) (j,u) :=
    congrFun (congrFun h i) j
  cases c
  · rw [ite_eq_right (by decide : ¬ false = true)]
    ext i j
    unfold yData
    conv_lhs => rw [Fintype.sum_prod_type]
    conv_rhs => rw [Fintype.sum_prod_type]
    apply Finset.sum_congr rfl
    intro a _
    exact ht ((order b).symm (i.1,a)) ((order b).symm (j.1,a))
  · rw [ite_eq_left rfl]
    ext i j
    unfold wData
    conv_lhs => rw [Fintype.sum_prod_type]
    conv_rhs => rw [Fintype.sum_prod_type]
    apply Finset.sum_congr rfl
    intro a _
    exact ht ((order b).symm (a,i.1)) ((order b).symm (a,j.1))

/-- Physical summand in block_reduction, before any decoding. -/
def piece {A B : Type} [Fintype A] [Fintype B] (C : Code Tag A B)
    (X : Op (Logical C)) (s : Tag) :=
  C.W s * (Matrix.kronecker (marginal C X s) (ancilla C s)) * (C.W s)ᴴ

theorem opposite (b : Bool) (X Z : State) (s : Tag)
    (h : forget (block X s) = forget (block Z s)) :
    if closed s.1 then
      piece (exchange (code b)) (flipOp (code b) (pack b X)) s =
      piece (exchange (code b)) (flipOp (code b) (pack b Z)) s
    else piece (code b) (pack b X) s = piece (code b) (pack b Z) s := by
  have hn := no_copy b (closed s.1) _ _ h
  split <;> rename_i hc
  · rw [ite_eq_left hc] at hn
    have e : marginal (exchange (code b)) (flipOp (code b) (pack b X)) s =
        marginal (exchange (code b)) (flipOp (code b) (pack b Z)) s := by
      ext i j
      rw [w_slice,w_slice,hn]
    unfold piece
    rw [e]
  · rw [ite_eq_right hc] at hn
    have e : marginal (code b) (pack b X) s = marginal (code b) (pack b Z) s := by
      ext i j
      rw [y_slice,y_slice,hn]
    unfold piece
    rw [e]
end
end QBDMathlib.Ch17.Relay
