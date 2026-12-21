module

public import QBD.Ch06.Defs

@[expose] public section

namespace QBD.Ch06

@[simp] theorem Crossing.inverse_inverse (g : Crossing n) : g.inverse.inverse = g := by
  cases g with | mk i p => cases p <;> rfl

@[simp] theorem Crossing.inverse_sign (g : Crossing n) : g.inverse.sign = -g.sign := by
  cases g with | mk i p => cases p <;> rfl

theorem BraidEquiv.append_right {a b : BraidWord n} (h : BraidEquiv a b) (suffix : BraidWord n) :
    BraidEquiv (a ++ suffix) (b ++ suffix) := by
  induction h with
  | refl => exact .refl _
  | symm _ ih => exact .symm ih
  | trans _ _ ih₁ ih₂ => exact .trans ih₁ ih₂
  | cons g _ ih => exact .cons g ih
  | cancel g tail => exact .cancel g (tail ++ suffix)
  | braid i j h tail => exact .braid i j h (tail ++ suffix)
  | commute i j h tail => exact .commute i j h (tail ++ suffix)

theorem BraidEquiv.append_left {a b : BraidWord n} (h : BraidEquiv a b) (head : BraidWord n) :
    BraidEquiv (head ++ a) (head ++ b) := by
  induction head with
  | nil => exact h
  | cons g _ ih => exact .cons g ih

theorem writhe_append (a b : BraidWord n) : writhe (a ++ b) = writhe a + writhe b := by
  induction a with
  | nil => simp [writhe]
  | cons g _ ih => simp [writhe, ih, Int.add_assoc]

theorem BraidEquiv.writhe_eq (h : BraidEquiv a b) : writhe a = writhe b := by
  induction h with
  | refl => rfl
  | symm _ ih => exact ih.symm
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂
  | cons g _ ih => simp [writhe, ih]
  | cancel g tail => simp [writhe]; omega
  | braid | commute => rfl

def s1 : Crossing 3 := generator 0
def s2 : Crossing 3 := generator 1

/-- The undirected edge between adjacent strand positions used by a crossing in the word. -/
def StrandAdjacent (word : BraidWord n) (i j : Fin n) : Prop :=
  ∃ g ∈ word, (i.val = g.index.val ∧ j.val = g.index.val + 1) ∨
    (j.val = g.index.val ∧ i.val = g.index.val + 1)

def StrandConnected (word : BraidWord n) : Prop :=
  ∀ i j : Fin n, i = j ∨ QBD.Reachable (StrandAdjacent word) i j

private theorem cut_has_crossing {word : BraidWord n} (connected : StrandConnected word)
    (cut : Fin (n - 1)) : cut ∈ word.map Crossing.index := by
  apply Decidable.byContradiction
  intro absent
  have cutBound := cut.isLt
  let left : Fin n := ⟨cut.val, by omega⟩
  let right : Fin n := ⟨cut.val + 1, by omega⟩
  have preserves {i j : Fin n} (h : StrandAdjacent word i j) :
      i.val ≤ cut.val ↔ j.val ≤ cut.val := by
    obtain ⟨g, hg, endpoints⟩ := h
    have different : g.index.val ≠ cut.val := by
      intro he
      exact absent (List.mem_map.mpr ⟨g, hg, Fin.ext he⟩)
    rcases endpoints with ⟨hi, hj⟩ | ⟨hj, hi⟩ <;> omega
  obtain same | path := connected left right
  · have hv := congrArg Fin.val same
    dsimp [left, right] at hv
    omega
  · have reachPreserves {i j : Fin n} (path : QBD.Reachable (StrandAdjacent word) i j) :
        i.val ≤ cut.val ↔ j.val ≤ cut.val := by
      induction path with
      | single h => exact preserves h
      | tail _ h ih => exact ih.trans (preserves h)
    have impossible := (reachPreserves path).mp (Nat.le_refl cut.val)
    change cut.val + 1 ≤ cut.val at impossible
    omega

/-- Every cut between consecutive strands must be crossed at least once. -/
theorem strand_connected_crossing_lower_bound {word : BraidWord n}
    (connected : StrandConnected word) : n - 1 ≤ word.length := by
  have subset : List.finRange (n - 1) ⊆ word.map Crossing.index :=
    fun cut _ => cut_has_crossing connected cut
  simpa using (List.nodup_finRange (n - 1)).length_le_of_subset subset

private theorem fin_three_cases (i : Fin 3) : i = 0 ∨ i = 1 ∨ i = 2 := by
  have bound := i.isLt
  have casesI : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 := by omega
  rcases casesI with h | h | h
  · exact .inl (Fin.ext h)
  · exact .inr (.inl (Fin.ext h))
  · exact .inr (.inr (Fin.ext h))

