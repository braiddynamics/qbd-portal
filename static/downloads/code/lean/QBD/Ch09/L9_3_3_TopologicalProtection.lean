module

public import Std

@[expose] public section

namespace QBD.Ch09

/-- A crossing number realizes the minimum over all diagrams of the same knot. -/
def MinimumCrossings (isotopy : Setoid Diagram) (crossings : Diagram → Nat)
    (d : Diagram) (n : Nat) : Prop :=
  (∃ e, isotopy.r d e ∧ crossings e = n) ∧
    ∀ e, isotopy.r d e → n ≤ crossings e

theorem minimum_crossings_exists (isotopy : Setoid Diagram) (crossings : Diagram → Nat)
    (d : Diagram) : ∃ n, MinimumCrossings isotopy crossings d n := by
  classical
  have search (n : Nat) : (∃ e, isotopy.r d e ∧ crossings e = n) →
      ∃ m, MinimumCrossings isotopy crossings d m := by
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro witness
      by_cases h : ∃ e, isotopy.r d e ∧ crossings e < n
      · obtain ⟨e, he, hn⟩ := h
        exact ih (crossings e) hn ⟨e, he, rfl⟩
      · exact ⟨n, witness, fun e he => Nat.le_of_not_gt (fun hn => h ⟨e, he, hn⟩)⟩
  exact search (crossings d) ⟨d, isotopy.refl d, rfl⟩

inductive RewritePath (rewrite : Diagram → Diagram → Prop) : Diagram → Diagram → Prop
  | nil (d) : RewritePath rewrite d d
  | cons : rewrite a b → RewritePath rewrite b c → RewritePath rewrite a c

theorem protected_path_isotopy (isotopy : Setoid Diagram) {rewrite : Diagram → Diagram → Prop}
    (preserves : ∀ a b, rewrite a b → isotopy.r a b) {a b}
    (path : RewritePath rewrite a b) : isotopy.r a b := by
  induction path with
  | nil d => exact isotopy.refl d
  | cons step _ ih => exact isotopy.trans (preserves _ _ step) ih

theorem minimum_crossings_preserved (isotopy : Setoid Diagram) (crossings : Diagram → Nat)
    {rewrite : Diagram → Diagram → Prop} (preserves : ∀ a b, rewrite a b → isotopy.r a b)
    {a b : Diagram} {m n : Nat} (path : RewritePath rewrite a b)
    (ha : MinimumCrossings isotopy crossings a m) (hb : MinimumCrossings isotopy crossings b n) :
    m = n := by
  have h := protected_path_isotopy isotopy preserves path
  obtain ⟨x, hx, rfl⟩ := ha.1
  obtain ⟨y, hy, rfl⟩ := hb.1
  exact Nat.le_antisymm (ha.2 y (isotopy.trans h hy))
    (hb.2 x (isotopy.trans (isotopy.symm h) hx))

theorem no_smaller_crossings (isotopy : Setoid Diagram) (crossings : Diagram → Nat)
    {rewrite : Diagram → Diagram → Prop} (preserves : ∀ a b, rewrite a b → isotopy.r a b)
    {a b : Diagram} {m n : Nat} (ha : MinimumCrossings isotopy crossings a m)
    (hb : MinimumCrossings isotopy crossings b n) (h : n < m) : ¬ RewritePath rewrite a b :=
  fun path => Nat.ne_of_lt h (minimum_crossings_preserved isotopy crossings preserves path ha hb).symm

def peakBarrier (energy : Diagram → Int) (initial : Diagram) (path : List Diagram) : Int :=
  path.foldr (fun d peak => max (energy d - energy initial) peak) 0

theorem peak_barrier_ge (energy : Diagram → Int) (initial : Diagram)
    (path : List Diagram) {crossingBarrier : Int}
    (escape : ∃ d ∈ path, crossingBarrier ≤ energy d - energy initial) :
    crossingBarrier ≤ peakBarrier energy initial path := by
  obtain ⟨d, hm, he⟩ := escape
  induction path with
  | nil => simp at hm
  | cons x xs ih =>
    change crossingBarrier ≤ max (energy x - energy initial) (peakBarrier energy initial xs)
    rcases List.mem_cons.mp hm with rfl | ht
    · exact Int.le_trans he (Int.le_max_left ..)
    · exact Int.le_trans (ih ht) (Int.le_max_right ..)

