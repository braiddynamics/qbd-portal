module

public import QBDMathlib.Ch10.Defs

@[expose] public section

namespace QBDMathlib.Ch10

noncomputable section

open Matrix
open Complex

attribute [local instance 100] LieRing.ofAssociativeRing

def iX : LogicalMatrix := I • σX
def iY : LogicalMatrix := I • σY
def iZ : LogicalMatrix := I • σZ

theorem iX_mem_su2 : iX ∈ su2 := by
  rw [mem_su2]
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [iX, σX]
  · simp [iX, σX, Matrix.trace, Fin.sum_univ_two]

theorem iY_mem_su2 : iY ∈ su2 := by
  rw [mem_su2]
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [iY, σY, I_mul_I]
  · simp [iY, σY, Matrix.trace, Fin.sum_univ_two]

theorem iZ_mem_su2 : iZ ∈ su2 := by
  rw [mem_su2]
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [iZ, σZ]
  · simp [iZ, σZ, Matrix.trace, Fin.sum_univ_two]

theorem pauli_control_bracket : ⁅iX, iZ⁆ = (2 : ℝ) • iY := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [iX, iY, iZ, σX, σY, σZ, LieRing.of_associative_ring_bracket,
      Matrix.mul_apply, Fin.sum_univ_two, Complex.I_mul_I, Complex.real_smul]

def su2Coord (a : LogicalMatrix) : Fin 3 → ℝ :=
  ![(a 0 1).im, (a 0 1).re, (a 0 0).im]

def su2Synth (v : Fin 3 → ℝ) : LogicalMatrix :=
  v 0 • iX + v 1 • iY + v 2 • iZ

theorem su2_reconstruct (a : LogicalMatrix) (ha : a ∈ su2) :
    su2Synth (su2Coord a) = a := by
  obtain ⟨hs, ht⟩ := (mem_su2 a).mp ha
  have hre (i j : Fin 2) : (a j i).re = -(a i j).re := by
    simpa using congrArg Complex.re (congrFun (congrFun hs i) j)
  have him (i j : Fin 2) : (a j i).im = (a i j).im := by
    have h := congrArg Complex.im (congrFun (congrFun hs i) j)
    simpa using h
  have htrace : (a 0 0).im + (a 1 1).im = 0 := by
    simpa [Matrix.trace, Fin.sum_univ_two] using congrArg Complex.im ht
  have h00 := hre 0 0
  have h11 := hre 1 1
  have h10 := hre 0 1
  have h10i := him 0 1
  ext i j
  fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
    simp [su2Synth, su2Coord, iX, iY, iZ, σX, σY, σZ, Complex.I_mul_I,
      Complex.real_smul, Complex.mul_re, Complex.mul_im] <;> linarith

theorem su2_coords_synth (v : Fin 3 → ℝ) : su2Coord (su2Synth v) = v := by
  ext i
  fin_cases i <;>
    simp [su2Synth, su2Coord, iX, iY, iZ, σX, σY, σZ, Complex.I_mul_I,
      Complex.real_smul, Complex.mul_re, Complex.mul_im]

def su2Coordinates : su2 ≃ₗ[ℝ] (Fin 3 → ℝ) where
  toFun a := su2Coord a.val
  invFun v := ⟨su2Synth v,
    su2.add_mem (su2.add_mem (su2.smul_mem _ iX_mem_su2) (su2.smul_mem _ iY_mem_su2))
      (su2.smul_mem _ iZ_mem_su2)⟩
  left_inv a := Subtype.ext (su2_reconstruct a.val a.property)
  right_inv := su2_coords_synth
  map_add' a b := by
    ext i
    fin_cases i <;> simp [su2Coord]
  map_smul' r a := by
    ext i
    fin_cases i <;> simp [su2Coord, Complex.real_smul, Complex.mul_re, Complex.mul_im]

theorem su2_finrank : Module.finrank ℝ su2 = 3 := by
  simpa using su2Coordinates.finrank_eq

def generatedControls (α β : ℝ) : LieSubalgebra ℝ LogicalMatrix :=
  LieSubalgebra.lieSpan ℝ LogicalMatrix
    {I • (α • σX), I • (β • σZ)}

theorem generated_controls_eq_su2 (α β : ℝ) (ha : α ≠ 0) (hb : β ≠ 0) :
    generatedControls α β = su2 := by
  have hx : I • (α • σX) = α • iX := smul_comm _ _ _
  have hz : I • (β • σZ) = β • iZ := smul_comm _ _ _
  rw [generatedControls, hx, hz]
  let L := LieSubalgebra.lieSpan ℝ LogicalMatrix {α • iX, β • iZ}
  change L = su2
  have mx : α • iX ∈ L := LieSubalgebra.subset_lieSpan (by simp)
  have mz : β • iZ ∈ L := LieSubalgebra.subset_lieSpan (by simp)
  have ix : iX ∈ L := by
    simpa [smul_smul, inv_mul_cancel₀ ha] using L.smul_mem α⁻¹ mx
  have iz : iZ ∈ L := by
    simpa [smul_smul, inv_mul_cancel₀ hb] using L.smul_mem β⁻¹ mz
  have iy : iY ∈ L := by
    have h := L.lie_mem ix iz
    rw [pauli_control_bracket] at h
    simpa [smul_smul] using L.smul_mem (2 : ℝ)⁻¹ h
  apply le_antisymm
  · apply LieSubalgebra.lieSpan_le.mpr
    intro a ha
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at ha
    rcases ha with rfl | rfl
    · exact su2.smul_mem _ iX_mem_su2
    · exact su2.smul_mem _ iZ_mem_su2
  · intro a ha
    rw [← su2_reconstruct a ha]
    exact L.add_mem (L.add_mem (L.smul_mem _ ix) (L.smul_mem _ iy)) (L.smul_mem _ iz)

theorem generated_controls_finrank (α β : ℝ) (ha : α ≠ 0) (hb : β ≠ 0) :
    Module.finrank ℝ (generatedControls α β) = 3 := by
  rw [generated_controls_eq_su2 α β ha hb, su2_finrank]

/-- The extension of a logical control by zero outside the encoded subspace. -/
def encodedControl [Fintype N] (W : Matrix N (Fin 2) ℂ) (A : LogicalMatrix) :
    Matrix N N ℂ := W * A * W.conjTranspose

theorem encoded_control_restriction [Fintype N] (W : Matrix N (Fin 2) ℂ)
    (hW : W.conjTranspose * W = 1) (A : LogicalMatrix) :
    encodedControl W A * W = W * A := by
  simp [encodedControl, Matrix.mul_assoc, hW]

theorem encoded_control_preserves_code_and_writhe [Fintype N] [DecidableEq N]
    (W : Matrix N (Fin 2) ℂ) (hW : W.conjTranspose * W = 1)
    (T : Matrix N N ℂ) (hT : T * W = (-3 : ℂ) • W) (A : LogicalMatrix) :
    (1 - W * W.conjTranspose) * (encodedControl W A * W) = 0 ∧
    T * (encodedControl W A * W) = (-3 : ℂ) • (encodedControl W A * W) := by
  rw [encoded_control_restriction W hW]
  constructor
  · rw [Matrix.sub_mul, Matrix.one_mul, Matrix.mul_assoc, ← Matrix.mul_assoc W.conjTranspose, hW, Matrix.one_mul, sub_self]
  · rw [← Matrix.mul_assoc, hT, Matrix.smul_mul]

end

end QBDMathlib.Ch10
