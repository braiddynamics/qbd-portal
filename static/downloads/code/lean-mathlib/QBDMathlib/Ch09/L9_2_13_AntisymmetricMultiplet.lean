module

public import QBDMathlib.Ch09.L9_2_12_AntiFundamentalMultiplet
public import QBDMathlib.Ch09.L9_4_3_InteractionVertex

@[expose] public section

namespace QBDMathlib.Ch09

open QBDMathlib.Ch08 (E F)

open Matrix Module
open scoped Matrix BigOperators

attribute [local instance 100] LieRing.ofAssociativeRing

noncomputable section

def Skew5 : Submodule ℂ M5 where
  carrier := {T | T.transpose = -T}
  zero_mem' := by simp
  add_mem' := by
    intro T U hT hU
    change (T + U).transpose = -(T + U)
    rw [Matrix.transpose_add, hT, hU, neg_add]
  smul_mem' := by
    intro c T hT
    change (c • T).transpose = -(c • T)
    rw [Matrix.transpose_smul, hT, smul_neg]

theorem skew_entry (T : Skew5) (i j : Fin 5) : T.val j i = -T.val i j :=
  congrFun (congrFun T.property i) j

theorem skew_diagonal (T : Skew5) (i : Fin 5) : T.val i i = 0 := by
  linear_combination (1 / 2 : ℂ) * skew_entry T i i

abbrev Pair5 := {p : Fin 5 × Fin 5 // p.1 < p.2}

def skewFromPairs (v : Pair5 → ℂ) : Skew5 :=
  let B := Matrix.of (fun (i j : Fin 5) => if h : i < j then v ⟨(i,j), h⟩ else
    if h : j < i then -v ⟨(j,i), h⟩ else 0)
  ⟨B, by
    change B.transpose = -B
    ext i j
    change B j i = -B i j
    rcases lt_trichotomy i j with h | rfl | h
    · simp [B, h, not_lt_of_ge h.le]
    · simp [B]
    · simp [B, h, not_lt_of_ge h.le]⟩

def skewCoordinates : Skew5 ≃ₗ[ℂ] (Pair5 → ℂ) where
  toFun T := fun p => T.val p.val.1 p.val.2
  invFun := skewFromPairs
  left_inv T := by
    apply Subtype.ext
    ext i j
    change (if h : i < j then T.val i j else if h : j < i then -T.val j i else 0) = T.val i j
    rcases lt_trichotomy i j with h | rfl | h
    · simp [h]
    · simp [skew_diagonal]
    · simp [h, not_lt_of_ge h.le, skew_entry T i j]
  right_inv v := by
    funext p
    change (skewFromPairs v).val _ _ = _
    simp [skewFromPairs, p.property]
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

def wedge (i j : Fin 5) : Skew5 :=
  ⟨F i j, by
    change (F i j).transpose = -F i j
    simp [F, Matrix.transpose_sub, neg_sub]⟩

def exteriorBasis : Basis Pair5 ℂ Skew5 :=
  (Pi.basisFun ℂ Pair5).map skewCoordinates.symm

theorem exteriorBasis_eq (p : Pair5) : exteriorBasis p = wedge p.val.1 p.val.2 := by
  apply skewCoordinates.injective
  rw [exteriorBasis, Basis.map_apply, LinearEquiv.apply_symm_apply]
  funext q
  change (Pi.basisFun ℂ Pair5) p q = F p.val.1 p.val.2 q.val.1 q.val.2
  have hn : ¬(p.val.2 = q.val.1 ∧ p.val.1 = q.val.2) := by
    rintro ⟨h₁, h₂⟩
    have hp := p.property
    have hq := q.property
    omega
  have hpq : (p.val.1 = q.val.1 ∧ p.val.2 = q.val.2) ↔ p = q := by
    constructor
    · rintro ⟨h₁, h₂⟩
      exact Subtype.ext (Prod.ext h₁ h₂)
    · rintro rfl
      exact ⟨rfl, rfl⟩
  simp only [Pi.basisFun_apply, Pi.single_apply, F, E, Matrix.sub_apply, Matrix.single_apply,
    hn, hpq, ite_false, sub_zero]
  by_cases h : p = q
  · subst q; simp
  · simp [h, Ne.symm h]

theorem exterior_dimension : Module.finrank ℂ Skew5 = 10 := by
  rw [Module.finrank_eq_card_basis exteriorBasis]
  decide +kernel

def extAction (T : M5) : Skew5 →ₗ[ℂ] Skew5 where
  toFun D := ⟨T * D.val + D.val * T.transpose, by
    change (T * D.val + D.val * T.transpose).transpose = -(T * D.val + D.val * T.transpose)
    have hD : D.val.transpose = -D.val := D.property
    simp [Matrix.transpose_add, Matrix.transpose_mul, hD, add_comm]⟩
  map_add' P Q := Subtype.ext (by
    change T * (P.val + Q.val) + (P.val + Q.val) * T.transpose =
      (T * P.val + P.val * T.transpose) + (T * Q.val + Q.val * T.transpose)
    simp [Matrix.mul_add, Matrix.add_mul, add_add_add_comm])
  map_smul' c P := Subtype.ext (by
    change T * (c • P.val) + (c • P.val) * T.transpose = c • (T * P.val + P.val * T.transpose)
    simp [smul_add])

