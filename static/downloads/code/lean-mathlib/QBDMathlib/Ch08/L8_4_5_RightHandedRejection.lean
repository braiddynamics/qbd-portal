module

public import Mathlib.Algebra.Group.Submonoid.Basic
public import QBDMathlib.Ch08.T8_1_1_LieAlgebraGenerator
public import Mathlib.Analysis.SpecialFunctions.Exp
public import QBDMathlib.Ch08.Defs

@[expose] public section

namespace QBDMathlib.Ch08

noncomputable def leftProjector : CMat 2 := E 1 1
noncomputable def rightProjector : CMat 2 := E 0 0

theorem chiral_projectors :
    leftProjector * leftProjector = leftProjector ∧
    rightProjector * rightProjector = rightProjector ∧
    leftProjector * rightProjector = 0 := by
  simp [leftProjector, rightProjector, E]

noncomputable def rightSurvival (p radius : ℝ) : ℝ := (1 - p) + p * Real.exp (-radius)

theorem right_handed_rejection {p radius : ℝ}
    (prob : 0 ≤ p) (distance : 0 ≤ radius) :
    1 - rightSurvival p radius = p * (1 - Real.exp (-radius)) ∧
      0 ≤ 1 - rightSurvival p radius ∧ 1 - rightSurvival p radius ≤ p := by
  have factor : 0 ≤ 1 - Real.exp (-radius) := by
    apply sub_nonneg.mpr
    rw [← Real.exp_zero]
    exact Real.exp_le_exp.mpr (neg_nonpos.mpr distance)
  have expand : 1 - rightSurvival p radius = p * (1 - Real.exp (-radius)) := by
    unfold rightSurvival
    ring
  rw [expand]
  exact ⟨rfl, mul_nonneg prob factor,
    (mul_le_mul_of_nonneg_left (sub_le_self _ (Real.exp_nonneg _)) prob).trans_eq (mul_one _)⟩

open Filter
open scoped Topology Matrix.Norms.L2Operator

noncomputable def chiralLeft4 : CMat 4 := E 0 0 + E 1 1
noncomputable def chiralRight4 : CMat 4 := E 2 2 + E 3 3

def embedLeft (A : CMat 2) : CMat 4 :=
  !![A 0 0, A 0 1, 0, 0; A 1 0, A 1 1, 0, 0; 0, 0, 0, 0; 0, 0, 0, 0]

theorem chiral_block_projectors :
    chiralLeft4 * chiralLeft4 = chiralLeft4 ∧ chiralRight4 * chiralRight4 = chiralRight4 ∧
    chiralLeft4 * chiralRight4 = 0 ∧ chiralLeft4 + chiralRight4 = 1 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp [chiralLeft4, add_mul, mul_add]
  · simp [chiralRight4, add_mul, mul_add]
  · simp [chiralLeft4, chiralRight4, add_mul, mul_add]
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [chiralLeft4, chiralRight4, E_apply]

theorem embedLeft_skew_trace {A : CMat 2} (h : A ∈ su 2) : embedLeft A ∈ su 4 := by
  rw [mem_su_iff] at h ⊢
  constructor
  · ext i j
    have entry (a b : Fin 2) : star (A b a) = -A a b := congrFun (congrFun h.1 a) b
    fin_cases i <;> fin_cases j <;> simp [embedLeft, Matrix.conjTranspose_apply, entry]
  · simpa [Matrix.trace, Fin.sum_univ_succ, embedLeft] using h.2

theorem embedLeft_right_annihilation (A : CMat 2) :
    embedLeft A * chiralRight4 = 0 ∧ chiralRight4 * embedLeft A = 0 := by
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, embedLeft, chiralRight4, E_apply]

theorem embedLeft_exp_right_fixed (A : CMat 2) (t : ℝ) :
    NormedSpace.exp (t • embedLeft A) * chiralRight4 = chiralRight4 := by
  let _ : NormedAlgebra ℚ (CMat 4) := .restrictScalars ℚ ℂ (CMat 4)
  let f (x : ℝ) := NormedSpace.exp (x • embedLeft A) * chiralRight4
  have d (x : ℝ) : HasDerivAt f 0 x := by
    have hd := (hasDerivAt_exp_smul_const (embedLeft A) x).mul_const chiralRight4
    simpa [f, mul_assoc, (embedLeft_right_annihilation A).1] using hd
  simpa [f, NormedSpace.exp_zero] using
    is_const_of_deriv_eq_zero (fun x => (d x).differentiableAt) (fun x => (d x).deriv) t 0

theorem right_survival_tendsto (p : ℝ) :
    Tendsto (rightSurvival p) atTop (𝓝 (1 - p)) := by
  change Tendsto (fun x => (1 - p) + p * Real.exp (-x)) atTop (𝓝 (1 - p))
  have h := (Real.tendsto_exp_neg_atTop_nhds_zero.const_mul p).const_add (1 - p)
  rwa [mul_zero, add_zero] at h

theorem right_survival_full_decay : Tendsto (rightSurvival 1) atTop (𝓝 0) := by
  simpa using right_survival_tendsto 1

/-- The generated transformations include every real flow time, hence also the inverse
of each generating transformation. -/
noncomputable def embeddedWeakGroup : Submonoid (CMat 4) :=
  Submonoid.closure (Set.range fun p : su 2 × ℝ => NormedSpace.exp (p.2 • embedLeft p.1))

theorem embeddedWeakGroup_right_singlet {U : CMat 4} (h : U ∈ embeddedWeakGroup) :
    U ∈ unitary (CMat 4) ∧ U * chiralRight4 = chiralRight4 := by
  apply Submonoid.closure_induction (motive := fun U _ =>
    U ∈ unitary (CMat 4) ∧ U * chiralRight4 = chiralRight4) _ _ _ h
  · rintro _ ⟨⟨A, t⟩, rfl⟩
    have skew := (mem_su_iff.mp (embedLeft_skew_trace A.property)).1
    exact ⟨(matrix_exponential_flow _ skew).2.1 t, embedLeft_exp_right_fixed A t⟩
  · exact ⟨(unitary (CMat 4)).one_mem, one_mul _⟩
  · intro A B _ _ hA hB
    exact ⟨(unitary (CMat 4)).mul_mem hA.1 hB.1, by rw [mul_assoc, hB.2, hA.2]⟩

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.chiral_block_projectors
#print axioms QBDMathlib.Ch08.embedLeft_right_annihilation
#print axioms QBDMathlib.Ch08.embeddedWeakGroup_right_singlet
#print axioms QBDMathlib.Ch08.right_survival_tendsto
#print axioms QBDMathlib.Ch08.right_survival_full_decay
