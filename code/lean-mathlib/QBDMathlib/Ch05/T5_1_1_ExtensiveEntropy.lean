module

public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
public import QBDMathlib.Ch05.L5_1_2_SpatialClusterDecomposition
public import QBDMathlib.Ch05.L5_1_3_CorrelationDecay
public import QBDMathlib.Ch05.L5_1_4_GaussianMutualInformation

@[expose] public section

open QBDMathlib.Ch04 Filter
open scoped Topology BigOperators

namespace QBDMathlib.Ch05

theorem uniform_entropy {X : Type*} [Fintype X] [Nonempty X] :
    shannonEntropy (fun _ : X => (Fintype.card X : ℝ)⁻¹) = Real.log (Fintype.card X) := by
  have hn : (Fintype.card X : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  simp only [shannonEntropy, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, Real.log_inv]
  field_simp

/-- Marginal mass under projection to a single block. -/
noncomputable def blockMarginal {I : Type*} {Block : I → Type*}
    [∀ i, Fintype (Block i)] [Fintype (∀ i, Block i)]
    (joint : (∀ i, Block i) → ℝ) (i : I) (value : Block i) : ℝ := by
  classical
  exact ∑ tuple, if tuple i = value then joint tuple else 0

theorem block_entropy_identity {I : Type*} [Fintype I] {Block : I → Type*}
    [∀ i, Fintype (Block i)] [Fintype (∀ i, Block i)]
    (joint : FiniteLaw (∀ i, Block i)) :
    shannonEntropy joint.weight =
      (∑ i, shannonEntropy (blockMarginal joint.weight i)) -
        finiteKL joint.weight (fun tuple => ∏ i, blockMarginal joint.weight i (tuple i)) := by
  classical
  let p := joint.weight
  let m := blockMarginal p
  change shannonEntropy p = (∑ i, shannonEntropy (m i)) -
    finiteKL p (fun tuple => ∏ i, m i (tuple i))
  have pos (tuple : ∀ i, Block i) (h : 0 < p tuple) (i : I) : 0 < m i (tuple i) := by
    apply h.trans_le
    have hsum := Finset.single_le_sum
      (s := (Finset.univ : Finset (∀ i, Block i)))
      (f := fun t => if t i = tuple i then p t else 0)
      (fun t _ => by split <;> first | exact joint.nonneg t | exact le_rfl)
      (Finset.mem_univ tuple)
    simpa [m, blockMarginal] using hsum
  have point (tuple : ∀ i, Block i) :
      p tuple * Real.log (p tuple / ∏ i, m i (tuple i)) =
        p tuple * Real.log (p tuple) -
          ∑ i, p tuple * Real.log (m i (tuple i)) := by
    rcases (joint.nonneg tuple).eq_or_lt with zero | positive
    · simp [show p tuple = 0 from zero.symm]
    have nz : ∀ i, m i (tuple i) ≠ 0 := fun i => (pos tuple positive i).ne'
    rw [Real.log_div positive.ne' (Finset.prod_ne_zero_iff.mpr fun i _ => nz i),
      Real.log_prod (fun i _ => nz i), ← Finset.mul_sum, mul_sub]
  have projection (i : I) :
      (∑ tuple, p tuple * Real.log (m i (tuple i))) =
        ∑ value, m i value * Real.log (m i value) := by
    conv_rhs =>
      enter [2, value]
      rw [show m i value = ∑ tuple, if tuple i = value then p tuple else 0 from rfl, Finset.sum_mul]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro tuple _
    rw [Finset.sum_eq_single (tuple i)]
    · simp [m, blockMarginal]
    · intro value _ unequal
      simp [Ne.symm unequal]
    · simp
  simp only [finiteKL, shannonEntropy, point, Finset.sum_neg_distrib, Finset.sum_sub_distrib]
  rw [Finset.sum_comm (f := fun tuple i => p tuple * Real.log (m i (tuple i)))]
  simp_rw [projection]
  ring
/-- The normalized form of the extensive law. The entropy identity is the
finite block chain rule with total correlation subtracted. -/
theorem extensive_entropy (configurations : ℕ → ℕ) (marginalEntropy totalCorrelation : ℕ → ℝ)
    (coefficient : ℝ)
    (chainRule : ∀ n, Real.log (configurations n) = marginalEntropy n - totalCorrelation n)
    (extensive : Tendsto (fun n => marginalEntropy n / (n : ℝ)) atTop (𝓝 coefficient))
    (subextensive : Tendsto (fun n => totalCorrelation n / (n : ℝ)) atTop (𝓝 0)) :
    Tendsto (fun n => Real.log (configurations n) / (n : ℝ)) atTop (𝓝 coefficient) := by
  simp_rw [chainRule, sub_div]
  simpa using extensive.sub subextensive

theorem extensive_entropy_of_uniform_blocks
    (I : ℕ → Type) (Block : ∀ n, I n → Type) (Config : ℕ → Type)
    [∀ n, Fintype (I n)] [∀ n i, Fintype (Block n i)] [∀ n, Fintype (Config n)]
    [∀ n, Nonempty (∀ i, Block n i)] [∀ n, Fintype (∀ i, Block n i)]
    (encode : ∀ n, Config n ≃ (∀ i, Block n i))
    (joint : ∀ n, FiniteLaw (∀ i, Block n i))
    (uniform : ∀ n tuple, (joint n).weight tuple = (Fintype.card (Config n) : ℝ)⁻¹)
    (coefficient : ℝ)
    (extensive : Tendsto (fun n => (∑ i, shannonEntropy (blockMarginal (joint n).weight i)) /
      (n : ℝ)) atTop (𝓝 coefficient))
    (subextensive : Tendsto (fun n => finiteKL (joint n).weight
      (fun tuple => ∏ i, blockMarginal (joint n).weight i (tuple i)) / (n : ℝ)) atTop (𝓝 0)) :
    Tendsto (fun n => Real.log (Fintype.card (Config n)) / (n : ℝ)) atTop (𝓝 coefficient) := by
  apply extensive_entropy _ _ _ coefficient _ extensive subextensive
  intro n
  rw [← block_entropy_identity (joint n), show (joint n).weight =
    fun _ => (Fintype.card (Config n) : ℝ)⁻¹ from funext (uniform n)]
  rw [Fintype.card_congr (encode n), uniform_entropy]
private theorem block_total_correlation_nonneg {I : Type*} [Fintype I] {Block : I → Type*}
    [∀ i, Fintype (Block i)] [Fintype (∀ i, Block i)]
    (joint : FiniteLaw (∀ i, Block i)) :
    0 ≤ finiteKL joint.weight (fun tuple => ∏ i, blockMarginal joint.weight i (tuple i)) := by
  classical
  have nonneg (i : I) (value : Block i) : 0 ≤ blockMarginal joint.weight i value := by
    exact Finset.sum_nonneg fun tuple _ => by split <;> first | exact joint.nonneg tuple | exact le_rfl
  have total (i : I) : ∑ value, blockMarginal joint.weight i value = 1 := by
    simp only [blockMarginal]
    rw [Finset.sum_comm]
    simpa using joint.total
  have productTotal : mass (fun tuple : ∀ i, Block i => ∏ i, blockMarginal joint.weight i (tuple i)) = 1 := by
    have univ_eq : (Finset.univ : Finset (∀ i, Block i)) =
        @Finset.univ _ Pi.instFintype := Finset.ext fun _ => by simp
    rw [mass, univ_eq, ← Fintype.prod_sum]
    simp [total]
  have support (tuple : ∀ i, Block i) (positive : 0 < joint.weight tuple) :
      0 < ∏ i, blockMarginal joint.weight i (tuple i) := by
    apply Finset.prod_pos
    intro i _
    apply positive.trans_le
    simpa [blockMarginal] using
      (Finset.single_le_sum (s := Finset.univ)
        (f := fun t => if t i = tuple i then joint.weight t else 0)
        (fun t _ => by split <;> first | exact joint.nonneg t | exact le_rfl)
        (Finset.mem_univ tuple))
  have h := finite_log_sum joint.weight _ joint.nonneg
    (fun tuple => Finset.prod_nonneg fun i _ => nonneg i (tuple i)) support
  simpa only [show mass joint.weight = 1 from joint.total, productTotal, div_one,
    Real.log_one, mul_zero] using h

theorem extensive_entropy_of_sublinear_kl
    (I : ℕ → Type) (Block : ∀ n, I n → Type) (Config : ℕ → Type)
    [∀ n, Fintype (I n)] [∀ n i, Fintype (Block n i)] [∀ n, Fintype (Config n)]
    [∀ n, Nonempty (∀ i, Block n i)] [∀ n, Fintype (∀ i, Block n i)]
    (encode : ∀ n, Config n ≃ (∀ i, Block n i))
    (joint : ∀ n, FiniteLaw (∀ i, Block n i))
    (uniform : ∀ n tuple, (joint n).weight tuple = (Fintype.card (Config n) : ℝ)⁻¹)
    (cardBlocks : ∀ n, Fintype.card (I n) = n)
    (c C α : ℝ) (ε : ℕ → ℝ) (errorLimit : Tendsto ε atTop (𝓝 0))
    (errorBound : ∀ n i, |shannonEntropy (blockMarginal (joint n).weight i) - c| ≤ ε n)
    (_Cnonneg : 0 ≤ C) (_αnonneg : 0 ≤ α) (αlt : α < 1)
    (klBound : ∀ n, finiteKL (joint n).weight
      (fun tuple => ∏ i, blockMarginal (joint n).weight i (tuple i)) ≤ C * (n : ℝ) ^ α) :
    Tendsto (fun n => Real.log (Fintype.card (Config n)) / (n : ℝ)) atTop (𝓝 c) := by
  apply extensive_entropy_of_uniform_blocks I Block Config encode joint uniform c
  · rw [tendsto_iff_norm_sub_tendsto_zero]
    refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ errorLimit
    filter_upwards [eventually_ge_atTop (1 : ℕ)] with n hn
    have npos : (0 : ℝ) < n := by exact_mod_cast (show 0 < n from hn)
    let H (i : I n) := shannonEntropy (blockMarginal (joint n).weight i)
    have center : (∑ i : I n, c) / (n : ℝ) = c := by
      simp [Finset.sum_const, cardBlocks, nsmul_eq_mul, npos.ne']
    change ‖(∑ i, H i) / (n : ℝ) - c‖ ≤ ε n
    rw [← center, ← sub_div, ← Finset.sum_sub_distrib, Real.norm_eq_abs, abs_div,
      abs_of_pos npos, div_le_iff₀ npos]
    calc
      _ ≤ ∑ i, |H i - c| := Finset.abs_sum_le_sum_abs ..
      _ ≤ ∑ _ : I n, ε n := Finset.sum_le_sum fun i _ => errorBound n i
      _ = ε n * (n : ℝ) := by simp [Finset.sum_const, cardBlocks, nsmul_eq_mul, mul_comm]
  · apply squeeze_zero' (g := fun n : ℕ => C * (n : ℝ) ^ (α - 1))
    · exact Eventually.of_forall fun n =>
        div_nonneg (block_total_correlation_nonneg (joint n)) (Nat.cast_nonneg _)
    · filter_upwards [eventually_ge_atTop (1 : ℕ)] with n hn
      have npos : (0 : ℝ) < n := by exact_mod_cast (show 0 < n from hn)
      rw [Real.rpow_sub npos, Real.rpow_one, ← mul_div_assoc]
      exact div_le_div_of_nonneg_right (klBound n) npos.le
    · have decay := (tendsto_rpow_neg_atTop (sub_pos.mpr αlt)).comp tendsto_natCast_atTop_atTop
      simpa only [Function.comp_def, neg_sub, mul_zero] using decay.const_mul C

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.uniform_entropy
#print axioms QBDMathlib.Ch05.extensive_entropy
#print axioms QBDMathlib.Ch05.block_entropy_identity
#print axioms QBDMathlib.Ch05.extensive_entropy_of_uniform_blocks
#print axioms QBDMathlib.Ch05.extensive_entropy_of_sublinear_kl
