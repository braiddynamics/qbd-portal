module

public import QBDMathlib.Ch04.L4_6_3_EuclideanTransitionMeasure
public import QBDMathlib.Ch04.FrozenTickKernel
public import QBDMathlib.Ch04.FrozenTriangleMarginals

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

noncomputable section

variable {Ω C E : Type*} [Fintype Ω] [Fintype C]

def triangleBirthFactor (missing : Finset E) (p : E → ℝ) (reverse : E → E) : ℝ :=
  ∏ e ∈ missing, p e * (1 - p (reverse e))

def triangleRetentionFactor (old : Finset C) (q : C → ℝ) (overlap : C → ℕ) : ℝ :=
  ∏ c ∈ old, (1 - q c * (overlap c : ℝ) / 3)

def triangleMarginal [DecidableEq C] (law : FiniteLaw Ω) (after : Ω → Finset C) (t : C) : ℝ :=
  ∑ ω, if t ∈ after ω then law.weight ω else 0

theorem triangle_local_avoidance (q : ℝ) (overlap : ℕ) (h : overlap ≤ 3) :
    (1 - q) + ((3 - overlap : ℕ) : ℝ) * (q / 3) = 1 - q * overlap / 3 := by
  rw [Nat.cast_sub h]
  ring

omit [Fintype C] in
theorem independent_triangle_marginal {I : Type*} [Fintype I] [DecidableEq I]
    {O : I → Type*} [∀ i, Fintype (O i)] [DecidableEq C]
    (localLaw : ∀ i, FiniteLaw (O i)) (after : (∀ i, O i) → Finset C) (t : C)
    (allowed : ∀ i, O i → Prop) [∀ i, DecidablePred (allowed i)]
    (occurs : ∀ ω, t ∈ after ω ↔ ∀ i, allowed i (ω i)) :
    triangleMarginal (independentLaw localLaw) after t =
      ∏ i, ∑ v, if allowed i v then (localLaw i).weight v else 0 := by
  unfold triangleMarginal
  simp_rw [occurs]
  exact independent_event_mass localLaw allowed

theorem conditional_triangle_drift [DecidableEq C] (law : FiniteLaw Ω) (old : Finset C)
    (after : Ω → Finset C) :
    (∑ ω, law.weight ω * ((after ω).card - (old.card : ℝ))) =
      (∑ t ∈ Finset.univ \ old, triangleMarginal law after t) -
      ∑ t ∈ old, (1 - triangleMarginal law after t) := by
  classical
  have counts (ω : Ω) :
      (∑ t : C, if t ∈ after ω then law.weight ω else 0) = law.weight ω * (after ω).card := by
    rw [← Finset.sum_filter]
    simp [Finset.sum_const, mul_comm]
  have marginals : (∑ t, triangleMarginal law after t) =
      ∑ ω, law.weight ω * (after ω).card := by
    simp_rw [triangleMarginal]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl (fun ω _ => counts ω)
  rw [← Finset.sum_sdiff (f := triangleMarginal law after) (Finset.subset_univ old)] at marginals
  simp_rw [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, law.total, one_mul]
  simp only [Finset.sum_const, nsmul_eq_mul, mul_one]
  linarith

/-- The bounds use a sure-birth contribution and incidence upper bounds on the marginal sums. -/
theorem triangle_drift_bounds [DecidableEq C] (law : FiniteLaw Ω) (old : Finset C)
    (after : Ω → Finset C) (sureBirths birthBound triggerBound : ℝ)
    (lower : sureBirths ≤ ∑ t ∈ Finset.univ \ old, triangleMarginal law after t)
    (upper : (∑ t ∈ Finset.univ \ old, triangleMarginal law after t) ≤ birthBound)
    (trigger : triggerBound ≤ ∑ t ∈ old, (1 - triangleMarginal law after t)) :
    sureBirths - old.card ≤ (∑ ω, law.weight ω * ((after ω).card - (old.card : ℝ))) ∧
      (∑ ω, law.weight ω * ((after ω).card - (old.card : ℝ))) ≤ birthBound - triggerBound := by
  rw [conditional_triangle_drift]
  have net : (∑ t ∈ old, (1 - triangleMarginal law after t)) ≤ (old.card : ℝ) := by
    calc
      _ ≤ ∑ _t ∈ old, (1 : ℝ) := by
        apply Finset.sum_le_sum
        intro t _
        apply sub_le_self
        unfold triangleMarginal
        exact Finset.sum_nonneg (fun ω _ => by
          by_cases h : t ∈ after ω
          · simpa [h] using law.nonneg ω
          · simp [h])
      _ = _ := by simp
  exact ⟨sub_le_sub lower net, sub_le_sub upper trigger⟩

