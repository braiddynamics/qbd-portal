module

public import QBD.Ch10.L10_2_5_RibbonIntegrityCommutation
public import QBD.Ch10.L10_2_6_FrayingDetection
public import QBD.Ch10.L10_2_7_VertexCommutation
public import QBD.Ch10.L10_2_8_PhaseErrorDetection

@[expose] public section

namespace QBD.Ch10

def pauliAdd (a b : PauliOp n) : PauliOp n :=
  ⟨fun e => Bool.xor (a.x e) (b.x e), fun e => Bool.xor (a.z e) (b.z e)⟩

def pauliIdentity : PauliOp n := pureX (fun _ => false)

theorem parityOn_xor (p q : α → Bool) (es : List α) :
    parityOn (fun e => Bool.xor (p e) (q e)) es =
      Bool.xor (parityOn p es) (parityOn q es) := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    simp only [parityOn, ih]
    cases p e <;> cases q e <;> cases parityOn p es <;> cases parityOn q es <;> decide

theorem symplectic_add_right (a b c : PauliOp n) :
    symplecticInner a (pauliAdd b c) =
      Bool.xor (symplecticInner a b) (symplecticInner a c) := by
  unfold symplecticInner
  rw [← parityOn_xor]
  congr 1
  funext e
  change Bool.xor (a.x e && Bool.xor (b.z e) (c.z e))
    (a.z e && Bool.xor (b.x e) (c.x e)) = _
  cases a.x e <;> cases a.z e <;> cases b.x e <;> cases b.z e <;>
    cases c.x e <;> cases c.z e <;> decide

/-- Binary supports of products of the registered checks, with phases omitted. -/
inductive GeneratedChecks (checks : J → PauliOp n) : PauliOp n → Prop
  | identity : GeneratedChecks checks pauliIdentity
  | generator (j : J) : GeneratedChecks checks (checks j)
  | product : GeneratedChecks checks a → GeneratedChecks checks b →
      GeneratedChecks checks (pauliAdd a b)

private theorem commutes_identity (a : PauliOp n) : pauliCommutes a pauliIdentity := by
  simp [pauliCommutes, symplecticInner, pauliIdentity, pureX]

theorem generated_checks_commute {checks : J → PauliOp n}
    (pairwise : ∀ i j, pauliCommutes (checks i) (checks j))
    {a b : PauliOp n} (ha : GeneratedChecks checks a) (hb : GeneratedChecks checks b) :
    pauliCommutes a b := by
  have hgen (i : J) {p : PauliOp n} (hp : GeneratedChecks checks p) :
      pauliCommutes (checks i) p := by
    induction hp with
    | identity => exact commutes_identity _
    | generator j => exact pairwise i j
    | product _ _ h₁ h₂ =>
      unfold pauliCommutes at h₁ h₂ ⊢; simp [symplectic_add_right, h₁, h₂]
  induction hb with
  | identity => exact commutes_identity _
  | generator j =>
    rw [pauliCommutes, symplectic_symm]
    exact hgen j ha
  | product _ _ h₁ h₂ =>
    unfold pauliCommutes at h₁ h₂ ⊢; simp [symplectic_add_right, h₁, h₂]


/-- The real signed Paulis, in the order (-1)^phase X(x) Z(z). -/
@[ext] structure SignedPauli (n : Nat) where
  support : PauliOp n
  phase : Bool

def crossingPhase (a b : PauliOp n) : Bool :=
  parityOn (fun e => a.z e && b.x e) (List.finRange n)

def SignedPauli.mul (a b : SignedPauli n) : SignedPauli n :=
  ⟨pauliAdd a.support b.support, Bool.xor (Bool.xor a.phase b.phase)
    (crossingPhase a.support b.support)⟩

def SignedPauli.one : SignedPauli n := ⟨pauliIdentity, false⟩

def SignedPauli.inv (a : SignedPauli n) : SignedPauli n :=
  ⟨a.support, Bool.xor a.phase (crossingPhase a.support a.support)⟩

private theorem pauliAdd_assoc (a b c : PauliOp n) :
    pauliAdd (pauliAdd a b) c = pauliAdd a (pauliAdd b c) := by
  apply Ch03.PauliOp.ext <;> funext e <;> exact Bool.xor_assoc _ _ _

private theorem pauliAdd_comm (a b : PauliOp n) : pauliAdd a b = pauliAdd b a := by
  apply Ch03.PauliOp.ext <;> funext e <;> exact Bool.xor_comm _ _

