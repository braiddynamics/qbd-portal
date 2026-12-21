module

public import QBDMathlib.Ch04.Defs
public import Mathlib.Algebra.BigOperators.Field
public import Mathlib.LinearAlgebra.Matrix.Irreducible.Defs
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Order.Compact
public import Mathlib.Analysis.Normed.Group.Constructions

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

open Matrix
open scoped Matrix

variable {X : Type*} [Fintype X] [Nonempty X] [DecidableEq X]

omit [Nonempty X] [DecidableEq X] in
private theorem nonnegative_row_product (Q : Matrix X X ℝ) (hQ : ∀ i j, 0 ≤ Q i j)
    (p : X → ℝ) (hp : ∀ i, 0 ≤ p i) (j : X) : 0 ≤ (p ᵥ* Q) j :=
  Finset.sum_nonneg (fun i _ => mul_nonneg (hp i) (hQ i j))

omit [Nonempty X] [DecidableEq X] in
private theorem positive_row_product (S : Matrix X X ℝ) (hS : ∀ i j, 0 < S i j)
    (v : X → ℝ) (v₀ : ∀ i, 0 ≤ v i) {i : X} (vi : 0 < v i) (j : X) :
    0 < (v ᵥ* S) j :=
  (mul_pos vi (hS i j)).trans_le
    (Finset.single_le_sum (fun k _ => mul_nonneg (v₀ k) (hS k j).le) (Finset.mem_univ i))

omit [Nonempty X] [DecidableEq X] in
private theorem law_has_positive_coordinate (p : FiniteLaw X) : ∃ i, 0 < p.weight i := by
  by_contra! none
  have zero (i : X) : p.weight i = 0 := le_antisymm (none i) (p.nonneg i)
  have total := p.total
  simp [zero] at total

omit [Nonempty X] [DecidableEq X] in
private theorem row_mass_bound (Q : Matrix X X ℝ) (hQ : ∀ i j, 0 ≤ Q i j) (p : FiniteLaw X) :
    mass (p.weight ᵥ* Q) ≤ ∑ i, ∑ j, Q i j := by
  let M := ∑ i, ∑ j, Q i j
  unfold mass
  simp only [Matrix.vecMul, dotProduct]
  rw [Finset.sum_comm]
  simp_rw [← Finset.mul_sum]
  calc
    _ ≤ ∑ i, p.weight i * M := by
      apply Finset.sum_le_sum
      intro i _
      apply mul_le_mul_of_nonneg_left _ (p.nonneg i)
      exact Finset.single_le_sum (fun k _ => Finset.sum_nonneg (fun j _ => hQ k j)) (Finset.mem_univ i)
    _ = _ := by rw [← Finset.sum_mul, p.total, one_mul]

