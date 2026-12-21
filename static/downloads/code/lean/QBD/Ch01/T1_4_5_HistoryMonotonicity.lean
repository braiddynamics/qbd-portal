module

public import QBD.Ch01.L1_3_6_BackwardAccumulation
public import QBD.Ch01.L1_4_6_TimestampIrreflexivity
public import QBD.Ch01.L1_4_7_TransitiveCausalMonotonicity
public import QBD.Ch01.L1_4_8_LeastAdmissibleHeight

@[expose] public section

namespace QBD.Ch01

universe u

variable {Ω : Type u}

-- The order and least-labeling conclusions of Monotonicity of History.
structure HistoryMonotonicity (birth : Ω → Nat) (D : Ω → Ω → Prop) (h : Ω → Nat) : Prop where
  chain_height_increasing : ∀ {k : Nat} {chain : Fin k → Ω}, DirectDependencyChain D chain →
    ∀ {i j : Fin k}, i < j → h (chain i) + (j.val - i.val) ≤ h (chain j) ∧ h (chain i) < h (chain j)
  height_increasing : ∀ {ω η}, Reachable D ω η → h ω < h η
  irreflexive : ∀ ω, ¬ Reachable D ω ω
  asymmetric : ∀ {ω η}, Reachable D ω η → ¬ Reachable D η ω
  transitive : ∀ {ω η ζ}, Reachable D ω η → Reachable D η ζ → Reachable D ω ζ
  well_founded : WellFounded (Reachable D)
  least : PointwiseLeastAdmissible birth D h
  unique_least : ∀ c, PointwiseLeastAdmissible birth D c → ∀ η, h η = c η

-- Theorem 1.4.5 and §1.4.9 on creation-occurrence dependencies.
/-- The closure is a well-founded strict order under the height measure, and the
    source-maximum recurrence supplies the unique pointwise least admissible height. -/
theorem monotonicity_of_history {birth : Ω → Nat} {D : Ω → Ω → Prop} {h : Ω → Nat}
    (birthRules : CausalBirthRules birth D) (source : SourceMaximumHeight birth D h) :
    HistoryMonotonicity birth D h := by
  have admissible := source_max_is_admissible birthRules source
  have increases : ∀ {ω η}, Reachable D ω η → h ω < h η := dplus_height_strict_increase admissible
  have least : PointwiseLeastAdmissible birth D h :=
    source_max_least_admissible birthRules source
  refine ⟨?_, @increases, ?_, ?_, @Reachable.trans Ω D, ?_, least, ?_⟩
  · intro k chain dependencies i j order
    exact chain_height_strict_mono (source_max_chain_creation birthRules source dependencies) order
  · have strict : StrictCausalMonotonicity D h := fun _ _ step => admissible.2 _ _ step
    exact dependency_irreflexive strict
  · intro ω η forward backward
    exact Nat.lt_asymm (increases forward) (increases backward)
  · exact Subrelation.wf (fun path => increases path) (measure h).wf
  · intro c candidate η
    exact Nat.le_antisymm (least.2 c candidate.1 η) (candidate.2 h admissible η)

/-- The dependent was inserted before the observation, and the predecessor was active
    and incoming to its source immediately before that insertion. -/
def SubstrateDep {N : Nat} (traj : SubstrateTrajectory N) (observation : Nat)
    (ω η : CreationOccurrence N) : Prop :=
  ∃ t, t < observation ∧ η ∈ traj.toTemporalEditHistory.ledger.increments t ∧
    ∃ e : CausalRelation (traj.state t),
      e.val.2 = η.edge.1 ∧ (traj.state t).activeOccurrence e = ω