private theorem crossing_add_left (a b c : PauliOp n) :
    crossingPhase (pauliAdd a b) c = Bool.xor (crossingPhase a c) (crossingPhase b c) := by
  unfold crossingPhase
  rw [← parityOn_xor]
  congr 1
  funext e
  change (Bool.xor (a.z e) (b.z e) && c.x e) = _
  cases a.z e <;> cases b.z e <;> cases c.x e <;> decide

private theorem crossing_add_right (a b c : PauliOp n) :
    crossingPhase a (pauliAdd b c) = Bool.xor (crossingPhase a b) (crossingPhase a c) := by
  unfold crossingPhase
  rw [← parityOn_xor]
  congr 1
  funext e
  change (a.z e && Bool.xor (b.x e) (c.x e)) = _
  cases a.z e <;> cases b.x e <;> cases c.x e <;> decide

theorem SignedPauli.mul_assoc (a b c : SignedPauli n) :
    (a.mul b).mul c = a.mul (b.mul c) := by
  apply SignedPauli.ext
  · exact pauliAdd_assoc _ _ _
  · simp only [SignedPauli.mul, crossing_add_left, crossing_add_right]
    simp only [Bool.xor_assoc, Bool.xor_left_comm, Bool.xor_comm]

theorem SignedPauli.one_mul (a : SignedPauli n) : one.mul a = a := by
  apply SignedPauli.ext
  · apply Ch03.PauliOp.ext <;> funext e <;> simp [one, mul, pauliAdd, pauliIdentity, pureX]
  · simp [one, mul, crossingPhase, pauliIdentity, pureX]

theorem SignedPauli.mul_one (a : SignedPauli n) : a.mul one = a := by
  apply SignedPauli.ext
  · apply Ch03.PauliOp.ext <;> funext e <;> simp [one, mul, pauliAdd, pauliIdentity, pureX]
  · simp [one, mul, crossingPhase, pauliIdentity, pureX]

theorem SignedPauli.inv_mul (a : SignedPauli n) : a.inv.mul a = one := by
  apply SignedPauli.ext
  · apply Ch03.PauliOp.ext <;> funext e <;> simp [inv, one, mul, pauliAdd, pauliIdentity, pureX]
  · change Bool.xor (Bool.xor (Bool.xor a.phase (crossingPhase a.support a.support)) a.phase)
      (crossingPhase a.support a.support) = false
    cases a.phase <;> cases crossingPhase a.support a.support <;> decide

theorem SignedPauli.mul_inv (a : SignedPauli n) : a.mul a.inv = one := by
  apply SignedPauli.ext
  · apply Ch03.PauliOp.ext <;> funext e <;> simp [inv, one, mul, pauliAdd, pauliIdentity, pureX]
  · change Bool.xor (Bool.xor a.phase (Bool.xor a.phase (crossingPhase a.support a.support)))
      (crossingPhase a.support a.support) = false
    cases a.phase <;> cases crossingPhase a.support a.support <;> decide

theorem SignedPauli.mul_comm_of_symplectic (a b : SignedPauli n)
    (h : pauliCommutes a.support b.support) : a.mul b = b.mul a := by
  have hs : symplecticInner a.support b.support =
      Bool.xor (crossingPhase b.support a.support) (crossingPhase a.support b.support) := by
    simp only [symplecticInner, crossingPhase, ← parityOn_xor, Bool.and_comm]
  have heq : crossingPhase b.support a.support = crossingPhase a.support b.support := by
    simpa [pauliCommutes, hs] using h
  apply SignedPauli.ext
  · exact pauliAdd_comm _ _
  · change Bool.xor (Bool.xor a.phase b.phase) (crossingPhase a.support b.support) =
      Bool.xor (Bool.xor b.phase a.phase) (crossingPhase b.support a.support)
    rw [heq, Bool.xor_comm a.phase b.phase]

/-- The subgroup generated by checks carrying their registered signs. -/
inductive GeneratedSignedChecks (checks : J → SignedPauli n) : SignedPauli n → Prop
  | identity : GeneratedSignedChecks checks SignedPauli.one
  | generator (j : J) : GeneratedSignedChecks checks (checks j)
  | product : GeneratedSignedChecks checks a → GeneratedSignedChecks checks b →
      GeneratedSignedChecks checks (a.mul b)
  | inverse : GeneratedSignedChecks checks a → GeneratedSignedChecks checks a.inv