/-- Substitution of the independent birth and retention marginals into the count drift. -/
theorem conditional_triangle_drift_factors [DecidableEq C] (law : FiniteLaw Ω) (old : Finset C)
    (after : Ω → Finset C) (missing : C → Finset E) (p : E → ℝ) (reverse : E → E)
    (q : C → ℝ) (overlap : C → C → ℕ)
    (newMarginal : ∀ t, t ∉ old → triangleMarginal law after t =
      triangleBirthFactor (missing t) p reverse * triangleRetentionFactor old q (overlap t))
    (oldMarginal : ∀ t ∈ old, triangleMarginal law after t = triangleRetentionFactor old q (overlap t)) :
    (∑ ω, law.weight ω * ((after ω).card - (old.card : ℝ))) =
      (∑ t ∈ Finset.univ \ old, triangleBirthFactor (missing t) p reverse *
        triangleRetentionFactor old q (overlap t)) -
        ∑ t ∈ old, (1 - triangleRetentionFactor old q (overlap t)) := by
  rw [conditional_triangle_drift]
  congr 1
  · exact Finset.sum_congr rfl (fun t ht => newMarginal t (Finset.mem_sdiff.mp ht).2)
  · exact Finset.sum_congr rfl (fun t ht => by rw [oldMarginal t ht])

private theorem product_le_member {α : Type*} (s : Finset α) (f : α → ℝ)
    (h : ∀ a ∈ s, 0 ≤ f a ∧ f a ≤ 1) {a : α} (member : a ∈ s) :
    (∏ i ∈ s, f i) ≤ f a := by
  classical
  rw [← Finset.prod_erase_mul s f member]
  apply mul_le_of_le_one_left (h a member).1
  exact Finset.prod_le_one₀
    (fun i hi => (h i (Finset.mem_of_mem_erase hi)).1)
    (fun i hi => (h i (Finset.mem_of_mem_erase hi)).2)

