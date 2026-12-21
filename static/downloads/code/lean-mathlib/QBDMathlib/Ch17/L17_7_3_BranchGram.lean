module

public import QBDMathlib.Ch17.RelayDefs

@[expose] public section
namespace QBDMathlib.Ch17.Relay
open Matrix Marked QBDMathlib.Ch16.Cut
open scoped Kronecker
noncomputable section

theorem pad_inj (b : Bool) : Function.Injective (pad b) :=
  fun _ _ h => Fin.ext (congrArg (fun i : Bit => i.val) h)

theorem y_inj (b c : Bool) {s t : Tag} {d e : DL c} {k l : KL b c} {i j : O (!b)}
    (h : yPort b c s d k i = yPort b c t e l j) :
    s = t ∧ d = e ∧ k = l ∧ i = j := by
  simp only [yPort, Prod.mk.injEq, (pad_inj _).eq_iff, Equiv.apply_eq_iff_eq] at h
  rcases h with ⟨rfl,h₁,h₂,h₃,h₄,⟨h₅,_⟩,rfl⟩
  exact ⟨rfl,Prod.ext h₁ h₄,Prod.ext h₂ (Prod.ext h₃ h₅),rfl⟩

theorem w_inj (b c : Bool) {s t : Tag} {d e : DL (!c)} {k l : KL b c}
    (h : wPort b c s d k = wPort b c t e l) :
    s = t ∧ d = e ∧ k = l := by
  cases c <;> simp only [wPort, Prod.mk.injEq, Bool.false_eq_true, ite_false, ite_true,
    (pad_inj _).eq_iff] at h <;> rcases h with ⟨rfl,h₁,h₂,h₃,h₄⟩
  · exact ⟨rfl,Prod.ext h₁ h₃,Prod.ext h₂ (Prod.ext (Subsingleton.elim _ _) h₄)⟩
  · exact ⟨rfl,Prod.ext h₁ (Subsingleton.elim _ _),Prod.ext h₂ (Prod.ext h₃ h₄)⟩

theorem scale_sq (n : ℕ) : starRingEnd ℂ (scale n) * scale n = (n : ℂ)⁻¹ := by
  unfold scale
  rw [Complex.conj_ofReal, ← Complex.ofReal_mul, Real.mul_self_sqrt (by positivity)]
  simp

theorem frame {A I J T : Type} [Fintype A] [DecidableEq A] [DecidableEq I]
    [Fintype J] [Nonempty J] [DecidableEq T] (p : T → I → J → A)
    (hp : ∀ s t x y i j, p s x i = p t y j → s = t ∧ x = y ∧ i = j)
    (s t : T) (x y : I) :
    (∑ z, star (∑ i, scale (Fintype.card J) * ket z (p s x i)) *
      (∑ j, scale (Fintype.card J) * ket z (p t y j))) =
      if s = t ∧ x = y then 1 else 0 := by
  classical
  have he (i j : J) : p s x i = p t y j ↔ s = t ∧ x = y ∧ i = j :=
    ⟨hp _ _ _ _ _ _, by rintro ⟨rfl,rfl,rfl⟩; rfl⟩
  simp only [star_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  simp only [ket, mul_ite, mul_one, mul_zero, apply_ite star, star_zero, ite_mul,
    zero_mul, Finset.sum_ite_eq', Finset.mem_univ, ite_true, he]
  by_cases h : s = t ∧ x = y
  · rcases h with ⟨rfl,rfl⟩
    simp [scale_sq]
  · simp [← and_assoc,h]

theorem left_gram (b c : Bool) (s t : Tag) (x y : Fin (num c) × Fin (rankBell b c)) :
    ((left b s c)ᴴ * left b t c) x y = if s = t ∧ x = y then 1 else 0 := by
  rw [Matrix.mul_apply]
  refine frame (A := Y b) (J := O (!b)) (I := Fin (num c) × Fin (rankBell b c))
    (fun s x i => yPort b c s (dl c x.1) (kl b c x.2) i) ?_ s t x y
  intro u v a d i j h
  obtain ⟨h₁,h₂,h₃,h₄⟩ := y_inj b c h
  exact ⟨h₁,Prod.ext ((dl c).injective h₂) ((kl b c).injective h₃),h₄⟩

theorem right_gram (b c : Bool) (s t : Tag) (x y : Fin (num (!c)) × Fin (rankBell b c)) :
    ((right b s c)ᴴ * right b t c) x y = if s = t ∧ x = y then 1 else 0 := by
  have he : wPort b c s (dl (!c) x.1) (kl b c x.2) =
      wPort b c t (dl (!c) y.1) (kl b c y.2) ↔ s = t ∧ x = y := by
    refine ⟨fun h => ?_, by rintro ⟨rfl,rfl⟩; rfl⟩
    obtain ⟨h₁,h₂,h₃⟩ := w_inj b c h
    exact ⟨h₁,Prod.ext ((dl _).injective h₂) ((kl _ _).injective h₃)⟩
  simp [Matrix.mul_apply, right, ket, apply_ite star, (eq_comm.trans he)]
end
end QBDMathlib.Ch17.Relay
