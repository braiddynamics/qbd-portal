-- Chapter 1, Task 1A: Monotonicity of History (§§1.4.4–1.4.9).

universe u

variable {Ω : Type u}

-- An attained maximum among zero and the heights of the selected elements.
def AttainedHeightMaximum (selected : Ω → Prop) (h : Ω → Nat) (m : Nat) : Prop :=
  (∀ ω, selected ω → h ω ≤ m) ∧ (m = 0 ∨ ∃ ω, selected ω ∧ m = h ω)

-- Post-insertion re-evaluation with the pre-insertion maximum held fixed.
def Ψ (m₀ h : Nat) : Nat := 1 + max m₀ h

-- Repeated re-evaluation from the provisional height.
def reEvalHeight (m₀ : Nat) : Nat → Nat
  | 0 => m₀ + 1
  | j + 1 => Ψ m₀ (reEvalHeight m₀ j)

-- The local creation recurrence for consecutive occurrences in a finite chain.
def ChainCreationRecurrence {k : Nat} (D : Ω → Ω → Prop) (chain : Fin k → Ω)
    (h : Ω → Nat) : Prop :=
  ∀ (i : Nat) (next : i + 1 < k),
    let predecessor := chain ⟨i, Nat.lt_trans (Nat.lt_succ_self i) next⟩
    let successor := chain ⟨i + 1, next⟩
    D predecessor successor ∧
      ∃ m : Nat, AttainedHeightMaximum (fun ω => D ω successor) h m ∧ h successor = 1 + m

-- The shifted attained maximum at a later creation occurrence.
def ShiftedSourceMaximum (D : Ω → Ω → Prop) (h : Ω → Nat) (η : Ω) : Prop :=
  (1 ≤ h η ∧ ∀ ω, D ω η → h ω + 1 ≤ h η) ∧
  (h η = 1 ∨ ∃ ω, D ω η ∧ h η = h ω + 1)

-- The birth conditions on direct dependencies between creation occurrences.
structure CausalBirthRules (birth : Ω → Nat) (D : Ω → Ω → Prop) : Prop where
  initial_no_predecessors : ∀ η, birth η = 0 → ∀ ω, ¬ D ω η
  predecessor_earlier : ∀ {ω η}, D ω η → birth ω < birth η

-- Zero initialization and the source-maximum recurrence at later births.
def SourceMaximumHeight (birth : Ω → Nat) (D : Ω → Ω → Prop) (h : Ω → Nat) : Prop :=
  (∀ η, birth η = 0 → h η = 0) ∧
  (∀ η, 0 < birth η → ShiftedSourceMaximum D h η)

-- Consecutive occurrences are direct dependencies in their creation snapshots.
def DirectDependencyChain {k : Nat} (D : Ω → Ω → Prop) (chain : Fin k → Ω) : Prop :=
  ∀ (i : Nat) (next : i + 1 < k),
    D (chain ⟨i, Nat.lt_trans (Nat.lt_succ_self i) next⟩) (chain ⟨i + 1, next⟩)

-- The later-birth floor and direct dependency bounds on a natural labeling.
def AdmissibleLabeling (birth : Ω → Nat) (D : Ω → Ω → Prop) (c : Ω → Nat) : Prop :=
  (∀ η, 0 < birth η → 1 ≤ c η) ∧ (∀ ω η, D ω η → c ω + 1 ≤ c η)

-- An admissible labeling bounded above pointwise by every admissible labeling.
def PointwiseLeastAdmissible (birth : Ω → Nat) (D : Ω → Ω → Prop) (h : Ω → Nat) : Prop :=
  AdmissibleLabeling birth D h ∧ ∀ c, AdmissibleLabeling birth D c → ∀ η, h η ≤ c η

-- The nonempty transitive closure, built from one direct dependency by appending steps.
inductive DPlus (D : Ω → Ω → Prop) : Ω → Ω → Prop where
  | single {ω η : Ω} : D ω η → DPlus D ω η
  | tail {ω η ζ : Ω} : DPlus D ω η → D η ζ → DPlus D ω ζ