/-- The incidence bound double-counts missing edges over the candidate triangles.
The lower bound uses only guaranteed births and the number of old triangles. -/
theorem conditional_triangle_drift_incidence_bounds [DecidableEq C] [Fintype E] [DecidableEq E]
    (law : FiniteLaw Ω) (old sure : Finset C) (after : Ω → Finset C)
    (missing : C → Finset E) (reverse : E → E) (p : E → ℝ) (q : C → ℝ)
    (overlap : C → C → ℕ)
    (pBounds : ∀ e, 0 ≤ p e ∧ p e ≤ 1) (qBounds : ∀ c, 0 ≤ q c ∧ q c ≤ 1)
    (overlapBound : ∀ t c, overlap t c ≤ 3) (selfOverlap : ∀ t ∈ old, overlap t t = 3)
    (newMissing : ∀ t, t ∉ old → (missing t).Nonempty)
    (newMarginal : ∀ t, t ∉ old → triangleMarginal law after t =
      triangleBirthFactor (missing t) p reverse * triangleRetentionFactor old q (overlap t))
    (oldMarginal : ∀ t ∈ old, triangleMarginal law after t = triangleRetentionFactor old q (overlap t))
    (sureNew : sure ⊆ Finset.univ \ old)
    (sureAdd : ∀ t ∈ sure, ∀ e ∈ missing t, p e = 1 ∧ p (reverse e) = 0)
    (sureRetain : ∀ t ∈ sure, ∀ c ∈ old, overlap t c = 0) :
    let drift := ∑ ω, law.weight ω * ((after ω).card - (old.card : ℝ))
    let incidence := fun e => ((Finset.univ \ old).filter (fun t => e ∈ missing t)).card
    (sure.card : ℝ) - old.card ≤ drift ∧
      drift ≤ (∑ e, p e * incidence e) - ∑ t ∈ old, q t := by
  classical
  dsimp only
  have selects (e : E) : 0 ≤ p e * (1 - p (reverse e)) ∧
      p e * (1 - p (reverse e)) ≤ 1 := by
    have damp := mul_le_of_le_one_right (pBounds e).1 (sub_le_self _ (pBounds (reverse e)).1)
    exact ⟨mul_nonneg (pBounds e).1 (sub_nonneg.mpr (pBounds (reverse e)).2), damp.trans (pBounds e).2⟩
  have keeps (t c : C) : 0 ≤ 1 - q c * (overlap t c : ℝ) / 3 ∧
      1 - q c * (overlap t c : ℝ) / 3 ≤ 1 := by
    have bound : (overlap t c : ℝ) ≤ 3 := by exact_mod_cast overlapBound t c
    have factor : q c * (overlap t c : ℝ) ≤ (1 : ℝ) * 3 :=
      mul_le_mul (qBounds c).2 bound (by positivity) (by norm_num)
    constructor
    · linarith
    · exact sub_le_self _ (by positivity [(qBounds c).1])
  apply triangle_drift_bounds law old after
  · calc
      (sure.card : ℝ) = ∑ t ∈ sure, triangleMarginal law after t := by
        have point (t : C) (ht : t ∈ sure) : triangleMarginal law after t = 1 := by
          rw [newMarginal t (Finset.mem_sdiff.mp (sureNew ht)).2]
          unfold triangleBirthFactor triangleRetentionFactor
          have birth : (∏ e ∈ missing t, p e * (1 - p (reverse e))) = 1 := by
            exact Finset.prod_eq_one (fun e he => by rw [(sureAdd t ht e he).1, (sureAdd t ht e he).2]; norm_num)
          have retain : (∏ c ∈ old, (1 - q c * (overlap t c : ℝ) / 3)) = 1 := by
            exact Finset.prod_eq_one (fun c hc => by simp [sureRetain t ht c hc])
          rw [birth, retain, mul_one]
        rw [Finset.sum_congr rfl point]
        simp
      _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg sureNew fun t _ _ => by
        unfold triangleMarginal
        apply Finset.sum_nonneg
        intro ω _
        split
        · exact law.nonneg ω
        · exact le_rfl
  · calc
      _ ≤ ∑ t ∈ Finset.univ \ old, ∑ e ∈ missing t, p e := by
        apply Finset.sum_le_sum
        intro t ht
        have outside := (Finset.mem_sdiff.mp ht).2
        obtain ⟨e, he⟩ := newMissing t outside
        rw [newMarginal t outside]
        have birth₀ : 0 ≤ triangleBirthFactor (missing t) p reverse :=
          Finset.prod_nonneg (fun e _ => (selects e).1)
        have retain₁ : triangleRetentionFactor old q (overlap t) ≤ 1 :=
          Finset.prod_le_one₀ (fun c _ => (keeps t c).1) (fun c _ => (keeps t c).2)
        calc
          _ ≤ triangleBirthFactor (missing t) p reverse := mul_le_of_le_one_right birth₀ retain₁
          _ ≤ p e * (1 - p (reverse e)) := product_le_member _ _ (fun e _ => selects e) he
          _ ≤ p e := mul_le_of_le_one_right (pBounds e).1 (sub_le_self _ (pBounds (reverse e)).1)
          _ ≤ _ := Finset.single_le_sum (fun e _ => (pBounds e).1) he
      _ = _ := by
        calc
          _ = ∑ t ∈ Finset.univ \ old, ∑ e : E, if e ∈ missing t then p e else 0 := by
            apply Finset.sum_congr rfl
            intro t _
            rw [← Finset.sum_filter]
            simp
          _ = ∑ e : E, ∑ t ∈ Finset.univ \ old, if e ∈ missing t then p e else 0 := Finset.sum_comm
          _ = _ := by
            apply Finset.sum_congr rfl
            intro e _
            rw [← Finset.sum_filter]
            simp [Finset.sum_const, mul_comm]
  · apply Finset.sum_le_sum
    intro t ht
    rw [oldMarginal t ht]
    have single : triangleRetentionFactor old q (overlap t) ≤ 1 - q t * (overlap t t : ℝ) / 3 :=
      product_le_member _ _ (fun c _ => keeps t c) ht
    rw [selfOverlap t ht] at single
    push_cast at single
    linarith

