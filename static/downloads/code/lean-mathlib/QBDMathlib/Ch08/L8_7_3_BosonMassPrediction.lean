module

public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
public import QBDMathlib.Ch08.Defs

@[expose] public section

namespace QBDMathlib.Ch08

noncomputable def chargedMass (g v : ℝ) : ℝ := (g / 2) * v

theorem charged_mass_linear_density (gAnchor vAnchor : ℝ) {density : ℝ} (hn : 0 ≤ density) :
    chargedMass (gAnchor * Real.sqrt density) (vAnchor * Real.sqrt density) =
      (gAnchor * vAnchor / 2) * density := by
  unfold chargedMass
  rw [show gAnchor * Real.sqrt density / 2 * (vAnchor * Real.sqrt density) =
    (gAnchor * vAnchor / 2) * Real.sqrt density ^ 2 by ring, Real.sq_sqrt hn]

noncomputable def neutralMassSqMatrix (g g' v : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  (v ^ 2 / 4) • !![g ^ 2, -(g * g'); -(g * g'), g' ^ 2]

theorem neutralMassSqMatrix_symm (g g' v : ℝ) : (neutralMassSqMatrix g g' v).IsSymm := by
  ext i j
  fin_cases i <;> fin_cases j <;> rfl

theorem neutralMassSqMatrix_det_zero (g g' v : ℝ) : (neutralMassSqMatrix g g' v).det = 0 := by
  simp [Matrix.det_fin_two, neutralMassSqMatrix]; ring

theorem neutralMassSqMatrix_trace (g g' v : ℝ) :
    (neutralMassSqMatrix g g' v).trace = (v ^ 2 / 4) * (g ^ 2 + g' ^ 2) := by
  simp [Matrix.trace_fin_two, neutralMassSqMatrix]; ring

open scoped Matrix in
theorem photon_massless_eigenvector (g g' v : ℝ) :
    neutralMassSqMatrix g g' v *ᵥ ![g', g] = 0 := by
  funext i
  fin_cases i <;> simp [neutralMassSqMatrix, Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> ring

open scoped Matrix in
theorem z_boson_eigenvector (g g' v : ℝ) :
    neutralMassSqMatrix g g' v *ᵥ ![g, -g'] =
      ((v ^ 2 / 4) * (g ^ 2 + g' ^ 2)) • ![g, -g'] := by
  funext i
  fin_cases i <;> simp [neutralMassSqMatrix, Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> ring

theorem photon_z_orthogonal (g g' : ℝ) : dotProduct ![g', g] ![g, -g'] = 0 := by
  simp [dotProduct, Fin.sum_univ_two]; ring

noncomputable def wBosonMass (g v : ℝ) : ℝ := g * v / 2

noncomputable def zBosonMass (g g' v : ℝ) : ℝ := Real.sqrt (neutralMassSqMatrix g g' v).trace

theorem boson_mass_prediction {g g' v : ℝ} (coupled : 0 < g) (reservoir : 0 < v) :
    wBosonMass g v / zBosonMass g g' v = g / Real.sqrt (g ^ 2 + g' ^ 2) ∧
      wBosonMass g v / zBosonMass g g' v = Real.cos (Real.arctan (g' / g)) := by
  have rootPos : 0 < Real.sqrt (g ^ 2 + g' ^ 2) := by positivity
  have vroot : Real.sqrt (v ^ 2 / 4) = v / 2 := by
    rw [show v ^ 2 / 4 = (v / 2) ^ 2 by ring, Real.sqrt_sq (by positivity)]
  have first : wBosonMass g v / zBosonMass g g' v = g / Real.sqrt (g ^ 2 + g' ^ 2) := by
    unfold wBosonMass zBosonMass
    rw [neutralMassSqMatrix_trace, Real.sqrt_mul (by positivity), vroot]
    field_simp [reservoir.ne', rootPos.ne']
  refine ⟨first, ?_⟩
  rw [first, Real.cos_arctan]
  have inside : (1 + (g' / g) ^ 2) = (g ^ 2 + g' ^ 2) / g ^ 2 := by field_simp
  rw [inside, Real.sqrt_div (by positivity), Real.sqrt_sq coupled.le]
  simp [div_div_eq_mul_div]

theorem neutral_mass_diagonalization (g g' v : ℝ) :
    (neutralMassSqMatrix g g' v).IsSymm ∧ (neutralMassSqMatrix g g' v).det = 0 ∧
    (neutralMassSqMatrix g g' v).trace = (v ^ 2 / 4) * (g ^ 2 + g' ^ 2) ∧
    Matrix.mulVec (neutralMassSqMatrix g g' v) ![g', g] = 0 ∧
    Matrix.mulVec (neutralMassSqMatrix g g' v) ![g, -g'] =
      ((v ^ 2 / 4) * (g ^ 2 + g' ^ 2)) • ![g, -g'] ∧
    dotProduct ![g', g] ![g, -g'] = 0 :=
  ⟨neutralMassSqMatrix_symm g g' v, neutralMassSqMatrix_det_zero g g' v,
    neutralMassSqMatrix_trace g g' v, photon_massless_eigenvector g g' v,
    z_boson_eigenvector g g' v, photon_z_orthogonal g g'⟩

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.charged_mass_linear_density
#print axioms QBDMathlib.Ch08.boson_mass_prediction
#print axioms QBDMathlib.Ch08.neutral_mass_diagonalization
#print axioms QBDMathlib.Ch08.photon_massless_eigenvector
#print axioms QBDMathlib.Ch08.z_boson_eigenvector
