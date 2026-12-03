module

public import QBDMathlib.Ch11.Defs

@[expose] public section

open QBD.Ch11

namespace QBDMathlib.Ch11

variable {V : Type}

/-- The fresh vertex is `none`. The old edge relation is preserved on `some`. -/
def nucleate (G : CausalGraph V) {u v : V} (he : G.edge u v) : CausalGraph (Option V) where
  edge
    | some x, some y => G.edge x y
    | some x, none => x = v
    | none, some y => y = u
    | none, none => False
  irrefl x := by cases x with | none => exact id | some x => exact G.irrefl x
  asymm x y := by
    have huv : u ≠ v := fun h => G.irrefl v (h ▸ he)
    cases x <;> cases y
    · exact False.elim
    · intro h k
      exact huv (h.symm.trans k)
    · intro h k
      exact huv (k.symm.trans h)
    · exact G.asymm _ _

def directedTriangle (G : CausalGraph V) (x y z : V) : Prop :=
  G.edge x y ∧ G.edge y z ∧ G.edge z x

/-- Each new cycle has a unique representative starting at the fresh vertex. -/
theorem nucleation_fresh_triangle (G : CausalGraph V) {u v : V} (he : G.edge u v)
    (x y : Option V) :
    directedTriangle (nucleate G he) none x y ↔ x = some u ∧ y = some v := by
  cases x <;> cases y <;> simp [directedTriangle, nucleate]
  rintro rfl rfl
  exact he

theorem nucleation_old_triangle (G : CausalGraph V) {u v : V} (he : G.edge u v)
    (x y z : V) :
    directedTriangle (nucleate G he) (some x) (some y) (some z) ↔
      directedTriangle G x y z := Iff.rfl

theorem nucleation_adds_one_triangle [Fintype V] (G : CausalGraph V) {u v : V}
    (he : G.edge u v) :
    letI := Classical.decEq (Option V × Option V)
    letI := Classical.propDecidable
    ((Finset.univ : Finset (Option V × Option V)).filter
      (fun (x, y) => directedTriangle (nucleate G he) none x y)).card = 1 := by
  classical
  dsimp
  have h : (Finset.univ : Finset (Option V × Option V)).filter
      (fun (x, y) => directedTriangle (nucleate G he) none x y) = {(some u, some v)} := by
    ext z
    obtain ⟨x, y⟩ := z
    simp [nucleation_fresh_triangle]
  rw [h, Finset.card_singleton]

noncomputable def addedMass (n : Nat) : ℝ := (1/3) / (n + 1)

theorem addedMass_pos (n : Nat) : 0 < addedMass n := by
  unfold addedMass
  positivity

theorem addedMass_le (n : Nat) : addedMass n ≤ 1/3 := by
  unfold addedMass
  apply div_le_self (by norm_num)
  exact le_add_of_nonneg_left (Nat.cast_nonneg n)

noncomputable def atom (w : V) (x : V) : ℝ := by
  classical
  exact if x = w then 1 else 0

/-- Changing one sector while leaving the rest of the endpoint law fixed. -/
theorem measure_dilution (n : Nat) (oldSector stationary : V → ℝ) (w x : V) :
    let oldMass := stationary x + (1/3) * oldSector x
    let newMass := stationary x + (1/3) *
      (n / ((n : ℝ) + 1) * oldSector x + 1 / ((n : ℝ) + 1) * atom w x)
    newMass - oldMass = addedMass n * (atom w x - oldSector x) := by
  have h : (n : ℝ) + 1 ≠ 0 := by positivity
  dsimp [addedMass]
  field_simp
  ring

theorem nucleated_measures_valid [Fintype V] (G : CausalGraph V) {u v : V}
    (he : G.edge u v) :
    (∑ x, (causalDistribution (nucleate G he) (some u)).mass x) = 1 ∧
    (∑ x, (causalDistribution (nucleate G he) (some v)).mass x) = 1 :=
  ⟨(causalDistribution _ _).total, (causalDistribution _ _).total⟩

