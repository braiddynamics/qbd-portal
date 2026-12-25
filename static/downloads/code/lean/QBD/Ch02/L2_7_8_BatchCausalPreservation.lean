module

public import QBD.Ch02.L2_7_7_LoopErasureOfReverseWitnesses
public import QBD.Ch02.L2_4_6_SequentialConstructorDiamond

@[expose] public section

namespace QBD.Ch02

variable {V : Type}

-- Targets are the endpoints entered by retained chords.
def Target (B : Edge V → Prop) (v : V) : Prop := ∃ u, B (u, v)

-- A frozen merge adds only fresh chords and preserves all active old heights.
structure BatchMerge (old merged : RelTimestampedGraph V) (B : Edge V → Prop) : Prop where
  edges : ∀ e, merged.edges e ↔ old.edges e ∨ B e
  fresh : ∀ e, B e → ¬ old.edges e
  oldHeight : ∀ e, old.edges e → merged.height e = old.height e

-- Deletion leaves a subset of the edges with their heights unchanged.
structure RetainedSubgraph (merged final : RelTimestampedGraph V) : Prop where
  edges : ∀ e, final.edges e → merged.edges e
  height : ∀ e, final.edges e → final.height e = merged.height e

-- Dominance compares each chord's height with every old edge leaving its target.
def Dominates (old merged : RelTimestampedGraph V) (B : Edge V → Prop) : Prop :=
  ∀ u v, B (u, v) → ∀ z, old.edges (v, z) → old.height (v, z) ≤ merged.height (u, v)

-- The two retained return chords of the sequential diamond.
def TwoChords (v w u x : V) (e : Edge V) : Prop := e = (u, v) ∨ e = (x, w)

-- Monotonicity of nonempty closure.
/-- Inclusion of relations preserves every original chain in the larger relation. -/
private theorem closure_mono {R S : V → V → Prop} (includeStep : ∀ a b, R a b → S a b)
    {a b : V} (walk : Reachable R a b) : Reachable S a b := by
  induction walk with
  | single edge => exact .single (includeStep _ _ edge)
  | tail _ edge ih => exact .tail ih (includeStep _ _ edge)

theorem path_edges {E : Edge V → Prop} {a b : V} {path : List (Edge V)}
    (directed : DirectedEdgePath E a b path) : ∀ e ∈ path, E e := by
  induction path generalizing a with
  | nil => simp
  | cons e rest ih =>
    exact List.forall_mem_cons.mpr ⟨directed.1, ih directed.2.2⟩

-- Splitting a directed path at a list boundary.
/-- A split shares the same vertex at the end of the prefix and the start of the suffix. -/
private theorem path_split {E : Edge V → Prop} {a b : V} {pre tail : List (Edge V)}
    (directed : DirectedEdgePath E a b (pre ++ tail)) :
    ∃ mid, DirectedEdgePath E a mid pre ∧ DirectedEdgePath E mid b tail := by
  induction pre generalizing a with
  | nil => exact ⟨a, rfl, directed⟩
  | cons e rest ih =>
    obtain ⟨present, source, next⟩ := directed
    obtain ⟨mid, before, after⟩ := ih next
    exact ⟨mid, ⟨present, source, before⟩, after⟩

