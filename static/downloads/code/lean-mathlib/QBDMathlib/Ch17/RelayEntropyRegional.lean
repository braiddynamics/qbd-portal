module

public import QBDMathlib.Ch17.L17_9_4_History
public import QBDMathlib.Ch17.L17_9_5_Ancillary
public import QBDMathlib.Ch17.RelayEntropyProduct

@[expose] public section
namespace QBDMathlib.Ch17.Relay.Entropy
open Matrix Marked QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped Kronecker ComplexOrder
noncomputable section
set_option maxHeartbeats 1200000

theorem evaluate {A B : Type} [Fintype A] [Fintype B] [DecidableEq A]
    (c : Code Tag A B) {ρ : Op (Logical c)} (hz : ρ.PosSemidef ∧ ρ.trace = 1)
    (p : Tag → ℝ) (d : Bool → ℝ) (r : Region)
    (ha : ∀ s, shannonEntropy (c.μ s) = (lanes r s.1 : ℝ)*bitCost)
    (hd : ∀ s, ∃ N : Op (L c s), marginal c ρ s = (p s : ℂ) • N ∧
      N.trace = 1 ∧ vonNeumannEntropy N = d (closed s.1)) :
    vonNeumannEntropy (retained c ρ) = shannonEntropy p +
      (∑ s, p s * d (closed s.1)) + ∑ s, p s * ((lanes r s.1 : ℝ)*bitCost) := by
  have hm : Ch16.Cut.mass c ρ = p := by
    funext s
    obtain ⟨N,e,t,_⟩ := hd s
    simp [Ch16.Cut.mass,e,t]
  rw [recorded_sector_entropy c hz,offset_trace,hm]
  simp_rw [ha]
  congr 2
  apply Finset.sum_congr rfl
  intro s _
  have hn := mass_nonneg c hz.1 s
  rw [hm] at hn
  rcases hn.eq_or_lt with he|he
  · simp [← he]
  obtain ⟨N,e,t,u⟩ := hd s
  have hp : 0 < Ch16.Cut.mass c ρ s := by rwa [hm]
  rw [dataEntropy,dite_eq_left hp,normalized,hm,e,smul_smul,
    inv_mul_cancel₀ (by exact_mod_cast he.ne'),one_smul,u]

theorem y_trace (b c : Bool) (X : Op Payload) : (yData b c X).trace = X.trace := by
  rw [← trace_perm (parts b c).symm X]
  simp only [Matrix.trace,diag_apply,yData,Fintype.sum_prod_type,submatrix_apply]

theorem w_trace (b c : Bool) (X : Op Payload) : (wData b c X).trace = X.trace := by
  rw [← trace_perm (parts b c).symm X]
  simp only [Matrix.trace,diag_apply,wData,submatrix_apply]
  conv_rhs => rw [Fintype.sum_prod_type]
  rw [Finset.sum_comm]

theorem regional_eval (r : Region) {X : Op Payload} (ht : X.trace = 1)
    {Z : State} (hz : Z.PosSemidef) {p : ℝ} {h : Label → History}
    (hb : ∀ s, block Z s = (fine p h s : ℂ) • X) :
    regional r Z = J p + ((1-p)*dataS r X true + p*dataS r X false) +
      ∑ s, fine p h s * ((lanes r s.1 : ℝ)*bitCost) := by
  let b := crossing r
  have hp : (pack b Z).PosSemidef ∧ (pack b Z).trace = 1 :=
    ⟨hz.submatrix _,(trace_perm _ _).trans (state_trace ht hb)⟩
  rw [← average p h (dataS r X),← fine_entropy p h]
  unfold regional
  dsimp only
  split
  · rename_i hy
    apply evaluate (code b) hp _ _ r (flat r)
    intro s
    let c := closed s.1
    refine ⟨(yData b c X).submatrix (dl c) (dl c),?_,?_,?_⟩
    · ext i j
      rw [y_slice,hb]
      erw [Matrix.smul_apply,submatrix_apply]
      simp [yData,Finset.mul_sum,c]
    · exact (trace_perm _ _).trans ((y_trace _ _ _).trans ht)
    · erw [entropy_perm]
      simp [dataS,hy,b,c]
  · rename_i hy
    have hw : (flipOp (code b) (pack b Z)).PosSemidef ∧
        (flipOp (code b) (pack b Z)).trace = 1 :=
      ⟨hp.1.submatrix _,(trace_perm _ _).trans hp.2⟩
    apply evaluate (exchange (code b)) hw _ _ r (flat r)
    intro s
    let c := closed s.1
    refine ⟨(wData b c X).submatrix (dl (!c)) (dl (!c)),?_,?_,?_⟩
    · ext i j
      rw [w_slice,hb]
      erw [Matrix.smul_apply,submatrix_apply]
      simp [wData,Finset.mul_sum,c]
    · exact (trace_perm _ _).trans ((w_trace _ _ _).trans ht)
    · erw [entropy_perm]
      simp [dataS,hy,b,c]

end
end QBDMathlib.Ch17.Relay.Entropy


