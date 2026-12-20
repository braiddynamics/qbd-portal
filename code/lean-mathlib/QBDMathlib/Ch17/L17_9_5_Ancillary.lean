module

public import QBDMathlib.Ch17.L17_9_3_FineEntropy

@[expose] public section
namespace QBDMathlib.Ch17.Relay.Entropy
open Matrix Marked QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped Kronecker ComplexOrder
noncomputable section
set_option maxHeartbeats 1200000

theorem flat (r : Region) (s : Tag) :
    shannonEntropy ((code (crossing r)).μ s) = (lanes r s.1 : ℝ) * bitCost := by
  let c := code (crossing r)
  have e (j : D c s) : Real.log (c.μ s j) = -Real.log (rankBell (crossing r) (closed s.1)) :=
    Real.log_inv _
  change shannonEntropy (c.μ s) = _
  have hk : (crossing r).toNat = k r := by cases r <;> rfl
  simp only [shannonEntropy_eq_neg_sum,e,← Finset.sum_mul,c.norm,one_mul,neg_neg,
    (dimensions (crossing r) (closed s.1)).2,hk,Nat.cast_pow,Real.log_pow,lanes,bitCost,
    Nat.cast_ofNat]

theorem ancillary (q : ℝ) (loc : Holder) (r : Region) :
    (∑ s, fine q (record loc) s * shannonEntropy ((code (crossing r)).μ s)) -
      ((k r : ℝ)+2)*bitCost = -q*bitCost := by
  simp_rw [flat]
  unfold lanes
  rw [average q _ (fun c => ((k r + 1 + c.toNat : ℕ) : ℝ)*bitCost)]
  simp
  ring

theorem area (q γ : ℝ) (loc : Holder) (r : Region) :
    (∑ s, fine q (record loc) s * ((lanes r s.1 : ℝ)*γ)) -
      ((k r : ℝ)+2)*γ = -γ*q := by
  unfold lanes
  rw [average q _ (fun c => ((k r + 1 + c.toNat : ℕ) : ℝ)*γ)]
  simp
  ring

end
end QBDMathlib.Ch17.Relay.Entropy

