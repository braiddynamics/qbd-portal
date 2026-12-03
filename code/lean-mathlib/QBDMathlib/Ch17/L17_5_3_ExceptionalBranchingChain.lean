module
public import QBDMathlib.Ch17.L17_4_5_OrthogonalRankEightSplitting
public import Mathlib.LinearAlgebra.UnitaryGroup
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.Algebra.Group.Submonoid.Operations
@[expose] public section

open Matrix Complex
open scoped ComplexConjugate

namespace QBDMathlib.Ch17

/- Doubled coordinates multiply the first-three A₂ projection by three. -/
def a2Projection (r : List ℤ) : List ℤ :=
  let s := (r.take 3).sum
  (r.take 3).map (fun x => 3*x-s)

def a2Root (r : List ℤ) : Bool :=
  (r.drop 3).all (· == 0) && (r.take 3).sum == 0

def e6Root (r : List ℤ) : Bool := r[0]! == r[1]! && r[1]! == r[2]!

def positiveFundamentalWeights : List (List ℤ) := [[4,-2,-2],[-2,4,-2],[-2,-2,4]]

def branchingSector (w : List ℤ) : List (List ℤ) :=
  e8Roots.filter (fun r => a2Projection r == w)

def branchingCharge (r : List ℤ) : ℤ := -(r.take 3).sum

theorem root_subsystems_count :
    (e8Roots.filter a2Root).length = 6 ∧
    (e8Roots.filter e6Root).length = 72 := by decide +kernel

set_option maxRecDepth 4096 in
set_option maxHeartbeats 2000000 in
theorem exceptional_root_sectors :
    e8Roots.all (fun r => a2Root r || e6Root r ||
      positiveFundamentalWeights.contains (a2Projection r) ||
      positiveFundamentalWeights.contains ((a2Projection r).map Neg.neg)) = true ∧
    positiveFundamentalWeights.all (fun w =>
      (branchingSector w).length == 27 &&
      ((branchingSector w).filter (fun r => branchingCharge r == -2)).length == 10 &&
      ((branchingSector w).filter (fun r => branchingCharge r == 4)).length == 1 &&
      ((branchingSector w).filter (fun r => branchingCharge r == 1)).length == 16 &&
      (branchingSector (w.map Neg.neg)).length == 27) = true := by
  decide +kernel

set_option maxRecDepth 4096 in
set_option maxHeartbeats 2000000 in
theorem exceptional_root_sectors_disjoint :
    e8Roots.all (fun r =>
      (if a2Root r then 1 else 0) + (if e6Root r then 1 else 0) +
      positiveFundamentalWeights.count (a2Projection r) +
      positiveFundamentalWeights.count ((a2Projection r).map Neg.neg) == 1) = true := by
  decide +kernel

theorem e6_root_transitions :
    let q : List ℤ := [1,1,1,1,1,1,1,1]
    let singlet : List ℤ := [0,-2,-2,0,0,0,0,0]
    let vector : List ℤ := [2,0,0,2,0,0,0,0]
    q ∈ e8Roots ∧ e6Root q = true ∧
    singlet ∈ branchingSector [4,-2,-2] ∧ vector ∈ branchingSector [4,-2,-2] ∧
    List.zipWith (· + ·) singlet q ∈ branchingSector [4,-2,-2] ∧
    List.zipWith (· - ·) vector q ∈ branchingSector [4,-2,-2] := by decide +kernel

theorem branching_multiplicities :
    (72+6)*1 + 1*(6+2) + (16+10+1)*3 + (16+10+1)*3 = (248 : ℕ) ∧
    (16*1 + 10*(-2) + 1*4 : ℤ) = 0 :=
  ⟨by decide, QBD.Ch17.exceptional_charge_neutrality⟩

def hypercharge : Matrix (Fin 5) (Fin 5) ℚ := diagonal ![-1/3,-1/3,-1/3,1/2,1/2]

theorem hypercharge_trace : hypercharge.trace = 0 := by
  norm_num [hypercharge, Matrix.trace, Fin.sum_univ_succ]

theorem hypercharge_cleared :
    (6 : ℚ) • hypercharge = diagonal ![-2,-2,-2,3,3] := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [hypercharge]