-- The order and least-labeling conclusions of Monotonicity of History.
structure HistoryMonotonicity (birth : Ω → Nat) (D : Ω → Ω → Prop) (h : Ω → Nat) : Prop where
  chain_height_increasing : ∀ {k : Nat} {chain : Fin k → Ω}, DirectDependencyChain D chain →
    ∀ {i j : Fin k}, i < j → h (chain i) + (j.val - i.val) ≤ h (chain j) ∧ h (chain i) < h (chain j)
  height_increasing : ∀ {ω η}, DPlus D ω η → h ω < h η
  irreflexive : ∀ ω, ¬ DPlus D ω ω
  asymmetric : ∀ {ω η}, DPlus D ω η → ¬ DPlus D η ω
  transitive : ∀ {ω η ζ}, DPlus D ω η → DPlus D η ζ → DPlus D ω ζ
  well_founded : WellFounded (DPlus D)
  least : PointwiseLeastAdmissible birth D h
  unique_least : ∀ c, PointwiseLeastAdmissible birth D c → ∀ η, h η = c η

-- The fixed-point obstruction from the incoming-height bound.
/-- A self-loop's height is bounded by the incoming maximum and cannot equal its successor. -/
theorem no_stable_self_loop_timestamp (h m : Nat) : ¬ (h ≤ m ∧ h = 1 + m) := by
  intro ⟨bound, recurrence⟩
  rw [recurrence, Nat.add_comm 1 m] at bound
  exact Nat.not_lt_of_ge bound (Nat.lt_succ_self m)

-- A self-loop contributes its own timestamp to the incoming maximum.
/-- When the active pair `(v, v)` belongs to the snapshot, its recursive incoming-maximum
    timestamp equation has no solution at an attained maximum of that snapshot. -/
theorem no_stable_incoming_self_loop_timestamp {V : Type u}
    (active : V × V → Prop) (height : V × V → Nat) (v : V) (m : Nat)
    (loop : active (v, v))
    (maximum : AttainedHeightMaximum (fun e => active e ∧ e.2 = v) height m) :
    height (v, v) ≠ 1 + m := by
  intro recurrence
  exact no_stable_self_loop_timestamp (height (v, v)) m
    ⟨maximum.1 (v, v) ⟨loop, rfl⟩, recurrence⟩

-- At least one unit of increase on each re-evaluation.
/-- The post-insertion maximum includes the candidate height, so re-evaluation adds at least one. -/
theorem re_eval_strict_increase (m₀ h : Nat) : h + 1 ≤ Ψ m₀ h := by
  unfold Ψ
  rw [Nat.add_comm 1 (max m₀ h)]
  exact Nat.succ_le_succ (Nat.le_max_right m₀ h)

-- Re-evaluation grows by at least one even when expressed as a difference.
/-- Subtracting the current height from the new height leaves at least one unit of increase. -/
theorem re_eval_increment (m₀ h : Nat) : 1 ≤ Ψ m₀ h - h := by
  exact Nat.le_sub_of_add_le (by rw [Nat.add_comm]; exact re_eval_strict_increase m₀ h)

-- The post-insertion equation has no fixed point.
/-- For every pre-insertion maximum, no candidate satisfies `h = 1 + max m₀ h`. -/
theorem no_stable_post_insertion_timestamp (m₀ h : Nat) : Ψ m₀ h ≠ h := by
  exact Nat.ne_of_gt (re_eval_strict_increase m₀ h)

-- No finite timestamp solves the explicit post-insertion equation.
/-- For every pre-insertion maximum `m₀`, the equation `h = 1 + max m₀ h` has no solution. -/
theorem no_post_insertion_solution (m₀ : Nat) : ¬ ∃ h : Nat, h = 1 + max m₀ h := by
  intro ⟨h, equation⟩
  exact no_stable_post_insertion_timestamp m₀ h equation.symm

-- Exact re-evaluation height after any number of steps.
/-- Starting at `m₀ + 1`, the iterate stays above `m₀` and grows by exactly one per step. -/
theorem re_eval_iterate_formula (m₀ j : Nat) : reEvalHeight m₀ j = m₀ + j + 1 := by
  induction j with
  | zero => rfl
  | succ j ih =>
    have bound : m₀ ≤ m₀ + j + 1 := Nat.le_trans (Nat.le_add_right m₀ j) (Nat.le_succ _)
    rw [reEvalHeight, ih, Ψ, Nat.max_eq_right bound, Nat.add_comm 1]
    exact congrArg (· + 1) (Nat.add_assoc m₀ j 1)

