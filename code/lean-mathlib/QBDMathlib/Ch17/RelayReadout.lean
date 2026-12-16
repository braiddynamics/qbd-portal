module
public import QBDMathlib.Ch17.T17_7_2_SectorwiseTransferOfLogicalAccess

@[expose] public section
namespace QBDMathlib.Ch17.Relay
open Matrix Marked QBDMathlib.Ch16.Cut

/-- The unnormalized readout includes impossible events, with zero output there. -/
theorem readout_all_weights {F : Type} [Fintype F] [DecidableEq F]
    {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1) (loc : Holder) (second : Bool)
    (r : Region) (p : Data (code (crossing r))) (t : Data (exchange (code (crossing r))))
    (X : Op (F × Source)) (f g : F) (y : Label) :
    read (crossing r) p t (step h₀ h₁ loc second X) (tag loc second y) f g =
      (weight q (predLabel y) y : ℂ) •
        fq (X.submatrix (fun d => (f,predLabel y,d)) (fun d => (g,predLabel y,d))) := by
  rw [recovery]
  exact protected_block h₀ h₁ loc second (X.submatrix (Prod.mk f) (Prod.mk g)) y

end QBDMathlib.Ch17.Relay
