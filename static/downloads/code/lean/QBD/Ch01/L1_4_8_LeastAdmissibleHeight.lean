module

public import QBD.Ch01.Defs

@[expose] public section

namespace QBD.Ch01

universe u

variable {Ω : Type u}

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

/-- The recurrence supplies the pointwise least admissible height. -/
theorem source_max_least_admissible {birth : Ω → Nat} {D : Ω → Ω → Prop} {h : Ω → Nat}
    (birthRules : CausalBirthRules birth D) (source : SourceMaximumHeight birth D h) :
    PointwiseLeastAdmissible birth D h :=
  ⟨source_max_is_admissible birthRules source, fun _ candidate =>
    source_max_pointwise_least birthRules source candidate⟩

/-- The concrete insertion height is the least height above zero and every incoming height. -/
theorem new_creation_height_least {N : Nat} (G : TimestampedGraph (AbstractEvent N))
    (source : AbstractEvent N) :
    (1 ≤ newCreationHeight G source ∧
      ∀ x, G.E (x, source) = true → G.H (x, source) < newCreationHeight G source) ∧
    ∀ c, 1 ≤ c → (∀ x, G.E (x, source) = true → G.H (x, source) < c) →
      newCreationHeight G source ≤ c := by
  obtain ⟨upper, attained⟩ := G.incomingMaximum_spec source
  simp only [newCreationHeight, Nat.add_comm 1]
  refine ⟨⟨Nat.succ_le_succ (Nat.zero_le _), fun x active => Nat.lt_succ_of_le (upper x active)⟩, ?_⟩
  intro c positive exceeds
  rcases attained with zero | ⟨x, active, height⟩
  · simpa only [zero] using positive
  · rw [height]
    exact Nat.succ_le_of_lt (exceeds x active)

end QBD.Ch01

#print axioms QBD.Ch01.source_max_least_admissible
#print axioms QBD.Ch01.source_max_unique_least
#print axioms QBD.Ch01.new_creation_height_least
