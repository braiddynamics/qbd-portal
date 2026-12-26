module

public import QBD.Ch01.L1_3_5_FiniteInformationSubstrate
public import QBDMathlib.Core.Entropy
public import Mathlib.Algebra.BigOperators.Field

@[expose] public section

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
  let : Nonempty Y := someY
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
    · simp only [K, dite_eq_right zero]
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

theorem conditional_shannon_bits_nonnegative (p : FiniteLaw (X × Y)) :
    0 ≤ conditionalShannonBits p := by
  classical
  unfold conditionalShannonBits
  apply Finset.sum_nonneg
  intro x _
  by_cases zero : (marginalLeft p).weight x = 0
  · simp [zero]
  · have pos : 0 < (marginalLeft p).weight x :=
      lt_of_le_of_ne ((marginalLeft p).nonneg x) (Ne.symm zero)
    let fiber : FiniteLaw Y :=
      ⟨fun y => p.weight (x, y) / (marginalLeft p).weight x,
        fun y => div_nonneg (p.nonneg _) pos.le,
        by rw [← Finset.sum_div]; exact div_self zero⟩
    exact mul_nonneg pos.le (shannon_bits_nonnegative fiber)

/-- Pushforward of a finite probability law along a deterministic function. -/
def pushforwardLaw [DecidableEq Y] (p : FiniteLaw X) (f : X → Y) : FiniteLaw Y where
  weight y := ∑ x ∈ Finset.univ.filter (fun x => f x = y), p.weight x
  nonneg y := Finset.sum_nonneg fun x _ => p.nonneg x
  total := by
    rw [Finset.sum_fiberwise_of_maps_to (fun x _ => Finset.mem_univ (f x))]
    exact p.total

/-- Deterministic projection cannot increase Shannon entropy: `H_S(f(X)) ≤ H_S(X)`. -/
theorem shannon_bits_pushforward_le [DecidableEq Y] (p : FiniteLaw X) (f : X → Y) :
    shannonBits (pushforwardLaw p f).weight ≤ shannonBits p.weight := by
  classical
  let joint : FiniteLaw (X × Y) :=
    ⟨fun xy => if f xy.1 = xy.2 then p.weight xy.1 else 0,
      fun xy => by split <;> [exact p.nonneg _; exact le_rfl],
      by
        rw [Fintype.sum_prod_type]
        simp [p.total]⟩
  have leftEq : (marginalLeft joint).weight = p.weight := by
    funext x
    change (∑ y : Y, if f x = y then p.weight x else 0) = p.weight x
    simp
  have condZero : conditionalShannonBits joint = 0 := by
    unfold conditionalShannonBits
    apply Finset.sum_eq_zero
    intro x _
    rw [leftEq]
    by_cases zero : p.weight x = 0
    · simp [zero]
    · have inner : shannonBits (fun y => joint.weight (x, y) / p.weight x) = 0 := by
        unfold shannonBits shannonEntropy
        apply div_eq_zero_iff.mpr
        left
        apply Finset.sum_eq_zero
        intro y _
        by_cases hy : f x = y
        · simp [joint, hy, div_self zero]
        · simp [joint, hy]
      rw [inner, mul_zero]
  have jointEq : shannonBits joint.weight = shannonBits p.weight := by
    rw [shannon_bits_chain_rule joint, leftEq, condZero, add_zero]
  let swapped : FiniteLaw (Y × X) :=
    ⟨joint.weight ∘ Equiv.prodComm Y X,
      fun yx => joint.nonneg _,
      (Equiv.sum_comp (Equiv.prodComm Y X) joint.weight).trans joint.total⟩
  have swapLeft : (marginalLeft swapped).weight = (pushforwardLaw p f).weight := by
    funext y
    change (∑ x : X, if f x = y then p.weight x else 0) =
      ∑ x ∈ Finset.univ.filter (fun x => f x = y), p.weight x
    rw [Finset.sum_filter]
  have swapEq : shannonBits swapped.weight = shannonBits p.weight := by
    rw [← jointEq]
    exact shannon_bits_bijection (Equiv.prodComm Y X) joint.weight
  have chain := shannon_bits_chain_rule swapped
  rw [swapEq, swapLeft] at chain
  linarith [conditional_shannon_bits_nonnegative swapped]