set_option maxHeartbeats 800000 in
omit [DecidableEq X] in
/-- A positive matrix commuting with a nonnegative matrix makes every nonzero
nonnegative residual strictly positive, which forces equality at the compact maximum. -/
private theorem compact_left_eigen (Q S : Matrix X X ℝ) (hQ : ∀ i j, 0 ≤ Q i j)
    (hS : ∀ i j, 0 < S i j) (commutes : S * Q = Q * S) :
    ∃ (root : ℝ) (p : FiniteLaw X), 0 ≤ root ∧ (∀ i, 0 < p.weight i) ∧
      p.weight ᵥ* Q = root • p.weight := by
  let M := ∑ i, ∑ j, Q i j
  have M₀ : 0 ≤ M := Finset.sum_nonneg (fun i _ => Finset.sum_nonneg (fun j _ => hQ i j))
  let space : Set ((X → ℝ) × ℝ) :=
    (Set.Icc 0 1 ×ˢ Set.Icc 0 M) ∩
      {z | mass z.1 = 1 ∧ ∀ j, z.2 * z.1 j ≤ (z.1 ᵥ* Q) j}
  have massContinuous : Continuous (fun z : ((X → ℝ) × ℝ) => mass z.1) := by
    unfold mass
    fun_prop
  have constraintContinuous (j : X) :
      Continuous (fun z : ((X → ℝ) × ℝ) => (z.1 ᵥ* Q) j) := by
    simp only [Matrix.vecMul, dotProduct]
    fun_prop
  have closed : IsClosed {z : (X → ℝ) × ℝ | mass z.1 = 1 ∧
      ∀ j, z.2 * z.1 j ≤ (z.1 ᵥ* Q) j} := by
    let domain : Set ((X → ℝ) × ℝ) :=
      {z | mass z.1 = 1} ∩ ⋂ j, {z | z.2 * z.1 j ≤ (z.1 ᵥ* Q) j}
    have eq : {z : (X → ℝ) × ℝ | mass z.1 = 1 ∧
        ∀ j, z.2 * z.1 j ≤ (z.1 ᵥ* Q) j} = domain := by
      ext z
      simp [domain]
    rw [eq]
    exact (isClosed_eq massContinuous continuous_const).inter
      (isClosed_iInter (fun j => isClosed_le
        (show Continuous (fun z : (X → ℝ) × ℝ => z.2 * z.1 j) by fun_prop)
        (constraintContinuous j)))
  have compact : IsCompact space := (isCompact_Icc.prod isCompact_Icc).inter_right closed
  have feasible (p : FiniteLaw X) {a : ℝ} (a₀ : 0 ≤ a)
      (bound : ∀ i, a * p.weight i ≤ (p.weight ᵥ* Q) i) : (p.weight, a) ∈ space := by
    have single (i : X) : p.weight i ≤ 1 := by
      rw [← p.total]
      exact Finset.single_le_sum (fun k _ => p.nonneg k) (Finset.mem_univ i)
    have aM : a ≤ M := by
      have sums := Finset.sum_le_sum (s := (Finset.univ : Finset X)) (fun i _ => bound i)
      rw [← Finset.mul_sum, p.total, mul_one] at sums
      exact sums.trans (row_mass_bound Q hQ p)
    exact ⟨⟨⟨p.nonneg, single⟩, ⟨a₀, aM⟩⟩, p.total, bound⟩
  let uniform : FiniteLaw X :=
    ⟨fun _ => (Fintype.card X : ℝ)⁻¹, fun _ => by positivity,
      by simp [Fintype.card_ne_zero]⟩
  have inhabited : space.Nonempty :=
    ⟨(uniform.weight, 0), feasible uniform le_rfl (by
      intro i
      simpa only [zero_mul] using nonnegative_row_product Q hQ uniform.weight uniform.nonneg i)⟩
  obtain ⟨⟨v, root⟩, member, maximizes⟩ :=
    compact.exists_isMaxOn inhabited continuous_snd.continuousOn
  have root₀ : 0 ≤ root := member.1.2.1
  let p : FiniteLaw X := ⟨v, member.1.1.1, member.2.1⟩
  let d := p.weight ᵥ* Q - root • p.weight
  have d₀ (i : X) : 0 ≤ d i := sub_nonneg.mpr (member.2.2 i)
  let w := p.weight ᵥ* S
  obtain ⟨i, hi⟩ := law_has_positive_coordinate p
  have wpos (j : X) : 0 < w j := positive_row_product S hS p.weight p.nonneg hi j
  have normPos : 0 < mass w := Finset.sum_pos (fun j _ => wpos j) Finset.univ_nonempty
  let next : FiniteLaw X :=
    ⟨fun j => w j / mass w, fun j => (div_pos (wpos j) normPos).le, by
      rw [← Finset.sum_div]
      exact div_self normPos.ne'⟩
  have asScale : next.weight = (mass w)⁻¹ • w := by
    funext x
    exact div_eq_inv_mul (w x) (mass w)
  have step : w ᵥ* Q - root • w = d ᵥ* S := by
    unfold w d
    rw [Matrix.vecMul_vecMul, commutes, ← Matrix.vecMul_vecMul, Matrix.sub_vecMul, Matrix.smul_vecMul]
  have eq : d = 0 := by
    by_contra notZero
    have some : ∃ j, 0 < d j := by
      by_contra! none
      exact notZero (funext fun j => le_antisymm (none j) (d₀ j))
    obtain ⟨j, positive⟩ := some
    have residual (k : X) : 0 < (w ᵥ* Q) k - root * w k := by
      change 0 < (w ᵥ* Q - root • w) k
      rw [step]
      exact positive_row_product S hS d d₀ positive k
    let ratio := fun k : X => ((w ᵥ* Q) k - root * w k) / w k
    obtain ⟨k, _, minRatio⟩ := Finset.exists_min_image (Finset.univ : Finset X) ratio Finset.univ_nonempty
    have delta : 0 < ratio k := div_pos (residual k) (wpos k)
    have larger (j : X) : (root + ratio k) * next.weight j ≤ (next.weight ᵥ* Q) j := by
      have leRatio := (le_div_iff₀ (wpos j)).mp (minRatio j (Finset.mem_univ j))
      have before : (root + ratio k) * w j ≤ (w ᵥ* Q) j := by
        rw [add_mul]
        linarith
      change (root + ratio k) * (w j / mass w) ≤ (next.weight ᵥ* Q) j
      conv_rhs => rw [asScale, Matrix.smul_vecMul]
      change (root + ratio k) * (w j / mass w) ≤ (mass w)⁻¹ * (w ᵥ* Q) j
      rw [← mul_div_assoc, ← div_eq_inv_mul]
      exact div_le_div_of_nonneg_right before normPos.le
    have maxBound : root + ratio k ≤ root := maximizes (feasible next (add_nonneg root₀ delta.le) larger)
    linarith
  refine ⟨root, next, root₀, fun j => div_pos (wpos j) normPos, ?_⟩
  have fixedW : w ᵥ* Q = root • w := by
    apply sub_eq_zero.mp
    rw [step, eq, Matrix.zero_vecMul]
  rw [asScale, Matrix.smul_vecMul, fixedW, smul_smul, smul_smul, mul_comm ((mass w)⁻¹)]