/-- Occurrences retained at a given observation, including deleted occurrences. -/
abbrev SubstrateTrajectory.LedgerAt {N : Nat} (traj : SubstrateTrajectory N) (observation : Nat) :=
  {ω : CreationOccurrence N // ω ∈ (traj.state observation).ledger}

theorem substrate_causal_birth_rules {N : Nat} (traj : SubstrateTrajectory N) (observation : Nat) :
    CausalBirthRules (fun ω : traj.LedgerAt observation => ω.val.birth)
      (fun ω η => SubstrateDep traj observation ω.val η.val) := by
  have earlier (ω η : traj.LedgerAt observation)
      (dependency : SubstrateDep traj observation ω.val η.val) : ω.val.birth < η.val.birth := by
    obtain ⟨t, _, created, e, _, rflEq⟩ := dependency
    have listed := (traj.state_valid t).2.2.1 e
    have past := (traj.state_valid t).2.2.2.2.1 _ listed
    rw [rflEq] at past
    rw [(traj.increment_spec created).1]
    exact Nat.lt_succ_of_le past
  exact ⟨fun η zero ω dependency => Nat.not_lt_zero _ (zero ▸ earlier ω η dependency),
    fun {_ _} dependency => earlier _ _ dependency⟩

private theorem positive_birth_has_increment {N : Nat} (traj : SubstrateTrajectory N)
    (fromZero : traj.initial.tick = 0) {ω : CreationOccurrence N} (positive : 0 < ω.birth)
    {observation : Nat} (member : ω ∈ (traj.state observation).ledger) :
    ∃ t, t < observation ∧ ω ∈ traj.toTemporalEditHistory.ledger.increments t := by
  let ledger := traj.toTemporalEditHistory.ledger
  change ω ∈ ledger.occurrences observation at member
  induction observation with
  | zero =>
    have past : ω.birth ≤ traj.initial.tick := traj.initial_valid.2.2.2.2.1 _ member
    rw [fromZero] at past
    exact False.elim (Nat.not_lt_zero _ (Nat.lt_of_lt_of_le positive past))
  | succ observation ih =>
    rw [ledger.append_tick] at member
    rcases List.mem_append.1 member with old | new
    · obtain ⟨t, earlier, increment⟩ := ih old
      exact ⟨t, Nat.lt_trans earlier (Nat.lt_succ_self _), increment⟩
    · exact ⟨observation, Nat.lt_succ_self _, new⟩

/-- A run initialized at tick zero assigns the shifted incoming maximum to each later birth. -/
theorem substrate_source_maximum_height {N : Nat} (traj : SubstrateTrajectory N)
    (fromZero : traj.initial.tick = 0) (observation : Nat) :
    SourceMaximumHeight (fun ω : traj.LedgerAt observation => ω.val.birth)
      (fun ω η => SubstrateDep traj observation ω.val η.val) (fun ω => ω.val.height) := by
  constructor
  · intro η zero
    exact (traj.state_valid observation).2.2.2.2.2 _ η.property zero
  · intro η positive
    obtain ⟨t, beforeObservation, created⟩ := positive_birth_has_increment traj fromZero positive η.property
    let ledger := traj.toTemporalEditHistory.ledger
    let snapshot := (traj.state t).snapshot
    have maximumSpec := snapshot.incomingMaximum_spec η.val.edge.1
    apply (source_max_shifted_iff _ _ _).1
    refine ⟨snapshot.incomingMaximum η.val.edge.1, ⟨?_, ?_⟩, (traj.increment_spec created).2⟩
    · intro ω dependency
      obtain ⟨s, _, alsoCreated, e, incoming, active⟩ := dependency
      have same : s = t := by
        rcases Nat.lt_trichotomy s t with earlier | equal | later
        · exact False.elim (ledger_increments_disjoint ledger earlier alsoCreated created)
        · exact equal
        · exact False.elim (ledger_increments_disjoint ledger later created alsoCreated)
      subst s
      change ω.val.height ≤ snapshot.incomingMaximum η.val.edge.1
      rw [← active]
      obtain ⟨⟨u, v⟩, present⟩ := e
      change v = η.val.edge.1 at incoming
      change snapshot.H (u, v) ≤ snapshot.incomingMaximum η.val.edge.1
      rw [incoming] at present ⊢
      exact maximumSpec.1 u present
    · rcases maximumSpec.2 with zero | ⟨u, present, attained⟩
      · exact Or.inl zero
      · let e : CausalRelation (traj.state t) := ⟨(u, η.val.edge.1), present⟩
        have listed := (traj.state_valid t).2.2.1 e
        let ω : traj.LedgerAt observation :=
          ⟨(traj.state t).activeOccurrence e,
            ledger_monotone ledger (Nat.le_of_lt beforeObservation) listed⟩
        exact Or.inr ⟨ω, ⟨t, beforeObservation, created, e, rfl, rfl⟩, attained⟩

theorem substrate_history_monotonicity {N : Nat} (traj : SubstrateTrajectory N)
    (fromZero : traj.initial.tick = 0) (observation : Nat) :
    HistoryMonotonicity (fun ω : traj.LedgerAt observation => ω.val.birth)
      (fun ω η => SubstrateDep traj observation ω.val η.val) (fun ω => ω.val.height) :=
  monotonicity_of_history (substrate_causal_birth_rules traj observation)
    (substrate_source_maximum_height traj fromZero observation)

end QBD.Ch01

#print axioms QBD.Ch01.monotonicity_of_history
#print axioms QBD.Ch01.substrate_causal_birth_rules
#print axioms QBD.Ch01.substrate_source_maximum_height
#print axioms QBD.Ch01.substrate_history_monotonicity