/-- Split a `(T + 1)`-step history into its `T`-step prefix and final step. -/
def splitLastEquiv (Step : Type*) (T : ℕ) : (Fin (T + 1) → Step) ≃ (Fin T → Step) × Step where
  toFun h := (Fin.init h, h (Fin.last T))
  invFun p := Fin.snoc p.1 p.2
  left_inv h := Fin.snoc_init_self h
  right_inv p := by
    rcases p with ⟨h, x⟩
    simp [Fin.init_snoc, Fin.snoc_last]

/-- Joint law of a `T`-step stochastic choice sequence generated by history-dependent kernels. -/
def trajectoryLaw {Step : Type*} [Fintype Step]
    (kernel : (t : ℕ) → (Fin t → Step) → FiniteLaw Step) :
    (T : ℕ) → FiniteLaw (Fin T → Step)
  | 0 =>
    ⟨fun _ => 1, fun _ => by norm_num, by simp [Finset.sum_const]⟩
  | T + 1 =>
    let prev := trajectoryLaw kernel T
    let pairWeight : (Fin T → Step) × Step → ℝ :=
      fun p => prev.weight p.1 * (kernel T p.1).weight p.2
    { weight := fun h => pairWeight (splitLastEquiv Step T h)
      nonneg := fun h => mul_nonneg (prev.nonneg _) ((kernel T _).nonneg _)
      total := by
        rw [Equiv.sum_comp (splitLastEquiv Step T) pairWeight, Fintype.sum_prod_type]
        simp_rw [pairWeight, ← Finset.mul_sum, (kernel T _).total, mul_one]
        exact prev.total }

/-- One-step chain rule for a kernel-generated stochastic trajectory. -/
theorem shannon_bits_trajectory_step {Step : Type*} [Fintype Step]
    (kernel : (t : ℕ) → (Fin t → Step) → FiniteLaw Step) (T : ℕ) :
    shannonBits (trajectoryLaw kernel (T + 1)).weight =
      shannonBits (trajectoryLaw kernel T).weight +
        ∑ hist, (trajectoryLaw kernel T).weight hist * shannonBits (kernel T hist).weight := by
  let prev := trajectoryLaw kernel T
  let pairWeight : (Fin T → Step) × Step → ℝ :=
    fun p => prev.weight p.1 * (kernel T p.1).weight p.2
  have bij : shannonBits (trajectoryLaw kernel (T + 1)).weight = shannonBits pairWeight :=
    shannon_bits_bijection (splitLastEquiv Step T) pairWeight
  rw [bij]
  unfold shannonBits
  rw [trajectory_entropy_chain_rule prev (kernel T), add_div, Finset.sum_div]
  congr 1
  apply Finset.sum_congr rfl
  intro hist _
  rw [mul_div_assoc]