open Classical in
private theorem neighbors_option_count_general [Fintype V] (p : V → Prop) (q : Option V → Prop)
    (hs : ∀ x, q (some x) ↔ p x) :
    (neighbors (enumeration (Option V)) q).length =
      (neighbors (enumeration V) p).length + (if q none then 1 else 0) := by
  let embed : V ↪ Option V := ⟨some, fun _ _ h => Option.some.inj h⟩
  let old := neighbors (enumeration V) p
  let new := neighbors (enumeration (Option V)) q
  have hold : old.Nodup := (enumeration V).nodup.filter _
  have hnew : new.Nodup := (enumeration (Option V)).nodup.filter _
  change new.length = old.length + (if q none then 1 else 0)
  rw [← List.toFinset_card_of_nodup hnew, ← List.toFinset_card_of_nodup hold]
  have hnone : none ∉ old.toFinset.map embed := by simp [embed]
  have hsome (x : V) : some x ∈ old.toFinset.map embed ↔ p x := by
    simp [old, neighbors, (enumeration V).complete]
    constructor
    · rintro ⟨a, ha, h⟩
      have he : a = x := Option.some.inj h
      simpa [he] using ha
    · intro hx
      exact ⟨x, hx, rfl⟩
  have he : new.toFinset = if q none then insert none (old.toFinset.map embed)
      else old.toFinset.map embed := by
    split
    · rename_i hn
      ext x
      cases x with
      | none => simp [new, neighbors, (enumeration (Option V)).complete, hn]
      | some x => simp [new, neighbors, (enumeration (Option V)).complete, hs x, hsome]
    · rename_i hn
      ext x
      cases x with
      | none => simp [new, neighbors, (enumeration (Option V)).complete, hn, hnone]
      | some x => simp [new, neighbors, (enumeration (Option V)).complete, hs x, hsome]
  by_cases hn : q none <;> simp [he, hn, hnone, Finset.card_insert_of_notMem]

private theorem neighbors_option_count [Fintype V] (p : V → Prop) (q : Option V → Prop)
    (hn : q none) (hs : ∀ x, q (some x) ↔ p x) :
    (neighbors (enumeration (Option V)) q).length =
      (neighbors (enumeration V) p).length + 1 := by
  classical
  simpa [hn] using neighbors_option_count_general p q hs

open Classical in
private theorem fresh_sector [Fintype V] (c : V) (p : Option V → Prop) (hp : p none) :
    sector (enumeration (Option V)) (some c) p (1/3) none =
      (1/3) / ((neighbors (enumeration (Option V)) p).length : Rat) := by
  have hm : none ∈ neighbors (enumeration (Option V)) p := by
    simp [neighbors, (enumeration (Option V)).complete, hp]
  have he : (neighbors (enumeration (Option V)) p).isEmpty = false := by
    cases h : neighbors (enumeration (Option V)) p with
    | nil => simp [h] at hm
    | cons => rfl
  simp [sector, he, hp]

open Classical in
private theorem fresh_sector_zero [Fintype V] (c : V) (p : Option V → Prop) (hp : ¬ p none) :
    sector (enumeration (Option V)) (some c) p (1/3) none = 0 := by
  unfold sector
  split <;> simp_all [pointMass]

theorem nucleated_fresh_masses [Fintype V] (G : CausalGraph V) {u v : V} (he : G.edge u v) :
    (causalDistribution (nucleate G he) (some u)).mass none =
      addedMass (neighbors (enumeration V) (G.past u)).length ∧
    (causalDistribution (nucleate G he) (some v)).mass none =
      addedMass (neighbors (enumeration V) (G.future v)).length := by
  have huv : u ≠ v := fun h => G.irrefl v (h ▸ he)
  have hp : (nucleate G he).past (some u) none := rfl
  have hf : (nucleate G he).future (some v) none := rfl
  have hfp : ¬ (nucleate G he).future (some u) none := huv
  have hpf : ¬ (nucleate G he).past (some v) none := Ne.symm huv
  have hz (c : V) : pointMass (some c) (1/3) none = 0 := by
    simp [pointMass]
  constructor
  · change (↑(lazyMeasure (nucleate G he) (enumeration (Option V)) (1/3) (1/3) (some _) none) : ℝ) = _
    unfold lazyMeasure
    rw [hz, fresh_sector u _ hp, fresh_sector_zero u _ hfp, Rat.zero_add, Rat.add_zero,
      neighbors_option_count (G.past u) _ hp (fun _ => Iff.rfl)]
    push_cast
    rfl
  · change (↑(lazyMeasure (nucleate G he) (enumeration (Option V)) (1/3) (1/3) (some _) none) : ℝ) = _
    unfold lazyMeasure
    rw [hz, fresh_sector v _ hf, fresh_sector_zero v _ hpf, Rat.zero_add,
      neighbors_option_count (G.future v) _ hf (fun _ => Iff.rfl)]
    push_cast
    simp only [zero_add, addedMass]

open Classical in
private theorem sector_unchanged [Fintype V] (c x : V) (p : V → Prop)
    (q : Option V → Prop) (hf : ¬ q none) (hs : ∀ z, q (some z) ↔ p z) :
    sector (enumeration (Option V)) (some c) q (1/3) (some x) =
      sector (enumeration V) c p (1/3) x := by
  have hlen := neighbors_option_count_general p q hs
  simp only [ite_eq_right hf, Nat.add_zero] at hlen
  have hempty : (neighbors (enumeration (Option V)) q).isEmpty =
      (neighbors (enumeration V) p).isEmpty := by
    apply Bool.eq_iff_iff.mpr
    rw [List.isEmpty_iff_length_eq_zero, List.isEmpty_iff_length_eq_zero, hlen]
  simp [sector, hempty, hlen, hs x, pointMass]

