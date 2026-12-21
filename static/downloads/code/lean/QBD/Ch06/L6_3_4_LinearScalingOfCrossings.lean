module

public import QBD.Ch06.BraidAlgebra

@[expose] public section

namespace QBD.Ch06

/-- Existence of a minimum follows by choosing a shortest equivalent word. -/
theorem exists_minimal_crossing_diagram (word : BraidWord n) :
    ∃ diagram, BraidEquiv word diagram ∧ IsMinimalCrossingDiagram diagram := by
  suffices ∀ bound (w : BraidWord n), w.length ≤ bound →
      ∃ d, BraidEquiv w d ∧ IsMinimalCrossingDiagram d by
    exact this word.length word (Nat.le_refl _)
  intro bound
  induction bound using Nat.strongRecOn with
  | ind bound ih =>
    intro w fits
    classical
    by_cases smaller : ∃ other, BraidEquiv w other ∧ other.length < w.length
    · obtain ⟨other, hw, shorter⟩ := smaller
      obtain ⟨d, hd, min⟩ := ih other.length (Nat.lt_of_lt_of_le shorter fits) other (Nat.le_refl _)
      exact ⟨d, hw.trans hd, min⟩
    · exact ⟨w, .refl w, fun other h => Nat.le_of_not_gt (fun lt => smaller ⟨other, h, lt⟩)⟩

/-- A diagram's quanta are counted by a baseline plus the per-crossing contributions. -/
def crossingQuanta (unitCost baseline : Nat) (word : BraidWord n) : Nat :=
  word.foldr (fun _ current => unitCost + current) baseline

theorem linear_scaling_of_crossings (unitCost baseline : Nat) (word : BraidWord n) :
    crossingQuanta unitCost baseline word = baseline + CrossingComplexity unitCost word.length := by
  induction word with
  | nil => simp [crossingQuanta, CrossingComplexity]
  | cons g tail ih =>
    simp only [crossingQuanta, List.foldr_cons] at ih ⊢
    simp only [List.length_cons, CrossingComplexity, Nat.mul_succ] at ih ⊢
    omega

def IsPositiveWord (word : BraidWord n) : Prop :=
  ∀ g ∈ word, g.positive = true

theorem writhe_eq_length_of_positive {word : BraidWord n} (positive : IsPositiveWord word) :
    writhe word = (word.length : Int) := by
  induction word with
  | nil => rfl
  | cons g tail ih =>
    have hg := positive g List.mem_cons_self
    have ht := ih (fun x hx => positive x (List.mem_cons_of_mem _ hx))
    simp [writhe, Crossing.sign, hg, ht]
    omega

theorem abs_writhe_le_length (word : BraidWord n) : (writhe word).natAbs ≤ word.length := by
  induction word with
  | nil => exact Nat.le_refl _
  | cons g tail ih =>
    have h := Int.natAbs_add_le g.sign (writhe tail)
    have unit : g.sign.natAbs = 1 := by cases g with | mk _ p => cases p <;> rfl
    simp only [unit] at h
    simp only [writhe, List.length_cons]
    omega

theorem positive_word_minimal {word : BraidWord n} (positive : IsPositiveWord word) :
    IsMinimalCrossingDiagram word := by
  intro other equivalent
  have h := abs_writhe_le_length other
  rwa [← equivalent.writhe_eq, writhe_eq_length_of_positive positive, Int.natAbs_natCast] at h

theorem positive_append_minimal {a b : BraidWord n} (ha : IsPositiveWord a) (hb : IsPositiveWord b) :
    IsMinimalCrossingDiagram (a ++ b) ∧ (a ++ b).length = a.length + b.length := by
  refine ⟨positive_word_minimal ?_, List.length_append⟩
  intro g hg
  exact (List.mem_append.mp hg).elim (ha g) (hb g)

end QBD.Ch06

#print axioms QBD.Ch06.linear_scaling_of_crossings
#print axioms QBD.Ch06.writhe_eq_length_of_positive
#print axioms QBD.Ch06.abs_writhe_le_length
#print axioms QBD.Ch06.positive_word_minimal
#print axioms QBD.Ch06.positive_append_minimal