/-- Multi-step `T`-horizon chain rule bounding total choice entropy by per-tick bounds. -/
theorem shannon_bits_horizon_bound {Step : Type*} [Fintype Step]
    (kernel : (t : ℕ) → (Fin t → Step) → FiniteLaw Step) (B : ℕ → ℝ) (T : ℕ)
    (stepBound : ∀ t, t < T → ∀ hist, shannonBits (kernel t hist).weight ≤ B t) :
    shannonBits (trajectoryLaw kernel T).weight ≤ ∑ t ∈ Finset.range T, B t := by
  induction T with
  | zero =>
    unfold shannonBits shannonEntropy trajectoryLaw
    simp
  | succ T ih =>
    rw [shannon_bits_trajectory_step, Finset.sum_range_succ]
    have prevBound := ih (fun t ht => stepBound t (Nat.lt_succ_of_lt ht))
    have stepSum :
        ∑ hist, (trajectoryLaw kernel T).weight hist * shannonBits (kernel T hist).weight ≤
          B T := by
      calc
        _ ≤ ∑ hist, (trajectoryLaw kernel T).weight hist * B T :=
          Finset.sum_le_sum fun hist _ =>
            mul_le_mul_of_nonneg_left (stepBound T (Nat.lt_succ_self T) hist)
              ((trajectoryLaw kernel T).nonneg hist)
        _ = (∑ hist, (trajectoryLaw kernel T).weight hist) * B T := (Finset.sum_mul ..).symm
        _ = B T := by rw [(trajectoryLaw kernel T).total, one_mul]
    linarith

/-- Quadratic horizon entropy bound for both choice sequences and deterministic graph trajectories. -/
theorem shannon_bits_quadratic_trajectory_bound {Step Traj : Type*}
    [Fintype Step] [Fintype Traj] [DecidableEq Traj]
    (kernel : (t : ℕ) → (Fin t → Step) → FiniteLaw Step)
    (proj : (Fin T → Step) → Traj) (Δ a b : ℕ)
    (stepBound : ∀ t, t < T → ∀ hist,
      shannonBits (kernel t hist).weight ≤ 3 * (Δ : ℝ) ^ 2 * ((a : ℝ) + (b : ℝ) * t)) :
    shannonBits (trajectoryLaw kernel T).weight ≤
        3 * (Δ : ℝ) ^ 2 * ((a : ℝ) * T + (b : ℝ) * T * ((T : ℝ) - 1) / 2) ∧
      shannonBits (pushforwardLaw (trajectoryLaw kernel T) proj).weight ≤
        3 * (Δ : ℝ) ^ 2 * ((a : ℝ) * T + (b : ℝ) * T * ((T : ℝ) - 1) / 2) := by
  have arithSum : ∀ n : ℕ,
      (∑ t ∈ Finset.range n, (3 * (Δ : ℝ) ^ 2 * ((a : ℝ) + (b : ℝ) * t))) =
        3 * (Δ : ℝ) ^ 2 * ((a : ℝ) * n + (b : ℝ) * n * ((n : ℝ) - 1) / 2) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Finset.sum_range_succ, ih]
      push_cast
      ring
  have choiceBound :
      shannonBits (trajectoryLaw kernel T).weight ≤
        3 * (Δ : ℝ) ^ 2 * ((a : ℝ) * T + (b : ℝ) * T * ((T : ℝ) - 1) / 2) :=
    (shannon_bits_horizon_bound kernel
      (fun t => 3 * (Δ : ℝ) ^ 2 * ((a : ℝ) + (b : ℝ) * t)) T stepBound).trans_eq (arithSum T)
  exact ⟨choiceBound, (shannon_bits_pushforward_le (trajectoryLaw kernel T) proj).trans choiceBound⟩

/-- Unified Core-to-Mathlib quadratic entropy bound connecting concrete graph trial counts
    directly to real-valued Shannon entropy for choice sequences and projected trajectories. -/