-- A per-step increment accumulates between any two positions in a chain.
/-- Induction on the later index gives a lower bound equal to the distance between positions. -/
private theorem chain_height_distance_bound {k : Nat} {D : Ω → Ω → Prop}
    {chain : Fin k → Ω} {h : Ω → Nat}
    (creation : ChainCreationRecurrence D chain h) (i : Fin k) :
    ∀ (j : Nat) (inRange : j < k), i.val ≤ j →
      h (chain i) + (j - i.val) ≤ h (chain ⟨j, inRange⟩) := by
  intro j
  induction j with
  | zero =>
    intro inRange order
    have same : i = (⟨0, inRange⟩ : Fin k) := Fin.ext (Nat.eq_zero_of_le_zero order)
    subst i
    exact Nat.le_refl _
  | succ j ih =>
    intro inRange order
    by_cases same : i.val = j + 1
    · have sameIndex : i = (⟨j + 1, inRange⟩ : Fin k) := Fin.ext same
      rw [sameIndex, Nat.sub_self, Nat.add_zero]
      exact Nat.le_refl _
    · have before : i.val ≤ j := Nat.le_of_lt_succ (Nat.lt_of_le_of_ne order same)
      have earlier := ih (Nat.lt_trans (Nat.lt_succ_self j) inRange) before
      obtain ⟨predecessor, m, maximum, recurrence⟩ := creation j inRange
      have step : h (chain ⟨j, Nat.lt_trans (Nat.lt_succ_self j) inRange⟩) + 1 ≤
          h (chain ⟨j + 1, inRange⟩) := by
        rw [recurrence, Nat.add_comm 1 m]
        exact Nat.succ_le_succ (maximum.1 _ predecessor)
      rw [Nat.succ_sub before]
      change h (chain i) + ((j - i.val) + 1) ≤ h (chain ⟨j + 1, inRange⟩)
      rw [← Nat.add_assoc]
      exact Nat.le_trans (Nat.succ_le_succ earlier) step

-- The lower bound at every position relative to the first occurrence.
/-- The height at position `j` is at least the initial chain height plus `j`. -/
theorem chain_height_lower_bound {k : Nat} {D : Ω → Ω → Prop} {chain : Fin k → Ω} {h : Ω → Nat}
    (creation : ChainCreationRecurrence D chain h) (nonempty : 0 < k) (j : Fin k) :
    h (chain ⟨0, nonempty⟩) + j.val ≤ h (chain j) :=
  chain_height_distance_bound creation ⟨0, nonempty⟩ j.val j.isLt (Nat.zero_le _)

-- The distance bound and strict increase between distinct ordered positions.
/-- Positions `i < j` are separated by at least `j - i` height units. -/
theorem chain_height_strict_mono {k : Nat} {D : Ω → Ω → Prop} {chain : Fin k → Ω} {h : Ω → Nat}
    (creation : ChainCreationRecurrence D chain h) {i j : Fin k} (order : i < j) :
    h (chain i) + (j.val - i.val) ≤ h (chain j) ∧ h (chain i) < h (chain j) := by
  have distance := chain_height_distance_bound creation i j.val j.isLt (Nat.le_of_lt order)
  have positive : 0 < j.val - i.val := Nat.sub_pos_of_lt order
  exact ⟨distance, Nat.lt_of_lt_of_le (Nat.lt_add_of_pos_right positive) distance⟩

-- The endpoint bound for a chain of at least two occurrences.
/-- A chain of `k` occurrences increases its height by at least `k - 1` from end to end. -/
theorem chain_height_endpoint_bound {k : Nat} {D : Ω → Ω → Prop} {chain : Fin k → Ω} {h : Ω → Nat}
    (creation : ChainCreationRecurrence D chain h) (two : 2 ≤ k) :
    let first : Fin k := ⟨0, Nat.lt_of_lt_of_le (by decide : 0 < 2) two⟩
    let last : Fin k := ⟨k - 1, Nat.sub_lt (Nat.lt_of_lt_of_le (by decide : 0 < 2) two)
      (Nat.zero_lt_succ 0)⟩
    h (chain first) + k - 1 ≤ h (chain last) := by
  dsimp
  have positive := Nat.lt_of_lt_of_le (by decide : 0 < 2) two
  rw [Nat.add_sub_assoc (Nat.succ_le_of_lt positive)]
  exact chain_height_lower_bound creation positive
    ⟨k - 1, Nat.sub_lt positive (Nat.zero_lt_succ 0)⟩

