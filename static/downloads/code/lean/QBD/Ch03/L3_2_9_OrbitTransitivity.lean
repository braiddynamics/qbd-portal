import QBD.Ch03.L3_1_7_GlobalAcyclicity

namespace QBD.Ch03

/-- A nonroot address consists of one of three branches and a binary descent word. -/
inductive BetheAddress where
  | root
  | branch (sector : Fin 3) (word : List Bool)
  deriving DecidableEq

def BetheAddress.level : BetheAddress → Nat
  | .root => 0
  | .branch _ word => word.length + 1

def BetheAddress.Child : BetheAddress → BetheAddress → Prop
  | .root, .branch _ word => word = []
  | .branch i before, .branch j after => i = j ∧ ∃ bit, after = before ++ [bit]
  | _, _ => False

abbrev BoundedBetheAddress (depth : Nat) := {a : BetheAddress // a.level ≤ depth}

private def toggleWord (mask : List Bool) : List Bool → List Bool
  | [] => []
  | bit :: rest => xor bit (mask.headD false) :: toggleWord mask.tail rest

private def wordDifference : List Bool → List Bool → List Bool
  | a :: as, b :: bs => xor a b :: wordDifference as bs
  | _, _ => []

@[simp] private theorem toggle_length (mask word : List Bool) :
    (toggleWord mask word).length = word.length := by
  induction word generalizing mask with
  | nil => rfl
  | cons _ _ ih => simp [toggleWord, ih]

private theorem toggle_involutive (mask word : List Bool) : toggleWord mask (toggleWord mask word) = word := by
  induction word generalizing mask with
  | nil => rfl
  | cons bit rest ih =>
    simp only [toggleWord, ih, List.cons.injEq, and_true]
    cases bit <;> cases mask.headD false <;> rfl

private theorem toggle_append (mask word : List Bool) (bit : Bool) :
    toggleWord mask (word ++ [bit]) = toggleWord mask word ++ [xor bit ((mask.drop word.length).headD false)] := by
  induction word generalizing mask with
  | nil => rfl
  | cons a rest ih =>
    simp only [List.cons_append, toggleWord, ih, List.length_cons]
    congr 1
    cases mask <;> simp

private theorem toggle_difference {left right : List Bool} (length : left.length = right.length) :
    toggleWord (wordDifference left right) left = right := by
  induction left generalizing right with
  | nil => exact (List.length_eq_zero_iff.mp length.symm).symm
  | cons a rest ih =>
    cases right with
    | nil => simp at length
    | cons b tail =>
      simp only [List.length_cons, Nat.succ.injEq] at length
      simp only [wordDifference, toggleWord, List.headD_cons, List.tail_cons, ih length, List.cons.injEq, and_true]
      cases a <;> cases b <;> rfl

private def swapSector (i j k : Fin 3) : Fin 3 := if k = i then j else if k = j then i else k

private theorem swap_involutive (i j k : Fin 3) : swapSector i j (swapSector i j k) = k := by
  by_cases same : i = j
  · subst j; by_cases equal : k = i <;> simp [swapSector, equal]
  · by_cases first : k = i
    · subst k; simp [swapSector, Ne.symm same]
    · by_cases second : k = j
      · subst k; simp [swapSector, Ne.symm same]
      · simp [swapSector, first, second]

private def relabel (i j : Fin 3) (mask : List Bool) : BetheAddress → BetheAddress
  | .root => .root
  | .branch k word => .branch (swapSector i j k) (toggleWord mask word)

@[simp] private theorem relabel_level (i j : Fin 3) (mask : List Bool) (a : BetheAddress) :
    (relabel i j mask a).level = a.level := by cases a <;> simp [relabel, BetheAddress.level]

private theorem relabel_involutive (i j : Fin 3) (mask : List Bool) (a : BetheAddress) :
    relabel i j mask (relabel i j mask a) = a := by
  cases a <;> simp [relabel, swap_involutive, toggle_involutive]

private theorem relabel_child (i j : Fin 3) (mask : List Bool) {a b : BetheAddress}
    (child : a.Child b) : (relabel i j mask a).Child (relabel i j mask b) := by
  cases a with
  | root => cases b <;> simp_all [BetheAddress.Child, relabel, toggleWord]
  | branch k word =>
    cases b with
    | root => contradiction
    | branch l after =>
      obtain ⟨rfl, bit, rfl⟩ := child
      exact ⟨rfl, _, toggle_append mask word bit⟩

private def boundedRelabel {depth : Nat} (i j : Fin 3) (mask : List Bool)
    (a : BoundedBetheAddress depth) : BoundedBetheAddress depth :=
  ⟨relabel i j mask a.val, by simpa only [relabel_level] using a.property⟩

private theorem bounded_relabel_involutive {depth : Nat} (i j : Fin 3) (mask : List Bool)
    (a : BoundedBetheAddress depth) : boundedRelabel i j mask (boundedRelabel i j mask a) = a :=
  Subtype.ext (relabel_involutive i j mask a.val)

/-- At each level of the complete address tree, a root-fixing automorphism sends any address to any other. -/
theorem address_level_transitivity {depth : Nat} (a b : BoundedBetheAddress depth)
    (sameLevel : a.val.level = b.val.level) :
    ∃ φ : GraphAutomorphism (BoundedBetheAddress depth) (fun e => e.1.val.Child e.2.val),
      φ.perm a = b ∧ φ.perm ⟨.root, Nat.zero_le _⟩ = ⟨.root, Nat.zero_le _⟩ := by
  let make (i j : Fin 3) (mask : List Bool) :
      GraphAutomorphism (BoundedBetheAddress depth) (fun e => e.1.val.Child e.2.val) := by
    refine ⟨boundedRelabel i j mask, ⟨?_, fun x => ⟨boundedRelabel i j mask x, bounded_relabel_involutive ..⟩⟩,
      fun x y => ⟨?_, relabel_child i j mask⟩⟩
    · intro x y equal
      have undo := congrArg (boundedRelabel i j mask) equal
      simpa only [bounded_relabel_involutive] using undo
    · intro child
      have undo := relabel_child i j mask child
      simpa only [boundedRelabel, relabel_involutive] using undo
  obtain ⟨a, ha⟩ := a
  obtain ⟨b, hb⟩ := b
  cases a with
  | root =>
    cases b with
    | root => exact ⟨make 0 0 [], rfl, rfl⟩
    | branch _ _ => simp [BetheAddress.level] at sameLevel
  | branch i left =>
    cases b with
    | root => simp [BetheAddress.level] at sameLevel
    | branch j right =>
      have length : left.length = right.length := Nat.succ.inj sameLevel
      refine ⟨make i j (wordDifference left right), Subtype.ext ?_, rfl⟩
      change relabel i j (wordDifference left right) (.branch i left) = .branch j right
      simp [relabel, swapSector, toggle_difference length]

/-- Coordinates identifying a finite outward fragment with its complete address tree. -/
structure BetheCoordinates {N depth : Nat} (G : VacuumTopology N) where
  address : Fin N → BoundedBetheAddress depth
  vertex : BoundedBetheAddress depth → Fin N
  left_inverse : ∀ v, vertex (address v) = v
  right_inverse : ∀ a, address (vertex a) = a
  root : address G.r = ⟨.root, Nat.zero_le _⟩
  level : ∀ v, (address v).val.level = G.depth v
  edge : ∀ u v, (address u).val.Child (address v).val ↔ G.D u v

/-- Transport a level permutation through rooted address coordinates. -/
theorem orbit_transitivity_of_coordinates {N depth : Nat} {G : VacuumTopology N}
    (coordinates : BetheCoordinates (depth := depth) G) (u v : Fin N) (same : G.depth u = G.depth v) :
    ∃ φ : GraphAutomorphism (Fin N) (fun e => G.E e = true), φ.perm u = v ∧ φ.perm G.r = G.r := by
  obtain ⟨φ, sends, root⟩ := address_level_transitivity (coordinates.address u) (coordinates.address v)
    (by rw [coordinates.level, coordinates.level, same])
  let perm := fun x => coordinates.vertex (φ.perm (coordinates.address x))
  have encode (x : Fin N) : coordinates.address (perm x) = φ.perm (coordinates.address x) :=
    coordinates.right_inverse _
  refine ⟨⟨perm, ⟨?_, ?_⟩, ?_⟩, ?_, ?_⟩
  · intro a b eq
    have mapped := congrArg coordinates.address eq
    rw [encode, encode] at mapped
    exact (coordinates.left_inverse a).symm.trans
      ((congrArg coordinates.vertex (φ.bijective.1 mapped)).trans (coordinates.left_inverse b))
  · intro y
    obtain ⟨x, hx⟩ := φ.bijective.2 (coordinates.address y)
    exact ⟨coordinates.vertex x, by simp only [perm, coordinates.right_inverse, hx, coordinates.left_inverse]⟩
  · intro a b
    change G.D (perm a) (perm b) ↔ G.D a b
    rw [← coordinates.edge, ← coordinates.edge a b, encode, encode]
    exact φ.preserves_edges ..
  · simp [perm, sends, coordinates.left_inverse]
  · simp only [perm, coordinates.root, root]
    exact (congrArg coordinates.vertex coordinates.root).symm.trans (coordinates.left_inverse G.r)

private theorem child_level {a b : BetheAddress} (h : a.Child b) : b.level = a.level + 1 := by
  cases a <;> cases b <;> simp only [BetheAddress.Child] at h
  · subst_vars; rfl
  · obtain ⟨_, bit, rfl⟩ := h
    simp [BetheAddress.level, Nat.add_assoc]

private theorem parent_address {b : BetheAddress} (positive : 0 < b.level) : ∃ a : BetheAddress, a.Child b := by
  cases b with
  | root => exact False.elim (Nat.lt_irrefl 0 positive)
  | branch sector word =>
    by_cases empty : word = []
    · exact ⟨.root, empty⟩
    · obtain ⟨initial, ending⟩ := List.getLast?_eq_some_iff.mp (List.getLast?_eq_some_getLast empty)
      exact ⟨.branch sector initial, rfl, _, ending⟩

private def childIndex (bit : Bool) : Nat := if bit then 1 else 0

private theorem child_index_bound (bit : Bool) : childIndex bit < 2 := by cases bit <;> decide

private def nthChild {N : Nat} (G : VacuumTopology N) (v : Fin N) (i : Nat) : Fin N :=
  (G.children v)[i]?.getD G.r

private theorem nth_child_edge {N : Nat} (G : VacuumTopology N) (v : Fin N) {i : Nat}
    (bound : i < (G.children v).length) : G.D v (nthChild G v i) := by
  have member : (G.children v)[i]'bound ∈ G.children v := List.getElem_mem bound
  have edge : G.D v ((G.children v)[i]'bound) := (List.mem_filter.mp member).2
  simpa only [nthChild, List.getElem?_eq_getElem bound, Option.getD_some] using edge

private theorem child_has_index {N : Nat} (G : VacuumTopology N) {a b : Fin N} (edge : G.D a b) :
    ∃ i, i < (G.children a).length ∧ nthChild G a i = b := by
  have member : b ∈ G.children a := by simpa [VacuumTopology.children, VacuumTopology.D, outNeighbors] using edge
  obtain ⟨i, bound, value⟩ := List.mem_iff_getElem.mp member
  exact ⟨i, bound, by simpa only [nthChild, List.getElem?_eq_getElem bound, Option.getD_some] using value⟩

private theorem nth_child_inj {N : Nat} (G : VacuumTopology N) (v : Fin N) {i j : Nat}
    (hi : i < (G.children v).length) (hj : j < (G.children v).length)
    (equal : nthChild G v i = nthChild G v j) : i = j := by
  have distinct : (G.children v).Nodup := (List.nodup_finRange N).filter _
  exact (List.nodup_iff_eq_of_getElem_eq.mp distinct) i j hi hj (by
    simpa only [nthChild, List.getElem?_eq_getElem hi, List.getElem?_eq_getElem hj, Option.getD_some] using equal)

private def followWord {N : Nat} (G : VacuumTopology N) : Fin N → List Bool → Fin N
  | v, [] => v
  | v, bit :: tail => followWord G (nthChild G v (childIndex bit)) tail

private def evaluateAddress {N : Nat} (G : VacuumTopology N) : BetheAddress → Fin N
  | .root => G.r
  | .branch sector bits => followWord G (nthChild G G.r sector.val) bits

private theorem follow_word_snoc {N : Nat} (G : VacuumTopology N) (v : Fin N) (word : List Bool) (bit : Bool) :
    followWord G v (word ++ [bit]) = nthChild G (followWord G v word) (childIndex bit) := by
  induction word generalizing v with
  | nil => rfl
  | cons _ _ ih => exact ih _

private theorem internal_children_two {N d : Nat} {G : VacuumTopology N} (regular : RegularBetheFragment G d)
    {v : Fin N} (positive : 0 < G.depth v) (below : G.depth v < d) : (G.children v).length = 2 := by
  have nonroot : v ≠ G.r := fun equal => by rw [equal, G.depth_root] at positive; exact Nat.lt_irrefl 0 positive
  have children : 0 < G.outdegree v := Nat.pos_of_ne_zero fun empty =>
    Nat.ne_of_lt below ((regular.leaves_at_depth v).mp empty)
  exact regular.branching.internal_degree v nonroot children

private theorem evaluate_child {N d : Nat} {G : VacuumTopology N} (regular : RegularBetheFragment G d)
    {a b : BetheAddress} (h : a.Child b) (depth : G.depth (evaluateAddress G a) = a.level)
    (below : a.level < d) : G.D (evaluateAddress G a) (evaluateAddress G b) := by
  cases a with
  | root =>
    cases b with
    | root => contradiction
    | branch sector word =>
      change word = [] at h
      subst word
      have count : (G.children G.r).length = 3 := regular.branching.root_degree
      exact nth_child_edge G G.r (i := sector.val) (by rw [count]; exact sector.isLt)
  | branch sector word =>
    cases b with
    | root => contradiction
    | branch target after =>
      obtain ⟨rfl, bit, rfl⟩ := h
      change G.D (followWord G (nthChild G G.r sector.val) word)
        (followWord G (nthChild G G.r sector.val) (word ++ [bit]))
      rw [follow_word_snoc]
      have positive : 0 < G.depth (evaluateAddress G (.branch sector word)) := depth.symm ▸ Nat.zero_lt_succ _
      have count := internal_children_two regular positive (depth.symm ▸ below)
      exact nth_child_edge G _ (count.symm ▸ child_index_bound bit)

private theorem evaluate_address_depth {N d : Nat} {G : VacuumTopology N} (regular : RegularBetheFragment G d)
    (a : BetheAddress) (bound : a.level ≤ d) : G.depth (evaluateAddress G a) = a.level := by
  have depthAt (k : Nat) : ∀ a : BetheAddress, a.level = k → a.level ≤ d →
      G.depth (evaluateAddress G a) = a.level := by
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro a atDepth limited
      cases a with
      | root => exact G.depth_root
      | branch sector word =>
        obtain ⟨p, child⟩ := parent_address (b := .branch sector word) (Nat.zero_lt_succ _)
        have level := child_level child
        have smaller : p.level < k := by omega
        have pDepth := ih p.level smaller p rfl (by omega)
        rw [G.depth_step (evaluate_child regular child pDepth (by omega)), pDepth, level]
  exact depthAt a.level a rfl bound

private theorem lift_evaluated_child {N d : Nat} {G : VacuumTopology N} (regular : RegularBetheFragment G d)
    {a : BetheAddress} {v : Fin N} (bound : a.level ≤ d) (edge : G.D (evaluateAddress G a) v) :
    ∃ b, a.Child b ∧ evaluateAddress G b = v := by
  obtain ⟨i, hi, eq⟩ := child_has_index G edge
  cases a with
  | root =>
    have count : (G.children G.r).length = 3 := regular.branching.root_degree
    have sector : i < 3 := count ▸ hi
    exact ⟨.branch ⟨i,sector⟩ [], rfl, eq⟩
  | branch sector word =>
    let a := BetheAddress.branch sector word
    have depth := evaluate_address_depth regular a bound
    have next := G.depth_step edge
    change G.depth v = G.depth (evaluateAddress G a) + 1 at next
    have limit := regular.depth_bound v
    have positive : 0 < G.depth (evaluateAddress G a) := depth.symm ▸ Nat.zero_lt_succ _
    have count := internal_children_two regular positive (by omega)
    have small : i < 2 := count ▸ hi
    let bit := decide (i = 1)
    have index : childIndex bit = i := by by_cases i = 1 <;> simp [bit, childIndex, *] <;> omega
    refine ⟨.branch sector (word ++ [bit]), ⟨rfl, bit, rfl⟩, ?_⟩
    change followWord G (nthChild G G.r sector.val) (word ++ [bit]) = v
    rw [follow_word_snoc, index]
    exact eq

private theorem evaluated_siblings_injective {N d : Nat} {G : VacuumTopology N}
    (regular : RegularBetheFragment G d) {a b c : BetheAddress} (below : a.level < d)
    (left : a.Child b) (right : a.Child c) (same : evaluateAddress G b = evaluateAddress G c) : b = c := by
  cases a with
  | root =>
    cases b with
    | root => contradiction
    | branch i word =>
      cases c with
      | root => contradiction
      | branch j after =>
        change word = [] at left
        change after = [] at right
        subst word after
        have count : (G.children G.r).length = 3 := regular.branching.root_degree
        have idx := nth_child_inj G G.r (i := i.val) (j := j.val)
          (by rw [count]; exact i.isLt) (by rw [count]; exact j.isLt) same
        obtain rfl : i = j := Fin.ext idx
        rfl
  | branch sector word =>
    cases b with
    | root => contradiction
    | branch i before =>
      cases c with
      | root => contradiction
      | branch j after =>
        obtain ⟨rfl, bit, rfl⟩ := left
        obtain ⟨rfl, next, rfl⟩ := right
        let parent := evaluateAddress G (.branch sector word)
        have depth : G.depth parent = word.length + 1 :=
          evaluate_address_depth regular (.branch sector word) (Nat.le_of_lt below)
        have positive : 0 < G.depth parent := by omega
        have limit : G.depth parent < d := by
          change word.length + 1 < d at below
          omega
        have count := internal_children_two regular positive limit
        change followWord G (nthChild G G.r sector.val) (word ++ [bit]) =
          followWord G (nthChild G G.r sector.val) (word ++ [next]) at same
        rw [follow_word_snoc, follow_word_snoc] at same
        have indices := nth_child_inj G parent (count.symm ▸ child_index_bound bit)
          (count.symm ▸ child_index_bound next) same
        have equal : bit = next := by cases bit <;> cases next <;> simp_all [childIndex]
        subst next
        rfl

private theorem evaluate_injective {N d : Nat} {G : VacuumTopology N} (regular : RegularBetheFragment G d) :
    Function.Injective (fun a : BoundedBetheAddress d => evaluateAddress G a.val) := by
  have atLevel (level : Nat) : ∀ a b : BetheAddress, a.level = level → a.level ≤ d → b.level ≤ d →
      evaluateAddress G a = evaluateAddress G b → a = b := by
    induction level using Nat.strongRecOn with
    | ind level ih =>
      intro a b atDepth aBound bBound equal
      have alignment : a.level = b.level := by
        rw [← evaluate_address_depth regular a aBound, ← evaluate_address_depth regular b bBound, equal]
      by_cases zero : level = 0
      · have aZero : a.level = 0 := atDepth.trans zero
        have bZero : b.level = 0 := alignment.symm.trans aZero
        cases a <;> cases b <;> simp_all [BetheAddress.level]
      · obtain ⟨pa, left⟩ := parent_address (b := a) (by omega)
        obtain ⟨pb, right⟩ := parent_address (b := b) (by omega)
        have la := child_level left
        have lb := child_level right
        have ea := evaluate_child regular left (evaluate_address_depth regular pa (by omega)) (by omega)
        have eb := evaluate_child regular right (evaluate_address_depth regular pb (by omega)) (by omega)
        rw [equal] at ea
        have parents := G.non_reconvergence _ _ _ ea eb
        have sameParent := ih pa.level (by omega) pa pb rfl (by omega) (by omega) parents
        subst pb
        exact evaluated_siblings_injective regular (by omega) left right equal
  intro a b same
  exact Subtype.ext (atLevel a.val.level a.val b.val rfl a.property b.property same)

private theorem evaluate_surjective {N d : Nat} {G : VacuumTopology N} (regular : RegularBetheFragment G d)
    (v : Fin N) : ∃ a : BoundedBetheAddress d, evaluateAddress G a.val = v := by
  have descend (k : Nat) : ∀ v : Fin N, G.depth v = k → ∃ a : BoundedBetheAddress d, evaluateAddress G a.val = v := by
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro v depth
      rcases (G.rootPath v).exists_snoc with ⟨equal, _⟩ | ⟨parent, _, step, _⟩
      · exact ⟨⟨.root, Nat.zero_le d⟩, equal⟩
      · have next := G.depth_step step
        obtain ⟨a, eval⟩ := ih (G.depth parent) (by omega) parent rfl
        obtain ⟨b, child, evalB⟩ := lift_evaluated_child regular a.property (eval.symm ▸ step)
        have aDepth := evaluate_address_depth regular a.val a.property
        rw [eval] at aDepth
        have bLevel := child_level child
        have limit := regular.depth_bound v
        exact ⟨⟨b, by omega⟩, evalB⟩
  exact descend (G.depth v) v rfl

/-- Finite regular fragments have complete address coordinates, constructed from their child lists. -/
noncomputable def regularBetheCoordinates {N d : Nat} {G : VacuumTopology N}
    (regular : RegularBetheFragment G d) : BetheCoordinates (depth := d) G := by
  let address := fun v => Classical.choose (evaluate_surjective regular v)
  have evaluated (v : Fin N) : evaluateAddress G (address v).val = v :=
    Classical.choose_spec (evaluate_surjective regular v)
  refine ⟨address, fun a => evaluateAddress G a.val, evaluated, ?_, ?_, ?_, ?_⟩
  · intro a
    exact evaluate_injective regular (evaluated (evaluateAddress G a.val))
  · exact evaluate_injective regular (evaluated G.r)
  · intro v
    have cert := evaluate_address_depth regular (address v).val (address v).property
    rw [evaluated] at cert
    exact cert.symm
  · intro u v
    constructor
    · intro child
      have level := child_level child
      have limit := (address v).property
      have depth := evaluate_address_depth regular (address u).val (address u).property
      simpa only [evaluated] using evaluate_child regular child depth (by omega)
    · intro step
      obtain ⟨b, child, result⟩ := lift_evaluated_child regular (address u).property ((evaluated u).symm ▸ step)
      have level := child_level child
      have depth := evaluate_address_depth regular (address u).val (address u).property
      rw [evaluated] at depth
      have limit := regular.depth_bound v
      have next := G.depth_step step
      let bounded : BoundedBetheAddress d := ⟨b, by omega⟩
      have equal : bounded = address v := evaluate_injective regular (result.trans (evaluated v).symm)
      exact congrArg Subtype.val equal ▸ child

/-- Every complete regular Bethe fragment is level-transitive under root-preserving automorphisms. -/
theorem orbit_transitivity {N d : Nat} {G : VacuumTopology N} (regular : RegularBetheFragment G d)
    (u v : Fin N) (same : G.depth u = G.depth v) :
    ∃ φ : GraphAutomorphism (Fin N) (fun e => G.E e = true), φ.perm u = v ∧ φ.perm G.r = G.r :=
  orbit_transitivity_of_coordinates (regularBetheCoordinates regular) u v same

end QBD.Ch03

#print axioms QBD.Ch03.address_level_transitivity
#print axioms QBD.Ch03.orbit_transitivity_of_coordinates
#print axioms QBD.Ch03.orbit_transitivity