theorem tripartite_reference_connected :
    StrandConnected [s1, s2] ∧ ([s1, s2] : BraidWord 3).length = 3 - 1 := by
  refine ⟨?_, rfl⟩
  have e01 : StrandAdjacent [s1, s2] 0 1 := ⟨s1, by simp, .inl ⟨rfl, rfl⟩⟩
  have e10 : StrandAdjacent [s1, s2] 1 0 := ⟨s1, by simp, .inr ⟨rfl, rfl⟩⟩
  have e12 : StrandAdjacent [s1, s2] 1 2 := ⟨s2, by simp, .inl ⟨rfl, rfl⟩⟩
  have e21 : StrandAdjacent [s1, s2] 2 1 := ⟨s2, by simp, .inr ⟨rfl, rfl⟩⟩
  intro i j
  rcases fin_three_cases i with rfl | rfl | rfl <;>
    rcases fin_three_cases j with rfl | rfl | rfl
  · exact .inl rfl
  · exact .inr (.single e01)
  · exact .inr (.tail (.single e01) e12)
  · exact .inr (.single e10)
  · exact .inl rfl
  · exact .inr (.single e12)
  · exact .inr (.tail (.single e21) e10)
  · exact .inr (.single e21)
  · exact .inl rfl

theorem connected_crossing_cost_gap {word : BraidWord n} {unitCost : Nat}
    (higher : 4 ≤ n) (connected : StrandConnected word) (costPos : 0 < unitCost) :
    CrossingComplexity unitCost 2 < CrossingComplexity unitCost word.length := by
  have count := strand_connected_crossing_lower_bound connected
  exact Nat.mul_lt_mul_of_pos_left (by omega) costPos

namespace ArtinBraid

def ofWord (word : BraidWord n) : ArtinBraid n := Quot.mk _ word

def mul (a b : ArtinBraid n) : ArtinBraid n :=
  Quot.liftOn a
    (fun x => Quot.liftOn b (fun y => ofWord (x ++ y))
      (fun _ _ h => Quot.sound (h.append_left x)))
    (fun _ _ h => Quot.inductionOn b fun z => Quot.sound (h.append_right z))

instance : Mul (ArtinBraid n) := ⟨mul⟩
instance : One (ArtinBraid n) := ⟨ofWord []⟩

def exponentSum (b : ArtinBraid n) : Int := Quot.liftOn b writhe fun _ _ h => h.writhe_eq

theorem mul_assoc (a b c : ArtinBraid n) : (a * b) * c = a * (b * c) := by
  induction a using Quot.inductionOn with | _ a =>
    induction b using Quot.inductionOn with | _ b =>
      induction c using Quot.inductionOn with | _ c =>
        exact congrArg ofWord (List.append_assoc a b c)

theorem one_mul (b : ArtinBraid n) : 1 * b = b := by
  exact Quot.inductionOn b fun _ => rfl

theorem mul_one (b : ArtinBraid n) : b * 1 = b := by
  exact Quot.inductionOn b fun w => congrArg ofWord (List.append_nil w)

def IsAbelian (n : Nat) : Prop := ∀ a b : ArtinBraid n, a * b = b * a

/-- An inverse representative cancels from the middle out. -/
theorem cancel_reverse (word : BraidWord n) :
    BraidEquiv ((word.reverse.map Crossing.inverse) ++ word) [] := by
  induction word with
  | nil => exact .refl _
  | cons g tail ih =>
    simp only [List.reverse_cons, List.map_append, List.map_cons, List.map_nil, List.append_assoc]
    have cancel : BraidEquiv (g.inverse :: g :: tail) tail := by
      simpa only [Crossing.inverse_inverse] using BraidEquiv.cancel g.inverse tail
    exact .trans (cancel.append_left _) ih

/-- Multiplication has a left and a right inverse for every braid class. -/
theorem exists_inverse (b : ArtinBraid n) : ∃ c, c * b = 1 ∧ b * c = 1 := by
  induction b using Quot.inductionOn with | _ w =>
    refine ⟨ofWord (w.reverse.map Crossing.inverse), Quot.sound (cancel_reverse w), ?_⟩
    have h := cancel_reverse (w.reverse.map Crossing.inverse)
    simp [List.map_reverse, List.map_map, Function.comp_def] at h
    exact Quot.sound (by simpa [List.map_reverse] using h)

end ArtinBraid

end QBD.Ch06

#print axioms QBD.Ch06.strand_connected_crossing_lower_bound
#print axioms QBD.Ch06.tripartite_reference_connected
#print axioms QBD.Ch06.connected_crossing_cost_gap
