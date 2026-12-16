module

public import QBDMathlib.Ch17.OffsetWitnessDefs

@[expose] public section

namespace QBDMathlib.Ch17.Offset
open Matrix QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped ComplexOrder
noncomputable section

theorem pick (a : Half) (f : Half → ℂ) :
    ∑ x, δ x a * f x = f a := by simp [δ, ite_mul]

theorem starDelta (x y : Half) : star (δ x y) = δ x y := by simp [δ]


theorem dotPair (a b : Half) (z : ℂ) (f : Half → ℂ) :
    (∑ x, star (r * (δ x a + z * δ x b)) * f x) =
      r * (f a + star z * f b) := by
  simp only [star_mul, star_add, starDelta, star_r, mul_comm _ r, mul_comm _ (star z),
    mul_assoc, add_mul, ← Finset.mul_sum, Finset.sum_add_distrib, pick]

theorem dotBell (d : Bool) (i : Slots false false) (f : Half → ℂ) :
    (∑ x, star (mode d false false x i) * f x) =
      r * (f (pt i (false,false)) + f (pt i (true,true))) := by
  simpa only [star_one, one_mul, mode] using
    dotPair (pt i (false,false)) (pt i (true,true)) 1 f

theorem paritySupports (d : Bool) :
    (mode d false false)ᴴ * mode d false true = 0 := by
  ext i j
  simp only [Matrix.mul_apply, conjTranspose_apply]
  rw [dotBell]
  cases h : (j.1 ^^ d) <;> simp [mode, δ, pt, h] <;> grind

theorem compIso (d s : Bool) :
    (mode d false s)ᴴ * mode d false s = 1 := by
  ext i j
  simp only [Matrix.mul_apply, Matrix.one_apply, conjTranspose_apply]
  cases s
  · rw [dotBell]
    by_cases h : i = j <;> simp [mode, δ, pt, h, mul_add, rr] <;> split_ifs <;> grind
  · simp only [mode, starDelta]
    rw [pick]
    obtain ⟨a,b,c⟩ := i
    obtain ⟨x,y,z⟩ := j
    cases d <;> simp [δ, and_assoc, and_left_comm] <;> split_ifs <;> grind

end
end QBDMathlib.Ch17.Offset