@[simp] theorem extAction_val (T : M5) (D : Skew5) :
    (extAction T D).val = T * D.val + D.val * T.transpose := rfl

theorem extAction_add (T U : M5) (D : Skew5) :
    extAction (T + U) D = extAction T D + extAction U D := by
  apply Subtype.ext
  simp [Matrix.transpose_add, Matrix.mul_add, Matrix.add_mul, add_add_add_comm]

theorem extAction_smul (c : ℂ) (T : M5) (D : Skew5) :
    extAction (c • T) D = c • extAction T D := by
  apply Subtype.ext
  simp [Matrix.transpose_smul, smul_add]

theorem extAction_lie (T U : M5) (D : Skew5) :
    extAction ⁅T, U⁆ D = extAction T (extAction U D) - extAction U (extAction T D) := by
  apply Subtype.ext
  change (T * U - U * T) * D.val + D.val * (T * U - U * T).transpose = _
  simp only [extAction_val, Submodule.coe_sub, Matrix.transpose_sub, Matrix.transpose_mul]
  noncomm_ring

def exteriorRepresentation : su5 →ₗ⁅ℝ⁆ Module.End ℂ Skew5 where
  toFun T := extAction T.val
  map_add' T U := LinearMap.ext (extAction_add T.val U.val)
  map_smul' r T := by
    apply LinearMap.ext
    intro D
    exact extAction_smul (r : ℂ) T.val D
  map_lie' {T U} := LinearMap.ext (extAction_lie T.val U.val)

def ExteriorInvariant (V : Submodule ℂ Skew5) : Prop :=
  ∀ (T : M5), T ∈ su5 → ∀ D ∈ V, extAction T D ∈ V

private theorem extAction_sub (T U : M5) (D : Skew5) :
    extAction (T - U) D = extAction T D - extAction U D := by
  apply Subtype.ext
  simp only [extAction_val, Submodule.coe_sub, Matrix.transpose_sub]
  noncomm_ring

theorem imaginary_diagonal_mem (d : Fin 5 → ℝ) (hd : ∑ i, d i = 0) :
    Matrix.diagonal (fun i => Complex.I * (d i : ℂ)) ∈ su5 := by
  constructor
  · ext i j
    by_cases h : i = j
    · subst j
      simp [Matrix.conjTranspose_apply]
    · simp [Matrix.conjTranspose_apply, Matrix.diagonal_apply_ne, h, Ne.symm h]
  · simp [Matrix.trace, ← Finset.mul_sum, ← Complex.ofReal_sum, hd]

