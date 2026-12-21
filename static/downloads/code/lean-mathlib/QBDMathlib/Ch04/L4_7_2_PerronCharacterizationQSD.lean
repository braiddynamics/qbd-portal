module

public import QBDMathlib.Ch04.PerronExistence

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

open Matrix
open scoped Matrix

variable {X : Type*} [Fintype X]

/-- Perron-Frobenius input for a finite active class, with its left vector normalized. -/
structure PerronData (Q : Matrix X X ℝ) (root : ℝ) where
  left : FiniteLaw X
  left_pos : ∀ x, 0 < left.weight x
  right : X → ℝ
  right_pos : ∀ x, 0 < right x
  left_eigen : left.weight ᵥ* Q = root • left.weight
  right_eigen : Q *ᵥ right = root • right
  left_simple : ∀ v : X → ℝ, v ᵥ* Q = root • v → v = mass v • left.weight

theorem mass_smul (r : ℝ) (v : X → ℝ) : mass (r • v) = r * mass v := by
  simp [mass, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]

theorem dot_positive (p : FiniteLaw X) (r : X → ℝ) (positive : ∀ x, 0 < r x) :
    0 < p.weight ⬝ᵥ r := by
  classical
  have somePositive : ∃ x, 0 < p.weight x := by
    by_contra! none
    have allZero (x : X) : p.weight x = 0 := le_antisymm (none x) (p.nonneg x)
    have := p.total
    simp [allZero] at this
  obtain ⟨x, hx⟩ := somePositive
  exact (mul_pos hx (positive x)).trans_le
    (Finset.single_le_sum (fun y _ => mul_nonneg (p.nonneg y) (positive y).le) (Finset.mem_univ x))

theorem qsd_iff_perron (Q : Matrix X X ℝ) {root : ℝ} (positive : 0 < root)
    (data : PerronData Q root) (p : FiniteLaw X) :
    QuasiStationary Q p ↔ p.weight = data.left.weight := by
  constructor
  · rintro ⟨survival, fixed⟩
    let a := mass (p.weight ᵥ* Q)
    have eigen : p.weight ᵥ* Q = a • p.weight := by
      funext x
      have atX := congrFun fixed x
      change (p.weight ᵥ* Q) x / a = p.weight x at atX
      simpa [Pi.smul_apply, smul_eq_mul, mul_comm] using (div_eq_iff (ne_of_gt survival)).mp atX
    have dot : (p.weight ᵥ* Q) ⬝ᵥ data.right = p.weight ⬝ᵥ (Q *ᵥ data.right) :=
      (Matrix.dotProduct_mulVec _ _ _).symm
    rw [eigen, data.right_eigen, smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul] at dot
    have rootEq := mul_right_cancel₀ (dot_positive p data.right data.right_pos).ne' dot
    have one : mass p.weight = 1 := p.total
    simpa [one] using data.left_simple p.weight (rootEq ▸ eigen)
  · intro eq
    have eigen : p.weight ᵥ* Q = root • p.weight := by rw [eq, data.left_eigen]
    have survival : mass (p.weight ᵥ* Q) = root := by
      rw [eigen, mass_smul, show mass p.weight = 1 from p.total, mul_one]
    refine ⟨survival.symm ▸ positive, ?_⟩
    funext x
    unfold conditioned
    rw [survival, eigen]
    simp [Pi.smul_apply, smul_eq_mul, positive.ne']

theorem irreducible_perron_data [Nonempty X] [DecidableEq X]
    (Q : Matrix X X ℝ) (irr : Q.IsIrreducible) :
    ∃ (root : ℝ) (data : PerronData Q root), 0 < root ∧
      data.left.weight ⬝ᵥ data.right = 1 := by
  obtain ⟨root, ν, root₀, ν₀, left⟩ := irreducible_left_eigen Q irr
  obtain ⟨s, right, _, right₀, eigen⟩ := irreducible_left_eigen Qᵀ irr.transpose
  rw [Matrix.vecMul_transpose] at eigen
  have pairing : root * (ν.weight ⬝ᵥ right.weight) = s * (ν.weight ⬝ᵥ right.weight) := by
    have eq := (Matrix.dotProduct_mulVec ν.weight Q right.weight).symm
    simpa only [left, eigen, smul_dotProduct, dotProduct_smul, smul_eq_mul] using eq
  have overlap := dot_positive ν right.weight right₀
  have same := mul_right_cancel₀ overlap.ne' pairing
  subst s
  let r := (ν.weight ⬝ᵥ right.weight)⁻¹ • right.weight
  have rpos (i : X) : 0 < r i := mul_pos (inv_pos.mpr overlap) (right₀ i)
  have reigen : Q *ᵥ r = root • r := by
    unfold r
    rw [Matrix.mulVec_smul, eigen, smul_smul, smul_smul, mul_comm]
  refine ⟨root, ⟨ν, ν₀, r, rpos, left, reigen,
    fun v h => irreducible_left_eigenvector_simple Q irr ν ν₀ v root left h⟩, root₀, ?_⟩
  change ν.weight ⬝ᵥ r = 1
  rw [show r = (ν.weight ⬝ᵥ right.weight)⁻¹ • right.weight from rfl, dotProduct_smul,
    smul_eq_mul, inv_mul_cancel₀ overlap.ne']

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.mass_smul
#print axioms QBDMathlib.Ch04.dot_positive
#print axioms QBDMathlib.Ch04.qsd_iff_perron
#print axioms QBDMathlib.Ch04.irreducible_perron_data
