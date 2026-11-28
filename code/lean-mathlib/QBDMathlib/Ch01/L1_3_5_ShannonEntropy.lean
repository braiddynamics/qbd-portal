import QBD.Ch01.L1_3_5_FiniteInformationSubstrate
import QBD.Ch02.L2_2_3_ThermodynamicNullity
import QBDMathlib.Ch04.L4_6_4_ThermodynamicArrow

open QBDMathlib.Ch04

namespace QBDMathlib.Ch01

noncomputable section

variable {X Y : Type*} [Fintype X] [Fintype Y]

/-- Shannon entropy in bits, using the convention that a zero mass contributes zero. -/
def shannonBits (p : X → ℝ) : ℝ := shannonEntropy p / Real.log 2

theorem shannonBits_eq_logb (p : X → ℝ) :
    shannonBits p = ∑ x, -(p x * Real.logb 2 (p x)) := by
  unfold shannonBits shannonEntropy
  rw [Finset.sum_div]
  exact Finset.sum_congr rfl fun i _ => by unfold Real.logb; ring

private theorem log_two_positive : 0 < Real.log (2 : ℝ) := Real.log_pos (by norm_num)

theorem shannon_bits_nonnegative (p : FiniteLaw X) : 0 ≤ shannonBits p.weight := by
  apply div_nonneg _ log_two_positive.le
  apply Finset.sum_nonneg
  intro x _
  have leOne : p.weight x ≤ 1 := by
    rw [← p.total]
    exact Finset.single_le_sum (fun y _ => p.nonneg y) (Finset.mem_univ x)
  exact neg_nonneg.mpr (mul_nonpos_of_nonneg_of_nonpos (p.nonneg x)
    (Real.log_nonpos (p.nonneg x) leOne))