theorem shannon_bits_substrate_trajectory_bound {Step Traj : Type*}
    [Fintype Step] [Fintype Traj] [DecidableEq Traj]
    (N : ℕ → ℕ) (graphAt : (t : ℕ) → (Fin t → Step) → QBD.FinDiGraph (N t))
    (kernel : (t : ℕ) → (Fin t → Step) → FiniteLaw Step)
    (proj : (Fin T → Step) → Traj) (Δ a b : ℕ)
    (degreeBound : ∀ t, t < T → ∀ hist w,
      QBD.d_in (graphAt t hist) w ≤ Δ ∧ QBD.d_out (graphAt t hist) w ≤ Δ)
    (growth : ∀ t, t < T → N t ≤ a + b * t)
    (supportCard : ∀ t, t < T → ∀ hist,
      (Finset.univ.filter (fun s => 0 < (kernel t hist).weight s)).card ≤
        2 ^ (QBD.Ch01.candidateChordCount (graphAt t hist) +
          2 * QBD.Ch01.directedTriangleCount (graphAt t hist))) :
    shannonBits (trajectoryLaw kernel T).weight ≤
        3 * (Δ : ℝ) ^ 2 * ((a : ℝ) * T + (b : ℝ) * T * ((T : ℝ) - 1) / 2) ∧
      shannonBits (pushforwardLaw (trajectoryLaw kernel T) proj).weight ≤
        3 * (Δ : ℝ) ^ 2 * ((a : ℝ) * T + (b : ℝ) * T * ((T : ℝ) - 1) / 2) := by
  classical
  refine shannon_bits_quadratic_trajectory_bound kernel proj Δ a b fun t ht hist => ?_
  let G := graphAt t hist
  let exp := QBD.Ch01.candidateChordCount G + 2 * QBD.Ch01.directedTriangleCount G
  have coreExp : exp ≤ 3 * Δ ^ 2 * (a + b * t) :=
    Nat.le_trans (QBD.Ch01.graph_trial_exponent_bound G Δ (degreeBound t ht hist))
      (Nat.mul_le_mul_left _ (growth t ht))
  have cardPos :
      (0 : ℝ) < ((Finset.univ.filter (fun s => 0 < (kernel t hist).weight s)).card : ℝ) := by
    by_contra! no
    have empty : Finset.univ.filter (fun s => 0 < (kernel t hist).weight s) = ∅ :=
      Finset.card_eq_zero.mp (by exact_mod_cast le_antisymm no (Nat.cast_nonneg _))
    have allZero : ∀ s, (kernel t hist).weight s = 0 := by
      intro s
      apply le_antisymm _ ((kernel t hist).nonneg s)
      by_contra! h
      have mem : s ∈ Finset.univ.filter (fun s => 0 < (kernel t hist).weight s) :=
        Finset.mem_filter.mpr ⟨Finset.mem_univ s, h⟩
      simp [empty] at mem
    simpa [allZero] using (kernel t hist).total
  have logBound :
      Real.logb 2 ((Finset.univ.filter (fun s => 0 < (kernel t hist).weight s)).card : ℝ) ≤
        (exp : ℝ) := by
    have hcard :
        ((Finset.univ.filter (fun s => 0 < (kernel t hist).weight s)).card : ℝ) ≤
          (2 : ℝ) ^ exp := by
      exact_mod_cast supportCard t ht hist
    calc
      Real.logb 2 _ ≤ Real.logb 2 ((2 : ℝ) ^ exp) :=
        Real.logb_le_logb_of_le (by norm_num) cardPos hcard
      _ = (exp : ℝ) := by rw [Real.logb_pow, Real.logb_self_eq_one (by norm_num), mul_one]
  have realExp : (exp : ℝ) ≤ 3 * (Δ : ℝ) ^ 2 * ((a : ℝ) + (b : ℝ) * t) := by
    exact_mod_cast coreExp
  exact (shannon_bits_support_bound (kernel t hist)).trans (logBound.trans realExp)

end

end QBDMathlib.Ch01

#print axioms QBDMathlib.Ch01.shannon_bits_nonnegative
#print axioms QBDMathlib.Ch01.shannon_bits_support_bound
#print axioms QBDMathlib.Ch01.shannon_bits_chain_rule
#print axioms QBDMathlib.Ch01.shannon_bits_subadditive
#print axioms QBDMathlib.Ch01.shannon_bits_pushforward_le
#print axioms QBDMathlib.Ch01.shannon_bits_horizon_bound
#print axioms QBDMathlib.Ch01.shannon_bits_quadratic_trajectory_bound
#print axioms QBDMathlib.Ch01.shannon_bits_substrate_trajectory_bound