end

open QBD.Ch04
open scoped Classical

noncomputable section

/-- A directed triangle is represented by its least-vertex rotation. -/
abbrev CanonicalTriad (N : ℕ) :=
  {p : Fin N × Fin N × Fin N // QBD.Ch02.ThreeDistinct p.1 p.2.1 p.2.2 ∧
    p.1 < p.2.1 ∧ p.1 < p.2.2}

def canonicalTriadEdges {N : ℕ} (t : CanonicalTriad N) : Finset (QBD.Edge (Fin N)) :=
  Finset.univ.image (triangleCoordinate t.val)

private theorem triad_edges_no_reverse {N : ℕ} (t : CanonicalTriad N)
    (e : QBD.Edge (Fin N)) (he : e ∈ canonicalTriadEdges t) :
    e.swap ∉ canonicalTriadEdges t := by
  rintro hx
  obtain ⟨i, _, eq⟩ := Finset.mem_image.mp he
  obtain ⟨j, _, rev⟩ := Finset.mem_image.mp hx
  rw [← eq] at rev
  rcases t with ⟨⟨a,b,c⟩, ⟨⟨ab, ac, bc⟩, _, _⟩⟩
  fin_cases i <;> fin_cases j <;> (
    have first := congrArg Prod.fst rev
    have second := congrArg Prod.snd rev
    dsimp [triangleCoordinate, Prod.swap] at first second
    first
    | exact ab first
    | exact ab first.symm
    | exact ac first
    | exact ac first.symm
    | exact bc first
    | exact bc first.symm
    | exact ab second
    | exact ac second.symm
    | exact bc second)

def canonicalActiveTriads {N : ℕ} (G : QBD.TimestampedGraph (Fin N)) :
    Finset (CanonicalTriad N) :=
  Finset.univ.filter fun t => ∀ e ∈ canonicalTriadEdges t, G.edges e

def canonicalCandidateTriads {N : ℕ} (G : QBD.TimestampedGraph (Fin N)) :
    Finset (CanonicalTriad N) :=
  Finset.univ.filter fun t => ∀ e ∈ canonicalTriadEdges t, G.edges e ∨ HasAdditionSite G e

private theorem triad_edges_present {N : ℕ} (G : QBD.TimestampedGraph (Fin N))
    (t : CanonicalTriad N) :
    (∀ e ∈ canonicalTriadEdges t, G.edges e) ↔
      G.edges (t.val.1, t.val.2.1) ∧ G.edges (t.val.2.1, t.val.2.2) ∧
        G.edges (t.val.2.2, t.val.1) := by
  constructor
  · intro all
    have atIndex (j : Fin 3) : G.edges (triangleCoordinate t.val j) :=
      all _ (Finset.mem_image.mpr ⟨j, Finset.mem_univ _, rfl⟩)
    exact ⟨atIndex 0, atIndex 1, atIndex 2⟩
  · intro all e he
    obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp he
    fin_cases j
    · exact all.1
    · exact all.2.1
    · exact all.2.2

