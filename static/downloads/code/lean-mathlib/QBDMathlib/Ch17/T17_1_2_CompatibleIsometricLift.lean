module

public import QBDMathlib.Ch17.L17_1_3_InputGramBlocks
public import QBDMathlib.Ch17.L17_1_4_SuccessorEffect
public import QBDMathlib.Ch17.L17_1_5_HermitianDetermination

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped InnerProductSpace ComplexOrder
noncomputable section

variable {G Y D H : Type*} [Fintype Y] [Fintype D] [Fintype H]
  [DecidableEq G] [DecidableEq Y] [DecidableEq D] [DecidableEq H]

private theorem scalar_ray (p : ℝ) (ψ : EuclideanSpace ℂ D) (hψ : ‖ψ‖ = 1) :
    ⟪((p : ℂ) • (1 : Operator D)).toEuclideanLin ψ, ψ⟫_ℂ = (p : ℂ) := by
  have hi : (1 : Operator D).toEuclideanLin = LinearMap.id := Matrix.toLpLin_one 2
  rw [map_smul, hi, LinearMap.smul_apply, LinearMap.id_apply, inner_smul_left,
    inner_self_eq_norm_sq_to_K, hψ]
  simp

theorem compatible_isometric_lift (P : Table G Y) (B : Branches G Y D H) :
    Compatible P B ↔ GramLaw B ∧ WeightLaw P B := by
  rw [Compatible, assembled_isometry_iff]
  apply and_congr_right
  intro _
  constructor
  · intro hp g y
    have hh : ((P.p g y : ℂ) • (1 : Operator D)).IsHermitian := by
      simp [Matrix.IsHermitian]
    rw [← successor_effect]
    apply hermitian_determination _ hh
    · intro ψ hψ
      rw [effect_probability, hp g y ψ hψ, scalar_ray _ _ hψ]
    · rw [successor_effect]
      exact (posSemidef_conjTranspose_mul_self _).isHermitian
  · intro hw g y ψ hψ
    apply Complex.ofReal_injective
    rw [← effect_probability, successor_effect, hw g y, scalar_ray _ _ hψ]

/-- Apply the criterion to the coherent sum over all accepted preimages. -/
theorem event_compatibility {Edge Ξ : Type*} (P : Table G Y) (e : Events G Y Edge Ξ D H) :
    Compatible P e.branches ↔ GramLaw e.branches ∧ WeightLaw P e.branches :=
  compatible_isometric_lift P _

section Records

variable {Edge Ξ : Type*} [Fintype Ξ] [DecidableEq Ξ]
  (L : Layer G Y Edge Ξ) (a : G → Ξ → ℂ)

def eventMass (g : G) (y : Y) :=
  ∑ ξ ∈ L.accepted g, if L.next g ξ = y then Complex.normSq (a g ξ) else 0

def eventTable (hn : ∀ g, ∑ ξ ∈ L.accepted g, Complex.normSq (a g ξ) = 1) : Table G Y where
  p := eventMass L a
  nonneg g y := Finset.sum_nonneg fun ξ _ => by split <;> simp [Complex.normSq_nonneg]
  row g := by
    unfold eventMass
    rw [Finset.sum_comm]
    simpa using hn g

/-- Each accepted event copies its input and event labels to the record.
The data matrix is the identity independently of the probabilities. -/
def spectator (loc : Holder) : Events G Y Edge Ξ D (G × Ξ) where
  toLayer := L
  holder := loc
  amp := a
  action g ξ := fun out j => if out.2 = (g,ξ) then (1 : Operator D) out.1 j else 0