private theorem diagonal_unit_invariant {V : Submodule ℂ Skew5} (hV : ExteriorInvariant V)
    (a : Fin 5) {D : Skew5} (hD : D ∈ V) : extAction (E a a) D ∈ V := by
  let d : Fin 5 → ℝ := fun i => (if i = a then 1 else 0) - 1 / 5
  have hd : ∑ i, d i = 0 := by norm_num [d, Finset.sum_sub_distrib]
  have hm : Matrix.diagonal (fun i => Complex.I * (d i : ℂ)) =
      Complex.I • (E a a - (1 / 5 : ℂ) • (1 : M5)) := by
    ext i j
    by_cases hij : i = j
    · subst j
      by_cases hi : i = a
      · subst i; norm_num [d, E]
      · simp [d, E, hi, Ne.symm hi]
    · simp [E, Matrix.diagonal_apply_ne, hij,
        show ¬(a = i ∧ a = j) from fun ⟨ha, hb⟩ => hij (ha.symm.trans hb)]
  have h := hV _ (imaginary_diagonal_mem d hd) D hD
  rw [hm, extAction_smul, extAction_sub] at h
  have hs := V.smul_mem (-Complex.I) h
  rw [smul_smul, neg_mul, Complex.I_mul_I, neg_neg, one_smul] at hs
  have hId : extAction 1 D = D + D := by
    apply Subtype.ext
    simp
  rw [extAction_smul, hId] at hs
  have hsum := V.add_mem hs (V.smul_mem (1 / 5 : ℂ) (V.add_mem hD hD))
  rwa [sub_add_cancel] at hsum

private theorem diagonal_unit_apply (a i j : Fin 5) (D : Skew5) :
    (extAction (E a a) D).val i j =
      (if i = a then D.val i j else 0) + (if j = a then D.val i j else 0) := by
  rw [extAction_val, E_transpose, Matrix.add_apply]
  congr 1
  · by_cases h : i = a
    · subst i; simp [E]
    · simp [E, h, Matrix.single_mul_apply_of_ne (1 : ℂ) a a i j h D.val]
  · by_cases h : j = a
    · subst j; simp [E]
    · simp [E, h, Matrix.mul_single_apply_of_ne (1 : ℂ) a a i j h D.val]

private theorem isolate_pair (D : Skew5) {a b : Fin 5} (hab : a ≠ b) :
    extAction (E a a) (extAction (E b b) D) = D.val a b • wedge a b := by
  apply Subtype.ext
  ext i j
  change (extAction (E a a) (extAction (E b b) D)).val i j = D.val a b * F a b i j
  rw [diagonal_unit_apply, diagonal_unit_apply]
  by_cases hia : i = a <;> by_cases hja : j = a <;>
    by_cases hib : i = b <;> by_cases hjb : j = b <;>
    simp_all [F, E, Matrix.single_apply, eq_comm]
  exact skew_entry D _ _

private theorem off_diagonal_unit_invariant {V : Submodule ℂ Skew5} (hV : ExteriorInvariant V)
    {a b : Fin 5} (hab : a ≠ b) {D : Skew5} (hD : D ∈ V) :
    extAction (E a b) D ∈ V := by
  let J : M5 := Complex.I • (E a b + E b a)
  have hF : F a b ∈ su5 := by
    change (F a b).conjTranspose = -F a b ∧ (F a b).trace = 0
    simp [F, Matrix.conjTranspose_sub, E, Matrix.trace_sub, Matrix.trace_single_eq_of_ne, hab, hab.symm,
      Matrix.conjTranspose_single]
  have hJ : J ∈ su5 := by
    change J.conjTranspose = -J ∧ J.trace = 0
    constructor
    · simp [J, add_comm]
    · simp [J, E, Matrix.trace_add, Matrix.trace_single_eq_of_ne, hab, hab.symm]
  have hE : E a b = (1 / 2 : ℂ) • (F a b + (-Complex.I) • J) := by
    rw [show (-Complex.I) • J = E a b + E b a by
      simp [J, smul_smul, neg_mul, Complex.I_mul_I]]
    ext i j
    simp [F]
    ring
  rw [hE, extAction_smul, extAction_add, extAction_smul]
  exact V.smul_mem _ (V.add_mem (hV _ hF D hD) (V.smul_mem _ (hV _ hJ D hD)))

