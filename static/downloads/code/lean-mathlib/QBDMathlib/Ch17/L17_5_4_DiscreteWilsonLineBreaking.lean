module
public import QBDMathlib.Ch17.L17_5_3_ExceptionalBranchingChain
public import Mathlib.GroupTheory.Subgroup.Centralizer
@[expose] public section

open Complex Matrix

namespace QBDMathlib.Ch17

theorem cyclic_holonomy {G H : Type*} [Group G] [Group H]
    (ρ : G →* H) (g : G) (m : ℕ) (hg : g^m = 1) :
    ρ g ^ m = 1 := by rw [← map_pow, hg, map_one]

theorem cyclic_holonomy_word {G : Type*} [Group G] (W : G) (m : ℕ) (hW : W^m = 1)
    (j k : ℤ) : W^(j + k*m) = W^j := by
  rw [zpow_add, mul_comm k, zpow_mul]
  simp [hW]

theorem torus_torsion_card (m r : ℕ) [NeZero m] :
    Nat.card (Fin r → rootsOfUnity m ℂ) = m^r := by
  rw [Nat.card_pi]
  rw [Finset.prod_const, Finset.card_univ, Fintype.card_fin, Complex.card_rootsOfUnity]

def wilsonW : Matrix (Fin 2 ⊕ Fin 1) (Fin 2 ⊕ Fin 1) ℂ :=
  diagonal (Sum.elim (fun _ => -1) (fun _ => 1))

theorem wilsonW_special_unitary : wilsonW ∈ specialUnitaryGroup (Fin 2 ⊕ Fin 1) ℂ := by
  rw [mem_specialUnitaryGroup_iff, mem_unitaryGroup_iff]
  constructor
  · simp only [wilsonW, star_eq_conjTranspose, diagonal_conjTranspose, diagonal_mul_diagonal]
    rw [← diagonal_one]
    congr 1
    funext i
    cases i <;> simp
  · simp [wilsonW, det_diagonal, Fintype.prod_sum_type]

theorem wilsonW_power (m : ℕ) :
    wilsonW ^ m = 1 ↔ Even m := by
  rw [wilsonW, diagonal_pow]
  constructor
  · intro h
    have hh := congrFun (congrFun h (Sum.inl (0 : Fin 2))) (Sum.inl (0 : Fin 2))
    exact (neg_one_pow_eq_one_iff_even (by norm_num : (-1 : ℂ) ≠ 1)).mp (by simpa using hh)
  · intro hm
    ext i j
    cases i <;> cases j <;> simp [Matrix.one_apply, diagonal_apply, hm.neg_one_pow]

def wilsonBlock (A : Matrix (Fin 2) (Fin 2) ℂ) (d : Matrix (Fin 1) (Fin 1) ℂ) :
    Matrix (Fin 2 ⊕ Fin 1) (Fin 2 ⊕ Fin 1) ℂ := fromBlocks A 0 0 d

theorem wilson_commutes_iff_blocks (U : Matrix (Fin 2 ⊕ Fin 1) (Fin 2 ⊕ Fin 1) ℂ) :
    Commute wilsonW U ↔ ∃ A d, U = wilsonBlock A d := by
  constructor
  · intro h
    refine ⟨U.toBlocks₁₁, U.toBlocks₂₂, ?_⟩
    ext i j
    have he := congrFun (congrFun h.eq i) j
    rw [wilsonW, diagonal_mul, mul_diagonal] at he
    cases i <;> cases j <;> simp [wilsonBlock, toBlocks₁₁, toBlocks₂₂] at he ⊢
    · linear_combination -he / 2
    · linear_combination he / 2
  · rintro ⟨A, d, rfl⟩
    change wilsonW * wilsonBlock A d = wilsonBlock A d * wilsonW
    ext i j
    rw [wilsonW, diagonal_mul, mul_diagonal]
    cases i <;> cases j <;> simp [wilsonBlock]

theorem wilson_block_unitary_determinant
    (A : Matrix (Fin 2) (Fin 2) ℂ) (d : Matrix (Fin 1) (Fin 1) ℂ) :
    wilsonBlock A d ∈ specialUnitaryGroup (Fin 2 ⊕ Fin 1) ℂ ↔
      A ∈ unitaryGroup (Fin 2) ℂ ∧ d ∈ unitaryGroup (Fin 1) ℂ ∧ A.det * d.det = 1 := by
  rw [mem_specialUnitaryGroup_iff, mem_unitaryGroup_iff, mem_unitaryGroup_iff,
    mem_unitaryGroup_iff, wilsonBlock, det_fromBlocks_zero₂₁]
  simp only [star_eq_conjTranspose, fromBlocks_conjTranspose, conjTranspose_zero,
    fromBlocks_multiply, Matrix.mul_zero, Matrix.zero_mul, add_zero, zero_add]
  rw [← fromBlocks_one]
  constructor
  · rintro ⟨h, hd⟩
    exact ⟨congrArg toBlocks₁₁ h, congrArg toBlocks₂₂ h, hd⟩
  · rintro ⟨hA, hd, hdet⟩
    rw [hA, hd]
    exact ⟨rfl, hdet⟩

theorem centralizer_of_generators {G H : Type*} [Group G] [Group H]
    (ρ : G →* H) (S : Set G) (hS : Subgroup.closure S = ⊤) (u : H) :
    u ∈ Subgroup.centralizer (Set.range ρ) ↔ ∀ g ∈ S, Commute (ρ g) u := by
  constructor
  · intro h g _
    exact (Subgroup.mem_centralizer_iff.mp h) _ ⟨g, rfl⟩
  · intro h
    rw [Subgroup.mem_centralizer_iff]
    rintro _ ⟨g, rfl⟩
    have hp : Subgroup.closure S ≤ (Subgroup.centralizer {u}).comap ρ := by
      apply (Subgroup.closure_le _).mpr
      intro x hx
      exact Subgroup.mem_centralizer_iff.mpr (by
        intro y hy
        rw [Set.mem_singleton_iff.mp hy]
        exact (h x hx).eq.symm)
    exact ((Subgroup.mem_centralizer_iff.mp (hp (by simp [hS] : g ∈ Subgroup.closure S))) u
      (Set.mem_singleton u)).symm

end QBDMathlib.Ch17
