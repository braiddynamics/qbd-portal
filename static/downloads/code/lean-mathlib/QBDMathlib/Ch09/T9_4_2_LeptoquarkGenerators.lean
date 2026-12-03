module

public import QBDMathlib.Ch09.L9_4_3_InteractionVertex
public import QBDMathlib.Ch09.L9_4_4_FragmentationTunneling
public import QBDMathlib.Ch09.L9_2_11_ClosedLieAlgebra
public import QBDMathlib.Ch09.L9_2_13_AntisymmetricMultiplet
public import Mathlib.LinearAlgebra.Complex.FiniteDimensional
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

open Matrix
open scoped Matrix BigOperators

attribute [local instance 100] LieRing.ofAssociativeRing

def sectorTag (i : Fin 5) : Bool := Sum.elim (fun _ => true) (fun _ => false) (sectorIndex.symm i)

def supportedSu5 (allowed : Fin 5 → Fin 5 → Prop) : Submodule ℝ M5 where
  carrier := {T | T ∈ su5 ∧ ∀ i j, ¬ allowed i j → T i j = 0}
  zero_mem' := ⟨su5.zero_mem, by simp⟩
  add_mem' := by
    intro T U hT hU
    exact ⟨su5.add_mem hT.1 hU.1, fun i j h => by simp [hT.2 i j h, hU.2 i j h]⟩
  smul_mem' := by
    intro r T hT
    exact ⟨su5.smul_mem r hT.1, fun i j h => by simp [hT.2 i j h]⟩

def smSubalgebra : Submodule ℝ M5 := supportedSu5 fun i j => sectorTag i = sectorTag j

def leptoquarkSubspace : Submodule ℝ M5 := supportedSu5 fun i j => sectorTag i ≠ sectorTag j

def leptoquarkMatrix (B : Matrix Color Weak ℂ) : M5 :=
  Matrix.reindex sectorIndex sectorIndex (Matrix.fromBlocks 0 B (-B.conjTranspose) 0)

def upperBlock (B : Matrix Color Weak ℂ) : M5 :=
  Matrix.reindex sectorIndex sectorIndex (Matrix.fromBlocks 0 B 0 0)

def lowerBlock (B : Matrix Color Weak ℂ) : M5 :=
  Matrix.reindex sectorIndex sectorIndex (Matrix.fromBlocks 0 0 (-B.conjTranspose) 0)

theorem leptoquark_hypercharge_commutator (B : Matrix Color Weak ℂ) :
    ⁅hypercharge, upperBlock B⁆ = (-5 / 6 : ℂ) • upperBlock B ∧
    ⁅hypercharge, lowerBlock B⁆ = (5 / 6 : ℂ) • lowerBlock B := by
  change (_ * _ - _ * _ = _) ∧ (_ * _ - _ * _ = _)
  rw [← hypercharge_reindex]
  simp only [upperBlock, lowerBlock, ← Matrix.coe_reindexLinearEquiv (R := ℂ) (A := ℂ)]
  constructor <;>
    rw [Matrix.reindexLinearEquiv_mul, Matrix.reindexLinearEquiv_mul, ← map_sub, ← map_smul] <;>
    apply congrArg (Matrix.reindexLinearEquiv ℂ ℂ sectorIndex sectorIndex) <;>
    simp only [hyperchargeBlockDiagonal, Matrix.fromBlocks_multiply, sub_eq_add_neg,
      Matrix.fromBlocks_neg, Matrix.fromBlocks_add, Matrix.fromBlocks_smul, Matrix.smul_mul,
      Matrix.mul_smul, Matrix.one_mul, Matrix.mul_one, Matrix.mul_zero, Matrix.zero_mul,
      smul_zero, zero_add, add_zero, neg_zero, ← neg_smul, ← add_smul] <;>
    norm_num