def IsPrimeKnot (isotopy : Setoid Diagram) (unknot : Diagram)
    (connSum : Diagram → Diagram → Diagram) (k : Diagram) : Prop :=
  ¬ isotopy.r k unknot ∧
    ∀ a b, isotopy.r k (connSum a b) → isotopy.r a unknot ∨ isotopy.r b unknot

theorem prime_no_nontrivial_connected_sum {isotopy : Setoid Diagram} {unknot k a b : Diagram}
    {connSum : Diagram → Diagram → Diagram} (hk : IsPrimeKnot isotopy unknot connSum k)
    (ha : ¬ isotopy.r a unknot) (hb : ¬ isotopy.r b unknot) :
    ¬ isotopy.r k (connSum a b) :=
  fun h => (hk.2 a b h).elim ha hb

structure FoxCrossing (Arc : Type) where
  over : Arc
  left : Arc
  right : Arc

structure FoxDiagram where
  arcCount : Nat
  crossings : List (FoxCrossing (Fin arcCount))

def foxColors (c : Arc → Fin 3) : List (FoxCrossing Arc) → Prop
  | [] => True
  | x :: xs => (c x.over + c x.left + c x.right = 0) ∧ foxColors c xs

def HasNontrivialTricoloring (d : FoxDiagram) : Prop :=
  ∃ c : Fin d.arcCount → Fin 3, foxColors c d.crossings ∧ ∃ a b, c a ≠ c b

def foxNext (over incoming : Fin 3) : Fin 3 := 0 - (over + incoming)

private theorem fox_equation :
    ∀ x y z : Fin 3, x + y + z = 0 ↔ z = foxNext x y := by decide

private theorem fox_same : ∀ x : Fin 3, foxNext x x = x := by decide

private theorem fox_cancel : ∀ x y : Fin 3, foxNext x (foxNext x y) = y := by decide

private theorem fox_triangle : ∀ x y z : Fin 3,
    foxNext (foxNext x y) (foxNext x z) = foxNext x (foxNext y z) := by decide

def FoxCrossing.map (f : A → B) (x : FoxCrossing A) : FoxCrossing B :=
  ⟨f x.over, f x.left, f x.right⟩

private theorem foxColors_map (f : A → B) (c : B → Fin 3) (xs : List (FoxCrossing A)) :
    foxColors c (xs.map (FoxCrossing.map f)) ↔ foxColors (c ∘ f) xs := by
  induction xs with
  | nil => rfl
  | cons _ _ ih => simp [foxColors, FoxCrossing.map, ih]

private theorem foxColors_append (c : A → Fin 3) (xs ys : List (FoxCrossing A)) :
    foxColors c (xs ++ ys) ↔ foxColors c xs ∧ foxColors c ys := by
  induction xs with
  | nil => simp [foxColors]
  | cons _ _ ih => simp [foxColors, ih, and_assoc]

abbrev FoxPatch (n m : Nat) := List (FoxCrossing (Fin n ⊕ Fin m))

def plugFoxPatch (d : FoxDiagram) {m : Nat} (p : FoxPatch d.arcCount m) : FoxDiagram :=
  ⟨d.arcCount + m, d.crossings.map (FoxCrossing.map (Fin.castAdd m)) ++
    p.map (FoxCrossing.map (Sum.elim (Fin.castAdd m) (Fin.natAdd d.arcCount)))⟩

/-- A monochromatic boundary forces each internal arc to have that color. -/
def FoxPatch.ForcesConstant (p : FoxPatch n m) : Prop :=
  ∀ (c : Fin n → Fin 3) (z : Fin m → Fin 3) (k : Fin 3),
    foxColors (Sum.elim c z) p → (∀ i, c i = k) → ∀ j, z j = k