noncomputable def standardModelBlock (A : Matrix (Fin 3) (Fin 3) ℂ)
    (B : Matrix (Fin 2) (Fin 2) ℂ) (z : ℂ) : Matrix (Fin 3 ⊕ Fin 2) (Fin 3 ⊕ Fin 2) ℂ :=
  fromBlocks ((z^2)⁻¹ • A) 0 0 (z^3 • B)

theorem standardModelBlock_det (A : Matrix (Fin 3) (Fin 3) ℂ)
    (B : Matrix (Fin 2) (Fin 2) ℂ) (z : ℂ) (hz : z ≠ 0)
    (hA : A.det = 1) (hB : B.det = 1) : (standardModelBlock A B z).det = 1 := by
  rw [standardModelBlock, det_fromBlocks_zero₂₁, det_smul, det_smul, hA, hB]
  norm_num
  rw [← pow_mul, ← pow_mul]
  exact inv_mul_cancel₀ (pow_ne_zero _ hz)

theorem standardModelBlock_special_unitary (A : Matrix (Fin 3) (Fin 3) ℂ)
    (B : Matrix (Fin 2) (Fin 2) ℂ) (z : ℂ) (hz : z * conj z = 1)
    (hA : A ∈ specialUnitaryGroup _ ℂ) (hB : B ∈ specialUnitaryGroup _ ℂ) :
    standardModelBlock A B z ∈ specialUnitaryGroup _ ℂ := by
  have hz₀ : z ≠ 0 := by rintro rfl; simp at hz
  obtain ⟨hAU, hAD⟩ := mem_specialUnitaryGroup_iff.mp hA
  obtain ⟨hBU, hBD⟩ := mem_specialUnitaryGroup_iff.mp hB
  have hscale {ι : Type} [Fintype ι] [DecidableEq ι]
      (X : Matrix ι ι ℂ) (c : ℂ) (hc : c * conj c = 1)
      (hX : X ∈ unitaryGroup ι ℂ) : (c • X) * star (c • X) = 1 := by
    rw [star_smul, smul_mul_assoc, mul_smul_comm, smul_smul]
    change (c * conj c) • (X * star X) = _
    rw [hc, one_smul, mem_unitaryGroup_iff.mp hX]
  have h₂ : (z^2)⁻¹ * conj ((z^2)⁻¹) = 1 := by
    rw [map_inv₀, map_pow, ← mul_inv, ← mul_pow, hz, one_pow, inv_one]
  have h₃ : z^3 * conj (z^3) = 1 := by rw [map_pow, ← mul_pow, hz, one_pow]
  refine ⟨?_, standardModelBlock_det A B z hz₀ hAD hBD⟩
  change standardModelBlock A B z ∈ unitaryGroup (Fin 3 ⊕ Fin 2) ℂ
  rw [mem_unitaryGroup_iff, standardModelBlock, star_eq_conjTranspose,
    fromBlocks_conjTranspose, conjTranspose_zero, conjTranspose_zero, fromBlocks_multiply]
  simp only [Matrix.mul_zero, Matrix.zero_mul, add_zero, zero_add, ← star_eq_conjTranspose]
  exact (congrArg₂ (fun X Y => fromBlocks X 0 0 Y)
    (hscale A _ h₂ hAU) (hscale B _ h₃ hBU)).trans fromBlocks_one