theorem leptoquarkMatrix_mem (B : Matrix Color Weak ℂ) :
    leptoquarkMatrix B ∈ leptoquarkSubspace := by
  refine ⟨?_, ?_⟩
  · change (leptoquarkMatrix B).conjTranspose = -leptoquarkMatrix B ∧
      (leptoquarkMatrix B).trace = 0
    constructor
    · ext i j
      obtain ⟨a, rfl⟩ := sectorIndex.surjective i
      obtain ⟨b, rfl⟩ := sectorIndex.surjective j
      cases a <;> cases b <;>
        simp [leptoquarkMatrix, Matrix.reindex_apply, Matrix.submatrix_apply,
          Matrix.conjTranspose_apply]
    · unfold Matrix.trace
      apply Finset.sum_eq_zero
      intro i _
      obtain ⟨a, rfl⟩ := sectorIndex.surjective i
      cases a <;> simp [leptoquarkMatrix, Matrix.reindex_apply, Matrix.submatrix_apply]
  · intro i j h
    obtain ⟨a, rfl⟩ := sectorIndex.surjective i
    obtain ⟨b, rfl⟩ := sectorIndex.surjective j
    cases a <;> cases b <;>
      simp_all [sectorTag, leptoquarkMatrix, Matrix.reindex_apply, Matrix.submatrix_apply]

theorem interaction_vertex_generator (B : Matrix Color Weak ℂ) :
    Complex.I • interactionVertex B = leptoquarkMatrix (Complex.I • B) := by
  ext i j
  obtain ⟨a, rfl⟩ := sectorIndex.surjective i
  obtain ⟨b, rfl⟩ := sectorIndex.surjective j
  cases a <;> cases b <;>
    simp [interactionVertex, leptoquarkMatrix, Matrix.reindex_apply, Matrix.submatrix_apply,
      Matrix.conjTranspose_apply]

theorem interaction_vertex_generator_mem (B : Matrix Color Weak ℂ) :
    Complex.I • interactionVertex B ∈ leptoquarkSubspace := by
  rw [interaction_vertex_generator]
  exact leptoquarkMatrix_mem _

def colorWeakBlock (T : M5) : Matrix Color Weak ℂ :=
  Matrix.of fun i j => T (sectorIndex (.inl i)) (sectorIndex (.inr j))

@[simp] theorem colorWeakBlock_leptoquarkMatrix (B : Matrix Color Weak ℂ) :
    colorWeakBlock (leptoquarkMatrix B) = B := by
  ext i j
  simp [colorWeakBlock, leptoquarkMatrix, Matrix.reindex_apply, Matrix.submatrix_apply]

private theorem skew_cross_reverse {T : M5} (h : T ∈ su5) (i j : Fin 5) :
    T i j = -star (T j i) := by
  have hs : T.conjTranspose = -T := h.1
  have he := congrFun (congrFun hs i) j
  simpa [Matrix.conjTranspose_apply] using (congrArg Neg.neg he).symm

/-- The extraction of the upper cross block determines both cross blocks. -/
theorem leptoquarkMatrix_cross_eq {T : M5} (hT : T ∈ su5) {i j : Fin 5}
    (hij : sectorTag i ≠ sectorTag j) : leptoquarkMatrix (colorWeakBlock T) i j = T i j := by
  obtain ⟨a, rfl⟩ := sectorIndex.surjective i
  obtain ⟨b, rfl⟩ := sectorIndex.surjective j
  cases a <;> cases b <;>
    simp_all [sectorTag, leptoquarkMatrix, colorWeakBlock, Matrix.reindex_apply,
      Matrix.submatrix_apply, Matrix.conjTranspose_apply]
  exact (skew_cross_reverse hT _ _).symm

def leptoquarkCoordinates : leptoquarkSubspace ≃ₗ[ℝ] Matrix Color Weak ℂ where
  toFun T := colorWeakBlock T.val
  invFun B := ⟨leptoquarkMatrix B, leptoquarkMatrix_mem B⟩
  left_inv T := by
    apply Subtype.ext
    ext i j
    by_cases h : sectorTag i = sectorTag j
    · exact ((leptoquarkMatrix_mem (colorWeakBlock T.val)).2 i j (not_not_intro h)).trans
        ((T.property.2 i j (not_not_intro h)).symm)
    · exact leptoquarkMatrix_cross_eq T.property.1 h
  right_inv := colorWeakBlock_leptoquarkMatrix
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem leptoquark_dimension : Module.finrank ℝ leptoquarkSubspace = 12 := by
  rw [leptoquarkCoordinates.finrank_eq]
  change Module.finrank ℝ (Color → Weak → ℂ) = 12
  rw [Module.finrank_pi_fintype]
  simp_rw [Module.finrank_pi_fintype, Complex.finrank_real_complex]
  simp

