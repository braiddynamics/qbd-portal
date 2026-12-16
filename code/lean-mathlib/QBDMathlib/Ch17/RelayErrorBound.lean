module
public import QBDMathlib.Ch17.RelayDecoder

@[expose] public section
noncomputable section
namespace QBDMathlib.Ch17.Relay.Noise
open Matrix QBDMathlib.Ch16.Cut
open scoped Kronecker ComplexOrder MatrixOrder Matrix.Norms.L2Operator

open Marked
set_option maxHeartbeats 1200000
set_option maxRecDepth 3000

def full : Tag ↪ Tag := Function.Embedding.refl _
def first (loc : Holder) : Input ↪ Tag :=
  ⟨fun x => tag loc false (.inl x), fun _ _ h => Sum.inl.inj (congrArg Prod.fst h)⟩
def second (loc : Holder) : Label ↪ Tag :=
  ⟨tag loc true, fun _ _ h => congrArg Prod.fst h⟩

variable {S : Type} (t : S ↪ Tag) (b : Bool)

/-- Restrict the success ranges before forming the rejection effect. -/
def selected : Code S (Y b) (W b) where
  l s := (code b).l (t s)
  r s := (code b).r (t s)
  d s := (code b).d (t s)
  μ s := (code b).μ (t s)
  nonneg s := (code b).nonneg (t s)
  norm s := (code b).norm (t s)
  W s := (code b).W (t s)
  V s := (code b).V (t s)
  left s := (code b).left (t s)
  right s := (code b).right (t s)
  leftOrth _ _ h := (code b).leftOrth _ _ (t.injective.ne h)
  rightOrth _ _ h := (code b).rightOrth _ _ (t.injective.ne h)

def labels : S × Payload ≃ Logical (selected t b) :=
  (Equiv.sigmaEquivProd S Payload).symm.trans (Equiv.sigmaCongrRight fun s =>
    (parts b (closed (t s).1)).trans (Equiv.prodCongr (dl _).symm (dl _).symm))

def yFallback (s : S) : Data (selected t b) :=
  ⟨s, (dl (closed (t s).1)).symm ((0,0),(splitBit _ 0).1)⟩
def wFallback (s : S) : Data (exchange (selected t b)) :=
  ⟨s, (dl (!closed (t s).1)).symm ((0,0),(splitBit _ 0).1)⟩

def swapTerm : Raw ≃ W b × Y b := (terminals b).trans (Equiv.prodComm _ _)

def columns : Matrix Raw (S × Payload) ℂ :=
  V.submatrix id (fun x => (t x.1,x.2))

theorem column_y (z : Raw) (x : S × Payload) :
    encoder (selected t b) (terminals b z) (labels t b x) = columns t z x :=
  terminal_factor b z (t x.1) x.2

theorem column_w (z : Raw) (x : S × Payload) :
    encoder (exchange (selected t b)) (swapTerm b z)
      ((flipLogical (selected t b)).symm (labels t b x)) = columns t z x := by
  rw [encoder_exchange, submatrix_apply, Equiv.apply_symm_apply]
  exact column_y t b z x

variable [Fintype S] [DecidableEq S] (F : Type) [Fintype F] [DecidableEq F]

def rawAmp : Matrix (F × Raw) (F × S × Payload) ℂ := (1 : Op F) ⊗ₖ columns t
def projector := rawAmp t F * (rawAmp t F)ᴴ

def yIndex : (F × S × Payload) ≃ Domain (selected t b) F :=
  (Equiv.prodCongr (Equiv.refl F) (labels t b)).trans (pack _ _).symm

def wIndex : (F × S × Payload) ≃ Domain (exchange (selected t b)) F :=
  (Equiv.prodCongr (Equiv.refl F)
    ((labels t b).trans (flipLogical (selected t b)).symm)).trans (pack _ _).symm

omit [Fintype S] [DecidableEq S] [Fintype F] in
theorem common_y :
    (embed (selected t b) F (terminals b)).submatrix id (yIndex t b F) = rawAmp t F := by
  ext i j
  change (1 : Op F) i.1 j.1 * encoder (selected t b) (terminals b i.2)
    (labels t b j.2) = (1 : Op F) i.1 j.1 * columns t i.2 j.2
  rw [column_y]

omit [Fintype S] [DecidableEq S] [Fintype F] in
theorem common_w :
    (embed (exchange (selected t b)) F (swapTerm b)).submatrix id (wIndex t b F) =
      rawAmp t F := by
  ext i j
  change (1 : Op F) i.1 j.1 * encoder (exchange (selected t b)) (swapTerm b i.2)
    ((flipLogical (selected t b)).symm (labels t b j.2)) =
    (1 : Op F) i.1 j.1 * columns t i.2 j.2
  rw [column_w]

