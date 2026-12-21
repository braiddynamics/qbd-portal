module

public import QBDMathlib.Ch07.L7_3_8_LowComplexityLeptonSpectrum
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Fintype.Perm
public import Mathlib.Tactic.FinCases

@[expose] public section

open QBD.Ch07

namespace QBDMathlib.Ch07

def triplet (a b c : Int) : WritheVector := ![a, b, c]

def unitOrbit (sign : Int) : List WritheVector :=
  [triplet sign 0 0, triplet 0 sign 0, triplet 0 0 sign]

def mixedOrbit (sign : Int) : List WritheVector :=
  [triplet (-sign) sign sign, triplet sign (-sign) sign, triplet sign sign (-sign)]

def twoUnitOrbit (sign : Int) : List WritheVector :=
  [triplet 0 sign sign, triplet sign 0 sign, triplet sign sign 0]

def UnitCapped (w : WritheVector) : Prop := ∀ i, (w i).natAbs ≤ 1

private theorem vector_eq (u v : WritheVector) :
    u = v ↔ u 0 = v 0 ∧ u 1 = v 1 ∧ u 2 = v 2 := by
  constructor
  · rintro rfl
    exact ⟨rfl, rfl, rfl⟩
  · rintro ⟨h₀, h₁, h₂⟩
    funext i
    fin_cases i
    · exact h₀
    · exact h₁
    · exact h₂

private theorem unit_values (w : WritheVector) (cap : UnitCapped w) (i : Fin 3) :
    w i = -1 ∨ w i = 0 ∨ w i = 1 := by
  have h := cap i
  omega

/-- Total writhe of magnitude one has exactly the single-unit and mixed-sign orbits. -/
theorem capped_unit_writhe_orbits (w : WritheVector) {s : Int} (sign : s = 1 ∨ s = -1) :
    (UnitCapped w ∧ totalWrithe w = s) ↔ w ∈ unitOrbit s ∨ w ∈ mixedOrbit s := by
  constructor
  · rintro ⟨cap, total⟩
    rcases sign with rfl | rfl <;>
      rcases unit_values w cap 0 with h₀ | h₀ | h₀ <;>
      rcases unit_values w cap 1 with h₁ | h₁ | h₁ <;>
      rcases unit_values w cap 2 with h₂ | h₂ | h₂ <;>
      simp [totalWrithe, h₀, h₁, h₂] at total <;>
      simp [unitOrbit, mixedOrbit, vector_eq, triplet, h₀, h₁, h₂]
  · intro member
    simp only [unitOrbit, mixedOrbit, List.mem_cons, List.not_mem_nil, or_false] at member
    rcases sign with rfl | rfl <;>
      rcases member with (rfl | rfl | rfl) | (rfl | rfl | rfl) <;>
      refine ⟨?_, rfl⟩ <;> intro i <;> fin_cases i <;> decide

/-- Total writhe of magnitude two has exactly the two-unit orbit. -/
theorem capped_two_writhe_orbit (w : WritheVector) {s : Int} (sign : s = 1 ∨ s = -1) :
    (UnitCapped w ∧ totalWrithe w = 2 * s) ↔ w ∈ twoUnitOrbit s := by
  constructor
  · rintro ⟨cap, total⟩
    rcases sign with rfl | rfl <;>
      rcases unit_values w cap 0 with h₀ | h₀ | h₀ <;>
      rcases unit_values w cap 1 with h₁ | h₁ | h₁ <;>
      rcases unit_values w cap 2 with h₂ | h₂ | h₂ <;>
      simp [totalWrithe, h₀, h₁, h₂] at total <;>
      simp [twoUnitOrbit, vector_eq, triplet, h₀, h₁, h₂]
  · intro member
    simp only [twoUnitOrbit, List.mem_cons, List.not_mem_nil, or_false] at member
    rcases sign with rfl | rfl <;> rcases member with rfl | rfl | rfl <;>
      refine ⟨?_, rfl⟩ <;> intro i <;> fin_cases i <;> decide