omit [Fintype Y] [Fintype D] [Fintype Ξ] in
theorem spectator_entry (loc : Holder) (y : Y) (g t : G) (i j : D) (ξ : Ξ) :
    (spectator L a loc).branches y g (i,t,ξ) j =
      if t = g ∧ ξ ∈ L.accepted g ∧ L.next g ξ = y ∧ i = j then a g ξ else 0 := by
  unfold Events.branches
  rw [Matrix.sum_apply]
  have hs : (spectator (D := D) L a loc).accepted g = L.accepted g := rfl
  rw [hs]
  have eval (p : Prop) [Decidable p] (M N : Matrix (D × G × Ξ) D ℂ) :
      (if p then M else N) (i,t,ξ) j = if p then M (i,t,ξ) j else N (i,t,ξ) j := by
    split <;> rfl
  simp only [eval, Matrix.smul_apply, Matrix.zero_apply, smul_eq_mul]
  by_cases hx : ξ ∈ L.accepted g
  · rw [Finset.sum_eq_single_of_mem ξ hx]
    · by_cases hy : L.next g ξ = y <;> by_cases ht : t = g <;> by_cases hi : i = j <;>
        simp [spectator, ht, hy, hi, hx, Matrix.one_apply]
    · intro η _ hη
      split <;> simp [spectator, Ne.symm hη]
  · simp only [hx, false_and, and_false, ite_false]
    apply Finset.sum_eq_zero
    intro η hη
    have he : ξ ≠ η := by rintro rfl; exact hx hη
    split <;> simp [spectator, he]

variable [Fintype G]