theorem leptoquark_inf : smSubalgebra ⊓ leptoquarkSubspace = ⊥ := by
  refine le_antisymm ?_ bot_le
  intro T h
  rw [Submodule.mem_bot]
  ext i j
  by_cases hs : sectorTag i = sectorTag j
  · exact h.2.2 i j (not_not_intro hs)
  · exact h.1.2 i j hs

theorem leptoquark_sup : smSubalgebra ⊔ leptoquarkSubspace = su5.toSubmodule := by
  apply le_antisymm
  · exact sup_le (fun _ h => h.1) (fun _ h => h.1)
  · intro T hT
    let off := leptoquarkMatrix (colorWeakBlock T)
    have ho : off ∈ leptoquarkSubspace := leptoquarkMatrix_mem _
    have hd : T - off ∈ smSubalgebra := by
      refine ⟨su5.sub_mem hT ho.1, fun i j hij => ?_⟩
      change T i j - leptoquarkMatrix (colorWeakBlock T) i j = 0
      rw [leptoquarkMatrix_cross_eq hT hij, sub_self]
    exact Submodule.mem_sup.mpr ⟨_, hd, _, ho, sub_add_cancel _ _⟩

theorem standard_model_block_dimension : Module.finrank ℝ smSubalgebra = 12 := by
  have h := Submodule.finrank_sup_add_finrank_inf_eq smSubalgebra leptoquarkSubspace
  have hsu : Module.finrank ℝ su5.toSubmodule = 24 := by
    change Module.finrank ℝ su5 = 24
    rw [← eight_eq_su]
    exact eight_dimension
  rw [leptoquark_inf, leptoquark_sup, finrank_bot, add_zero, hsu, leptoquark_dimension] at h
  omega

theorem leptoquark_generators :
    smSubalgebra ⊓ leptoquarkSubspace = ⊥ ∧
    smSubalgebra ⊔ leptoquarkSubspace = su5.toSubmodule ∧
    Module.finrank ℝ smSubalgebra = 12 ∧ Module.finrank ℝ leptoquarkSubspace = 12 :=
  ⟨leptoquark_inf, leptoquark_sup, standard_model_block_dimension, leptoquark_dimension⟩

/-- Baryon and lepton changes for a quark converted to either lepton orientation. -/
def quarkLeptonChange (lepton : Bool) : ℚ × ℚ :=
  (0 - 1 / 3, (if lepton then 1 else -1) - 0)

theorem leptoquark_quantum_numbers (lepton : Bool) :
    (quarkLeptonChange lepton).1 = -1 / 3 ∧
    ((quarkLeptonChange lepton).2 = 1 ∨ (quarkLeptonChange lepton).2 = -1) := by
  cases lepton <;> norm_num [quarkLeptonChange]

theorem leptoquark_two_body_accounting :
    (2 / 3 : ℚ) + 2 / 3 = 1 / 3 + 1 ∧
    (-1 / 3 : ℚ) - 2 / 3 = -1 ∧ (-1 : ℚ) - 0 = -1 ∧
    ((-1 / 3 : ℚ) - 2 / 3) - ((-1 : ℚ) - 0) = 0 := by norm_num

theorem leptoquark_fragmentation {wLink S hbar : ℝ} (hw : 0 < wLink) (hS : 0 < S)
    (hh : 0 < hbar) (B : Matrix Color Weak ℂ) (crossing writhe links k : ℝ) :
    leptoquarkMatrix B ∈ leptoquarkSubspace ∧
    (interactionVertex B).conjTranspose = interactionVertex B ∧
    fragmentationCost crossing writhe (links + 6) k wLink -
      fragmentationCost crossing writhe links k wLink = 6 * wLink ∧
    0 < Real.exp (-2 * S / hbar) ∧ Real.exp (-2 * S / hbar) < 1 := by
  have h := fragmentation_tunneling crossing writhe links k hw hS hh
  exact ⟨leptoquarkMatrix_mem B, (interaction_vertex_hermitian B).1,
    by norm_num at h ⊢; exact h.1, h.2.2.2.1, h.2.2.2.2⟩

end

end QBDMathlib.Ch09