theorem capped_unit_minimum (w : WritheVector) {s : Int} (sign : s = 1 ∨ s = -1)
    (cap : UnitCapped w) (total : totalWrithe w = s) :
    (w ∈ unitOrbit s ∧ writheComplexity w = 1) ∨
      (w ∈ mixedOrbit s ∧ writheComplexity w = 3) := by
  obtain one | many := (capped_unit_writhe_orbits w sign).mp ⟨cap, total⟩
  · refine .inl ⟨one, ?_⟩
    simp only [unitOrbit, List.mem_cons, List.not_mem_nil, or_false] at one
    rcases sign with rfl | rfl <;> rcases one with rfl | rfl | rfl <;> rfl
  · refine .inr ⟨many, ?_⟩
    simp only [mixedOrbit, List.mem_cons, List.not_mem_nil, or_false] at many
    rcases sign with rfl | rfl <;> rcases many with rfl | rfl | rfl <;> rfl

theorem fractional_quark_charges :
    charge (triplet (-1) 0 0) = -1 / 3 ∧ charge (triplet 1 1 0) = 2 / 3 ∧
    charge (triplet 1 0 0) = 1 / 3 ∧ charge (triplet (-1) (-1) 0) = -2 / 3 := by
  norm_num [charge, totalWrithe, triplet]

theorem two_unit_complexity (w : WritheVector) {s : Int} (sign : s = 1 ∨ s = -1)
    (member : w ∈ twoUnitOrbit s) : writheComplexity w = 2 := by
  simp only [twoUnitOrbit, List.mem_cons, List.not_mem_nil, or_false] at member
  rcases sign with rfl | rfl <;> rcases member with rfl | rfl | rfl <;> rfl

/-- Quadratic torsional energy in units of the per-ribbon twist cost. -/
def quadEnergy (w : WritheVector) : Nat := ∑ i : Fin 3, (w i).natAbs ^ 2

private theorem abs_total_le_complexity (w : WritheVector) :
    (totalWrithe w).natAbs ≤ writheComplexity w := by
  unfold totalWrithe writheComplexity
  have h₁ := Int.natAbs_add_le (w 0) (w 1)
  have h₂ := Int.natAbs_add_le (w 0 + w 1) (w 2)
  omega

private theorem nat_le_square (n : Nat) : n ≤ n ^ 2 := by
  cases n with
  | zero => exact le_rfl
  | succ n =>
    simpa only [pow_two, Nat.mul_one] using
      Nat.mul_le_mul_left (n + 1) (Nat.succ_le_succ (Nat.zero_le n))

private theorem complexity_le_quadEnergy (w : WritheVector) :
    writheComplexity w ≤ quadEnergy w := by
  unfold writheComplexity quadEnergy
  rw [Fin.sum_univ_three]
  have h₀ := nat_le_square (w 0).natAbs
  have h₁ := nat_le_square (w 1).natAbs
  have h₂ := nat_le_square (w 2).natAbs
  omega

private theorem cap_of_linear_cost_one {w : WritheVector} (cost : writheComplexity w = 1) :
    UnitCapped w := by
  intro i
  have term : (w i).natAbs ≤ ∑ j : Fin 3, (w j).natAbs :=
    Finset.single_le_sum (f := fun j : Fin 3 => (w j).natAbs)
      (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)
  rw [Fin.sum_univ_three] at term
  exact term.trans (by simpa only [writheComplexity] using cost.le)

private theorem cap_of_quad_cost_le_two {w : WritheVector} (cost : quadEnergy w ≤ 2) :
    UnitCapped w := by
  intro i
  have term : (w i).natAbs ^ 2 ≤ quadEnergy w :=
    Finset.single_le_sum (f := fun j : Fin 3 => (w j).natAbs ^ 2)
      (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)
  by_contra tooLarge
  have square := Nat.pow_le_pow_left (show 2 ≤ (w i).natAbs by omega) 2
  omega

private theorem quad_eq_linear_of_capped (w : WritheVector) (cap : UnitCapped w) :
    quadEnergy w = writheComplexity w := by
  have square (i : Fin 3) : (w i).natAbs ^ 2 = (w i).natAbs := by
    have bound := cap i
    have h : (w i).natAbs = 0 ∨ (w i).natAbs = 1 := by omega
    rcases h with h | h <;> rw [h] <;> decide
  simp only [quadEnergy, Fin.sum_univ_three, square, writheComplexity]