/-- The finite set used by the probability proof counts the same triangles as Core's catalog. -/
theorem canonical_active_triads_card {N : ℕ} (G : QBD.TimestampedGraph (Fin N)) :
    (canonicalActiveTriads G).card = QBD.Ch01.directedTriangleCount G.E := by
  classical
  let S := fun w => (QBD.Ch01.canonicalTrianglesThrough G.E w).toFinset
  let bijection : (canonicalActiveTriads G : Finset (CanonicalTriad N)) ≃ (Σ w, (S w : Type)) := {
    toFun := fun ⟨t, ht⟩ => by
      obtain ⟨ab, bc, ca⟩ := (triad_edges_present G t).mp (Finset.mem_filter.mp ht).2
      refine ⟨t.val.2.1, ⟨(t.val.1, t.val.2.2), List.mem_toFinset.mpr ?_⟩⟩
      exact ((QBD.Ch01.canonical_triangles_spec G.E t.val.2.1).2 t.val.1 t.val.2.2).mpr
        ⟨ab, bc, ca, t.property.2.1, t.property.2.2, t.property.1.2.2⟩
    invFun := fun ⟨w, ⟨⟨v, u⟩, hu⟩⟩ => by
      obtain ⟨ab, bc, ca, leastW, leastU, different⟩ :=
        ((QBD.Ch01.canonical_triangles_spec G.E w).2 v u).mp (List.mem_toFinset.mp hu)
      let t : CanonicalTriad N := ⟨(v, w, u), ⟨leastW.ne, leastU.ne, different⟩, leastW, leastU⟩
      exact ⟨t, Finset.mem_filter.mpr ⟨Finset.mem_univ _, (triad_edges_present G t).mpr ⟨ab, bc, ca⟩⟩⟩
    left_inv := by rintro ⟨⟨⟨_, _, _⟩, _⟩, _⟩; rfl
    right_inv := by rintro ⟨_, ⟨⟨_, _⟩, _⟩⟩; rfl }
  have count := Fintype.card_congr bijection
  simp only [Fintype.card_sigma, Fintype.card_coe] at count
  have sumFin {n : ℕ} (f : Fin n → ℕ) : (∑ w, f w) = QBD.finSum f := by
    induction n with
    | zero => simp [QBD.finSum]
    | succ n ih =>
      rw [Fin.sum_univ_succ, ih]
      simp [QBD.finSum, List.finRange_succ, Function.comp_def]
  rw [count]
  simp only [S, List.toFinset_card_of_nodup (QBD.Ch01.canonical_triangles_spec G.E _).1]
  exact sumFin _

def frozenTriadBirth {N : ℕ} (G : QBD.TimestampedGraph (Fin N)) (μ : ℝ) (t : CanonicalTriad N) : ℝ :=
  triangleBirthFactor (missingFrozenEdges G (canonicalTriadEdges t)) (frozenAdditionChance G μ) Prod.swap

def frozenTriadRetention {N : ℕ} (G : QBD.TimestampedGraph (Fin N)) (μ catalyst : ℝ)
    (t : CanonicalTriad N) : ℝ :=
  triangleRetentionFactor Finset.univ (frozenDeletionChance G μ catalyst)
    (frozenTriangleOverlap G (canonicalTriadEdges t))

theorem frozen_tick_pushforward_expectation {N : ℕ} (G : QBD.TimestampedGraph (Fin N))
    (μ catalyst : ℝ) (mu : 0 ≤ μ) (cat : 0 ≤ catalyst)
    (observable : QBD.TimestampedGraph (Fin N) → ℝ) :
    (∑ H : FrozenSuccessor G, (frozenTickKernel G μ catalyst mu cat).weight H * observable H.val) =
      ∑ ξ : FrozenTickOutcome G, (frozenTickLaw G μ catalyst mu cat).weight ξ *
        observable (realizeFrozenTick G ξ) := by
  classical
  let realize := fun ξ => (⟨realizeFrozenTick G ξ, ⟨ξ, rfl⟩⟩ : FrozenSuccessor G)
  let law := frozenTickLaw G μ catalyst mu cat
  change (∑ H : FrozenSuccessor G, pushWeight realize law.weight H * observable H.val) = _
  unfold pushWeight
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro ξ _
  simp [ite_mul, realize, law]

private theorem candidate_of_realized {N : ℕ} (G : QBD.TimestampedGraph (Fin N))
    (ξ : FrozenTickOutcome G) {t : CanonicalTriad N}
    (present : t ∈ canonicalActiveTriads (realizeFrozenTick G ξ)) :
    t ∈ canonicalCandidateTriads G := by
  refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, fun e he => ?_⟩
  rcases ((frozen_edge_present G ξ e).mp ((Finset.mem_filter.mp present).2 e he)).1 with old | fresh
  · exact Or.inl old
  · obtain ⟨a, _, eq⟩ := fresh.1
    exact Or.inr ⟨a, eq⟩