-- Changing graphs along the same path.
/-- Preserving each path edge and its height preserves directedness and strict increase. -/
private theorem path_transport {G G' : RelTimestampedGraph V} {a b : V} {path : List (Edge V)}
    (directed : DirectedEdgePath G.edges a b path) (mono : IsEdgePathMonotone G.height path)
    (same : ∀ e ∈ path, G'.edges e ∧ G'.height e = G.height e) :
    DirectedEdgePath G'.edges a b path ∧ IsEdgePathMonotone G'.height path := by
  constructor
  · clear mono
    induction path generalizing a with
    | nil => exact directed
    | cons e rest ih =>
      exact ⟨(same e (by simp)).1, directed.2.1, ih directed.2.2
        (fun edge member => same edge (List.mem_cons_of_mem e member))⟩
  · exact List.Pairwise.imp_of_mem (fun he hf lt => by rw [(same _ he).2, (same _ hf).2]; exact lt) mono

-- Every simple mediated path is nonreflexive.
/-- Its final vertex occurs in the edge-target list and cannot equal its starting vertex. -/
theorem mediated_ne {G : RelTimestampedGraph V} {a b : V} (arrow : Mediated G a b) :
    a ≠ b := by
  obtain ⟨path, length, directed, _, simple⟩ := arrow
  have endpoint_mem {start : V} {edges : List (Edge V)}
      (connects : DirectedEdgePath G.edges start b edges) :
      b ∈ start :: edges.map Prod.snd := by
    induction edges generalizing start with
    | nil =>
      change start = b at connects
      simp [connects]
    | cons e rest ih => exact List.mem_cons_of_mem _ (ih connects.2.2)
  cases path with
  | nil => simp at length
  | cons e rest =>
    intro eq
    exact (List.nodup_cons.mp simple).1 (eq ▸ endpoint_mem directed.2.2)

-- Before the first chord all edges are old, and after it all edges are chords.
/-- An increasing path is entirely old or splits into an old prefix and a nonempty
chord suffix. Dominance rules out the first chord-to-old transition. -/
private theorem batch_path_split {old merged : RelTimestampedGraph V} {B : Edge V → Prop}
    (merge : BatchMerge old merged B) (dominance : Dominates old merged B)
    {a b : V} {path : List (Edge V)} (directed : DirectedEdgePath merged.edges a b path)
    (mono : IsEdgePathMonotone merged.height path) :
    (∀ e ∈ path, old.edges e) ∨ ∃ pre first tail, path = pre ++ first :: tail ∧
      (∀ e ∈ pre, old.edges e) ∧ (∀ e ∈ first :: tail, B e) := by
  have staysNew {start : V} {e : Edge V} {rest : List (Edge V)}
      (connects : DirectedEdgePath merged.edges start b (e :: rest))
      (rises : IsEdgePathMonotone merged.height (e :: rest)) (newEdge : B e) :
      ∀ f ∈ e :: rest, B f := by
    induction rest generalizing start e with
    | nil => exact List.forall_mem_cons.mpr ⟨newEdge, by simp⟩
    | cons next rest ih =>
      have tail := connects.2.2
      have rising := List.pairwise_cons.mp rises
      have nextNew : B next := by
        apply ((merge.edges next).mp tail.1).resolve_left
        intro nextOld
        have upper : old.height next ≤ merged.height e := by
          obtain ⟨source, target⟩ := next
          have joins : source = e.2 := tail.2.1
          subst source
          exact dominance e.1 e.2 newEdge target nextOld
        have comparison := rising.1 next (by simp)
        rw [merge.oldHeight next nextOld] at comparison
        exact Nat.not_lt_of_ge upper comparison
      exact List.forall_mem_cons.mpr ⟨newEdge, ih tail rising.2 nextNew⟩
  induction path generalizing a with
  | nil => exact Or.inl (by simp)
  | cons e rest ih =>
    rcases (merge.edges e).mp directed.1 with oldEdge | newEdge
    · rcases ih directed.2.2 (List.pairwise_cons.mp mono).2 with onlyOld | usesChord
      · exact Or.inl (List.forall_mem_cons.mpr ⟨oldEdge, onlyOld⟩)
      · obtain ⟨pre, first, tail, rfl, preOld, chordTail⟩ := usesChord
        exact Or.inr ⟨e :: pre, first, tail, rfl, List.forall_mem_cons.mpr ⟨oldEdge, preOld⟩,
          chordTail⟩
    · exact Or.inr ⟨[], e, rest, rfl, by simp, staysNew directed mono newEdge⟩

-- Read the target of the terminal edge.
/-- In a directed path the terminal edge enters the stated endpoint. -/
private theorem path_last_target {E : Edge V → Prop} {a b : V} {path : List (Edge V)}
    {last : Edge V} (directed : DirectedEdgePath E a b path)
    (endpoint : path.getLast? = some last) : last.2 = b := by
  obtain ⟨pre, rfl⟩ := List.getLast?_eq_some_iff.mp endpoint
  obtain ⟨_, _, tail⟩ := path_split directed
  exact tail.2.2

-- Localization of every new surviving witness.
/-- Every witness of a newly mediated pair ends with a retained chord, so its endpoint is a target. -/
theorem new_mediated_witness_ends_at_target {old merged final : RelTimestampedGraph V}
    {B : Edge V → Prop} (merge : BatchMerge old merged B)
    (retained : RetainedSubgraph merged final) (dominance : Dominates old merged B)
    {a b : V} {path : List (Edge V)} (newPair : ¬ Mediated old a b)
    (length : 2 ≤ path.length) (directed : DirectedEdgePath final.edges a b path)
    (mono : IsEdgePathMonotone final.height path) (simple : IsSimple a path) :
    ∃ last, path.getLast? = some last ∧ B last ∧ last.2 = b := by
  obtain ⟨mergedPath, mergedMono⟩ := path_transport directed mono (fun e he =>
    ⟨retained.edges e (path_edges directed e he), (retained.height e (path_edges directed e he)).symm⟩)
  rcases batch_path_split merge dominance mergedPath mergedMono with onlyOld | chordSuffix
  · obtain ⟨oldPath, oldMono⟩ := path_transport mergedPath mergedMono (fun e he =>
      ⟨onlyOld e he, (merge.oldHeight e (onlyOld e he)).symm⟩)
    exact False.elim (newPair ⟨path, length, oldPath, oldMono, simple⟩)
  · obtain ⟨pre, first, tail, rfl, _, chords⟩ := chordSuffix
    let suffix := first :: tail
    have someLast : suffix ≠ [] := by simp [suffix]
    have lastEq := List.getLast?_eq_some_getLast someLast
    have endpoint : (pre ++ suffix).getLast? = some (suffix.getLast someLast) := by
      simp [lastEq]
    exact ⟨_, endpoint, chords _ (List.getLast_mem someLast), path_last_target directed endpoint⟩

-- Localization of new mediated pairs.
/-- A final influence absent from the old relation necessarily enters the batch target set. -/
theorem new_mediated_pair_target {old merged final : RelTimestampedGraph V} {B : Edge V → Prop}
    (merge : BatchMerge old merged B) (retained : RetainedSubgraph merged final)
    (dominance : Dominates old merged B) {a b : V}
    (arrow : Mediated final a b) (newPair : ¬ Mediated old a b) : Target B b := by
  obtain ⟨path, length, directed, mono, simple⟩ := arrow
  obtain ⟨last, _, chord, target⟩ :=
    new_mediated_witness_ends_at_target merge retained dominance newPair length directed mono simple
  exact ⟨last.1, target ▸ chord⟩

-- Locate a marked endpoint along a closure walk.
/-- A walk is entirely old or contains a marked step with a nonempty prefix to its target
and a possibly empty suffix from that target to the original endpoint. -/
private theorem closure_old_or_marked {R S : V → V → Prop} {marked : V → Prop}
    (classify : ∀ a b, R a b → S a b ∨ marked b) {a b : V}
    (walk : Reachable R a b) :
    Reachable S a b ∨ ∃ t, marked t ∧ Reachable R a t ∧ (t = b ∨ Reachable R t b) := by
  induction walk with
  | @single b edge =>
    rcases classify a b edge with old | mark
    · exact Or.inl (.single old)
    · exact Or.inr ⟨b, mark, .single edge, Or.inl rfl⟩
  | @tail b c initial edge ih =>
    rcases classify b c edge with old | mark
    · rcases ih with oldInitial | ⟨t, ht, enter, leave⟩
      · exact Or.inl (.tail oldInitial old)
      · rcases leave with rfl | rest
        · exact Or.inr ⟨t, ht, enter, Or.inr (.single edge)⟩
        · exact Or.inr ⟨t, ht, enter, Or.inr (.tail rest edge)⟩
    · exact Or.inr ⟨c, mark, .tail initial edge, Or.inl rfl⟩

-- Exact target-diagonal test.
/-- Rotate a final closed influence walk at the endpoint of a step absent from the old
relation. Acyclicity is therefore equivalent to excluding diagonals at batch targets. -/
theorem target_diagonal_equivalence {old merged final : RelTimestampedGraph V} {B : Edge V → Prop}
    (merge : BatchMerge old merged B) (retained : RetainedSubgraph merged final)
    (dominance : Dominates old merged B) (oldAcyclic : ∀ x, ¬ Reachable (Mediated old) x x) :
    (∀ x, ¬ Reachable (Mediated final) x x) ↔
      (∀ t, Target B t → ¬ Reachable (Mediated final) t t) := by
  constructor
  · exact fun acyclic t _ => acyclic t
  · intro targets x loop
    have classify (a b : V) (arrow : Mediated final a b) :
        Mediated old a b ∨ Target B b := by
      by_cases oldPair : Mediated old a b
      · exact Or.inl oldPair
      · exact Or.inr (new_mediated_pair_target merge retained dominance arrow oldPair)
    rcases closure_old_or_marked classify loop with oldLoop | ⟨t, target, initial, finalLeg⟩
    · exact oldAcyclic x oldLoop
    · rcases finalLeg with rfl | rest
      · exact targets t target initial
      · exact targets t target (Reachable.trans rest initial)

-- Deletion preserves inclusion in the merged mediated relation and its closure.
/-- Every surviving witness is the same witness in the merged graph, with identical edge heights. -/
theorem deletion_mediated_inclusion {merged final : RelTimestampedGraph V}
    (retained : RetainedSubgraph merged final) :
    (∀ a b, Mediated final a b → Mediated merged a b) ∧
    (∀ a b, Reachable (Mediated final) a b → Reachable (Mediated merged) a b) := by
  have inclusion (a b : V) (arrow : Mediated final a b) : Mediated merged a b := by
    obtain ⟨path, length, directed, mono, simple⟩ := arrow
    obtain ⟨connects, rises⟩ := path_transport directed mono (fun e he =>
      ⟨retained.edges e (path_edges directed e he), (retained.height e (path_edges directed e he)).symm⟩)
    exact ⟨path, length, connects, rises, simple⟩
  exact ⟨inclusion, fun _ _ => closure_mono inclusion⟩

-- The pre-deletion target test is sufficient.
/-- If the merged closure has no target diagonal, deletion cannot leave a closure cycle. -/
theorem pre_deletion_target_test {old merged final : RelTimestampedGraph V} {B : Edge V → Prop}
    (merge : BatchMerge old merged B) (retained : RetainedSubgraph merged final)
    (dominance : Dominates old merged B) (oldAcyclic : ∀ x, ¬ Reachable (Mediated old) x x)
    (test : ∀ t, Target B t → ¬ Reachable (Mediated merged) t t) :
    ∀ x, ¬ Reachable (Mediated final) x x :=
  (target_diagonal_equivalence merge retained dominance oldAcyclic).mpr
    (fun t target loop => test t target ((deletion_mediated_inclusion retained).2 t t loop))

-- The two return chords cannot be consecutive.
/-- A target of either chord is distinct from the sources of both chords. -/
private theorem two_chords_do_not_join {v w u x : V} (distinct : FourDistinct v w u x)
    {e f : Edge V} (first : TwoChords v w u x e) (second : TwoChords v w u x f) :
    e.2 ≠ f.1 := by
  rcases first with rfl | rfl <;> rcases second with rfl | rfl
  · exact distinct.vu
  · exact distinct.vx
  · exact distinct.wu
  · exact distinct.wx

-- The first old sink cannot acquire an arrow to the other target.
/-- A witness from v to w would need an old mediated prefix from v to x, contradicting
the old sink hypothesis because v and x are distinct and have no direct bypass. -/
private theorem two_chord_no_forward {old merged : RelTimestampedGraph V} {v w u x : V}
    (distinct : FourDistinct v w u x) (noBypass : ¬ old.edges (v, x))
    (merge : BatchMerge old merged (TwoChords v w u x))
    (dominance : Dominates old merged (TwoChords v w u x)) (sink : ∀ z, ¬ Mediated old v z) :
    ¬ Mediated merged v w := by
  rintro ⟨path, length, directed, mono, simple⟩
  rcases batch_path_split merge dominance directed mono with onlyOld | chordSuffix
  · obtain ⟨connects, rises⟩ := path_transport directed mono (fun e he =>
      ⟨onlyOld e he, (merge.oldHeight e (onlyOld e he)).symm⟩)
    exact sink w ⟨path, length, connects, rises, simple⟩
  · obtain ⟨pre, first, tail, rfl, preOld, chords⟩ := chordSuffix
    have firstChord := chords first (by simp)
    obtain ⟨mid, prePath, suffixPath⟩ := path_split directed
    cases tail with
    | cons next rest =>
      exact two_chords_do_not_join distinct firstChord (chords next (by simp)) suffixPath.2.2.2.1.symm
    | nil =>
      have lastTarget : first.2 = w := suffixPath.2.2
      have lastChord : first = (x, w) := firstChord.resolve_left fun eq =>
        distinct.vw ((congrArg Prod.snd eq).symm.trans lastTarget)
      subst first
      have sameMid : x = mid := suffixPath.2.1
      subst mid
      obtain ⟨oldPath, oldMono⟩ := path_transport prePath (List.pairwise_append.mp mono).1
        (fun e he => ⟨preOld e he, (merge.oldHeight e (preOld e he)).symm⟩)
      have preSimple : IsSimple v pre := by
        have extended : ((v :: pre.map Prod.snd) ++ [w]).Nodup := by
          simpa [IsSimple] using simple
        exact (List.nodup_append.mp extended).1
      exact sink x ⟨pre, path_length_at_least_two distinct.vx noBypass oldPath,
        oldPath, oldMono, preSimple⟩

-- The two-old-sinks special case.
/-- The first target stays a sink and arrows from the second can only enter the first.
Neither target can lie on a closure diagonal, even before deletion. -/
theorem two_old_sinks_acyclic {old merged final : RelTimestampedGraph V} {v w u x : V}
    (distinct : FourDistinct v w u x) (noBypass : ¬ old.edges (v, x))
    (merge : BatchMerge old merged (TwoChords v w u x))
    (retained : RetainedSubgraph merged final)
    (dominance : Dominates old merged (TwoChords v w u x))
    (oldAcyclic : ∀ a, ¬ Reachable (Mediated old) a a)
    (sinks : ∀ z, ¬ Mediated old v z ∧ ¬ Mediated old w z) :
    ∀ a, ¬ Reachable (Mediated final) a a := by
  have same : RetainedSubgraph merged merged := ⟨fun _ h => h, fun _ _ => rfl⟩
  have targets {t : V} (target : Target (TwoChords v w u x) t) : t = v ∨ t = w := by
    obtain ⟨_, chord⟩ := target
    exact chord.elim (fun eq => Or.inl (congrArg Prod.snd eq))
      (fun eq => Or.inr (congrArg Prod.snd eq))
  have sinkV (z : V) (arrow : Mediated merged v z) : False := by
    rcases targets (new_mediated_pair_target merge same dominance arrow (sinks z).1) with rfl | rfl
    · exact mediated_ne arrow rfl
    · exact two_chord_no_forward distinct noBypass merge dominance (fun y => (sinks y).1) arrow
  have intoV (z : V) (arrow : Mediated merged w z) : z = v := by
    rcases targets (new_mediated_pair_target merge same dominance arrow (sinks z).2) with eq | rfl
    · exact eq
    · exact False.elim (mediated_ne arrow rfl)
  have noFromV (z : V) (walk : Reachable (Mediated merged) v z) : False := by
    obtain ⟨_, chain⟩ := walk.toChain
    cases chain with
    | one edge => exact sinkV _ edge
    | cons edge _ => exact sinkV _ edge
  apply pre_deletion_target_test merge retained dominance oldAcyclic
  intro t target walk
  rcases targets target with rfl | rfl
  · exact noFromV _ walk
  · obtain ⟨_, chain⟩ := walk.toChain
    cases chain with
    | one edge => exact distinct.vw (intoV _ edge).symm
    | cons edge tail =>
      have eq := intoV _ edge
      have suffix : Reachable (Mediated merged) v _ := (eq ▸ tail : RelationChain _ _ v _).toReachable
      exact noFromV _ suffix

/-- The two orders of the sequential diamond preserve Axiom 3 when the targets are old sinks. -/
theorem sequential_diamond_acyclic [DecidableEq V] {G : RelTimestampedGraph V} {v w u x : V}
    (distinct : FourDistinct v w u x) (noBypass : ¬ G.edges (v, x)) {cutoff h₁ h₂ : Nat}
    (first : AdmissibleChord G cutoff v w u h₁) (second : AdmissibleChord G cutoff w u x h₂)
    (dominates₁ : ∀ z, G.edges (v, z) → G.height (v, z) ≤ h₁)
    (dominates₂ : ∀ z, G.edges (w, z) → G.height (w, z) ≤ h₂)
    (oldAcyclic : AcyclicEffectiveCausality G) (sinks : ∀ z, ¬ Mediated G v z ∧ ¬ Mediated G w z) :
    AcyclicEffectiveCausality (insertChord (insertChord G (u, v) h₁) (x, w) h₂) ∧
    AcyclicEffectiveCausality (insertChord (insertChord G (x, w) h₂) (u, v) h₁) := by
  let forward := insertChord (insertChord G (u, v) h₁) (x, w) h₂
  let backward := insertChord (insertChord G (x, w) h₂) (u, v) h₁
  obtain ⟨_, _, _, _, _, _, edges, sameEdges, sameHeight⟩ :=
    sequential_constructor_diamond G v w u x distinct cutoff h₁ h₂ first second dominates₁ dominates₂
  have chordNe : (u, v) ≠ (x, w) := fun same => distinct.ux (congrArg Prod.fst same)
  have merge : BatchMerge G forward (TwoChords v w u x) := by
    refine ⟨fun e => Iff.of_eq (congrFun edges e), ?_, ?_⟩
    · rintro e (rfl | rfl)
      · exact first.fresh
      · exact second.fresh
    · intro e active
      have neFirst : e ≠ (u, v) := fun eq => first.fresh (eq ▸ active)
      have neSecond : e ≠ (x, w) := fun eq => second.fresh (eq ▸ active)
      simp [forward, insertChord, RelTimestampedGraph.height, neFirst, neSecond]
  have dominance : Dominates G forward (TwoChords v w u x) := by
    rintro a b (eq | eq) z active
    · obtain ⟨rfl, rfl⟩ := Prod.mk.injEq .. |>.mp eq
      simpa [forward, insertChord, RelTimestampedGraph.height, chordNe] using dominates₁ z active
    · obtain ⟨rfl, rfl⟩ := Prod.mk.injEq .. |>.mp eq
      simpa [forward, insertChord, RelTimestampedGraph.height] using dominates₂ z active
  have acyclic : AcyclicEffectiveCausality forward :=
    two_old_sinks_acyclic distinct noBypass merge ⟨fun _ h => h, fun _ _ => rfl⟩ dominance oldAcyclic sinks
  have same : forward = backward := TimestampedGraph.ext sameEdges (funext sameHeight)
  change AcyclicEffectiveCausality forward ∧ AcyclicEffectiveCausality backward
  exact ⟨acyclic, same ▸ acyclic⟩

-- Pre-deletion witness graph before adding chords (u, v) and (x, w): v=0, w=1, u=2, x=3, z=4.
def targetDiagOld : RelTimestampedGraph (Fin 5) where
  E e :=
    e = (0, 1) ∨ e = (1, 2) ∨ e = (2, 3) ∨ e = (0, 4) ∨ e = (4, 3)
  H e :=
    if e = (4, 3) then 1 else 0

-- Merged witness graph after adding return chords (2, 0) at height 1 and (3, 1) at height 2.
def targetDiagMerged : RelTimestampedGraph (Fin 5) where
  E e :=
    e = (0, 1) ∨ e = (1, 2) ∨ e = (2, 3) ∨ e = (0, 4) ∨
      e = (4, 3) ∨ e = (2, 0) ∨ e = (3, 1)
  H e :=
    if e = (3, 1) then 2 else if e = (4, 3) ∨ e = (2, 0) then 1 else 0

-- Final witness graph obtained by deleting the internal edge (4, 3) from targetDiagMerged.
def targetDiagFinal : RelTimestampedGraph (Fin 5) where
  E e :=
    e = (0, 1) ∨ e = (1, 2) ∨ e = (2, 3) ∨ e = (0, 4) ∨ e = (2, 0) ∨ e = (3, 1)
  H e :=
    if e = (3, 1) then 2 else if e = (4, 3) ∨ e = (2, 0) then 1 else 0

private theorem target_diag_old_acyclic : AcyclicEffectiveCausality targetDiagOld := by
  have stepLt {a b : Fin 5} (arrow : Mediated targetDiagOld a b) : a.val < b.val := by
    obtain ⟨path, len, directed, mono, _⟩ := arrow
    cases path with
    | nil => simp at len
    | cons e1 rest =>
      cases rest with
      | nil => simp at len
      | cons e2 tail =>
        have h1 : targetDiagOld.edges e1 := directed.1
        have hs1 : e1.1 = a := directed.2.1
        have h2 : targetDiagOld.edges e2 := directed.2.2.1
        have hs2 : e2.1 = e1.2 := directed.2.2.2.1
        have hlt : targetDiagOld.height e1 < targetDiagOld.height e2 :=
          (List.pairwise_cons.mp mono).1 e2 (by simp)
        have pair : e1 = (0, 4) ∧ e2 = (4, 3) := by
          rcases h1 with rfl | rfl | rfl | rfl | rfl <;>
            rcases h2 with rfl | rfl | rfl | rfl | rfl <;>
            simp_all [targetDiagOld, RelTimestampedGraph.height]
        obtain ⟨rfl, rfl⟩ := pair
        cases tail with
        | nil =>
          have hb : (3 : Fin 5) = b := directed.2.2.2.2
          subst hs1 hb
          decide
        | cons e3 rest3 =>
          have h3 : targetDiagOld.edges e3 := directed.2.2.2.2.1
          have hs3 : e3.1 = 3 := directed.2.2.2.2.2.1
          rcases h3 with rfl | rfl | rfl | rfl | rfl <;> simp_all
  have walkLt {a b : Fin 5} (w : Reachable (Mediated targetDiagOld) a b) : a.val < b.val := by
    induction w with
    | single edge => exact stepLt edge
    | tail _ edge ih => exact Nat.lt_trans ih (stepLt edge)
  exact fun x loop => Nat.lt_irrefl x.val (walkLt loop)

private theorem target_diag_final_acyclic : AcyclicEffectiveCausality targetDiagFinal := by
  have stepGt {a b : Fin 5} (arrow : Mediated targetDiagFinal a b) : b.val < a.val := by
    obtain ⟨path, len, directed, mono, _⟩ := arrow
    cases path with
    | nil => simp at len
    | cons e1 rest =>
      cases rest with
      | nil => simp at len
      | cons e2 tail =>
        have h1 : targetDiagFinal.edges e1 := directed.1
        have hs1 : e1.1 = a := directed.2.1
        have h2 : targetDiagFinal.edges e2 := directed.2.2.1
        have hs2 : e2.1 = e1.2 := directed.2.2.2.1
        have hlt : targetDiagFinal.height e1 < targetDiagFinal.height e2 :=
          (List.pairwise_cons.mp mono).1 e2 (by simp)
        have pair : (e1 = (1, 2) ∧ e2 = (2, 0)) ∨ (e1 = (2, 3) ∧ e2 = (3, 1)) := by
          rcases h1 with rfl | rfl | rfl | rfl | rfl | rfl <;>
            rcases h2 with rfl | rfl | rfl | rfl | rfl | rfl <;>
            simp_all [targetDiagFinal, RelTimestampedGraph.height]
        rcases pair with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
        · cases tail with
          | nil =>
            have hb : (0 : Fin 5) = b := directed.2.2.2.2
            subst hs1 hb
            decide
          | cons e3 rest3 =>
            have h3 : targetDiagFinal.edges e3 := directed.2.2.2.2.1
            have hs3 : e3.1 = 0 := directed.2.2.2.2.2.1
            have hlt23 : targetDiagFinal.height (2, 0) < targetDiagFinal.height e3 :=
              (List.pairwise_cons.mp (List.pairwise_cons.mp mono).2).1 e3 (by simp)
            rcases h3 with rfl | rfl | rfl | rfl | rfl | rfl <;>
              (try subst hs1) <;>
              simp_all [targetDiagFinal, RelTimestampedGraph.height]
        · cases tail with
          | nil =>
            have hb : (1 : Fin 5) = b := directed.2.2.2.2
            subst hs1 hb
            decide
          | cons e3 rest3 =>
            have h3 : targetDiagFinal.edges e3 := directed.2.2.2.2.1
            have hs3 : e3.1 = 1 := directed.2.2.2.2.2.1
            have hlt23 : targetDiagFinal.height (3, 1) < targetDiagFinal.height e3 :=
              (List.pairwise_cons.mp (List.pairwise_cons.mp mono).2).1 e3 (by simp)
            rcases h3 with rfl | rfl | rfl | rfl | rfl | rfl <;>
              (try subst hs1) <;>
              simp_all [targetDiagFinal, RelTimestampedGraph.height]
  have walkGt {a b : Fin 5} (w : Reachable (Mediated targetDiagFinal) a b) : b.val < a.val := by
    induction w with
    | single edge => exact stepGt edge
    | tail _ edge ih => exact Nat.lt_trans (stepGt edge) ih
  exact fun x loop => Nat.lt_irrefl x.val (walkGt loop)

/-- §2.7.13. The pre-deletion target-diagonal test is strictly stronger than final acyclicity:
in this 5-vertex batch, both targets carry diagonals in `targetDiagMerged`, yet deleting `(4, 3)`
clears both diagonals and leaves `targetDiagFinal` acyclic. -/
theorem target_diagonal_separation :
    BatchMerge targetDiagOld targetDiagMerged (TwoChords 0 1 2 3) ∧
    Dominates targetDiagOld targetDiagMerged (TwoChords 0 1 2 3) ∧
    RetainedSubgraph targetDiagMerged targetDiagFinal ∧
    AcyclicEffectiveCausality targetDiagOld ∧
    Reachable (Mediated targetDiagMerged) 0 0 ∧
    Reachable (Mediated targetDiagMerged) 1 1 ∧
    AcyclicEffectiveCausality targetDiagFinal := by
  have merge : BatchMerge targetDiagOld targetDiagMerged (TwoChords 0 1 2 3) := by
    refine ⟨?_, ?_, ?_⟩
    · intro e
      simp [targetDiagOld, targetDiagMerged, TwoChords, RelTimestampedGraph.edges]
      grind
    · rintro e (rfl | rfl) <;> simp [targetDiagOld, RelTimestampedGraph.edges]
    · intro e active
      rcases active with rfl | rfl | rfl | rfl | rfl <;> rfl
  have dom : Dominates targetDiagOld targetDiagMerged (TwoChords 0 1 2 3) := by
    rintro u v (eq | eq) z active
    · obtain ⟨rfl, rfl⟩ := (Prod.mk.injEq ..).mp eq
      rcases active with h | h | h | h | h <;> cases h <;> decide
    · obtain ⟨rfl, rfl⟩ := (Prod.mk.injEq ..).mp eq
      rcases active with h | h | h | h | h <;> cases h <;> decide
  have retained : RetainedSubgraph targetDiagMerged targetDiagFinal := by
    refine ⟨?_, fun _ _ => rfl⟩
    intro e he
    rcases he with rfl | rfl | rfl | rfl | rfl | rfl <;>
      simp [targetDiagMerged, RelTimestampedGraph.edges]
  have vToW : Mediated targetDiagMerged 0 1 := by
    refine ⟨[(0, 4), (4, 3), (3, 1)], by decide, ?_, ?_, ?_⟩
    · refine ⟨by simp [targetDiagMerged, RelTimestampedGraph.edges], rfl,
        by simp [targetDiagMerged, RelTimestampedGraph.edges], rfl, ?_⟩
      exact ⟨by simp [targetDiagMerged, RelTimestampedGraph.edges], rfl, rfl⟩
    · simp [IsEdgePathMonotone, targetDiagMerged, RelTimestampedGraph.height]
    · decide
  have wToV : Mediated targetDiagMerged 1 0 := by
    refine ⟨[(1, 2), (2, 0)], by decide, ?_, ?_, ?_⟩
    · exact ⟨by simp [targetDiagMerged, RelTimestampedGraph.edges], rfl,
        by simp [targetDiagMerged, RelTimestampedGraph.edges], rfl, rfl⟩
    · simp [IsEdgePathMonotone, targetDiagMerged, RelTimestampedGraph.height]
    · decide
  exact ⟨merge, dom, retained, target_diag_old_acyclic,
    .tail (.single vToW) wToV, .tail (.single wToV) vToW, target_diag_final_acyclic⟩

end QBD.Ch02

#print axioms QBD.Ch02.new_mediated_witness_ends_at_target
#print axioms QBD.Ch02.target_diagonal_equivalence
#print axioms QBD.Ch02.pre_deletion_target_test
#print axioms QBD.Ch02.two_old_sinks_acyclic
#print axioms QBD.Ch02.sequential_diamond_acyclic
#print axioms QBD.Ch02.target_diagonal_separation