omit [Fintype S] in
lemma column_iso : (columns t)ᴴ * columns t = 1 := by
  let f := fun x : S × Payload => (t x.1,x.2)
  have inj : Function.Injective f := by
    intro x y h
    exact Prod.ext (t.injective (congrArg Prod.fst h)) (congrArg (fun x : Tag × Payload => x.2) h)
  change (V.submatrix (Equiv.refl Raw) f)ᴴ * V.submatrix (Equiv.refl Raw) f = _
  rw [conjTranspose_submatrix, submatrix_mul_equiv, joint_isometry, submatrix_one _ inj]

omit [Fintype S] in
lemma raw_iso : (rawAmp t F)ᴴ * rawAmp t F = 1 := by
  rw [rawAmp, conjTranspose_kronecker, conjTranspose_one, ← mul_kronecker_mul,
    one_mul, column_iso, one_kronecker_one]

def ideal (Z : Op (F × S × Payload)) := rawAmp t F * Z * (rawAmp t F)ᴴ

theorem supported (Z : Op (F × S × Payload)) :
    Decoded.cut (projector t F) (ideal t F Z) = ideal t F Z :=
  ideal_support (raw_iso t F) Z

def yChannel (s : S) := channel (selected t b) F (terminals b) (yFallback t b s)
def wChannel (s : S) :=
  channel (exchange (selected t b)) F (swapTerm b) (wFallback t b s)

variable {F} {X : Op (F × Raw)} {Z : Op (F × S × Payload)}

theorem relayY (s : S) (x : Decoded.State X) (z : Decoded.State Z) :
    Decoded.tn (yChannel t b F s X - yChannel t b F s (ideal t F Z)) ≤
    min 2 (Decoded.leak (projector t F) X +
      Decoded.delta (yChannel t b F s) (projector t F) X (ideal t F Z)) :=
  reindexed_error _ F (terminals b) (yFallback t b s) (yIndex t b F) (common_y t b F) x z

theorem relayW (s : S) (x : Decoded.State X) (z : Decoded.State Z) :
    Decoded.tn (wChannel t b F s X - wChannel t b F s (ideal t F Z)) ≤
    min 2 (Decoded.leak (projector t F) X +
      Decoded.delta (wChannel t b F s) (projector t F) X (ideal t F Z)) :=
  reindexed_error _ F (swapTerm b) (wFallback t b s) (wIndex t b F) (common_w t b F) x z

variable (F)

theorem joint_projection : Decoded.Projection (projector t F) :=
  Decoded.imageProjection _ (raw_iso t F)

omit [DecidableEq S] in
theorem reference_projector :
    projector t F = (1 : Op F) ⊗ₖ (columns t * (columns t)ᴴ) := by
  rw [projector, rawAmp, conjTranspose_kronecker, conjTranspose_one,
    ← mul_kronecker_mul, one_mul]


lemma rejected_slice {A B : Type} [Fintype A] [Fintype B] [DecidableEq A]
    (c : Code S A B) (p : Data c) (X : Op A)
    (h : ∀ s, (c.W s)ᴴ * X = 0) (s : S) :
    decode c p s X = X.trace • fallback c p s := by
  have a : imageP c * X = 0 := by
    rw [imageP, Finset.sum_mul]
    exact Finset.sum_eq_zero fun i _ => by
      rw [leftRange, Matrix.mul_assoc, h, Matrix.mul_zero]
  have r : reject c * X = X := by rw [reject, Matrix.sub_mul, a, one_mul, sub_zero]
  have k : strip c X s = 0 := by
    rw [strip, compress, h, Matrix.zero_mul]
    ext
    simp [QBDMathlib.Ch16.partialTrace]
  rw [decode_formula, k, r, zero_add]

lemma orth_product {I J K : Type} [Fintype I] [Fintype J]
    {A : Matrix K I ℂ} {B : Matrix I J ℂ} (h : A * B = 0) (M : Matrix J I ℂ) :
    A * (B * M) = 0 := by rw [← Matrix.mul_assoc, h, Matrix.zero_mul]