private theorem frozen_outcome_triad_marginal {N : ℕ} (G : QBD.TimestampedGraph (Fin N))
    (μ catalyst : ℝ) (mu : 0 ≤ μ) (cat : 0 ≤ catalyst)
    (t : CanonicalTriad N) (candidate : t ∈ canonicalCandidateTriads G) :
    triangleMarginal (frozenTickLaw G μ catalyst mu cat)
      (fun ξ => canonicalActiveTriads (realizeFrozenTick G ξ)) t =
      frozenTriadBirth G μ t * frozenTriadRetention G μ catalyst t := by
  have eligible (e : QBD.Edge (Fin N)) (h : e ∈ missingFrozenEdges G (canonicalTriadEdges t)) :
      HasAdditionSite G e := by
    have he := Finset.mem_filter.mp h
    apply ((Finset.mem_filter.mp candidate).2 e he.1).resolve_left
    simpa [QBD.TimestampedGraph.edges] using he.2
  have noReverse (e : QBD.Edge (Fin N)) (h : e ∈ missingFrozenEdges G (canonicalTriadEdges t)) :
      e.swap ∉ missingFrozenEdges G (canonicalTriadEdges t) :=
    fun h' => triad_edges_no_reverse t e (Finset.mem_filter.mp h).1 (Finset.mem_filter.mp h').1
  unfold triangleMarginal
  simp only [canonicalActiveTriads, Finset.mem_filter, Finset.mem_univ, true_and]
  exact frozen_required_edges_marginal G μ catalyst mu cat _ eligible noReverse

theorem frozen_kernel_triad_marginal {N : ℕ} (G : QBD.TimestampedGraph (Fin N))
    (μ catalyst : ℝ) (mu : 0 ≤ μ) (cat : 0 ≤ catalyst)
    (t : CanonicalTriad N) (candidate : t ∈ canonicalCandidateTriads G) :
    triangleMarginal (frozenTickKernel G μ catalyst mu cat) (fun H => canonicalActiveTriads H.val) t =
      frozenTriadBirth G μ t * frozenTriadRetention G μ catalyst t := by
  have expectation := frozen_tick_pushforward_expectation G μ catalyst mu cat
    (fun H => if t ∈ canonicalActiveTriads H then 1 else 0)
  simp only [mul_ite, mul_one, mul_zero] at expectation
  exact expectation.trans (frozen_outcome_triad_marginal G μ catalyst mu cat t candidate)

private theorem old_triad_is_candidate {N : ℕ} (G : QBD.TimestampedGraph (Fin N))
    {t : CanonicalTriad N} (old : t ∈ canonicalActiveTriads G) :
    t ∈ canonicalCandidateTriads G :=
  Finset.mem_filter.mpr ⟨Finset.mem_univ _, fun e he => Or.inl ((Finset.mem_filter.mp old).2 e he)⟩

theorem frozen_kernel_old_triad_retention {N : ℕ} (G : QBD.TimestampedGraph (Fin N))
    (μ catalyst : ℝ) (mu : 0 ≤ μ) (cat : 0 ≤ catalyst)
    (t : CanonicalTriad N) (old : t ∈ canonicalActiveTriads G) :
    triangleMarginal (frozenTickKernel G μ catalyst mu cat) (fun H => canonicalActiveTriads H.val) t =
      frozenTriadRetention G μ catalyst t := by
  rw [frozen_kernel_triad_marginal G μ catalyst mu cat t (old_triad_is_candidate G old)]
  have none : missingFrozenEdges G (canonicalTriadEdges t) = ∅ := by
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro e he
    have parts := Finset.mem_filter.mp he
    have state := (Finset.mem_filter.mp old).2 e parts.1
    simp [state] at parts
  simp [frozenTriadBirth, triangleBirthFactor, none]

