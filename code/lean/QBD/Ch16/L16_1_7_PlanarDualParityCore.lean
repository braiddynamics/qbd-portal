module
public import QBD.Ch16.Defs
@[expose] public section

namespace QBD.Ch16

def walkChanges (b : V → Bool) (v : V) : List V → Nat
  | [] => 0
  | w :: ws => colorChange (b v) (b w) + walkChanges b w ws

private theorem colorChange_triangle (a b c : Bool) :
    (colorChange a b % 2 + colorChange b c) % 2 = colorChange a c := by
  cases a <;> cases b <;> cases c <;> decide

theorem walkChanges_mod (b : V → Bool) (v : V) (vs : List V) :
    walkChanges b v vs % 2 = colorChange (b v) (b (vs.getLastD v)) := by
  induction vs generalizing v with
  | nil => simp [walkChanges, colorChange]
  | cons w ws ih =>
    simp only [List.getLastD_cons]
    change (colorChange (b v) (b w) + walkChanges b w ws) % 2 =
      colorChange (b v) (b (ws.getLastD w))
    rw [Nat.add_mod, ih]
    exact colorChange_triangle _ _ _

theorem closedWalk_even (b : V → Bool) (v : V) (vs : List V)
    (h : vs.getLastD v = v) : walkChanges b v vs % 2 = 0 := by
  rw [walkChanges_mod, h]
  simp [colorChange]

theorem oppositeColors_odd (b : V → Bool) (v : V) (vs : List V)
    (hstart : b v = true) (hend : b (vs.getLastD v) = false) :
    walkChanges b v vs % 2 = 1 := by
  rw [walkChanges_mod, hstart, hend]
  rfl

def degree [DecidableEq V] (edges : List (V × V)) (v : V) : Nat :=
  sumOver edges (fun e => (if v = e.1 then 1 else 0) + (if v = e.2 then 1 else 0))

/-- The vertex enumeration contains each endpoint exactly once. Loops count twice. -/
theorem degree_sum [DecidableEq V] (edges : List (V × V)) (vs : List V)
    (h : ∀ e ∈ edges, vs.countP (fun v => decide (v = e.1)) = 1 ∧
      vs.countP (fun v => decide (v = e.2)) = 1) :
    sumOver vs (degree edges) = 2 * edges.length := by
  unfold degree
  rw [sumOver_swap]
  have each : ∀ e ∈ edges,
      sumOver vs (fun v => (if v = e.1 then 1 else 0) + (if v = e.2 then 1 else 0)) = 2 := by
    intro e he
    rw [sumOver_add]
    have h₁ := (sumOver_countP vs (fun v => decide (v = e.1))).trans (h e he).1
    have h₂ := (sumOver_countP vs (fun v => decide (v = e.2))).trans (h e he).2
    simp only [decide_eq_true_eq] at h₁ h₂
    rw [h₁, h₂]
  rw [sumOver_congr edges each, sumOver_const, Nat.mul_comm]

theorem oddCount_mod (vs : List V) (d : V → Nat) :
    vs.countP (fun v => d v % 2 == 1) % 2 = sumOver vs d % 2 := by
  induction vs with
  | nil => rfl
  | cons v vs ih =>
    simp only [List.countP_cons, sumOver, List.map_cons, List.sum_cons] at ih ⊢
    by_cases hv : d v % 2 = 1 <;> simp [hv] <;> omega

theorem oddDegreeCount_even [DecidableEq V] (edges : List (V × V)) (vs : List V)
    (h : ∀ e ∈ edges, vs.countP (fun v => decide (v = e.1)) = 1 ∧
      vs.countP (fun v => decide (v = e.2)) = 1) :
    vs.countP (fun v => degree edges v % 2 == 1) % 2 = 0 := by
  rw [oddCount_mod, degree_sum edges vs h]
  omega