/-- Comparison with a uniform reference on the positive support gives the entropy bound. -/
theorem shannon_bits_support_bound (p : FiniteLaw X) [DecidablePred (fun i => 0 < p.weight i)] :
    shannonBits p.weight ≤ Real.logb 2
      ((Finset.univ.filter (fun i => 0 < p.weight i)).card : ℝ) := by
  let S := Finset.univ.filter (fun i => 0 < p.weight i)
  let q : X → ℝ := fun i => if 0 < p.weight i then 1 else 0
  have qmass : mass q = (S.card : ℝ) := by
    unfold mass q S
    rw [← Finset.sum_filter]
    simp
  have cardPos : (0 : ℝ) < S.card := by
    by_contra! no
    have empty : S = ∅ := Finset.card_eq_zero.mp (by exact_mod_cast le_antisymm no (Nat.cast_nonneg _))
    have allZero : ∀ i, p.weight i = 0 := by
      intro i
      apply le_antisymm _ (p.nonneg i)
      by_contra! h
      have mem : i ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_univ i, h⟩
      simp [empty] at mem
    simpa [allZero] using p.total
  have reference : finiteKL p.weight q = -shannonEntropy p.weight := by
    unfold finiteKL shannonEntropy
    rw [← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro i _
    by_cases pos : 0 < p.weight i
    · simp [q, pos]
    · have zero := le_antisymm (le_of_not_gt pos) (p.nonneg i)
      simp [zero]
  have gibbs := finite_log_sum p.weight q p.nonneg
    (fun i => by dsimp [q]; split <;> norm_num)
    (fun i hi => by simp [q, hi])
  rw [show mass p.weight = 1 from p.total, qmass, reference, one_mul, one_div, Real.log_inv] at gibbs
  exact div_le_div_of_nonneg_right (by linarith) log_two_positive.le

theorem shannon_bits_bijection (e : X ≃ Y) (p : Y → ℝ) :
    shannonBits (p ∘ e) = shannonBits p := by
  unfold shannonBits shannonEntropy
  congr 1
  exact Equiv.sum_comp e (fun y => -(p y * Real.log (p y)))

/-- A self-loop gives a bijection on the selected simple paths and leaves every
transported path distribution's entropy unchanged. -/
theorem self_loop_shannon_entropy {V : Type*} (E : QBD.Edge V → Prop) (x a b : V)
    (select : List (QBD.Edge V) → Prop)
    (catalog : Finset (List (QBD.Edge V)))
    [DecidablePred (fun path => select path ∧ QBD.IsSimple a path ∧ QBD.DirectedEdgePath E a b path)]
    [DecidablePred (fun path => select path ∧ QBD.IsSimple a path ∧
      QBD.DirectedEdgePath (fun e => E e ∨ e = (x, x)) a b path)]
    (weights : List (QBD.Edge V) → ℝ) :
    (∑ path ∈ catalog.filter (fun path => select path ∧ QBD.IsSimple a path ∧
      QBD.DirectedEdgePath (fun e => E e ∨ e = (x, x)) a b path),
        -(weights path * Real.logb 2 (weights path))) =
    (∑ path ∈ catalog.filter (fun path => select path ∧ QBD.IsSimple a path ∧
      QBD.DirectedEdgePath E a b path), -(weights path * Real.logb 2 (weights path))) := by
  congr 1
  ext path
  simp only [Finset.mem_filter]
  constructor
  · rintro ⟨listed, selected, simple, directed⟩
    exact ⟨listed, selected, simple,
      (QBD.Ch02.self_loop_simple_path_equivalence E x a b path simple).mp directed⟩
  · rintro ⟨listed, selected, simple, directed⟩
    exact ⟨listed, selected, simple,
      (QBD.Ch02.self_loop_simple_path_equivalence E x a b path simple).mpr directed⟩

def marginalLeft (p : FiniteLaw (X × Y)) : FiniteLaw X :=
  ⟨fun x => ∑ y, p.weight (x, y), fun x => Finset.sum_nonneg fun y _ => p.nonneg (x, y),
    (Fintype.sum_prod_type p.weight).symm.trans p.total⟩

def marginalRight (p : FiniteLaw (X × Y)) : FiniteLaw Y :=
  ⟨fun y => ∑ x, p.weight (x, y), fun y => Finset.sum_nonneg fun x _ => p.nonneg (x, y),
    Finset.sum_comm.trans (marginalLeft p).total⟩

/-- Conditional entropy on a zero-mass fiber contributes zero. -/
def conditionalShannonBits (p : FiniteLaw (X × Y)) : ℝ :=
  ∑ x, (marginalLeft p).weight x *
    shannonBits (fun y => p.weight (x, y) / (marginalLeft p).weight x)

private theorem marginal_left_comparison (p : FiniteLaw (X × Y)) (x : X) (y : Y) :
    p.weight (x, y) ≤ (marginalLeft p).weight x :=
  Finset.single_le_sum (fun z _ => p.nonneg (x, z)) (Finset.mem_univ y)

private theorem marginal_right_comparison (p : FiniteLaw (X × Y)) (x : X) (y : Y) :
    p.weight (x, y) ≤ (marginalRight p).weight y :=
  Finset.single_le_sum (fun z _ => p.nonneg (z, y)) (Finset.mem_univ x)

theorem shannon_bits_chain_rule (p : FiniteLaw (X × Y)) :
    shannonBits p.weight = shannonBits (marginalLeft p).weight + conditionalShannonBits p := by
  classical
  let a := marginalLeft p
  have someY : Nonempty Y := by
    by_contra! empty
    have := p.total
    rw [Fintype.sum_prod_type] at this
    simp at this
  letI : Nonempty Y := someY
  let K (x : X) : FiniteLaw Y :=
    if hx : a.weight x = 0 then
      ⟨fun _ => (Fintype.card Y : ℝ)⁻¹, fun _ => by positivity,
        by simp [Fintype.card_ne_zero]⟩
    else ⟨fun y => p.weight (x, y) / a.weight x, fun y => div_nonneg (p.nonneg _) (a.nonneg _),
      by rw [← Finset.sum_div]; exact div_self hx⟩
  have joint : (fun xy : X × Y => a.weight xy.1 * (K xy.1).weight xy.2) = p.weight := by
    funext ⟨x,y⟩
    by_cases zero : a.weight x = 0
    · have px := marginal_left_comparison p x y
      change p.weight (x,y) ≤ a.weight x at px
      have alsoZero := le_antisymm (px.trans_eq zero) (p.nonneg _)
      simp [zero, alsoZero]
    · simp only [K, dif_neg zero]
      rw [mul_div_left_comm, div_self zero, mul_one]
  have chain := trajectory_entropy_chain_rule a K
  rw [joint] at chain
  unfold shannonBits conditionalShannonBits
  rw [chain, add_div, Finset.sum_div]
  congr 1
  apply Finset.sum_congr rfl
  intro x _
  change a.weight x * shannonEntropy (K x).weight / Real.log 2 =
    a.weight x * shannonBits (fun y => p.weight (x, y) / a.weight x)
  by_cases zero : a.weight x = 0
  · simp [zero]
  · simp [K, zero, shannonBits, mul_div_assoc]

theorem shannon_bits_subadditive (p : FiniteLaw (X × Y)) :
    shannonBits p.weight ≤ shannonBits (marginalLeft p).weight + shannonBits (marginalRight p).weight := by
  let a := marginalLeft p
  let b := marginalRight p
  let q := fun xy : X × Y => a.weight xy.1 * b.weight xy.2
  have massQ : mass q = 1 := by
    unfold mass q
    rw [Fintype.sum_prod_type]
    simp_rw [← Finset.mul_sum, b.total, mul_one, a.total]
  have q₀ (xy : X × Y) : 0 ≤ q xy := mul_nonneg (a.nonneg _) (b.nonneg _)
  have support (xy : X × Y) (pos : 0 < p.weight xy) :
      0 < a.weight xy.1 ∧ 0 < b.weight xy.2 := by
    rcases xy with ⟨x,y⟩
    exact ⟨pos.trans_le (marginal_left_comparison p x y),
      pos.trans_le (marginal_right_comparison p x y)⟩
  have kl := finite_log_sum p.weight q p.nonneg q₀ fun xy h =>
    mul_pos (support xy h).1 (support xy h).2
  rw [show mass p.weight = 1 from p.total, massQ, div_one, Real.log_one, mul_zero] at kl
  have split (xy : X × Y) :
      p.weight xy * Real.log (p.weight xy / q xy) =
      p.weight xy * Real.log (p.weight xy) -
        (p.weight xy * Real.log (a.weight xy.1) + p.weight xy * Real.log (b.weight xy.2)) := by
    rcases (p.nonneg xy).eq_or_lt with zero | pos
    · simp [← zero]
    · have h := support xy pos
      rw [Real.log_div pos.ne' (mul_pos h.1 h.2).ne', Real.log_mul h.1.ne' h.2.ne']
      ring
  have left : (∑ xy : X × Y, p.weight xy * Real.log (a.weight xy.1)) =
      ∑ x, a.weight x * Real.log (a.weight x) := by
    rw [Fintype.sum_prod_type]
    simp_rw [← Finset.sum_mul]
    rfl
  have right : (∑ xy : X × Y, p.weight xy * Real.log (b.weight xy.2)) =
      ∑ y, b.weight y * Real.log (b.weight y) := by
    rw [Fintype.sum_prod_type, Finset.sum_comm]
    simp_rw [← Finset.sum_mul]
    rfl
  simp_rw [finiteKL, split, Finset.sum_sub_distrib, Finset.sum_add_distrib, left, right] at kl
  unfold shannonBits shannonEntropy
  rw [← add_div]
  apply div_le_div_of_nonneg_right _ log_two_positive.le
  simp_rw [Finset.sum_neg_distrib] at *
  exact (by linarith : -(∑ x, p.weight x * Real.log (p.weight x)) ≤
    -(∑ x, a.weight x * Real.log (a.weight x)) + -(∑ x, b.weight x * Real.log (b.weight x)))

end

end QBDMathlib.Ch01

#print axioms QBDMathlib.Ch01.shannon_bits_nonnegative
#print axioms QBDMathlib.Ch01.shannon_bits_support_bound
#print axioms QBDMathlib.Ch01.self_loop_shannon_entropy
#print axioms QBDMathlib.Ch01.shannon_bits_chain_rule
#print axioms QBDMathlib.Ch01.shannon_bits_subadditive
