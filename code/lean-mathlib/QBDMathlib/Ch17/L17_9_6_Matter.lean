module

public import QBDMathlib.Ch17.L17_9_4_History
public import QBDMathlib.Ch17.RelayEntropyProduct

@[expose] public section
namespace QBDMathlib.Ch17.Relay.Entropy
open QBDMathlib.Core.Matrix
open Matrix Marked QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped Kronecker ComplexOrder
noncomputable section
set_option maxHeartbeats 1200000

def anchorOrder (b y : Bool) : Anchors ≃ Anchors :=
  (if y then Equiv.prodComm Pair Pair else Equiv.refl Anchors).trans (order b).symm

def localD (b y : Bool) (A : Op Anchors) :=
  forget (A.submatrix (anchorOrder b y) (anchorOrder b y))

def dropUnit : DL false ≃ Pair where
  toFun := Prod.fst
  invFun i := (i,0)
  left_inv := by rintro ⟨i,j⟩; simp [Subsingleton.elim j 0]
  right_inv _ := rfl

variable {A : Op Anchors} {Q : Op Bit}

theorem local_density (b y : Bool) (ha : IsDensity A) : IsDensity (localD b y A) := by
  exact forget_density ⟨ha.1.submatrix _,(trace_perm _ _).trans ha.2⟩

theorem y_joint (b : Bool) :
    yData b true (A ⊗ₘ Q) = localD b true A ⊗ₘ Q := by
  ext i j
  simp [yData,parts,splitBit,localD,forget,anchorOrder,Fintype.sum_prod_type,O,
    tensor,kroneckerMap_apply,add_mul]

theorem w_joint (b : Bool) :
    wData b false (A ⊗ₘ Q) = localD b false A ⊗ₘ Q := by
  ext i j
  simp [wData,parts,splitBit,localD,forget,anchorOrder,Fintype.sum_prod_type,O,
    tensor,kroneckerMap_apply,add_mul]

theorem y_alone (b : Bool) (ht : Q.trace = 1) :
    yData b false (A ⊗ₘ Q) = (localD b true A).submatrix dropUnit dropUnit := by
  ext i j
  simp [yData,parts,splitBit,localD,forget,anchorOrder,Fintype.sum_prod_type,O,
    tensor,kroneckerMap_apply,dropUnit,← Finset.mul_sum,
    show ∑ i : Fin 2, Q i i = 1 from ht]

theorem w_alone (b : Bool) (ht : Q.trace = 1) :
    wData b true (A ⊗ₘ Q) = (localD b false A).submatrix dropUnit dropUnit := by
  ext i j
  simp [wData,parts,splitBit,localD,forget,anchorOrder,Fintype.sum_prod_type,O,
    tensor,kroneckerMap_apply,dropUnit,← Finset.mul_sum,
    show ∑ i : Fin 2, Q i i = 1 from ht]

theorem independent (r : Region) (ha : IsDensity A) (hq : IsDensity Q) :
    conditional r (A ⊗ₘ Q) = vonNeumannEntropy Q := by
  have hd := local_density (crossing r) (onY r) ha
  unfold conditional dataS
  cases he : onY r <;> rw [he] at hd <;>
    simp only [ite_true,Bool.false_eq_true,ite_false]
  · change vonNeumannEntropy (wData _ false _) - vonNeumannEntropy (wData _ true _) = _
    rw [w_joint,w_alone _ hq.2,entropy_perm,
      additive hd.1.isHermitian hq.1.isHermitian hd.2 hq.2,add_sub_cancel_left]
  · change vonNeumannEntropy (yData _ true _) - vonNeumannEntropy (yData _ false _) = _
    rw [y_joint,y_alone _ hq.2,entropy_perm,
      additive hd.1.isHermitian hq.1.isHermitian hd.2 hq.2,add_sub_cancel_left]

theorem common (q : ℝ) (r : Region) (X : Op Payload) :
    (1-q)*dataS r X true + q*dataS r X false - dataS r X true =
    eta r * q * conditional r X := by
  unfold eta conditional
  cases onY r <;> simp <;> ring

theorem matter (q : ℝ) (r : Region) (ha : IsDensity A) (hq : IsDensity Q) :
    (1-q)*dataS r (A ⊗ₘ Q) true + q*dataS r (A ⊗ₘ Q) false - dataS r (A ⊗ₘ Q) true =
    eta r * q * vonNeumannEntropy Q := by
  rw [common,independent r ha hq]

end
end QBDMathlib.Ch17.Relay.Entropy


