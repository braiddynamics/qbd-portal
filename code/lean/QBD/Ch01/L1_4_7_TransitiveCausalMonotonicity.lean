module

public import QBD.Ch01.Defs

@[expose] public section

namespace QBD.Ch01

universe u

variable {Ω : Type u}

-- The local creation recurrence for consecutive occurrences in a finite chain.
def ChainCreationRecurrence {k : Nat} (D : Ω → Ω → Prop) (chain : Fin k → Ω)
    (h : Ω → Nat) : Prop :=
  ∀ (i : Nat) (next : i + 1 < k),
    let predecessor := chain ⟨i, Nat.lt_trans (Nat.lt_succ_self i) next⟩
    let successor := chain ⟨i + 1, next⟩
    D predecessor successor ∧
      ∃ m : Nat, AttainedHeightMaximum (fun ω => D ω successor) h m ∧ h successor = 1 + m

-- Consecutive occurrences are direct dependencies in their creation snapshots.
def DirectDependencyChain {k : Nat} (D : Ω → Ω → Prop) (chain : Fin k → Ω) : Prop :=
  ∀ (i : Nat) (next : i + 1 < k),
    D (chain ⟨i, Nat.lt_trans (Nat.lt_succ_self i) next⟩) (chain ⟨i + 1, next⟩)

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

/-- Admissible heights increase along the nonempty transitive closure. -/
theorem dplus_height_strict_increase {birth : Ω → Nat} {D : Ω → Ω → Prop} {h : Ω → Nat}
    (admissible : AdmissibleLabeling birth D h) {ω η : Ω} (path : Reachable D ω η) : h ω < h η :=
  have strict : StrictCausalMonotonicity D h := fun _ _ step => admissible.2 _ _ step
  strict.onReachable path

end QBD.Ch01

#print axioms QBD.Ch01.chain_height_strict_mono
#print axioms QBD.Ch01.chain_height_endpoint_bound
#print axioms QBD.Ch01.dplus_height_strict_increase
