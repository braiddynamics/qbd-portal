module

public import QBDMathlib.Ch17.RelayEntropyDefs

@[expose] public section
namespace QBDMathlib.Ch17.Relay.Entropy
open Matrix Marked QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped Kronecker ComplexOrder
noncomputable section
set_option maxHeartbeats 1200000

theorem average (q : ℝ) (h : Label → History) (f : Bool → ℝ) :
    ∑ s, fine q h s * f (closed s.1) = (1-q)*f true + q*f false := by
  simp [fine,Fintype.sum_prod_type,ite_mul,Fintype.sum_sum_type,Fintype.sum_option,
    weight,closed,a,b,Slot]
  ring

theorem total (q : ℝ) (h : Label → History) : ∑ s, fine q h s = 1 := by
  simpa using average q h (fun _ => 1)

theorem history_eq (q : ℝ) (h : Label → History) :
    shannonEntropy (fine q h) = shannonEntropy (weight q none) := by
  simp [shannonEntropy,fine,Fintype.sum_prod_type,apply_ite Real.log,ite_mul]

theorem fine_entropy (q : ℝ) (h : Label → History) : shannonEntropy (fine q h) = J q := by
  rw [history_eq]
  by_cases e : q = 0
  · simp [e,shannonEntropy,Fintype.sum_sum_type,weight,a,b,J,binary]
  simp [shannonEntropy,Fintype.sum_sum_type,Fintype.sum_option,weight,a,b,J,binary,
    Slot,Real.log_div e (by norm_num : (3:ℝ) ≠ 0)]
  ring

end
end QBDMathlib.Ch17.Relay.Entropy

