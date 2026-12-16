module

public import QBDMathlib.Ch17.L17_5_5_LocalInvolution

@[expose] public section

namespace QBDMathlib.Ch17.Offset
open Matrix QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped ComplexOrder
noncomputable section

theorem modeIso (d b s : Bool) : (mode d b s)ᴴ * mode d b s = 1 := by
  cases b
  · exact compIso d s
  ext i j
  rw [conjGram, Matrix.one_apply]
  simp

theorem modeOrth (d b s t : Bool) (h : s ≠ t) :
    (mode d b s)ᴴ * mode d b t = 0 := by
  cases b
  · cases s <;> cases t <;> try contradiction
    · exact paritySupports d
    simpa using congrArg Matrix.conjTranspose (paritySupports d)
  ext i j
  rw [conjGram]
  simp [h]

set_option maxHeartbeats 1500000 in
theorem conjugateRanks (s : Bool) (q : Quad) :
    (raw * basis true) (turn q) s = ∑ k, flat true s * term true s q k := by
  obtain ⟨⟨⟨x,a⟩,⟨y,b⟩⟩,⟨⟨z,c⟩,⟨w,d⟩⟩⟩ := q
  rw [Matrix.mul_apply, Fintype.sum_bool, collapse true s (flipLeg x (a,b))]
  · cases x <;> cases z <;> cases s <;>
      simp [turn, raw, basis, term, mode, pt, δ, flatValue, sign, flipLeg,
        ite_mul, mul_ite, div_mul_eq_mul_div, rr] <;>
      split_ifs <;> grind
  · rintro ⟨u,v⟩ h
    cases x <;> simp [term, mode, δ, pt, flipLeg, mul_ite, ite_mul] at * <;> grind

theorem expansion (b s : Bool) (q : Quad) :
    (raw * basis b) (order b q) s = ∑ k, flat b s * term b s q k := by
  cases b
  · change (raw * (1 : Op Bit)) q s = _
    rw [Matrix.mul_one]
    exact computationalRanks s q
  exact conjugateRanks s q

/-- Characteristic polynomial of a pure-state partial trace, including the null space. -/
theorem schmidtSpectrum {A I : Type} [Fintype A] [DecidableEq A] [Fintype I] [DecidableEq I]
    (W V : Matrix A I ℂ) (hw : Wᴴ * W = 1) (hv : Vᴴ * V = 1)
    (q : I → ℝ) (hq : ∀ i, 0 ≤ q i) (ψ : A → A → ℂ)
    (he : ∀ a b, ψ a b = ∑ i, (Real.sqrt (q i) : ℂ) * W a i * V b i) :
    (Matrix.of fun a b => ∑ z, star (ψ b z) * ψ a z).charpoly =
      Polynomial.X ^ (Fintype.card A - Fintype.card I) *
        ∏ i, (Polynomial.X - Polynomial.C (q i : ℂ)) := by
  rw [← isometric_diagonal_spectrum W hw (fun i => (q i : ℂ)) (iso_card _ hw)]
  congr 1
  ext a b
  simp only [Matrix.of_apply, he]
  rw [contract V V (fun i => i) (fun i => i) (fun i => (Real.sqrt (q i) : ℂ) * W b i)
    (fun i => (Real.sqrt (q i) : ℂ) * W a i), hv, Matrix.mul_apply]
  apply Finset.sum_congr rfl
  intro i _
  simp [Matrix.one_apply, star_mul]
  have h : (Real.sqrt (q i) : ℂ) * (Real.sqrt (q i) : ℂ) = q i := by
    rw [← Complex.ofReal_mul, Real.mul_self_sqrt (hq i)]
  conv_rhs => rw [← h]
  ring

def rawSide (d b s : Bool) (a z : Half) :=
  (raw * basis b) (order b (if d then (z,a) else (a,z))) s

theorem flatSpectrum (d b s : Bool) :
    (Matrix.of fun a c => ∑ z, star (rawSide d b s c z) * rawSide d b s a z).charpoly =
      Polynomial.X ^ (Fintype.card Half - rankN b s) *
        ∏ _i : Slots b s, (Polynomial.X - Polynomial.C ((1 / (rankN b s : ℝ) : ℝ) : ℂ)) := by
  apply schmidtSpectrum (mode d b s) (mode (!d) b s) (modeIso _ _ _) (modeIso _ _ _)
    (fun _ => 1 / (rankN b s : ℝ)) (fun _ => by positivity)
  intro a z
  unfold rawSide
  rw [expansion]
  apply Finset.sum_congr rfl
  intro i _
  cases d <;> simp [term, flat] <;> ring

end
end QBDMathlib.Ch17.Offset