/-- Exact drift of the frozen tick, as an expectation over the normalized row kernel. -/
theorem frozen_kernel_conditional_triangle_drift {N : ℕ} (G : QBD.TimestampedGraph (Fin N))
    (μ catalyst : ℝ) (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) :
    (∑ H : FrozenSuccessor G, (frozenTickKernel G μ catalyst mu cat).weight H *
      ((QBD.Ch01.directedTriangleCount H.val.E : ℝ) - (QBD.Ch01.directedTriangleCount G.E : ℝ))) =
    (∑ t ∈ canonicalCandidateTriads G \ canonicalActiveTriads G,
      frozenTriadBirth G μ t * frozenTriadRetention G μ catalyst t) -
    ∑ t ∈ canonicalActiveTriads G, (1 - frozenTriadRetention G μ catalyst t) := by
  simp_rw [← canonical_active_triads_card]
  let old := canonicalActiveTriads G
  let candidates := canonicalCandidateTriads G
  let after := fun H : FrozenSuccessor G => canonicalActiveTriads H.val
  let law := frozenTickKernel G μ catalyst mu cat
  have outside (t : CanonicalTriad N) (absent : t ∉ candidates) : triangleMarginal law after t = 0 := by
    unfold triangleMarginal
    apply Finset.sum_eq_zero
    intro H _
    obtain ⟨ξ, heq⟩ := H.property
    have no : t ∉ after H := fun mem => absent (candidate_of_realized G ξ (heq.symm ▸ mem))
    simp [no]
  have subset : candidates \ old ⊆ Finset.univ \ old := fun t ht =>
    Finset.mem_sdiff.mpr ⟨Finset.mem_univ _, (Finset.mem_sdiff.mp ht).2⟩
  rw [conditional_triangle_drift law old after]
  congr 1
  · calc
      _ = ∑ t ∈ candidates \ old, triangleMarginal law after t := by
        symm
        apply Finset.sum_subset subset
        intro t ht missing
        exact outside t (fun h => missing (Finset.mem_sdiff.mpr ⟨h, (Finset.mem_sdiff.mp ht).2⟩))
      _ = _ := Finset.sum_congr rfl fun t ht =>
        frozen_kernel_triad_marginal G μ catalyst mu cat t (Finset.mem_sdiff.mp ht).1
  · exact Finset.sum_congr rfl fun t ht => by
      rw [frozen_kernel_old_triad_retention G μ catalyst mu cat t ht]

end

section DegreeThreeFixture

noncomputable section

-- §4.6.5.2 product law on addition choice and old-triangle edge deletion.
def degreeThreeFixtureLaw (p q : ℝ) (hp : 0 ≤ p ∧ p ≤ 1) (hq : 0 ≤ q ∧ q ≤ 1) :
    FiniteLaw (Bool × Option (Fin 3)) where
  weight ω := (if ω.1 then p else 1 - p) * match ω.2 with | none => 1 - q | some _ => q / 3
  nonneg ω := by
    apply mul_nonneg
    · split <;> linarith [hp.1, hp.2]
    · cases ω.2 <;> linarith [hq.1, hq.2]
  total := by
    simp [Fintype.sum_prod_type]
    ring

-- Active triangles after the tick: `false` is the old triangle, `true` is the new triangle.
def degreeThreeFixtureAfter (ω : Bool × Option (Fin 3)) : Finset Bool :=
  Finset.univ.filter fun b => if b then ω.1 = true ∧ ω.2 ≠ some 1 else ω.2 = none

-- Physical inverse-temperature modulus `μ = 1 / √(2π)` from §4.6.5.2.
def degreeThreeMu : ℝ := 1 / Real.sqrt (2 * Real.pi)

-- Physical catalytic coupling `λ = e - 1` from §4.6.5.2.
def degreeThreeLambda : ℝ := Real.exp 1 - 1

-- Fixture addition probability `p = e^{-2μ}`.
def degreeThreeAddProb : ℝ := Real.exp (-2 * degreeThreeMu)

-- Fixture deletion probability `q = min(1, (1 + 2λ) e^{-2μ} / 2)`.
def degreeThreeDelProb : ℝ :=
  min 1 ((1 + 2 * degreeThreeLambda) * degreeThreeAddProb / 2)