-- The unshifted and shifted source-maximum specifications are equivalent.
/-- Adding one to an attained maximum with floor zero gives exactly the attained maximum
    of successor heights with floor one. Subtracting one recovers the original maximum. -/
theorem source_max_shifted_iff (D : Ω → Ω → Prop) (h : Ω → Nat) (η : Ω) :
    (∃ m, AttainedHeightMaximum (fun ω => D ω η) h m ∧ h η = 1 + m) ↔
    ShiftedSourceMaximum D h η := by
  constructor
  · intro ⟨m, ⟨bounds, attained⟩, recurrence⟩
    rw [Nat.add_comm 1 m] at recurrence
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · rw [recurrence]
      exact Nat.succ_le_succ (Nat.zero_le m)
    · intro ω predecessor
      rw [recurrence]
      exact Nat.succ_le_succ (bounds ω predecessor)
    · rcases attained with zero | ⟨ω, predecessor, equal⟩
      · exact Or.inl (recurrence.trans (congrArg (· + 1) zero))
      · exact Or.inr ⟨ω, predecessor, recurrence.trans (congrArg (· + 1) equal)⟩
  · intro ⟨⟨floor, bounds⟩, attained⟩
    have recurrence : h η = (h η - 1) + 1 := (Nat.sub_add_cancel floor).symm
    refine ⟨h η - 1, ⟨?_, ?_⟩, recurrence.trans (Nat.add_comm _ _)⟩
    · intro ω predecessor
      have bound := bounds ω predecessor
      rw [recurrence] at bound
      exact Nat.le_of_succ_le_succ bound
    · rcases attained with one | ⟨ω, predecessor, equal⟩
      · exact Or.inl (congrArg (· - 1) one)
      · exact Or.inr ⟨ω, predecessor, (congrArg (· - 1) equal).trans (Nat.add_sub_cancel _ _)⟩

-- The source-maximum specification supplies the recurrence along a direct dependency chain.
/-- Each successor with a direct predecessor is born at a positive tick, where the shifted
    specification yields the attained incoming maximum used by the chain bounds. -/
theorem source_max_chain_creation {k : Nat} {birth : Ω → Nat} {D : Ω → Ω → Prop}
    {chain : Fin k → Ω} {h : Ω → Nat} (birthRules : CausalBirthRules birth D)
    (source : SourceMaximumHeight birth D h) (dependencies : DirectDependencyChain D chain) :
    ChainCreationRecurrence D chain h := by
  intro i next
  have predecessor := dependencies i next
  have later := Nat.lt_of_le_of_lt (Nat.zero_le _) (birthRules.predecessor_earlier predecessor)
  exact ⟨predecessor, (source_max_shifted_iff D h _).2 (source.2 _ later)⟩

-- The source-maximum height is admissible.
/-- The shifted recurrence supplies the later-birth floor and every direct dependency bound. -/
theorem source_max_is_admissible {birth : Ω → Nat} {D : Ω → Ω → Prop} {h : Ω → Nat}
    (birthRules : CausalBirthRules birth D) (source : SourceMaximumHeight birth D h) :
    AdmissibleLabeling birth D h := by
  constructor
  · intro η later
    exact (source.2 η later).1.1
  · intro ω η predecessor
    rcases Nat.eq_zero_or_pos (birth η) with initial | later
    · exact False.elim (birthRules.initial_no_predecessors η initial ω predecessor)
    · exact (source.2 η later).1.2 ω predecessor

-- The source-maximum height is bounded by every admissible labeling.
/-- Strong induction on birth tick compares the initialized height or its attaining
    predecessor with the corresponding admissible lower bound. -/