theorem global_unit_writhe_min_complexity (w : WritheVector) {s : Int}
    (sign : s = 1 ∨ s = -1) (total : totalWrithe w = s) :
    1 ≤ writheComplexity w ∧ (writheComplexity w = 1 ↔ w ∈ unitOrbit s) := by
  have lower := abs_total_le_complexity w
  rw [total, show s.natAbs = 1 by rcases sign with rfl | rfl <;> rfl] at lower
  refine ⟨lower, ?_, ?_⟩
  · intro cost
    obtain ⟨one, _⟩ | ⟨_, mixedCost⟩ :=
      capped_unit_minimum w sign (cap_of_linear_cost_one cost) total
    · exact one
    · omega
  · intro member
    simp only [unitOrbit, List.mem_cons, List.not_mem_nil, or_false] at member
    rcases sign with rfl | rfl <;> rcases member with rfl | rfl | rfl <;> rfl

theorem global_unit_writhe_min_quad (w : WritheVector) {s : Int}
    (sign : s = 1 ∨ s = -1) (total : totalWrithe w = s) :
    1 ≤ quadEnergy w ∧ (quadEnergy w = 1 ↔ w ∈ unitOrbit s) := by
  have lin := global_unit_writhe_min_complexity w sign total
  have lower := le_trans lin.1 (complexity_le_quadEnergy w)
  refine ⟨lower, ?_, ?_⟩
  · intro cost
    have cap := cap_of_quad_cost_le_two (w := w) (by omega)
    exact lin.2.mp ((quad_eq_linear_of_capped w cap).symm.trans cost)
  · intro member
    have cost := lin.2.mpr member
    exact (quad_eq_linear_of_capped w (cap_of_linear_cost_one cost)).trans cost

theorem global_two_writhe_min_quad (w : WritheVector) {s : Int}
    (sign : s = 1 ∨ s = -1) (total : totalWrithe w = 2 * s) :
    2 ≤ quadEnergy w ∧ (quadEnergy w = 2 ↔ w ∈ twoUnitOrbit s) := by
  have lower := abs_total_le_complexity w
  rw [total, show (2 * s).natAbs = 2 by rcases sign with rfl | rfl <;> rfl] at lower
  refine ⟨le_trans lower (complexity_le_quadEnergy w), ?_, ?_⟩
  · intro cost
    exact (capped_two_writhe_orbit w sign).mp
      ⟨cap_of_quad_cost_le_two (w := w) (by omega), total⟩
  · intro member
    have cap := ((capped_two_writhe_orbit w sign).mpr member).1
    exact (quad_eq_linear_of_capped w cap).trans (two_unit_complexity w sign member)

theorem double_coordinate_costs {s : Int} (sign : s = 1 ∨ s = -1) :
    writheComplexity (triplet (2 * s) 0 0) = 2 ∧ quadEnergy (triplet (2 * s) 0 0) = 4 := by
  rcases sign with rfl | rfl <;> norm_num [writheComplexity, quadEnergy, Fin.sum_univ_three, triplet]

/-- The finite set of relabelings by all permutations of the three ribbons. -/
noncomputable def s3Orbit (w : WritheVector) : Finset WritheVector := by
  classical
  exact Finset.univ.image (fun σ : Equiv.Perm (Fin 3) => permute σ w)

private theorem mem_s3Orbit {w v : WritheVector} :
    v ∈ s3Orbit w ↔ ∃ σ : Equiv.Perm (Fin 3), permute σ w = v := by
  classical
  simp [s3Orbit]

theorem singlet_orbit_card (k : Int) : (s3Orbit (uniform k)).card = 1 := by
  classical
  have same : s3Orbit (uniform k) = {uniform k} := by
    ext v
    rw [mem_s3Orbit, Finset.mem_singleton]
    exact ⟨fun ⟨_, h⟩ => h.symm, fun h => ⟨Equiv.refl _, h.symm⟩⟩
  rw [same, Finset.card_singleton]

private def markedRibbon (marked common : Int) (i : Fin 3) : WritheVector :=
  fun j => if j = i then marked else common

private theorem permute_markedRibbon (σ : Equiv.Perm (Fin 3)) (marked common : Int) (i : Fin 3) :
    permute σ (markedRibbon marked common i) = markedRibbon marked common (σ i) := by
  funext j
  simp [permute, markedRibbon, Equiv.symm_apply_eq]