open Classical in
private theorem sector_dilution_old [Fintype V] (c x : V) (p : V → Prop)
    (q : Option V → Prop) (hf : q none) (hs : ∀ z, q (some z) ↔ p z) :
    sector (enumeration (Option V)) (some c) q (1/3) (some x) -
      sector (enumeration V) c p (1/3) x =
      -((1/3 : Rat) / ((neighbors (enumeration V) p).length + 1 : Nat)) *
        sector (enumeration V) c p 1 x := by
  have hlen := neighbors_option_count p q hf hs
  have hnew : (neighbors (enumeration (Option V)) q).isEmpty = false := by
    apply Bool.eq_false_iff.mpr
    intro hem
    have hz := List.isEmpty_iff_length_eq_zero.mp hem
    omega
  by_cases he : (neighbors (enumeration V) p).isEmpty
  · have hz := List.isEmpty_iff_length_eq_zero.mp he
    have hn : ¬ p x := by
      intro hpx
      have hx : x ∈ neighbors (enumeration V) p := by
        simp [neighbors, (enumeration V).complete, hpx]
      rw [List.nil_of_isEmpty he] at hx
      exact List.not_mem_nil hx
    have hq : ¬ q (some x) := fun h => hn ((hs x).mp h)
    by_cases hc : x = c
    · subst x
      simp [sector, hnew, he, hz, hq, pointMass]
    · simp [sector, hnew, he, hz, hq, pointMass, hc]
  · have hpos : 0 < (neighbors (enumeration V) p).length :=
      Nat.pos_of_ne_zero fun h => he (List.isEmpty_iff_length_eq_zero.mpr h)
    have hrat : ((neighbors (enumeration V) p).length : Rat) ≠ 0 := by
      exact_mod_cast (Nat.ne_of_gt hpos)
    have hrat' : ((neighbors (enumeration V) p).length : Rat) + 1 ≠ 0 := by positivity
    by_cases hx : p x
    · simp only [sector, hnew, Bool.false_eq_true, ite_false, he, hs x, hx,
        ite_true, hlen, Nat.cast_add, Nat.cast_one]
      field_simp
      ring
    · simp [sector, hnew, he, hs x, hx]

/-- The change on each old vertex is the lost weight times its old normalized
past sector. The mass at the fresh vertex is given by `nucleated_fresh_masses`. -/
theorem nucleation_dilutes_past [Fintype V] (G : CausalGraph V) {u v : V}
    (he : G.edge u v) (x : V) :
    (causalDistribution (nucleate G he) (some u)).mass (some x) -
      (causalDistribution G u).mass x =
      -addedMass (neighbors (enumeration V) (G.past u)).length *
        (sector (enumeration V) u (G.past u) 1 x : ℝ) := by
  have huv : u ≠ v := fun h => G.irrefl v (h ▸ he)
  have hp : (nucleate G he).past (some u) none := rfl
  have hfp : ¬ (nucleate G he).future (some u) none := huv
  have hchange := sector_dilution_old u x (G.past u) _ hp (fun _ => Iff.rfl)
  have hsame := sector_unchanged u x (G.future u) _ hfp (fun _ => Iff.rfl)
  have hpoint : pointMass (some u) (1/3) (some x) = pointMass u (1/3) x := by
    classical
    simp [pointMass]
  change (↑(lazyMeasure (nucleate G he) (enumeration (Option V)) (1/3) (1/3) (some u) (some x)) : ℝ) -
    (↑(lazyMeasure G (enumeration V) (1/3) (1/3) u x) : ℝ) = _
  unfold lazyMeasure
  rw [hpoint, hsame]
  have h := congrArg (fun a : Rat => (a : ℝ)) hchange
  push_cast at h ⊢
  unfold addedMass
  linarith

theorem nucleation_dilutes_future [Fintype V] (G : CausalGraph V) {u v : V}
    (he : G.edge u v) (x : V) :
    (causalDistribution (nucleate G he) (some v)).mass (some x) -
      (causalDistribution G v).mass x =
      -addedMass (neighbors (enumeration V) (G.future v)).length *
        (sector (enumeration V) v (G.future v) 1 x : ℝ) := by
  have huv : u ≠ v := fun h => G.irrefl v (h ▸ he)
  have hf : (nucleate G he).future (some v) none := rfl
  have hpf : ¬ (nucleate G he).past (some v) none := Ne.symm huv
  have hchange := sector_dilution_old v x (G.future v) _ hf (fun _ => Iff.rfl)
  have hsame := sector_unchanged v x (G.past v) _ hpf (fun _ => Iff.rfl)
  have hpoint : pointMass (some v) (1/3) (some x) = pointMass v (1/3) x := by
    classical
    simp [pointMass]
  change (↑(lazyMeasure (nucleate G he) (enumeration (Option V)) (1/3) (1/3) (some v) (some x)) : ℝ) -
    (↑(lazyMeasure G (enumeration V) (1/3) (1/3) v x) : ℝ) = _
  unfold lazyMeasure
  rw [hpoint, hsame]
  have h := congrArg (fun a : Rat => (a : ℝ)) hchange
  push_cast at h ⊢
  unfold addedMass
  linarith