private theorem fox_patch_nontrivial (d : FoxDiagram) (p : FoxPatch d.arcCount m)
    (hp : p.ForcesConstant) :
    HasNontrivialTricoloring (plugFoxPatch d p) ↔
      ∃ c : Fin d.arcCount → Fin 3, foxColors c d.crossings ∧
        (∃ a b, c a ≠ c b) ∧ ∃ z : Fin m → Fin 3, foxColors (Sum.elim c z) p := by
  have glued (C : Fin (d.arcCount + m) → Fin 3) :
      foxColors C (plugFoxPatch d p).crossings ↔
        foxColors (fun i => C (Fin.castAdd m i)) d.crossings ∧
        foxColors (Sum.elim (fun i => C (Fin.castAdd m i)) (fun j => C (Fin.natAdd d.arcCount j))) p := by
    simp only [plugFoxPatch, foxColors_append, foxColors_map]
    have he : C ∘ Sum.elim (Fin.castAdd m) (Fin.natAdd d.arcCount) =
        Sum.elim (fun i => C (Fin.castAdd m i)) (fun j => C (Fin.natAdd d.arcCount j)) := by
      funext i
      cases i <;> rfl
    rw [he]
    rfl
  constructor
  · rintro ⟨C, hC, a, b, hab⟩
    let c := fun i : Fin d.arcCount => C (Fin.castAdd m i)
    let z := fun j : Fin m => C (Fin.natAdd d.arcCount j)
    obtain ⟨hc, hz⟩ := (glued C).1 hC
    refine ⟨c, hc, ?_, z, hz⟩
    classical
    by_cases hn : ∃ a b, c a ≠ c b
    · exact hn
    exfalso
    have hm : ∃ k, ∀ i, c i = k := by
      by_cases he : Nonempty (Fin d.arcCount)
      · obtain ⟨i⟩ := he
        exact ⟨c i, fun j => Classical.byContradiction (fun hj => hn ⟨j, i, hj⟩)⟩
      · exact ⟨0, fun i => False.elim (he ⟨i⟩)⟩
    obtain ⟨k, hk⟩ := hm
    have hi := hp c z k hz hk
    have hAll : ∀ i, C i = k := Fin.addCases hk hi
    exact hab ((hAll a).trans (hAll b).symm)
  · rintro ⟨c, hc, ⟨a, b, hab⟩, z, hz⟩
    let C : Fin (d.arcCount + m) → Fin 3 := Fin.addCases c z
    refine ⟨C, (glued C).2 ?_, Fin.castAdd m a, Fin.castAdd m b, ?_⟩
    · simpa [C] using And.intro hc hz
    · simpa [C] using hab

private theorem fox_patch_transfer (d : FoxDiagram) (p : FoxPatch d.arcCount m)
    (q : FoxPatch d.arcCount k) (hp : p.ForcesConstant) (hq : q.ForcesConstant)
    (h : ∀ c, (∃ z, foxColors (Sum.elim c z) p) ↔ (∃ z, foxColors (Sum.elim c z) q)) :
    HasNontrivialTricoloring (plugFoxPatch d p) ↔ HasNontrivialTricoloring (plugFoxPatch d q) := by
  rw [fox_patch_nontrivial d p hp, fox_patch_nontrivial d q hq]
  exact exists_congr (fun c => and_congr_right fun _ => and_congr_right fun _ => h c)

def exteriorArc (i : Fin n) : Fin n ⊕ Fin m := .inl i
def insideArc : Fin n ⊕ Fin 1 := .inr 0

private theorem fox_fin_one (i : Fin 1) : i = 0 := by
  apply Fin.ext
  have hi := i.isLt
  omega

/-- A repeated over/under label encodes equality along a crossing-free strand. -/
def foxWire (x y : A) : FoxCrossing A := ⟨x, x, y⟩

def foxKink (x : Fin n) : FoxPatch n 1 := [foxWire (exteriorArc x) insideArc]

def foxStraightPair (x z : Fin n) : FoxPatch n 0 := [foxWire (exteriorArc x) (exteriorArc z)]

def foxBigon (o x z : Fin n) : FoxPatch n 1 :=
  [⟨exteriorArc o, exteriorArc x, insideArc⟩, ⟨exteriorArc o, insideArc, exteriorArc z⟩]

/-- The two braid presentations of the triangle have the same upper strand,
middle strand and bottom strand at their boundary. -/
def foxTriangleLeft (x y z u v w : Fin n) : FoxPatch n 1 :=
  [⟨exteriorArc x, exteriorArc y, exteriorArc v⟩, ⟨exteriorArc x, exteriorArc z, insideArc⟩,
   ⟨exteriorArc v, insideArc, exteriorArc u⟩, foxWire (exteriorArc x) (exteriorArc w)]

