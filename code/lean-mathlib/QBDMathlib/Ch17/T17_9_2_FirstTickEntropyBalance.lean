module

public import QBDMathlib.Ch17.L17_9_6_Matter
public import QBDMathlib.Ch17.RelayEntropyRegional
public import Mathlib.Analysis.Matrix.Order

@[expose] public section
namespace QBDMathlib.Ch17.Relay.Entropy
open QBDMathlib.Core.Matrix
open Matrix Marked QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped Kronecker ComplexOrder
noncomputable section
set_option maxHeartbeats 1200000

variable {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1) (loc : Holder) (r : Region)

theorem conditional_balance {X : Op Payload} (hx : IsDensity X) :
    change h₀ h₁ loc r X = J q - q*bitCost + eta r*q*conditional r X := by
  have hi := regional_eval (Z := initial X) (p := 0) (h := blank) r hx.2
    (pin_psd (I := Tag) (.inl none,(0,none)) hx.1) (initial_block X)
  have hj : J 0 = 0 := by simp [J,binary]
  have hz : ∑ s, fine 0 blank s * ((lanes r s.1 : ℝ)*bitCost) =
      ((k r : ℝ)+2)*bitCost := by
    unfold lanes
    rw [average 0 _ (fun c => ((k r + 1 + c.toNat : ℕ) : ℝ)*bitCost)]
    simp only [zero_mul,add_zero,sub_zero,one_mul,Bool.toNat_true,Nat.cast_add,Nat.cast_one]
    ring
  change regional r (initial X) = _ at hi
  rw [hz,hj] at hi
  have ha := ancillary q loc r
  simp_rw [flat] at ha
  rw [change,hi,regional_eval r hx.2 (tick_psd h₀ h₁ loc hx.1) (tick_block h₀ h₁ loc X)]
  linarith only [ha,common q r X]

variable {F : Type} [Fintype F]

theorem reference_balance {X : Op (F × Payload)} (hx : IsDensity X) :
    change h₀ h₁ loc r (forget X) =
      J q - q*bitCost + eta r*q*conditional r (forget X) :=
  conditional_balance h₀ h₁ loc r (forget_density hx)

theorem firstTickEntropyBalance {A : Op Anchors} {R : Op (F × Bit)}
    (ha : IsDensity A) (hr : IsDensity R) :
    change h₀ h₁ loc r (A ⊗ₘ forget R) =
      J q - q*bitCost + eta r*q*vonNeumannEntropy (forget R) := by
  have hq : IsDensity (forget R) := forget_density hr
  have hx : IsDensity (A ⊗ₘ forget R) := by
    refine ⟨ha.1.kronecker hq.1,?_⟩
    unfold tensor
    rw [trace_kronecker,ha.2,hq.2,one_mul]
  rw [conditional_balance h₀ h₁ loc r hx,independent r ha hq]

theorem trace_product (A : Op Anchors) (R : Op (F × Bit)) :
    forget (show Op (F × Payload) from fun i j =>
      A i.2.1 j.2.1 * R (i.1,i.2.2) (j.1,j.2.2)) = A ⊗ₘ forget R := by
  ext i j
  simp only [forget,Matrix.sum_apply,submatrix_apply,tensor,kroneckerMap_apply,Finset.mul_sum]
  rfl

/-- The reference can be traced before the protected step. -/
theorem forget_step (X : Op (F × Source)) :
    forget (step h₀ h₁ loc false X) = layer h₀ h₁ loc false (forget X) := by
  ext i j
  simp only [forget,Matrix.sum_apply,submatrix_apply,step,layer,Matrix.mul_sum,
    Matrix.sum_mul]
  split <;> simp

end
end QBDMathlib.Ch17.Relay.Entropy