/-- Contract steps mapped to the same vertex, retaining a walk of no greater length. -/
private theorem map_walk {W : Type} {a : V → V → Prop} {b : W → W → Prop}
    (f : V → W) (h : ∀ x y, a x y → f x = f y ∨ b (f x) (f y))
    {x y : V} {n : Nat} (hw : CausalGraph.Walk a x y n) :
    ∃ m ≤ n, CausalGraph.Walk b (f x) (f y) m := by
  induction hw with
  | nil => exact ⟨0, Nat.le_refl _, .nil _⟩
  | @cons x z _ n e _ ih =>
    obtain ⟨m, hm, hp⟩ := ih
    rcases h x z e with he | he
    · exact ⟨m, by omega, he ▸ hp⟩
    · exact ⟨m+1, by omega, .cons he hp⟩

theorem nucleation_preserves_old_distance (G : CausalGraph V) {u v : V}
    (he : G.edge u v) (x y : V) :
    (nucleate G he).distance (some x) (some y) = G.distance x y := by
  let G₁ := nucleate G he
  have hback (x y : Option V) (h : G₁.undirAdj x y) :
      x.getD u = y.getD u ∨ G.undirAdj (x.getD u) (y.getD u) := by
    cases x <;> cases y
    · exact Or.inl rfl
    · rcases h with h | h
      · exact Or.inl h.symm
      · subst_vars
        exact Or.inr (Or.inl he)
    · rcases h with h | h
      · subst_vars
        exact Or.inr (Or.inr he)
      · exact Or.inl h
    · exact Or.inr h
  cases h₀ : G.distance x y with
  | none =>
    apply CausalGraph.shortestDistance_eq_none.mpr
    rintro ⟨n, hw⟩
    obtain ⟨m, _, hm⟩ := map_walk (·.getD u) hback hw
    exact CausalGraph.shortestDistance_eq_none.mp h₀ ⟨m, hm⟩
  | some n =>
    obtain ⟨hw, hmin⟩ := CausalGraph.shortestDistance_eq_some.mp h₀
    have hforward : G₁.UndirPath (some x) (some y) n := by
      clear h₀ hmin
      induction hw with
      | nil => exact .nil _
      | @cons a b _ _ e _ ih =>
        exact .cons (show G₁.undirAdj (some a) (some b) from e) ih
    apply CausalGraph.shortestDistance_eq_some.mpr
    refine ⟨hforward, ?_⟩
    intro m hw'
    obtain ⟨l, hle, hl⟩ := map_walk (·.getD u) hback hw'
    exact (hmin l hl).trans hle

/-- Entering the old graph from the fresh vertex takes one step to a center. -/
theorem nucleation_fresh_distance (G : CausalGraph V) {u v : V} (he : G.edge u v)
    (x : V) {du dv : Nat} (hu : G.distance u x = some du) (hv : G.distance v x = some dv) :
    (nucleate G he).distance none (some x) = some (min du dv + 1) := by
  let H := nucleate G he
  have hu₁ : H.distance (some u) (some x) = some du :=
    (nucleation_preserves_old_distance G he u x).trans hu
  have hv₁ : H.distance (some v) (some x) = some dv :=
    (nucleation_preserves_old_distance G he v x).trans hv
  obtain ⟨wu, huMin⟩ := CausalGraph.shortestDistance_eq_some.mp hu₁
  obtain ⟨wv, hvMin⟩ := CausalGraph.shortestDistance_eq_some.mp hv₁
  apply CausalGraph.shortestDistance_eq_some.mpr
  constructor
  · rcases le_total du dv with h | h
    · rw [min_eq_left h]
      exact .cons (show H.undirAdj none (some u) from Or.inl rfl) wu
    · rw [min_eq_right h]
      exact .cons (show H.undirAdj none (some v) from Or.inr rfl) wv
  · intro n hw
    cases hw with
    | @cons _ y _ m e rest =>
      cases y with
      | none => exact (e.elim id id).elim
      | some y =>
        change y = u ∨ y = v at e
        rcases e with rfl | rfl
        · have hm := huMin m rest
          exact Nat.add_le_add_right ((min_le_left du dv).trans hm) _
        · have hm := hvMin m rest
          exact Nat.add_le_add_right ((min_le_right du dv).trans hm) _

end QBDMathlib.Ch11