theorem generated_signed_checks_abelian {checks : J → SignedPauli n}
    (pairwise : ∀ i j, pauliCommutes (checks i).support (checks j).support)
    {a b : SignedPauli n} (ha : GeneratedSignedChecks checks a)
    (hb : GeneratedSignedChecks checks b) : a.mul b = b.mul a := by
  have forget {p : SignedPauli n} (hp : GeneratedSignedChecks checks p) :
      GeneratedChecks (fun j => (checks j).support) p.support := by
    induction hp with
    | identity => exact GeneratedChecks.identity
    | generator j => exact GeneratedChecks.generator j
    | product _ _ ha hb => exact GeneratedChecks.product ha hb
    | inverse _ h => exact h
  exact SignedPauli.mul_comm_of_symplectic a b
    (generated_checks_commute pairwise (forget ha) (forget hb))
/-- Z cycles, Z ribbon plaquettes, and X vertex stars in a single check family. -/
def braidChecks [DecidableEq V] (G : SimpleGraph V n) (H : CycleIncidence m n)
    (plaquette : R → RibbonPlaquette G) : (Fin m ⊕ R) ⊕ V → PauliOp n
  | .inl (.inl i) => pureZ (H i)
  | .inl (.inr p) => pureZ (plaquette p).edges
  | .inr v => G.vertexCheck v

theorem braid_checks_pairwise [DecidableEq V] (G : SimpleGraph V n)
    (H : CycleIncidence m n) (plaquette : R → RibbonPlaquette G)
    (even : ∀ i v, overlapSize (H i) (G.star v) % 2 = 0) :
    ∀ i j, pauliCommutes (braidChecks G H plaquette i) (braidChecks G H plaquette j) := by
  have mixed (i : Fin m ⊕ R) (v : V) :
      pauliCommutes (braidChecks G H plaquette (.inl i)) (G.vertexCheck v) := by
    cases i with
    | inl i => exact (geometric_vertex_commutes_iff _ _).2 (even i v)
    | inr p => exact (ribbon_commutes (plaquette p) (fun _ => false) v).2
  intro i j
  rcases i with i | u <;> rcases j with j | v
  · cases i <;> cases j <;> exact geometric_commute _ _
  · exact mixed i v
  · rw [pauliCommutes, symplectic_symm]
    exact mixed j u
  · exact vertex_commute G u v

theorem braid_stabilizer_phase_false [DecidableEq V] (G : SimpleGraph V n)
    (H : CycleIncidence m n) (plaquette : R → RibbonPlaquette G)
    (even : ∀ i v, overlapSize (H i) (G.star v) % 2 = 0)
    {a : SignedPauli n}
    (ha : GeneratedSignedChecks (fun j => ⟨braidChecks G H plaquette j, false⟩) a) :
    a.phase = false := by
  let xChecks := fun v => braidChecks G H plaquette (.inr v)
  let zChecks := fun (i : Fin m ⊕ R) => braidChecks G H plaquette (.inl i)
  have generators (i : Fin m ⊕ R) (v : V) :
      crossingPhase (zChecks i) (xChecks v) = false := by
    have h := braid_checks_pairwise G H plaquette even (.inl i) (.inr v)
    cases i <;>
      simpa [pauliCommutes, symplecticInner, crossingPhase, braidChecks, xChecks, zChecks,
        pureZ, SimpleGraph.vertexCheck, pureX] using h
  have crossZero {z x : PauliOp n}
      (hz : GeneratedChecks zChecks z) (hx : GeneratedChecks xChecks x) :
      crossingPhase z x = false := by
    have crossGenerator (i : Fin m ⊕ R) :
        crossingPhase (zChecks i) x = false := by
      induction hx with
      | identity => simp [crossingPhase, pauliIdentity, pureX]
      | generator v => exact generators i v
      | product _ _ ha hb => simp [crossing_add_right, ha, hb]
    induction hz with
    | identity => simp [crossingPhase, pauliIdentity, pureX]
    | generator i => exact crossGenerator i
    | product _ _ ha hb => simp [crossing_add_left, ha, hb]
  have invariant {p : SignedPauli n}
      (hp : GeneratedSignedChecks (fun j => ⟨braidChecks G H plaquette j, false⟩) p) :
      GeneratedChecks xChecks (pureX p.support.x) ∧
        GeneratedChecks zChecks (pureZ p.support.z) ∧ p.phase = false := by
    induction hp with
    | identity => exact ⟨.identity, .identity, rfl⟩
    | generator j =>
      rcases j with (i | r) | v
      · exact ⟨.identity, GeneratedChecks.generator (checks := zChecks) (.inl i), rfl⟩
      · exact ⟨.identity, GeneratedChecks.generator (checks := zChecks) (.inr r), rfl⟩
      · exact ⟨.generator v, .identity, rfl⟩
    | product _ _ h₁ h₂ =>
      obtain ⟨hx₁, hz₁, hp₁⟩ := h₁
      obtain ⟨hx₂, hz₂, hp₂⟩ := h₂
      refine ⟨.product hx₁ hx₂, .product hz₁ hz₂, ?_⟩
      simpa [SignedPauli.mul, hp₁, hp₂, crossingPhase, pureZ, pureX] using crossZero hz₁ hx₂
    | inverse _ h =>
      obtain ⟨hx, hz, hp⟩ := h
      refine ⟨hx, hz, ?_⟩
      simpa [SignedPauli.inv, hp, crossingPhase, pureZ, pureX] using crossZero hz hx
  exact (invariant ha).2.2