omit [Nonempty X] in
theorem positive_commuting_matrix (Q : Matrix X X ℝ) (irr : Q.IsIrreducible) :
    ∃ S : Matrix X X ℝ, (∀ i j, 0 < S i j) ∧ S * Q = Q * S := by
  classical
  choose k hk using (Matrix.isIrreducible_iff_exists_pow_pos irr.nonneg).mp irr
  let N := ∑ i, ∑ j, k i j
  let S := ∑ t ∈ Finset.range (N + 1), Q ^ t
  refine ⟨S, ?_, ?_⟩
  · intro i j
    have bound : k i j ≤ N := calc
      _ ≤ ∑ x, k i x := Finset.single_le_sum (fun _ _ => Nat.zero_le _) (Finset.mem_univ j)
      _ ≤ N := Finset.single_le_sum (f := fun y => ∑ x, k y x)
        (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)
    unfold S
    simp only [Matrix.sum_apply]
    exact (hk i j).2.trans_le (Finset.single_le_sum
      (fun t _ => Matrix.pow_apply_nonneg irr.nonneg t i j) (Finset.mem_range.mpr (Nat.lt_succ_of_le bound)))
  · unfold S
    simp_rw [Finset.sum_mul, Finset.mul_sum, ← pow_succ, ← pow_succ']

theorem irreducible_left_eigen (Q : Matrix X X ℝ) (irr : Q.IsIrreducible) :
    ∃ (root : ℝ) (p : FiniteLaw X), 0 < root ∧ (∀ i, 0 < p.weight i) ∧
      p.weight ᵥ* Q = root • p.weight := by
  obtain ⟨S, positive, commutes⟩ := positive_commuting_matrix Q irr
  obtain ⟨root, p, root₀, ppos, eigen⟩ := compact_left_eigen Q S irr.nonneg positive commutes
  refine ⟨root, p, lt_of_le_of_ne root₀ ?_, ppos, eigen⟩
  intro zero
  have vanishes : p.weight ᵥ* Q = 0 := by simp [eigen, ← zero]
  have notZero : Q ≠ 0 := by
    intro h
    obtain ⟨k, positive, hk⟩ :=
      (Matrix.isIrreducible_iff_exists_pow_pos irr.nonneg).mp irr (Classical.arbitrary X) (Classical.arbitrary X)
    rw [h, zero_pow positive.ne'] at hk
    exact (lt_irrefl 0) hk
  apply notZero
  ext i j
  have bound : p.weight i * Q i j ≤ (p.weight ᵥ* Q) j :=
    Finset.single_le_sum (fun k _ => mul_nonneg (p.nonneg k) (irr.nonneg k j)) (Finset.mem_univ i)
  have eq := congrFun vanishes j
  change (p.weight ᵥ* Q) j = 0 at eq
  have nonpos : p.weight i * Q i j ≤ 0 := bound.trans (le_of_eq eq)
  exact le_antisymm (nonpos_of_mul_nonpos_right nonpos (ppos i)) (irr.nonneg i j)

omit [Nonempty X] in
theorem left_eigen_power (Q : Matrix X X ℝ) (v : X → ℝ) (root : ℝ)
    (eigen : v ᵥ* Q = root • v) (t : ℕ) : v ᵥ* Q ^ t = root ^ t • v := by
  induction t with
  | zero => simp
  | succ t ih =>
    rw [pow_succ, ← Matrix.vecMul_vecMul, ih, Matrix.smul_vecMul, eigen, smul_smul, pow_succ]

/-- A signed eigenvector at the same root is proportional to the positive left vector. -/
theorem irreducible_left_eigenvector_simple (Q : Matrix X X ℝ) (irr : Q.IsIrreducible)
    (p : FiniteLaw X) (ppos : ∀ i, 0 < p.weight i) (v : X → ℝ) (root : ℝ)
    (pEigen : p.weight ᵥ* Q = root • p.weight) (vEigen : v ᵥ* Q = root • v) :
    v = mass v • p.weight := by
  let ratio := fun j => v j / p.weight j
  obtain ⟨i, _, minRatio⟩ :=
    Finset.exists_min_image (Finset.univ : Finset X) ratio Finset.univ_nonempty
  let d := v - ratio i • p.weight
  have d₀ (j : X) : 0 ≤ d j := sub_nonneg.mpr
    ((le_div_iff₀ (ppos j)).mp (minRatio j (Finset.mem_univ j)))
  have di : d i = 0 := by
    change v i - (v i / p.weight i) * p.weight i = 0
    rw [div_mul_cancel₀ _ (ppos i).ne', sub_self]
  have deigen : d ᵥ* Q = root • d := by
    simp only [d, Matrix.sub_vecMul, Matrix.smul_vecMul, pEigen, vEigen,
      smul_sub, smul_smul, mul_comm (ratio i) root]
  have allZero (j : X) : d j = 0 := by
    by_contra ne
    have pos : 0 < d j := lt_of_le_of_ne (d₀ j) (Ne.symm ne)
    obtain ⟨k, _, entry⟩ := (Matrix.isIrreducible_iff_exists_pow_pos irr.nonneg).mp irr j i
    have value : (d ᵥ* Q ^ k) i = 0 := by
      rw [left_eigen_power Q d root deigen, Pi.smul_apply, di, smul_zero]
    have bound : d j * (Q ^ k) j i ≤ (d ᵥ* Q ^ k) i :=
      Finset.single_le_sum (fun l _ => mul_nonneg (d₀ l) (Matrix.pow_apply_nonneg irr.nonneg k l i))
        (Finset.mem_univ j)
    rw [value] at bound
    exact (not_lt_of_ge bound) (mul_pos pos entry)
  have scalar : v = ratio i • p.weight := sub_eq_zero.mp (funext allZero)
  have mr : mass v = ratio i := by
    rw [scalar]
    change (∑ j, ratio i * p.weight j) = _
    rw [← Finset.mul_sum, p.total, mul_one]
  rw [mr]
  exact scalar

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.positive_commuting_matrix
#print axioms QBDMathlib.Ch04.irreducible_left_eigen
#print axioms QBDMathlib.Ch04.irreducible_left_eigenvector_simple