private theorem marked_ribbon_orbit_card {marked common : Int} (different : marked ≠ common)
    (i : Fin 3) : (s3Orbit (markedRibbon marked common i)).card = 3 := by
  classical
  have same : s3Orbit (markedRibbon marked common i) =
      Finset.univ.image (markedRibbon marked common) := by
    ext w
    simp only [mem_s3Orbit, Finset.mem_image, Finset.mem_univ, true_and]
    constructor
    · rintro ⟨σ, rfl⟩
      exact ⟨σ i, (permute_markedRibbon σ marked common i).symm⟩
    · rintro ⟨j, rfl⟩
      refine ⟨Equiv.swap i j, ?_⟩
      rw [permute_markedRibbon, Equiv.swap_apply_left]
  have injective : Function.Injective (markedRibbon marked common) := by
    intro a b h
    by_contra unequal
    have value := congrFun h a
    exact different (by simpa [markedRibbon, unequal] using value)
  rw [same, Finset.card_image_of_injective _ injective]
  simp

theorem unit_orbit_card {s : Int} (hs : s = 1 ∨ s = -1) (w : WritheVector)
    (hw : w ∈ unitOrbit s) : (s3Orbit w).card = 3 := by
  have different : s ≠ 0 := by omega
  obtain ⟨i, rfl⟩ : ∃ i, w = markedRibbon s 0 i := by
    simp only [unitOrbit, List.mem_cons, List.not_mem_nil, or_false] at hw
    rcases hw with rfl | rfl | rfl
    · exact ⟨0, (vector_eq _ _).2 (by simp [markedRibbon, triplet])⟩
    · exact ⟨1, (vector_eq _ _).2 (by simp [markedRibbon, triplet])⟩
    · exact ⟨2, (vector_eq _ _).2 (by simp [markedRibbon, triplet])⟩
  exact marked_ribbon_orbit_card different i

theorem two_unit_orbit_card {s : Int} (hs : s = 1 ∨ s = -1) (w : WritheVector)
    (hw : w ∈ twoUnitOrbit s) : (s3Orbit w).card = 3 := by
  have different : 0 ≠ s := by omega
  obtain ⟨i, rfl⟩ : ∃ i, w = markedRibbon 0 s i := by
    simp only [twoUnitOrbit, List.mem_cons, List.not_mem_nil, or_false] at hw
    rcases hw with rfl | rfl | rfl
    · exact ⟨0, (vector_eq _ _).2 (by simp [markedRibbon, triplet])⟩
    · exact ⟨1, (vector_eq _ _).2 (by simp [markedRibbon, triplet])⟩
    · exact ⟨2, (vector_eq _ _).2 (by simp [markedRibbon, triplet])⟩
  exact marked_ribbon_orbit_card different i

def shiftPlusOne (w : WritheVector) : WritheVector := fun i => w i + 1

theorem shiftPlusOne_lepton_doublet : shiftPlusOne (uniform (-1)) = uniform 0 := rfl

theorem shiftPlusOne_quark_doublet (w : WritheVector) :
    w ∈ unitOrbit (-1) ↔ shiftPlusOne w ∈ twoUnitOrbit 1 := by
  simp only [unitOrbit, twoUnitOrbit, List.mem_cons, List.not_mem_nil, or_false, vector_eq]
  simp [shiftPlusOne, triplet]
  omega

def conjugate (w : WritheVector) : WritheVector := fun i => -w i

theorem quadEnergy_conjugate (w : WritheVector) :
    quadEnergy (conjugate w) = quadEnergy w := by
  simp [quadEnergy, conjugate]

theorem s3Orbit_card_conjugate (w : WritheVector) :
    (s3Orbit (conjugate w)).card = (s3Orbit w).card := by
  let embed : WritheVector ↪ WritheVector :=
    ⟨conjugate, fun a b h => funext fun i => neg_injective (congrFun h i)⟩
  have same : s3Orbit (conjugate w) = (s3Orbit w).map embed := by
    ext v
    simp only [mem_s3Orbit, Finset.mem_map]
    constructor
    · rintro ⟨σ, rfl⟩
      exact ⟨permute σ w, ⟨σ, rfl⟩, rfl⟩
    · rintro ⟨_, ⟨σ, rfl⟩, rfl⟩
      exact ⟨σ, rfl⟩
  rw [same, Finset.card_map]

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.global_unit_writhe_min_complexity
#print axioms QBDMathlib.Ch07.global_unit_writhe_min_quad
#print axioms QBDMathlib.Ch07.global_two_writhe_min_quad
#print axioms QBDMathlib.Ch07.unit_orbit_card
#print axioms QBDMathlib.Ch07.two_unit_orbit_card
