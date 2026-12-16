module

public import QBDMathlib.Ch17.L17_5_7_FlaggedIsometry

@[expose] public section

namespace QBDMathlib.Ch17.Offset
open Matrix QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped ComplexOrder
noncomputable section

def erase (q : World) : Quad := (drop q.1, drop q.2)
def hasFlag (q : World) (f : Bool) : Prop :=
  flags q.1 = (f,f) ∧ flags q.2 = (f,f)
instance (q : World) (f : Bool) : Decidable (hasFlag q f) := by unfold hasFlag; infer_instance

def branch (p : Weight) (f : Bool) : Matrix World Bit ℂ :=
  fun q s => if hasFlag q f then (Real.sqrt (prob p.val f) : ℂ) *
    (raw * basis f) (order f (erase q)) s else 0

theorem frameValue (d b s f : Bool) (k : Slots (b ^^ f) s) (a : Side) :
    frame d b s a ⟨f,k⟩ = if flags a = (f,f) then mode d (b ^^ f) s (drop a) k else 0 := by
  unfold frame
  rw [Matrix.mul_apply, Finset.sum_eq_single (drop a)]
  · obtain ⟨⟨u,x⟩,⟨v,y⟩⟩ := a
    simp [incl, δ, mark, flags, drop, ite_mul]
  · intro x _ hx
    have h : a ≠ mark f x := by
      rintro rfl
      exact hx rfl
    simp [incl, δ, h]
  · simp

theorem ampSplit (p : Weight) (b s f : Bool) (k : Slots (b ^^ f) s) :
    (Real.sqrt (spectrum p.val b s ⟨f,k⟩) : ℂ) =
      (Real.sqrt (prob p.val f) : ℂ) * flat (b ^^ f) s := by
  unfold spectrum flat
  rw [Real.sqrt_div (probNN p f), Real.sqrt_div zero_le_one, Real.sqrt_one]
  simp only [ Complex.ofReal_mul, Complex.ofReal_inv, div_eq_mul_inv, one_mul]

theorem shifted (b : Bool) (q : World) :
    erase (order b q) = order b (erase q) := by cases b <;> rfl

theorem hasShift (b f : Bool) (q : World) :
    hasFlag (order b q) f ↔ hasFlag q f := by
  cases b
  · rfl
  change hasFlag (turn q) f ↔ _
  simp [hasFlag, turn, flags, and_assoc, and_left_comm]

theorem branchExpansion (p : Weight) (b s f : Bool) (q : World) :
    (branch p f * basis b) (order b q) s =
      ∑ k : Slots (b ^^ f) s, (Real.sqrt (spectrum p.val b s ⟨f,k⟩) : ℂ) *
        frame false b s q.1 ⟨f,k⟩ * frame true b s q.2 ⟨f,k⟩ := by
  rw [Matrix.mul_apply]
  simp only [branch, hasShift, shifted, frameValue, ampSplit]
  by_cases h : hasFlag q f
  · simp only [ite_eq_left h, ite_eq_left h.1, ite_eq_left h.2, mul_assoc, ← Finset.mul_sum]
    rw [← Matrix.mul_apply, Matrix.mul_assoc, basisMul]
    have he : order f (order b (erase q)) = order (b ^^ f) (erase q) := by
      cases b <;> cases f <;> rfl
    rw [he, expansion]
    simp only [term, erase, ← Finset.mul_sum]
  · rw [hasFlag] at h
    simp only [hasFlag, ite_eq_right h]
    by_cases e : flags q.1 = (f,f)
    · simp [mt (And.intro e) h]
    simp [e]

theorem fromBranches (p : Weight) (b : Bool) :
    coordinates p b = ((branch p true + branch p false) * basis b).submatrix
      (order b) (Equiv.refl Bit) := by
  ext q s
  rw [Matrix.add_mul, submatrix_apply, Matrix.add_apply, Equiv.refl_apply,
    branchExpansion, branchExpansion]
  let g : Index b s → ℂ := fun i => (Real.sqrt (spectrum p.val b s i) : ℂ) *
    frame false b s q.1 i * frame true b s q.2 i
  change (∑ k, g (idx b s k)) = _
  rw [(idx b s).sum_comp g, Fintype.sum_sigma, Fintype.sum_bool]

theorem coherent (p : Weight) : physical p = branch p true + branch p false := by
  rw [physical, fromBranches]
  change (((branch p true + branch p false) * (1 : Op Bit)).submatrix (Equiv.refl World) (Equiv.refl Bit)) = _
  rw [Matrix.mul_one]
  rfl

theorem spectralExchange (p : Weight) (b : Bool) :
    coordinates p b = (physical p * basis b).submatrix (order b) (Equiv.refl Bit) := by
  rw [coherent, fromBranches]

def sector (p : Weight) (d b s : Bool) (a z : Side) :=
  (physical p * basis b) (order b (if d then (z,a) else (a,z))) s

theorem flaggedSpectrum (p : Weight) (d b s : Bool) :
    (Matrix.of fun a c => ∑ z, star (sector p d b s c z) * sector p d b s a z).charpoly =
      Polynomial.X ^ (Fintype.card Side - Fintype.card (Index b s)) *
        ∏ i, (Polynomial.X - Polynomial.C (spectrum p.val b s i : ℂ)) := by
  have iso (u : Bool) : (frame u b s)ᴴ * frame u b s = 1 := by
    ext i j
    rw [frameGram, Matrix.one_apply]
    simp
  apply schmidtSpectrum (frame d b s) (frame (!d) b s) (iso _) (iso _)
    (spectrum p.val b s) (fun _ => div_nonneg (probNN p _) (by positivity))
  intro a z
  let q := if d then (z,a) else (a,z)
  change ((physical p * basis b).submatrix (order b) (Equiv.refl Bit)) q s = _
  rw [← spectralExchange]
  let g : Index b s → ℂ := fun i => (Real.sqrt (spectrum p.val b s i) : ℂ) *
    frame false b s q.1 i * frame true b s q.2 i
  change (∑ k, g (idx b s k)) = _
  rw [(idx b s).sum_comp g]
  apply Finset.sum_congr rfl
  intro i _
  cases d <;> simp [g,q]
  ring

theorem spectrumPositive (p : Weight) (lo : 0 < p.val) (hi : p.val < 1)
    (b s : Bool) (i : Index b s) : 0 < spectrum p.val b s i := by
  apply div_pos
  · unfold prob
    split
    · exact sub_pos.mpr hi
    exact lo
  rw [slotCount]
  split_ifs <;> norm_num

end
end QBDMathlib.Ch17.Offset