theorem standardModelBlock_kernel (A : Matrix (Fin 3) (Fin 3) ℂ)
    (B : Matrix (Fin 2) (Fin 2) ℂ) (z : ℂ) (hz : z ≠ 0)
    (hA : A.det = 1) :
    standardModelBlock A B z = 1 ↔
      A = z^2 • 1 ∧ B = (z^3)⁻¹ • 1 ∧ z^6 = 1 := by
  have hz₂ := pow_ne_zero 2 hz
  have hz₃ := pow_ne_zero 3 hz
  constructor
  · intro h
    rw [standardModelBlock, ← fromBlocks_one] at h
    have ha := congrArg toBlocks₁₁ h
    have hb := congrArg toBlocks₂₂ h
    change (z^2)⁻¹ • A = 1 at ha
    change z^3 • B = 1 at hb
    have ha' : A = z^2 • 1 := by
      rw [← ha, smul_smul, mul_inv_cancel₀ hz₂, one_smul]
    have hb' : B = (z^3)⁻¹ • 1 := by
      rw [← hb, smul_smul, inv_mul_cancel₀ hz₃, one_smul]
    refine ⟨ha', hb', ?_⟩
    rw [ha', det_smul, det_one, mul_one] at hA
    simpa [← pow_mul] using hA
  · rintro ⟨rfl, rfl, _⟩
    rw [standardModelBlock, smul_smul, smul_smul,
      inv_mul_cancel₀ hz₂, mul_inv_cancel₀ hz₃, one_smul, one_smul, fromBlocks_one]

theorem standardModel_six_phases : Nat.card (rootsOfUnity 6 ℂ) = 6 :=
  Complex.card_rootsOfUnity 6

theorem standardModel_primitive_phase :
    IsPrimitiveRoot (exp (2*Real.pi*I/6)) 6 := Complex.isPrimitiveRoot_exp 6 (by decide)

abbrev StandardModelTriple :=
  Matrix (Fin 3) (Fin 3) ℂ × Matrix (Fin 2) (Fin 2) ℂ × ℂˣ

noncomputable def standardModelKernelParam : rootsOfUnity 6 ℂ →* StandardModelTriple where
  toFun z :=
    let t := ((z : ℂˣ) : ℂ)
    (t^2 • 1, (t^3)⁻¹ • 1, z)
  map_one' := by simp
  map_mul' z w := by
    apply Prod.ext
    · change (((z : ℂˣ) : ℂ) * ((w : ℂˣ) : ℂ))^2 • (1 : Matrix (Fin 3) (Fin 3) ℂ) =
        (((z : ℂˣ) : ℂ)^2 • 1) * (((w : ℂˣ) : ℂ)^2 • 1)
      rw [mul_pow, smul_mul_assoc, mul_smul_comm, smul_smul, one_mul]
    · apply Prod.ext
      · change ((((z : ℂˣ) : ℂ) * ((w : ℂˣ) : ℂ))^3)⁻¹ • (1 : Matrix (Fin 2) (Fin 2) ℂ) =
          ((((z : ℂˣ) : ℂ)^3)⁻¹ • 1) * ((((w : ℂˣ) : ℂ)^3)⁻¹ • 1)
        rw [mul_pow, mul_inv, smul_mul_assoc, mul_smul_comm, smul_smul, one_mul]
      · rfl

theorem standardModelKernelParam_injective : Function.Injective standardModelKernelParam := by
  intro z w h
  exact Subtype.ext (congrArg (fun x : StandardModelTriple => x.2.2) h)

/-- The image is the full kernel among determinant-one blocks. -/
theorem standardModelKernelParam_range (x : StandardModelTriple) (hA : x.1.det = 1) :
    x ∈ MonoidHom.mrange standardModelKernelParam ↔ standardModelBlock x.1 x.2.1 (x.2.2 : ℂ) = 1 := by
  have hz : (x.2.2 : ℂ) ≠ 0 := Units.ne_zero _
  rw [standardModelBlock_kernel _ _ _ hz hA]
  constructor
  · rintro ⟨z, rfl⟩
    exact ⟨rfl, rfl, (mem_rootsOfUnity' 6 _).mp z.property⟩
  · rintro ⟨ha, hb, hz6⟩
    exact ⟨⟨x.2.2, (mem_rootsOfUnity' 6 _).mpr hz6⟩,
      Prod.ext ha.symm (Prod.ext hb.symm rfl)⟩

noncomputable def standardModelKernelEquiv :
    Multiplicative (ZMod 6) ≃* MonoidHom.mrange standardModelKernelParam :=
  by
    have he := zmodCyclicMulEquiv (rootsOfUnity.isCyclic ℂ 6)
    rw [standardModel_six_phases] at he
    exact he.trans (MulEquiv.ofBijective standardModelKernelParam.mrangeRestrict
      ⟨fun _ _ h => standardModelKernelParam_injective (congrArg Subtype.val h),
        standardModelKernelParam.mrangeRestrict_surjective⟩)

end QBDMathlib.Ch17