theorem source_max_pointwise_least {birth : Ω → Nat} {D : Ω → Ω → Prop} {h c : Ω → Nat}
    (birthRules : CausalBirthRules birth D) (source : SourceMaximumHeight birth D h)
    (admissible : AdmissibleLabeling birth D c) (η : Ω) : h η ≤ c η := by
  have compare : ∀ n, ∀ occurrence, birth occurrence = n → h occurrence ≤ c occurrence := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro occurrence tick
      rcases n with _ | n
      · rw [source.1 occurrence tick]
        exact Nat.zero_le _
      · have later : 0 < birth occurrence := tick.symm ▸ Nat.zero_lt_succ n
        rcases (source.2 occurrence later).2 with floor | ⟨ω, predecessor, attained⟩
        · rw [floor]
          exact admissible.1 occurrence later
        · have earlier := birthRules.predecessor_earlier predecessor
          rw [tick] at earlier
          have smaller := ih (birth ω) earlier ω rfl
          rw [attained]
          exact Nat.le_trans (Nat.succ_le_succ smaller) (admissible.2 ω occurrence predecessor)
  exact compare (birth η) η rfl

-- The recurrence determines a unique source-maximum height.
/-- Each of two source-maximum labelings is admissible and pointwise bounded by the other. -/
theorem source_max_unique_least {birth : Ω → Nat} {D : Ω → Ω → Prop} {h₁ h₂ : Ω → Nat}
    (birthRules : CausalBirthRules birth D) (first : SourceMaximumHeight birth D h₁)
    (second : SourceMaximumHeight birth D h₂) (η : Ω) : h₁ η = h₂ η :=
  Nat.le_antisymm
    (source_max_pointwise_least birthRules first (source_max_is_admissible birthRules second) η)
    (source_max_pointwise_least birthRules second (source_max_is_admissible birthRules first) η)

-- Concatenation of nonempty dependency paths.
/-- Appending each step of the second path to the first proves transitivity of `DPlus D`. -/
theorem dplus_trans {D : Ω → Ω → Prop} {ω η ζ : Ω}
    (first : DPlus D ω η) (second : DPlus D η ζ) : DPlus D ω ζ := by
  induction second with
  | single step => exact DPlus.tail first step
  | tail _ step ih => exact DPlus.tail ih step

-- Every nonempty dependency path strictly increases the height.
/-- Each step contributes a strict increase, and induction composes the increases by transitivity. -/
theorem dplus_height_strict_increase {birth : Ω → Nat} {D : Ω → Ω → Prop} {h : Ω → Nat}
    (admissible : AdmissibleLabeling birth D h) {ω η : Ω} (path : DPlus D ω η) : h ω < h η := by
  induction path with
  | single step => exact admissible.2 _ _ step
  | tail _ step ih => exact Nat.lt_trans ih (admissible.2 _ _ step)

-- Theorem 1.4.5 and §1.4.9 on creation-occurrence dependencies.
/-- The closure is a well-founded strict order under the height measure, and the
    source-maximum recurrence supplies the unique pointwise least admissible height. -/
theorem monotonicity_of_history {birth : Ω → Nat} {D : Ω → Ω → Prop} {h : Ω → Nat}
    (birthRules : CausalBirthRules birth D) (source : SourceMaximumHeight birth D h) :
    HistoryMonotonicity birth D h := by
  have admissible := source_max_is_admissible birthRules source
  have increases : ∀ {ω η}, DPlus D ω η → h ω < h η := dplus_height_strict_increase admissible
  have least : PointwiseLeastAdmissible birth D h :=
    ⟨admissible, fun _ candidate => source_max_pointwise_least birthRules source candidate⟩
  refine ⟨?_, @increases, ?_, ?_, @dplus_trans Ω D, ?_, least, ?_⟩
  · intro k chain dependencies i j order
    exact chain_height_strict_mono (source_max_chain_creation birthRules source dependencies) order
  · intro ω path
    exact Nat.lt_irrefl (h ω) (increases path)
  · intro ω η forward backward
    exact Nat.lt_asymm (increases forward) (increases backward)
  · exact Subrelation.wf (fun path => increases path) (measure h).wf
  · intro c candidate η
    exact Nat.le_antisymm (least.2 c candidate.1 η) (candidate.2 h admissible η)

#print axioms no_post_insertion_solution
#print axioms chain_height_endpoint_bound
#print axioms monotonicity_of_history
