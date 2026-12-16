module
public import QBDMathlib.Ch17.L17_8_6_Escape
public import QBDMathlib.Ch17.L17_8_8_Discard

@[expose] public section
noncomputable section
namespace QBDMathlib.Ch17.Decoded
open Matrix
open scoped ComplexOrder MatrixOrder

variable {H K L : Type} [Fintype H] [Fintype K] [Fintype L]
  [DecidableEq H] [DecidableEq K] [DecidableEq L]

variable {D : Op H →ₗ[ℂ] Op K} {P X Y : Op H}

lemma trace_defect {Z : Op H} (z : Z.IsHermitian) : -tr Z ≤ tn Z := by
  obtain ⟨B,C,b,c,h,k⟩ := split_norm z
  rw [k,h,tr,trace_sub,Complex.sub_re]
  change -(tr B - tr C) ≤ _
  linarith [tr_pos b]

omit [DecidableEq H] in
lemma delta_ge (d : PTP D) (p : Projection P) (x : State X) (y : State Y) :
    leak P X ≤ delta D P X Y := by
  have h := trace_defect ((d.pos _ (cut_pos p x.1)).isHermitian.sub
    (d.pos _ y.1).isHermitian)
  rw [tr, trace_sub, d.tp, d.tp, y.2, Complex.sub_re, Complex.one_re, neg_sub] at h
  exact h

omit [DecidableEq H] in
lemma compare (d : PTP D) (p : Projection P) (x : State X) (y : State Y)
    (b : ℝ) (h : tn (D X - D (cut P X)) ≤ b) :
    tn (D X - D Y) ≤ min 2 (b + delta D P X Y) := by
  have a := d.pos _ x.1
  have c := d.pos _ y.1
  have t := d.pos _ (cut_pos p x.1)
  apply le_min
  · apply (tn_upper a c).trans
    norm_num [tr, d.tp, x.2, y.2]
  · have k := triangle (a.isHermitian.sub t.isHermitian) (t.isHermitian.sub c.isHermitian)
    rw [sub_add_sub_cancel] at k
    exact k.trans (add_le_add h le_rfl)

theorem decodedGeneral (d : PTP D) (p : Projection P) (x : State X) (y : State Y) :
    tn (D X - D Y) ≤ min 2 (gentle (leak P X) + delta D P X Y) :=
  compare d p x y _ (generalProjection d p x)

theorem decodedErrorBound {A : Type} [CStarAlgebra A]
    {V : Matrix H L ℂ} {out : A →⋆ₐ[ℂ] Op K} {rep : A →⋆ₐ[ℂ] Op L}
    {pull : A →ₗ[ℂ] Op H} (d : PTP D) (r : Block D V out rep pull)
    (x : State X) (y : State Y) :
    tn (D X - D Y) ≤ min 2 (leak (V*Vᴴ) X + delta D (V*Vᴴ) X Y) := by
  have p := imageProjection V r.iso
  apply compare d p x y
  obtain ⟨a,b⟩ := escape d p x (crossTerms r)
  have k := tn_upper a (show (0 : Op K).PosSemidef from PosSemidef.zero)
  rw [sub_zero, b, show tr (0 : Op K) = 0 by simp [tr], add_zero] at k
  exact k

lemma ceiling {e t : ℝ} (h : t ≤ e) :
    gentle t ≤ gentle (min e (2/3)) := by
  apply Real.sqrt_le_sqrt
  rcases le_total e (2/3) with a|a
  · rw [min_eq_left a]
    nlinarith [mul_nonneg (sub_nonneg.mpr h) (show 0 ≤ 4-3*(t+e) by linarith)]
  · rw [min_eq_right a]
    nlinarith [sq_nonneg (3*t-2)]

end QBDMathlib.Ch17.Decoded