def foxTriangleRight (x y z u v w : Fin n) : FoxPatch n 1 :=
  [⟨exteriorArc y, exteriorArc z, insideArc⟩, ⟨exteriorArc x, insideArc, exteriorArc u⟩,
   ⟨exteriorArc x, exteriorArc y, exteriorArc v⟩, foxWire (exteriorArc x) (exteriorArc w)]

theorem fox_R1 (d : FoxDiagram) (x : Fin d.arcCount) :
    HasNontrivialTricoloring (plugFoxPatch d ([] : FoxPatch _ 0)) ↔
      HasNontrivialTricoloring (plugFoxPatch d (foxKink x)) := by
  apply fox_patch_transfer
  · intro _ _ _ _ _ j
    exact j.elim0
  · intro c z k hz hc j
    have h : z 0 = c x := by
      simpa [foxKink, foxWire, foxColors, exteriorArc, insideArc, fox_equation, fox_same] using hz
    simpa [fox_fin_one j] using h.trans (hc x)
  · intro c
    simp only [foxKink, foxWire, foxColors, exteriorArc, insideArc, Sum.elim_inl,
      Sum.elim_inr, fox_equation, fox_same, and_true]
    exact ⟨fun _ => ⟨fun _ => c x, rfl⟩, fun _ => ⟨Fin.elim0, trivial⟩⟩

theorem fox_R2 (d : FoxDiagram) (o x z : Fin d.arcCount) :
    HasNontrivialTricoloring (plugFoxPatch d (foxStraightPair x z)) ↔
      HasNontrivialTricoloring (plugFoxPatch d (foxBigon o x z)) := by
  apply fox_patch_transfer
  · intro _ _ _ _ _ j
    exact j.elim0
  · intro c s k hs hc j
    have h : s 0 = foxNext (c o) (c x) := by
      exact (fox_equation ..).1 hs.1
    simpa [fox_fin_one j, hc, fox_same] using h
  · intro c
    simp only [foxStraightPair, foxWire, foxBigon, foxColors, exteriorArc, insideArc,
      Sum.elim_inl, Sum.elim_inr, fox_equation, fox_same, and_true]
    constructor
    · rintro ⟨_, h⟩
      exact ⟨fun _ => foxNext (c o) (c x), rfl, by simpa [fox_cancel] using h⟩
    · rintro ⟨s, hs, h⟩
      exact ⟨Fin.elim0, by simpa [hs, fox_cancel] using h⟩

