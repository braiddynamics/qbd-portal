module

public import QBDMathlib.Ch17.L17_5_6_ConjugateRanks

@[expose] public section

namespace QBDMathlib.Ch17.Offset
open Matrix QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped ComplexOrder
noncomputable section

def mark (f : Bool) (x : Half) : Side := ((f,x.1),(f,x.2))
def drop (x : Side) : Half := (x.1.2,x.2.2)
def flags (x : Side) := (x.1.1,x.2.1)
def incl (f : Bool) : Matrix Side Half ℂ := fun a x => δ a (mark f x)

theorem inclGram (f g : Bool) : (incl f)ᴴ * incl g = if f = g then 1 else 0 := by
  ext i j
  simp only [Matrix.mul_apply, conjTranspose_apply]
  rw [Finset.sum_eq_single (mark f i)]
  · obtain ⟨x,y⟩ := i
    obtain ⟨u,v⟩ := j
    by_cases h : f = g <;> simp [incl, δ, mark, h, Matrix.one_apply]
  · intro a _ ha
    simp [incl, δ, ha]
  · simp

abbrev Index (b s : Bool) := Σ f : Bool, Slots (b ^^ f) s
def frame (d b s : Bool) : Matrix Side (Index b s) ℂ :=
  fun a k => (incl k.1 * mode d (b ^^ k.1) s) a k.2

open scoped Classical in
theorem frameGram (d b s t : Bool) (i : Index b s) (j : Index b t) :
    ((frame d b s)ᴴ * frame d b t) i j =
      if s = t ∧ HEq i j then 1 else 0 := by
  classical
  obtain ⟨f,i⟩ := i
  obtain ⟨g,j⟩ := j
  change ((incl f * mode d (b ^^ f) s)ᴴ * (incl g * mode d (b ^^ g) t)) i j = _
  rw [conjTranspose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc (incl f)ᴴ, inclGram]
  by_cases h : f = g
  · subst g
    rw [ite_eq_left rfl, Matrix.one_mul]
    by_cases e : s = t
    · subst t
      rw [modeIso, Matrix.one_apply]
      simp
    rw [modeOrth _ _ _ _ e]
    simp [e]
  rw [ite_eq_right h, Matrix.zero_mul, Matrix.mul_zero]
  by_cases e : s = t
  · subst t
    simp [h]
  simp [e]

def prob (p : ℝ) (f : Bool) := if f then 1-p else p
def spectrum (p : ℝ) (b s : Bool) (i : Index b s) :=
  prob p i.1 / rankN (b ^^ i.1) s

theorem spectrumNorm (p : ℝ) (b s : Bool) : ∑ i, spectrum p b s i = 1 := by
  rw [Fintype.sum_sigma]
  simp only [spectrum, Finset.sum_const, Finset.card_univ, nsmul_eq_mul,
    show ∀ b s, Fintype.card (Slots b s) = rankN b s from fun _ _ => rfl]
  simp only [Fintype.sum_bool, prob, slotCount]
  cases b <;> cases s <;> norm_num [Slots, Leg, Bit] <;> ring

structure Weight where
  val : ℝ
  lo : 0 ≤ val
  hi : val ≤ 1

theorem probNN (p : Weight) (f : Bool) : 0 ≤ prob p.val f := by
  cases f
  · exact p.lo
  exact sub_nonneg.mpr p.hi

def idx (b s : Bool) := (Fintype.equivFin (Index b s)).symm
def col (d b s : Bool) : Matrix Side (Fin 1 × Fin (Fintype.card (Index b s))) ℂ :=
  fun a i => frame d b s a (idx b s i.2)


theorem colIso (d b s : Bool) : (col d b s)ᴴ * col d b s = 1 := by
  ext ⟨i,k⟩ ⟨j,l⟩
  change ((frame d b s)ᴴ * frame d b s) (idx b s k) (idx b s l) = _
  rw [frameGram, Matrix.one_apply]
  simp [Subsingleton.elim i j]

theorem colOrth (d b s t : Bool) (h : s ≠ t) : (col d b s)ᴴ * col d b t = 0 := by
  ext i j
  change ((frame d b s)ᴴ * frame d b t) (idx b s i.2) (idx b t j.2) = _
  rw [frameGram]
  simp [h]

def model (p : Weight) (b : Bool) : Code Bit Side Side where
  l _ := 1
  r _ := 1
  d s := Fintype.card (Index b s)
  μ s i := spectrum p.val b s (idx b s i)
  nonneg s i := div_nonneg (probNN p _) (by positivity)
  norm s := (idx b s).sum_comp (spectrum p.val b s) |>.trans (spectrumNorm _ _ _)
  W := col false b
  V := col true b
  left := colIso false b
  right := colIso true b
  leftOrth := colOrth false b
  rightOrth := colOrth true b

def label (p : Weight) (b : Bool) : Bit ≃ Logical (model p b) where
  toFun s := ⟨s,(0 : Fin 1),(0 : Fin 1)⟩
  invFun x := x.1
  left_inv _ := rfl
  right_inv := by
    rintro ⟨s,i,j⟩
    change Fin 1 at i j
    simp [Subsingleton.elim i 0, Subsingleton.elim j 0]

def coordinates (p : Weight) (b : Bool) : Matrix World Bit ℂ :=
  (encoder (model p b)).submatrix (Equiv.refl World) (label p b)

def physical (p : Weight) := coordinates p false

theorem flaggedIsometry (p : Weight) : (physical p)ᴴ * physical p = 1 := by
  rw [physical, coordinates, conjTranspose_submatrix, submatrix_mul_equiv,
    encoder_isometry]
  ext i j
  simp [Matrix.one_apply]

end
end QBDMathlib.Ch17.Offset