/-- Exact enumerated one-tick triangle drift for the 8-outcome degree-3 fixture in §4.6.5.2. -/
theorem degree_three_fixture_exact_drift (p q : ℝ) (hp : 0 ≤ p ∧ p ≤ 1) (hq : 0 ≤ q ∧ q ≤ 1) :
    (∑ ω : Bool × Option (Fin 3), (degreeThreeFixtureLaw p q hp hq).weight ω *
      (((degreeThreeFixtureAfter ω).card : ℝ) - 1)) = p * (1 - q / 3) - q := by
  have h := conditional_triangle_drift (degreeThreeFixtureLaw p q hp hq) {false}
    degreeThreeFixtureAfter
  simp only [Finset.card_singleton, Nat.cast_one] at h
  rw [h]
  have hsdiff : (Finset.univ : Finset Bool) \ {false} = {true} := by decide
  rw [hsdiff, Finset.sum_singleton, Finset.sum_singleton]
  unfold triangleMarginal degreeThreeFixtureLaw degreeThreeFixtureAfter
  simp [Fintype.sum_prod_type, Fin.sum_univ_three]
  ring

/-- At the physical constants `μ = 1/√(2π)` and `λ = e - 1`, the fixture drift is strictly
negative and bounded above by `p - q < 0`. -/
theorem degree_three_fixture_negative_drift :
    let p := degreeThreeAddProb
    let q := degreeThreeDelProb
    ∃ (hp : 0 ≤ p ∧ p ≤ 1) (hq : 0 ≤ q ∧ q ≤ 1),
      let drift := ∑ ω : Bool × Option (Fin 3), (degreeThreeFixtureLaw p q hp hq).weight ω *
        (((degreeThreeFixtureAfter ω).card : ℝ) - 1)
      drift = p * (1 - q / 3) - q ∧ drift ≤ p - q ∧ p - q < 0 := by
  have hmu : 0 < degreeThreeMu := by
    unfold degreeThreeMu
    positivity
  have hp_pos : 0 < degreeThreeAddProb := Real.exp_pos _
  have hp_lt_one : degreeThreeAddProb < 1 := by
    unfold degreeThreeAddProb
    rw [Real.exp_lt_one_iff]
    linarith
  have he_gt_two : (2 : ℝ) < Real.exp 1 := by
    linarith [Real.add_one_lt_exp (by norm_num : (1 : ℝ) ≠ 0)]
  have hfactor : 1 < (1 + 2 * degreeThreeLambda) / 2 := by
    unfold degreeThreeLambda
    linarith
  have hq_pos : 0 < degreeThreeDelProb := by
    unfold degreeThreeDelProb
    exact lt_min one_pos (by nlinarith)
  have hq_le_one : degreeThreeDelProb ≤ 1 := min_le_left _ _
  have hp_lt_q : degreeThreeAddProb < degreeThreeDelProb := by
    unfold degreeThreeDelProb
    exact lt_min hp_lt_one (by nlinarith)
  refine ⟨⟨hp_pos.le, hp_lt_one.le⟩, ⟨hq_pos.le, hq_le_one⟩, ?_⟩
  have exact := degree_three_fixture_exact_drift degreeThreeAddProb degreeThreeDelProb
    ⟨hp_pos.le, hp_lt_one.le⟩ ⟨hq_pos.le, hq_le_one⟩
  refine ⟨exact, ?_, by linarith⟩
  rw [exact]
  nlinarith [mul_nonneg hp_pos.le hq_pos.le]

end

end DegreeThreeFixture

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.canonical_active_triads_card
#print axioms QBDMathlib.Ch04.frozen_tick_pushforward_expectation
#print axioms QBDMathlib.Ch04.frozen_kernel_triad_marginal
#print axioms QBDMathlib.Ch04.frozen_kernel_old_triad_retention
#print axioms QBDMathlib.Ch04.frozen_kernel_conditional_triangle_drift
#print axioms QBDMathlib.Ch04.degree_three_fixture_negative_drift
