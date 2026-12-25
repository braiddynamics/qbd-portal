module

public import QBDMathlib.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

noncomputable section

variable {X Y : Type*} [Fintype X] [Fintype Y]

theorem trajectory_entropy_chain_rule (p : FiniteLaw X) (K : X → FiniteLaw Y) :
    shannonEntropy (fun xy : X × Y => p.weight xy.1 * (K xy.1).weight xy.2) =
      shannonEntropy p.weight + ∑ x, p.weight x * shannonEntropy (K x).weight :=
  QBDMathlib.trajectory_entropy_chain_rule p K

theorem trajectory_entropy_monotone (p : FiniteLaw X) (K : X → FiniteLaw Y) :
    shannonEntropy p.weight ≤
      shannonEntropy (fun xy : X × Y => p.weight xy.1 * (K xy.1).weight xy.2) :=
  QBDMathlib.trajectory_entropy_monotone p K

/-- Log-sum inequality with the support condition for finite real KL. -/
theorem finite_log_sum (a b : X → ℝ) (ha : ∀ x, 0 ≤ a x) (hb : ∀ x, 0 ≤ b x)
    (support : ∀ x, 0 < a x → 0 < b x) :
    mass a * Real.log (mass a / mass b) ≤ finiteKL a b :=
  QBDMathlib.finite_log_sum a b ha hb support

theorem finite_kl_data_processing (p q : FiniteLaw X) (K : X → FiniteLaw Y)
    (support : ∀ x, 0 < p.weight x → 0 < q.weight x) :
    finiteKL (rowStep p.weight (fun x => (K x).weight))
      (rowStep q.weight (fun x => (K x).weight)) ≤ finiteKL p.weight q.weight := by
  unfold finiteKL
  calc
    _ ≤ ∑ y, ∑ x, (p.weight x * (K x).weight y) *
        Real.log ((p.weight x * (K x).weight y) / (q.weight x * (K x).weight y)) := by
      apply Finset.sum_le_sum
      intro y _
      apply finite_log_sum (fun x => p.weight x * (K x).weight y)
        (fun x => q.weight x * (K x).weight y)
      · intro x
        exact mul_nonneg (p.nonneg x) ((K x).nonneg y)
      · intro x
        exact mul_nonneg (q.nonneg x) ((K x).nonneg y)
      · intro x positive
        have pk : 0 < p.weight x := pos_of_mul_pos_left positive ((K x).nonneg y)
        have ky : 0 < (K x).weight y := pos_of_mul_pos_right positive (p.nonneg x)
        exact mul_pos (support x pk) ky
    _ = _ := by
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro x _
      calc
        _ = ∑ y, (p.weight x * Real.log (p.weight x / q.weight x)) * (K x).weight y := by
          apply Finset.sum_congr rfl
          intro y _
          by_cases zero : (K x).weight y = 0
          · simp [zero]
          · rw [mul_div_mul_right _ _ zero]
            ring
        _ = _ := by rw [← Finset.mul_sum, (K x).total, mul_one]

-- §4.6.4.2. Uniform binary input distribution p = (1/2, 1/2).
def counterexampleInputP : FiniteLaw Bool :=
  ⟨fun _ => 1 / 2, fun _ => by norm_num, by rw [Fintype.sum_bool]; norm_num⟩

-- §4.6.4.2. Biased binary comparison distribution q = (4/5, 1/5).
def counterexampleInputQ : FiniteLaw Bool :=
  ⟨fun b => if b then 4 / 5 else 1 / 5,
    fun b => by cases b <;> norm_num,
    by rw [Fintype.sum_bool]; norm_num⟩

-- §4.6.4.2. Constant binary Markov kernel with row (9/10, 1/10).
def counterexampleKernel (_ : Bool) : FiniteLaw Bool :=
  ⟨fun b => if b then 9 / 10 else 1 / 10,
    fun b => by cases b <;> norm_num,
    by rw [Fintype.sum_bool]; norm_num⟩

private theorem rowStep_counterexample (law : FiniteLaw Bool) (b : Bool) :
    rowStep law.weight (fun x => (counterexampleKernel x).weight) b =
      (counterexampleKernel true).weight b := by
  unfold rowStep
  calc
    ∑ x, law.weight x * (counterexampleKernel x).weight b
      = (∑ x, law.weight x) * (counterexampleKernel true).weight b := by
        rw [Finset.sum_mul]; rfl
    _ = (counterexampleKernel true).weight b := by rw [law.total, one_mul]

private theorem log_ten_div_nine_pow_pos : 0 < Real.log (10 ^ 10 / 9 ^ 9 : ℝ) :=
  Real.log_pos (by norm_num)