theorem neg_identity_not_in_braid_stabilizer [DecidableEq V] (G : SimpleGraph V n)
    (H : CycleIncidence m n) (plaquette : R → RibbonPlaquette G)
    (even : ∀ i v, overlapSize (H i) (G.star v) % 2 = 0) :
    ¬ GeneratedSignedChecks (fun j => ⟨braidChecks G H plaquette j, false⟩)
      ⟨pauliIdentity, true⟩ := by
  intro h
  cases braid_stabilizer_phase_false G H plaquette even h

def BraidCodeConsistent [DecidableEq V] (G : SimpleGraph V n)
    (H : CycleIncidence m n) (plaquette : Fin (k + 1) → RibbonPlaquette G)
    (S : RibbonStrip k n)
    : Prop :=
    (∀ (sign : (Fin m ⊕ Fin (k + 1)) ⊕ V → Bool) a b,
      GeneratedSignedChecks (fun j => ⟨braidChecks G H plaquette j, sign j⟩) a →
      GeneratedSignedChecks (fun j => ⟨braidChecks G H plaquette j, sign j⟩) b →
      a.mul b = b.mul a) ∧
    (∀ a b, GeneratedChecks (braidChecks G H plaquette) a →
      GeneratedChecks (braidChecks G H plaquette) b → pauliCommutes a b) ∧
    (∀ e, bitSyndrome H e ≠ fun _ => false) ∧
    (∀ e f, e ≠ f → bitSyndrome H e ≠ bitSyndrome H f) ∧
    (∀ i j, symplecticInner (pureZ (plaquette j).edges) (singleX (S.rung i)) = true ↔
      j = i.castSucc ∨ j = i.succ) ∧
    (∀ i j, rungSyndrome S i = rungSyndrome S j → i = j) ∧
    (∀ e v, phaseSyndrome G e v = true ↔ v = G.src e ∨ v = G.dst e) ∧
    (∀ e f, phaseSyndrome G e = phaseSyndrome G f → e = f)

theorem braid_code_consistency [DecidableEq V] (G : SimpleGraph V n)
    (H : CycleIncidence m n) (plaquette : Fin (k + 1) → RibbonPlaquette G)
    (S : RibbonStrip k n) (stripChecks : ∀ j, S.incidence j = (plaquette j).edges)
    (even : ∀ i v, overlapSize (H i) (G.star v) % 2 = 0)
    (nonzero : ∀ e, (fun j => H j e) ≠ fun _ => false)
    (distinct : ∀ e f, e ≠ f → (fun j => H j e) ≠ (fun j => H j f)) :
    BraidCodeConsistent G H plaquette S := by
  have compatible := braid_checks_pairwise G H plaquette even
  refine ⟨fun _ _ _ => generated_signed_checks_abelian compatible,
    fun _ _ => generated_checks_commute compatible,
    (bit_flips_detectable_iff H).2 nonzero, (bit_flips_distinguishable_iff H).2 distinct,
    ?_, fun _ _ => rung_syndrome_injective S, phase_syndrome_endpoints G,
    fun _ _ => phase_syndrome_injective G⟩
  intro i j
  rw [← stripChecks]
  exact rung_syndrome_pair S i j

end QBD.Ch10