omit [Fintype Y] in
theorem spectator_gram (loc : Holder) (y : Y) (g' g : G) :
    ((spectator (D := D) L a loc).branches y g')ᴴ *
      (spectator (D := D) L a loc).branches y g =
      if g' = g then (eventMass L a g y : ℂ) • (1 : Operator D) else 0 := by
  ext i j
  rw [Matrix.mul_apply, Fintype.sum_prod_type]
  simp only [Fintype.sum_prod_type, conjTranspose_apply, spectator_entry]
  by_cases h : g' = g
  · subst g'
    rw [ite_eq_left rfl, Matrix.smul_apply, smul_eq_mul, Matrix.one_apply]
    rw [Finset.sum_eq_single i]
    · rw [Finset.sum_eq_single g]
      · by_cases he : i = j
        · subst j
          simp only [eventMass, Complex.ofReal_sum, ite_true, mul_one]
          refine (Finset.sum_subset (Finset.subset_univ (L.accepted g)) ?_).symm.trans ?_
          · intro ξ _ hn
            simp [hn]
          · apply Finset.sum_congr rfl
            intro ξ hξ
            by_cases hy : L.next g ξ = y <;>
              simp [hξ, hy, Complex.normSq_eq_conj_mul_self]
        · simp [he]
      · intro t _ ht
        simp [ht]
      · simp
    · intro k _ hk
      simp [hk]
    · simp
  · rw [ite_eq_right h, Matrix.zero_apply]
    apply Finset.sum_eq_zero
    intro k _
    apply Finset.sum_eq_zero
    intro t _
    by_cases he : t = g'
    · subst t; simp [h]
    · simp [he]

theorem spectator_compatible (loc : Holder)
    (hn : ∀ g, ∑ ξ ∈ L.accepted g, Complex.normSq (a g ξ) = 1) :
    Compatible (eventTable L a hn) (spectator (D := D) L a loc).branches := by
  rw [compatible_isometric_lift]
  constructor
  · intro g' g
    simp_rw [spectator_gram]
    by_cases he : g' = g
    · have hr : ∑ y, eventMass L a g y = 1 := (eventTable L a hn).row g
      simp [he, ← Finset.sum_smul, hr]
    · simp [he]
  · intro g y
    rw [spectator_gram, ite_eq_left rfl]
    rfl

end Records

/-- A table-only realization. Each successor is a formal event, including
zero-amplitude slots. This does not impose new events on a given graph. -/
def tableEvents {Edge : Type*} (P : Table G Y) (height : G → Edge → Option ℕ)
    (loc : Holder) : Events G Y Edge Y D (G × Y) :=
  spectator ⟨height, fun _ => Finset.univ, fun _ y => y⟩
    (fun g y => (Real.sqrt (P.p g y) : ℂ)) loc

theorem table_lift [Fintype G] {Edge : Type*} (P : Table G Y)
    (height : G → Edge → Option ℕ) (loc : Holder) :
    Compatible P (tableEvents (D := D) P height loc).branches := by
  let L : Layer G Y Edge Y := ⟨height, fun _ => Finset.univ, fun _ y => y⟩
  let a : G → Y → ℂ := fun g y => Real.sqrt (P.p g y)
  have ha (g : G) (y : Y) : Complex.normSq (a g y) = P.p g y := by
    simp [a, Complex.normSq_ofReal, Real.mul_self_sqrt (P.nonneg g y)]
  have hn (g : G) : ∑ y ∈ L.accepted g, Complex.normSq (a g y) = 1 := by
    simp [L, ha, P.row]
  have he (g : G) (y : Y) : (eventTable L a hn).p g y = P.p g y := by
    change eventMass L a g y = _
    simp [eventMass, L, ha]
  obtain ⟨hw, hp⟩ := spectator_compatible (D := D) L a loc hn
  exact ⟨hw, fun g y ψ hψ => (hp g y ψ hψ).trans (he g y)⟩

section Fine

/- Effects on the fine input labels when D has one basis vector. -/
omit [DecidableEq G] in
theorem fine_effect_iff (P : Table G Y) (B : Branches G Y Unit H) :
    WeightLaw P B ↔ ∀ g y, fineEffect B y g g = (P.p g y : ℂ) := by
  have he (g : G) (y : Y) : fineEffect B y g g = ((B y g)ᴴ * B y g) () () :=
    congrArg (fun M : Operator Unit => M () ()) (successor_effect B y g)
  constructor
  · intro hw g y
    rw [he, hw]
    simp
  · intro hd g y
    ext ⟨⟩ ⟨⟩
    rw [← he, hd]
    simp

variable [Fintype G]

omit [DecidableEq Y] in
theorem channel_calibration_iff (P : Table G Y) (Φ : Channel G Y) :
    Calibrated P Φ ↔ ∀ g y, channelEffect Φ y g g = (P.p g y : ℂ) := Iff.rfl

omit [DecidableEq Y] in
theorem channel_population (Φ : Channel G Y) (ρ : Operator G) (y : Y) :
    Φ.map ρ y y = (ρ * channelEffect Φ y).trace := by
  have expand : ρ = ∑ i, ∑ j, ρ i j • (Matrix.single i j 1 : Operator G) := by
    ext a b
    simp [Matrix.sum_apply, Matrix.single_apply, ite_and]
  conv_lhs => rw [expand]
  simp only [map_sum, map_smul, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
    Matrix.trace, diag_apply, Matrix.mul_apply, channelEffect]

omit [DecidableEq G] [Fintype G] in
theorem fine_effect_positive (B : Branches G Y Unit H) (y : Y) :
    (fineEffect B y).PosSemidef := by
  let C : Matrix (Unit × H) G ℂ := fun i g => B y g i ()
  have he : fineEffect B y = Cᴴ * C := by
    ext i j
    exact congrArg (fun M : Operator Unit => M () ()) (effect_block B y i j)
  rw [he]
  exact posSemidef_conjTranspose_mul_self _

omit [Fintype G] in
theorem fine_effect_complete (B : Branches G Y Unit H) (h : GramLaw B) :
    ∑ y, fineEffect B y = 1 := by
  ext i j
  rw [Matrix.sum_apply]
  have he (y : Y) : fineEffect B y i j = ((B y i)ᴴ * B y j) () () :=
    congrArg (fun M : Operator Unit => M () ()) (effect_block B y i j)
  simp_rw [he]
  rw [← Matrix.sum_apply, h i j]
  by_cases hij : i = j
  · subst j; simp
  · simp [hij]

end Fine

end
end QBDMathlib.Ch17