/-- §4.6.4.2. For p = (1/2, 1/2), q = (4/5, 1/5), and constant kernel K = ((9/10, 1/10)),
snapshot entropy strictly decreases while trajectory entropy strictly increases (via the chain
rule) and KL divergence strictly contracts to 0. -/
theorem snapshot_vs_trajectory_counterexample :
    let p := counterexampleInputP
    let q := counterexampleInputQ
    let K := counterexampleKernel
    let pK := rowStep p.weight (fun x => (K x).weight)
    let qK := rowStep q.weight (fun x => (K x).weight)
    let joint : Bool × Bool → ℝ := fun xy => p.weight xy.1 * (K xy.1).weight xy.2
    shannonEntropy pK < shannonEntropy p.weight ∧
    shannonEntropy joint =
      shannonEntropy p.weight + ∑ x, p.weight x * shannonEntropy (K x).weight ∧
    shannonEntropy p.weight < shannonEntropy joint ∧
    finiteKL pK qK = 0 ∧
    0 < finiteKL p.weight q.weight := by
  dsimp only
  have hpK : rowStep counterexampleInputP.weight (fun x => (counterexampleKernel x).weight) =
      (counterexampleKernel true).weight := funext (rowStep_counterexample counterexampleInputP)
  have hqK : rowStep counterexampleInputQ.weight (fun x => (counterexampleKernel x).weight) =
      (counterexampleKernel true).weight := funext (rowStep_counterexample counterexampleInputQ)
  have hchain := trajectory_entropy_chain_rule counterexampleInputP counterexampleKernel
  have hH_kernel : shannonEntropy (counterexampleKernel true).weight =
      Real.log (10 ^ 10 / 9 ^ 9 : ℝ) / 10 := by
    unfold shannonEntropy
    rw [Fintype.sum_bool]
    dsimp [counterexampleKernel]
    rw [Real.log_div (by norm_num) (by norm_num),
      Real.log_div (by norm_num) (by norm_num),
      Real.log_div (by norm_num) (by norm_num),
      Real.log_pow, Real.log_pow, Real.log_one]
    ring
  have hH_p : shannonEntropy counterexampleInputP.weight = Real.log 2 := by
    unfold shannonEntropy
    rw [Fintype.sum_bool]
    dsimp [counterexampleInputP]
    rw [Real.log_div (by norm_num) (by norm_num), Real.log_one]
    ring
  have hcond : (∑ x, counterexampleInputP.weight x *
      shannonEntropy (counterexampleKernel x).weight) =
      shannonEntropy (counterexampleKernel true).weight := by
    rw [Fintype.sum_bool]
    dsimp [counterexampleInputP, counterexampleKernel]
    ring
  refine ⟨?_, hchain, ?_, ?_, ?_⟩
  · rw [hpK, hH_kernel, hH_p]
    have hlog : 0 < Real.log (2 ^ 10 * 9 ^ 9 / 10 ^ 10 : ℝ) :=
      Real.log_pos (by norm_num)
    rw [Real.log_div (by norm_num) (by norm_num),
      Real.log_mul (by norm_num) (by norm_num),
      Real.log_pow, Real.log_pow, Real.log_pow] at hlog
    rw [Real.log_div (by norm_num) (by norm_num), Real.log_pow, Real.log_pow]
    norm_num at hlog ⊢
    linarith
  · rw [hchain, hcond, hH_kernel]
    linarith [log_ten_div_nine_pow_pos]
  · rw [hpK, hqK]
    unfold finiteKL
    rw [Fintype.sum_bool]
    dsimp [counterexampleKernel]
    norm_num
  · unfold finiteKL
    rw [Fintype.sum_bool]
    dsimp [counterexampleInputP, counterexampleInputQ]
    have hlog : 0 < Real.log (25 / 16 : ℝ) := Real.log_pos (by norm_num)
    have hsum :
        (1 / 2 : ℝ) * Real.log ((1 / 2 : ℝ) / (4 / 5 : ℝ)) +
        (1 / 2 : ℝ) * Real.log ((1 / 2 : ℝ) / (1 / 5 : ℝ)) =
        Real.log (25 / 16 : ℝ) / 2 := by
      have heq :
          Real.log ((1 / 2 : ℝ) / (4 / 5 : ℝ)) + Real.log ((1 / 2 : ℝ) / (1 / 5 : ℝ)) =
          Real.log (((1 / 2 : ℝ) / (4 / 5 : ℝ)) * ((1 / 2 : ℝ) / (1 / 5 : ℝ))) :=
        (Real.log_mul (by norm_num) (by norm_num)).symm
      have harg : ((1 / 2 : ℝ) / (4 / 5 : ℝ)) * ((1 / 2 : ℝ) / (1 / 5 : ℝ)) = 25 / 16 := by
        norm_num
      rw [harg] at heq
      linarith
    linarith

end

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.trajectory_entropy_chain_rule
#print axioms QBDMathlib.Ch04.trajectory_entropy_monotone
#print axioms QBDMathlib.Ch04.finite_log_sum
#print axioms QBDMathlib.Ch04.finite_kl_data_processing
#print axioms QBDMathlib.Ch04.snapshot_vs_trajectory_counterexample