theorem excluded_y (u : Tag) (h : ∀ i, t i ≠ u)
    (M : Matrix (L (code b) u × D (code b) u) (Y b) ℂ) (p : Data (selected t b)) (s : S) :
    decode (selected t b) p s ((code b).W u * M) =
      ((code b).W u * M).trace • fallback (selected t b) p s := by
  apply rejected_slice
  intro i
  exact orth_product ((code b).leftOrth _ _ (h i)) M

theorem excluded_w (u : Tag) (h : ∀ i, t i ≠ u)
    (M : Matrix (R (code b) u × D (code b) u) (W b) ℂ)
    (p : Data (exchange (selected t b))) (s : S) :
    decode (exchange (selected t b)) p s ((code b).V u * M) =
      ((code b).V u * M).trace • fallback (exchange (selected t b)) p s := by
  apply rejected_slice
  intro i
  exact orth_product ((code b).rightOrth _ _ (h i)) M

def illegal : Unit ↪ Tag :=
  ⟨fun _ => (.inl none, 0, some 0), fun _ _ _ => Subsingleton.elim _ _⟩

lemma misses_first (loc : Holder) (x : Input) : first loc x ≠ illegal () := by
  intro h
  have a : Sum.inl x = (Sum.inl none : Label) := congrArg Prod.fst h
  obtain rfl := Sum.inl.inj a
  cases loc <;> have bad : (none : Input) = some 0 := congrArg (fun z : Tag => z.2.2) h
  all_goals cases bad

lemma misses_second (loc : Holder) (x : Label) : second loc x ≠ illegal () := by
  intro h
  have a : x = Sum.inl none := congrArg Prod.fst h
  subst x
  cases loc <;> have bad : (none : Input) = some 0 := congrArg (fun z : Tag => z.2.2) h
  all_goals cases bad

omit [DecidableEq S] in
theorem outside (h : ∀ s, t s ≠ illegal ()) :
    projector t F * rawAmp illegal F = 0 := by
  have a : (columns t)ᴴ * columns illegal = 0 := by
    let f := fun x : S × Payload => (t x.1,x.2)
    let g := fun x : Unit × Payload => (illegal x.1,x.2)
    change (V.submatrix (Equiv.refl Raw) f)ᴴ * V.submatrix (Equiv.refl Raw) g = _
    rw [conjTranspose_submatrix, submatrix_mul_equiv, joint_isometry]
    ext i j
    exact Matrix.one_apply_ne (fun e => h i.1 (congrArg Prod.fst e))
  rw [reference_projector, rawAmp, ← mul_kronecker_mul, Matrix.mul_assoc, a,
    Matrix.mul_zero, kronecker_zero]

theorem inside : projector full F * rawAmp illegal F = rawAmp illegal F := by
  have a : columns full * (columns full)ᴴ * columns illegal = columns illegal := by
    change V * Vᴴ * V.submatrix id (fun x : Unit × Payload => (illegal x.1,x.2)) = _
    have h : V * Vᴴ * V = V := by rw [Matrix.mul_assoc, joint_isometry, Matrix.mul_one]
    let g := fun x : Unit × Payload => (illegal x.1,x.2)
    change (V*Vᴴ).submatrix id (Equiv.refl Raw) * V.submatrix (Equiv.refl Raw) g = _
    rw [submatrix_mul_equiv, h]
    rfl
  rw [reference_projector, rawAmp, ← mul_kronecker_mul, one_mul, a]

def counts : ℕ × ℕ :=
  (∑ s, num (closed (t s).1), ∑ s, num (!closed (t s).1))

omit [DecidableEq S] [DecidableEq F] in
theorem output_sizes :
    (Fintype.card (Output (selected t b) F),
     Fintype.card (Output (exchange (selected t b)) F)) =
    (Fintype.card F * (counts t).1, Fintype.card F * (counts t).2) := by
  simp only [Output, Slots, L, Fintype.card_sigma, Fintype.card_prod, Fintype.card_fin,
    counts, Finset.mul_sum]
  rfl

theorem full_sizes : counts full = (528,480) := by
  unfold counts
  simp only [Fintype.sum_prod_type, full, Function.Embedding.refl_apply,
    Finset.sum_const, Finset.card_univ, smul_eq_mul]
  decide

theorem first_sizes (loc : Holder) : counts (first loc) = (20,28) := by
  change ((∑ x : Input, num (closed (.inl x))), ∑ x : Input, num (!closed (.inl x))) = _
  decide

theorem second_sizes (loc : Holder) : counts (second loc) = (44,40) := by
  change ((∑ x : Label, num (closed x)), ∑ x : Label, num (!closed x)) = _
  decide

end QBDMathlib.Ch17.Relay.Noise