/-- A closed vertex class has even parity of odd degrees. In a graph with two
odd vertices, a cut without crossing edges therefore cannot separate them. -/
theorem two_odd_vertices_same_component [DecidableEq V] (edges : List (V × V))
    (vs : List V) (u v : V)
    (hcoverage : ∀ x, vs.countP (fun y => decide (y = x)) = 1)
    (hodd : ∀ x, degree edges x % 2 = 1 ↔ x = u ∨ x = v)
    (side : V → Bool) (hclosed : ∀ e ∈ edges, side e.1 = side e.2) :
    side u = side v := by
  let selected := vs.filter side
  let internal := edges.filter (fun e => side e.1)
  have countSelected {x : V} (hx : side x = true) :
      selected.countP (fun y => decide (y = x)) = 1 := by
    unfold selected
    rw [List.countP_filter, ← hcoverage x]
    apply List.countP_congr
    intro y _
    simp only [Bool.and_eq_true, decide_eq_true_eq]
    exact ⟨And.left, fun h => ⟨h, h ▸ hx⟩⟩
  have hcov (e : V × V) (he : e ∈ internal) :
      selected.countP (fun y => decide (y = e.1)) = 1 ∧
      selected.countP (fun y => decide (y = e.2)) = 1 := by
    obtain ⟨he', hside⟩ := List.mem_filter.mp he
    exact ⟨countSelected hside, countSelected ((hclosed e he').symm.trans hside)⟩
  have degreeInternal {x : V} (hx : side x = true) :
      degree internal x = degree edges x := by
    unfold internal degree
    clear hcov hodd internal
    induction edges with
    | nil => rfl
    | cons e es ih =>
      have ht := ih (fun f hf => hclosed f (List.mem_cons_of_mem _ hf))
      have he := hclosed e List.mem_cons_self
      by_cases h : side e.1 = true
      · simp [h, sumOver] at ht ⊢
        rw [ht]
      · have h₁ : x ≠ e.1 := fun h' => h (h' ▸ hx)
        have h₂ : x ≠ e.2 := fun h' => h (he.trans (h' ▸ hx))
        simpa [h, sumOver, h₁, h₂] using ht
  have parity := oddDegreeCount_even internal selected hcov
  have impossible (x y : V) (hx : side x = true) (hy : side y = false)
      (hxy : ∀ z, degree edges z % 2 = 1 ↔ z = x ∨ z = y) : False := by
    have heq : selected.countP (fun z => degree internal z % 2 == 1) =
        selected.countP (fun z => decide (z = x)) := by
      apply List.countP_congr
      intro z hz
      have hs := (List.mem_filter.mp hz).2
      rw [beq_iff_eq, decide_eq_true_eq, degreeInternal hs, hxy]
      exact ⟨fun h => h.resolve_right (fun eq => by simp [eq, hy] at hs), Or.inl⟩
    rw [heq, countSelected hx] at parity
    contradiction
  cases hu : side u <;> cases hv : side v
  · rfl
  · exact (impossible v u hv hu (fun x => (hodd x).trans or_comm)).elim
  · exact (impossible u v hu hv hodd).elim
  · rfl

/-- Reachability in a list of undirected edges, in either orientation. -/
inductive EdgeReachable (edges : List (V × V)) (u : V) : V → Prop
  | refl : EdgeReachable edges u u
  | step : EdgeReachable edges u x → ((x, y) ∈ edges ∨ (y, x) ∈ edges) →
      EdgeReachable edges u y

theorem two_odd_vertices_reachable [DecidableEq V] (edges : List (V × V))
    (vs : List V) (u v : V)
    (hcoverage : ∀ x, vs.countP (fun y => decide (y = x)) = 1)
    (hodd : ∀ x, degree edges x % 2 = 1 ↔ x = u ∨ x = v) :
    EdgeReachable edges u v := by
  classical
  let side := fun x => decide (EdgeReachable edges u x)
  have hclosed : ∀ e ∈ edges, side e.1 = side e.2 := by
    intro e he
    have same : EdgeReachable edges u e.1 ↔ EdgeReachable edges u e.2 :=
      ⟨fun h => h.step (Or.inl he), fun h => h.step (Or.inr he)⟩
    by_cases h : EdgeReachable edges u e.1
    · simp [side, h, same.mp h]
    · have hn : ¬EdgeReachable edges u e.2 := fun hr => h (same.mpr hr)
      simp [side, h, hn]
  have hsame := two_odd_vertices_same_component edges vs u v hcoverage hodd side hclosed
  have hu : side u = true := decide_eq_true EdgeReachable.refl
  exact of_decide_eq_true (hsame.symm.trans hu)

def walkColorChanges (b : V → Bool) : List V → Nat
  | [] => 0
  | v :: vs => walkChanges b v vs

theorem walkColorChanges_mod (b : V → Bool) (v : V) (vs : List V) :
    walkColorChanges b vs % 2 = colorChange (b (vs.headD v)) (b (vs.getLastD v)) := by
  cases vs with
  | nil => simp [walkColorChanges, colorChange]
  | cons w ws =>
    simpa only [walkColorChanges, List.headD_cons, List.getLastD_cons] using walkChanges_mod b w ws

end QBD.Ch16
