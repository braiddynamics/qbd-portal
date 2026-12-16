module

public import QBDMathlib.Ch17.L17_6_5_EnabledMinimum
public import QBDMathlib.Ch17.L17_6_6_RecordCost
public import QBDMathlib.Ch17.L17_6_9_ClosedPullback
public import QBDMathlib.Ch17.L17_4_3_PureRestriction

@[expose] public section

namespace QBDMathlib.Ch17.Marked
open Matrix
noncomputable section

variable {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1)
variable (D : Type*) [Fintype D] [DecidableEq D]

def current (r : Region) : Operator (Input × D) :=
  diagonal fun x => lanes r (.inl x.1)

theorem next_count (loc : Holder) (r : Region) :
    pull h₀ h₁ D loc (fun y => lanes r y) =
      ((k r : ℂ) + 1) • (1 : Operator (Input × D)) + pull h₀ h₁ D loc indicator := by
  ext x z
  rw [pull_entry, Matrix.add_apply, pull_entry]
  by_cases h : x = z
  · subst z
    have hn : ∑ y, (weight q x.1 y : ℂ) = 1 := by
      exact_mod_cast (show ∑ y, weight q x.1 y = 1 from (kernel h₀ h₁).row x.1)
    have he (y : Label) : (lanes r y : ℂ) = (k r : ℂ) + 1 + indicator y := by
      unfold lanes indicator
      cases closed y <;> simp
    simp [he, add_mul, Finset.sum_add_distrib, ← Finset.mul_sum, hn]
  · simp [h]

theorem predictable_moving_minimum (loc : Holder) (r : Region) :
    pull h₀ h₁ D loc (fun y => lanes r y) - current D r =
      (-(q : ℂ)) • sector D true + sector D false := by
  rw [next_count, closed_pullback]
  have hc : current D r = ((k r : ℂ) + 1) • (1 : Operator (Input × D)) + sector D true := by
    ext x z
    by_cases h : x = z
    · subst z
      unfold current lanes sector
      cases he : closed (.inl x.1) <;> simp [he]
    · simp [current, sector, h]
  rw [hc, sub_smul, one_smul, neg_smul]
  abel

/-- Both ports carry the graph tag. The history may be blank. -/
def readClosed (r : Region) (loc : Holder) (g : Input) :=
  let ports := visible loc (.inl g) (firstHistory g)
  match r with
  | .XY | .YZ => closed ports.1
  | .ZW | .WX => closed ports.1

def tag (r : Region) (loc : Holder) (c : Bool) : Operator (Input × D) :=
  diagonal fun x => if readClosed r loc x.1 = c then 1 else 0

omit [Fintype D] in
theorem read_tag (r : Region) (loc : Holder) (c : Bool) :
    tag D r loc c = sector D c := by cases r <;> rfl

variable (M : StarSubalgebra ℂ (Operator (Input × D)))

/-- Only local access to the copied bit and commutation with the opposite
copy are needed. No specification of the within-sector data algebra. -/
theorem central_step (loc : Holder) (r s : Region)
    (access : ∀ c, tag D r loc c ∈ M)
    (remote : ∀ c, ∀ B ∈ M, Commute (tag D s loc c) B) :
    let A := pull h₀ h₁ D loc (fun y => lanes r y) - current D r
    A ∈ M ∧ ∀ B ∈ M, Commute A B := by
  simp only [read_tag] at access remote
  rw [predictable_moving_minimum]
  exact ⟨M.add_mem (M.smul_mem (access true) _) (access false),
    fun B hb => ((remote true B hb).smul_left _).add_left (remote false B hb)⟩

/-- Read the output label, merge all intact labels, and prepare a fixed
data basis state. This gives a square readout for the §17.4 test. -/
def coarse : Label → Input
  | .inl g => g
  | .inr _ => none

def readout (loc : Holder) (d : D) (ρ : Operator (Input × D)) :=
  ∑ y, (ρ * effect (lift h₀ h₁ D loc).branches y).trace •
    (Matrix.single (coarse y,d) (coarse y,d) 1 : Operator (Input × D))

theorem trace_identity (loc : Holder) (d : D) (r : Region) (ρ : Operator (Input × D)) :
    (readout h₀ h₁ D loc d ρ * current D r).trace =
    (ρ * pull h₀ h₁ D loc (fun y => lanes r y)).trace := by
  rw [readout, pull, Matrix.sum_mul, Matrix.mul_sum, Matrix.trace_sum, Matrix.trace_sum]
  apply Finset.sum_congr rfl
  intro y _
  have h : lanes r (.inl (coarse y)) = lanes r y := by cases y <;> rfl
  rw [Matrix.smul_mul, Matrix.mul_smul, Matrix.trace_smul, Matrix.trace_smul]
  simp [current, Matrix.trace, Matrix.mul_diagonal, Matrix.single_apply, h, mul_comm]

theorem discrete_test (loc : Holder) (d : D) (r : Region) :
    Predicts IsDensity (M : Set (Operator (Input × D)))
      (fun ρ => (readout h₀ h₁ D loc d ρ * current D r).trace) ↔
        pull h₀ h₁ D loc (fun y => lanes r y) ∈ M := by
  apply discrete_pullback _ (trace_identity h₀ h₁ D loc d r)
  rw [next_count, closed_pullback]
  unfold Matrix.IsHermitian
  ext x z
  by_cases h : x = z
  · subst z
    simp [sector, apply_ite star]
  · simp [sector, h, Ne.symm h]

theorem seed_step (loc : Holder) (r : Region) :
    inputBlock (pull h₀ h₁ D loc (fun y => lanes r y) - current D r) none none =
      (-(q : ℂ)) • (1 : Operator D) := by
  rw [predictable_moving_minimum]
  ext i j
  by_cases h : i = j <;> simp [inputBlock, sector, closed, h]

/-- Local data indices L and erased indices R are ordered for the chosen
cut. The same statement applies in either order and to either history port. -/
def localBlocks (L R : Type*) [DecidableEq R] (_r : Region) (loc : Holder)
    (B : Operator (Input × L × R)) : Prop :=
  ∃ f : (Label × History) → Operator L, ∀ g t i j u v,
    B (g,i,u) (t,j,v) = if g = t ∧ u = v then
      f (visible loc (.inl g) (firstHistory g)) i j else 0

theorem block_center (L R : Type*) [DecidableEq L] [DecidableEq R]
    [Fintype L] [Fintype R] (loc : Holder) (r : Region) :
    let A := pull h₀ h₁ (L × R) loc (fun y => lanes r y) - current (L × R) r
    localBlocks L R r loc A ∧ ∀ B, localBlocks L R r loc B → Commute A B := by
  rw [predictable_moving_minimum]
  constructor
  · refine ⟨fun l => (if closed l.1 then -(q : ℂ) else 1) • (1 : Operator L), ?_⟩
    intro g t i j u v
    by_cases h : g = t
    · subst t
      by_cases hi : i = j <;> by_cases hu : u = v <;>
        cases hc : closed (.inl g) <;> simp [visible, sector, hc, hi, hu]
    · simp [sector, h]
  · rintro B ⟨f,hf⟩
    have hc (c : Bool) : Commute (sector (L × R) c) B := by
      unfold Commute SemiconjBy
      ext ⟨g,i,u⟩ ⟨t,j,v⟩
      rw [sector, Matrix.diagonal_mul, Matrix.mul_diagonal, hf]
      by_cases h : g = t <;> simp [h, mul_comm]
    exact ((hc true).smul_left _).add_left (hc false)

end
end QBDMathlib.Ch17.Marked