theorem fox_triangle_coloring_bijection (c : Fin n → Fin 3) (x y z u v w : Fin n) :
    let L := {s : Fin 1 → Fin 3 // foxColors (Sum.elim c s) (foxTriangleLeft x y z u v w)}
    let R := {s : Fin 1 → Fin 3 // foxColors (Sum.elim c s) (foxTriangleRight x y z u v w)}
    ∃ (forward : L → R) (backward : R → L),
      (∀ s, backward (forward s) = s) ∧ (∀ s, forward (backward s) = s) := by
  dsimp
  refine ⟨fun s => ⟨fun _ => foxNext (c y) (c z), ?_⟩,
    fun s => ⟨fun _ => foxNext (c x) (c z), ?_⟩, ?_, ?_⟩
  · have hs := s.property
    simp only [foxTriangleLeft, foxTriangleRight, foxWire, foxColors, exteriorArc, insideArc,
      Sum.elim_inl, Sum.elim_inr, fox_equation, fox_same, and_true] at hs ⊢
    obtain ⟨hv, hm, hu, hw⟩ := hs
    exact ⟨trivial, by simpa [hv, hm, fox_triangle] using hu, hv, hw⟩
  · have hs := s.property
    simp only [foxTriangleLeft, foxTriangleRight, foxWire, foxColors, exteriorArc, insideArc,
      Sum.elim_inl, Sum.elim_inr, fox_equation, fox_same, and_true] at hs ⊢
    obtain ⟨hm, hu, hv, hw⟩ := hs
    exact ⟨hv, trivial, by simpa [hv, fox_triangle, hm] using hu, hw⟩
  · intro s
    apply Subtype.ext
    funext i
    have h : s.val 0 = foxNext (c x) (c z) := (fox_equation ..).1 s.property.2.1
    simpa [fox_fin_one i] using h.symm
  · intro s
    apply Subtype.ext
    funext i
    have h : s.val 0 = foxNext (c y) (c z) := (fox_equation ..).1 s.property.1
    simpa [fox_fin_one i] using h.symm

theorem fox_R3 (d : FoxDiagram) (x y z u v w : Fin d.arcCount) :
    HasNontrivialTricoloring (plugFoxPatch d (foxTriangleLeft x y z u v w)) ↔
      HasNontrivialTricoloring (plugFoxPatch d (foxTriangleRight x y z u v w)) := by
  apply fox_patch_transfer
  · intro c s k hs hc j
    have h : s 0 = foxNext (c x) (c z) := (fox_equation ..).1 hs.2.1
    simpa [fox_fin_one j, hc, fox_same] using h
  · intro c s k hs hc j
    have h : s 0 = foxNext (c y) (c z) := (fox_equation ..).1 hs.1
    simpa [fox_fin_one j, hc, fox_same] using h
  · intro c
    obtain ⟨forward, backward, _, _⟩ := fox_triangle_coloring_bijection c x y z u v w
    constructor
    · rintro ⟨s, hs⟩
      exact ⟨(forward ⟨s, hs⟩).val, (forward ⟨s, hs⟩).property⟩
    · rintro ⟨s, hs⟩
      exact ⟨(backward ⟨s, hs⟩).val, (backward ⟨s, hs⟩).property⟩

inductive FoxReidemeister : FoxDiagram → FoxDiagram → Prop
  | r1 (d : FoxDiagram) (x : Fin d.arcCount) :
      FoxReidemeister (plugFoxPatch d ([] : FoxPatch _ 0)) (plugFoxPatch d (foxKink x))
  | r2 (d : FoxDiagram) (o x z : Fin d.arcCount) :
      FoxReidemeister (plugFoxPatch d (foxStraightPair x z)) (plugFoxPatch d (foxBigon o x z))
  | r3 (d : FoxDiagram) (x y z u v w : Fin d.arcCount) :
      FoxReidemeister (plugFoxPatch d (foxTriangleLeft x y z u v w))
        (plugFoxPatch d (foxTriangleRight x y z u v w))
  | symm : FoxReidemeister a b → FoxReidemeister b a

theorem fox_reidemeister_invariance {a b} (h : FoxReidemeister a b) :
    HasNontrivialTricoloring a ↔ HasNontrivialTricoloring b := by
  induction h with
  | r1 d x => exact fox_R1 d x
  | r2 d o x z => exact fox_R2 d o x z
  | r3 d x y z u v w => exact fox_R3 d x y z u v w
  | symm _ ih => exact ih.symm

def Unknot : FoxDiagram := ⟨1, []⟩
def Trefoil : FoxDiagram := ⟨3, [⟨0, 1, 2⟩, ⟨1, 2, 0⟩, ⟨2, 0, 1⟩]⟩

theorem trefoil_has_nontrivial_tricoloring : HasNontrivialTricoloring Trefoil := by
  have h : (0 : Fin 3) ≠ 1 := by decide
  refine ⟨id, ?_, (0 : Fin 3), (1 : Fin 3), h⟩
  simp only [Trefoil, foxColors]
  decide

theorem unknot_no_nontrivial_tricoloring : ¬ HasNontrivialTricoloring Unknot := by
  rintro ⟨c, _, a, b, hab⟩
  exact hab (congrArg c ((fox_fin_one a).trans (fox_fin_one b).symm))

theorem no_tricoloring_preserving_path {rewrite : FoxDiagram → FoxDiagram → Prop}
    (preserves : ∀ a b, rewrite a b → HasNontrivialTricoloring a → HasNontrivialTricoloring b) :
    ¬ RewritePath rewrite Trefoil Unknot := by
  intro path
  have transfer {a b} (p : RewritePath rewrite a b) :
      HasNontrivialTricoloring a → HasNontrivialTricoloring b := by
    induction p with
    | nil _ => exact id
    | cons step _ ih => exact fun h => ih (preserves _ _ step h)
  exact unknot_no_nontrivial_tricoloring (transfer path trefoil_has_nontrivial_tricoloring)

theorem no_reidemeister_path_trefoil_to_unknot : ¬ RewritePath FoxReidemeister Trefoil Unknot :=
  no_tricoloring_preserving_path fun _ _ h => (fox_reidemeister_invariance h).1

end QBD.Ch09
