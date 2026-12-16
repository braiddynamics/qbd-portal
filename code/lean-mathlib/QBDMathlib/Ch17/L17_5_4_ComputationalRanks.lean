module

public import QBDMathlib.Ch17.L17_5_3_ParitySupports

@[expose] public section

namespace QBDMathlib.Ch17.Offset
open Matrix QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped ComplexOrder
noncomputable section

def rankN (b s : Bool) := Fintype.card (Slots b s)

theorem slotCount (b s : Bool) :
    rankN b s = if b then 4 else if s then 8 else 2 := by
  cases b <;> cases s <;> simp [rankN, Slots, Leg, Bit, Fintype.card_prod]

def term (b s : Bool) (q : Quad) (k : Slots b s) :=
  mode false b s q.1 k * mode true b s q.2 k

def flat (b s : Bool) : ℂ := Real.sqrt (1 / (rankN b s : ℝ))

theorem flatValue (b s : Bool) :
    flat b s = if b then 1/2 else if s then r/2 else r := by
  cases b <;> cases s <;> norm_num [flat, slotCount, r, Real.sqrt_div]
  field_simp
  ring_nf
  have e : Real.sqrt 8 = Real.sqrt 2 * 2 := by
    rw [show (8:ℝ) = 2 * 2^2 by norm_num, Real.sqrt_mul (by norm_num),
      Real.sqrt_sq (by norm_num)]
  simp [e]

theorem bellEntry (x y a b t : Bit) :
    mode false false false ((x,a),(y,b)) t =
      if x = t ∧ y = t ∧ a = b then r else 0 := by
  cases a <;> cases b <;> simp [mode, δ, pt, mul_ite]

theorem collapse (b s : Bool) (i : Slots b s) (f : Slots b s → ℂ)
    (h : ∀ j, j ≠ i → f j = 0) : ∑ k, f k = f i :=
  Finset.sum_eq_single_of_mem i (Finset.mem_univ _) (fun j _ => h j)

theorem computationalRanks (s : Bool) (q : Quad) :
    raw q s = ∑ k, flat false s * term false s q k := by
  obtain ⟨⟨⟨x,a⟩,⟨y,b⟩⟩,⟨⟨z,c⟩,⟨w,d⟩⟩⟩ := q
  cases s
  · rw [collapse false false x]
    · simp only [term, show mode true false false = mode false false false from rfl,
        bellEntry, flatValue, raw]
      simp only [Bool.false_eq_true, ↓reduceIte, Bool.xor_false]
      split_ifs <;> first | grind | rw [rr]; ring
    · intro j h
      change Bit at j
      simp [term, mode, δ, pt]
      grind
  · rw [collapse false true (x,a,b)]
    · simp [raw, term, mode, δ, flatValue, mul_ite]
      split_ifs <;> grind
    · rintro ⟨t,l,m⟩ h
      simp [term, mode, δ, mul_ite]
      grind

end
end QBDMathlib.Ch17.Offset