private theorem E_mul_E (a b c d : Fin 5) :
    E a b * E c d = if b = c then E a d else 0 := by
  by_cases h : b = c
  · subst c
    simp [E, Matrix.single_mul_single_same]
  · simp [E, h, Matrix.single_mul_single_of_ne (1 : ℂ) a b c h (1 : ℂ)]

private theorem replace_index {a b c : Fin 5} (hab : a ≠ b) :
    extAction (E c a) (wedge a b) = wedge c b := by
  apply Subtype.ext
  change E c a * F a b + F a b * (E c a).transpose = F c b
  simp [F, Matrix.mul_sub, Matrix.sub_mul, E_mul_E, hab.symm, hab]
  rw [sub_eq_add_neg]

private theorem swap_wedge (a b : Fin 5) : wedge b a = -wedge a b := by
  apply Subtype.ext
  simp [wedge, F, neg_sub]

theorem exterior_irreducible (V : Submodule ℂ Skew5) (hV : ExteriorInvariant V)
    (hne : V ≠ ⊥) : V = ⊤ := by
  classical
  obtain ⟨D, hD, hDne⟩ : ∃ D ∈ V, D ≠ 0 := by
    by_contra! h
    apply hne
    refine le_antisymm ?_ bot_le
    intro x hx
    rw [h x hx]
    exact Submodule.zero_mem _
  obtain ⟨p, hp⟩ : ∃ p : Pair5, D.val p.val.1 p.val.2 ≠ 0 := by
    by_contra! h
    apply hDne
    apply skewCoordinates.injective
    exact funext h
  let a := p.val.1
  let b := p.val.2
  have hab : a ≠ b := ne_of_lt p.property
  have hw : wedge a b ∈ V := by
    have h := diagonal_unit_invariant hV a (diagonal_unit_invariant hV b hD)
    rw [isolate_pair D hab] at h
    have h' := V.smul_mem (D.val a b)⁻¹ h
    change D.val a b ≠ 0 at hp
    rwa [smul_smul, inv_mul_cancel₀ hp, one_smul] at h'
  have reach {i j : Fin 5} (hij : i ≠ j) (h : wedge i j ∈ V) (k : Fin 5) :
      wedge k j ∈ V := by
    by_cases hki : k = i
    · rwa [hki]
    · have h' := off_diagonal_unit_invariant hV hki h
      rwa [replace_index hij] at h'
  have all (i j : Fin 5) : wedge i j ∈ V := by
    by_cases hib : i = b
    · subst i
      rw [swap_wedge j b]
      exact V.neg_mem (reach hab hw j)
    · have hbi : wedge b i ∈ V := by
        rw [swap_wedge i b]
        exact V.neg_mem (reach hab hw i)
      rw [swap_wedge j i]
      exact V.neg_mem (reach (Ne.symm hib) hbi j)
  rw [eq_top_iff]
  intro D' _
  rw [← exteriorBasis.sum_repr D']
  apply V.sum_mem
  intro q _
  apply V.smul_mem
  rw [exteriorBasis_eq]
  exact all _ _

/-- The three block coordinates are the upper-left exterior square, the mixed
color–weak block, and the lower-right exterior square. -/
theorem exterior_blocks (C : Matrix Color Color ℂ) (L : Matrix Weak Weak ℂ)
    (P : Matrix Color Color ℂ) (Q : Matrix Color Weak ℂ) (S : Matrix Weak Weak ℂ) :
    let T : Matrix StandardModelIndex StandardModelIndex ℂ := Matrix.fromBlocks C 0 0 L
    let D := Matrix.fromBlocks P Q (-Q.transpose) S
    T * D + D * T.transpose =
      Matrix.fromBlocks (C * P + P * C.transpose) (C * Q + Q * L.transpose)
        (-(C * Q + Q * L.transpose).transpose) (L * S + S * L.transpose) := by
  simp [Matrix.fromBlocks_transpose, Matrix.fromBlocks_multiply, Matrix.fromBlocks_add,
    Matrix.transpose_add, Matrix.transpose_mul, add_comm]

def hyperchargeBlockDiagonal : Matrix StandardModelIndex StandardModelIndex ℂ :=
  Matrix.fromBlocks ((-1 / 3 : ℂ) • (1 : Matrix Color Color ℂ)) 0 0
    ((1 / 2 : ℂ) • (1 : Matrix Weak Weak ℂ))

theorem hypercharge_reindex :
    Matrix.reindex sectorIndex sectorIndex hyperchargeBlockDiagonal = hypercharge := by
  have hc (i : Color) : (sectorIndex (.inl i)).val < 3 := i.isLt
  have hw (i : Weak) : ¬ (sectorIndex (.inr i)).val < 3 := by
    change ¬ 3 + i.val < 3
    omega
  ext i j
  obtain ⟨i, rfl⟩ := sectorIndex.surjective i
  obtain ⟨j, rfl⟩ := sectorIndex.surjective j
  cases i <;> cases j <;>
    simp [hyperchargeBlockDiagonal, hypercharge, Matrix.reindex_apply, Matrix.submatrix_apply,
      Matrix.diagonal_apply, Matrix.one_apply, hc, hw]

/-- The `uᶜ`, `Q_L`, and `eᶜ` exterior blocks have charges −2/3, 1/6, and 1. -/
theorem exterior_hypercharge_blocks (D : Skew5) (P : Matrix Color Color ℂ)
    (Q : Matrix Color Weak ℂ) (S : Matrix Weak Weak ℂ)
    (hD : D.val = Matrix.reindex sectorIndex sectorIndex (Matrix.fromBlocks P Q (-Q.transpose) S)) :
    (extAction hypercharge D).val = Matrix.reindex sectorIndex sectorIndex
      (Matrix.fromBlocks ((-2 / 3 : ℂ) • P) ((1 / 6 : ℂ) • Q)
        (-((1 / 6 : ℂ) • Q).transpose) S) := by
  rw [extAction_val, ← hypercharge_reindex, hD, Matrix.transpose_reindex]
  simp only [← Matrix.coe_reindexLinearEquiv (R := ℂ) (A := ℂ)]
  rw [Matrix.reindexLinearEquiv_mul, Matrix.reindexLinearEquiv_mul, ← map_add]
  apply congrArg (Matrix.reindexLinearEquiv ℂ ℂ sectorIndex sectorIndex)
  rw [hyperchargeBlockDiagonal, exterior_blocks]
  simp only [Matrix.transpose_smul, Matrix.transpose_one, Matrix.smul_mul, Matrix.mul_smul,
    Matrix.one_mul, Matrix.mul_one, ← add_smul]
  norm_num

theorem exterior_diagonal_apply (a : Fin 5 → ℂ) (D : Skew5) (i j : Fin 5) :
    (extAction (Matrix.diagonal a) D).val i j = (a i + a j) * D.val i j := by
  simp [Matrix.diagonal_mul, Matrix.mul_diagonal, add_mul, mul_comm]

theorem exterior_diagonal_matrix (a : Fin 5 → ℂ) :
    LinearMap.toMatrix exteriorBasis exteriorBasis (extAction (Matrix.diagonal a)) =
      Matrix.diagonal (fun p : Pair5 => a p.val.1 + a p.val.2) := by
  ext p q
  rw [LinearMap.toMatrix_apply]
  have h : extAction (Matrix.diagonal a) (exteriorBasis q) =
      (a q.val.1 + a q.val.2) • exteriorBasis q := by
    apply skewCoordinates.injective
    funext r
    change (extAction (Matrix.diagonal a) (exteriorBasis q)).val r.val.1 r.val.2 =
      ((a q.val.1 + a q.val.2) • skewCoordinates (exteriorBasis q)) r
    rw [exterior_diagonal_apply]
    change (a r.val.1 + a r.val.2) * skewCoordinates (exteriorBasis q) r = _
    simp only [exteriorBasis, Basis.map_apply, LinearEquiv.apply_symm_apply,
      Pi.basisFun_apply, Pi.smul_apply, smul_eq_mul]
    by_cases hr : r = q <;> simp [hr]
  rw [h, map_smul, Basis.repr_self]
  by_cases hp : p = q <;> simp [hp]

/-- Coordinates of the determinant pairing of the color exterior square with
the color fundamental. In these coordinates the action is the dual. -/
def colorExteriorCoordinates (P : Matrix Color Color ℂ) : Color → ℂ :=
  ![P 1 2, -P 0 2, P 0 1]

private def colorSkew (x y z : ℂ) : Matrix Color Color ℂ :=
  !![0, x, y; -x, 0, z; -y, -z, 0]

private theorem colorSkew_reconstruct (P : Matrix Color Color ℂ) (hP : P.transpose = -P) :
    colorSkew (P 0 1) (P 0 2) (P 1 2) = P := by
  have h (i j : Color) : P j i = -P i j := congrFun (congrFun hP i) j
  have hd (i : Color) : P i i = 0 := by linear_combination (1 / 2 : ℂ) * h i i
  ext i j
  fin_cases i <;> fin_cases j <;> simp [colorSkew, hd, h 0 1, h 0 2, h 1 2]

theorem exterior_color_dual (C P : Matrix Color Color ℂ)
    (hC : C.trace = 0) (hP : P.transpose = -P) :
    colorExteriorCoordinates (C * P + P * C.transpose) =
      (-C.transpose) *ᵥ colorExteriorCoordinates P := by
  have ht : C 0 0 + C 1 1 + C 2 2 = 0 := by
    simpa [Matrix.trace, Fin.sum_univ_three, add_assoc] using hC
  obtain ⟨x, y, z, rfl⟩ : ∃ x y z, colorSkew x y z = P :=
    ⟨_, _, _, colorSkew_reconstruct P hP⟩
  funext i
  fin_cases i <;>
    simp [colorExteriorCoordinates, colorSkew, Matrix.mul_apply, Matrix.mulVec, Matrix.vecMul,
      dotProduct, Fin.sum_univ_three]
  · linear_combination z * ht
  · linear_combination -y * ht
  · linear_combination x * ht

theorem exterior_weak_trivial (L P : Matrix Weak Weak ℂ)
    (hL : L.trace = 0) (hP : P.transpose = -P) :
    L * P + P * L.transpose = 0 := by
  have h (i j : Weak) : P j i = -P i j := congrFun (congrFun hP i) j
  have hd (i : Weak) : P i i = 0 := by linear_combination (1 / 2 : ℂ) * h i i
  have hP' : P = P 0 1 • weakPairing := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [weakPairing, hd, h 0 1]
  conv_lhs =>
    rw [hP']
    simp only [Matrix.mul_smul, Matrix.smul_mul, ← smul_add, weak_pairing_equivariant L hL,
      Matrix.mul_neg, neg_add_cancel, smul_zero]

/-- Cubic trace over the five dual weights and the ten exterior-square
weights of a traceless diagonal generator. -/
theorem generation_cubic_weights (a b c d e : ℂ) (h : a + b + c + d + e = 0) :
    (-a)^3 + (-b)^3 + (-c)^3 + (-d)^3 + (-e)^3 +
    ((a + b)^3 + (a + c)^3 + (a + d)^3 + (a + e)^3 + (b + c)^3 +
      (b + d)^3 + (b + e)^3 + (c + d)^3 + (c + e)^3 + (d + e)^3) = 0 := by
  linear_combination (3 * (a^2 + b^2 + c^2 + d^2 + e^2)) * h

theorem exterior_block_dimensions :
    Module.finrank ℂ (Matrix Color Weak ℂ) = 6 ∧
    Fintype.card {p : Color × Color // p.1 < p.2} = 3 ∧
    Fintype.card {p : Weak × Weak // p.1 < p.2} = 1 := by
  refine ⟨?_, by decide +kernel, by decide +kernel⟩
  change Module.finrank ℂ (Color → Weak → ℂ) = 6
  rw [Module.finrank_pi_fintype]
  simp

end

end QBDMathlib.Ch09
