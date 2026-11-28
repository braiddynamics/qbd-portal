import QBDMathlib.Ch05.L5_1_2_SpatialClusterDecomposition
import QBDMathlib.Ch05.L5_1_3_CorrelationDecay
import QBDMathlib.Ch05.L5_1_4_GaussianMutualInformation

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
end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.uniform_entropy
#print axioms QBDMathlib.Ch05.extensive_entropy
#print axioms QBDMathlib.Ch05.block_entropy_identity
#print axioms QBDMathlib.Ch05.extensive_entropy_of_uniform_blocks

