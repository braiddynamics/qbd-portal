module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Deriv
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.LinearCombination

@[expose] public section

namespace QBDMathlib.Ch11

noncomputable def entropy (a b : ℝ) : ℝ :=
  -a * Real.log a - 2 * b * Real.log b

private theorem entropy_term {x : ℝ} (hx : 0 < x) :
    x * Real.log ((1/3) / x) ≤ 1/3 - x := by
  have h := mul_le_mul_of_nonneg_left
    (Real.log_le_sub_one_of_pos (div_pos (by norm_num : (0 : ℝ) < 1/3) hx)) hx.le
  calc
    _ ≤ x * ((1/3) / x - 1) := h
    _ = _ := by field_simp

private theorem entropy_term_strict {x : ℝ} (hx : 0 < x) (he : x ≠ 1/3) :
    x * Real.log ((1/3) / x) < 1/3 - x := by
  have hd : (1/3 : ℝ) / x ≠ 1 := by
    intro h
    apply he
    have := (div_eq_iff hx.ne').mp h
    linarith
  calc
    _ < x * ((1/3) / x - 1) := mul_lt_mul_of_pos_left (Real.log_lt_sub_one_of_pos
      (div_pos (by norm_num) hx) hd) hx
    _ = _ := by field_simp

theorem entropy_maximization {a b : ℝ} (ha : 0 < a) (hb : 0 < b)
    (hn : a + 2*b = 1) :
    entropy a b ≤ Real.log 3 ∧
      (entropy a b = Real.log 3 ↔ a = 1/3 ∧ b = 1/3) := by
  have hlog (x : ℝ) (hx : 0 < x) :
      Real.log ((1/3) / x) = -Real.log 3 - Real.log x := by
    rw [Real.log_div (by norm_num) hx.ne', one_div, Real.log_inv]
  have hid : entropy a b - Real.log 3 =
      a * Real.log ((1/3) / a) + 2*b * Real.log ((1/3) / b) := by
    rw [hlog a ha, hlog b hb]
    unfold entropy
    linear_combination Real.log 3 * hn
  have h₁ := entropy_term ha
  have h₂ := entropy_term hb
  constructor
  · linarith
  · constructor
    · intro he
      by_contra h
      have hne : a ≠ 1/3 := fun h' => h ⟨h', by linarith⟩
      linarith [entropy_term_strict ha hne]
    · rintro ⟨rfl, rfl⟩
      norm_num at hid
      linarith

-- Univariate balanced allocation entropy h(α) = -α log α - 2 β log β with β = (1 - α)/2.
noncomputable def hBalanced (a : ℝ) : ℝ :=
  entropy a ((1 - a) / 2)

-- Exact first derivative h'(α) = log((1 - α) / (2α)) on (0, 1).
noncomputable def hBalancedPrime (a : ℝ) : ℝ :=
  Real.log ((1 - a) / (2 * a))

-- Exact second derivative h''(α) = -1/(1 - α) - 1/α on (0, 1).
noncomputable def hBalancedDoublePrime (a : ℝ) : ℝ :=
  -1 / (1 - a) - 1 / a

/-- On `(0, 1)`, `hBalanced` has derivative `hBalancedPrime a = log((1 - a) / (2a))`. -/
theorem hasDerivAt_hBalanced {a : ℝ} (ha0 : 0 < a) (ha1 : a < 1) :
    HasDerivAt hBalanced (hBalancedPrime a) a := by
  have h1a : 0 < 1 - a := by linarith
  have hb : 0 < (1 - a) / 2 := by linarith
  have h_id : HasDerivAt (fun x : ℝ ↦ x) 1 a := hasDerivAt_id a
  have h_sub : HasDerivAt (fun x : ℝ ↦ 1 - x) (-1) a := by
    simpa using (hasDerivAt_id a).const_sub (1 : ℝ)
  have h_beta : HasDerivAt (fun x : ℝ ↦ (1 - x) / 2) (-1 / 2) a := h_sub.div_const 2
  have h_log_a : HasDerivAt Real.log a⁻¹ a := Real.hasDerivAt_log ha0.ne'
  have h_log_b : HasDerivAt (fun x : ℝ ↦ Real.log ((1 - x) / 2))
      ((-1 / 2) / ((1 - a) / 2)) a :=
    h_beta.log hb.ne'
  have h_term1 : HasDerivAt (fun x : ℝ ↦ -x * Real.log x)
      ((-1) * Real.log a + (-a) * a⁻¹) a := h_id.neg.mul h_log_a
  have h_term2 : HasDerivAt (fun x : ℝ ↦ 2 * ((1 - x) / 2) * Real.log ((1 - x) / 2))
      ((2 * (-1 / 2)) * Real.log ((1 - a) / 2) +
        (2 * ((1 - a) / 2)) * ((-1 / 2) / ((1 - a) / 2))) a :=
    (h_beta.const_mul 2).mul h_log_b
  have h_raw : HasDerivAt (fun x : ℝ ↦ -x * Real.log x -
        2 * ((1 - x) / 2) * Real.log ((1 - x) / 2))
      ((-1) * Real.log a + (-a) * a⁻¹ -
        ((2 * (-1 / 2)) * Real.log ((1 - a) / 2) +
          (2 * ((1 - a) / 2)) * ((-1 / 2) / ((1 - a) / 2)))) a :=
    h_term1.sub h_term2
  change HasDerivAt (fun x : ℝ ↦ -x * Real.log x -
        2 * ((1 - x) / 2) * Real.log ((1 - x) / 2)) (hBalancedPrime a) a
  convert h_raw using 1
  unfold hBalancedPrime
  rw [show (1 - a) / (2 * a) = ((1 - a) / 2) / a by ring,
    Real.log_div hb.ne' ha0.ne']
  field_simp [ha0.ne', h1a.ne']
  ring

/-- On `(0, 1)`, `hBalancedPrime` has derivative `hBalancedDoublePrime a = -1/(1-a) - 1/a`. -/
theorem hasDerivAt_hBalancedPrime {a : ℝ} (ha0 : 0 < a) (ha1 : a < 1) :
    HasDerivAt hBalancedPrime (hBalancedDoublePrime a) a := by
  have h1a : 0 < 1 - a := by linarith
  have h_num : HasDerivAt (fun x : ℝ ↦ 1 - x) (-1) a := by
    simpa using (hasDerivAt_id a).const_sub (1 : ℝ)
  have h_den : HasDerivAt (fun x : ℝ ↦ 2 * x) 2 a := by
    simpa using (hasDerivAt_id a).const_mul 2
  have h_quot : HasDerivAt (fun x : ℝ ↦ (1 - x) / (2 * x))
      ((-1 * (2 * a) - (1 - a) * 2) / (2 * a) ^ 2) a :=
    h_num.div h_den (by linarith)
  have h_pos : (1 - a) / (2 * a) ≠ 0 := (div_pos h1a (by linarith)).ne'
  have h_raw : HasDerivAt hBalancedPrime
      (((-1 * (2 * a) - (1 - a) * 2) / (2 * a) ^ 2) / ((1 - a) / (2 * a))) a :=
    h_quot.log h_pos
  convert h_raw using 1
  unfold hBalancedDoublePrime
  field_simp [ha0.ne', h1a.ne']

/-- At the balanced critical point `α = 1/3`, `h'(1/3) = 0` and `h''(1/3) = -9/2`. -/
theorem hBalanced_critical_point :
    HasDerivAt hBalanced 0 (1/3) ∧
      HasDerivAt hBalancedPrime (-9/2) (1/3) := by
  have h1 : hBalancedPrime (1/3) = 0 := by
    unfold hBalancedPrime
    norm_num
  have h2 : hBalancedDoublePrime (1/3) = -9/2 := by
    unfold hBalancedDoublePrime
    norm_num
  exact ⟨h1 ▸ hasDerivAt_hBalanced (by norm_num) (by norm_num),
    h2 ▸ hasDerivAt_hBalancedPrime (by norm_num) (by norm_num)⟩

-- Unbalanced allocation entropy for neighborhood degrees d_plus, d_minus > 0.
noncomputable def hUnbalanced (dPlus dMinus a : ℝ) : ℝ :=
  -a * Real.log a - ((1 - a) / 2) * Real.log (((1 - a) / 2) / dPlus) -
    ((1 - a) / 2) * Real.log (((1 - a) / 2) / dMinus)

-- Closed-form maximizer α* = 1 / (1 + 2 √(d_plus · d_minus)).
noncomputable def alphaStar (dPlus dMinus : ℝ) : ℝ :=
  1 / (1 + 2 * Real.sqrt (dPlus * dMinus))

private theorem kl_term {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    x * Real.log (y / x) ≤ y - x := by
  have h := mul_le_mul_of_nonneg_left
    (Real.log_le_sub_one_of_pos (div_pos hy hx)) hx.le
  calc
    _ ≤ x * (y / x - 1) := h
    _ = _ := by field_simp

private theorem kl_term_strict {x y : ℝ} (hx : 0 < x) (hy : 0 < y) (he : x ≠ y) :
    x * Real.log (y / x) < y - x := by
  have hd : y / x ≠ 1 := by
    intro h
    have := (div_eq_iff hx.ne').mp h
    exact he (by linarith)
  calc
    _ < x * (y / x - 1) := mul_lt_mul_of_pos_left
      (Real.log_lt_sub_one_of_pos (div_pos hy hx) hd) hx
    _ = _ := by field_simp

/-- For positive degrees `dPlus, dMinus > 0`, `hUnbalanced dPlus dMinus` on `(0, 1)` attains
its unique global maximum `log (1 + 2 √(dPlus * dMinus))` at `alphaStar dPlus dMinus`. -/
theorem hUnbalanced_maximization {dPlus dMinus a : ℝ}
    (hp : 0 < dPlus) (hm : 0 < dMinus) (ha0 : 0 < a) (ha1 : a < 1) :
    let z := 1 + 2 * Real.sqrt (dPlus * dMinus)
    hUnbalanced dPlus dMinus a ≤ Real.log z ∧
      (hUnbalanced dPlus dMinus a = Real.log z ↔ a = alphaStar dPlus dMinus) := by
  set s := Real.sqrt (dPlus * dMinus)
  set z := 1 + 2 * s
  have hs : 0 < s := Real.sqrt_pos.mpr (mul_pos hp hm)
  have hz : 0 < z := by linarith
  have hb : 0 < (1 - a) / 2 := by linarith
  have haStar : 0 < alphaStar dPlus dMinus := div_pos one_pos hz
  have hbStar : 0 < s / z := div_pos hs hz
  have hlog_prod : Real.log (dPlus * dMinus) = 2 * Real.log s := by
    have hsq : dPlus * dMinus = s ^ 2 := (Real.sq_sqrt (mul_pos hp hm).le).symm
    rw [hsq, Real.log_pow]
    ring
  have hid : hUnbalanced dPlus dMinus a - Real.log z =
      a * Real.log (alphaStar dPlus dMinus / a) +
        2 * ((1 - a) / 2) * Real.log ((s / z) / ((1 - a) / 2)) := by
    unfold hUnbalanced alphaStar
    rw [Real.log_div hb.ne' hp.ne', Real.log_div hb.ne' hm.ne',
      Real.log_div (div_pos one_pos hz).ne' ha0.ne',
      Real.log_div (div_pos hs hz).ne' hb.ne',
      one_div, Real.log_inv, Real.log_div hs.ne' hz.ne']
    have hdm : Real.log dPlus + Real.log dMinus = 2 * Real.log s := by
      rw [← Real.log_mul hp.ne' hm.ne', hlog_prod]
    linear_combination ((1 - a) / 2) * hdm
  have h₁ := kl_term ha0 haStar
  have h₂ := kl_term hb hbStar
  have hsum : alphaStar dPlus dMinus + 2 * (s / z) = 1 := by
    unfold alphaStar
    field_simp [hz.ne']
    ring
  constructor
  · linarith
  · constructor
    · intro he
      by_contra hne
      linarith [kl_term_strict ha0 haStar hne]
    · intro he
      rw [he] at hid ⊢
      have hbeq : (1 - alphaStar dPlus dMinus) / 2 = s / z := by linarith
      rw [hbeq, div_self haStar.ne', div_self hbStar.ne', Real.log_one] at hid
      linarith

/-- Numerical bracket for the sparse unbalanced maximizer (`d+ = 1, d- = 87/1000`):
`0.6289 < alphaStar 1 (87/1000) < 0.6291`. -/
theorem alphaStar_sparse_bracket :
    (6289 : ℝ) / 10000 < alphaStar 1 (87 / 1000) ∧
      alphaStar 1 (87 / 1000) < (6291 : ℝ) / 10000 := by
  unfold alphaStar
  have hs_lo : (3709 : ℝ) / 12582 < Real.sqrt (1 * (87 / 1000)) :=
    Real.lt_sqrt_of_sq_lt (by norm_num)
  have hs_hi : Real.sqrt (1 * (87 / 1000)) < (3711 : ℝ) / 12578 := by
    rw [Real.sqrt_lt' (by norm_num)]
    norm_num
  have hz_pos : 0 < 1 + 2 * Real.sqrt (1 * (87 / 1000)) := by linarith
  constructor
  · rw [lt_div_iff₀ hz_pos]
    linarith
  · rw [div_lt_iff₀ hz_pos]
    linarith

#print axioms hBalanced_critical_point
#print axioms hUnbalanced_maximization
#print axioms alphaStar_sparse_bracket

end QBDMathlib.Ch11
