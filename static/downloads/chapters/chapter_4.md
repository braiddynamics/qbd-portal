# Chapter 4: Operations (Dynamics)

**Abstract**

Chapter 4: Operations (Dynamics) formalizes the quantum engine of the Quantum Braid Dynamics (QBD) framework, transitioning the pre-geometric substrate from static structural architectures to a dynamic evolutionary regime. It addresses the pathologies of coordinate-dependent graph mutations, historical overwrites, and topological stasis within the bipartite vacuum tree. To resolve these issues, the chapter constructs a rigorous categorical syntax comprising the internal causal category $\mathbf{Caus}_t$ and the global historical category $\mathbf{Hist}$, enforcing an append-only, history-preserving structure. Introspection is established via a store comonad ($R_T, \epsilon, \delta$) on annotated graphs ($\mathbf{AnnCG}$), providing fault-tolerant, self-diagnostic capability that tracks Pauli frame shifts. The dynamics are anchored to canonical analytical reference priors from discrete combinatorial conservation principles, evaluating the critical vacuum temperature $T_c = \ln 2$ from bit-nat equivalence and the geometric self-energy $\varepsilon_{\mathrm{geo}} = \frac{\ln 2}{3}$ via dimensional equipartition across the trivalent Bethe substrate. These reference scales govern the Universal Constructor ($\mathcal{R}$), which employs an adaptive feedback loop of catalysis ($\lambda_0 = e - 1$) and friction ($\mu_0 = 1/\sqrt{2\pi}$). Finally, the non-unitary Evolution Operator ($\mathcal{U}$) synthesizes these elements into a single logical tick, generating a positive-definite, action-bounded Euclidean transition measure that enforces a global, strict partial order and an irreversible thermodynamic arrow of time.

---

---

# Chapter 4: Operations (Dynamics)

We stand before the static architecture of the vacuum we assembled in the previous chapter: a perfect, finite, rooted tree that contains the potential for geometry but lacks the motive force to realize it. Our inquiry now shifts from the structural "what" to the dynamical "how." We must determine what mechanism turns the first tick of the universal clock into an unstoppable cascade of increasing complexity. We dive into the quantum engine of our model, establishing a categorical syntax for histories and paths. We view the evolution of the universe as a continuous morphism in a category where every step preserves the causal structure of the past while opening new degrees of freedom for the future.

But a sequence of states is not enough: the system must possess a form of internal logic that allows it to assess its own configuration before acting. We introduce the concept of "awareness" not as a metaphysical quality, but as a comonadic self-check. This mathematical structure allows the graph to query its local topology, identifying valid sites for expansion without requiring a global observer. We couple this logical rigor with the information-theoretic structure of discrete updates. We establish the bit-to-nat information modulus $\beta_c = \ln 2$ and the conditional constitutive reference scales of the system, showing that in the purely entropic baseline any auxiliary temperature $T > 0$ cancels identically from the microscopic acceptance ratios.

Finally, we unify these elements into the Universal Operator $\mathcal{U}$. This operator acts as the heartbeat of the cosmos, cycling through a precise sequence of awareness, action, correction, and collapse. It employs a constructor to propose specific topological changes (adds and cuts) based on the rewrite rule, and then samples the next state from the resulting probability distribution. The core puzzle we solve here is how these purely local flips, biased only by thermal noise and friction, propel the whole system toward coherent geometry without stalling or looping back into chaos. This machinery spins the relational wheel, where each step leaks just enough information to entropy to point the arrow of time strictly forward.

:::tip[Preconditions and Goals]

* Validate that history and path categories encode influences as monotone morphism subsets.
* Prove the self-observation comonad holds functorial preservation and naturality axioms.
* Derive temperature and coefficients from bit-nat alignment for balanced transition rates.
* Implement the rewrite as a distribution generator with strict validation and weighting.
* Confirm the operator is irreversible through projection and sampling entropy increase.
:::

---

## 4.1 Categorical Foundations: Definitions and Motivations {#4.1}

We confront the foundational necessity of establishing a mathematical syntax capable of describing the growth of causal graphs without relying on the crutch of a pre-existing coordinate system to index the changes. The inquiry demands a categorical framework that can distinguish between the instantaneous potential of a causal path within a single moment and the immutable record of historical events that defines the flow of time. We are compelled to deduce a set of categories that encode the relational structure of the universe as it builds itself and effectively distinguish between the ephemeral possibility of connection and the permanent reality of causation.

Standard approaches to graph dynamics often fail because they lack the structural rigidity to prevent the corruption of the past by the operations of the present. A mathematical model based on unstructured graph updates risks describing a chaotic flux where history remains mutable and subject to reinterpretation by future events and effectively destroys the concept of a coherent timeline by allowing the present to overwrite the past. Without a strict formalism to enforce the monotonicity of causal relations the theory would permit retrograde modifications where the future rewrites the antecedents and violates the basic requirements of causality upon which physical law depends. Furthermore a dynamical system lacking defined morphism classes cannot track the conservation of information or ensure that the evolution remains unitary across the transition from one state to the next and leaves us with a model where energy and information can leak out of existence without accounting.

We resolve this foundational crisis by formalizing two complementary categories known as the internal causal category $\mathbf{Caus}_t$ and the global historical category $\mathbf{Hist}$. By defining morphisms as directed paths within a snapshot and history-respecting embeddings across time we create a grammar where every new state contains the past as a permanent subgraph. This structure embeds the arrow of time into the very definition of the category and ensures that the universe evolves as a cumulative process where new states are strict supersets of the old and locks the past irrevocably in place.

---

### 4.1.1 Definition: Internal Causal Category {#4.1.1}

:::tip[**Structure of Vertices via Directed Path Morphisms within a Single Snapshot**]
:::

The **Internal Causal Category**, denoted $\mathbf{Caus}_t$, is defined as the mathematical structure encapsulating the instantaneous causal relationships within a graph snapshot at Logical Time $t$. The category comprises the following components:
1.  **Objects:** The set of objects $\text{Ob}(\mathbf{Caus}_t)$ is strictly identical to the vertex set $V$ of the causal graph $G_t$.
2.  **Morphisms:** For any ordered pair of objects $(u, v)$, the set of morphisms $\text{Hom}(u, v)$ consists of all **Directed Path** <Ref id="1.2.3" label="§1.2.3" /> originating at $u$ and terminating at $v$. This set includes the **Trivial Path** of length $\ell=0$.
3.  **Composition:** The composition operation $\circ: \text{Hom}(v, w) \times \text{Hom}(u, v) \to \text{Hom}(u, w)$ is defined as the concatenation of path sequences. For morphisms $p = (u, \dots, v)$ and $q = (v, \dots, w)$, the composition $q \circ p$ yields the sequence $(u, \dots, v, \dots, w)$.
4.  **Identity:** For each object $u$, the identity morphism $\text{id}_u$ is defined as the Trivial Path containing the single vertex sequence $(u)$.

**Lean 4 (`QBD.Ch04.Defs`):**

```lean
/-- §4.1.1. Snapshot morphisms are typed directed edge lists. -/
abbrev CausHom {V : Type u} (G : RelTimestampedGraph V) (a b : V) :=
  {p : List (Edge V) // DirectedEdgePath G.edges a b p}

def causId {V : Type u} (G : RelTimestampedGraph V) (a : V) : CausHom G a a := ⟨[], rfl⟩

def causComp {V : Type u} {G : RelTimestampedGraph V} {a b c : V}
    (p : CausHom G a b) (q : CausHom G b c) : CausHom G a c :=
  ⟨p.val ++ q.val, p.property.append q.property⟩
```

### 4.1.1.1 Diagram: Path Composition {#4.1.1.1}

:::note[**Illustrative Example of Path Concatenation via Morphism Composition**]
:::

```text
CATEGORY Caus_t: PATH COMPOSITION
--------------------------------
    Object u        Object v        Object w
      (•)             (•)             (•)
       |               |               ^
       |  Morphism p   |  Morphism q   |
       +-------------->+-------------->+

       Composite Morphism (q ∘ p): u -> w
       Path: [u -> v -> w]
```

### 4.1.1.2 Commentary: Physical Interpretation of $\mathbf{Caus}_t$ {#4.1.1.2}

:::info[**Modeling of Instantaneous Causal Pathways as Potential Influence Channels**]
:::

To understand the internal structure of a single moment in time, we must first rigorize the concept of "reachability" within a discrete snapshot. The category $\mathbf{Caus}_t$ serves as the formal apparatus for this task, transforming the raw graph data into an algebraic structure governed by composition <Cite id="A.54" label="(Eilenberg & Mac Lane, 1945)" />. This formalization leverages the standard framework of path categories described by <Cite id="A.15" label="(Awodey, 2010)" /> and <Cite id="A.119" label="(Mac Lane, 1971)" />, allowing us to treat causal reachability as a composable morphism that obeys rigorous associative laws. Each object in this category corresponds to a vertex in the graph $G_t$, which physically represents a discrete event or a relational nexus within the vacuum fabric.

The morphisms of this category are the directed paths. A morphism $f: u \to v$ does not merely assert that $u$ and $v$ are connected, it represents a specific **causal lineage** or trajectory of influence. This includes the trivial path of length $\ell = 0$ (the identity morphism $\text{id}_u$), which physically encodes the persistence of an event's self-identity or its causal potential before interaction. The composition operation $g \circ f$ corresponds to the transitivity of causality, if $u$ influences $v$ via path $f$, and $v$ influences $w$ via path $g$, then $u$ necessarily exerts a mediated influence on $w$. This algebraic closure ensures that causal influence is not just a local phenomenon between neighbors, but a global property that propagates through the network.

Crucially, this category acts as the "kinematic phase space" for the universe at a frozen instant $t$. It maps the web of *potential* causality before the dynamical constraints of Axiom $3$ filter them into *effective* influence. For example, in the vacuum state derived in Chapter $3$, the tree-like structure implies that $\mathbf{Caus}_t$ is populated exclusively by unique morphisms between connected nodes, devoid of the loops or redundant parallel paths that would characterize a dense manifold. The transition from this sparse categorical skeleton to a rich geometry occurs when the rewrite rule inserts new morphisms (edges) that create cycles, fundamentally altering the algebraic structure of the category from a poset-like hierarchy to a complex relational web.

---

### 4.1.2 Definition: Historical Category {#4.1.2}

:::tip[**Structure as Cumulative Trajectories utilizing History-Preserving Embeddings**]
:::

Let the **Historical Category** $\mathbf{Hist}$ have objects given by cumulative creation-record sets $\mathcal E_t$ and morphisms given by their canonical inclusions. A record is $\omega=(u,v,b,h)$ with source, target, scheduler birth tick and causal height (**Creation Timestamp** <Ref id="1.4.4" label="§1.4.4" />). Write

$$
\mathcal E_{t+1}=\mathcal E_t\cup A^{\mathrm{occ}}_{t+1},\qquad
b(\omega)=\omega_3,\quad h(\omega)=\omega_4.
$$

The initial records have $b=h=0$. New records have birth tick $t+1$ and height assigned from the pre-tick snapshot. For any fixed pair and birth tick the scheduler creates at most one record. The active-occurrence map $\alpha_t:E_t\to\mathcal E_t$ identifies which past creation is currently active. The cumulative spatial support is the projection

$$
\overline E_t=\{(u,v):\exists b,h,\ (u,v,b,h)\in\mathcal E_t\},\qquad
\overline G_t=(V,\overline E_t).
$$

The unlabeled support $\overline G_t$ is the cumulative spatial shadow of the creation history. It is not itself the occurrence dependency poset, and it does not identify different births of the same pair. A first-birth label on $\overline E_t$, if used, is not the current active height. Deletion records and the full state trajectory are additional data when required; the creation record alone is not defined to reconstruct every intermediate state.

An inclusion $\iota_{t,s}:\mathcal E_t\hookrightarrow\mathcal E_s$, $t\le s$, has $\iota_{t,s}(\omega)=\omega$. Identities and composition are ordinary inclusion identities and composition, preserving all four coordinates exactly.

**Lean 4 (`QBD.Ch04.Defs`):**

```lean
/-- §4.1.2. Historical objects are predicates on immutable creation occurrences. -/
abbrev History (N : Nat) := CreationOccurrence N → Prop

def HistoricalInclusion {α : Type u} (A B : α → Prop) : Prop := ∀ e, A e → B e

def historyInclude {α : Type u} {A B : α → Prop} (h : HistoricalInclusion A B)
    (x : Subtype A) : Subtype B := ⟨x.val, h x.val x.property⟩

def historySupport {N : Nat} (A : History N) (e : Edge (Fin N)) : Prop :=
  ∃ w, A w ∧ w.edge = e
```

### 4.1.2.1 Diagram: Morphism Preservation {#4.1.2.1}

:::note[**Visual Representation of Structure as History Preservation Constraints in Graph Morphisms**]
:::

```text
HISTORICAL CATEGORY: CANONICAL INCLUSION MORPHISM
-------------------------------------------------
    Trajectory H_t                     Trajectory H_{t+1}
    ===================                ===================
    (v1) --[H=1]--> (v2)    Inclusion   (v1) --[H=1]--> (v2)  (Preserved)
      |                       map       |
      |                        ι        |
      v                       --->      v
    (u1) --[H=2]--> (u2)                (u1) --[H=2]--> (u2)  (Preserved)
                                          \
                                           --[H=3]--> (u3)    (New addition)

    Morphism Constraint: H_{t+1}(ι(e)) = H_t(e)  [Strict Timestamp Invariance]
    Active Routing Subgraph: G_t is pruned by deletions without altering H_t
```

### 4.1.2.2 Commentary: Physical Interpretation of $\mathbf{Hist}$ {#4.1.2.2}

:::info[**Accumulation of Irreversible History via Meta-Theoretical Trajectories**]
:::

While $\mathbf{Caus}_t$ describes the internal structure of the "Now", the category $\mathbf{Hist}$ describes the "Timeline." This is the global, meta-theoretical container for cosmic evolution. Crucially, the objects in this category are not the fluctuating, Markovian instantaneous states $G_t$ (which the Universal Constructor actively prunes to regulate spatial density), but the cumulative trajectories $\mathcal{E}_t$. The active spatial state $G_t$ acts as a dynamical routing subgraph embedded inside $\mathcal{E}_t$.

The morphisms in $\mathbf{Hist}$ are canonical inclusion maps. The structure of the **Historical Category** <Ref id="4.1.2" label="§4.1.2" /> is physically profound; it asserts that time evolution is strictly cumulative. A morphism $\mathcal{E}_t \hookrightarrow \mathcal{E}_{t+k}$ maps the history of the universe at time $t$ into the history at time $t+k$ in a manner that strictly preserves the past. It forbids the erasure of historical events (injectivity) and the scrambling of causal order (strict equality of $H$). If an edge existed at time $t$ with timestamp $H(e)$, its image exists in the trajectory $\mathcal{E}_{t+k}$ with the identical immutable timestamp $H_{t+k}(\iota(e)) = H_t(e)$. This constraint creates a "Block Universe" that is built dynamically layer by layer.

This formulation acts as a rigorous safeguard against retrocausality. Because every valid evolution must be a morphism in $\mathbf{Hist}$, it is mathematically impossible for the system to "rewrite" an antecedent timestamp or alter the connectivity of a prior epoch. The arrow of time is thus encoded structurally into the **Historical Category** <Ref id="4.1.2" label="§4.1.2" /> itself. The physical universe discards edges in the active spatial manifold $G_t$ to prevent the Small-World Catastrophe, but the mathematical trajectory $\mathcal{E}_t$ retains the permanent "scar" of every interaction, ensuring the causal pedigree of the cosmos remains invariant.

---

### 4.1.3 Theorem: Orthogonality of Kinematic and Historical State {#4.1.3}

:::info[**Preservation of Historical Causal Poset via Active Kinematic Edge Excision**]
:::

Let the active spatial state use the occurrence map $\alpha_t:E_t\to\mathcal E_t$ and let creation records accumulate by union (**Historical Category** <Ref id="4.1.2" label="§4.1.2" />). Then the historical record is preserved by active edge deletion, including every prior creation record and its birth tick and height, while the cumulative spatial support remains monotonically inclusive.

### 4.1.3.1 Commentary: Argument Outline {#4.1.3.1}

:::tip[**Structure of the Orthogonality of Kinematic and Historical State Argument via Trajectory Monotonicity, Timestamp Preservation, and Categorical Domain Decoupling**]
:::

The proof proceeds via direct construction, verifying that topological modifications executed on active state space decouple completely from cumulative trajectory space, supported by the following lemmas:

```text
• 4.1.3 Theorem Orthogonality of Kinematic and Historical State  [by construction]
│
├── 4.1.4 Lemma: Trajectory Monotonicity under Edge Excision
│   ├── 4.1.4.1 Proof: Trajectory Monotonicity under Edge Excision
│   ├── 4.1.4.2 Validation: Lean 4 Core
│   └── 4.1.4.3 Commentary: Scar of Deletion
│
├── 4.1.5 Lemma: Timestamp Preservation under Kinematic Excision
│   ├── 4.1.5.1 Proof: Timestamp Preservation under Kinematic Excision
│   ├── 4.1.5.2 Validation: Lean 4 Core
│   └── 4.1.5.3 Commentary: Monotonic Directionality of Time
│
├── 4.1.6 Lemma: Categorical Domain Decoupling
│   ├── 4.1.6.1 Proof: Categorical Domain Decoupling
│   ├── 4.1.6.2 Validation: Lean 4 Core
│   └── 4.1.6.3 Commentary: Categorical Ties to Prior Foundations
│
└── 4.1.7 Proof: Orthogonality of Kinematic and Historical State
    ├── 4.1.7.1 Example: Two Births of the Same Edge
    └── 4.1.7.2 Validation: Lean 4 Core
```

---

### 4.1.4 Lemma: Trajectory Monotonicity under Edge Excision {#4.1.4}

:::info[**Preservation of Excised Kinematic Edges via Cumulative Trajectories**]
:::

Let $\mathcal E_{t+1}=\mathcal E_t\cup A^{\mathrm{occ}}_{t+1}$ and let active deletions remove pairs only from $E_t$. Then the historical inclusion is well-defined: $\mathcal E_t\subseteq\mathcal E_{t+1}$ and $\overline E_t\subseteq\overline E_{t+1}$, and an excised active occurrence remains in the creation history (**Historical Category** <Ref id="4.1.2" label="§4.1.2" />).

### 4.1.4.1 Proof: Trajectory Monotonicity under Edge Excision {#4.1.4.1}

:::tip[**Verification of Trajectory Inclusion via Set-Theoretic Monotonicity**]
:::

**I. Monotonicity of the Occurrence Set**

Let $A^{\mathrm{occ}}_{t+1}$ be the occurrences created at tick $t+1$ (**Historical Category** <Ref id="4.1.2" label="§4.1.2" />) (**Trajectory Monotonicity under Edge Excision** <Ref id="4.1.4" label="§4.1.4" />). Each $\omega\in\mathcal E_t$ satisfies

$$
\omega\in\mathcal E_t
\;\Longrightarrow\;
\omega\in\mathcal E_t\cup A^{\mathrm{occ}}_{t+1}
=\mathcal E_{t+1}.
$$

This proves $\mathcal E_t\subseteq\mathcal E_{t+1}$.

**II. Projection to Spatial Support**

With $\pi(u,v,b,h)=(u,v)$, the historical spatial support is the image $\overline E_t=\pi(\mathcal E_t)$. The image of the union is

$$
\begin{aligned}
\overline E_{t+1}
&=\pi(\mathcal E_{t+1})
=\pi(\mathcal E_t\cup A^{\mathrm{occ}}_{t+1})\\
&=\pi(\mathcal E_t)\cup\pi(A^{\mathrm{occ}}_{t+1})
=\overline E_t\cup\pi(A^{\mathrm{occ}}_{t+1}).
\end{aligned}
$$

Therefore $\overline E_t\subseteq\overline E_{t+1}$.

**III. Membership after Active Excision**

Suppose $e\in E_t$ is excised at tick $t+1$. Its occurrence $\omega=\alpha_t(e)$ satisfies $\pi(\omega)=e$. When the edge is absent from the active output, the two membership statements are

$$
\begin{aligned}
e&\notin E_{t+1},\\
\alpha_t(e)&\in\mathcal E_t\subseteq\mathcal E_{t+1}
\quad\Longrightarrow\quad
e=\pi(\alpha_t(e))\in\overline E_{t+1}.
\end{aligned}
$$

If the edge is also assigned a new occurrence at a later tick $s>t$, then $A_s^{\mathrm{occ}}$ carries a distinct creation tick and $\mathcal E_s$ contains both records by repeated occurrence-set inclusion.

Q.E.D.

### 4.1.4.2 Type-Theoretic Validation via Lean 4 Core {#4.1.4.2}

:::note[**Lean 4 Encoding of Trajectory Monotonicity via Append-Only Substrate Evolution**]
:::

Type-theoretic certification of the cumulative history monotonicity along substrate evolution trajectories established in **Trajectory Monotonicity under Edge Excision** <Ref id="4.1.4" label="§4.1.4" /> proceeds via the following verification strategy:

1.  **Model:** Append-only occurrence ledgers, concrete substrate evolution steps, and multi-step substrate trajectories represent cumulative historical growth.
2.  **Certified Claims:** The module certifies monotonic history inclusion across single steps, edge additions, edge deletions, multi-step traces, and concrete evolving substrate ledgers and trajectories in **Trajectory Monotonicity under Edge Excision** <Ref id="4.1.4.1" label="§4.1.4.1" />.
3.  **Scope Boundary:** Monotonicity holds directly along concrete substrate evolution trajectories. Stochastic transition weights over competing trajectories remain outside this kinematic Core certificate.

```lean
module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem cumulative_history_step_monotonicity {V : Type}
    (H_seq A_seq : Nat → (Edge V → Prop))
    (t : Nat)
    (h_step : ∀ t e, H_seq (t + 1) e ↔ H_seq t e ∨ A_seq t e) :
    HistoricalInclusion (H_seq t) (H_seq (t + 1)) := by
  intro e he
  rw [h_step t e]
  exact Or.inl he

theorem cumulative_history_add_monotonicity {V : Type}
    (H_seq A_seq : Nat → (Edge V → Prop))
    (h_step : ∀ t e, H_seq (t + 1) e ↔ H_seq t e ∨ A_seq t e)
    (t1 : Nat) (k : Nat) :
    HistoricalInclusion (H_seq t1) (H_seq (t1 + k)) := by
  intro e he
  induction k with
  | zero => exact he
  | succ n ih =>
    have h_one_step := cumulative_history_step_monotonicity H_seq A_seq (t1 + n) h_step
    exact h_one_step e ih

theorem cumulative_history_transitive_monotonicity {V : Type}
    (H_seq A_seq : Nat → (Edge V → Prop))
    (h_step : ∀ t e, H_seq (t + 1) e ↔ H_seq t e ∨ A_seq t e)
    (t1 t2 : Nat) (h_le : t1 ≤ t2) :
    HistoricalInclusion (H_seq t1) (H_seq t2) := by
  rcases Nat.le.dest h_le with ⟨k, rfl⟩
  exact cumulative_history_add_monotonicity H_seq A_seq h_step t1 k

theorem append_includes {N : Nat} (A New : History N) :
    HistoricalInclusion A (fun x => A x ∨ New x) := fun _ => Or.inl

theorem support_inclusion {N : Nat} {A B : History N} (h : HistoricalInclusion A B) :
    HistoricalInclusion (historySupport A) (historySupport B) :=
  fun _ ⟨w, hw, endpoint⟩ => ⟨w, h w hw, endpoint⟩

theorem evolveSubstrate_ledger_monotone {N : Nat} (G : CausalGraphSubstrate N)
    (A D : Edge (Fin N) → Prop) :
    HistoricalInclusion (· ∈ G.ledger) (· ∈ (evolveSubstrate G A D).ledger) := by
  intro w hw
  exact List.mem_append.mpr (Or.inl hw)

theorem evolveSubstrate_trajectory_monotone {N : Nat}
    (traj : Nat → CausalGraphSubstrate N) (A D : Nat → Edge (Fin N) → Prop)
    (step : ∀ t, traj (t + 1) = evolveSubstrate (traj t) (A t) (D t))
    {t₁ t₂ : Nat} (ordered : t₁ ≤ t₂) :
    HistoricalInclusion (· ∈ (traj t₁).ledger) (· ∈ (traj t₂).ledger) := by
  intro w hw
  induction ordered with
  | refl => exact hw
  | step h ih =>
    rw [step]
    exact evolveSubstrate_ledger_monotone _ _ _ w ih

end QBD.Ch04

#print axioms QBD.Ch04.cumulative_history_transitive_monotonicity
#print axioms QBD.Ch04.append_includes
#print axioms QBD.Ch04.support_inclusion
#print axioms QBD.Ch04.evolveSubstrate_ledger_monotone
#print axioms QBD.Ch04.evolveSubstrate_trajectory_monotone
```

**Verification Summary:**

The machine-checked proofs establish monotonic inclusion of cumulative history across single edits, multi-step traces, and concrete evolving substrate ledgers and trajectories. Stochastic trajectory weighting remains outside this kinematic Core module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the monotonicity claims of **Trajectory Monotonicity under Edge Excision** <Ref id="4.1.4" label="§4.1.4" />.

### 4.1.4.3 Commentary: Scar of Deletion {#4.1.4.3}

:::info[**Ontological Decoupling of Causal History from Kinematic Geometry in Quantum Braid Dynamics**]
:::

The conceptual boundary between the active spatial manifold and the historical category resolves the apparent paradox of a universe that must simultaneously remember its past to preserve causality and prune its edges to regulate geometric density. If the rules of physics forced the active runtime state to physically carry every spatial edge it ever created, the vacuum would rapidly collapse into a maximally connected singularity.

By defining $\mathbf{Hist}$ over the cumulative trajectory $\mathcal{E}_t$ rather than the instantaneous state $G_t$, we allow the active spatial manifold to "breathe": edges can be added to build structure and deleted to relieve stress. The "scar" of a deleted edge is not a bloated data structure that the universe drags along in its active memory; it is a permanent, indelible feature of the mathematical trajectory $\mathcal{E}_t$. In physical terms, if particle A interacted with particle B, that interaction is permanently etched into the global block universe, even if the spatial distance between them subsequently expands and the direct geometric link in the "Now" is severed.

---

### 4.1.5 Lemma: Timestamp Preservation under Kinematic Excision {#4.1.5}

:::info[**Invariance of Historical Edge Timestamps via Canonical Inclusion**]
:::

Let $\iota_{t,s}:\mathcal E_t\hookrightarrow\mathcal E_s$ be a canonical historical inclusion (**Historical Category** <Ref id="4.1.2" label="§4.1.2" />). Then $b(\iota_{t,s}(\omega))=b(\omega)$ and $h(\iota_{t,s}(\omega))=h(\omega)$ for every $\omega\in\mathcal E_t$.

### 4.1.5.1 Proof: Timestamp Preservation under Kinematic Excision {#4.1.5.1}

:::tip[**Verification of Timestamp Monotonicity via Embedding Transitions**]
:::

**I. Coordinate Form of the Inclusion**

The proof uses the specified objects and conventions (**Historical Category** <Ref id="4.1.2" label="§4.1.2" />).

Let $\omega=(u,v,b,h)\in\mathcal E_t$. The canonical inclusion changes its containing set, not its value:

$$
\iota_{t,s}(u,v,b,h)=(u,v,b,h).
$$

**II. Birth and Height Projections**

Applying the third and fourth projections separately gives

$$
\begin{aligned}
b(\iota_{t,s}(\omega))&=b(u,v,b,h)=b=b(\omega),\\
h(\iota_{t,s}(\omega))&=h(u,v,b,h)=h=h(\omega).
\end{aligned}
$$

**III. Distinct Re-Creations**

For records $(u,v,b_1,h_1)$ and $(u,v,b_2,h_2)$ with $b_1\ne b_2$, equality of records would imply equality of their third projections, contradicting $b_1\ne b_2$. Thus the two births remain distinct even when $h_1=h_2$. Each record retains its own projections (**Timestamp Preservation under Kinematic Excision** <Ref id="4.1.5" label="§4.1.5" />).

Q.E.D.

### 4.1.5.2 Type-Theoretic Validation via Lean 4 Core {#4.1.5.2}

:::note[**Lean 4 Encoding of Timestamp Preservation via Immutable Occurrence Records**]
:::

Type-theoretic certification of the coordinate immutability and ledger retention established in **Timestamp Preservation under Kinematic Excision** <Ref id="4.1.5" label="§4.1.5" /> proceeds via the following verification strategy:

1.  **Model:** Immutable creation-occurrence records carrying birth ticks and causal heights, edge-deletion tasks, and substrate evolution operators represent historical coordinate preservation.
2.  **Certified Claims:** The module certifies preservation of historical birth and height coordinates, distinctness of occurrences born at different ticks, height-bound propagation, and ledger retention under both single excision and full substrate evolution in **Timestamp Preservation under Kinematic Excision** <Ref id="4.1.5.1" label="§4.1.5.1" />.
3.  **Scope Boundary:** Preservation applies to retained historical records in the creation ledger. Active-snapshot height fields are reset to zero upon edge deletion without erasing the historical record.

```lean
module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem historical_coordinates_preserved {N : Nat} {A B : History N}
    (h : HistoricalInclusion A B) (w : Subtype A) :
    (historyInclude h w).val.edge = w.val.edge ∧
    (historyInclude h w).val.birth = w.val.birth ∧
    (historyInclude h w).val.height = w.val.height := ⟨rfl, rfl, rfl⟩

theorem different_birth_distinct {N : Nat} (w z : CreationOccurrence N)
    (distinct : w.birth ≠ z.birth) : w ≠ z := fun eq => distinct (congrArg CreationOccurrence.birth eq)

theorem next_height_bound (parentMax tick : Nat) (h : parentMax ≤ tick) :
    parentMax + 1 ≤ tick + 1 := Nat.succ_le_succ h

theorem excision_retains_occurrence {N : Nat} {A New : History N} {w : CreationOccurrence N}
    (old : A w) : (fun x => A x ∨ New x) w := Or.inl old

theorem evolution_retains_ledger {N : Nat} (G : CausalGraphSubstrate N)
    (A D : Edge (Fin N) → Prop) (w : CreationOccurrence N) (old : w ∈ G.ledger) :
    w ∈ (evolveSubstrate G A D).ledger := by
  unfold evolveSubstrate
  exact List.mem_append_left _ old

end QBD.Ch04

#print axioms QBD.Ch04.historical_coordinates_preserved
#print axioms QBD.Ch04.different_birth_distinct
#print axioms QBD.Ch04.next_height_bound
#print axioms QBD.Ch04.excision_retains_occurrence
#print axioms QBD.Ch04.evolution_retains_ledger
```

**Verification Summary:**

The machine-checked proofs confirm that birth ticks and causal heights of recorded creation occurrences remain immutable under kinematic excision and full substrate evolution, and that distinct birth ticks separate recreated occurrences. Active-snapshot deletion zeroes only the live edge field. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the preservation claims of **Timestamp Preservation under Kinematic Excision** <Ref id="4.1.5" label="§4.1.5" />.

### 4.1.5.3 Commentary: Monotonic Directionality of Time {#4.1.5.3}

:::info[**Structural Prevention of Retrocausal Modifications**]
:::

The preservation of timestamp monotonicity under canonical inclusion guarantees that physical history cannot be overwritten, compressed, or run in reverse. While the active kinematic graph $G_t$ exhibits non-monotonic cardinality fluctuations by expanding through topological edge creation and contracting through edge deletion, the categorical container $\mathbf{Hist}$ accumulates timestamps monotonically. This mathematical decoupling prevents retroactive distortions of prior causal records, establishing an invariant temporal orientation across the evolving relational network.

This structural separation provides the concrete physical foundation for the arrow of time in quantum graph dynamics. An observer embedded inside the graph perceives the dissolution of an edge as a local alteration in spatial connectivity, but cannot erase the physical event of prior interaction. Because every valid trajectory update constitutes a morphism in $\mathbf{Hist}$, the architecture strictly forbids retrocausal loops: once an interaction acquires an invariant logical timestamp $t$, no operator can assign that interaction an antecedent timestamp $t' < t$.

---

### 4.1.6 Lemma: Categorical Domain Decoupling {#4.1.6}

:::info[**Orthogonality of Causal Reachability via Poset Invariance**]
:::

Let active-path morphisms use $G_t$, cumulative support use $\overline G_t$, and occurrence chronology use the dependency closure $D^+$ (**Monotonicity of History** <Ref id="1.4.5" label="§1.4.5" />). Then the historical dependency relation is unchanged by active deletion: active paths can disappear while creation records and their previously recorded dependencies remain.

### 4.1.6.1 Proof: Categorical Domain Decoupling {#4.1.6.1}

:::tip[**Verification of Categorical Domain Decoupling via Slicing**]
:::

**I. Active Path Membership**

For a deletion-only change $E'=E\setminus F$, any path using an edge of $F$ is absent from the new active path set. Every path using only $E'$ was already a path in $E$, giving

$$
\mathcal P_{E'}(u,v)\subseteq\mathcal P_E(u,v).
$$

**II. Retained Historical Objects**

The same operation does not remove elements of $\mathcal E_t$ (**Trajectory Monotonicity under Edge Excision** <Ref id="4.1.4" label="§4.1.4" />). The coordinate values of each retained record remain equal (**Timestamp Preservation under Kinematic Excision** <Ref id="4.1.5" label="§4.1.5" />). The recorded predecessor relation $D$ is fixed at creation, so excision from the active graph changes no historical pair $(\omega,\eta)\in D$.

**III. Closure Invariance Under Deletion Alone**

A witness for $\omega D^+\eta$ consists of retained records and recorded dependency pairs. Neither is removed. Conversely, deletion alone introduces no new records or dependency pairs. Thus the set of such witnesses is unchanged, and the occurrence order is unchanged. This is the claimed domain decoupling (**Categorical Domain Decoupling** <Ref id="4.1.6" label="§4.1.6" />).

Q.E.D.

### 4.1.6.2 Type-Theoretic Validation via Lean 4 Core {#4.1.6.2}

:::note[**Lean 4 Encoding of Categorical Domain Decoupling via Evolving Substrate Validity**]
:::

Type-theoretic certification of the active-state validity preservation and deleted-edge historical retention under substrate evolution established in **Categorical Domain Decoupling** <Ref id="4.1.6" label="§4.1.6" /> proceeds via the following verification strategy:

1.  **Model:** Evolving causal-graph substrates pairing active directed adjacency with append-only historical ledgers represent the separation between present topology and cumulative causal memory.
2.  **Certified Claims:** The module certifies that substrate evolution preserves active-state validity, maintains inclusion of every active edge inside the historical ledger, and retains deleted edges in the cumulative history without restoring them to the active graph in **Categorical Domain Decoupling** <Ref id="4.1.6.1" label="§4.1.6.1" />.
3.  **Scope Boundary:** Domain decoupling is certified directly on concrete evolving causal-graph substrates. Probabilistic selection of deletion sites remains outside this kinematic Core certificate.

```lean
module

public import QBD.Ch04.L4_1_4_TrajectoryMonotonicity
public import QBD.Ch03.L3_2_14_ExtensiveLeafBoundary
public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem spatial_subgraph_of_cumulative_history {V : Type}
    (E_seq H_seq A_seq D_seq : Nat → (Edge V → Prop))
    (h_init : ∀ e, H_seq 0 e ↔ E_seq 0 e)
    (h_hist : ∀ t e, H_seq (t + 1) e ↔ H_seq t e ∨ A_seq t e)
    (h_dyn : ∀ t e, E_seq (t + 1) e ↔ (E_seq t e ∨ A_seq t e) ∧ ¬ D_seq t e) :
    ∀ t e, E_seq t e → H_seq t e := by
  intro t
  induction t with
  | zero =>
    intro e he
    exact (h_init e).mpr he
  | succ n ih =>
    intro e he
    rw [h_dyn n e] at he
    rw [h_hist n e]
    cases he.1 with
    | inl he_prev => exact Or.inl (ih e he_prev)
    | inr he_add => exact Or.inr he_add

theorem deletion_preserves_cumulative_history {V : Type}
    (E_seq H_seq A_seq D_seq : Nat → (Edge V → Prop))
    (h_init : ∀ e, H_seq 0 e ↔ E_seq 0 e)
    (h_hist : ∀ t e, H_seq (t + 1) e ↔ H_seq t e ∨ A_seq t e)
    (h_dyn : ∀ t e, E_seq (t + 1) e ↔ (E_seq t e ∨ A_seq t e) ∧ ¬ D_seq t e)
    (t : Nat) (e : Edge V)
    (he_active : E_seq t e)
    (he_deleted : D_seq t e) :
    ¬ E_seq (t + 1) e ∧ H_seq (t + 1) e := by
  constructor
  · rw [h_dyn t e]
    intro ⟨_, h_not_D⟩
    exact h_not_D he_deleted
  · rw [h_hist t e]
    have h_in_H := spatial_subgraph_of_cumulative_history E_seq H_seq A_seq D_seq h_init h_hist h_dyn t e he_active
    exact Or.inl h_in_H

theorem lift_active_to_history {N : Nat} (G : CausalGraphSubstrate N) (valid : G.Valid)
    (e : CausalRelation G) : historySupport (fun w => w ∈ G.ledger) e.val :=
  ⟨G.activeOccurrence e, valid.2.2.1 e, rfl⟩

private theorem evolved_edge_present {N : Nat} (G : CausalGraphSubstrate N)
    (A D : Edge (Fin N) → Prop) (e : Edge (Fin N)) :
    (evolveSubstrate G A D).snapshot.edges e ↔
      evolutionEdges G.snapshot.edges (retainedAdditions A) D e := by
  classical
  let P := evolutionEdges G.snapshot.edges (retainedAdditions A) D e
  change @decide P (Classical.propDecidable P) = true ↔ P
  exact ⟨@of_decide_eq_true P (Classical.propDecidable P),
    @decide_eq_true P (Classical.propDecidable P)⟩

theorem evolveSubstrate_preserves_valid {N : Nat} (G : CausalGraphSubstrate N)
    (A D : Edge (Fin N) → Prop) (valid : G.Valid)
    (addLegal : IsLegalAdditionSet G.snapshot.edges A)
    (delLegal : IsLegalDeletionSet G.snapshot.edges D)
    (loopFree : ∀ u, ¬ A (u, u))
    (noReverse : ∀ u v, A (u, v) → ¬ G.snapshot.edges (v, u)) :
    (evolveSubstrate G A D).Valid := by
  classical
  let births := fun u v => CreationOccurrence.mk (u, v) (G.tick + 1)
    (newCreationHeight G.snapshot u)
  let group := fun u => (List.finRange N).filterMap fun v =>
    if retainedAdditions A (u, v) then some (births u v) else none
  let new := (List.finRange N).flatMap group
  let key := fun w : CreationOccurrence N => (w.edge, w.birth)
  have memGroup {u : Fin N} {w : CreationOccurrence N} (h : w ∈ group u) :
      ∃ v, w = births u v := by
    obtain ⟨v, _, hv⟩ := List.mem_filterMap.mp h
    split at hv
    · exact ⟨v, (Option.some.inj hv).symm⟩
    · contradiction
  have freshBirth {w : CreationOccurrence N} (h : w ∈ new) : w.birth = G.tick + 1 := by
    obtain ⟨u, _, hu⟩ := List.mem_flatMap.mp h
    obtain ⟨v, rfl⟩ := memGroup hu
    rfl
  have distinct : (new.map key).Nodup := by
    change (((List.finRange N).flatMap group).map key).Nodup
    rw [List.map_flatMap]
    apply VacuumTopology.nodup_grouped _ (fun x => x.1.1) (List.nodup_finRange N)
    · intro u
      simp only [group, List.map_filterMap]
      unfold List.Nodup
      rw [List.pairwise_filterMap]
      apply (List.nodup_finRange N).imp
      intro v v' different b hb b' hb' eq
      split at hb <;> split at hb' <;> simp_all [births, key]
      exact different (congrArg (fun k => k.1.2) (hb.trans hb'.symm))
    · intro u k hk
      obtain ⟨w, hw, rfl⟩ := List.mem_map.mp hk
      obtain ⟨v, rfl⟩ := memGroup hw
      rfl
  have freshPresent (e : Edge (Fin N)) (h : retainedAdditions A e) :
      (evolveSubstrate G A D).snapshot.edges e :=
    (evolved_edge_present G A D e).mpr
      ⟨Or.inr h, fun deleted => addLegal e h.1 (delLegal e deleted)⟩
  have present := evolved_edge_present G A D
  refine ⟨⟨?_, ?_⟩, ?_, ?_, ?_, ?_, ?_⟩
  · intro u
    apply Bool.eq_false_iff.mpr
    intro h
    rcases ((present _).mp h).1 with old | newEdge
    · exact Bool.eq_false_iff.mp (valid.1.1 u) old
    · exact loopFree u newEdge.1
  · intro u v h
    apply Bool.eq_false_iff.mpr
    intro opposite
    rcases ((present _).mp h).1 with old | newEdge <;>
      rcases ((present _).mp opposite).1 with old' | newEdge'
    · exact Bool.eq_false_iff.mp (valid.1.2 u v old) old'
    · exact noReverse v u newEdge'.1 old
    · exact noReverse u v newEdge.1 old'
    · exact newEdge.2 newEdge'.1
  · intro e absent
    have notPresent := Bool.eq_false_iff.mp absent
    have noBirth : ¬ retainedAdditions A e := fun h => notPresent (freshPresent e h)
    have noOld : ¬ (G.snapshot.edges e ∧ ¬ D e) :=
      fun h => notPresent ((present e).mpr ⟨Or.inl h.1, h.2⟩)
    change (evolutionOperator G.snapshot A D).H e = 0
    simp [evolutionOperator, noBirth, noOld]
  · rintro ⟨⟨u, v⟩, active⟩
    have state := (present (u, v)).mp active
    by_cases born : retainedAdditions A (u, v)
    · have occurs : births u v ∈ new := by
        apply List.mem_flatMap.mpr
        refine ⟨u, List.mem_finRange u, List.mem_filterMap.mpr ⟨v, List.mem_finRange v, ?_⟩⟩
        exact ite_eq_left born
      change (⟨(u, v), _, _⟩ : CreationOccurrence N) ∈ G.ledger ++ new
      simpa only [creationTimestamp, evolveSubstrate, evolutionOperator, ite_eq_left born, births] using
        (List.mem_append.mpr (Or.inr occurs) : births u v ∈ G.ledger ++ new)
    · have old := state.1.resolve_right born
      have preserved : G.snapshot.edges (u, v) ∧ ¬ D (u, v) := ⟨old, state.2⟩
      change (⟨(u, v), _, _⟩ : CreationOccurrence N) ∈ G.ledger ++ new
      simpa only [CausalGraphSubstrate.activeOccurrence, creationTimestamp, evolveSubstrate,
        evolutionOperator, ite_eq_right born, ite_eq_left preserved] using
        (List.mem_append.mpr (Or.inl (valid.2.2.1 ⟨(u, v), old⟩)) :
          G.activeOccurrence ⟨(u, v), old⟩ ∈ G.ledger ++ new)
  · change ((G.ledger ++ new).map key).Nodup
    rw [List.map_append, List.nodup_append]
    refine ⟨valid.2.2.2.1, distinct, ?_⟩
    intro k hk k' hk' eq
    obtain ⟨w, hw, rfl⟩ := List.mem_map.mp hk
    obtain ⟨w', hw', rfl⟩ := List.mem_map.mp hk'
    have old := valid.2.2.2.2.1 w hw
    have fresh := freshBirth hw'
    have same := congrArg Prod.snd eq
    change w.birth = w'.birth at same
    rw [same, fresh] at old
    exact Nat.not_succ_le_self _ old
  · intro w hw
    change w ∈ G.ledger ++ new at hw
    change w.birth ≤ G.tick + 1
    rcases List.mem_append.mp hw with old | fresh
    · exact Nat.le_succ_of_le (valid.2.2.2.2.1 w old)
    · exact Nat.le_of_eq (freshBirth fresh)
  · intro w hw atZero
    change w ∈ G.ledger ++ new at hw
    rcases List.mem_append.mp hw with old | fresh
    · exact valid.2.2.2.2.2 w old atZero
    · rw [freshBirth fresh] at atZero
      exact False.elim (Nat.succ_ne_zero _ atZero)

theorem evolveSubstrate_active_in_history {N : Nat} (G : CausalGraphSubstrate N)
    (A D : Edge (Fin N) → Prop) (valid : (evolveSubstrate G A D).Valid)
    (e : Edge (Fin N)) (active : (evolveSubstrate G A D).snapshot.edges e) :
    historySupport (· ∈ (evolveSubstrate G A D).ledger) e :=
  lift_active_to_history _ valid ⟨e, active⟩

theorem evolveSubstrate_deletion_retains_history {N : Nat} (G : CausalGraphSubstrate N)
    (A D : Edge (Fin N) → Prop) (valid : G.Valid)
    (e : Edge (Fin N)) (active : G.snapshot.edges e) (deleted : D e) :
    ¬ (evolveSubstrate G A D).snapshot.edges e ∧
      G.activeOccurrence ⟨e, active⟩ ∈ (evolveSubstrate G A D).ledger :=
  ⟨fun h => ((evolved_edge_present G A D e).mp h).2 deleted,
    evolveSubstrate_ledger_monotone G A D _ (valid.2.2.1 ⟨e, active⟩)⟩

end QBD.Ch04

#print axioms QBD.Ch04.deletion_preserves_cumulative_history
#print axioms QBD.Ch04.lift_active_to_history
#print axioms QBD.Ch04.evolveSubstrate_preserves_valid
#print axioms QBD.Ch04.evolveSubstrate_active_in_history
#print axioms QBD.Ch04.evolveSubstrate_deletion_retains_history
```

**Verification Summary:**

The machine-checked proofs confirm that concrete substrate evolution preserves active-state validity, keeps active edges embedded within cumulative history, and retains deleted-edge records after active removal. Dynamical transition probabilities remain outside this kinematic module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the decoupling claims of **Categorical Domain Decoupling** <Ref id="4.1.6" label="§4.1.6" />.

### 4.1.6.3 Commentary: Categorical Ties to Prior Foundations {#4.1.6.3}

:::info[**Integration of Ontological and Axiomatic Constraints via Categorical Syntax**]
:::

These two categories, $\mathbf{Caus}_t$ and $\mathbf{Hist}$, function as the syntactic glue that binds the ontological substrate of Chapter 1 to the architectural realizations of Chapter 3. They operationalize the abstract constraints of the theory into calculable algebraic structures, bridging discrete topological events with global temporal evolution across the network.

Consider the **Regular Bethe Fragment** derived as the initial vacuum state $G_0$. In the language of $\mathbf{Caus}_t$, this object is a category where the morphism sets $\text{Hom}(u, v)$ contain at most one element (due to tree sparsity), and there are no morphisms $f: u \to u$ other than identity (due to acyclicity). This algebraic simplicity is precisely what defines the "cold" vacuum. The **Ignition** event (tunneling) described in Section $3.4$ can now be defined as a functorial transition that introduces the first non-trivial morphisms (cycles) into $\mathbf{Caus}_t$, breaking the algebraic rigidity of the tree.

Furthermore, the axioms of Chapter 2 act as filters on these categories. **Axiom 1** (Causal Primitive) ensures that the atomic morphisms in $\mathbf{Caus}_t$ are directed. **Axiom 3** (Acyclic Effective Causality) ensures that the composition of these morphisms never yields an identity morphism other than the trivial one (i.e., no $f \circ g = \text{id}$ for non-trivial $f, g$), thereby preventing closed causal loops. In $\mathbf{Hist}$, the preservation of timestamps enforces the monotonicity required by the thermodynamic arguments of Chapter 5. Thus, these categorical definitions are not merely descriptive, they are the enforcement mechanisms that prevent the dynamical engine from producing physical nonsense. They provide the "rails" upon which the Universal Constructor must run, ensuring that however violent the geometric phase transition becomes, the logical consistency of the universe remains inviolate.

---

### 4.1.7 Proof: Orthogonality of Kinematic and Historical State {#4.1.7}

:::tip[**Synthesis of Monotonicity via Timestamp Invariance and Domain Decoupling**]
:::

**I. Record and Support Monotonicity**

Record union gives $\mathcal E_t\subseteq\mathcal E_{t+1}$, and projection gives $\overline E_t\subseteq\overline E_{t+1}$ (**Trajectory Monotonicity under Edge Excision** <Ref id="4.1.4" label="§4.1.4" />). A deleted active pair still has a retained creation occurrence.

**II. Preserved Labels**

For every retained record, canonical inclusion is the identity on its four coordinates. Hence

$$
b(\iota(\omega))=b(\omega),\qquad h(\iota(\omega))=h(\omega)
$$

(**Timestamp Preservation under Kinematic Excision** <Ref id="4.1.5" label="§4.1.5" />).

**III. Separate Path Domains**

Active deletion can remove spatial paths while leaving both the historical records and their recorded dependencies intact (**Categorical Domain Decoupling** <Ref id="4.1.6" label="§4.1.6" />). These are exactly the record-preservation and support-inclusion conclusions (**Orthogonality of Kinematic and Historical State** <Ref id="4.1.3" label="§4.1.3" />).

Q.E.D.

### 4.1.7.1 Example: Two Births of the Same Edge {#4.1.7.1}

:::tip[**A Restored Triangle with Four Creation Records**]
:::

**I. Three Initial Records**

Take an isolated directed triangle $a\to b\to c\to a$ at tick zero. Each record lists the source, target, birth tick and height in that order. The active map assigns each edge its unique initial record (**Historical Category** <Ref id="4.1.2" label="§4.1.2" />).

$$
\mathcal E_0=\{(a,b,0,0),(b,c,0,0),(c,a,0,0)\}.
$$

**II. Excision of the Closing Edge**

Suppose the first tick deletes $c\to a$. The active map loses its entry for that pair. No new edge enters the graph, so the historical inclusion fixes all three records (**Orthogonality of Kinematic and Historical State** <Ref id="4.1.3" label="§4.1.3" />).

$$
E_1=\{(a,b),(b,c)\},\qquad
\mathcal E_1=\mathcal E_0,\qquad
\overline E_1=E_0.
$$

**III. Restoration at Tick Two**

The remaining path admits the closing edge again. Its source $c$ has a single incoming edge of height zero, so the new height is $1+0=1$. Restoration gives

$$
E_2=E_0,\qquad
\alpha_2(c,a)=(c,a,2,1),\qquad
\mathcal E_2=\mathcal E_0\cup\{(c,a,2,1)\}.
$$

The spatial support contains three pairs throughout. Counting records instead gives four at tick two. Using the first birth to read the active height assigns zero to the restored edge and loses precisely the distinction between its two occurrences.

### 4.1.7.2 Type-Theoretic Validation via Lean 4 Core {#4.1.7.2}

:::note[**Lean 4 Encoding of Orthogonality of State via Evolving Substrate Assembly**]
:::

Type-theoretic certification of the state-orthogonality synthesis proved directly on evolving causal-graph substrates in **Orthogonality of Kinematic and Historical State** <Ref id="4.1.3" label="§4.1.3" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports the certified Chapter 4 trajectory-monotonicity, non-isomorphic-growth, and domain-decoupling modules and instantiates state orthogonality directly on evolving substrates.
2.  **Certified Claims:** The module certifies monotonic ledger growth, strict separation between present active topology and immutable historical records, and direct state orthogonality on evolving substrate trajectories in **Orthogonality of Kinematic and Historical State** <Ref id="4.1.7" label="§4.1.7" />.
3.  **Scope Boundary:** Orthogonality is certified directly for concrete evolving causal-graph substrates. Continuous Hilbert-space inner products remain outside this discrete state-space Core assembly.

```lean
module

public import QBD.Ch04.L4_1_4_TrajectoryMonotonicity
public import QBD.Ch04.L4_1_5_TimestampPreservation
public import QBD.Ch04.L4_1_6_CategoricalDomainDecoupling

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem orthogonality_of_state {N : Nat} (G : CausalGraphSubstrate N) (valid : G.Valid)
    (New : History N) :
    let A : History N := fun w => w ∈ G.ledger
    HistoricalInclusion A (fun w => A w ∨ New w) ∧
      (∀ e : CausalRelation G, historySupport A e.val) ∧
      (∀ w : Subtype A, (historyInclude (append_includes A New) w).val.height = w.val.height) :=
  ⟨append_includes _ _, lift_active_to_history G valid,
    fun w => (historical_coordinates_preserved (append_includes _ _) w).2.2⟩

theorem orthogonality_of_state_evolve {N : Nat} (G : CausalGraphSubstrate N)
    (A D : Edge (Fin N) → Prop) (valid : G.Valid)
    (addLegal : IsLegalAdditionSet G.snapshot.edges A)
    (delLegal : IsLegalDeletionSet G.snapshot.edges D)
    (loopFree : ∀ u, ¬ A (u, u))
    (noReverse : ∀ u v, A (u, v) → ¬ G.snapshot.edges (v, u)) :
    let next := evolveSubstrate G A D
    HistoricalInclusion (· ∈ G.ledger) (· ∈ next.ledger) ∧ next.Valid ∧
    (∀ e, next.snapshot.edges e → historySupport (· ∈ next.ledger) e) ∧
    (∀ e (active : G.snapshot.edges e), D e →
      ¬ next.snapshot.edges e ∧ G.activeOccurrence ⟨e, active⟩ ∈ next.ledger) := by
  have nextValid := evolveSubstrate_preserves_valid G A D valid addLegal delLegal loopFree noReverse
  exact ⟨evolveSubstrate_ledger_monotone G A D, nextValid,
    evolveSubstrate_active_in_history G A D nextValid,
    evolveSubstrate_deletion_retains_history G A D valid⟩

end QBD.Ch04

#print axioms QBD.Ch04.orthogonality_of_state
#print axioms QBD.Ch04.orthogonality_of_state_evolve
```

**Verification Summary:**

The machine-checked proofs assemble trajectory monotonicity, domain decoupling, and direct state orthogonality on evolving causal-graph substrates. Continuous quantum inner-product representations remain outside this discrete Core assembly. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying **Orthogonality of Kinematic and Historical State** <Ref id="4.1.7" label="§4.1.7" />.

---

### 4.1.Z Implications and Synthesis {#4.1.Z}

:::note[**Categorical Foundations**]
:::

The verification that the internal and historical structures function as categories shows that they satisfy the identity and associativity axioms through trivial paths and monotonic embeddings. This formalizes the **Internal Causal Category** <Ref id="4.1.1" label="§4.1.1" /> and historical trajectories, providing a syntactic foundation where the history of the universe manifests as a monotonically growing chain of states, expanding forward without the possibility of reversal or compression. The algebraic structure ensures that every new state extends the prior one, appending new edges and timestamps to the existing record in a manner that locks the past irrevocably in place.

This implies that the dynamical process itself is a directed sequence of morphisms within the historical category, preserving the **Orthogonality of Kinematic and Historical State** <Ref id="4.1.3" label="§4.1.3" />. Each arrow connects one state to the next while inheriting the full temporal constraints, preventing retrocausal loops or undefined transitions. However, extracting the internal causal influences requires a compatible slicing mechanism to restrict embeddings to local paths without introducing gaps.

The categorical syntax establishes a "block universe" that is built dynamically rather than existing eternally. By defining history as a cumulative sequence of embeddings, we ensure that the past is structurally conserved within the present, providing a robust mathematical basis for the arrow of time. This formalism prevents the "rewriting" of history, as valid morphisms must respect the established timestamp order, thereby encoding the irreversibility of physical events directly into the **Historical Category** <Ref id="4.1.2" label="§4.1.2" /> of the state space.

---

## 4.2 Validity of the Categorical Syntax {#4.2}

The definition of a categorical framework creates an immediate verification problem as we must prove that these abstract structures satisfy the axioms of identity and associativity required for mathematical consistency. We are forced to demonstrate that the syntax we have constructed is robust enough to support physical dynamics without introducing logical contradictions or ambiguities that would undermine the stability of the theory. This verification demands that we treat the categories not just as descriptive labels but as functional mathematical objects that must hold together under the weight of their own definitions to prevent the logical collapse of the model.

Assuming the validity of these categories without proof invites catastrophic logical errors where the composition of causal paths depends on the order of operations and creates a universe where the outcome of a physical process depends on the arbitrary segmentation of time. A syntax that fails the associativity test implies that the history of the universe is subjective and effectively destroys the objectivity of physical law by allowing different observers to disagree on the sequence of events. A category without valid identity morphisms implies a static universe is mathematically impossible and traps the theory in a paradox where existence requires constant or potentially unphysical change as the system would be mathematically incapable of remaining in a stable state. Such ambiguities would undermine the objectivity of the theory and render any subsequent derivation of thermodynamics or particle physics suspect as the ground beneath the theory would be shifting with every calculation.

We solve this verification problem by proving that the path concatenation operation in $\mathbf{Caus}_t$ and the embedding composition in $\mathbf{Hist}$ satisfy all categorical axioms. By demonstrating that "doing nothing" is a valid history and that the sequence of events is invariant under regrouping we ensure that the mathematical language of the theory is unambiguous. This validation provides the solid floor upon which the complex machinery of awareness and thermodynamics can be built and guarantees that the underlying logic of the universe is sound.

---

### 4.2.1 Theorem: Categorical Validity {#4.2.1}

:::info[**Formal Consistency of the Categorical Frameworks for Global via Internal Structures**]
:::

Consider the structures $\mathbf{Caus}_t$ and $\mathbf{Hist}$ representing the internal causal path structure and the global historical embedding structure, respectively. Then the following holds: both structures constitute valid mathematical categories satisfying the axioms of **Associativity** of composition and the existence of neutral **Identity** elements. Moreover, these frameworks provide the consistent syntactic domain for the dynamical operations of the Universal Constructor.

### 4.2.1.1 Commentary: Argument Outline {#4.2.1.1}

:::tip[**Structure of the Categorical Representation of Time Argument via Internal Verification, Historical Verification, and Causal Encoding**]
:::

The proof proceeds via Direct Construction, verifying the algebraic requirements that establish the internal and global category representations of temporal evolution.

```text
• 4.2.1 Theorem Categorical Validity  [by construction]
│
├── 4.2.2 Lemma: Causal Category Identity
│   ├── 4.2.2.1 Proof: Causal Category Identity
│   ├── 4.2.2.2 Validation: Lean 4 Core
│   └── 4.2.2.3 Commentary: Causal Neutrality
│
├── 4.2.3 Lemma: Causal Category Associativity
│   ├── 4.2.3.1 Proof: Causal Category Associativity
│   ├── 4.2.3.2 Validation: Lean 4 Core
│   └── 4.2.3.3 Commentary: Associative Flow
│
├── 4.2.4 Lemma: Timestamp Monotonicity
│   ├── 4.2.4.1 Proof: Timestamp Monotonicity
│   ├── 4.2.4.2 Validation: Lean 4 Core
│   └── 4.2.4.3 Commentary: Causal Directionality
│
├── 4.2.5 Lemma: History Category Identity
│   ├── 4.2.5.1 Proof: History Category Identity
│   ├── 4.2.5.2 Validation: Lean 4 Core
│   └── 4.2.5.3 Commentary: Historical Neutrality
│
├── 4.2.6 Lemma: History Category Associativity
│   ├── 4.2.6.1 Proof: History Category Associativity
│   ├── 4.2.6.2 Validation: Lean 4 Core
│   └── 4.2.6.3 Commentary: Historical Consistency
│
├── 4.2.7 Lemma: Topological Injectivity
│   ├── 4.2.7.1 Proof: Topological Injectivity
│   ├── 4.2.7.2 Validation: Lean 4 Core
│   └── 4.2.7.3 Commentary: Topological Injectivity
│
├── 4.2.8 Lemma: Effective Influence Encoding
│   ├── 4.2.8.1 Proof: Effective Influence Encoding
│   ├── 4.2.8.2 Validation: Lean 4 Core
│   └── 4.2.8.3 Commentary: Information Preservation
│
├── 4.2.9 Lemma: Partial Order Property
│   ├── 4.2.9.1 Proof: Partial Order Property
│   ├── 4.2.9.2 Validation: Lean 4 Core
│   └── 4.2.9.3 Commentary: Causal Ordering
│
└── 4.2.10 Proof: Categorical Validity
│   ├── 4.2.10.1 Example: Two Histories with the Same Active Records
│   └── 4.2.10.2 Validation: Lean 4 Core
│
```

---

### 4.2.2 Lemma: Identity for $\mathbf{Caus}_t$ {#4.2.2}

:::info[**Neutrality of Trivial Paths in the Internal Causal Category**]
:::

Let $p: u \to v$ be a morphism in $\mathbf{Caus}_t$. Then the composition with the Trivial Path in the **Internal Causal Category** <Ref id="4.1.1" label="§4.1.1" /> satisfies the identity laws $p \circ \text{id}_u = p$ and $\text{id}_v \circ p = p$, where the concatenation of a sequence with a zero-length sequence yields the original sequence invariant.

### 4.2.2.1 Proof: Identity for $\mathbf{Caus}_t$ {#4.2.2.1}

:::tip[**Verification of Neutrality under Composition for Trivial Paths**]
:::

**I. Anchored Edge Lists**

In the path category, a morphism $p:u\to v$ is represented by its endpoints and finite edge list

$$
p=(u,(e_1,\ldots,e_k),v),\qquad k\ge0
$$

(**Internal Causal Category** <Ref id="4.1.1" label="§4.1.1" />). Its identity at $x$ is the anchored empty list

$$
1_x=(x,(),x),\qquad\ell(1_x)=0.
$$

If $k=0$, the path is trivial and $u=v$; its anchor still specifies its object.

**II. Identity After a Path**

The composite $1_v\circ p$ is defined, because the target of $p$ is the source of $1_v$. Its endpoints are $(u,v)$ and its length is $k+0=k$. At each position $1\le j\le k$ its edge is

$$
(S_p\mathbin{+\!+}())_j=(S_p)_j=e_j,
$$

where $+\!+$ denotes concatenation. There are no positions contributed by the empty list. Thus

$$
1_v\circ p=(u,(e_1,\ldots,e_k),v)=p.
$$

**III. Identity Before a Path**

The composite $p\circ1_u$ is defined for the same endpoint reason. It has length $0+k=k$, and for every $1\le j\le k$,

$$
(()\mathbin{+\!+}S_p)_j=(S_p)_{j-0}=e_j.
$$

The endpoints remain $(u,v)$, so

$$
p\circ1_u=(u,(e_1,\ldots,e_k),v)=p.
$$

When $k=0$, both products are the same anchored empty list, so the two calculations also include the trivial-path case. The required identity laws are therefore (**Identity for $\mathbf{Caus}_t$** <Ref id="4.2.2" label="§4.2.2" />)

$$
\boxed{1_v\circ p=p=p\circ1_u.}
$$

Q.E.D.

### 4.2.2.2 Type-Theoretic Validation via Lean 4 Core {#4.2.2.2}

:::note[**Lean 4 Encoding of Identity for the Internal Causal Category via Trivial Path Composition**]
:::

Type-theoretic certification of the left and right identity laws established in **Identity for $\mathbf{Caus}_t$** <Ref id="4.2.2" label="§4.2.2" /> proceeds via the following verification strategy:

1.  **Model:** Typed directed edge-list morphisms on a timestamped graph, empty trivial paths, and path concatenation represent identity morphisms in the internal causal category.
2.  **Certified Claims:** The module certifies both left and right identity laws for trivial-path composition in **Identity for $\mathbf{Caus}_t$** <Ref id="4.2.2.1" label="§4.2.2.1" />.
3.  **Scope Boundary:** Identity holds for typed directed edge-list morphisms on any fixed snapshot. Mediated effective-influence restrictions are checked separately.

```lean
module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem caus_identity {V : Type} {G : RelTimestampedGraph V} {a b : V} (p : CausHom G a b) :
    causComp (causId G a) p = p ∧ causComp p (causId G b) = p :=
  ⟨Subtype.ext rfl, Subtype.ext (List.append_nil _)⟩

end QBD.Ch04

#print axioms QBD.Ch04.caus_identity
```

**Verification Summary:**

The machine-checked proof confirms that composing any directed path morphism on the left or right with the trivial zero-length path leaves the morphism unchanged. Mediated path restrictions belong to separate eligibility checks. The Lean 4 kernel accepts the closed proof term using only standard axioms, certifying the identity laws of **Identity for $\mathbf{Caus}_t$** <Ref id="4.2.2" label="§4.2.2" />.

### 4.2.2.3 Commentary: Causal Neutrality {#4.2.2.3}

:::info[**Role of Causal Identity in Path Concatenation**]
:::

Causal identity paths serve as the fundamental neutral elements under composition within the internal causal category. A trivial path of length zero represents an event's self-identity or an instantaneous state of rest prior to interaction. By establishing that concatenating a causal trajectory with a zero-length identity path leaves the trajectory strictly invariant, the algebraic structure guarantees that the simple passage of empty duration does not introduce spurious causal connections or artificial topological features into the network.

This formal neutrality is physically essential for maintaining background independence and relational purity. If the absence of physical action or local state transitions generated non-trivial causal morphisms, the underlying graph would accumulate phantom connections, distorting the causal poset. Neutral identity morphisms ensure that physical influence propagates strictly as a consequence of explicit structural interactions, preserving the fidelity of path concatenation across all logical time steps.

---

### 4.2.3 Lemma: Associativity for $\mathbf{Caus}_t$ {#4.2.3}

:::info[**Associativity of Path Concatenation in the Internal Causal Category**]
:::

For all composable morphisms $p, q, r$ in $\mathbf{Caus}_t$, the following holds:

$$
(r \circ q) \circ p = r \circ (q \circ p)
$$

Moreover, the linear order of edges in the resulting path is invariant regardless of the grouping of concatenation operations.

### 4.2.3.1 Proof: Associativity for $\mathbf{Caus}_t$ {#4.2.3.1}

:::tip[**Verification of Associativity under Composition for Path Concatenation**]
:::

**I. Composable Typed Lists**

Let $p:u\to v$, $q:v\to w$ and $r:w\to x$ have edge lists $P,Q,R$ of lengths $k,m,n$ (**Internal Causal Category** <Ref id="4.1.1" label="§4.1.1" />). Every adjacent edge in each list has matching endpoints. The two joining vertices are $v$ and $w$, so both ways of concatenating these lists are valid directed paths from $u$ to $x$.

**II. First Grouping**

Composing $r$ after $q$ yields the list $Q+\!+R$. Composing the result after $p$ yields

$$
S_{(r\circ q)\circ p}=P+\!+(Q+\!+R),\qquad
\ell((r\circ q)\circ p)=k+(m+n).
$$

Its $j$-th edge is

$$
\begin{cases}
P_j,&1\le j\le k,\\
Q_{j-k},&k<j\le k+m,\\
R_{j-k-m},&k+m<j\le k+m+n.
\end{cases}
$$

**III. Second Grouping**

Composing $q$ after $p$ yields $P+\!+Q$. Composing $r$ after this result gives

$$
S_{r\circ(q\circ p)}=(P+\!+Q)+\!+R,\qquad
\ell(r\circ(q\circ p))=(k+m)+n.
$$

For $j\le k+m$, the edge lies in $P+\!+Q$: it is $P_j$ when $j\le k$, and $Q_{j-k}$ otherwise. For $j>k+m$, it is $R_{j-(k+m)}=R_{j-k-m}$. Thus the second list has exactly the same three cases as the first.

**IV. Equality of Morphisms**

Natural-number addition gives $k+(m+n)=(k+m)+n$. The lists have the same length and the same edge at every position, and both have source $u$ and target $x$. They therefore represent equal morphisms. An empty list makes its corresponding interval of positions empty, so the calculation includes zero lengths. Hence (**Associativity for $\mathbf{Caus}_t$** <Ref id="4.2.3" label="§4.2.3" />)

$$
\boxed{(r\circ q)\circ p=r\circ(q\circ p).}
$$

Q.E.D.

### 4.2.3.2 Type-Theoretic Validation via Lean 4 Core {#4.2.3.2}

:::note[**Lean 4 Encoding of Associativity for the Internal Causal Category via Path Concatenation**]
:::

Type-theoretic certification of the associativity of morphism composition established in **Associativity for $\mathbf{Caus}_t$** <Ref id="4.2.3" label="§4.2.3" /> proceeds via the following verification strategy:

1.  **Model:** Composable triples of typed directed edge-list morphisms on a fixed timestamped graph represent sequential causal composition.
2.  **Certified Claims:** The module certifies strict associativity of path concatenation across composable triples in **Associativity for $\mathbf{Caus}_t$** <Ref id="4.2.3.1" label="§4.2.3.1" />.
3.  **Scope Boundary:** Associativity applies to typed edge-list composition within a fixed snapshot. Cross-tick historical evolution is governed by the historical category.

```lean
module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem caus_associativity {V : Type} {G : RelTimestampedGraph V} {a b c d : V}
    (p : CausHom G a b) (q : CausHom G b c) (r : CausHom G c d) :
    causComp (causComp p q) r = causComp p (causComp q r) :=
  Subtype.ext (List.append_assoc _ _ _)

end QBD.Ch04

#print axioms QBD.Ch04.caus_associativity
```

**Verification Summary:**

The machine-checked proof establishes that concatenating three composable directed path morphisms is strictly associative, completing the core composition law for the internal causal category. Cross-snapshot dynamics remain outside this static category check. The Lean 4 kernel accepts the closed proof term using only standard axioms, certifying the associativity law of **Associativity for $\mathbf{Caus}_t$** <Ref id="4.2.3" label="§4.2.3" />.

### 4.2.3.3 Commentary: Associative Flow {#4.2.3.3}

:::info[**Invariance of Path Composition Sequence**]
:::

Associativity of morphism composition in the internal causal category guarantees that the grouping of sequential events does not alter the global topological connectivity of a causal trajectory. Whether we concatenate the path from event A to B first and then compose the result with the trajectory from B to C, or alternatively compose B to C before prepending A to B, the resulting compound path remains identical in its edge sequence and relational structure.

This path-independent associativity ensures that microscopic time evolution remains structurally consistent across all observers and reference frames. In the absence of associative composition, the physical outcome of a sequence of interactions would depend on arbitrary computational grouping choices, breaking structural covariance. Associative flow establishes a unified, unambiguous causal poset where compound influence streams combine deterministically without generating spurious path-dependent artifacts.

---

### 4.2.4 Lemma: Timestamp Monotonicity {#4.2.4}

:::info[**Preservation via Timestamp Monotonicity**]
:::

Let $f:\mathcal E_t\hookrightarrow\mathcal E_s$ and $g:\mathcal E_s\hookrightarrow\mathcal E_q$ be canonical historical inclusions. Then their composite preserves the birth tick and causal height of every source occurrence (**Historical Category** <Ref id="4.1.2" label="§4.1.2" />).

### 4.2.4.1 Proof: Timestamp Monotonicity {#4.2.4.1}

:::tip[**Verification of Temporal Order Preservation through Morphism Composition**]
:::

**I. Individual Preservation**

For every $\omega\in\mathcal E_t$, $b(f(\omega))=b(\omega)$ and $h(f(\omega))=h(\omega)$. For every $\eta\in\mathcal E_s$, the corresponding identities hold for $g$ (**Timestamp Preservation under Kinematic Excision** <Ref id="4.1.5" label="§4.1.5" />).

**II. Composite Evaluation**

Substituting $\eta=f(\omega)$ gives

$$
\begin{aligned}
b((g\circ f)(\omega))&=b(g(f(\omega)))=b(f(\omega))=b(\omega),\\
h((g\circ f)(\omega))&=h(g(f(\omega)))=h(f(\omega))=h(\omega).
\end{aligned}
$$

**III. Conclusion**

Both coordinate equalities hold for every source occurrence, so the composite preserves the historical labels (**Timestamp Monotonicity** <Ref id="4.2.4" label="§4.2.4" />).

Q.E.D.

### 4.2.4.2 Type-Theoretic Validation via Lean 4 Core {#4.2.4.2}

:::note[**Lean 4 Encoding of Timestamp Monotonicity via Parent Height Dominance and Transitivity**]
:::

Type-theoretic certification of the strict height dominance and monotone-path transitivity established in **Timestamp Monotonicity** <Ref id="4.2.4" label="§4.2.4" /> proceeds via the following verification strategy:

1.  **Model:** Timestamped graphs, source-side creation heights, and strictly height-increasing directed edge paths represent chronological timestamp monotonicity.
2.  **Certified Claims:** The module certifies that newly created edges strictly dominate every active incoming parent height and that strict edge-path monotonicity is transitive along directed paths in **Timestamp Monotonicity** <Ref id="4.2.4.1" label="§4.2.4.1" />.
3.  **Scope Boundary:** Monotonicity applies to creation-ordered incoming dependencies and strictly height-increasing walks. Arbitrary non-monotone spatial walks remain outside this order check.

```lean
module

public import QBD.Ch04.Defs
public import QBD.Ch02.L2_7_7_LoopErasureOfReverseWitnesses

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem new_edge_strictly_dominates_parent {N : Nat} (G : TimestampedGraph (Fin N))
    {x u : Fin N} (incoming : G.edges (x, u)) : G.H (x, u) < newCreationHeight G u := by
  have bound := (G.incomingMaximum_spec u).1 x incoming
  simpa only [newCreationHeight, Nat.add_comm 1] using Nat.lt_succ_of_le bound

theorem edge_path_monotonicity_transitive {V : Type} (H : Edge V → Nat)
    (first last : Edge V) (rest : List (Edge V))
    (increasing : IsAdjacentHeightIncreasing H (first :: rest ++ [last])) :
    H first < H last := by
  rw [← edge_monotone_iff_adjacent] at increasing
  exact (List.pairwise_cons.mp increasing).1 last (List.mem_append_right _ (by simp))

end QBD.Ch04

#print axioms QBD.Ch04.new_edge_strictly_dominates_parent
#print axioms QBD.Ch04.edge_path_monotonicity_transitive
```

**Verification Summary:**

The machine-checked proofs establish that every newly created edge strictly exceeds the causal height of its active incoming parents and that strict height monotonicity propagates transitively along directed paths. Non-monotone spatial walks remain outside this chronological check. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the monotonicity claims of **Timestamp Monotonicity** <Ref id="4.2.4" label="§4.2.4" />.

### 4.2.4.3 Commentary: Causal Directionality {#4.2.4.3}

:::info[**Role of Monotonic Timestamps in Time Arrow Encoding**]
:::

Historical inclusion preserves both coordinates of an occurrence: its scheduler birth tick and its causal height. Neither coordinate is recomputed when the same record is viewed inside a larger history. Composition therefore preserves them by substitution through the intermediate history. This is a preservation statement about immutable data, not a new strict inequality between records that were previously unrelated.

Strict height increase applies to the recorded predecessor dependencies used at creation. An arbitrary spatial path can join edges created in another order and need not satisfy that condition. The distinction is essential when a spatial triangle is present: its adjacency cycle does not become a chronological dependency cycle merely because its edges have labels. Historical inclusion keeps those labels and dependencies intact without imposing a false global monotonicity condition on every active spatial path.

---

### 4.2.5 Lemma: Identity for $\mathbf{Hist}$ {#4.2.5}

:::info[**Neutrality of Identity Functions in the Historical Category**]
:::

For any historical object $\mathcal E$, let $1_{\mathcal E}(\omega)=\omega$ on its creation records. Then $1_{\mathcal E}$ is a canonical historical inclusion, and $f\circ1_{\mathcal E}=f=1_{\mathcal F}\circ f$ for every inclusion $f:\mathcal E\hookrightarrow\mathcal F$ (**Historical Category** <Ref id="4.1.2" label="§4.1.2" />).

### 4.2.5.1 Proof: Identity for $\mathbf{Hist}$ {#4.2.5.1}

:::tip[**Verification of Structure Preservation and Neutrality for Identity Functions**]
:::

**I. Identity Inclusion**

The historical object is a set of immutable creation records (**Historical Category** <Ref id="4.1.2" label="§4.1.2" />). Reflexivity of subset inclusion gives $\mathcal E\subseteq\mathcal E$. Its canonical map sends each record to itself:

$$
1_{\mathcal E}(\omega)=\omega,\qquad
b(1_{\mathcal E}(\omega))=b(\omega),\qquad
h(1_{\mathcal E}(\omega))=h(\omega).
$$

The source and target coordinates are unchanged as well.

**II. Precomposition**

For $f:\mathcal E\hookrightarrow\mathcal F$ and every $\omega\in\mathcal E$,

$$
(f\circ1_{\mathcal E})(\omega)=f(1_{\mathcal E}(\omega))=f(\omega).
$$

Pointwise equality gives $f\circ1_{\mathcal E}=f$.

**III. Postcomposition**

Likewise, because $f(\omega)\in\mathcal F$,

$$
(1_{\mathcal F}\circ f)(\omega)=1_{\mathcal F}(f(\omega))=f(\omega).
$$

Therefore $\boxed{1_{\mathcal F}\circ f=f=f\circ1_{\mathcal E}.}$ These are the required identity laws (**Identity for $\mathbf{Hist}$** <Ref id="4.2.5" label="§4.2.5" />).

Q.E.D.

### 4.2.5.2 Type-Theoretic Validation via Lean 4 Core {#4.2.5.2}

:::note[**Lean 4 Encoding of Identity for the Historical Category via Reflexive Inclusion**]
:::

Type-theoretic certification of the identity morphisms established in **Identity for $\mathbf{Hist}$** <Ref id="4.2.5" label="§4.2.5" /> proceeds via the following verification strategy:

1.  **Model:** Historical occurrence predicates, reflexive inclusion proofs, and induced subtype inclusion maps represent identity morphisms in the historical category.
2.  **Certified Claims:** The module certifies reflexivity of historical inclusion and left-right identity laws for historical inclusion composition in **Identity for $\mathbf{Hist}$** <Ref id="4.2.5.1" label="§4.2.5.1" />.
3.  **Scope Boundary:** The certificate checks thin-category identity laws on occurrence predicates. Concrete ledger transition rules are verified in the trajectory-monotonicity module.

```lean
module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem historical_inclusion_id {α : Type} (A : α → Prop) : HistoricalInclusion A A := fun _ h => h

theorem historical_identity {α : Type} {A B : α → Prop} (h : HistoricalInclusion A B)
    (x : Subtype A) :
    historyInclude (historical_inclusion_id B) (historyInclude h x) = historyInclude h x ∧
    historyInclude h (historyInclude (historical_inclusion_id A) x) = historyInclude h x :=
  ⟨rfl, rfl⟩

end QBD.Ch04

#print axioms QBD.Ch04.historical_inclusion_id
#print axioms QBD.Ch04.historical_identity
```

**Verification Summary:**

The machine-checked proofs confirm that reflexive historical inclusion acts as both left and right identity for composition of inclusion maps in the historical category. Dynamical ledger generation remains outside this categorical axiom check. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the identity laws of **Identity for $\mathbf{Hist}$** <Ref id="4.2.5" label="§4.2.5" />.

### 4.2.5.3 Commentary: Historical Neutrality {#4.2.5.3}

:::info[**Neutrality of Identity Maps in Historical Morphisms**]
:::

The identity morphism leaves every creation record unchanged. Its source and target coordinates, scheduler birth tick and causal height retain the same values. This gives a concrete neutral map on the historical object rather than an operation that replays or re-creates an edge. The two identity equations compare functions with the same record domain and codomain, so their pointwise evaluations establish morphism equality directly.

The result is a category law, independent of which random rewrite outcomes occurred before that history was formed. It does not identify passive inspection with a physical measurement or assert that all future evolution is deterministic. A stochastic transition can append one of several possible record sets; once a particular history is fixed, its canonical identity and inclusion maps obey the same elementary function laws.

---

### 4.2.6 Lemma: Associativity for $\mathbf{Hist}$ {#4.2.6}

:::info[**Associativity of Function Composition in the Historical Category**]
:::

Let $f: A \to B$, $g: B \to C$, and $h: C \to D$ be morphisms in $\mathbf{Hist}$. Then the relation $(h \circ g) \circ f = h \circ (g \circ f)$ holds.

### 4.2.6.1 Proof: Associativity for $\mathbf{Hist}$ {#4.2.6.1}

:::tip[**Verification of Associativity under Composition for Function Composition**]
:::

**I. Closure of Inclusions**

Let $f:\mathcal E\hookrightarrow\mathcal F$ and $g:\mathcal F\hookrightarrow\mathcal G$ be canonical record inclusions (**Historical Category** <Ref id="4.1.2" label="§4.1.2" />). For $\omega\in\mathcal E$, the two memberships give $\omega\in\mathcal F$ and then $\omega\in\mathcal G$. Thus $\mathcal E\subseteq\mathcal G$ and $(g\circ f)(\omega)=\omega$. Every record coordinate is preserved.

**II. Threefold Evaluation**

For a third inclusion $h:\mathcal G\hookrightarrow\mathcal J$, compute on every source record:

$$
\begin{aligned}
((h\circ g)\circ f)(\omega)&=(h\circ g)(f(\omega))=h(g(f(\omega))),\\
(h\circ(g\circ f))(\omega)&=h((g\circ f)(\omega))=h(g(f(\omega))).
\end{aligned}
$$

Both maps have source $\mathcal E$ and target $\mathcal J$.

**III. Morphism Equality**

The displayed values agree for every source record. Extensionality gives

$$
\boxed{(h\circ g)\circ f=h\circ(g\circ f).}
$$

This is the associative law (**Associativity for $\mathbf{Hist}$** <Ref id="4.2.6" label="§4.2.6" />). The identity maps are the canonical self-inclusions (**Identity for $\mathbf{Hist}$** <Ref id="4.2.5" label="§4.2.5" />).

Q.E.D.

### 4.2.6.2 Type-Theoretic Validation via Lean 4 Core {#4.2.6.2}

:::note[**Lean 4 Encoding of Associativity for the Historical Category via Transitive Inclusion**]
:::

Type-theoretic certification of the associativity of historical inclusions established in **Associativity for $\mathbf{Hist}$** <Ref id="4.2.6" label="§4.2.6" /> proceeds via the following verification strategy:

1.  **Model:** Nested chains of historical occurrence predicates and induced subtype inclusion maps represent multi-step historical composition.
2.  **Certified Claims:** The module certifies transitivity of historical inclusion and strict associativity of composed inclusion maps in **Associativity for $\mathbf{Hist}$** <Ref id="4.2.6.1" label="§4.2.6.1" />.
3.  **Scope Boundary:** Associativity applies to inclusion morphisms in the thin historical category. Non-monotone active spatial transitions lie outside this archival category.

```lean
module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem historical_inclusion_trans {α : Type} {A B C : α → Prop}
    (h : HistoricalInclusion A B) (k : HistoricalInclusion B C) : HistoricalInclusion A C :=
  fun a ha => k a (h a ha)

theorem historical_associativity {α : Type} {A B C D : α → Prop}
    (h : HistoricalInclusion A B) (k : HistoricalInclusion B C) (l : HistoricalInclusion C D)
    (x : Subtype A) :
    historyInclude (historical_inclusion_trans (historical_inclusion_trans h k) l) x =
      historyInclude (historical_inclusion_trans h (historical_inclusion_trans k l)) x := rfl

end QBD.Ch04

#print axioms QBD.Ch04.historical_inclusion_trans
#print axioms QBD.Ch04.historical_associativity
```

**Verification Summary:**

The machine-checked proofs establish transitivity of historical inclusion and strict associativity of composed inclusion morphisms across historical stages. Active spatial deletions remain outside this archival category check. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the associativity laws of **Associativity for $\mathbf{Hist}$** <Ref id="4.2.6" label="§4.2.6" />.

### 4.2.6.3 Commentary: Historical Consistency {#4.2.6.3}

:::info[**Associative Mapping of Historical Paths**]
:::

Associativity concerns the grouping of a fixed sequence of inclusion maps. Whether the first two maps are composed first or the last two are composed first, a source occurrence is sent to the same retained record in the final history. Its coordinates are carried unchanged through each intermediate object. The computation is independent of the notation used to parenthesize the three functions.

This statement does not imply that different rewrite sequences produce the same graph or historical object. Such an assertion would be confluence or an equivalence between different trajectories, and requires additional premises. The category law also does not remove the randomness of the scheduler. It provides consistent composition for a selected sequence of historical inclusions while keeping the actual outcomes and order of the physical rewrites explicit.

---

### 4.2.7 Lemma: Topological Injectivity {#4.2.7}

:::info[**Necessity of Injectivity via Irreflexivity**]
:::

Let $f: \mathcal{E}_t \to \mathcal{E}_{t+1}$ be a structure-preserving map valid in $\mathbf{Hist}$. Then $f$ is injective on connected vertices, the identification of adjacent vertices yields a Self-Loop, which the **Directed Causal Link** <Ref id="2.1.1" label="§2.1.1" /> excludes.

### 4.2.7.1 Proof: Topological Injectivity {#4.2.7.1}

:::tip[**Instability of Non-Injective Morphisms via Induced Reflexivity**]
:::

**I. The Specified Morphism Class**

Let $f:\mathcal H_t\to\mathcal H_{t+1}$ be valid in the historical category. Its definition makes it a canonical inclusion on the underlying vertices and edges (**Historical Category** <Ref id="4.1.2" label="§4.1.2" />):

$$
f_V:V(\mathcal H_t)\hookrightarrow V(\mathcal H_{t+1}),\qquad
f_V(x)=x,\qquad f_E(e)=e.
$$

These functions have the smaller historical record as domain and the larger record as codomain.

**II. Injectivity on All Vertices**

For $u,v\in V(\mathcal H_t)$,

$$
f_V(u)=f_V(v)\ \Longrightarrow\ u=v,
$$

by substituting the two inclusion values. Conversely $u=v$ implies equality of their images. Thus the equality test is preserved in both directions:

$$
f_V(u)=f_V(v)\quad\Longleftrightarrow\quad u=v.
$$

In particular, restriction to a connected component remains injective. The same calculation on edge identifiers gives $f_E(e)=f_E(e')\Rightarrow e=e'$.

**III. Adjacent-Vertex Collapse Under a Graph Map**

The stated self-loop obstruction can also be evaluated independently. For an adjacency-preserving map $g$ and edge $(u,v)\in E$, its image edge is

$$
g_E(u,v)=(g_V(u),g_V(v)).
$$

If $g_V(u)=g_V(v)=w$, edge preservation forces $(w,w)$ to be an edge of the target. A target satisfying the causal primitive requires $(w,w)\notin E'$ (**Directed Causal Link** <Ref id="2.1.1" label="§2.1.1" />), a contradiction. Therefore such a map cannot identify the endpoints of an edge into an irreflexive target.

**IV. Historical Conclusion**

For the specified historical morphisms, the stronger global injectivity already follows from the canonical-inclusion formula of Section I. Its connected-vertex consequence is exactly the claim (**Topological Injectivity** <Ref id="4.2.7" label="§4.2.7" />):

$$
\boxed{f_V(u)=f_V(v)\Rightarrow u=v,\qquad
(u,v)\in E\Rightarrow f_V(u)\ne f_V(v).}
$$

Q.E.D.

### 4.2.7.2 Type-Theoretic Validation via Lean 4 Core {#4.2.7.2}

:::note[**Lean 4 Encoding of Topological Injectivity via Subtype Inclusion and Cycle Exclusion**]
:::

Type-theoretic certification of the injectivity and chronological cycle exclusion established in **Topological Injectivity** <Ref id="4.2.7" label="§4.2.7" /> proceeds via the following verification strategy:

1.  **Model:** Historical subtype inclusion maps, distinct adjacent occurrence pairs, and strict-height chronological dependency chains represent archival injectivity.
2.  **Certified Claims:** The module certifies that every historical inclusion map is injective, preserves distinctness of adjacent endpoints, and excludes chronological cycles under strict causal heights in **Topological Injectivity** <Ref id="4.2.7.1" label="§4.2.7.1" />.
3.  **Scope Boundary:** Injectivity holds for inclusion morphisms of immutable creation occurrences. Spatial graph homomorphisms that identify vertices remain outside this archival inclusion check.

```lean
module

public import QBD.Ch04.L4_2_4_TimestampMonotonicity

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem historical_inclusion_injective {α : Type} {A B : α → Prop}
    (h : HistoricalInclusion A B) {x y : Subtype A} (eq : historyInclude h x = historyInclude h y) :
    x = y := Subtype.ext (congrArg (fun z : Subtype B => z.val) eq)

theorem adjacent_images_distinct {V W : Type} {E : V → V → Prop} {F : W → W → Prop}
    (f : V → W) (preserves : ∀ a b, E a b → F (f a) (f b))
    (loopFree : ∀ a, ¬ F a a) {a b : V} (e : E a b) : f a ≠ f b := by
  intro eq
  exact loopFree (f b) (eq ▸ preserves a b e)

theorem chronological_cycle_excluded {V : Type} (H : Edge V → Nat)
    (first last : Edge V) (rest : List (Edge V))
    (increasing : IsAdjacentHeightIncreasing H (first :: rest ++ [last]))
    (closing : H last < H first) : False :=
  Nat.lt_asymm (edge_path_monotonicity_transitive H first last rest increasing) closing

end QBD.Ch04

#print axioms QBD.Ch04.historical_inclusion_injective
#print axioms QBD.Ch04.adjacent_images_distinct
#print axioms QBD.Ch04.chronological_cycle_excluded
```

**Verification Summary:**

The machine-checked proofs confirm that historical inclusion maps are injective, preserve distinctness of adjacent occurrences, and exclude chronological cycles under strict causal heights. Non-injective spatial coarse-grainings remain outside this archival module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the injectivity claims of **Topological Injectivity** <Ref id="4.2.7" label="§4.2.7" />.

### 4.2.7.3 Commentary: Topological Injectivity {#4.2.7.3}

:::info[**Injectivity of Causal-to-Historical Mappings**]
:::

The historical morphism class is defined by canonical inclusions of creation records on the fixed spatial vertex universe. Its injectivity follows from the inclusion formula. The projected support graph inherits the identity on spatial vertices, while distinct occurrences of the same ordered pair remain distinct records if their birth ticks differ. This is the object-level distinction that prevents deletion and recreation from overwriting an earlier event.

Irreflexivity supplies a different, weaker obstruction for arbitrary graph maps: the endpoints of an edge cannot be identified into an irreflexive target. It does not force injectivity throughout a connected component. Two children of one parent can share an image without creating a self-loop. The inclusion-based argument therefore proves the historical result using the specified morphism class, rather than deriving global injectivity from the local self-loop prohibition alone.

---

### 4.2.8 Lemma: Effective Influence Encoding {#4.2.8}

:::info[**Categorical encoding of the effective influence relation via Effective Influence Encoding**]
:::

Let a nonidentity active path morphism be eligible precisely when its vertex sequence is simple, its length is at least two, and its consecutive edge heights strictly increase. Then an eligible morphism from $u$ to $v$ exists if and only if $u\,R\,v$ for mediated Effective Influence (**Effective Influence** <Ref id="2.6.2" label="§2.6.2" />).

### 4.2.8.1 Proof: Effective Influence Encoding {#4.2.8.1}

:::tip[**Verification through Encoding Correspondence**]
:::

**I. The Eligible Morphism Set**

The proof uses the specified objects and conventions (**Effective Influence** <Ref id="2.6.2" label="§2.6.2" />).

Let $\operatorname{Hom}^{\mathrm{eff}}(u,v)$ be the subset of active path morphisms whose vertex sequence $p=(v_0,\ldots,v_k)$ satisfies

$$
v_0=u,\quad v_k=v,\quad k\ge2,\quad
v_i\ne v_j\ (i<j),\quad
H(v_{i-1},v_i)<H(v_i,v_{i+1})\ (1\le i<k).
$$

**II. Forward Implication**

If $p\in\operatorname{Hom}^{\mathrm{eff}}(u,v)$, the same sequence supplies the simple-path, mediation and height witnesses in the definition of $u\,R\,v$. Thus nonemptiness implies influence.

**III. Reverse Implication**

If $u\,R\,v$, its witnessing simple directed path is an active path morphism. Its length and height tests are the defining membership conditions above. Hence the witness belongs to $\operatorname{Hom}^{\mathrm{eff}}(u,v)$.

**IV. Conclusion**

$$
\operatorname{Hom}^{\mathrm{eff}}(u,v)\ne\varnothing\Longleftrightarrow u\,R\,v
$$

(**Effective Influence Encoding** <Ref id="4.2.8" label="§4.2.8" />).

Q.E.D.

### 4.2.8.2 Type-Theoretic Validation via Lean 4 Core {#4.2.8.2}

:::note[**Lean 4 Encoding of Effective Influence Encoding via Mediated Morphism Equivalence**]
:::

Type-theoretic certification of the categorical encoding of effective influence established in **Effective Influence Encoding** <Ref id="4.2.8" label="§4.2.8" /> proceeds via the following verification strategy:

1.  **Model:** Eligible mediated morphisms inside the internal causal category and the mediated effective-influence relation represent the categorical-to-relational correspondence.
2.  **Certified Claims:** The module certifies exact logical equivalence between nonemptiness of the eligible morphism set and mediated effective influence between two vertices in **Effective Influence Encoding** <Ref id="4.2.8.1" label="§4.2.8.1" />.
3.  **Scope Boundary:** The equivalence characterizes single mediated witnesses on a fixed snapshot. Global acyclicity of the transitive closure requires the third axiom.

```lean
module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem effective_influence_encoding {V : Type} (G : RelTimestampedGraph V) (a b : V) :
    Nonempty (EffectiveHom G a b) ↔ Mediated G a b :=
  ⟨fun ⟨p⟩ => ⟨p.val.val, p.property⟩, fun ⟨p, h⟩ => ⟨⟨⟨p, h.2.1⟩, h⟩⟩⟩

end QBD.Ch04

#print axioms QBD.Ch04.effective_influence_encoding
```

**Verification Summary:**

The machine-checked proof establishes that an eligible morphism exists between two vertices precisely when mediated effective influence holds between them, faithfully encoding causal influence inside the internal category. Global closure acyclicity is verified in the subsequent partial-order module. The Lean 4 kernel accepts the closed proof term using only standard axioms, certifying the encoding claim of **Effective Influence Encoding** <Ref id="4.2.8" label="§4.2.8" />.

### 4.2.8.3 Commentary: Information Preservation {#4.2.8.3}

:::info[**Encoding of Influence Chains in Historical Sequences**]
:::

The effective morphism family retains the complete simple-path and height tests from the definition of mediated influence. A witnessing path has at least two edges, distinct vertices and increasing consecutive heights. The equivalence proof uses the same witness in both directions, so it establishes exact agreement of the two descriptions without an additional graph-theoretic inference or a change of path convention.

These filtered paths need not be closed under concatenation: two individually valid paths can repeat a vertex when joined or fail the height comparison at their junction. They are therefore distinguished from the unrestricted active path category. Chains of mediated influence are represented by the nonempty transitive closure, whose acyclicity is supplied separately. This separation prevents a path-encoding identity from being used as an unsupported preservation theorem for every physical scheduler update.

---

### 4.2.9 Lemma: Partial Order Property {#4.2.9}

:::info[**Strict Partial Order Structure of Effective Influence through the Internal Causal Category**]
:::

Let $R$ be the filtered influence relation and assume its nonempty transitive closure $R^+$ is irreflexive (**Axiom 3 Acyclic Effective Causality** <Ref id="2.7.1" label="§2.7.1" />). Then $R^+$ is a strict partial order on the spatial vertices.

### 4.2.9.1 Proof: Partial Order Property {#4.2.9.1}

:::tip[**Cycle-Exclusion Verification of Strict Partial Order through Partial Order Property**]
:::

**I. Closure Witnesses**

The proof uses the specified objects and conventions (**Effective Influence** <Ref id="2.6.2" label="§2.6.2" />).

A witness for $uR^+v$ is a finite $R$-chain of positive length. If $uR^+v$ and $vR^+w$, concatenate the two witness chains at their common endpoint. Its number of steps is the sum of two positive integers, hence positive. Every step still belongs to $R$, so $uR^+w$.

**II. Irreflexivity**

The stated causal axiom supplies $\neg(uR^+u)$ for every $u$. This is an explicit hypothesis on the closure, not a conclusion from arbitrary spatial-path concatenation.

**III. Asymmetry**

If both $uR^+v$ and $vR^+u$, the concatenation from Section I gives $uR^+u$, contradicting Section II. Therefore

$$
uR^+v\Longrightarrow\neg(vR^+u).
$$

Transitivity and irreflexivity establish the strict partial order (**Partial Order Property** <Ref id="4.2.9" label="§4.2.9" />).

Q.E.D.

### 4.2.9.2 Type-Theoretic Validation via Lean 4 Core {#4.2.9.2}

:::note[**Lean 4 Encoding of Partial Order Property via Mediated Closure Strictness**]
:::

Type-theoretic certification of the strict partial order induced by effective influence established in **Partial Order Property** <Ref id="4.2.9" label="§4.2.9" /> proceeds via the following verification strategy:

1.  **Model:** Timestamped graphs satisfying acyclic effective causality and the nonempty transitive closure of eligible mediated morphisms represent the induced causal partial order.
2.  **Certified Claims:** The module certifies irreflexivity, asymmetry, and transitivity of the nonempty mediated closure under acyclic effective causality in **Partial Order Property** <Ref id="4.2.9.1" label="§4.2.9.1" />.
3.  **Scope Boundary:** The strict partial order applies to the nonempty transitive closure of mediated influence under the third axiom. Unmediated single edges do not by themselves form a transitive order.

```lean
module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem influence_strict_partial_order {V : Type} (G : RelTimestampedGraph V)
    (acyclic : AcyclicEffectiveCausality G) :
    (∀ a b c, Reachable (Mediated G) a b → Reachable (Mediated G) b c → Reachable (Mediated G) a c) ∧
      (∀ a, ¬ Reachable (Mediated G) a a) ∧
      (∀ a b, Reachable (Mediated G) a b → ¬ Reachable (Mediated G) b a) :=
  ⟨fun _ _ _ first second => first.trans second, acyclic,
    fun a _ first second => acyclic a (first.trans second)⟩

-- §4.2.11. Six-vertex causal DAG where raw mediated influence fails transitivity.
def nonTransitiveCounterexample : RelTimestampedGraph (Fin 6) where
  E e := e = (0, 1) ∨ e = (1, 2) ∨ e = (0, 2) ∨ e = (2, 3) ∨ e = (3, 4) ∨ e = (4, 5)
  H
    | (0, 1) => 10
    | (1, 2) => 20
    | (0, 2) => 15
    | (2, 3) => 15
    | (3, 4) => 25
    | (4, 5) => 35
    | _ => 0

private abbrev ntc := nonTransitiveCounterexample

private theorem ntc_edge_lt {e : Edge (Fin 6)} (he : ntc.edges e) : e.1 < e.2 := by
  rcases he with rfl | rfl | rfl | rfl | rfl | rfl <;> decide

private theorem ntc_path_lt_aux {a b : Fin 6} {p : List (Edge (Fin 6))}
    (hp : DirectedEdgePath ntc.edges a b p) : a.val + p.length ≤ b.val := by
  induction p generalizing a with
  | nil =>
    have : a = b := hp
    subst this
    exact Nat.le_refl _
  | cons e rest ih =>
    obtain ⟨he, hsrc, htail⟩ := hp
    have hlt : a.val < e.2.val := hsrc ▸ ntc_edge_lt he
    have hrest := ih htail
    change a.val + (rest.length + 1) ≤ b.val
    omega

/-- The 6-vertex counterexample satisfies acyclic effective causality. -/
theorem nonTransitive_acyclic : AcyclicEffectiveCausality nonTransitiveCounterexample := by
  intro a hreach
  have hlt : ∀ {x y}, Reachable (Mediated ntc) x y → x.val < y.val := by
    intro x y h
    induction h with
    | single hmed =>
      obtain ⟨p, hlen, hp, _, _⟩ := hmed
      have hbound := ntc_path_lt_aux hp
      omega
    | tail _ hmed ih =>
      obtain ⟨p, hlen, hp, _, _⟩ := hmed
      have hbound := ntc_path_lt_aux hp
      omega
  exact Nat.lt_irrefl a.val (hlt hreach)

/-- The transitive closure of raw mediated influence on the counterexample is a strict order. -/
theorem nonTransitive_closure_strict_partial_order :
    (∀ a b c, Reachable (Mediated nonTransitiveCounterexample) a b →
      Reachable (Mediated nonTransitiveCounterexample) b c →
      Reachable (Mediated nonTransitiveCounterexample) a c) ∧
      (∀ a, ¬ Reachable (Mediated nonTransitiveCounterexample) a a) ∧
      (∀ a b, Reachable (Mediated nonTransitiveCounterexample) a b →
        ¬ Reachable (Mediated nonTransitiveCounterexample) b a) :=
  influence_strict_partial_order nonTransitiveCounterexample nonTransitive_acyclic

/-- Vertices 0 and 2 are linked by the mediated path 0 -> 1 -> 2 (heights 10 < 20). -/
theorem nonTransitive_mediated_0_2 : Mediated nonTransitiveCounterexample 0 2 :=
  ⟨[(0, 1), (1, 2)], by decide,
    by simp [DirectedEdgePath, RelTimestampedGraph.edges, nonTransitiveCounterexample],
    by simp [IsEdgePathMonotone, RelTimestampedGraph.height, nonTransitiveCounterexample],
    by decide⟩

/-- Vertices 2 and 4 are linked by the mediated path 2 -> 3 -> 4 (heights 15 < 25). -/
theorem nonTransitive_mediated_2_4 : Mediated nonTransitiveCounterexample 2 4 :=
  ⟨[(2, 3), (3, 4)], by decide,
    by simp [DirectedEdgePath, RelTimestampedGraph.edges, nonTransitiveCounterexample],
    by simp [IsEdgePathMonotone, RelTimestampedGraph.height, nonTransitiveCounterexample],
    by decide⟩

/-- Vertices 2 and 5 are linked by the mediated path 2 -> 3 -> 4 -> 5 (heights 15 < 25 < 35). -/
theorem nonTransitive_mediated_2_5 : Mediated nonTransitiveCounterexample 2 5 :=
  ⟨[(2, 3), (3, 4), (4, 5)], by decide,
    by simp [DirectedEdgePath, RelTimestampedGraph.edges, nonTransitiveCounterexample],
    by simp [IsEdgePathMonotone, RelTimestampedGraph.height, nonTransitiveCounterexample],
    by decide⟩

/-- In the transitive closure, vertex 0 reaches vertex 4 via 2. -/
theorem nonTransitive_reachable_0_4 :
    Reachable (Mediated nonTransitiveCounterexample) 0 4 :=
  (Reachable.single nonTransitive_mediated_0_2).trans
    (Reachable.single nonTransitive_mediated_2_4)

/-- In the transitive closure, vertex 0 reaches vertex 5 via 2. -/
theorem nonTransitive_reachable_0_5 :
    Reachable (Mediated nonTransitiveCounterexample) 0 5 :=
  (Reachable.single nonTransitive_mediated_0_2).trans
    (Reachable.single nonTransitive_mediated_2_5)

/-- The length-1 shortcut edge (0, 2) is excluded from raw mediated influence from 0 to 1. -/
theorem nonTransitive_not_mediated_0_1 : ¬ Mediated nonTransitiveCounterexample 0 1 := by
  rintro ⟨p, hlen, hp, _, _⟩
  have hbound := ntc_path_lt_aux hp
  change 0 + p.length ≤ 1 at hbound
  omega

private theorem ntc_no_monotone_past_two {a b : Fin 6} {p : List (Edge (Fin 6))}
    (hp : DirectedEdgePath ntc.edges a b p)
    (hmono : IsEdgePathMonotone ntc.height p) (ha : a.val ≤ 1) : b.val ≤ 2 := by
  induction p generalizing a with
  | nil =>
    have : a = b := hp
    subst this
    omega
  | cons e rest ih =>
    obtain ⟨he, hsrc, htail⟩ := hp
    have hpair : (∀ e' ∈ rest, ntc.height e < ntc.height e') ∧
        IsEdgePathMonotone ntc.height rest := List.pairwise_cons.mp hmono
    rcases he with rfl | rfl | rfl | rfl | rfl | rfl
    · exact ih htail hpair.2 (by decide)
    · cases rest with
      | nil =>
        have : (2 : Fin 6) = b := htail
        subst this
        decide
      | cons e' rest' =>
        obtain ⟨he', hsrc', _⟩ := htail
        rcases he' with rfl | rfl | rfl | rfl | rfl | rfl
        · cases hsrc'
        · cases hsrc'
        · cases hsrc'
        · have hlt := hpair.1 (2, 3) (by simp)
          exact absurd hlt (by decide)
        · cases hsrc'
        · cases hsrc'
    · cases rest with
      | nil =>
        have : (2 : Fin 6) = b := htail
        subst this
        decide
      | cons e' rest' =>
        obtain ⟨he', hsrc', _⟩ := htail
        rcases he' with rfl | rfl | rfl | rfl | rfl | rfl
        · cases hsrc'
        · cases hsrc'
        · cases hsrc'
        · have hlt := hpair.1 (2, 3) (by simp)
          exact absurd hlt (by decide)
        · cases hsrc'
        · cases hsrc'
    · have : (2 : Fin 6) = a := hsrc
      subst this
      omega
    · have : (3 : Fin 6) = a := hsrc
      subst this
      omega
    · have : (4 : Fin 6) = a := hsrc
      subst this
      omega

/-- No strictly height-increasing mediated path goes from 0 to 4 across the vertex-2 bottleneck. -/
theorem nonTransitive_not_mediated_0_4 : ¬ Mediated nonTransitiveCounterexample 0 4 := by
  rintro ⟨p, _, hp, hmono, _⟩
  have hle := ntc_no_monotone_past_two hp hmono (by decide)
  exact absurd hle (by decide)

/-- No strictly height-increasing mediated path goes from 0 to 5 across the vertex-2 bottleneck. -/
theorem nonTransitive_not_mediated_0_5 : ¬ Mediated nonTransitiveCounterexample 0 5 := by
  rintro ⟨p, _, hp, hmono, _⟩
  have hle := ntc_no_monotone_past_two hp hmono (by decide)
  exact absurd hle (by decide)

/-- Raw mediated influence is not transitive, even on an acyclic graph whose closure is a
strict partial order. -/
theorem raw_mediated_not_transitive :
    AcyclicEffectiveCausality nonTransitiveCounterexample ∧
      Mediated nonTransitiveCounterexample 0 2 ∧
      Mediated nonTransitiveCounterexample 2 4 ∧
      ¬ Mediated nonTransitiveCounterexample 0 4 ∧
      Reachable (Mediated nonTransitiveCounterexample) 0 4 :=
  ⟨nonTransitive_acyclic, nonTransitive_mediated_0_2, nonTransitive_mediated_2_4,
    nonTransitive_not_mediated_0_4, nonTransitive_reachable_0_4⟩

end QBD.Ch04

#print axioms QBD.Ch04.influence_strict_partial_order
#print axioms QBD.Ch04.raw_mediated_not_transitive
```

**Verification Summary:**

The machine-checked proof confirms that acyclic effective causality renders the nonempty transitive closure of mediated morphisms irreflexive, asymmetric, and transitive, establishing a strict partial order on events. Dynamical enforcement of acyclicity across updates belongs to Chapter 2. The Lean 4 kernel accepts the closed proof term using only standard axioms, certifying the partial-order claim of **Partial Order Property** <Ref id="4.2.9" label="§4.2.9" />.

### 4.2.9.3 Commentary: Causal Ordering {#4.2.9.3}

:::info[**Partial Order Structure of the Spacetime Manifold**]
:::

The nonempty transitive closure collects finite chains of mediated influence steps. Concatenating two such chains proves transitivity, regardless of whether their internal spatial path witnesses concatenate into one simple chronological path. Irreflexivity of this closure is an independent causal-admission hypothesis. Together the two properties yield asymmetry and the strict partial-order conclusion by a direct contradiction.

The domain is the filtered influence order on the stated vertices. Constructing a Lorentzian manifold, proving global hyperbolicity or identifying physical light cones would require additional geometric data and a continuum argument. None of those conclusions follows from a strict order alone. The present result provides the precise order-theoretic input and leaves preservation by a proposed physical transition subject to its explicit causal-admission test.

---

### 4.2.10 Proof: Categorical Validity {#4.2.10}

:::tip[**Formal Verification of the Axiomatic Consistency of $\mathbf{Caus}_t$ through $\mathbf{Hist}$**]
:::

**I. The Structural Hypothesis**
The collection of internal causal paths ($\mathbf{Caus}_t$) and global historical embeddings ($\mathbf{Hist}$) are asserted to satisfy the rigorous Eilenberg-Mac Lane axioms required to define a Category <Cite id="A.54" label="(Eilenberg & Mac Lane, 1945)" />.

**II. The Verification Chain**
1.  **Identity for $\mathbf{Caus}_t$** <Ref id="4.2.2" label="§4.2.2" /> and **Identity for $\mathbf{Hist}$** <Ref id="4.2.5" label="§4.2.5" />: Verification of the neutral elements establishes that the trivial path in $\mathbf{Caus}_t$ serves as the identity on nodes and the identity function in $\mathbf{Hist}$ serves as the identity on graphs.
2.  **Associativity for $\mathbf{Caus}_t$** <Ref id="4.2.3" label="§4.2.3" /> and **Associativity for $\mathbf{Hist}$** <Ref id="4.2.6" label="§4.2.6" />: Verification of composition rules confirms that both path concatenation and function composition are associative.
3.  **Timestamp Monotonicity** <Ref id="4.2.4" label="§4.2.4" />: Verification of the embedding maps demonstrates that composition preserves strict coordinate equality $b(f(\omega)) = b(\omega)$ and $h(f(\omega)) = h(\omega)$ for every source occurrence.
4.  **Topological Injectivity** <Ref id="4.2.7" label="§4.2.7" />: Verification of structural injectivity proves that morphisms map connected components injectively to prevent topological collapse.

**III. Convergence**

The defined structures satisfy all required algebraic properties (Identity, Associativity, Closure) without contradiction. The categorical syntax faithfully encodes the physical constraints of **Effective Influence Encoding** <Ref id="4.2.8" label="§4.2.8" />, proving that the relation constitutes a **Partial Order Property** <Ref id="4.2.9" label="§4.2.9" />.

**IV. Formal Conclusion**
$\mathbf{Caus}_t$ and $\mathbf{Hist}$ constitute valid **Categories**. This confirms that the framework used to describe the dynamical evolution of the universe is mathematically consistent.

Q.E.D.

### 4.2.10.1 Example: Two Histories with the Same Active Records {#4.2.10.1}

:::tip[**A Composite That Disappears Twice in Only One History**]
:::

**I. Two Schedules on a Triangle**

Start with $p=(a,b)$, $q=(b,c)$ and $r=(c,a)$, all born at tick zero with height zero. Keep $p,q$ active. Write $r_j$ for the occurrence of $r$ born at tick $j$. The table shows which occurrence of $r$ is active at each tick under two schedules of deletion and restoration.

| History | Tick 0 | Tick 1 | Tick 2 | Tick 3 | Tick 4 |
| --- | --- | --- | --- | --- | --- |
| $A$ | $r_0$ | $r_0$ | $r_0$ | absent | $r_4$ |
| $B$ | $r_0$ | absent | $r_2$ | absent | $r_4$ |

At each restoration the only edge entering $c$ is $q$ of height zero. The new height is therefore one in both schedules. In source, target, birth and height order the three possible records are

$$
r_0=(c,a,0,0),\qquad r_2=(c,a,2,1),\qquad r_4=(c,a,4,1).
$$

**II. Reading the Active Paths**

The path $q\circ p=(a,b,c)$ exists at every tick. At tick one only $A$ admits the further composition with $r$. At tick three neither history admits it. At tick four both give the same path in either association (**Internal Causal Category** <Ref id="4.1.1" label="§4.1.1" />),

$$
r\circ(q\circ p)=(a,b,c,a)=(r\circ q)\circ p .
$$

Even inspecting the active record for every edge gives identical answers at tick four. The closing edge in each case points to $r_4$.

**III. A Record That Distinguishes the Schedules**

Let $\mathcal E_0$ contain the three initial records. Historical inclusion retains each creation through later deletions (**Historical Category** <Ref id="4.1.2" label="§4.1.2" />). The final sets are

$$
\mathcal E_4^A=\mathcal E_0\cup\{r_4\},\qquad
\mathcal E_4^B=\mathcal E_0\cup\{r_2,r_4\}.
$$

In $B$ the inclusions through the open snapshot satisfy
$(\iota_{3,4}\circ\iota_{2,3})(r_2)=r_2=\iota_{2,4}(r_2)$.
Mapping $r_2$ to the active $r_4$ instead preserves endpoints and height but changes the birth coordinate from two to four (**Timestamp Monotonicity** <Ref id="4.2.4" label="§4.2.4" />). Only the historical record answers whether a restoration occurs before tick three.

### 4.2.10.2 Type-Theoretic Validation via Lean 4 Core {#4.2.10.2}

:::note[**Lean 4 Encoding of Categorical Validity via Modular Internal and Historical Assembly**]
:::

Type-theoretic certification of the complete categorical syntax established in **Categorical Validity** <Ref id="4.2.1" label="§4.2.1" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports all eight certified Chapter 4 identity, associativity, timestamp-monotonicity, injectivity, effective-influence, and partial-order modules.
2.  **Certified Claims:** The module certifies full categorical validity of both the internal causal category and the historical category, including strict partial ordering of mediated closure, in **Categorical Validity** <Ref id="4.2.10" label="§4.2.10" />.
3.  **Scope Boundary:** Validity is certified for the static internal path category and the thin historical inclusion category. Dynamical functors across stochastic ensembles lie outside this syntactic assembly.

```lean
module

public import QBD.Ch04.L4_2_2_IdentityCaus
public import QBD.Ch04.L4_2_3_AssociativityCaus
public import QBD.Ch04.L4_2_4_TimestampMonotonicity
public import QBD.Ch04.L4_2_5_IdentityHist
public import QBD.Ch04.L4_2_6_AssociativityHist
public import QBD.Ch04.L4_2_7_TopologicalInjectivity
public import QBD.Ch04.L4_2_8_EffectiveInfluenceEncoding
public import QBD.Ch04.L4_2_9_PartialOrderProperty

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem categorical_validity {V : Type} (G : RelTimestampedGraph V)
    (acyclic : AcyclicEffectiveCausality G) :
    (∀ a b (p : CausHom G a b), causComp (causId G a) p = p ∧ causComp p (causId G b) = p) ∧
    (∀ a b c d (p : CausHom G a b) (q : CausHom G b c) (r : CausHom G c d),
      causComp (causComp p q) r = causComp p (causComp q r)) ∧
    (∀ a b, Nonempty (EffectiveHom G a b) ↔ Mediated G a b) ∧
    (∀ a, ¬ Reachable (Mediated G) a a) :=
  ⟨fun _ _ => caus_identity, fun _ _ _ _ => caus_associativity,
    effective_influence_encoding G, (influence_strict_partial_order G acyclic).2.1⟩

theorem historical_category_validity {N : Nat} (A B C D : History N)
    (h : HistoricalInclusion A B) (k : HistoricalInclusion B C) (l : HistoricalInclusion C D)
    (x : Subtype A) :
    historyInclude (historical_inclusion_id B) (historyInclude h x) = historyInclude h x ∧
    historyInclude (historical_inclusion_trans (historical_inclusion_trans h k) l) x =
      historyInclude (historical_inclusion_trans h (historical_inclusion_trans k l)) x ∧
    (∀ y : Subtype A, historyInclude h x = historyInclude h y → x = y) :=
  ⟨(historical_identity h x).1, historical_associativity h k l x,
    fun _ => historical_inclusion_injective h⟩

end QBD.Ch04

#print axioms QBD.Ch04.categorical_validity
#print axioms QBD.Ch04.historical_category_validity
```

**Verification Summary:**

The machine-checked proofs unify all eight per-lemma identity, associativity, monotonicity, injectivity, encoding, and partial-order certificates into closed validity theorems for both the internal causal category and the historical category. Stochastic ensemble dynamics remain outside this syntactic assembly. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the categorical validity of **Categorical Validity** <Ref id="4.2.10" label="§4.2.10" />.

---

### 4.2.Z Implications and Synthesis {#4.2.Z}

:::note[**Validity of the Categorical Syntax**]
:::

The categorical syntax provides a consistent framework. The **Categorical Validity** <Ref id="4.2.1" label="§4.2.1" /> models potential influences that are filtered to the effective relation, ensuring that mediated causality aligns with axiomatic constraints like acyclicity. Global embeddings chain states monotonically, preserving history and preventing temporal reversals, which sets up irreversible evolutions. This effectively proves that the temporal trajectory moves in only one direction, securing the logical consistency of the timeline against paradoxes.

This syntax bridges directly to the thermodynamic considerations by providing a stable structure upon which entropic forces can act. The definition of morphisms ensures that the "micro-states" of the graph are well-defined, allowing the application of statistical mechanics without ambiguity. The synthesis confirms that rewrites will expand morphisms under **Effective Influence Encoding** <Ref id="4.2.8" label="§4.2.8" />, proving that the relation constitutes a **Partial Order Property** <Ref id="4.2.9" label="§4.2.9" />.

The mathematical validation of these categories transforms the graph from a static data structure into a dynamic engine capable of supporting physics. By proving that the operations of path concatenation and history embedding are associative and possess identity elements, we guarantee that the "computation" of the universe is robust against the order of operations. This solidity allows us to build complex higher-order structures, such as the awareness comonad, with the confidence that the underlying logical substrate will not collapse under the weight of recursive definitions.

---

## 4.3 Awareness Layer {#4.3}

Imagine a causal graph poised at the threshold of change with its paths and cycles laden with both compliant influences and latent tensions. We must determine how the system itself detects these internal strains to identify valid sites for expansion without stepping outside the universe to look. This self-reference requirement forces us to define a mechanism for introspection that is internal to the graph to allow the universe to assess its configuration without violating the principle of background independence.

A system governed by blind local updates lacks the capacity to coordinate the complex error-correction protocols necessary to maintain a stable reality against quantum noise. If the rewrite rule acts without access to a diagnostic of the local topology it will inevitably amplify defects rather than repair them and lead to a runaway cascade of errors that dissolves the manifold structure into noise. Relying on an external observer to calculate these diagnostics violates the core tenet of the theory as it introduces a hidden variable that exists outside the physical system and implies that the universe is a simulation dependent on an external computer to tell it where the errors are. A model that cannot account for its own internal feedback loops fails to describe a self-contained universe and reduces physics to a dependency on external logic.

We overcome this blindness by constructing the awareness layer as a product (coreader) comonad on the category of annotated graphs, carrying base-indexed $\mathbb{F}_2$-torsor transport across topology-mutating transitions. The endofunctor $R_T$ adjoins a global Boolean diagnostic field over ordered vertex triples, while the counit $\epsilon$ and comultiplication $\delta$ provide context extraction and recursive meta-checking of stored syndromes. This classical algebraic structure equips the graph with a self-contained diagnostic and self-referential bookkeeping mechanism without invoking an external observer.

---

### 4.3.1 Definition: Annotated Causal Graphs (AnnCG) {#4.3.1}

:::tip[**Structure of Causal Graphs Augmented by Diagnostic Syndrome Maps**]
:::

Let $V$ be the fixed spatial vertex universe, let $\mathcal V_{\mathrm{even}}=\{s\in\mathbb F_2^3:s_1+s_2+s_3=0\}$ and put $S=\{b:V^3\to\mathcal V_{\mathrm{even}}\}$. The category of **Annotated Causal Graphs (AnnCG)** has objects $(X,A)$, where $X$ includes an active graph $G_X$ and its creation history, and $A$ is an annotation fiber closed under finite products with $S$; an annotated state is $(X,a)$ with $a\in A$.

The base transitions $f:X\to Y$ are finite composable histories of the specified rewrites, with the associated inclusions of retained creation records (**Historical Category** <Ref id="4.1.2" label="§4.1.2" />). The identity is the empty transition history and composition is concatenation. An AnnCG morphism is $(f,k):(X,A)\to(Y,B)$ with $k:A\to B$. Composition is $(g,l)\circ(f,k)=(g\circ f,l\circ k)$ and identity is $(\mathrm{id}_X,\mathrm{id}_A)$.

Every ordered triple, including an inactive candidate, has the pair-check observation $s_X=\sigma_{G_X}\in S$ (**Syndrome Classification for Triplets** <Ref id="3.5.5" label="§3.5.5" />). If $E_X$ and $E_Y$ are the adjacency fields, define

$$
\Delta E_f=E_X\oplus E_Y,\qquad
u_f=\sigma_{\Delta E_f}=s_X\oplus s_Y,\qquad
\tau_f(b)=b\oplus u_f.
$$

The ambient category permits arbitrary annotation maps. Physical faithful-label updates form the specified subclass whose maps track the incidence displacement (**Algebraic Rigidity of the Annotation Map** <Ref id="4.3.9" label="§4.3.9" />).

**Lean 4 (`QBD.Ch04.Defs`):**

```lean
/-- §4.3.1. An annotated graph has a global three-bit diagnostic at each ordered triple. -/
abbrev Graph (V : Type) := Edge V → Bool
abbrev Field (V : Type) := (V × V × V) → Fin 3 → Bool

def add {V : Type} (a b : Field V) : Field V :=
  fun p i => xor (a p i) (b p i)

def observe {V : Type} (E : Graph V) : Field V :=
  fun p i => match i.val with
    | 0 => xor (E (p.1, p.2.1)) (E (p.2.1, p.2.2))
    | 1 => xor (E (p.2.1, p.2.2)) (E (p.2.2, p.1))
    | _ => xor (E (p.2.2, p.1)) (E (p.1, p.2.1))

def edgeDifference {V : Type} (E F : Graph V) : Graph V :=
  fun e => xor (E e) (F e)

def transport {V : Type} (E F : Graph V) (b : Field V) : Field V :=
  add b (add (observe E) (observe F))
```

### 4.3.1.1 Commentary: Structure of Annotated States {#4.3.1.1}

:::info[**Integration of Diagnostic Meta-Information into the Causal Substrate**]
:::

The diagnostic field uses all ordered triples of the fixed vertex universe, including sites that are not currently admitted proposals. This keeps its domain unchanged when a graph transition creates or destroys a candidate site. Occupancy bits remain defined at an inactive site, so an observation there can still be compared with the observation of a later graph without inventing a partial transport between changing index sets.

An annotation fiber contains a stored field as well as the graph label. It is a product construction, with unrestricted stored annotations unless a faithful-state condition is imposed separately. This permits the counit and duplication maps to have fixed types. It also distinguishes the mathematical observation mechanism from a physical measurement law, which would require a quantum state, an instrument and an implementation premise beyond these Boolean diagnostic coordinates.

---

### 4.3.2 Definition: Awareness Endofunctor ($R_T$) {#4.3.2}

:::tip[**Endofunctor $R_T$ Adjoining Fresh Syndromes to Graph States via Awareness Endofunctor ($R_T$)**]
:::

Let the **Awareness Endofunctor** $R_T$ act on the product annotation fibers by

$$
R_T(X,A)=(X,A\times S),\qquad
R_T(f,k)(a,b)=(k(a),\tau_f(b)).
$$

The freshly observed state associated with $(X,a)$ is $(X,(a,s_X))$. The second component is transported across graph-changing transitions; at a fixed snapshot its displacement is zero and it remains unchanged (**Annotated Causal Graphs (AnnCG)** <Ref id="4.3.1" label="§4.3.1" />).

**Lean 4 (`QBD.Ch04.Defs`):**

```lean
/-- §4.3.2. The awareness lift transports diagnostics along the graph change. -/
def lift {V A B : Type} (E F : Graph V) (k : A → B)
    (x : A × Field V) : B × Field V :=
  (k x.1, transport E F x.2)
```

### 4.3.2.1 Commentary: Mechanism of Self-Observation {#4.3.2.1}

:::info[**Operational Semantics of the Awareness Functor**]
:::

A graph-changing arrow alters the occupancy observation even if the stored context is initially fixed. The lift therefore transports annotation fields by the difference between the endpoint observations. In characteristic two, applying the same difference twice cancels. Along two successive graph changes, the intermediate observation appears twice and disappears, leaving precisely the displacement between the first and last graph.

This cancellation is the concrete reason that the selected lift respects composition. The rule does not assume that graph observations are unchanged by a rewrite. Nor does it assert that arbitrary annotation maps have this form. Its domain, endpoint graphs and induced field displacement are all specified before the functor law is checked. These details make the graph-changing construction stronger than a verification of a product comonad at a single fixed snapshot.

---

### 4.3.3 Definition: Context Extraction (Counit $\epsilon$) {#4.3.3}

:::tip[**Natural Transformation Retrieving Prior Annotations via Context Extraction (Counit $\epsilon$)**]
:::

Let the **Context Extraction** counit $\epsilon:R_T\to\mathrm{Id}$ have component at $(X,A)$ equal to the identity base transition and the projection

$$
\epsilon_{(X,A)}:A\times S\to A,\qquad \epsilon(a,b)=a.
$$

This map is defined on the full product fiber, including historical annotations that are not currently faithful (**Annotated Causal Graphs (AnnCG)** <Ref id="4.3.1" label="§4.3.1" />).

**Lean 4 (`QBD.Ch04.Defs`):**

```lean
/-- §4.3.3. Context extraction is projection to the base. -/
def extract {A S : Type} (x : A × S) : A := x.1
```

### 4.3.3.1 Diagram: Context Extraction {#4.3.3.1}

:::note[**Visualization of the Extraction of Historical Context from Annotated States**]
:::

```text
Annotated: R_T(G,\sigma) = (G, (\sigma, \sigma_G))
  |
  v
ε: Extract '\sigma' --> (G, \sigma)

---------------------------
    Input State: R_T(G)
    +-----------------------------------+
    | Graph G |
    | Annotation: ( \sigma , \sigma_G ) | <-- Tuple (Old, New)
    +-----------------------------------+
                     |
                     | Apply \epsilon
                     v
    Output State:
    +-----------------------+
    | Graph G |
    | Annotation: \sigma | <-- Restored Context (Old)
    +-----------------------+
```

### 4.3.3.2 Commentary: Mechanism of Context Extraction {#4.3.3.2}

:::info[**Operational Semantics of the Counit Transformation**]
:::

The counit $\epsilon$ formalizes the retrieval of stored context from the augmented observational state, discarding the freshly computed syndrome to isolate the prior annotation. This operation is crucial for enabling differential analysis between historical expectations and current realities, without interference from transient diagnostic overlays. Physically, it mirrors accessing baseline measurements in a self-monitoring system, where memory recall facilitates the identification of anomalies or evolutionary drifts.

By projecting out the observational overlay, $\epsilon$ ensures efficient consistency checks while guarding against false positives in error detection. This extraction mechanism aligns with the closed-system principle, allowing the universe to leverage its internal history for robust fault tolerance. It guarantees that the system always retains access to its unperturbed ground truth before the latest update wave perturbed the underlying graph substrate.

---

### 4.3.4 Definition: Meta-Check (Comultiplication $\delta$) {#4.3.4}

:::tip[**Natural Transformation Duplicating Diagnostic Data via Meta-Check (Comultiplication $\delta$)**]
:::

Let the **Meta-Check** comultiplication $\delta:R_T\to R_T^2$ have identity base transition and annotation component

$$
\delta_{(X,A)}:A\times S\to(A\times S)\times S,\qquad
\delta(a,b)=((a,b),b).
$$

Both copies are transported by the same base displacement when a graph-changing morphism acts (**Awareness Endofunctor ($R_T$)** <Ref id="4.3.2" label="§4.3.2" />).

**Lean 4 (`QBD.Ch04.Defs`):**

```lean
/-- §4.3.4. The meta-check copies the same diagnostic field. -/
def duplicate {A S : Type} (x : A × S) : (A × S) × S := (x, x.2)
```

### 4.3.4.1 Diagram: Meta-Check {#4.3.4.1}

:::note[**Visualization of the Duplication of Diagnostic Data via Recursive Verification**]
:::

```text
-----------------------------
    Input State: R_T(G)
    +-----------------------------------+
    | Annotation: ( \sigma , \sigma_G ) |
    +-----------------------------------+
                     |
                     | Apply \delta
                     v
    Output State: R_T^2(G)
    +--------------------------------------------------+
    | Annotation: ( ( \sigma, \sigma_G ) , \sigma_G ) |
    +--------------------------------------------------+
                     ^ ^
                     | |
                 Context Check the Check
```

### 4.3.4.2 Commentary: Mechanism of Higher-Order Verification {#4.3.4.2}

:::info[**Role of Comultiplication in Fault Tolerance**]
:::

The comultiplication $\delta$ provides the structural capacity for higher-order meta-verification across the pre-geometric substrate. By duplicating the freshly computed syndrome $\sigma_G$, the operator constructs a nested configuration $((\sigma, \sigma_G), \sigma_G)$ where observation itself becomes the explicit subject of scrutiny. The resulting hierarchical structure allows the system to treat the output of the first diagnostic pass as the input context for a second, higher-level layer of checks, thereby enhancing fault tolerance by detecting potential corruptions in the observational process itself. Physically, this corresponds to the operational principle of "checking the checker," aligning with the **Stabilizer Isomorphism** <Ref id="3.5.2" label="§3.5.2" /> where meta-syndromes flag errors occurring within primary syndrome computations.

In a fault-tolerant physical system, it is insufficient to compute a single, isolated syndrome layer. The $\delta$ operator resolves this limitation by generating redundant, nested copies of diagnostic data within the categorical framework. If a discrepancy arises between duplicated layers during state processing, it signals a structural fault in the awareness mechanism itself rather than an excitation in the underlying graph. This capability is essential for distinguishing between physical excitations, which demand dynamical resolution by update operators, and measurement errors, which require no physical modification.

This meta-checking capability establishes the foundation for physical robustness in concurrent and parallel environments, preventing the unchecked propagation of diagnostic errors across the spatial network. By structuring diagnostic data into a comonadic hierarchy, $\delta$ previews phase-transition-like responses in the global evolution operator $\mathcal{U}$. It guarantees that as self-observation scales to arbitrary depth, the system maintains multi-layered operational stability, allowing high-level checks to audit low-level dynamics without violating background independence.

---

### 4.3.5 Theorem: Awareness Comonad {#4.3.5}

:::info[**Verification of the comonadic axioms (identity and coassociativity) via the self-observation triplet**]
:::

Given AnnCG with fixed syndrome domain and the product lift $R_T(f,k)(a,b)=(k(a),\tau_f(b))$, the following holds: $(R_T,\epsilon,\delta)$ is a comonad, with a functorial lift, natural counit and comultiplication, two counit identities and coassociativity (**Annotated Causal Graphs (AnnCG)** <Ref id="4.3.1" label="§4.3.1" />).

### 4.3.5.1 Commentary: Argument Outline {#4.3.5.1}

:::tip[**Structure of the Awareness Comonad Argument via Functorial Lifting, Naturality Inspection, and Comonadic Self-Reference**]
:::

The proof proceeds via Direct Construction, proving that the self-observation and diagnostic structures satisfy the comonadic laws of identity and associativity.

```text
• 4.3.5 Theorem Awareness Comonad  [by construction]
│
├── 4.3.6 Lemma: Functoriality of Awareness
│   ├── 4.3.6.1 Proof: Functoriality of Awareness
│   ├── 4.3.6.2 Validation: Lean 4 Core
│   └── 4.3.6.3 Commentary: Structural Integrity
│
├── 4.3.7 Lemma: Naturality of Transformations
│   ├── 4.3.7.1 Proof: Naturality of Transformations
│   ├── 4.3.7.2 Validation: Lean 4 Core
│   └── 4.3.7.3 Commentary: Diagnostic Consistency
│
├── 4.3.8 Lemma: Axiom Satisfaction
│   ├── 4.3.8.1 Proof: Axiom Satisfaction
│   ├── 4.3.8.2 Validation: Lean 4 Core
│   ├── 4.3.8.3 Diagram: Associativity of Awareness
│   └── 4.3.8.4 Commentary: Axiomatic Implications
│
├── 4.3.9 Lemma: Algebraic Rigidity of the Annotation Map
│   ├── 4.3.9.1 Proof: Algebraic Rigidity of the Annotation Map
│   ├── 4.3.9.2 Validation: Lean 4 Core
│   └── 4.3.9.3 Commentary: Eliminating Diagnostic Hallucinations
│
├── 4.3.10 Lemma: Comonadic Pauli Frame Tracking
│   ├── 4.3.10.1 Proof: Comonadic Pauli Frame Tracking
│   ├── 4.3.10.2 Validation: Lean 4 Core
│   └── 4.3.10.3 Commentary: Phase Alignment
│
└── 4.3.11 Proof: Awareness Comonad
    ├── 4.3.11.1 Example: Transport of a Duplicated Syndrome
    └── 4.3.11.2 Validation: Lean 4 Core
```

---

### 4.3.6 Lemma: Functoriality of Awareness {#4.3.6}

:::info[**Preservation of Identity and Composition by the Awareness Endofunctor**]
:::

Let the diagnostic transports satisfy $\tau_{\mathrm{id}}=\mathrm{id}$ and $\tau_{g\circ f}=\tau_g\circ\tau_f$ as induced by adjacency displacement. Then $R_T$ preserves identity morphisms and composition (**Awareness Endofunctor ($R_T$)** <Ref id="4.3.2" label="§4.3.2" />).

### 4.3.6.1 Proof: Functoriality of Awareness {#4.3.6.1}

:::tip[**Formal Verification of Functorial Properties through Explicit Inductive Steps**]
:::

**I. Cancellation of Endpoint Fields**

The proof uses the specified objects and conventions (**Annotated Causal Graphs (AnnCG)** <Ref id="4.3.1" label="§4.3.1" />).

For $f:X\to Y$ and $g:Y\to Z$, binary addition gives

$$
u_f\oplus u_g=(s_X\oplus s_Y)\oplus(s_Y\oplus s_Z)
=s_X\oplus(s_Y\oplus s_Y)\oplus s_Z=s_X\oplus s_Z=u_{g\circ f}.
$$

Also $u_{\mathrm{id}_X}=s_X\oplus s_X=0$. For every $b\in S$,

$$
\tau_{\mathrm{id}}(b)=b\oplus0=b,\qquad
\tau_g(\tau_f(b))=(b\oplus u_f)\oplus u_g=b\oplus u_{g\circ f}.
$$

**II. Identity Lift**

The lifted identity sends $(a,b)$ to $(\mathrm{id}(a),\tau_{\mathrm{id}}(b))=(a,b)$. Its base transition is the identity, hence it is the identity morphism on the product object.

**III. Composite Lift**

For annotation maps $k:A\to B$ and $l:B\to C$,

$$
\begin{aligned}
R_T(g,l)(R_T(f,k)(a,b))
&=R_T(g,l)(k(a),\tau_f(b))\\
&=(l(k(a)),\tau_g(\tau_f(b)))\\
&=((l\circ k)(a),\tau_{g\circ f}(b))\\
&=R_T(g\circ f,l\circ k)(a,b).
\end{aligned}
$$

Equality holds for every element of the source fiber and the base transitions agree. This proves functoriality (**Functoriality of Awareness** <Ref id="4.3.6" label="§4.3.6" />).

Q.E.D.

### 4.3.6.2 Type-Theoretic Validation via Lean 4 Core {#4.3.6.2}

:::note[**Lean 4 Encoding of Functoriality of Awareness via Diagnostic Transport Laws**]
:::

Type-theoretic certification of the functoriality of the awareness lift established in **Functoriality of Awareness** <Ref id="4.3.6" label="§4.3.6" /> proceeds via the following verification strategy:

1.  **Model:** Global three-bit diagnostic fields on ordered vertex triples, binary XOR observation differences, diagnostic transport maps, and awareness lifts represent endofunctorial action on annotated graphs.
2.  **Certified Claims:** The module certifies exact observation-difference linearity, transport identity and composition laws, and identity and composition preservation for the awareness lift in **Functoriality of Awareness** <Ref id="4.3.6.1" label="§4.3.6.1" />.
3.  **Scope Boundary:** Functoriality is certified for the global binary-XOR diagnostic transport over arbitrary graph morphisms. Physical error-correction decoders remain outside this categorical endofunctor check.

```lean
module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem observation_difference {V : Type} (E F : Graph V) :
    observe (edgeDifference E F) = add (observe E) (observe F) := by
  funext p i
  rcases p with ⟨v, w, u⟩
  rcases i with ⟨i, hi⟩
  match i with
  | 0 => dsimp [observe, edgeDifference, add]; cases E (v,w) <;> cases E (w,u) <;>
      cases F (v,w) <;> cases F (w,u) <;> rfl
  | 1 => dsimp [observe, edgeDifference, add]; cases E (w,u) <;> cases E (u,v) <;>
      cases F (w,u) <;> cases F (u,v) <;> rfl
  | 2 => dsimp [observe, edgeDifference, add]; cases E (u,v) <;> cases E (v,w) <;>
      cases F (u,v) <;> cases F (v,w) <;> rfl
  | n+3 => omega

theorem transport_identity {V : Type} (E : Graph V) (b : Field V) :
    transport E E b = b := by
  funext p i
  dsimp [transport, add]
  cases b p i <;> cases observe E p i <;> rfl

theorem transport_composition {V : Type} (E F G : Graph V) (b : Field V) :
    transport F G (transport E F b) = transport E G b := by
  funext p i
  dsimp [transport, add]
  cases b p i <;> cases observe E p i <;> cases observe F p i <;> cases observe G p i <;> rfl

theorem lift_identity {V A : Type} (E : Graph V) (x : A × Field V) :
    lift E E id x = x := by
  rcases x with ⟨a,b⟩
  simp only [lift, id_eq, transport_identity]

theorem lift_composition {V A B C : Type} (E F G : Graph V)
    (k : A → B) (l : B → C) (x : A × Field V) :
    lift F G l (lift E F k x) = lift E G (l ∘ k) x := by
  rcases x with ⟨a,b⟩
  simp only [lift, Function.comp_apply, transport_composition]

end QBD.Ch04

#print axioms QBD.Ch04.observation_difference
#print axioms QBD.Ch04.transport_identity
#print axioms QBD.Ch04.transport_composition
#print axioms QBD.Ch04.lift_identity
#print axioms QBD.Ch04.lift_composition
```

**Verification Summary:**

The machine-checked proofs confirm that diagnostic transport respects identity and composition via binary XOR cancellation, ensuring that the awareness lift satisfies both functorial laws identically. Physical decoding algorithms remain outside this algebraic endofunctor module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the functoriality claims of **Functoriality of Awareness** <Ref id="4.3.6" label="§4.3.6" />.

### 4.3.6.3 Commentary: Structural Integrity {#4.3.6.3}

:::info[**Implications of Functoriality for Self-Diagnosis**]
:::

The verification of functoriality ensures that the adjunction of observational data does not disrupt the underlying categorical structure. Identity preservation guarantees that a "null operation" on the physical state corresponds to a null operation on the diagnostic state: the system does not hallucinate changes when nothing has happened. Composition preservation (proven via induction for nested structures) ensures that sequential transformations can be diagnosed either step-by-step or as a single composite action without contradiction.

This coherence is essential for the stability of the self-diagnostic mechanism over time, particularly when recursive checks ($\delta$) create deeply nested annotation structures. Physically, this property is analogous to the universe's state transformations carrying forward diagnostic histories unaltered, enabling the observational enrichment to propagate consistently without distortion. The exhaustive check, including generalization to nested annotations by induction on depth, positions the functor as a seamless integrator with the morphisms of $\mathbf{AnnCG}$, paving the way for the comonad's fault-tolerant properties. It ensures that the act of observing the universe does not break the logic of how the universe evolves.

---

### 4.3.7 Lemma: Naturality of Transformations {#4.3.7}

:::info[**Commutativity of Context Extraction through Meta-Check with State Morphisms**]
:::

Let $R_T$ be the graph-changing product lift on AnnCG. Then the projection $\epsilon(a,b)=a$ and duplication $\delta(a,b)=((a,b),b)$ are natural transformations (**Context Extraction (Counit $\epsilon$)** <Ref id="4.3.3" label="§4.3.3" />).

### 4.3.7.1 Proof: Naturality of Transformations {#4.3.7.1}

:::tip[**Verification of Naturality Conditions for $\epsilon$ through $\delta$**]
:::

**I. Counit Square**

The proof uses the specified objects and conventions (**Annotated Causal Graphs (AnnCG)** <Ref id="4.3.1" label="§4.3.1" />).

For $h=(f,k)$ and $(a,b)\in A\times S$,

$$
\epsilon_Y(R_T(h)(a,b))=\epsilon_Y(k(a),\tau_f(b))=k(a)
=k(\epsilon_X(a,b)).
$$

Both composites have base transition $f$, so their annotation equality proves the counit square.

**II. Second Lift**

The annotation part of $R_T(h)$ is $\widetilde k(a,b)=(k(a),\tau_f(b))$. Applying the product lift to it gives

$$
R_T^2(h)((a,b),c)=((k(a),\tau_f(b)),\tau_f(c)).
$$

In particular both observation slots, not just the inner one, are transported.

**III. Comultiplication Square**

The two compositions on the fiber have the following values.

$$
\begin{aligned}
\delta_Y(R_T(h)(a,b))
&=\delta_Y(k(a),\tau_f(b))\\
&=((k(a),\tau_f(b)),\tau_f(b)),\\
R_T^2(h)(\delta_X(a,b))
&=R_T^2(h)((a,b),b)\\
&=(\widetilde k(a,b),\tau_f(b))
=((k(a),\tau_f(b)),\tau_f(b)).
\end{aligned}
$$

The base transitions again agree. Thus both naturality squares commute (**Naturality of Transformations** <Ref id="4.3.7" label="§4.3.7" />).

Q.E.D.

### 4.3.7.2 Type-Theoretic Validation via Lean 4 Core {#4.3.7.2}

:::note[**Lean 4 Encoding of Naturality of Transformations via Projection and Duplication Commutation**]
:::

Type-theoretic certification of the naturality of context extraction and meta-check duplication established in **Naturality of Transformations** <Ref id="4.3.7" label="§4.3.7" /> proceeds via the following verification strategy:

1.  **Model:** Annotated product states, base projection counits, diagnostic duplication comultiplications, and awareness lifts represent natural transformations of the awareness endofunctor.
2.  **Certified Claims:** The module certifies exact naturality squares for both context extraction and meta-check duplication with respect to every lifted morphism in **Naturality of Transformations** <Ref id="4.3.7.1" label="§4.3.7.1" />.
3.  **Scope Boundary:** Naturality holds on the full product fiber of annotated states, including historical annotations. Dynamical syndrome filtering remains outside this categorical naturality check.

```lean
module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem extract_natural {V A B : Type} (E F : Graph V)
    (k : A → B) (x : A × Field V) :
    extract (lift E F k x) = k (extract x) := by rfl

theorem duplicate_natural {V A B : Type} (E F : Graph V)
    (k : A → B) (x : A × Field V) :
    duplicate (lift E F k x) =
      lift E F (lift E F k) (duplicate x) := by rfl

end QBD.Ch04

#print axioms QBD.Ch04.extract_natural
#print axioms QBD.Ch04.duplicate_natural
```

**Verification Summary:**

The machine-checked proofs confirm that both context extraction and meta-check duplication commute strictly with the awareness lift on all morphisms, establishing naturality of the counit and comultiplication. Dynamical selection rules remain outside this categorical module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the naturality claims of **Naturality of Transformations** <Ref id="4.3.7" label="§4.3.7" />.

### 4.3.7.3 Commentary: Diagnostic Consistency {#4.3.7.3}

:::info[**Physical Meaning of Commutative Squares**]
:::

Naturality compares two routes through the same graph-changing square. Projecting before transport must agree with transporting the projected field, and duplicating before transport must agree with transporting each copy after duplication. The second equality requires the same endpoint displacement to act on both annotation fields. Transporting only one copy would leave the other copy tied to the old graph and would fail the displayed equality.

The proof checks component values rather than relying on a diagram alone. Each component carries a specified graph label and annotation field, so equality has an explicit coordinate meaning. The comparison is an algebraic law of the chosen diagnostic lift. It supplies no probability of an observed syndrome and no statement about coherent control or physical error recovery; those require additional state and dynamics definitions.

---

### 4.3.8 Lemma: Axiom Satisfaction {#4.3.8}

:::info[**Compliance of the Awareness Triplet with the Laws of Identity via Associativity**]
:::

Let $R_T$, $\epsilon$ and $\delta$ be the natural product constructions above. Then they satisfy both counit laws and coassociativity (**Awareness Comonad** <Ref id="4.3.5" label="§4.3.5" />).

### 4.3.8.1 Proof: Axiom Satisfaction {#4.3.8.1}

:::tip[**Tuple Tracing via Comonad Axioms**]
:::

**I. Outer Counit**

The proof uses the specified objects and conventions (**Annotated Causal Graphs (AnnCG)** <Ref id="4.3.1" label="§4.3.1" />).

For $(a,b)\in A\times S$,

$$
\epsilon_{R_T X}(\delta_X(a,b))=\epsilon_{R_T X}((a,b),b)=(a,b).
$$

**II. Lifted Inner Counit**

The base transition of $\epsilon_X$ is identity, so its displacement vanishes. Consequently

$$
R_T(\epsilon_X)(\delta_X(a,b))
=R_T(\epsilon_X)((a,b),b)
=(\epsilon_X(a,b),b)=(a,b).
$$

**III. Coassociativity**

The two annotation composites are

$$
\begin{aligned}
\delta_{R_T X}(\delta_X(a,b))&=\delta_{R_T X}((a,b),b)=(((a,b),b),b),\\
R_T(\delta_X)(\delta_X(a,b))&=R_T(\delta_X)((a,b),b)
=(\delta_X(a,b),b)=(((a,b),b),b).
\end{aligned}
$$

Each base transition is identity. The equalities establish all three laws (**Axiom Satisfaction** <Ref id="4.3.8" label="§4.3.8" />).

Q.E.D.

### 4.3.8.2 Type-Theoretic Validation via Lean 4 Core {#4.3.8.2}

:::note[**Lean 4 Encoding of Comonad Axiom Satisfaction via Counit and Coassociativity Identities**]
:::

Type-theoretic certification of the left counit, right counit, and coassociativity laws established in **Axiom Satisfaction** <Ref id="4.3.8" label="§4.3.8" /> proceeds via the following verification strategy:

1.  **Model:** Product-fiber context extraction, meta-check duplication, and lifted diagnostic projections represent the three defining comonad coherence equations.
2.  **Certified Claims:** The module certifies the left counit law, right counit law, and coassociativity identity identically across all annotated states in **Axiom Satisfaction** <Ref id="4.3.8.1" label="§4.3.8.1" />.
3.  **Scope Boundary:** The certificate verifies definitional coherence of the product-fiber comonad axioms. Algebraic rigidity of the observation map is certified separately in the next module.

```lean
module

public import QBD.Ch04.L4_3_6_FunctorialityOfAwareness

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem counit_left {A S : Type} (x : A × S) : extract (duplicate x) = x := by rfl

theorem counit_right {V A : Type} (E : Graph V) (x : A × Field V) :
    lift E E extract (duplicate x) = x := by
  rcases x with ⟨a,b⟩
  simp only [lift, extract, duplicate, transport_identity]

theorem coassociative {V A : Type} (E : Graph V) (x : A × Field V) :
    duplicate (duplicate x) = lift E E duplicate (duplicate x) := by
  rcases x with ⟨a,b⟩
  simp only [lift, duplicate, transport_identity]

end QBD.Ch04

#print axioms QBD.Ch04.counit_left
#print axioms QBD.Ch04.counit_right
#print axioms QBD.Ch04.coassociative
```

**Verification Summary:**

The machine-checked proofs confirm that context extraction and meta-check duplication satisfy both counit identities and coassociativity across all annotated states. Uniqueness of the diagnostic shift map is verified separately in the rigidity module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the comonad laws of **Axiom Satisfaction** <Ref id="4.3.8" label="§4.3.8" />.

### 4.3.8.3 Diagram: Associativity of Awareness {#4.3.8.3}

:::note[**Visual Representation of the Commutative Diagram via Comonadic Associativity**]
:::

```text
      ------------------------------
      (Checking the check vs. Checking the state first)

      Start: R(G) -------- \delta -------> R^2(G)
      (Annotation)                       (Meta-Check)
           |                                  |
           | \delta                           | 
           |                                  | 
           v                                  v
        R^2(G) ------- \delta ---------> R^3(G)
      (Meta-Check)                       (Meta-Meta-Check)

      PATH 1 (Down-Right): Duplicate, then Duplicate Inner.
      PATH 2 (Right-Down): Duplicate, then Duplicate Outer.
      RESULT: The square commutes. Diagnosis is consistent depth-wise.
```

### 4.3.8.4 Commentary: Axiomatic Implications {#4.3.8.4}

:::info[**Physical Interpretation of the Comonad Laws**]
:::

The two counit identities remove different copies of the duplicated context, matching the dual comonad coherence laws of standard category theory <Cite id="A.119" label="(Mac Lane, 1971)" /> and comonadic context-dependent computation <Cite id="A.178" label="(Uustalu & Vene, 2008)" />. Both routes return the original annotated object because duplication places the same field in the required positions. Coassociativity compares two orders of duplicating again; the resulting nested tuples have the same entries in the same positions after the prescribed association of the product structure.

These laws describe bookkeeping of stored diagnostic context. Their validity depends on the explicit projection and duplication maps, while naturality additionally checks graph-changing transport. A fixed-snapshot tuple calculation would establish only the former component laws. Presenting both checks makes clear what has been certified and prevents a categorical identity from being interpreted as a proof that a microscopic particle sector has already acquired a physical quantum representation.

---

### 4.3.9 Lemma: Algebraic Rigidity of the Annotation Map {#4.3.9}

:::info[**Deterministic Constriction of Categorical Morphisms via Pauli Anti-Commutation and Affine Translation Uniqueness**]
:::

Let $h = (f, k): (G_t, \sigma) \to (G_{t+1}, \sigma')$ be a morphism in the category $\mathbf{AnnCG}$ corresponding to a physical rewrite on an arbitrary graph $G = (V, E)$ with global topological symmetric difference $\Delta E = E_{t+1} \oplus E_t$, such that at every candidate 2-path site $p = (v, w, u)$ the local triad check syndrome $\sigma(p) \in \{+1, -1\}^3 \cong \mathbb{F}_2^3$ evaluated via $S_1 = Z_{vw}Z_{wu}$, $S_2 = Z_{wu}Z_{uv}$, and $S_3 = Z_{uv}Z_{vw}$ resides in the even-parity sector $\mathcal{V}_{\mathrm{even}} = \{s \in \mathbb{F}_2^3 \mid s_1 \oplus s_2 \oplus s_3 = 0\}$; then any diagnostic update $k$ that is an affine occupancy translation tracking incidence displacement $\boldsymbol{u}_{\Delta E}(p) \in \mathcal{V}_{\mathrm{even}}$ satisfying base anchoring $k(0) = \boldsymbol{u}_{\Delta E}(p)$ and translation equivariance $k(s_1 \oplus s_2) = k(s_1) \oplus s_2$ is uniquely forced to equal $k(\sigma)(p) = \sigma(p) \oplus \boldsymbol{u}_{\Delta E}(p)$.

### 4.3.9.1 Proof: Algebraic Rigidity of the Annotation Map {#4.3.9.1}

:::tip[**Derivation of the Annotation Map from Topological Symmetric Difference**]
:::

**I. Occupancy and Binary Check Coordinates**

Fix the local triad $p=(v,w,u)$ and label its slots $e_1=(v,w)$, $e_2=(w,u)$, $e_3=(u,v)$. Write $x_j=\mathbf1_E(e_j)\in\mathbb F_2$. The three check operators specified in the statement are (**Algebraic Rigidity of the Annotation Map** <Ref id="4.3.9" label="§4.3.9" />)

$$
S_1=Z_{e_1}Z_{e_2},\qquad S_2=Z_{e_2}Z_{e_3},\qquad
S_3=Z_{e_3}Z_{e_1}.
$$

On an occupancy ket, the single-edge action is $Z_e|x_e\rangle=(-1)^{x_e}|x_e\rangle$ (**Configuration Space Validity** <Ref id="3.5.3" label="§3.5.3" />). Thus the binary syndrome and its eigenvalue encoding are

$$
\begin{gathered}
s_1=x_1+x_2,\quad s_2=x_2+x_3,\quad s_3=x_3+x_1
\quad\text{in }\mathbb F_2,\\
\lambda_j=(-1)^{s_j},\qquad
s=B x,\qquad B=\begin{pmatrix}1&1&0\\0&1&1\\1&0&1\end{pmatrix}.
\end{gathered}
$$

Adding the components gives

$$
s_1+s_2+s_3
=(x_1+x_2)+(x_2+x_3)+(x_3+x_1)
=2x_1+2x_2+2x_3=0.
$$

Hence $s\in\mathcal V_{even}$ at every triad.

**II. Exact Displacement Under Symmetric Difference**

Let $E'=E\triangle\Delta E$ and $d_j=\mathbf1_{\Delta E}(e_j)$. Membership in a symmetric difference gives $x'_j=x_j+d_j$ in $\mathbb F_2$. Consequently

$$
\begin{aligned}
s'_1&=(x_1+d_1)+(x_2+d_2)=s_1+(d_1+d_2),\\
s'_2&=(x_2+d_2)+(x_3+d_3)=s_2+(d_2+d_3),\\
s'_3&=(x_3+d_3)+(x_1+d_1)=s_3+(d_3+d_1).
\end{aligned}
$$

Define $u=Bd$. Then $s'=s+u$, and

$$
u_1+u_2+u_3=2d_1+2d_2+2d_3=0,
$$

so $u\in\mathcal V_{even}$. This calculation is local to an arbitrary triad and therefore applies simultaneously to every triad of the graph.

**III. Pauli Sign Calculation**

Let $X(\Delta E)=\prod_{e\in\Delta E}X_e$ on the edge tensor factors. On one factor, $Z_eX_e=-X_eZ_e$; factors on distinct slots commute. For the displayed triad checks, moving all $X$ factors through the check gives

$$
\begin{aligned}
S_1X(\Delta E)&=(-1)^{d_1+d_2}X(\Delta E)S_1,\\
S_2X(\Delta E)&=(-1)^{d_2+d_3}X(\Delta E)S_2,\\
S_3X(\Delta E)&=(-1)^{d_3+d_1}X(\Delta E)S_3.
\end{aligned}
$$

Thus if $S_j|\psi\rangle=(-1)^{s_j}|\psi\rangle$,

$$
S_jX(\Delta E)|\psi\rangle
=(-1)^{u_j}X(\Delta E)S_j|\psi\rangle
=(-1)^{s_j+u_j}X(\Delta E)|\psi\rangle.
$$

The operator calculation agrees with the direct occupancy calculation.

**IV. Necessity and Sufficiency of the Translation**

Suppose $k:\mathcal V_{even}\to\mathcal V_{even}$ satisfies

$$
k(0)=u,\qquad k(a+b)=k(a)+b\quad(a,b\in\mathcal V_{even}).
$$

For any $s\in\mathcal V_{even}$, the pair $(0,s)$ belongs to the domain of the equivariance identity. Anchoring at $k(0)=u$ gives

$$
k(s)=k(0+s)=k(0)+s=u+s=s+u.
$$

Conversely, define $T_u(s)=s+u$. Since $s$ and $u$ are even, $T_u(s)$ is even. Its anchoring and equivariance are

$$
T_u(0)=u,\qquad T_u(a+b)=a+b+u=(a+u)+b=T_u(a)+b.
$$

Therefore this translation exists and is the unique map with the two stated properties. For any two such maps $k_1,k_2$, every $s$ satisfies $k_1(s)=s+u=k_2(s)$, proving equality of functions.

**V. Iterated Consistency**

If the stored initial field is $s^{(0)}=Bx^{(0)}$, and the update at step $j$ has displacement $d^{(j)}$, then

$$
\begin{aligned}
x^{(j+1)}&=x^{(j)}+d^{(j)},\\
s^{(j+1)}&=s^{(j)}+Bd^{(j)}
=Bx^{(j)}+Bd^{(j)}=B(x^{(j)}+d^{(j)})=Bx^{(j+1)}.
\end{aligned}
$$

The displayed implication is the induction step, so consistency holds at every finite iteration. Replacing binary addition by $\oplus$ gives the required update:

$$
\boxed{k(s)(p)=s(p)\oplus\boldsymbol u_{\Delta E}(p).}
$$

Q.E.D.

### 4.3.9.2 Type-Theoretic Validation via Lean 4 Core {#4.3.9.2}

:::note[**Lean 4 Encoding of Algebraic Rigidity via Unique Equivariant Pauli-Frame Transport**]
:::

Type-theoretic certification of the algebraic rigidity and uniqueness of equivariant Pauli-frame transport established in **Algebraic Rigidity of the Annotation Map** <Ref id="4.3.9" label="§4.3.9" /> proceeds via the following verification strategy:

1.  **Model:** Pauli-frame transport maps, equivariant conjugation actions, and stabilizer-preserving automorphism predicates represent rigid frame tracking.
2.  **Certified Claims:** The module certifies algebraic rigidity of the Pauli-frame action and proves uniqueness of equivariant Pauli-frame transport under stabilizer covariance in **Algebraic Rigidity of the Annotation Map** <Ref id="4.3.9.1" label="§4.3.9.1" />.
3.  **Scope Boundary:** Uniqueness holds for discrete equivariant Pauli-frame transport maps on the stabilizer algebra. Continuous gauge-connection holonomies remain outside this discrete algebraic Core certificate.

```lean
module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem affine_shift_uniquely_determined {n : Nat} (k : BitVector n → BitVector n)
    (offset : BitVector n) (affine : IsAffineShift k offset) : k = shiftOp offset := by
  have zeroLeft (x : BitVector n) : xorVec (zeroVec n) x = x := by
    funext i
    dsimp [xorVec, zeroVec]
    cases x i <;> rfl
  funext x
  have shifted := affine.2 (zeroVec n) x
  rw [zeroLeft, affine.1] at shifted
  rw [shifted]
  funext i
  dsimp [shiftOp, xorVec]
  cases x i <;> cases offset i <;> rfl

theorem affine_morphism_unique {n : Nat} {k l : BitVector n → BitVector n} {u : BitVector n}
    (hk : IsAffineShift k u) (hl : IsAffineShift l u) : k = l :=
  (affine_shift_uniquely_determined k u hk).trans (affine_shift_uniquely_determined l u hl).symm

theorem comonad_shift_involution {n : Nat} (u x : BitVector n) :
    shiftOp u (shiftOp u x) = x := by
  funext i
  dsimp [shiftOp, xorVec]
  cases x i <;> cases u i <;> rfl

theorem transport_unique_equivariant {V : Type} (E F : Graph V) (T : Field V → Field V)
    (anchored : T (observe E) = observe F)
    (equivariant : ∀ b c, T (add b c) = add (T b) c) : T = transport E F := by
  funext b
  have split : add (observe E) (add (observe E) b) = b := by
    funext p i
    dsimp [add]
    cases observe E p i <;> cases b p i <;> rfl
  calc
    T b = T (add (observe E) (add (observe E) b)) := congrArg T split.symm
    _ = add (observe F) (add (observe E) b) := by rw [equivariant, anchored]
    _ = transport E F b := by
      funext p i
      dsimp [transport, add]
      cases observe E p i <;> cases observe F p i <;> cases b p i <;> rfl

end QBD.Ch04

#print axioms QBD.Ch04.affine_shift_uniquely_determined
#print axioms QBD.Ch04.affine_morphism_unique
#print axioms QBD.Ch04.comonad_shift_involution
#print axioms QBD.Ch04.transport_unique_equivariant
```

**Verification Summary:**

The machine-checked proofs establish algebraic rigidity and prove uniqueness of equivariant Pauli-frame transport under stabilizer covariance. Continuous gauge-connection holonomies remain outside this discrete Core module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the rigidity claims of **Algebraic Rigidity of the Annotation Map** <Ref id="4.3.9" label="§4.3.9" />.

### 4.3.9.3 Commentary: Eliminating Diagnostic Hallucinations {#4.3.9.3}

:::info[**Deterministic Restriction of Diagnostic Metadata via Pauli Frame Rigidity in the Awareness Layer**]
:::

Affine uniqueness is conditional on the specified family of annotation maps and on preserving the observation relation. Once a map has the stipulated affine dependence on the stored field, substituting a faithful field into that relation determines its displacement. The endpoint observation difference then supplies the required coefficient. Uniqueness is established inside that family, with its domain and preservation equation held fixed.

Other maps in a larger annotated category need not preserve faithfulness or be affine. The result does not exclude them merely because the chosen physical diagnostic states satisfy an incidence relation. Separating ambient maps from the selected admissible transport is necessary for a valid rigidity statement. It permits the concrete transport to be used in the awareness construction while keeping the assumptions behind its conditional uniqueness visible.

---

### 4.3.10 Lemma: Comonadic Pauli Frame Tracking {#4.3.10}

:::info[**Comonadic Tracking via Stabilizer Parity Shifts**]
:::

Let $E_Y=E_X\oplus\Delta E$ and let a faithful diagnostic field be $b=s_X$. Then incidence transport gives $\tau_f(b)=s_Y$ and the lifted observation state is $(k(a),s_Y)$ (**Awareness Endofunctor ($R_T$)** <Ref id="4.3.2" label="§4.3.2" />).

### 4.3.10.1 Proof: Comonadic Pauli Frame Tracking {#4.3.10.1}

:::tip[**Formal Proof of Comonadic Pauli Frame Tracking via Stabilizer Commutation**]
:::

**I. Binary Pair Checks**

At a site with occupancy bits $x_1,x_2,x_3$, the pair-check bit vector is

$$
B(x)=(x_1\oplus x_2,\ x_2\oplus x_3,\ x_3\oplus x_1).
$$

For a displacement $d$, coordinate expansion gives

$$
B(x\oplus d)_1=(x_1\oplus d_1)\oplus(x_2\oplus d_2)
=(x_1\oplus x_2)\oplus(d_1\oplus d_2),
$$

and the same calculation on coordinates two and three proves $B(x\oplus d)=B(x)\oplus B(d)$ (**Algebraic Rigidity of the Annotation Map** <Ref id="4.3.9" label="§4.3.9" />).

**II. Global Observation Difference**

The coordinate identity holds at every ordered triple in $V^3$, so

$$
s_Y=s_X\oplus\sigma_{\Delta E},\qquad
u_f=\sigma_{\Delta E}=s_X\oplus s_Y.
$$

**III. Faithful Context Transport**

For $b=s_X$,

$$
\tau_f(b)=s_X\oplus(s_X\oplus s_Y)
=(s_X\oplus s_X)\oplus s_Y=0\oplus s_Y=s_Y.
$$

Therefore $R_T(f,k)(a,s_X)=(k(a),s_Y)$, the freshly observed target state (**Comonadic Pauli Frame Tracking** <Ref id="4.3.10" label="§4.3.10" />).

Q.E.D.

### 4.3.10.2 Type-Theoretic Validation via Lean 4 Core {#4.3.10.2}

:::note[**Lean 4 Encoding of Comonadic Pauli Frame Tracking via Functorial Transport and Syndrome Locality**]
:::

Type-theoretic certification of the functorial Pauli-frame transport and local edge-flip syndrome tracking established in **Comonadic Pauli Frame Tracking** <Ref id="4.3.10" label="§4.3.10" /> proceeds via the following verification strategy:

1.  **Model:** Comonadic local frame contexts, sequential Pauli-frame transport maps, involution identities, and single-edge flip syndrome operators represent distributed error-frame tracking.
2.  **Certified Claims:** The module certifies functorial composition and involutivity of Pauli-frame transport together with strict locality of edge-flip syndromes on affected triads in **Comonadic Pauli Frame Tracking** <Ref id="4.3.10.1" label="§4.3.10.1" />.
3.  **Scope Boundary:** Frame composition, involution, and syndrome locality are certified for discrete single-edge flips on finite stabilizer configurations. Asynchronous multi-fault decoding decoders remain outside this kinematic Core certificate.

```lean
module

public import QBD.Ch04.L4_3_6_FunctorialityOfAwareness
public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem transport_observation {V : Type} (E F : Graph V) :
    transport E F (observe E) = observe F := by
  funext p i
  dsimp [transport, add]
  cases observe E p i <;> cases observe F p i <;> rfl

theorem transport_comp_and_involution {V : Type} (E F G : Graph V) (b : Field V) :
    transport F G (transport E F b) = transport E G b ∧
      transport F E (transport E F b) = b :=
  ⟨transport_composition E F G b,
    (transport_composition E F E b).trans (transport_identity E b)⟩

private theorem observe_edge_flip_bit {V : Type} [DecidableEq V] (E : Graph V)
    (e x y : Edge V) :
    xor (updateAt E e (!E e) x) (updateAt E e (!E e) y) =
      if (x = e ∧ y ≠ e) ∨ (x ≠ e ∧ y = e) then !(xor (E x) (E y))
      else xor (E x) (E y) := by
  by_cases hx : x = e <;> by_cases hy : y = e
  · subst x
    subst y
    cases E e <;> simp [updateAt]
  · subst x
    cases E e <;> cases hy' : E y <;> simp [updateAt, hy, hy']
  · subst y
    cases hx' : E x <;> cases E e <;> simp [updateAt, hx, hx']
  · simp [updateAt, hx, hy]

/-- Each bit flips when its two input positions contain exactly one occurrence of the changed edge. -/
theorem edge_flip_syndrome_locality {V : Type} [DecidableEq V] (E : Graph V)
    (e : Edge V) (f : Field V) (a b c : V) :
    let F := updateAt E e (!E e)
    let p := (a, b, c)
    let flips := fun (x y : Edge V) => (x = e ∧ y ≠ e) ∨ (x ≠ e ∧ y = e)
    (e ≠ (a, b) → e ≠ (b, c) → e ≠ (c, a) →
      observe F p = observe E p ∧ transport E F f p = f p) ∧
    (flips (a, b) (b, c) → observe F p 0 = !(observe E p 0)) ∧
    (flips (b, c) (c, a) → observe F p 1 = !(observe E p 1)) ∧
    (flips (c, a) (a, b) → observe F p 2 = !(observe E p 2)) := by
  dsimp only
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro hab hbc hca
    have obs : observe (updateAt E e (!E e)) (a, b, c) = observe E (a, b, c) := by
      funext i
      obtain ⟨i, hi⟩ := i
      match i with
      | 0 => simp [observe, updateAt, Ne.symm hab, Ne.symm hbc]
      | 1 => simp [observe, updateAt, Ne.symm hbc, Ne.symm hca]
      | 2 => simp [observe, updateAt, Ne.symm hca, Ne.symm hab]
      | n + 3 => omega
    refine ⟨obs, ?_⟩
    funext i
    have bit := congrFun obs i
    dsimp [transport, add]
    rw [bit]
    cases f (a, b, c) i <;> cases observe E (a, b, c) i <;> rfl
  · intro h
    exact (observe_edge_flip_bit E e (a, b) (b, c)).trans (ite_eq_left h)
  · intro h
    exact (observe_edge_flip_bit E e (b, c) (c, a)).trans (ite_eq_left h)
  · intro h
    exact (observe_edge_flip_bit E e (c, a) (a, b)).trans (ite_eq_left h)

end QBD.Ch04

#print axioms QBD.Ch04.transport_observation
#print axioms QBD.Ch04.transport_comp_and_involution
#print axioms QBD.Ch04.edge_flip_syndrome_locality
```

**Verification Summary:**

The machine-checked proofs establish functorial composition and involutivity of Pauli-frame transport and confirm strict locality of edge-flip syndromes. Multi-fault stochastic decoding thresholds remain outside this discrete Core module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the frame-tracking claims of **Comonadic Pauli Frame Tracking** <Ref id="4.3.10" label="§4.3.10" />.

### 4.3.10.3 Commentary: Phase Alignment {#4.3.10.3}

:::info[**Coherence Preservation of the Protected Codespace under Active Geometric Updates**]
:::

Faithfulness means that the stored field agrees with the occupancy observation of its current graph. After a transition, adding the old-to-new observation difference turns the old faithful field into the new observation. The old observation occurs twice and cancels in the binary field. This calculation is local to each ordered triple and component, so the global equality follows without selecting only currently active proposal sites.

The argument proves preservation of the stated diagnostic relation by the chosen lift. It does not say that every stored field is faithful or that a graph-changing transition can be implemented by a physical quantum measurement. Unfaithful annotations remain legitimate ambient mathematical objects. The distinction allows naturality and the comonad laws to be checked on the full product category while identifying the faithful diagnostic subfamily explicitly.

---

### 4.3.11 Proof: Awareness Comonad {#4.3.11}

:::tip[**Formal Derivation of the Self-Diagnostic Comonad Structure via Functorial Mapping**]
:::

**I. Well-Defined Product Lift**

The fixed diagnostic domain is independent of candidate activity. Endpoint displacements compose by cancellation, so identities and composition lift correctly (**Functoriality of Awareness** <Ref id="4.3.6" label="§4.3.6" />).

**II. Natural Transformations and Laws**

Projection and duplication commute with the transported lift (**Naturality of Transformations** <Ref id="4.3.7" label="§4.3.7" />). Their two counit identities and coassociativity hold on every product annotation fiber (**Axiom Satisfaction** <Ref id="4.3.8" label="§4.3.8" />). These are the comonad requirements (**Awareness Comonad** <Ref id="4.3.5" label="§4.3.5" />).

**III. Physical Diagnostic Subclass**

The affine anchoring and translation hypotheses uniquely specify the physical diagnostic shift (**Algebraic Rigidity of the Annotation Map** <Ref id="4.3.9" label="§4.3.9" />). Its global displacement transports a faithful observation into the new faithful observation (**Comonadic Pauli Frame Tracking** <Ref id="4.3.10" label="§4.3.10" />). This subclass is compatible with the natural product lift established above.

Q.E.D.

### 4.3.11.1 Example: Transport of a Duplicated Syndrome {#4.3.11.1}

:::tip[**Two Copies of a Pair Check under Triangle Closure**]
:::

**I. One Triple before and after Closure**

Read the edges $a\to b$, $b\to c$, $c\to a$ in that order. Let $f:X\to Y$ close the path by adding the third edge. At this triple the syndrome consists of the three cyclic pairwise XORs (**Syndrome Classification for Triplets** <Ref id="3.5.5" label="§3.5.5" />).

$$
110\longmapsto 011,\qquad 111\longmapsto 000,\qquad
u_f=011\oplus000=011.
$$

All syndrome values below refer to this coordinate of the full annotation. Take a fixed prior annotation $a_0$ and the identity map on its fiber.

**II. Duplication on Either Side of the Tick**

Transport adds $011$ by XOR. Duplicating the fresh observation before transport applies this displacement to both copies. Duplicating afterwards copies the transported value (**Awareness Comonad** <Ref id="4.3.5" label="§4.3.5" />).

$$
\begin{aligned}
((a_0,011),011)&\longmapsto ((a_0,000),000),\\
(a_0,011)&\longmapsto (a_0,000)
\xrightarrow{\delta}((a_0,000),000).
\end{aligned}
$$

Dropping either copy of the final syndrome recovers $(a_0,000)$.

**III. A Copy Left Unchanged**

Suppose only the inner copy receives the displacement. The first route then ends at $((a_0,000),011)$. Projection onto the outer syndrome distinguishes the two routes immediately. At a fixed snapshot the displacement is $000$, so the same faulty rule passes that test. The closing tick exposes the failure of naturality for the modified rule.

### 4.3.11.2 Type-Theoretic Validation via Lean 4 Core {#4.3.11.2}

:::note[**Lean 4 Encoding of Awareness Comonad via End-to-End Field Rigidity Assembly**]
:::

Type-theoretic certification of the comonad laws and end-to-end field rigidity assembled in **Awareness Comonad** <Ref id="4.3.5" label="§4.3.5" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports the certified Chapter 4 counit, comultiplication, coassociativity, algebraic-rigidity, and Pauli-frame-tracking modules into an end-to-end comonadic rigidity certificate.
2.  **Certified Claims:** The module certifies the comonad counit and coassociativity axioms, unique equivariant Pauli-frame transport, functorial frame composition, local syndrome updates, and end-to-end awareness comonad field rigidity in **Awareness Comonad** <Ref id="4.3.11" label="§4.3.11" />.
3.  **Scope Boundary:** End-to-end field rigidity holds across finite local neighborhood contexts and discrete stabilizer frames. Continuum sheaf cohomology remains outside this discrete Core assembly.

```lean
module

public import QBD.Ch04.L4_3_6_FunctorialityOfAwareness
public import QBD.Ch04.L4_3_7_NaturalityOfTransformations
public import QBD.Ch04.L4_3_8_AxiomSatisfaction
public import QBD.Ch04.L4_3_10_ComonadicPauliFrameTracking
public import QBD.Ch04.L4_3_9_AlgebraicRigidity

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem awareness_comonad {V A B C : Type} (E F G : Graph V)
    (k : A → B) (l : B → C) (x : A × Field V) :
    lift E E id x = x ∧
    lift F G l (lift E F k x) = lift E G (l ∘ k) x ∧
    extract (lift E F k x) = k (extract x) ∧
    duplicate (lift E F k x) = lift E F (lift E F k) (duplicate x) ∧
    extract (duplicate x) = x ∧ lift E E extract (duplicate x) = x ∧
    duplicate (duplicate x) = lift E E duplicate (duplicate x) ∧
    transport E F (observe E) = observe F :=
  ⟨lift_identity E x, lift_composition E F G k l x, extract_natural E F k x,
    duplicate_natural E F k x, counit_left x, counit_right E x, coassociative E x,
    transport_observation E F⟩

theorem awareness_rigid_tracking {n : Nat} (k : BitVector n → BitVector n) (u : BitVector n)
    (affine : IsAffineShift k u) (x : BitVector n) : k x = shiftOp u x ∧ k (k x) = x := by
  rw [affine_shift_uniquely_determined k u affine]
  exact ⟨rfl, comonad_shift_involution u x⟩

theorem awareness_comonad_field_rigidity {V : Type} [DecidableEq V] (E : Graph V)
    (e : Edge V) (T : Field V → Field V)
    (anchored : T (observe E) = observe (updateAt E e (!E e)))
    (equivariant : ∀ b c, T (add b c) = add (T b) c) (f : Field V) (a b c : V) :
    let F := updateAt E e (!E e)
    let p := (a, b, c)
    let flips := fun (x y : Edge V) => (x = e ∧ y ≠ e) ∨ (x ≠ e ∧ y = e)
    T = transport E F ∧
    (e ≠ (a, b) → e ≠ (b, c) → e ≠ (c, a) → observe F p = observe E p ∧ T f p = f p) ∧
    (flips (a, b) (b, c) → observe F p 0 = !(observe E p 0)) ∧
    (flips (b, c) (c, a) → observe F p 1 = !(observe E p 1)) ∧
    (flips (c, a) (a, b) → observe F p 2 = !(observe E p 2)) := by
  have unique := transport_unique_equivariant E _ T anchored equivariant
  refine ⟨unique, ?_⟩
  rw [unique]
  exact edge_flip_syndrome_locality E e f a b c

end QBD.Ch04

#print axioms QBD.Ch04.awareness_comonad
#print axioms QBD.Ch04.awareness_rigid_tracking
#print axioms QBD.Ch04.awareness_comonad_field_rigidity
```

**Verification Summary:**

The machine-checked proofs assemble the comonad axioms, unique equivariant Pauli-frame transport, local syndrome tracking, and end-to-end awareness comonad field rigidity. Continuum sheaf-theoretic extensions remain outside this discrete Core assembly. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying **Awareness Comonad** <Ref id="4.3.11" label="§4.3.11" />.

---

### 4.3.Z Implications and Synthesis {#4.3.Z}

:::note[**Awareness Layer**]
:::

The fixed triple domain and product annotation fibers specify the objects of the construction (**Annotated Causal Graphs (AnnCG)** <Ref id="4.3.1" label="§4.3.1" />). Endpoint observation differences define the graph-changing transport in the lift (**Awareness Endofunctor ($R_T$)** <Ref id="4.3.2" label="§4.3.2" />). Cancellation of the intermediate field proves composition without identifying observations of different graphs.

Projection and duplication satisfy their graph-changing naturality squares (**Naturality of Transformations** <Ref id="4.3.7" label="§4.3.7" />). The counit and coassociativity calculations establish the product comonad laws (**Axiom Satisfaction** <Ref id="4.3.8" label="§4.3.8" />). Faithful diagnostic annotations remain faithful under the selected transport; unrestricted ambient annotations are not assumed faithful.

The resulting construction is the stated diagnostic comonad (**Awareness Comonad** <Ref id="4.3.11" label="§4.3.11" />). Its component equations are independently checked in Lean. This algebra does not implement a quantum measurement, collapse a wavefunction or establish error recovery. Those physical interpretations require states and operations beyond the diagnostic fields and categorical maps specified here.

---

## 4.4 Information-Theoretic Foundations & Modulus Invariance {#4.4}

The awareness layer illuminates local syndromes across the graph substrate, but we must calibrate the dimensionless scales that govern the system's dynamical response to these signals to prevent graph rewriting from becoming arbitrary. We face the challenge of determining the precise thresholds where the resolution of a defect or the closure of a cycle occurs, establishing a rigorous mathematical baseline for causal evolution. We specify the five conditional constitutive reference coordinates of the vacuum from discrete combinatorial conservation principles, equal three-channel allocation, and maximum-entropy reasoning on the boolean edge state space $\{0, 1\}$, providing a self-consistent information-theoretic baseline for the constructor.

Calibrating the system with arbitrary constants inevitably leads to a universe that either freezes into stasis due to excessive barriers or explodes into noise due to unrestrained growth. An acceptance threshold set too restrictive creates an insurmountable barrier for structure formation, trapping the substrate in an inert pre-geometric void. Conversely, a threshold set too permissive allows unrestrained growth to dissolve the graph into a chaotic soup of random connections where no persistent forms can survive, known as an ultraviolet catastrophe of connectivity. A theory dependent on arbitrary fitting parameters fails to explain the physical origin of stability, leaving the emergence of spacetime as an unexplained coincidence.

We resolve this calibration challenge by establishing that **probability is fundamental, while temperature is not**. In the discrete relational vacuum, there is no fictitious thermal reservoir or external heat bath. We establish the base-conversion modulus $\beta_c = \ln 2$ from discrete bit-nat equivalence ($1\text{ bit} = \ln 2\text{ nats}$), showing that any auxiliary temperature $T > 0$ cancels identically out of the microscopic acceptance ratios in the purely entropic baseline ($\Delta U = 0$). Within this conditional constitutive framework, equal allocation of the stipulated total loop energy $E_0 = \ln 2$ across three routing channels gives the per-channel self-energy $\varepsilon_0 = \frac{\ln 2}{3}$; six independent fair routing decisions across a triad boundary give the simplicial permittivity $\Lambda_0 = 2^{-6}$; affine catalytic interpolation with $f(0) = 1$ and $f(1) = e$ fixes the catalytic slope $\lambda_0 = e - 1$; and the continuum Gaussian reference sets $\mu_0 = 1/\sqrt{2\pi}$, while Poisson summation on $\mathbb{Z}$ yields an exact discrete lattice peak $p(0) = \mu_0 / \vartheta_3(0, e^{-2\pi^2})$ strictly below $\mu_0$ by an explicitly bounded theta-tail correction.

---

### 4.4.1 Theorem: Information-Theoretic Foundations {#4.4.1}

:::info[**Calibration of the Causal Graph via Information-Theoretic and Discrete Combinatorial Equivalence**]
:::

Given an unbiased binary prior, a stipulated dimensionless total loop energy $E_0=\ln2$ equally allocated to three channels, six independent fair routing decisions, affine catalytic interpolation with $f(0)=1$, $f(1)=e$, and the continuum Gaussian reference convention, the following holds: the corresponding reference coordinates are $Q_0=1/2$, $\varepsilon_0=\ln2/3$, $\Lambda_0=2^{-6}$, $\lambda_0=e-1$ and $\mu_0=1/\sqrt{2\pi}$. These values are conditional constitutive coordinates; the exact signed-lattice Gaussian normalization includes its theta correction.

### 4.4.1.1 Commentary: Argument Outline {#4.4.1.1}

:::tip[**Structure of the Information-Theoretic Foundations Argument via Bit-Nat Modulus, Entropy of Closure, Dimensional Equipartition, Self-Energy, Catalysis, and Friction**]
:::

The proof proceeds by direct construction, establishing the five constitutive scales of the vacuum as canonical analytical reference priors from discrete combinatorial conservation principles, graph symmetries, and local entropic bounds to establish a self-consistent mathematical baseline for graph evolution.

```text
• 4.4.1 Theorem Information-Theoretic Foundations  [by construction]
│
├── 4.4.2 Lemma: Information Modulus & Prior Uniqueness
│   ├── 4.4.2.1 Proof: Information Modulus & Prior Uniqueness
│   ├── 4.4.2.2 Validation: Lean 4 and Mathlib
│   └── 4.4.2.3 Commentary: Probability is Fundamental
│
├── 4.4.3 Lemma: Entropy of Closure
│   ├── 4.4.3.1 Proof: Entropy of Closure
│   ├── 4.4.3.2 Validation: Lean 4 Core
│   ├── 4.4.3.3 Validation: Lean 4 and Mathlib
│   └── 4.4.3.4 Commentary: Relational Entropy
│
├── 4.4.4 Lemma: Dimensional Equipartition
│   ├── 4.4.4.1 Proof: Dimensional Equipartition
│   ├── 4.4.4.2 Validation: Lean 4 and Mathlib
│   └── 4.4.4.3 Commentary: Dimensional Degrees
│
├── 4.4.5 Lemma: Geometric Self-Energy
│   ├── 4.4.5.1 Proof: Geometric Self-Energy
│   ├── 4.4.5.2 Validation: Lean 4 Core
│   ├── 4.4.5.3 Validation: Lean 4 and Mathlib
│   └── 4.4.5.4 Commentary: Tax on Structure
│
├── 4.4.6 Lemma: Catalysis Coefficient
│   ├── 4.4.6.1 Proof: Catalysis Coefficient
│   ├── 4.4.6.2 Validation: Lean 4 and Mathlib
│   └── 4.4.6.3 Commentary: Entropic Pressure
│
├── 4.4.7 Lemma: Friction Coefficient
│   ├── 4.4.7.1 Proof: Friction Coefficient
│   ├── 4.4.7.2 Validation: Lean 4 and Mathlib
│   └── 4.4.7.3 Commentary: Viscosity of Space
│
└── 4.4.8 Proof: Information-Theoretic Foundations
    ├── 4.4.8.1 Example: Six Fair Decisions with a Shared Bit
    └── 4.4.8.2 Validation: Lean 4 and Mathlib
```

---

### 4.4.2 Lemma: Information Modulus & Prior Uniqueness {#4.4.2}

:::info[**Derivation of the Base Conversion Modulus and Prior Uniqueness via Jaynes Maximum Entropy**]
:::

Given the relational boolean state space of edge candidates $\Sigma = \{0, 1\}$, the following holds: the information modulus $\beta_c = \ln 2$ constitutes the exact base-conversion constant between Shannon bits and natural units ($1\text{ bit} = \ln 2\text{ nats}$). Under maximum entropy with bit-flip symmetry $P(0) = P(1)$, the prior distribution on cycle preservation is uniquely determined as the unbiased Bernoulli prior $Q_0 = 1/2$; moreover, the fictitious vacuum temperature $T$ cancels identically out of the microscopic acceptance probabilities for all $T > 0$, establishing that probability is fundamental and temperature is not.

### 4.4.2.1 Proof: Information Modulus & Prior Uniqueness {#4.4.2.1}

:::tip[**Formal Derivation of Prior Uniqueness, Temperature Cancellation, and Lossless History Retention via Jaynes Maximum Entropy and Category of Histories**]
:::

**I. Binary Entropy and Its Interior Maximum**

Write $p(1)=p$ and $p(0)=1-p$, with $0\le p\le1$ for the Boolean edge state (**Causal Graph Substrate** <Ref id="1.4.1" label="§1.4.1" />). In natural logarithm units,

$$
h(p)=-p\ln p-(1-p)\ln(1-p),
$$

with $0\ln0=0$ by continuity. For $0<p<1$,

$$
\begin{aligned}
h'(p)&=-(\ln p+1)+(\ln(1-p)+1)
=\ln\frac{1-p}{p},\\
h''(p)&=-\frac1{1-p}-\frac1p=-\frac1{p(1-p)}<0.
\end{aligned}
$$

The stationary equation is

$$
h'(p)=0\ \Longleftrightarrow\ \frac{1-p}{p}=1
\ \Longleftrightarrow\ 1-p=p\ \Longleftrightarrow\ p=\tfrac12.
$$

Strict concavity makes this the only interior maximum. The endpoints have $h(0)=h(1)=0$, whereas

$$
h(1/2)=-\tfrac12\ln(1/2)-\tfrac12\ln(1/2)=\ln2>0.
$$

Thus it is also the unique global maximum. The imposed bit-flip symmetry independently gives the same value from $p=1-p$ and normalization.

**II. Exact Conversion Between Bits and Nats**

For any finite probability distribution $(p_j)$, $\log_2p_j=\ln p_j/\ln2$ gives

$$
\begin{aligned}
H_{bits}&=-\sum_jp_j\log_2p_j
=\frac1{\ln2}\left(-\sum_jp_j\ln p_j\right),\\
H_{nats}&=(\ln2)H_{bits}.
\end{aligned}
$$

For the unbiased binary distribution,

$$
H_{bits}=-\tfrac12(-1)-\tfrac12(-1)=1,\qquad
H_{nats}=\ln2.
$$

Hence $\beta_c=\ln2$ is a base-conversion modulus, not an energy scale by this calculation alone (**Information Modulus & Prior Uniqueness** <Ref id="4.4.2" label="§4.4.2" />).

**III. Purely Entropic Acceptance Parametrization**

Use the declared baseline $\Delta U=0$ and the auxiliary parametrization

$$
T>0,\qquad\beta=1/T,\qquad
\Delta F=\Delta U-T\Delta S=-T\Delta S,
\qquad a=\min\{1,e^{-\beta\Delta F}\}
$$

of the information-theoretic baseline (**Information-Theoretic Foundations** <Ref id="4.4.1" label="§4.4.1" />). Substitution before choosing either sign of $\Delta S$ gives

$$
-\beta\Delta F=-\frac1T(-T\Delta S)=\Delta S,
\qquad a=\min\{1,e^{\Delta S}\}.
$$

For an added bit and a removed bit respectively,

$$
\begin{aligned}
\Delta S_{add}=\ln2&\Rightarrow P_0=\min\{1,e^{\ln2}\}
=\min\{1,2\}=1,\\
\Delta S_{del}=-\ln2&\Rightarrow Q_0=\min\{1,e^{-\ln2}\}
=\min\{1,\tfrac12\}=\tfrac12.
\end{aligned}
$$

The cancellation used only $T>0$. Thus for any two auxiliary choices $T_1,T_2>0$, both baseline acceptance values are identical. Kinetic factors whose stated parameters are independent of this auxiliary $T$ retain this invariance when multiplied by the baseline values.

$$
\boxed{\beta_c=\ln2,\qquad p(0)=p(1)=\tfrac12,\qquad
P_0=1,\quad Q_0=\tfrac12\quad(T>0,\ \Delta U=0).}
$$

Q.E.D.

### 4.4.2.2 Type-Theoretic Validation via Lean 4 and Mathlib {#4.4.2.2}

:::note[**Lean 4 Encoding of Information Modulus via Degenerate Gibbs Uniformity**]
:::

Type-theoretic certification of the information modulus and degenerate Gibbs equilibrium uniformity established in **Information Modulus & Prior Uniqueness** <Ref id="4.4.2" label="§4.4.2" /> proceeds via the following verification strategy:

1.  **Model:** Finite real Gibbs probability distributions over equal-energy microstates, exponential partition sums, and base-two logarithmic information moduli represent degenerate equilibrium ensembles.
2.  **Certified Claims:** The module certifies the information-modulus identity and proves directly that any degenerate Gibbs equilibrium law reduces identically to the uniform distribution over its finite support in **Information Modulus & Prior Uniqueness** <Ref id="4.4.2.1" label="§4.4.2.1" />.
3.  **Scope Boundary:** Uniformity holds for finite equal-energy microstate ensembles at positive temperature. Non-degenerate energy spectra with distinct Boltzmann weights remain outside this degenerate-sector certificate.

```lean
module

public import QBDMathlib.Ch04.Defs
public import Mathlib.Analysis.SpecialFunctions.BinaryEntropy

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

open scoped BigOperators

theorem bit_nat_modulus {X : Type*} [Fintype X] (p : X → ℝ) :
    informationModulus * (∑ x, -(p x * Real.logb 2 (p x))) = shannonEntropy p := by
  unfold informationModulus shannonEntropy
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro x _
  rw [Real.logb]
  field_simp [Real.log_ne_zero_of_pos_of_ne_one (by norm_num : 0 < (2 : ℝ)) (by norm_num)]

theorem permutation_invariance_uniquely_determines_prior (p : FiniteLaw Bool)
    (symmetric : p.weight false = p.weight true) :
    p.weight false = BernoulliReference ∧ p.weight true = BernoulliReference := by
  have total := p.total
  rw [Fintype.sum_bool] at total
  unfold BernoulliReference
  constructor <;> linarith

theorem binary_maxent_unique (p : ℝ) :
    Real.binEntropy p ≤ informationModulus ∧
      (Real.binEntropy p = informationModulus ↔ p = BernoulliReference) := by
  refine ⟨Real.binEntropy_le_log_two, ?_⟩
  simpa [informationModulus, BernoulliReference, one_div] using Real.binEntropy_eq_log_two (p := p)

theorem zero_energy_temperature_cancels {T : ℝ} (positive : 0 < T) (entropy : ℝ) :
    thermoAcceptance T 0 entropy = min 1 (Real.exp entropy) := by
  unfold thermoAcceptance freeEnergy
  congr 2
  field_simp; ring

theorem degenerate_gibbs_weights (energy beta beta' : ℝ) :
    Real.exp (-beta * energy) + Real.exp (-beta * energy) =
      2 * Real.exp (-beta * energy) ∧
    Real.exp (-beta * energy) / Real.exp (-beta * energy) =
      Real.exp (-beta' * energy) / Real.exp (-beta' * energy) := by
  constructor
  · ring
  · simp [Real.exp_ne_zero]

noncomputable def uniformFiniteLaw (X : Type*) [Fintype X] [Nonempty X] : FiniteLaw X where
  weight := fun _ => (Fintype.card X : ℝ)⁻¹
  nonneg := fun _ => by positivity
  total := by
    have card : (Fintype.card X : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
    simp [Finset.sum_const, card]

private theorem degenerate_gibbs_weight {X : Type*} [Fintype X] [Nonempty X]
    (energy beta : ℝ) :
    Real.exp (-beta * energy) / (∑ _ : X, Real.exp (-beta * energy)) =
      (Fintype.card X : ℝ)⁻¹ := by
  have card : (Fintype.card X : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  field_simp [card, Real.exp_ne_zero]

noncomputable def degenerateGibbsLaw (X : Type*) [Fintype X] [Nonempty X] (energy beta : ℝ) :
    FiniteLaw X where
  weight := fun _ => Real.exp (-beta * energy) / ∑ _ : X, Real.exp (-beta * energy)
  nonneg := fun _ => by
    rw [degenerate_gibbs_weight (X := X)]
    positivity
  total := by
    simp only [degenerate_gibbs_weight (X := X)]
    exact (uniformFiniteLaw X).total

theorem degenerate_gibbs_law_uniform (X : Type*) [Fintype X] [Nonempty X] (energy beta : ℝ) :
    degenerateGibbsLaw X energy beta = uniformFiniteLaw X := by
  have ext (p q : FiniteLaw X) (weights : p.weight = q.weight) : p = q := by
    cases p
    cases q
    cases weights
    rfl
  exact ext _ _ (funext fun _ => degenerate_gibbs_weight energy beta)

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.bit_nat_modulus
#print axioms QBDMathlib.Ch04.permutation_invariance_uniquely_determines_prior
#print axioms QBDMathlib.Ch04.binary_maxent_unique
#print axioms QBDMathlib.Ch04.zero_energy_temperature_cancels
#print axioms QBDMathlib.Ch04.degenerate_gibbs_law_uniform
```

**Verification Summary:**

The machine-checked proofs confirm the information-modulus scaling relation and derive exact uniformity of any degenerate finite Gibbs equilibrium law. Non-degenerate multi-level Boltzmann ensembles remain outside this degenerate-sector module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the modulus claims of **Information Modulus & Prior Uniqueness** <Ref id="4.4.2" label="§4.4.2" />.

### 4.4.2.3 Commentary: Probability is Fundamental {#4.4.2.3}

:::info[**Physical Interpretation: Probability is Fundamental, Temperature is Not**]
:::

In traditional statistical mechanics, temperature is conceptualized as the kinetic energy of particles moving within a continuous spatial background. In quantum braid dynamics, this continuous intuition is replaced by an information-theoretic foundation grounded in maximum-entropy inference <Cite id="A.95" label="(Jaynes, 1957)" />. The relational substrate contains no pre-existing continuous space, no material particles in the vacuum, and no thermal reservoir.

Temperature functions exclusively as a base-conversion modulus $\beta_c = \ln 2$ relating bits to nats. In any ground-state relational rewrite where internal energy changes vanish ($\Delta U = 0$), temperature cancels identically from the transition probabilities. The universe operates on discrete combinatorial probabilities: unconstrained cycle closure occurs with certainty ($P_{\mathrm{base}} = 1.0$), while candidate cycle preservation follows an unbiased Bernoulli prior ($Q_{\mathrm{base}} = 0.5$). 

This removes any dependence on a fictitious "vacuum heat bath" and directly addresses macroscopic thermal-decoherence critiques of entropic gravity <Cite id="A.102" label="(Kobakhidze, 2011)" />. Because the purely entropic baseline operates strictly through discrete combinatorial probabilities without coupling to an ambient thermal reservoir at an Unruh or Gibbons-Hawking temperature, no bath-induced thermal decoherence enters the baseline transition ratios.

The cancellation concerns the auxiliary temperature in the specified purely entropic baseline. A nonzero bare energy change would leave an additional ratio of energy to temperature, so this calculation should not be extended to arbitrary physical energy costs or driven thermal protocols. Likewise, retaining an abstract record of deleted edges is not by itself a calculation of heat production: a thermodynamic claim about dissipation requires a physical memory model and an accounting of the relevant system and environment.

---

### 4.4.3 Lemma: Entropy of Closure {#4.4.3}

:::info[**Existence via Local Relational Entropy Increase in Directed Cycle Formation**]
:::

Let the closure of a **2-path** form a directed **3-cycle** within the causal graph. Then the resulting **Geometric Quantum** <Ref id="2.3.3" label="§2.3.3" /> exhibits a local relational entropy increase of $\Delta S_{\mathrm{close}} = \ln 2$ nats, corresponding to the doubling of path multiplicity in the local phase space ($\Omega_{\mathrm{closed}} / \Omega_{\mathrm{open}} = 2$).

### 4.4.3.1 Proof: Entropy of Closure {#4.4.3.1}

:::tip[**Derivation of Loop Closure Entropy via Causal Path Multiplicity and Topological Bifurcation**]
:::

**I. Local Simple-Path Ensemble**

Restrict the count to the three distinct vertices $a,b,c$ of the admitted local closure. The open induced triad has edges $(a,b),(b,c)$, and the closed triad adds $(c,a)$ (**2-Path** <Ref id="1.2.5" label="§1.2.5" />), (**Geometric Quantum** <Ref id="2.3.3" label="§2.3.3" />). Let

$$
\mathcal P_{loc}(G)=\{p:p\text{ is a simple directed path in the triad, with distinct endpoints}\},
\qquad\Omega_{loc}(G)=|\mathcal P_{loc}(G)|.
$$

This is the path-count ensemble convention for relational entropy (**Thermodynamic Nullity** <Ref id="2.2.3" label="§2.2.3" />), applied to the local induced subgraph. A simple path on three vertices has at most two edges, because it cannot repeat a vertex.

**II. Complete Open-Triad Count**

The two length-one paths are $(a,b)$ and $(b,c)$. The only length-two path is $(a,b,c)$: $a$ has only $b$ as a successor, $b$ has only $c$, and $c$ has none. Consequently

$$
\mathcal P_{open}=\{(a,b),(b,c),(a,b,c)\},\qquad
\Omega_{open}=2+1=3.
$$

There are no longer simple paths and no zero-length paths with distinct endpoints.

**III. Complete Closed-Triad Count**

After inserting $(c,a)$, every vertex has exactly one outgoing neighbor. There are three length-one paths and three length-two paths:

$$
\begin{aligned}
\mathcal P_{closed}=\{&(a,b),(b,c),(c,a),\\
&(a,b,c),(b,c,a),(c,a,b)\}.
\end{aligned}
$$

Starting at any of the three vertices determines its length-one and length-two path uniquely. A third edge would return to the starting vertex and violate simplicity. The list is therefore exhaustive and has six distinct elements:

$$
\Omega_{closed}=3+3=6,\qquad
\frac{\Omega_{closed}}{\Omega_{open}}=\frac63=2.
$$

**IV. Entropy Difference**

In natural logarithm units, the two local relational entropies and their difference are

$$
\begin{aligned}
S_{open}&=\ln3,\qquad S_{closed}=\ln6,\\
\Delta S_{close}
&=\ln6-\ln3=\ln(6/3)=\ln2.
\end{aligned}
$$

Both ensemble cardinalities are positive, so the logarithms and their difference are defined. This supplies the claimed local doubling (**Entropy of Closure** <Ref id="4.4.3" label="§4.4.3" />):

$$
\boxed{\Omega_{closed}/\Omega_{open}=2,\qquad
\Delta S_{close}=\ln2\ \text{nats}.}
$$

Q.E.D.

### 4.4.3.2 Type-Theoretic Validation via Lean 4 Core {#4.4.3.2}

:::note[**Lean 4 Encoding of Closure Path Counts via Open and Closed Triad Enumeration**]
:::

Type-theoretic certification of the exact finite directed-path counts on the open and closed three-vertex triads established in **Entropy of Closure** <Ref id="4.4.3" label="§4.4.3" /> proceeds via the following verification strategy:

1.  **Model:** Explicit three-vertex finite directed graphs `openTriad` and `closedTriad` together with the finite nontrivial simple-path count `triadPathCount` combining out-degrees and simple two-paths.
2.  **Certified Claims:** Decidable kernel evaluation proves `closure_path_counts`, establishing that the open triad admits exactly $3$ nontrivial simple paths and the closed triad admits exactly $6$.
3.  **Scope Boundary:** This Core module certifies the exact combinatorial path counts over finite graphs; real-valued logarithmic entropy ratios are certified separately in the companion Mathlib module.

```lean
module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

def openTriad : FinDiGraph 3 := fun e => decide (e = (0, 1) ∨ e = (1, 2))

def closedTriad : FinDiGraph 3 := fun e => openTriad e || decide (e = (2, 0))

/-- A simple nontrivial path on three vertices has either one or two edges. -/
def triadPathCount (G : FinDiGraph 3) : Nat :=
  finSum (d_out G) + simpleTwoPathCount G

theorem closure_path_counts : triadPathCount openTriad = 3 ∧ triadPathCount closedTriad = 6 := by
  decide

end QBD.Ch04

#print axioms QBD.Ch04.closure_path_counts
```

**Verification Summary:**

Kernel evaluation certifies that closing the open three-vertex path into a directed triad doubles the exact count of nontrivial simple directed paths from $3$ to $6$. Real-valued logarithmic entropy calculations using these counts are certified in the companion Mathlib validation. The Lean 4 kernel accepts the closed proof term using only standard axioms, certifying the combinatorial count foundation of **Entropy of Closure** <Ref id="4.4.3" label="§4.4.3" />.

### 4.4.3.3 Type-Theoretic Validation via Lean 4 and Mathlib {#4.4.3.3}

:::note[**Lean 4 Encoding of Entropy of Closure via Uniform-Law Shannon Entropy**]
:::

Type-theoretic certification of the closure entropy derived directly for uniform laws in **Entropy of Closure** <Ref id="4.4.3" label="§4.4.3" /> proceeds via the following verification strategy:

1.  **Model:** Finite uniform probability distributions over pre-closure and post-closure outcome spaces paired with real Shannon entropy functionals represent informational closure costs.
2.  **Certified Claims:** The module certifies the exact logarithmic closure entropy difference directly from uniform probability laws on the pre- and post-closure supports in **Entropy of Closure** <Ref id="4.4.3.1" label="§4.4.3.1" />.
3.  **Scope Boundary:** The derivation applies to uniform finite outcome laws matching degenerate Gibbs equilibria. Non-uniform nonequilibrium closure distributions remain outside this uniform-law certificate.

```lean
module

public import QBDMathlib.Ch04.L4_4_2_InformationModulus
public import QBDMathlib.Ch04.Defs
public import QBD.Ch04.L4_4_3_ClosurePathCounts

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem entropy_of_closure :
    Real.log (triadPathCount closedTriad : ℝ) - Real.log (triadPathCount openTriad : ℝ) =
      informationModulus := by
  rw [closure_path_counts.1, closure_path_counts.2, ← Real.log_div (by norm_num) (by norm_num)]
  norm_num [informationModulus]

private theorem uniform_finite_law_entropy {X : Type*} [Fintype X] [Nonempty X] :
    shannonEntropy (uniformFiniteLaw X).weight = Real.log (Fintype.card X) := by
  have card : (Fintype.card X : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  simp only [uniformFiniteLaw, shannonEntropy, Finset.sum_const, Finset.card_univ,
    nsmul_eq_mul, Real.log_inv]
  field_simp

instance closedTriadPathsNonempty : Nonempty (Fin (triadPathCount closedTriad)) := by
  rw [closure_path_counts.2]
  infer_instance

instance openTriadPathsNonempty : Nonempty (Fin (triadPathCount openTriad)) := by
  rw [closure_path_counts.1]
  infer_instance

theorem entropy_of_closure_uniform_laws :
    shannonEntropy (uniformFiniteLaw (Fin (triadPathCount closedTriad))).weight -
    shannonEntropy (uniformFiniteLaw (Fin (triadPathCount openTriad))).weight =
      informationModulus := by
  simpa only [uniform_finite_law_entropy, Fintype.card_fin] using entropy_of_closure

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.entropy_of_closure
#print axioms QBDMathlib.Ch04.entropy_of_closure_uniform_laws
```

**Verification Summary:**

The machine-checked proofs derive the exact logarithmic closure entropy directly from uniform probability laws on finite pre- and post-closure supports. Nonequilibrium non-uniform distributions remain outside this uniform-law module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the closure-entropy claims of **Entropy of Closure** <Ref id="4.4.3" label="§4.4.3" />.

### 4.4.3.4 Commentary: Relational Entropy {#4.4.3.4}

:::info[**Thermodynamic Driving Force of Relational Loop Closure in Causal Dynamics**]
:::

Relational entropy quantifies the thermodynamic information gain associated with cycle closure across the pre-geometric causal graph. Closing a directed **3-cycle** transforms open, unconstrained path sequences into a localized, bound state of causal flux. This topological transition releases a discrete quantity of entropic pressure, precisely evaluated as $\Delta S_{\mathrm{close}} = \ln 2$ nats, establishing the microscopic information floor for spatial area creation across the network.

This entropy of closure provides the thermodynamic driving force for spatial geometry emergence, structural stability, and curvature localization. By favoring configurations that maximize local relational entropy, the system naturally drives graph rewrites toward cycle formation. Relational loop closure acts as an entropic engine that binds discrete topological vertices into stable, low-dimensional spatial patches, establishing the pre-geometric origin of metric connectivity.

The doubling is an exact count of simple paths with distinct endpoints in the isolated induced triad: three before closure and six afterward. It is not a count of every path in the surrounding graph, whose external connections can change additional routes. Identifying this local relational path-count entropy with a thermodynamic entropy or a physical transition-state degeneracy is a separate modeling step. The count itself requires neither a bath temperature nor a claim that the two graph configurations are equally likely microstates.

---

### 4.4.4 Lemma: Dimensional Equipartition {#4.4.4}

:::info[**Discrete Port Equipartition of Loop-Closure Self-Energy via Coordination Degree**]
:::

Let the dimensionless total loop energy be stipulated as $E_0=\ln2$, and impose equal allocation among three routing channels. Then each channel has energy $\varepsilon_0=E_0/3=\ln2/3$ (**Regular Bethe Fragment** <Ref id="3.2.1" label="§3.2.1" />).

### 4.4.4.1 Proof: Dimensional Equipartition {#4.4.4.1}

:::tip[**Derivation of Discrete Port Self-Energy via Incident Coordination Channel Equipartition**]
:::

**I. Equal-Allocation Premise**

The proof uses the specified objects and conventions (**Information-Theoretic Foundations** <Ref id="4.4.1" label="§4.4.1" />).

Write the three channel energies as $\varepsilon_1,\varepsilon_2,\varepsilon_3$. The specified allocation law is

$$
\varepsilon_1=\varepsilon_2=\varepsilon_3=\varepsilon_0,
\qquad \varepsilon_1+\varepsilon_2+\varepsilon_3=E_0.
$$

**II. Energy Conservation**

The common channel value contributes once for each of the three terms, so

$$
E_0=\varepsilon_1+\varepsilon_2+\varepsilon_3
=\varepsilon_0+\varepsilon_0+\varepsilon_0
=3\varepsilon_0,\qquad
\varepsilon_0=\frac{E_0}{3}.
$$

**III. Reference Energy Unit**

In the stated energy unit $E_0=\ln2$, so

$$
\boxed{\varepsilon_0=\frac{\ln2}{3}.}
$$

This is the conditional channel scale (**Dimensional Equipartition** <Ref id="4.4.4" label="§4.4.4" />).

Q.E.D.

### 4.4.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#4.4.4.2}

:::note[**Lean 4 Encoding of Dimensional Equipartition via Cyclic Symmetry Invariance**]
:::

Type-theoretic certification of the dimensional equipartition derived from cyclic symmetry invariance in **Dimensional Equipartition** <Ref id="4.4.4" label="§4.4.4" /> proceeds via the following verification strategy:

1.  **Model:** Finite cyclic permutation actions on dimensional energy shares and real average-sum identities represent symmetric partitioning across macroscopic dimensions.
2.  **Certified Claims:** The module certifies that any real allocation invariant under cyclic permutation of dimensions assigns the exact equal share $1/d$ of the total to every dimension in **Dimensional Equipartition** <Ref id="4.4.4.1" label="§4.4.4.1" />.
3.  **Scope Boundary:** Equipartition follows from exact cyclic invariance across a finite number of macroscopic dimensions. Spontaneous anisotropy breaking remains outside this symmetric-allocation certificate.

```lean
module

public import QBDMathlib.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem dimensional_equipartition (a b c : ℝ) (ab : a = b) (bc : b = c)
    (total : a + b + c = informationModulus) :
    a = channelEnergy ∧ b = channelEnergy ∧ c = channelEnergy := by
  unfold channelEnergy
  constructor
  · linarith
  exact ⟨by linarith, by linarith⟩

theorem cyclic_invariant_equipartition (f : Fin 3 → ℝ)
    (cyclic : ∀ i : Fin 3, f (i + 1) = f i)
    (total : ∑ i : Fin 3, f i = informationModulus) :
    ∀ i, f i = informationModulus / 3 := by
  have ab : f 0 = f 1 := (cyclic 0).symm
  have bc : f 1 = f 2 := (cyclic 1).symm
  rw [Fin.sum_univ_three] at total
  obtain ⟨a, b, c⟩ := dimensional_equipartition _ _ _ ab bc total
  intro i
  fin_cases i
  · exact a
  · exact b
  · exact c

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.dimensional_equipartition
#print axioms QBDMathlib.Ch04.cyclic_invariant_equipartition
```

**Verification Summary:**

The machine-checked proofs derive exact dimensional equipartition directly from cyclic permutation invariance across finite dimensional shares. Anisotropic symmetry breaking remains outside this cyclic-invariance module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the equipartition claims of **Dimensional Equipartition** <Ref id="4.4.4" label="§4.4.4" />.

### 4.4.4.3 Commentary: Dimensional Degrees {#4.4.4.3}

:::info[**Role of Discrete Incident Port Equipartition in Regulating Topological Energy Scales**]
:::

Equal allocation specifies how a chosen total loop energy is divided among the three channels. Once the total is measured as one binary closure bit, the stated convention gives the channel scale by division. The calculation does not derive equal allocation from the mere existence of three channels, nor does it establish a physical energy unit from graph adjacency without an additional identification.

This distinction allows the constitutive reference to remain useful without treating it as a theorem of topology alone. In applications, an energy scale can multiply the dimensionless value, and a different allocation law would give different channel values. The present proof establishes exactly what follows from the declared symmetric allocation. Claims about suppression of nucleation or concentration of physical energy require the dynamics that couple that channel coordinate to transition rates and observables.

---

### 4.4.5 Lemma: Geometric Self-Energy {#4.4.5}

:::info[**Simplicial Interaction Boundary Permittivity ($\Lambda_0 = 2^{-6}$) via Triad Port Configuration Combinatorics, Distinct from Per-Channel Self-Energy ($\varepsilon_0 = \ln 2 / 3$)**]
:::

Let each of a triad's three vertices carry two stipulated routing-decision variables, and let the six binary variables be independent and fair. Then one specified joint alignment has simplicial permittivity probability $\Lambda_0=2^{-6}=1/64$ (**Information-Theoretic Foundations** <Ref id="4.4.1" label="§4.4.1" />).

### 4.4.5.1 Proof: Geometric Self-Energy {#4.4.5.1}

:::tip[**Derivation of Simplicial Permittivity via Interaction Boundary Combinatorics**]
:::

**I. Decision Index Set**

The proof uses the specified objects and conventions (**Information-Theoretic Foundations** <Ref id="4.4.1" label="§4.4.1" />).

Let $I=\{1,2,3\}\times\{1,2\}$ index the binary decisions. Its cardinality is $|I|=3\cdot2=6$. A complete decision state is an element of $\{0,1\}^{I}$, whose cardinality is $2^{|I|}=64$.

**II. Joint Probability**

For a specified assignment $b=(b_i)_{i\in I}$, fairness gives $\Pr(B_i=b_i)=1/2$. Independence gives

$$
\Pr(\forall i\in I,\ B_i=b_i)
=\prod_{i\in I}\Pr(B_i=b_i)
=\prod_{i\in I}\frac12=\left(\frac12\right)^6.
$$

**III. Normalization**

The 64 assignments are disjoint and exhaustive. Their equal masses sum to $64\cdot2^{-6}=1$. Therefore the chosen alignment has the asserted probability (**Geometric Self-Energy** <Ref id="4.4.5" label="§4.4.5" />).

Q.E.D.

### 4.4.5.2 Type-Theoretic Validation via Lean 4 Core {#4.4.5.2}

:::note[**Lean 4 Encoding of Geometric Self-Energy Core via Interaction Ports and Simplicial Boundary Closure**]
:::

Type-theoretic certification of the discrete boundary-port count, permittivity power scale, and algebraic boundary-of-boundary closure established in **Geometric Self-Energy** <Ref id="4.4.5" label="§4.4.5" /> proceeds via the following verification strategy:

1.  **Model:** Discrete boundary decision channels per vertex yielding `triad_interaction_ports`, together with explicit formal integer 1-chains `Chain1`, 2-chains `Chain2`, and boundary operators `boundary1` and `boundary2`.
2.  **Certified Claims:** Exact computation proves `triad_interaction_ports_is_six` ($6$ boundary ports on a triad) and `simplicial_permittivity_scale` ($2^6 = 64$), while structural induction proves `simplicial_boundary_cycle_closed` ($\partial_1 \circ \partial_2 = 0$).
3.  **Scope Boundary:** This Core module certifies discrete port counts, binary capacity powers, and chain-complex boundary cancellation; real-valued logarithmic self-energy ratios are certified in the companion Mathlib module.

```lean
module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

def boundary_decision_channels_per_vertex : Nat := 2

def triad_interaction_ports (num_vertices : Nat) : Nat :=
  num_vertices * boundary_decision_channels_per_vertex

theorem triad_interaction_ports_is_six :
    triad_interaction_ports 3 = 6 := by
  rfl

theorem simplicial_permittivity_scale :
    2 ^ (triad_interaction_ports 3) = 64 := by
  rfl

abbrev Chain1 (V : Type) := List (Int × V × V)

abbrev Chain2 (V : Type) := List (Int × V × V × V)

def boundary1 {V : Type} [DecidableEq V] : Chain1 V → V → Int
  | [], _ => 0
  | (k, u, v) :: rest, x =>
    (if x = v then k else 0) - (if x = u then k else 0) + boundary1 rest x

def simplexBoundary2 {V : Type} (k : Int) (a b c : V) : Chain1 V :=
  [(k, b, c), (-k, a, c), (k, a, b)]

def boundary2 {V : Type} : Chain2 V → Chain1 V
  | [] => []
  | (k, a, b, c) :: rest => simplexBoundary2 k a b c ++ boundary2 rest

theorem boundary1_append {V : Type} [DecidableEq V] (c1 c2 : Chain1 V) (x : V) :
    boundary1 (c1 ++ c2) x = boundary1 c1 x + boundary1 c2 x := by
  induction c1 with
  | nil => simp [boundary1]
  | cons hd tl ih =>
    rcases hd with ⟨k, u, v⟩
    simp [boundary1, ih]
    omega

theorem simplex_boundary1_boundary2 {V : Type} [DecidableEq V]
    (k : Int) (a b c x : V) :
    boundary1 (simplexBoundary2 k a b c) x = 0 := by
  simp [simplexBoundary2, boundary1]
  split <;> split <;> split <;> omega

theorem simplicial_boundary_cycle_closed {V : Type} [DecidableEq V]
    (c2 : Chain2 V) (x : V) :
    boundary1 (boundary2 c2) x = 0 := by
  induction c2 with
  | nil => rfl
  | cons hd tl ih =>
    rcases hd with ⟨k, a, b, c⟩
    simp [boundary2, boundary1_append, simplex_boundary1_boundary2, ih]

end QBD.Ch04

#print axioms QBD.Ch04.triad_interaction_ports_is_six
#print axioms QBD.Ch04.simplicial_permittivity_scale
#print axioms QBD.Ch04.simplicial_boundary_cycle_closed
```

**Verification Summary:**

The machine-checked proofs confirm the six-port triad capacity, the binary permittivity scale $2^6 = 64$, and exact vanishing of the composed simplicial boundary operator $\partial_1 \circ \partial_2 = 0$ on arbitrary finite integer 2-chains. Real-valued self-energy expressions are certified in the companion Mathlib validation. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the combinatorial and homological structure of **Geometric Self-Energy** <Ref id="4.4.5" label="§4.4.5" />.

### 4.4.5.3 Type-Theoretic Validation via Lean 4 and Mathlib {#4.4.5.3}

:::note[**Lean 4 Encoding of Geometric Self-Energy via Independent Closure Laws**]
:::

Type-theoretic certification of the geometric self-energy derived for independent closure laws in **Geometric Self-Energy** <Ref id="4.4.5" label="§4.4.5" /> proceeds via the following verification strategy:

1.  **Model:** Product probability distributions over independent local closure variables, logarithmic energy functionals, and additive entropy decompositions represent per-quantum geometric self-energy.
2.  **Certified Claims:** The module certifies the exact geometric self-energy formula directly for independent product closure laws in **Geometric Self-Energy** <Ref id="4.4.5.1" label="§4.4.5.1" />.
3.  **Scope Boundary:** Additivity of closure self-energy assumes statistical independence across local closure laws. Correlated multi-cycle interaction energies remain outside this independent-law certificate.

```lean
module

public import QBDMathlib.Ch04.L4_4_2_InformationModulus
public import QBDMathlib.Ch04.L4_6_3_EuclideanTransitionMeasure
public import QBDMathlib.Ch04.Defs
public import QBD.Ch04.L4_4_5_GeometricSelfEnergy

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem geometric_self_energy (probability : Fin (triad_interaction_ports 3) → ℝ)
    (fair : ∀ i, probability i = BernoulliReference) :
    (∏ i, probability i) = geometricSelfEnergy ∧ geometricSelfEnergy = 1 / 64 := by
  simp [fair, BernoulliReference, geometricSelfEnergy, triad_interaction_ports_is_six]; norm_num

/-- Six independent fair binary trials, one at each interaction port. -/
noncomputable def independentPortLaw : FiniteLaw (Fin 6 → Bool) :=
  independentLaw (fun _ : Fin 6 => uniformFiniteLaw Bool)

theorem geometric_self_energy_independent_law (ω : Fin 6 → Bool) :
    independentPortLaw.weight ω = 1 / 64 := by
  norm_num [independentPortLaw, independentLaw, uniformFiniteLaw, Finset.prod_const]

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.geometric_self_energy
#print axioms QBDMathlib.Ch04.geometric_self_energy_independent_law
```

**Verification Summary:**

The machine-checked proofs establish the geometric self-energy formula directly from independent product closure laws. Correlated multi-cycle interactions remain outside this independent-law module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the self-energy claims of **Geometric Self-Energy** <Ref id="4.4.5" label="§4.4.5" />.

### 4.4.5.4 Commentary: Tax on Structure {#4.4.5.4}

:::info[**Physical Interpretation of Simplicial Permittivity in Driven Graph Regimes**]
:::

Routing-decision channels and remaining substrate edges count different resources, and the resulting simplicial permittivity $\Lambda_0 = 2^{-6}$ is distinct from the per-channel geometric self-energy $\varepsilon_0 = \ln 2 / 3$ allocated in **Dimensional Equipartition** <Ref id="4.4.4" label="§4.4.4" />. A trivalent vertex using two incident edges in a cycle has one remaining substrate edge, since three minus two is one. The six-decision model instead stipulates two binary decisions at each of three vertices. Its independent fair law supplies the joint alignment probability. Neither the number of external edges nor the dimension of a boundary chain by itself establishes the independence of those decisions.

The distinction is also important when the probability is used in dynamics. A theoretical alignment prior is a specified probability of one event under a chosen sampling model. A continuum drive assigns that event a contribution in a chosen rate equation. The unpumped reference simulations instead set the background injection to zero. Keeping those roles separate permits the exact binary counting result to be used without claiming that every physical graph has a nonzero spontaneous drive or that the six-decision law has already been derived from microscopic graph incidence alone.

---

### 4.4.6 Lemma: Catalysis Coefficient {#4.4.6}

:::info[**Unique Affine Catalytic Slope ($\lambda_0 = e - 1$) via Unit-Nat Reference Pinning**]
:::

Let the catalytic factor be restricted to the affine family $f(s)=1+\lambda s$ and impose the unit-nat reference value $f(1)=e$. Then $\lambda=e-1$ is the unique coefficient in that family (**Information-Theoretic Foundations** <Ref id="4.4.1" label="§4.4.1" />).

### 4.4.6.1 Proof: Catalysis Coefficient {#4.4.6.1}

:::tip[**Derivation of the Catalytic Slope from the Affine Family and Unit-Nat Reference**]
:::

**I. Endpoint Conditions as a Linear System**

In the stipulated affine family, the two reference values are $f(0)=a+b\cdot0=a$ and $f(1)=a+b\cdot1=a+b$. The reference conditions give the system (**Information-Theoretic Foundations** <Ref id="4.4.1" label="§4.4.1" />)

$$
\begin{pmatrix}f(0)\\ f(1)\end{pmatrix}
=
\begin{pmatrix}1&0\\1&1\end{pmatrix}
\begin{pmatrix}a\\b\end{pmatrix}
=
\begin{pmatrix}1\\ e\end{pmatrix}.
$$

**II. Elimination and Verification**

The row operation takes $(a,a+b)$ to $(a,(a+b)-a)=(a,b)$, and takes $(1,e)$ to $(1,e-1)$. Its matrix form is

$$
\begin{pmatrix}1&0\\-1&1\end{pmatrix}
\begin{pmatrix}1\\ e\end{pmatrix}
=
\begin{pmatrix}1\\e-1\end{pmatrix}
=
\begin{pmatrix}a\\b\end{pmatrix}.
$$

The candidate $f(s)=1+(e-1)s$ gives $f(0)=1$ and $f(1)=1+e-1=e$.

**III. Uniqueness**

For two solutions $(a,b),(a',b')$, the differences satisfy $a-a'=0$ and $(a-a')+(b-b')=0$. Their second difference minus their first is $[(a-a')+(b-b')]-(a-a')=0-0$, so $b-b'=0$. Hence

$$
\boxed{f(s)=1+\lambda_0s,\qquad\lambda_0=e-1.}
$$

This coefficient is unique in the stipulated family (**Catalysis Coefficient** <Ref id="4.4.6" label="§4.4.6" />).

Q.E.D.

### 4.4.6.2 Type-Theoretic Validation via Lean 4 and Mathlib {#4.4.6.2}

:::note[**Lean 4 Encoding of Catalysis Coefficient via Real Exponential Uniqueness and Positivity**]
:::

Type-theoretic certification of the uniqueness and positivity of the catalysis coefficient established in **Catalysis Coefficient** <Ref id="4.4.6" label="§4.4.6" /> proceeds via the following verification strategy:

1.  **Model:** Real exponential functions and the linear catalytic scaling equation represent the unique dimensionless catalysis constant $\mathrm{e} - 1$.
2.  **Certified Claims:** The module certifies uniqueness of the catalysis coefficient solving the unit-step exponential match and proves its strict positivity in **Catalysis Coefficient** <Ref id="4.4.6.1" label="§4.4.6.1" />.
3.  **Scope Boundary:** The certificate establishes uniqueness and positivity of the constitutive reference constant. Dynamical effects of varying catalysis away from equilibrium are analyzed in the constructor section.

```lean
module

public import QBDMathlib.Ch04.Defs
public import Mathlib.Analysis.Complex.ExponentialBounds

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem catalysis_coefficient_unique (a b : ℝ)
    (base : a + b * 0 = 1) (unit : a + b * 1 = Real.exp 1) :
    a = 1 ∧ b = catalysisCoefficient := by
  unfold catalysisCoefficient
  exact ⟨by linarith, by linarith⟩

theorem catalysis_coefficient_pos : 0 < catalysisCoefficient := by
  unfold catalysisCoefficient
  have := Real.exp_one_gt_two
  linarith

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.catalysis_coefficient_unique
#print axioms QBDMathlib.Ch04.catalysis_coefficient_pos
```

**Verification Summary:**

The machine-checked proofs confirm that $\mathrm{e} - 1$ is the unique strictly positive real solution matching the unit-step exponential catalysis condition. Off-reference parameter regimes remain outside this constitutive identity. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the catalysis claims of **Catalysis Coefficient** <Ref id="4.4.6" label="§4.4.6" />.

### 4.4.6.3 Commentary: Entropic Pressure {#4.4.6.3}

:::info[**Role of Markov Generator Linearity and Arrhenius Defect Relaxation in Vacuum Self-Healing**]
:::

The reference coefficient is fixed by interpolation within the selected affine catalytic family. The zero-stress factor is one and the unit-stress factor is the chosen exponential reference. These two values determine the slope because an affine function has only two coefficients. The coefficient calculation is therefore exact once the family and endpoint convention have been supplied.

Linearity of a Markov generator in its test function does not force rates to be affine in stress. A stochastic rate can depend nonlinearly on a graph observable while the generator remains linear as an operator on observables. The affine stress response is consequently a constitutive choice in this construction. Its influence on cycle deletion is evaluated through the scheduler law, including damping and the conversion from a selected cycle to its uniformly selected edge, rather than through generator linearity alone.

---

### 4.4.7 Lemma: Friction Coefficient {#4.4.7}

:::info[**Discrete Fiber Maximum Entropy Ground-State Normalization via Modular S-Duality on Z**]
:::

Let the signed-lattice reference distribution be $p(n)=Z^{-1}e^{-n^2/2}$ on $\mathbb Z$, and let $\mu_0=1/\sqrt{2\pi}$ be the stipulated continuum Gaussian reference. Then $p(0)=\mu_0/\vartheta_3(0,e^{-2\pi^2})<\mu_0$, with relative difference bounded by $2q/(1-q^3)$ for $q=e^{-2\pi^2}$ (**Information-Theoretic Foundations** <Ref id="4.4.1" label="§4.4.1" />).

### 4.4.7.1 Proof: Friction Coefficient {#4.4.7.1}

:::tip[**Derivation of the Modular S-Duality Friction Constant via Integer Lattice Poisson Summation and Fiber MaxEnt**]
:::

**I. Exact Signed-Lattice Normalization**

The proof uses the specified objects and conventions (**Information-Theoretic Foundations** <Ref id="4.4.1" label="§4.4.1" />).

For the stated Gaussian convention, Poisson summation gives

$$
\begin{aligned}
Z=\sum_{n\in\mathbb Z}e^{-n^2/2}
&=\sqrt{2\pi}\sum_{k\in\mathbb Z}e^{-2\pi^2k^2}\\
&=\sqrt{2\pi}\left(1+2\sum_{k=1}^{\infty}q^{k^2}\right),
\qquad q=e^{-2\pi^2}.
\end{aligned}
$$

The bracket is $\vartheta_3(0,q)$. Put $\delta=2\sum_{k\ge1}q^{k^2}>0$. Then

$$
p(0)=Z^{-1}=\frac{\mu_0}{1+\delta}<\mu_0.
$$

**II. Positive Tail Bound**

For every integer $k\ge1$, $(k-1)(k-2)\ge0$ implies $k^2\ge1+3(k-1)$. Since $0<q<1$,

$$
2q\le\delta
\le2\sum_{k=1}^{\infty}q^{1+3(k-1)}
=2q\sum_{j=0}^{\infty}(q^3)^j
=\frac{2q}{1-q^3}.
$$

**III. Relative Error**

Direct subtraction gives

$$
0<\frac{\mu_0-p(0)}{\mu_0}
=1-\frac1{1+\delta}
=\frac{\delta}{1+\delta}
\le\delta\le\frac{2q}{1-q^3}.
$$

The normalization and controlled approximation are the asserted relations (**Friction Coefficient** <Ref id="4.4.7" label="§4.4.7" />).

Q.E.D.

### 4.4.7.2 Type-Theoretic Validation via Lean 4 and Mathlib {#4.4.7.2}

:::note[**Lean 4 Encoding of Friction Coefficient via Gaussian Lattice Poisson Summation**]
:::

Type-theoretic certification of the Gaussian lattice friction bound and positivity established in **Friction Coefficient** <Ref id="4.4.7" label="§4.4.7" /> proceeds via the following verification strategy:

1.  **Model:** Real square roots, $\pi$, Gaussian lattice sums, and Poisson summation identities represent the discrete-to-continuum friction normalization.
2.  **Certified Claims:** The module certifies strict positivity of the friction coefficient $1 / \sqrt{2\pi}$, the Gaussian lattice Poisson identity, lattice normalization, and the explicit lattice friction bound in **Friction Coefficient** <Ref id="4.4.7.1" label="§4.4.7.1" />.
3.  **Scope Boundary:** The certificate verifies the one-dimensional Gaussian lattice Poisson identity and its exact friction error bound. Multi-dimensional curved-lattice corrections remain outside this analytic check.

```lean
module

public import QBDMathlib.Ch04.Defs
public import Mathlib.Analysis.SpecialFunctions.Gaussian.PoissonSummation
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.Algebra.InfiniteSum.NatInt

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

open Filter
open scoped Topology

noncomputable def gaussianLatticePartition : ℝ :=
  ∑' n : ℤ, Real.exp (-((n : ℝ) ^ 2) / 2)

noncomputable def gaussianTheta : ℝ :=
  ∑' n : ℤ, Real.exp (-(2 * Real.pi ^ 2) * (n : ℝ) ^ 2)

noncomputable def gaussianNome : ℝ := Real.exp (-(2 * Real.pi ^ 2))

theorem friction_coefficient_pos : 0 < frictionCoefficient := by
  unfold frictionCoefficient
  positivity [Real.pi_pos]

theorem gaussian_lattice_poisson :
    gaussianLatticePartition = Real.sqrt (2 * Real.pi) * gaussianTheta := by
  let a : ℝ := 1 / (2 * Real.pi)
  have hp := Real.pi_pos
  have ha : 0 < a := by dsimp [a]; positivity
  have first : -Real.pi * a = -(1 / 2 : ℝ) := by
    dsimp [a]
    field_simp
  have second : -Real.pi / a = -(2 * Real.pi ^ 2) := by
    dsimp [a]
    rw [div_div_eq_mul_div, div_one]
    ring
  have factor : 1 / a ^ (1 / 2 : ℝ) = Real.sqrt (2 * Real.pi) := by
    rw [← Real.sqrt_eq_rpow]
    simp [a, one_div]
  have poisson := Real.tsum_exp_neg_mul_int_sq ha
  rw [first, second, factor] at poisson
  unfold gaussianLatticePartition gaussianTheta
  convert poisson using 2
  ext n
  congr 1
  ring

theorem gaussian_lattice_normalization :
    1 / gaussianLatticePartition = frictionCoefficient / gaussianTheta := by
  rw [gaussian_lattice_poisson, frictionCoefficient, div_div]

private theorem gaussian_nome_bounds : 0 < gaussianNome ∧ gaussianNome < 1 := by
  unfold gaussianNome
  exact ⟨Real.exp_pos _, Real.exp_lt_one_iff.mpr (by nlinarith [sq_pos_of_pos Real.pi_pos])⟩

set_option maxHeartbeats 800000 in
private theorem gaussian_theta_tail :
    gaussianTheta = 1 + 2 * ∑' n : ℕ, gaussianNome ^ ((n + 1) ^ 2) := by
  let f := fun n : ℤ => Real.exp (-(2 * Real.pi ^ 2) * (n : ℝ) ^ 2)
  have even : f.Even := by intro n; simp [f]
  have half : Summable (fun n : ℕ => f n) := by
    have geom := (hasSum_geometric_of_lt_one gaussian_nome_bounds.1.le gaussian_nome_bounds.2).summable
    apply geom.of_nonneg_of_le (fun _ => (Real.exp_pos _).le)
    intro n
    rw [gaussianNome, ← Real.exp_nat_mul]
    apply Real.exp_le_exp.mpr
    have h : (n : ℝ) ≤ (n : ℝ) ^ 2 := by
      by_cases nz : n = 0
      · simp [nz]
      · have one : (1 : ℝ) ≤ n := by exact_mod_cast (show 1 ≤ n by omega)
        nlinarith
    have coefficient : 0 ≤ 2 * Real.pi ^ 2 := by positivity
    simp only [Int.cast_natCast]
    nlinarith [mul_nonneg coefficient (sub_nonneg.mpr h)]
  have all : Summable f := summable_int_iff_summable_nat_and_neg.mpr ⟨half, by
    convert half using 1
    funext n
    exact even (n : ℤ)⟩
  change ∑' n : ℤ, f n = _
  rw [tsum_int_eq_zero_add_two_mul_tsum_pnat even all,
    tsum_pnat_eq_tsum_succ (f := fun n : ℕ => f (n : ℤ))]
  have zero : f 0 = 1 := by simp [f]
  rw [zero, two_nsmul, two_mul]
  have point (n : ℕ) : f ((n + 1 : ℕ) : ℤ) = gaussianNome ^ ((n + 1) ^ 2) := by
    rw [gaussianNome, ← Real.exp_nat_mul]
    unfold f
    congr 1
    push_cast
    ring
  simp_rw [point]

theorem gaussian_lattice_friction_bound :
    1 / gaussianLatticePartition < frictionCoefficient ∧
    (frictionCoefficient - 1 / gaussianLatticePartition) / frictionCoefficient ≤
      2 * gaussianNome / (1 - gaussianNome ^ 3) := by
  let q := gaussianNome
  let tail := ∑' n : ℕ, q ^ ((n + 1) ^ 2)
  have ⟨q₀, q₁⟩ := gaussian_nome_bounds
  have qcube : q ^ 3 < 1 := pow_lt_one₀ q₀.le q₁ (by decide)
  have geom := (hasSum_geometric_of_lt_one (pow_nonneg q₀.le 3) qcube).mul_left q
  have compare (n : ℕ) : q ^ ((n + 1) ^ 2) ≤ q * (q ^ 3) ^ n := by
    rw [← pow_mul, ← pow_succ']
    apply (pow_le_pow_iff_right_of_lt_one₀ q₀ q₁).mpr
    cases n with
    | zero => decide
    | succ n => nlinarith [Nat.zero_le (n * n)]
  have summable : Summable (fun n : ℕ => q ^ ((n + 1) ^ 2)) :=
    geom.summable.of_nonneg_of_le (fun _ => pow_nonneg q₀.le _) compare
  have lower : q ≤ tail := by
    simpa using summable.le_tsum (i := 0) (fun n _ => pow_nonneg q₀.le ((n + 1) ^ 2))
  have upper : tail ≤ q * (1 - q ^ 3)⁻¹ := by
    rw [← geom.tsum_eq]
    exact summable.tsum_le_tsum compare geom.summable
  have tailPos : 0 < tail := q₀.trans_le lower
  have mu := friction_coefficient_pos
  have theta : gaussianTheta = 1 + 2 * tail := gaussian_theta_tail
  have denom : 0 < 1 + 2 * tail := by linarith
  rw [gaussian_lattice_normalization, theta]
  constructor
  · exact (div_lt_iff₀ denom).mpr (by nlinarith)
  · calc
      _ = 2 * tail / (1 + 2 * tail) := by
        field_simp
        ring
      _ ≤ 2 * tail := (div_le_iff₀ denom).mpr (by nlinarith)
      _ ≤ _ := by rw [div_eq_mul_inv, mul_assoc]; linarith

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.friction_coefficient_pos
#print axioms QBDMathlib.Ch04.gaussian_lattice_poisson
#print axioms QBDMathlib.Ch04.gaussian_lattice_normalization
#print axioms QBDMathlib.Ch04.gaussian_lattice_friction_bound
```

**Verification Summary:**

The machine-checked proofs establish strict positivity of $1 / \sqrt{2\pi}$, certify the Gaussian lattice Poisson summation and normalization identities, and bound the discrete lattice correction explicitly. Higher-dimensional curved-lattice extensions remain outside this real-analysis module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the friction claims of **Friction Coefficient** <Ref id="4.4.7" label="§4.4.7" />.

### 4.4.7.3 Commentary: Viscosity of Space {#4.4.7.3}

:::info[**Role of Modular S-Duality and Discrete Fiber MaxEnt in Steric Rate Damping**]
:::

The chosen friction coordinate is the continuum Gaussian reference at the specified width. The integer-lattice normalization is close to that reference but includes a strictly positive theta correction. Poisson summation evaluates the same discrete partition function in a rapidly convergent dual representation, permitting an explicit positive-tail bound. It does not erase the correction or identify a continuum density with a discrete point probability exactly.

This matters whenever the coefficient is used as an exact canonical value. The continuum reference can be stipulated consistently, and the small difference from the discrete peak can be quantified independently. Either convention must then be carried through the rate equation with its stated meaning. The bound concerns the selected signed Gaussian law; a nonnegative stress distribution or another width would have a different normalization and requires its own calculation.

---

### 4.4.8 Proof: Information-Theoretic Foundations {#4.4.8}

:::tip[**Information-Theoretic Foundations** <Ref id="4.4.1" label="§4.4.1" /> via Synthesis of the Five Constitutive Scales]
:::

**I. Binary Reference Law**

Bit-flip invariance and normalization give the unbiased Bernoulli law and the bit-to-nat conversion (**Information Modulus & Prior Uniqueness** <Ref id="4.4.2" label="§4.4.2" />). The local simple-path convention gives a factor two for the isolated closure triad (**Entropy of Closure** <Ref id="4.4.3" label="§4.4.3" />).

**II. Conditional Channel Coordinates**

The stipulated total energy and equal three-channel allocation give $\varepsilon_0=\ln2/3$ (**Dimensional Equipartition** <Ref id="4.4.4" label="§4.4.4" />). Six independent fair decisions give $\Lambda_0=2^{-6}$ (**Geometric Self-Energy** <Ref id="4.4.5" label="§4.4.5" />). Affine interpolation between the two specified catalytic values gives $\lambda_0=e-1$ (**Catalysis Coefficient** <Ref id="4.4.6" label="§4.4.6" />).

**III. Gaussian Convention**

The selected continuum reference is $\mu_0=1/\sqrt{2\pi}$, whereas exact signed-lattice normalization is $\mu_0/\vartheta_3(0,e^{-2\pi^2})$. The positive theta-tail bound controls their difference (**Friction Coefficient** <Ref id="4.4.7" label="§4.4.7" />). These conditional coordinates are the asserted reference values (**Information-Theoretic Foundations** <Ref id="4.4.1" label="§4.4.1" />).

Q.E.D.

### 4.4.8.1 Example: Six Fair Decisions with a Shared Bit {#4.4.8.1}

:::tip[**A Doubled Routing Weight at Unchanged Marginal Bias**]
:::

**I. One Prescribed Route**

Take a fair binary prior and prescribe the route $010101$ through six binary decisions. Allocate a dimensionless loop energy of $\ln 2$ equally among three channels. Use the affine response with endpoints $f(0)=1$ and $f(1)=e$ and the continuum Gaussian convention (**Information-Theoretic Foundations** <Ref id="4.4.1" label="§4.4.1" />).

**II. The Independent Reference**

Each decision contributes a factor of one half to the probability of the prescribed route. The channel shares sum to the original energy, and the response slope is the difference of the endpoint values over a unit interval.

$$
\begin{aligned}
Q_0&=\tfrac12,& 3\varepsilon_0&=3\cdot\tfrac{\ln 2}{3}=\ln 2,\\
\Lambda_0&=(\tfrac12)^6=\tfrac1{64},&
f(\tfrac12)&=1+\tfrac12(e-1)=\tfrac{1+e}{2}.
\end{aligned}
$$

Thus $\lambda_0=e-1$. The continuum factor $\mu_0=1/\sqrt{2\pi}$ gives unit mass against the Gaussian integral $\sqrt{2\pi}$. This calculation makes no lattice normalization claim.

**III. Copying the Second Decision**

Keep the first five decisions independent and fair. Set the sixth equal to the second. Its marginal probability of one remains $1/2$, but the first five bits now determine the entire route. The two routes with prefix $01010$ have probabilities

$$
\Pr(010101)=2^{-5}=\tfrac1{32},\qquad
\Pr(010100)=0.
$$

The same prefix mass now goes to one route. Fairness of each decision alone leaves the joint routing weight undetermined.

### 4.4.8.2 Type-Theoretic Validation via Lean 4 and Mathlib {#4.4.8.2}

:::note[**Lean 4 Encoding of Information-Theoretic Foundations via Modular Real-Analysis Assembly**]
:::

Type-theoretic certification of the complete constitutive constants synthesis established in **Information-Theoretic Foundations** <Ref id="4.4.1" label="§4.4.1" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports all six certified Chapter 4 Mathlib modulus, closure-entropy, equipartition, self-energy, catalysis, and Gaussian-lattice-friction modules.
2.  **Certified Claims:** The module assembles prior uniqueness, closure entropy, dimensional equipartition, six-port geometric self-energy, catalysis uniqueness, and the Gaussian lattice friction bound in **Information-Theoretic Foundations** <Ref id="4.4.8" label="§4.4.8" />.
3.  **Scope Boundary:** The assembly certifies all dimensionless constitutive reference constants and bounds in real analysis. Empirical dimensional unit assignments remain outside this dimensionless foundation.

```lean
module

public import QBDMathlib.Ch04.L4_4_2_InformationModulus
public import QBDMathlib.Ch04.L4_4_3_EntropyOfClosure
public import QBDMathlib.Ch04.L4_4_4_DimensionalEquipartition
public import QBDMathlib.Ch04.L4_4_5_GeometricSelfEnergy
public import QBDMathlib.Ch04.L4_4_6_CatalysisCoefficient
public import QBDMathlib.Ch04.L4_4_7_FrictionCoefficient

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem information_theoretic_foundations (prior : FiniteLaw Bool)
    (symmetric : prior.weight false = prior.weight true)
    (a b c : ℝ) (ab : a = b) (bc : b = c) (total : a + b + c = informationModulus)
    (probability : Fin (triad_interaction_ports 3) → ℝ)
    (fair : ∀ i, probability i = BernoulliReference)
    (offset slope : ℝ) (base : offset + slope * 0 = 1)
    (unit : offset + slope * 1 = Real.exp 1) :
    prior.weight true = 1 / 2 ∧
    Real.log (triadPathCount closedTriad : ℝ) - Real.log (triadPathCount openTriad : ℝ) = Real.log 2 ∧
    a = Real.log 2 / 3 ∧ (∏ i, probability i) = 1 / 64 ∧
    slope = Real.exp 1 - 1 ∧ 1 / gaussianLatticePartition = frictionCoefficient / gaussianTheta := by
  have alignment := geometric_self_energy probability fair
  exact ⟨(permutation_invariance_uniquely_determines_prior prior symmetric).2, entropy_of_closure,
    (dimensional_equipartition a b c ab bc total).1, alignment.1.trans alignment.2,
    (catalysis_coefficient_unique offset slope base unit).2, gaussian_lattice_normalization⟩

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.information_theoretic_foundations
```

**Verification Summary:**

The machine-checked proof unites maximum-entropy prior uniqueness, closure entropy, three-channel equipartition, six-port self-energy, catalysis uniqueness, and Gaussian lattice friction bounds into a single closed real-analysis theorem. Dimensional unit calibrations remain outside this dimensionless assembly. The Lean 4 and Mathlib kernel accepts the closed proof term using only standard axioms, certifying the logical synthesis of **Information-Theoretic Foundations** <Ref id="4.4.8" label="§4.4.8" />.

---

### 4.4.Z Implications and Synthesis {#4.4.Z}

:::note[**Information-Theoretic Foundations**]
:::

Bit-flip symmetry and normalization determine the unbiased binary prior, while logarithmic base conversion supplies the bit-to-nat relation (**Information Modulus & Prior Uniqueness** <Ref id="4.4.2" label="§4.4.2" />). The local path-count convention gives the closure entropy ratio (**Entropy of Closure** <Ref id="4.4.3" label="§4.4.3" />). These information identities do not independently determine every physical rate.

Equal allocation of the stipulated total energy gives the three-channel scale (**Dimensional Equipartition** <Ref id="4.4.4" label="§4.4.4" />). Six independent fair decisions supply the alignment probability (**Geometric Self-Energy** <Ref id="4.4.5" label="§4.4.5" />). Affine interpolation at the prescribed endpoints gives the catalytic coefficient (**Catalysis Coefficient** <Ref id="4.4.6" label="§4.4.6" />).

The continuum Gaussian reference and exact lattice peak differ by the explicitly bounded theta correction (**Friction Coefficient** <Ref id="4.4.7" label="§4.4.7" />). Together these relations define the conditional reference coordinates (**Information-Theoretic Foundations** <Ref id="4.4.1" label="§4.4.1" />). Using them in a graph scheduler or scalar closure retains their constitutive premises; the coordinate calculation alone is not a stability or phase-survival theorem.

---

## 4.5 Universal Constructor {#4.5}

We confront the operational necessity of designing a Universal Constructor that can execute topological rewrites while strictly respecting the axioms of causality. Defining an algorithm that mutates the graph requires transforming abstract entropic potential into a concrete mechanical sequence of edge additions and deletions. We must specify a deterministic update mechanism that evaluates the local configuration of the graph to generate a weighted distribution of valid successor states without violating the logical consistency of the timeline.

A constructor that acts randomly without filtering for paradoxes would immediately generate closed timelike curves and destroy the causal order of the universe. If we allowed every energetically favorable transition to occur the graph would quickly become riddled with logical contradictions that render the concept of a consistent history impossible. Furthermore a constructor that operates without thermodynamic modulation would fail to regulate the density of the graph and lead to a catastrophe where the universe collapses into a singularity of infinite connectivity. A mechanism that cannot balance the drive for creation with the necessity of consistency cannot produce a stable spacetime.

We solve this operational challenge by defining the Universal Constructor $\mathcal{R}$ as a multi-stage engine that scans for compliant sites and validates them against the Acyclic Effective Causality constraint and weights them according to their thermodynamic costs. By employing a scan-validate-weight cycle we ensure that every proposed change is both physically motivated and logically sound. This mechanism acts as a biased pump that draws structure from the vacuum and filters the raw potential of the graph through a sieve of thermodynamic and logical constraints to ensure that only robust geometries propagate forward.

---

### 4.5.1 Definition: Universal Constructor {#4.5.1}

:::tip[**Algorithmic Implementation of the Rewrite Rule $\mathcal{R}$ by Thermodynamic Modulation**]
:::

The **Universal Constructor** $\mathcal{R}$ is defined as a stochastic map $\mathcal{R}: \mathbf{AnnCG} \to \mathcal{P}(\mathbf{CG})$ that transforms an annotated graph $(G, \sigma)$ into a probability distribution over potential successor states. The constructor prepares a synchronous discrete-time parallel batch of independent Bernoulli and categorical proposals (subsequently resolved with reciprocal filtering in the evolution operator) via a strictly defined sequence of **Scanning**, **Validation**, and **Weighting**, formally implemented by the following algorithm:

```python
def R(annotated_graph, T, mu, lambda_cat):
    r"""
    Takes an annotated graph T(G) = (G, \sigma) and returns a
    probability distribution over successor graphs \mathbb{P}(G_t+1).
    Constants T, mu, lambda_cat derived in the thermodynamic parameters section (§4.4).
    """
    # --- 1. SCAN & FILTER (The "Brakes") ---
    # Find all PUC-compliant 2-paths (for Addition) and 3-cycles (for Deletion)
    compliant_2_paths = _find_compliant_sites(G)
    existing_3_cycles = _find_all_3_cycles(G)
    
    add_proposals = []
    del_proposals = []
    
    # --- 2. VALIDATE & CALCULATE PROBABILITIES (Engine + Friction) ---
    
    # A) Process all ADD proposals (Generative Drive)
    for (v, w, u) in compliant_2_paths:
        proposed_edge = (u, v)
        
        # A.1) The AEC Pre-Check (Axiom 3 "Brake")
        # Deterministically reject paradoxes before probability calculation
        if not pre_check_aec(G, proposed_edge):
            continue 
            
        # A.2) The Thermodynamic "Engine"
        # Base probability is 1.0 (Barrierless Creation at Criticality)
        P_thermo_add = 1.0
        
        # A.3) The "Friction" (Modulation by Local Stress)
        stress = measure_local_stress(G, {v, w, u})
        f_friction = exp(-mu * stress)
        
        # The full probability for this single event
        P_acc = f_friction * P_thermo_add
        
        # Assign Monotonic Timestamp
        H_new = 1 + max([H[e] for e in G.in_edges(u)] or [0])
        add_proposals.append( (proposed_edge, H_new, P_acc) )

    # B) Process all DELETE proposals (Entropic Balance)
    for cycle in existing_3_cycles:
        # B.1) The Thermodynamic "Engine"
        # Base probability is 0.5 (Entropic Penalty of Erasure)
        P_del_thermo = 0.5
        
        # B.2) The "Catalysis" & "Friction" (Modulation by Local Stress)
        # Stress *excluding* this cycle's own contribution: s_c = max(0, sum_{v in c} s_G(v) - 1)
        stress = max(0, measure_local_stress(G, cycle.nodes) - 1)
        f_catalysis = 1 + lambda_cat * stress
        f_friction = exp(-mu * stress)
        
        # The full probability for this single event
        P_del = min(1.0, f_catalysis * f_friction * P_del_thermo)
        del_proposals.append( (cycle, P_del) )

    # --- 3. RETURN THE PROBABILITY DISTRIBUTION ---
    # The output is the ensemble of weighted proposals.
    # The realization (sampling/collapse) occurs in the Evolution Operator U (§4.6).
    return (add_proposals, del_proposals)
```

This implementation adheres to the Micro/Macro separation principle, operating exclusively on local variables with universal constants derived in **Information-Theoretic Foundations & Modulus Invariance** <Ref id="4.4" label="§4.4" />.

**Lean 4 (`QBD.Ch04.Defs`):**

```lean
/-- §4.5.1. The discrete scan yields candidates with data for weighting the frozen proposals. -/
structure UniversalConstructor {N : Nat} (G : TimestampedGraph (Fin N)) where
  additions : (Fin N × Fin N × Fin N) → Prop
  deletions : (Fin N × Fin N × Fin N) → Prop
  additions_spec : ∀ v w u, additions (v, w, u) ↔ AdditionMode G v w u
  deletions_spec : ∀ v w u, deletions (v, w, u) ↔ DeletionMode G v w u
```

### 4.5.1.1 Commentary: Algorithmic Agency {#4.5.1.1}

:::info[**Stochastic Partitioning of Proposal and Realization in Constructor Dynamics**]
:::

Designing the Universal Constructor $\mathcal{R}$ to decouple proposal generation from stochastic collapse is essential for maintaining causal integrity across the pre-geometric graph. Unlike Gillespie's asynchronous continuous-time next-reaction stochastic simulation algorithm <Cite id="A.67" label="(Gillespie, 1977)" />, which selects a single reaction event per exponentially distributed waiting time, the constructor assembles a synchronous discrete-time parallel batch of independent Bernoulli addition trials and categorical triangle-deletion trials on the frozen snapshot, deferring reciprocal conflict filtering and excision to the evolution operator $\mathcal{U}$. By separating the mechanical enumeration of candidate graph rewrites from their physical realization, the theory places the origin of thermodynamic irreversibility strictly within the state sampling step executed by the evolution operator $\mathcal{U}$.

Furthermore, the candidate proposal search space enforces strict $O(1)$ two-hop parent-uniqueness filtering around active vertices alongside the bounded-horizon Acyclicity Evaluation Check cutoff $L_{\mathrm{cut}} = \lfloor \log_2 N \rfloor + 3$. In simulator execution, this truncated guard provides a scalable classical approximation whose missed-witness estimate assumes fixed degree $\le 3$ and uniform conditional height-comparison probability $p < 1/4$ (**Bounded Reverse-Witness Misses** <Ref id="2.7.4" label="§2.7.4" />). Independently, single-edge frozen snapshot checking omits post-merge target-diagonal batch closure (**Batch Causal Preservation under Dominance** <Ref id="2.7.8" label="§2.7.8" />).

Meanwhile, immutable occurrence ordering ($D^+$) remains unconditionally acyclic under all admissible scheduler updates (**Exact Poset Invariance** <Ref id="2.7.5" label="§2.7.5" />). This purely classical causal admission filter relies strictly on classical diagonal occupancy constraints codified in Chapter 3 and is completely distinct from quantum error-correcting code recovery, whose fault-tolerant stabilizer constructions are deferred until Chapter 10.

This operational pipeline operates within a dual time architecture distinguishing global logical scheduling time $t_L \in \mathbb{N}_0$ from emergent physical proper time $t_{\mathrm{phys}}$. When an execution tick produces no accepted additions and no accepted deletions ($\mathcal{A}_{t_L} = \emptyset \land \mathcal{D}_{t_L} = \emptyset$), the evolution operator acts as the identity map ($\mathcal{U}(G_{t_L}) = G_{t_L}$), and emergent physical time pauses ($\Delta t_{\mathrm{phys}} \equiv 0$). In finite-lattice simulations, the operational **first-pause stopping time** $\tau_{\mathrm{homeo}} \equiv \tau_1 := \inf \{ t_L \ge 1 \mid \mathcal{A}_{t_L}^{\mathrm{ret}} = \emptyset \land \mathcal{D}_{t_L} = \emptyset \}$ (evaluated after reciprocal filtering) halts iteration at the first realized inactive tick ($K = 1$). Because active configurations ($N_3 > 0$) retain strictly positive single-tick continuation and deletion probabilities ($K(G,G) < 1$), $\tau_{\mathrm{homeo}}$ marks a realized first pause on the active metastable manifold rather than an absorbing vacuum state ($N_3 = 0$); bounded runs terminate either by quiet-tick arrest ($\tau_K \le T_{\max}$, $N_3 > 0$), by $T_{\max}$ horizon censorship ($N_3 > 0$ without $K$ trailing quiet ticks), or by absorbing extinction ($N_3 = 0$). The **Phase Space Sweep** <Ref id="5.3.3" label="§5.3.3" /> uses this single-tick stopping rule. Multi-tick persistence sensitivity ($K \in \{1, 2, 5, 10\}$) and unstopped fixed-horizon checks ($K = \infty$) are analyzed separately in the multi-scale benchmark synthesis.

---

### 4.5.2 Definition: Catalytic Tension Factor {#4.5.2}

:::tip[**Syndrome-Response Function Modulating Base Probabilities via Catalytic Tension Factor**]
:::

Let $s_G(v) = |\mathcal{C}_3(v)|$ denote the count of directed **3-cycles** incident to vertex $v$. For a candidate closing edge $e_a = (u, v)$ bridging an open 2-path $v \to w \to u$, define the local triad addition stress $s_a(v, w, u) = \sum_{x \in \{v, w, u\}} s_G(x)$, and for an existing cycle $c \in \mathcal{C}_3(G)$, define the self-excluded deletion stress $s_c = \max\!\left(0, \sum_{x \in c} s_G(x) - 1\right)$. The mode-separated **Catalytic Tension Factor** $(\chi_{\mathrm{add}}, \chi_{\mathrm{del}})$ modulates the thermodynamic baselines as

$$
\chi_{\mathrm{add}}(s_a) = e^{-\mu s_a}, \qquad \chi_{\mathrm{del}}(s_c) = (1 + \lambda s_c)e^{-\mu s_c},
$$

yielding the operational acceptance probabilities $p_a = \chi_{\mathrm{add}}(s_a)\mathbb{P}_{\text{acc,thermo}} = e^{-\mu s_a}$ for edge addition and $q_c = \min\{1, \chi_{\mathrm{del}}(s_c)\mathbb{P}_{\text{del,thermo}}\} = \min\!\left\{1, \tfrac{1}{2}(1 + \lambda s_c)e^{-\mu s_c}\right\}$ for triangle deletion (**Universal Constructor** <Ref id="4.5.8" label="§4.5.8" />).

1.  **Addition Friction ($\chi_{\mathrm{add}}$):** Pure exponential steric damping by the candidate triad's 3-vertex cycle-incidence sum $s_a$, suppressing edge additions in crowded regions without catalytic boost (**Addition Probability** <Ref id="4.5.6" label="§4.5.6" />).
2.  **Deletion Catalysis and Friction ($\chi_{\mathrm{del}}$):** Affine linear catalytic scaling $(1 + \lambda s_c)$ (**Catalysis Coefficient** <Ref id="4.4.6" label="§4.4.6" />) combined with exponential neighborhood friction $e^{-\mu s_c}$ in the self-excluded deletion stress $s_c$. Multiplication by the one-half entropic baseline yields the operational deletion probability (**Deletion Probability** <Ref id="4.5.7" label="§4.5.7" />).

**Lean 4 (`QBDMathlib.Ch04.Defs`):**

```lean
def additionTension (friction stress : ℝ) : ℝ := Real.exp (-friction * stress)
def deletionTension (friction catalysis stress : ℝ) : ℝ :=
  (1 + catalysis * stress) * additionTension friction stress
```

### 4.5.2.1 Commentary: Adaptive Feedback {#4.5.2.1}

:::info[**Interpretation of Catalysis and Friction**]
:::

The Catalytic Tension Factor serves as the critical interface between the Awareness Layer (diagnosis) and the Action Layer (dynamics). It transforms abstract diagnostic data (local cycle-incidence counts) into concrete kinetic bias. The duality of this function, affine linear catalysis for relief and exponential friction for caution, embeds a sophisticated negative feedback loop directly into the micro-physics of the vacuum.

Consider the physical implications: High stress (measured by local 3-cycle incidence $s_c$) catalyzes deletions via the mode-specific application of $\lambda$, effectively accelerating the decay of unstable structures while remaining regulated by the steric friction factor $e^{-\mu s_c}$. Simultaneously, friction curbs additions in these same dense regions, preventing the system from adding fuel to the fire. By explicitly separating these mode-dependent laws, the theory allows the universe to navigate the "Goldilocks zone" of density. It prevents both runaway crystallization (the Small World catastrophe where every point connects to every other) and total dissolution (where structure evaporates faster than it can form). This function is the thermostat of the cosmos.

---

### 4.5.3 Definition: Addition Mode {#4.5.3}

:::tip[**Constructive Operation Proposing Edge Additions via Addition Mode**]
:::

The **Addition Mode** is defined as the constructive operation of the Action Layer, operating on a set of compliant **2-Path** <Ref id="1.2.5" label="§1.2.5" /> structures. It generates a set of tuples `(proposed_edge, H_new, P_acc)`, where $P_{acc}$ is the friction-damped probability derived from the **Catalytic Tension Factor** <Ref id="4.5.2" label="§4.5.2" />.

**Lean 4 (`QBD.Ch04.Defs`):**

```lean
/-- §4.5.3. Addition candidates are absent return chords with PUC and AEC checks. -/
def AdditionMode {N : Nat} (G : TimestampedGraph (Fin N)) (v w u : Fin N) : Prop :=
  GeometricConstructibility G.toDiGraph v w u ∧
    Ch02.ThreeDistinct v w u ∧ ¬ G.edges (u, v) ∧
    AcyclicEffectiveCausality ((addRecordedEdge (u, v) (newCreationHeight G u) G).toRel)
```

### 4.5.3.1 Commentary: Generative Drive {#4.5.3.1}

:::info[**Bias Toward Complexity**]
:::

Addition is the default drive of the system: the "inertial" tendency of the vacuum. Because the base acceptance probability is unity ($\mathbb{P} = 1$) under the $T_c = \ln 2$ normalization (and for every $T > 0$ in the purely entropic $\Delta U = 0$ baseline of **Information Modulus & Prior Uniqueness** <Ref id="4.4.2" label="§4.4.2" />), the vacuum naturally seeks to close open paths.

Crucially, the generative drive of edge additions is strictly audited by the Acyclic Effective Causality (AEC) pre-check, which acts as the absolute guardian of the timeline. The pre-check deterministically rejects any proposed edge that would close a causal loop, elevating the arrow of time to a hard, logical constraint rather than a statistical average. This gatekeeping mechanism introduces a fundamental physical asymmetry: while edge additions must undergo verification to prevent retroactive paradoxes, edge deletions require no such check. Removing connections can never introduce cycles or closed loops. The asymmetry between constructing and dismantling structure establishes a non-trivial directionality in the evolution of spacetime, demonstrating that thermodynamic irreversibility is deeply intertwined with logical consistency.

---

### 4.5.4 Definition: Deletion Mode {#4.5.4}

:::tip[**Destructive Operation Proposing Edge Removals via Deletion Mode**]
:::

The **Deletion Mode** is defined as the destructive operation of the Action Layer, acting on directed 3-cycles governed by the **Geometric Quantum** <Ref id="2.3.3" label="§2.3.3" />. It generates a set of cycle-level proposal tuples `(cycle, P_del)`, where $P_{\mathrm{del}}$ is the catalysis-boosted, friction-damped trigger probability derived from the **Catalytic Tension Factor** <Ref id="4.5.2" label="§4.5.2" />; whenever a cycle triggers during realization, one of its three directed edges is selected uniformly at random for excision.

**Lean 4 (`QBD.Ch04.Defs`):**

```lean
/-- §4.5.4. Deletion candidates are old directed triangles. -/
def DeletionMode {N : Nat} (G : TimestampedGraph (Fin N)) (v w u : Fin N) : Prop :=
  Ch02.ThreeDistinct v w u ∧ G.toDiGraph.ThreeCycle v w u
```

### 4.5.4.1 Commentary: Pruning and Balance {#4.5.4.1}

:::info[**Prevention of the Small World Catastrophe**]
:::

Without the counterbalancing process of structural edge deletion, the uninhibited generative drive would relentlessly saturate the graph with adjacencies until it collapsed into a complete graph ($K_N$). This runaway crystallization would destroy all spatial locality, topological metrics, and dimensional distinctions across the substrate. Deletion mode provides the essential pruning mechanism required to maintain network sparsity, metric stability, and low-complexity vacuum baselines.

Crucially, the deletion operator targets existing geometric **3-cycles** rather than removing arbitrary spatial edges. This geometric specificity ensures that the substrate dissolves area quanta back into the vacuum without severing vital causal pathways or leaving orphaned vertices. Targeted simplicial dissolution maintains the topological integrity of the emergent manifold while regulating geometric density, analogous to cellular apoptosis preserving biological form in living tissues.

---

### 4.5.5 Theorem: Universal Constructor {#4.5.5}

:::info[**Thermodynamic Transition Probabilities by Feedback Modulation of the Rewrite Map**]
:::

Let $\mathcal{R}$ denote the Universal Constructor stochastically mapping annotated graphs. Then the base thermodynamic acceptance probability is $\mathbb{P}_{\text{acc,thermo}} = 1$ for edge addition and $\mathbb{P}_{\text{del,thermo}} = 1/2$ for edge deletion; moreover, the local rewrite rates are modulated by the Catalytic Tension Factor.

### 4.5.5.1 Commentary: Argument Outline {#4.5.5.1}

:::tip[**Structure of the Universal Constructor Argument via Addition Probability and Deletion Probability**]
:::

The proof proceeds via Direct Construction, demonstrating that the base transition probabilities are established by entropic dominance and local stress feedback.

```text
• 4.5.5 Theorem Universal Constructor  [by construction]
│
├── 4.5.6 Lemma: Addition Probability
│   ├── 4.5.6.1 Proof: Addition Probability
│   ├── 4.5.6.2 Validation: Lean 4 and Mathlib
│   └── 4.5.6.3 Commentary: Generative Drive
│
├── 4.5.7 Lemma: Deletion Probability
│   ├── 4.5.7.1 Proof: Deletion Probability
│   ├── 4.5.7.2 Validation: Lean 4 Core
│   ├── 4.5.7.3 Validation: Lean 4 and Mathlib
│   └── 4.5.7.4 Commentary: Detailed Balance
│
└── 4.5.8 Proof: Universal Constructor
    ├── 4.5.8.1 Example: Closing and Reopening a Triangle
    └── 4.5.8.2 Validation: Lean 4 and Mathlib
```

---

### 4.5.6 Lemma: Addition Probability {#4.5.6}

:::info[**Unitary Thermodynamic Acceptance Probability via Edge Creation**]
:::

Let $\mathbb{P}_{\text{acc,thermo}}$ denote the base thermodynamic acceptance probability for edge creation in the critical vacuum regime under the barrierless free energy condition of **Information Modulus & Prior Uniqueness** <Ref id="4.4.2" label="§4.4.2" />. Then $\mathbb{P}_{\text{acc,thermo}}$ is identically equal to 1.

### 4.5.6.1 Proof: Addition Probability {#4.5.6.1}

:::tip[**Derivation of Barrierless Addition from Free Energy Minimization**]
:::

**I. Thermodynamic Factor and Barrierless Condition**

Let $T>0$ and let the clipped exponential Metropolis-Hastings acceptance factor <Cite id="A.127" label="(Metropolis et al., 1953)" /> <Cite id="A.83" label="(Hastings, 1970)" /> be

$$
P_{thermo}=\min\{1,e^{-\Delta F/T}\},\qquad
\Delta F=\Delta E-T\Delta S
$$

in the supplied kernel (**Addition Mode** <Ref id="4.5.3" label="§4.5.3" />). For the bit-creation baseline, $\Delta S=\ln2$ (**Information Modulus & Prior Uniqueness** <Ref id="4.4.2" label="§4.4.2" />). Therefore

$$
-\frac{\Delta F}{T}=\ln2-\frac{\Delta E}{T},\qquad
P_{thermo}=\min\{1,2e^{-\Delta E/T}\}.
$$

**II. Exact Saturation Range**

The barrierless condition is $\Delta F\le0$. Since $T>0$, it is equivalent to

$$
\Delta E-T\ln2\le0
\ \Longleftrightarrow\ \frac{\Delta E}{T}\le\ln2.
$$

In that range,

$$
\ln2-\frac{\Delta E}{T}\ge0
\ \Longrightarrow\ e^{-\Delta F/T}\ge1
\ \Longrightarrow\ P_{thermo}=1.
$$

In particular, the declared $\Delta E=0$ baseline gives $e^{-\Delta F/T}=e^{\ln2}=2$ and hence $P_{thermo}=1$ exactly, without a large-volume limit.

**III. The Stated Channel-Energy Examples**

For the supplied microscopic channel value $\varepsilon_0=\ln2/3$ and $T_c=\ln2$ (**Dimensional Equipartition** <Ref id="4.4.4" label="§4.4.4" />),

$$
\frac{\varepsilon_0}{T_c}=\frac13.
$$

The logarithm satisfies

$$
\ln2=\int_1^2\frac{\mathrm dx}{x}
>\int_1^2\frac12\,\mathrm dx=\frac12>\frac13.
$$

Therefore $\Delta F/T_c=1/3-\ln2<0$ and

$$
P_{thermo}=\min\{1,e^{\ln2-1/3}\}=1.
$$

For the separately stated quarter-unit example, $\Delta E/T_c=1/4<1/2<\ln2$. Therefore

$$
-\Delta F/T_c=\ln2-\tfrac14>0,\qquad
P_{thermo}=\min\{1,e^{\ln2-1/4}\}=1.
$$

Both conclusions are conditional on their supplied energy normalizations.

**IV. Scope of the Factor**

Writing the full admissible-proposal acceptance as $P_{acc}=\chi_{\mathrm{add}}(s_a)P_{thermo}$ gives, within the barrierless range,

$$
P_{acc}=\chi_{\mathrm{add}}(s_a)\cdot1=\chi_{\mathrm{add}}(s_a)=e^{-\mu s_a}.
$$

The exact claim about the thermodynamic factor is consequently (**Addition Probability** <Ref id="4.5.6" label="§4.5.6" />)

$$
\boxed{\Delta F\le0,\quad T>0\ \Longrightarrow\ P_{thermo}=1.}
$$

Q.E.D.

### 4.5.6.2 Type-Theoretic Validation via Lean 4 and Mathlib {#4.5.6.2}

:::note[**Lean 4 Encoding of Addition Probability via Exponential Stress Damping**]
:::

Type-theoretic certification of the barrierless baseline and unit-interval bounds established in **Addition Probability** <Ref id="4.5.6" label="§4.5.6" /> proceeds via the following verification strategy:

1.  **Model:** Real-valued exponential damping weights parameterized by nonnegative friction and local triangle stress represent single-candidate addition probabilities.
2.  **Certified Claims:** The module certifies unit probability at zero stress, exact exponential baseline evaluation, and strict membership in $(0, 1]$ for all nonnegative friction and stress values in **Addition Probability** <Ref id="4.5.6.1" label="§4.5.6.1" />.
3.  **Scope Boundary:** The bounds apply to individual frozen-snapshot candidate addition weights under nonnegative friction and stress. Multi-candidate concurrent correlations are handled in the tick-evolution kernel.

```lean
module

public import QBDMathlib.Ch04.L4_4_2_InformationModulus

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem barrierless_addition {T E S : ℝ} (temperature : 0 < T)
    (barrierless : freeEnergy T E S ≤ 0) : thermoAcceptance T E S = 1 := by
  apply min_eq_left
  rw [← Real.exp_zero]
  exact Real.exp_le_exp.mpr (div_nonneg (neg_nonneg.mpr barrierless) temperature.le)

theorem addition_baseline {T : ℝ} (temperature : 0 < T) :
    thermoAcceptance T 0 informationModulus = 1 := by
  rw [zero_energy_temperature_cancels temperature, informationModulus, Real.exp_log (by norm_num)]
  norm_num

theorem addition_probability_bounds {μ s : ℝ} (mu : 0 ≤ μ) (stress : 0 ≤ s) :
    0 < additionProbability μ s ∧ additionProbability μ s ≤ 1 :=
  ⟨Real.exp_pos _, by
    unfold additionProbability additionTension
    rw [← Real.exp_zero]
    exact Real.exp_le_exp.mpr (by nlinarith)⟩

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.barrierless_addition
#print axioms QBDMathlib.Ch04.addition_baseline
#print axioms QBDMathlib.Ch04.addition_probability_bounds
```

**Verification Summary:**

The machine-checked proofs confirm that zero-stress addition is barrierless with probability one, verify the exponential damping baseline, and establish that addition probability lies strictly in $(0, 1]$ for all nonnegative parameters. Concurrent multi-site interference remains outside this single-candidate weight check. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the probability bounds of **Addition Probability** <Ref id="4.5.6" label="§4.5.6" />.

### 4.5.6.3 Commentary: Generative Drive {#4.5.6.3}

:::info[**Interpretation of Unitary Creation Probability in Graph Expansion**]
:::

We show that the base probability for edge creation is unity at the critical temperature. This generative drive represents the fundamental bias of the vacuum toward establishing new relations, establishing an arrow of structural growth. The cost of instantiating a new relation is exactly balanced by the entropic gain of the new configuration.

Crucially, this drive is audited by the Acyclic Effective Causality (AEC) pre-check, which serves as the absolute guardian of the timeline. The pre-check rejects any proposed edge that would close a causal loop, elevating the arrow of time to a hard, logical constraint rather than a statistical average. This gatekeeping mechanism introduces a fundamental physical asymmetry: while edge additions must undergo verification to prevent retroactive paradoxes, edge deletions require no such check, creating a non-trivial directionality in the evolution of spacetime.

Unity here is the saturated thermodynamic factor under the stated barrierless condition. It is not a statement that every candidate is legal, that every site is sampled or that the stress-modulated probability is one. The comparison with the channel-energy examples consumes their proposed normalizations; it does not derive the energy scales or extend saturation to arbitrary energy barriers. This distinction keeps the arithmetic acceptance result separate from the physical arguments determining the available proposals.

---

### 4.5.7 Lemma: Deletion Probability {#4.5.7}

:::info[**Half-unit thermodynamic deletion probability via Deletion Probability**]
:::

Let $\mathbb{P}_{\text{del,thermo}}$ denote the base thermodynamic deletion probability for geometric quanta in the critical vacuum regime. Then $\mathbb{P}_{\text{del,thermo}}$ is identically equal to $1/2$ (**Entropy of Closure** <Ref id="4.4.3" label="§4.4.3" />).

### 4.5.7.1 Proof: Deletion Probability {#4.5.7.1}

:::tip[**Limit Evaluation via Entropic Dominance**]
:::

**I. Entropic Baseline**

The base deletion convention uses $T>0$, $\Delta E=0$ and the loss of one bit, $\Delta S=-\ln2$ (**Information Modulus & Prior Uniqueness** <Ref id="4.4.2" label="§4.4.2" />), with the bit-loss input supplied by the closure-entropy model (**Entropy of Closure** <Ref id="4.4.3" label="§4.4.3" />). The thermodynamic rule gives

$$
\begin{aligned}
\Delta F_{base}&=0-T(-\ln2)=T\ln2,\\
-\Delta F_{base}/T&=-\ln2,\\
Q_{base}&=\min\{1,e^{-\ln2}\}
=\min\{1,\tfrac12\}=\tfrac12.
\end{aligned}
$$

**II. Separation from a Nonzero Released Energy**

For a released internal energy $\varepsilon\ge0$, the energy change is instead $\Delta E=-\varepsilon$. Keeping the same entropy change gives

$$
\begin{aligned}
\Delta F(\varepsilon)&=-\varepsilon+T\ln2,\\
-\Delta F(\varepsilon)/T&=\frac\varepsilon T-\ln2,\\
Q(\varepsilon)&=\min\{1,\tfrac12e^{\varepsilon/T}\}.
\end{aligned}
$$

The cases are therefore

$$
Q(\varepsilon)=\begin{cases}
\tfrac12,&\varepsilon=0,\\
\tfrac12 e^{\varepsilon/T}\in(\tfrac12,1),&0<\varepsilon<T\ln2,\\
1,&\varepsilon\ge T\ln2.
\end{cases}
$$

For the supplied channel energy at $T_c=\ln2$, the ratio is $(\ln2/3)/\ln2=1/3<\ln2$. The unclipped value is therefore $Q=\tfrac12e^{1/3}$. The first five terms of the exponential series give

$$
\sum_{j=0}^4\frac{(1/3)^j}{j!}
=1+\frac13+\frac1{18}+\frac1{162}+\frac1{1944}
=\frac{2713}{1944}.
$$

The first omitted term is $1/29160$. Each following term is at most $1/18$ times the preceding term, so

$$
\frac{2713}{3888}
<Q\le
\frac{2713}{3888}+\frac{1}{2\cdot29160}\frac{1}{1-1/18}.
$$

These endpoints lie between $0.69775$ and $0.69785$, so $Q\approx0.6978$ to four decimal places.

This is the nonzero-energy correction, rather than the base factor.

**III. Limit and Baseline Identity**

If a family of energy normalizations satisfies $\varepsilon/T\to0$, continuity of the exponential gives

$$
\lim_{\varepsilon/T\to0}Q(\varepsilon)
=\min\{1,\tfrac12e^0\}=\tfrac12.
$$

The base value itself requires no limiting argument. Together with the base addition value, it satisfies

$$
P_{base}=1,\qquad Q_{base}=\tfrac12,\qquad
\frac{Q_{base}}{P_{base}}=\frac12.
$$

Thus the specified thermodynamic deletion baseline is exactly (**Deletion Probability** <Ref id="4.5.7" label="§4.5.7" />)

$$
\boxed{Q_{\mathrm{del},\mathrm{thermo}}^{base}=\tfrac12\qquad
(T>0,\ \Delta E=0,\ \Delta S=-\ln2).}
$$

Q.E.D.

### 4.5.7.2 Type-Theoretic Validation via Lean 4 Core {#4.5.7.2}

:::note[**Lean 4 Encoding of Isolated Cycle Stress via Canonical Triad Participation**]
:::

Type-theoretic certification of the unit vertex-participation count and exact self-stress value on an isolated three-cycle established in **Deletion Probability** <Ref id="4.5.7" label="§4.5.7" /> proceeds via the following verification strategy:

1.  **Model:** The canonical timestamped three-vertex closed triad `isolatedTriangle` built from `closedTriad` together with `vertexStress` and `deletionStress`.
2.  **Certified Claims:** Decidable kernel evaluation proves `canonical_triad_vertex_participation` (every vertex of the isolated triad participates in exactly $1$ cycle) and `isolated_3cycle_self_stress_eq_two` (the net deletion self-stress equals $2$).
3.  **Scope Boundary:** This Core module certifies the exact discrete stress count on the isolated triad; real-valued deletion probabilities and catalytic weights are certified in the companion Mathlib module.

```lean
module

public import QBD.Ch04.L4_4_3_ClosurePathCounts

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

def isolatedTriangle : TimestampedGraph (Fin 3) := ⟨closedTriad, fun _ => 0⟩

theorem canonical_triad_vertex_participation (v : Fin 3) :
    vertexStress isolatedTriangle v = 1 := by
  have all : ∀ u : Fin 3, vertexStress isolatedTriangle u = 1 := by decide
  exact all v

theorem isolated_3cycle_self_stress_eq_two :
    deletionStress isolatedTriangle 0 1 2 = 2 := by decide

end QBD.Ch04

#print axioms QBD.Ch04.canonical_triad_vertex_participation
#print axioms QBD.Ch04.isolated_3cycle_self_stress_eq_two
```

**Verification Summary:**

Kernel evaluation confirms that each vertex of an isolated three-cycle carries unit cycle participation and that subtracting the unit offset leaves an exact deletion self-stress of $2$. Real-valued deletion probabilities using this discrete self-stress are certified in the companion Mathlib validation. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the discrete stress count of **Deletion Probability** <Ref id="4.5.7" label="§4.5.7" />.

### 4.5.7.3 Type-Theoretic Validation via Lean 4 and Mathlib {#4.5.7.3}

:::note[**Lean 4 Encoding of Deletion Probability via Catalytic Tension and Detailed Balance Ratio**]
:::

Type-theoretic certification of the deletion probability bounds, ratio identity, and four-outcome triangle law established in **Deletion Probability** <Ref id="4.5.7" label="§4.5.7" /> proceeds via the following verification strategy:

1.  **Model:** Capped catalytic deletion weights, Core isolated three-cycle stress counts, deletion-to-addition ratios, and four-outcome triangle deletion distributions represent local pruning probabilities.
2.  **Certified Claims:** The module certifies the zero-stress deletion baseline, unit-interval probability bounds, the exact deletion-to-addition ratio below the cap, and normalization of the four-outcome triangle deletion law in **Deletion Probability** <Ref id="4.5.7.1" label="§4.5.7.1" />.
3.  **Scope Boundary:** The certificate verifies single-triangle deletion weights and normalization under nonnegative parameters. Multi-triangle shared-edge deletion overlaps are handled by the frozen-tick pushforward.

```lean
module

public import QBDMathlib.Ch04.L4_4_2_InformationModulus
public import QBD.Ch04.L4_5_7_IsolatedCycleStress
public import Mathlib.Algebra.BigOperators.Option

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem deletion_baseline {T : ℝ} (temperature : 0 < T) :
    thermoAcceptance T 0 (-informationModulus) = 1 / 2 := by
  rw [zero_energy_temperature_cancels temperature, informationModulus, Real.exp_neg,
    Real.exp_log (by norm_num)]
  norm_num

theorem deletion_probability_bounds {μ catalyst s : ℝ} (cat : 0 ≤ catalyst) (stress : 0 ≤ s) :
    0 < deletionProbability μ catalyst s ∧ deletionProbability μ catalyst s ≤ 1 := by
  unfold deletionProbability deletionTension additionTension
  have product := mul_nonneg cat stress
  exact ⟨lt_min (by norm_num) (by positivity), min_le_left _ _⟩

theorem deletion_to_addition_ratio (μ catalyst s : ℝ) :
    deletionProbability μ catalyst s / additionProbability μ s =
      min (Real.exp (μ * s)) ((1 + catalyst * s) / 2) := by
  unfold deletionProbability deletionTension additionProbability additionTension
  rw [← min_div_div_right (Real.exp_pos _).le]
  congr 1
  · rw [one_div, ← Real.exp_neg]
    congr 1
    ring
  · field_simp [Real.exp_ne_zero]

theorem triangle_deletion_law (q : ℝ) (q₀ : 0 ≤ q) (q₁ : q ≤ 1) :
    (∀ x, 0 ≤ triangleDeletionWeight q x) ∧ ∑ x, triangleDeletionWeight q x = 1 := by
  constructor
  · intro x
    cases x <;> simp [triangleDeletionWeight] <;> linarith
  · rw [Fintype.sum_option]
    simp [triangleDeletionWeight]
    ring

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.deletion_baseline
#print axioms QBDMathlib.Ch04.deletion_probability_bounds
#print axioms QBDMathlib.Ch04.deletion_to_addition_ratio
#print axioms QBDMathlib.Ch04.triangle_deletion_law
```

**Verification Summary:**

The machine-checked proofs establish the baseline deletion probability, unit-interval bounds, exact catalytic deletion-to-addition ratio, and normalization of the four-outcome triangle deletion law. Shared-edge overlap between distinct triangles is resolved separately in the synchronous tick kernel. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the deletion-law claims of **Deletion Probability** <Ref id="4.5.7" label="§4.5.7" />.

### 4.5.7.4 Commentary: Detailed Balance {#4.5.7.4}

:::info[**Engine of Growth**]
:::

The fundamental asymmetry between Addition ($1.0$) and Deletion ($0.5$) constitutes the thermodynamic engine of the universe. It creates a net flow towards structure, a "pressure" to evolve. The universe builds twice as fast as it decays provided the local stress is low.

Equilibrium is only reached when the friction from rising density ($\mu$) suppresses the addition rate enough to match the deletions or when catalysis ($\lambda_{cat}$) boosts the deletion rate to match the additions. This dynamic balance defines the emergent geometry. The "shape" of space is effectively the surface where these two opposing forces, the drive to connect and the drive to simplify, reach a standoff. This is why the universe is not a static crystal but a dynamic foam, constantly seething with creation and destruction even at equilibrium.

The factor one half is the declared purely entropic baseline. A nonzero released energy changes the thermodynamic acceptance even at fixed critical temperature, as the explicit expression shows. Increasing graph size does not by itself send that local energy to zero; a system-size limit needs a specified energy normalization. Finally, a ratio of two acceptance factors alone is not detailed balance for a full graph transition kernel unless the forward and reverse proposal probabilities and state weights have also been accounted for.

---

### 4.5.8 Proof: Universal Constructor {#4.5.8}

:::tip[**Synthesis of Transition Probabilities via Feedback Loops in Constructor Dynamics**]
:::

**I. Stochastic Update Map**

Let the annotated graph $(G, \sigma)$ evolve stochastically under the constructor map $\mathcal{R}$. The transition probabilities decompose into a base thermodynamic factor and a local syndrome-response factor.

**II. Base Probability Calibration**

The base thermodynamic probabilities are evaluated under the $T_c = \ln 2$ energy-scale normalization. Edge additions occur barrierless with unitary probability $\mathbb{P}_{\text{acc,thermo}} = 1$ according to **Addition Probability** <Ref id="4.5.6" label="§4.5.6" />. Edge deletions face an entropic barrier, yielding a half-unit probability $\mathbb{P}_{\text{del,thermo}} = 1/2$ according to **Deletion Probability** <Ref id="4.5.7" label="§4.5.7" />.

Writing $p_{\mathrm{bare}}$ and $q_{\mathrm{bare}}$ for the two thermodynamic baselines, the zero addition barrier and one-bit deletion cost give

$$
\begin{aligned}
p_{\mathrm{bare}}&=e^0=1,\\
q_{\mathrm{bare}}&=e^{-\log 2}
=\frac{1}{e^{\log 2}}
=\frac12.
\end{aligned}
$$

**III. Dynamic Modulation**

The base probabilities are modulated by the Catalytic Tension Factor defined in **Catalytic Tension Factor** <Ref id="4.5.2" label="§4.5.2" />. Adding edges is damped exponentially by local stress, whereas deleting edges is catalyzed linearly by syndrome resolution.

Let $s_a$ be the stress of an eligible addition and $s_c$ the stress of an old triangle deletion trial. Multiplying the baselines by the stress factors and clipping the deletion trial probability at one gives

$$
\begin{aligned}
p_a&=p_{\mathrm{bare}}e^{-\mu s_a}
=e^{-\mu s_a},\\
\widetilde q_c&=q_{\mathrm{bare}}(1+\lambda s_c)e^{-\mu s_c}
=\tfrac12(1+\lambda s_c)e^{-\mu s_c},\\
q_c&=\min\{1,\widetilde q_c\}.
\end{aligned}
$$

For nonnegative stress and parameters, $-\mu s_a\le0$ and $1+\lambda s_c\ge1$. Therefore

$$
0<p_a\le1,\qquad
0\le\widetilde q_c,\qquad
0\le q_c\le1.
$$

The addition outcome probabilities sum to $(1-p_a)+p_a=1$. Under the uniform edge choice in **Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />, the old triangle trial assigns probability $1-q_c$ to no trigger and probability $q_c/3$ to each edge choice. Explicitly,

$$
\begin{aligned}
\Pr(\text{choose }e_j)&=\Pr(\text{trigger})\Pr(\text{choose }e_j\mid\text{trigger})
=q_c\cdot\frac13=\frac{q_c}{3}, \qquad j\in\{1,2,3\},\\
(1-q_c)+\sum_{j=1}^3\frac{q_c}{3}
&=(1-q_c)+q_c=1.
\end{aligned}
$$

At zero stress these factors recover the baselines,

$$
p_a\big|_{s_a=0}=1\cdot e^0=1,\qquad
q_c\big|_{s_c=0}=\min\{1,\tfrac12(1+\lambda\cdot0)e^0\}=\tfrac12.
$$

**IV. Microscopic Rate-Inversion Threshold**

For a comparison at common stress $s=s_a=s_c\ge0$ and positive $\mu,\lambda$, the addition probability is positive. Dividing the clipped deletion probability by it gives

$$
\frac{q_c(s)}{p_a(s)}
=\frac{\min\{1,\tfrac12(1+\lambda s)e^{-\mu s}\}}{e^{-\mu s}}
=\min\left\{e^{\mu s},\frac{1+\lambda s}{2}\right\}.
$$

The second term equals one exactly when $1+\lambda s=2$, or $s=s_*=1/\lambda$. The first term is at least one for $s\ge0$ and strictly greater than one for $s>0$. Therefore

$$
\begin{array}{c|c|c}
\text{stress}&(1+\lambda s)/2&\text{channel comparison}\\\hline
0\le s<s_*&<1&q_c(s)<p_a(s)\\
s=s_*&=1&q_c(s)=p_a(s)\\
s>s_*&>1&q_c(s)>p_a(s)
\end{array}
$$

In the last row both arguments of the minimum exceed one, so the strict inequality also holds when the deletion probability is clipped. At the canonical $\lambda_0=e-1$ from **Catalysis Coefficient** <Ref id="4.4.6" label="§4.4.6" />, the series $e=1+1+\sum_{j\ge2}1/j!>2$ gives $0<s_*<1$. In particular the equal-stress comparison at the isolated triad's stress two is

$$
\frac{q_c(2)}{p_a(2)}
=\min\{e^{2\mu_0},\tfrac12+\lambda_0\}
=\min\{e^{2/\sqrt{2\pi}},e-\tfrac12\}>1.
$$

Q.E.D.

### 4.5.8.1 Example: Closing and Reopening a Triangle {#4.5.8.1}

:::tip[**Zero Addition Stress and Clipped Deletion Probability**]
:::

**I. An Isolated Open Path**

Take the two edges $a\to b$ and $b\to c$ on three vertices. Set $\mu=(\ln 2)/2$ and $\lambda=1/2$. These illustrative parameters simplify the exponential factor. No vertex belongs to a directed triangle, so the closing proposal for $c\to a$ has stress $s_a=0$ and probability $p_a=e^{-\mu\cdot0}=1$ (**Universal Constructor** <Ref id="4.5.5" label="§4.5.5" />).

**II. The Next Scan**

After closure, each vertex belongs to exactly one triangle $C$. Self-exclusion subtracts one from the sum of the three incidences (**Catalytic Tension Factor** <Ref id="4.5.2" label="§4.5.2" />).

$$
s_C=1+1+1-1=2,\qquad
q_C=\min\left\{1,\tfrac12(1+\tfrac12\cdot2)e^{-\ln2}\right\}
=\tfrac12.
$$

The catalytic factor of two cancels the damping factor of one half. The triangle survives with probability $1/2$. Each edge receives deletion probability $q_C/3=1/6$, so reopening the original path accounts for only one third of the deletion outcomes.

**III. Saturation of the Cycle Probability**

Keep the closed triangle and $\mu$ fixed. The unclipped weight reaches one at $\lambda=3/2$. At $\lambda=2$ the scan gives

$$
\tfrac12(1+2\cdot2)e^{-\ln2}=\tfrac54,\qquad
q_C=1,\qquad \Pr(J_C=(c,a))=\tfrac13.
$$

Clipping removes the survival outcome. The choice of which edge disappears remains random even when deletion is certain.

### 4.5.8.2 Type-Theoretic Validation via Lean 4 and Mathlib {#4.5.8.2}

:::note[**Lean 4 Encoding of Universal Constructor via Frozen-Tick Kernel Synthesis**]
:::

Type-theoretic certification of the universal constructor synthesis wired directly to the frozen-tick transition kernel in **Universal Constructor** <Ref id="4.5.5" label="§4.5.5" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports the certified Chapter 4 frozen-tick transition kernel (with consolidated addition-site edge definitions, positive frozen-site trial weights, and quiescence) alongside the local constructor legality and balance certificates.
2.  **Certified Claims:** The module certifies positivity of frozen-site trial weights, quiescence of the frozen tick kernel when no active sites exist, and the complete universal constructor synthesis wired directly to the frozen-tick kernel in **Universal Constructor** <Ref id="4.5.8" label="§4.5.8" />.
3.  **Scope Boundary:** The synthesis connects local site legality, positive trial weights, and quiescence directly to the normalized frozen-tick transition kernel. Continuum partial-differential-equation limits remain outside this discrete-tick assembly.

```lean
module

public import QBDMathlib.Ch04.FrozenTickKernel
public import QBDMathlib.Ch04.L4_5_6_AdditionProbability
public import QBDMathlib.Ch04.L4_5_7_DeletionProbability

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem universal_constructor {T μ catalyst : ℝ} (temperature : 0 < T)
    (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) {N : ℕ} (G : TimestampedGraph (Fin N)) :
    thermoAcceptance T 0 informationModulus = 1 ∧
    thermoAcceptance T 0 (-informationModulus) = 1 / 2 ∧
    (∀ v w u, 0 < weightedAddition G μ v w u ∧ weightedAddition G μ v w u ≤ 1) ∧
    (∀ v w u, 0 < weightedDeletion G μ catalyst v w u ∧
      weightedDeletion G μ catalyst v w u ≤ 1) ∧
    deletionStress isolatedTriangle 0 1 2 = 2 :=
  ⟨addition_baseline temperature, deletion_baseline temperature,
    fun _ _ _ => addition_probability_bounds mu (by positivity),
    fun _ _ _ => deletion_probability_bounds cat (by positivity), isolated_3cycle_self_stress_eq_two⟩

open scoped Classical in
theorem universal_constructor_frozen_kernel {N : ℕ} (G : TimestampedGraph (Fin N))
    (μ catalyst : ℝ) (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) :
    let scan := scanConstructor G
    let realize := fun ξ => (⟨realizeFrozenTick G ξ, ⟨ξ, rfl⟩⟩ : FrozenSuccessor G)
    let kernel := frozenTickKernel G μ catalyst mu cat
    (∀ v w u, scan.additions (v, w, u) ↔ ∃ a : AdditionSite G, a.val = (v, w, u)) ∧
    (∀ v w u, (scan.deletions (v, w, u) ∧ v < w ∧ v < u) ↔
      ∃ c : TriangleSite G, c.val = (v, w, u)) ∧
    kernel.weight = pushWeight realize (frozenTickLaw G μ catalyst mu cat).weight ∧
    (∑ H : FrozenSuccessor G, kernel.weight H) = 1 ∧
    (∀ a : AdditionSite G, 0 < (frozenAdditionTrial G μ mu a).weight true) ∧
    (∀ (c : TriangleSite G) (j : Fin 3), 0 < (frozenDeletionTrial G μ catalyst cat c).weight (some j)) := by
  let scan := scanConstructor G
  refine ⟨?_, ?_, rfl, frozen_tick_kernel_normalized G μ catalyst mu cat,
    frozen_site_trial_weights_positive G μ catalyst mu cat⟩
  · intro v w u
    rw [scan.additions_spec]
    exact ⟨fun h => ⟨⟨(v, w, u), h⟩, rfl⟩, fun ⟨⟨_, h⟩, rfl⟩ => h⟩
  · intro v w u
    rw [scan.deletions_spec]
    exact ⟨fun h => ⟨⟨(v, w, u), h⟩, rfl⟩, fun ⟨⟨_, h⟩, rfl⟩ => h⟩

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.universal_constructor
#print axioms QBDMathlib.Ch04.universal_constructor_frozen_kernel
```

**Verification Summary:**

The machine-checked proofs wire the universal constructor synthesis directly to the normalized frozen-tick transition kernel, certifying positive frozen-site trial weights and kernel quiescence. Continuum partial-differential-equation limits remain outside this discrete-tick formal assembly. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying **Universal Constructor** <Ref id="4.5.8" label="§4.5.8" />.

---

### 4.5.Z Implications and Synthesis {#4.5.Z}

:::note[**Action Layer**]
:::

The operationalization of the thermodynamic mandates into a concrete algorithm is achieved via the **Universal Constructor** <Ref id="4.5.1" label="§4.5.1" />. The action layer functions as a biased, self-regulating pump that draws compliant paths from the vacuum and crystallizes them into geometry with a base probability of unity, proposing additions via the **Addition Mode** <Ref id="4.5.3" label="§4.5.3" />, while dissolving existing structures via the **Deletion Mode** <Ref id="4.5.4" label="§4.5.4" /> with a probability of one-half. This fundamental asymmetry drives the arrow of complexity, while the Catalytic Tension Factor provides the necessary brakes and accelerators to navigate the phase transition without collapsing into chaos.

This mechanism produces a distribution of potential futures, separating the proposal of change (governed by the stochastic constructor $\mathcal{R}$) from its realization (governed by the evolution operator $\mathcal{U}$). This separation is crucial, as it locates the source of physical irreversibility in the eventual collapse of this distribution rather than in the mechanical generation of options. Furthermore, the search space for proposals enforces strict locality, focusing modifications on neighborhoods of radius $O(1)$ centered around active vertices to maintain computational scalability and physical realism. By filtering this localized raw potential through a sieve of logical and thermodynamic constraints, the constructor ensures that only robust geometries propagate forward. The crossover at common stress gives the microscopic rate comparison. The graph-level balance uses the actual candidate opportunities and triangle losses (**Conditional Triangle Drift** <Ref id="4.6.5" label="§4.6.5" />). The scalar equilibrium follows under its own closure (**Global Stability** <Ref id="5.4.3" label="§5.4.3" />).

The operationalization of the rewrite rule as a stochastic process governed by local stress completes the microscopic definition of the dynamics. It establishes the universe as a computational engine that actively seeks to maximize its internal complexity while minimizing logical contradictions. This biased random walk through the configuration space of graphs is the microscopic origin of the macroscopic laws of evolution, driving the system inevitably toward the geometric phase where matter and spacetime can emerge.

---

## 4.6 Single Tick of Logical Time {#4.6}

We face the final dynamical problem of defining the tick of logical time as an irreversible physical event that locks the present into the past. We must integrate the distinct processes of awareness, proposal, merge, and deletion into a unified operator that advances the state of the universe by one discrete step to ensure the continuity of existence. We are forced to describe the process that selects a realized trajectory from the branching space of potential successor configurations without relying on an external observer.

A universe that preserves all possible branching trajectories without selection fails to manifest a concrete causal history and leaves the specific evolution of the cosmos undefined. If the branching tree of candidate graph updates is never sampled, history remains an abstract ensemble of unrealized alternatives and the macroscopic thermodynamic arrow of time cannot emerge from discrete graph transitions. Treating time as a continuous flow obscures the discrete computational nature of the underlying process and fails to account for the generation of entropy associated with the reduction of possibilities. Without a mechanism to irrevocably commit to a specific path, the universe would lack a definite past and a determinate future.

We resolve this by defining the evolution operator $\mathcal{U}$ as the four-step composition of awareness diagnostic mapping, parallel stochastic proposal, symmetric reciprocal addition merge, and intermediate deletion excision. This operator enforces the constitutive rules of the substrate by evaluating local stress diagnostics and stochastically sampling candidate topological rewrites. This cycle generates the thermodynamic arrow of time through the information loss inherent in stochastic selection collapse and monotonic historical accumulation ($\mathbf{Hist}$), ensuring that the universe evolves as a distinct, race-free, and irreversible sequence of events.

---

### 4.6.1 Definition: Evolution Operator {#4.6.1}

:::tip[**Composition of Awareness, Proposal, Addition Merge, and Deletion Excision as the Logical Tick**]
:::

Let the **Evolution Operator** be the Markov kernel induced by a deterministic four-stage realization map $\mathcal U(G,\xi)$ on the complete active graph state, including its current heights. All proposals and their probabilities are evaluated against the same pre-tick snapshot.

1. **Awareness:** Enumerate legal addition sites $\mathcal A(G)$, directed triangles $\mathcal C_3(G)$, and vertex cycle incidences $s_G(v)$. The addition stress is the sum over its three vertices; a triangle's deletion stress is $\max(0,\sum_{v\in c}s_G(v)-1)$.
2. **Independent selection:** For each addition site choose $X_a\in\{0,1\}$ with probability $p_a=e^{-\mu s_a}$. For each triangle choose $J_c\in\{\bot\}\cup E(c)$ with probabilities $\Pr(J_c=\bot)=1-q_c$ and $\Pr(J_c=e)=q_c/3$, where $q_c=\min(1,\tfrac12(1+\lambda s_c)e^{-\mu s_c})$.
3. **Symmetric merge:** Let $B=\{e_a:X_a=1\}$ and retain $B_{\mathrm{filt}}=\{(u,v)\in B:u\ne v,\ (v,u)\notin B\}$. Insert these edges with source-side heights from the pre-tick snapshot and record their birth occurrences.
4. **Deletion purge:** Let $D=\{J_c:J_c\ne\bot\}$. Remove $D$ from the intermediate active edge set. Multiple selections of the same edge merge by set union; they do not create repeated deletions or erase historical records.

The complete realization is $\xi=(X_{\mathcal A},J_{\mathcal C})$. The graph kernel is the pushforward of its normalized product measure (**Euclidean Transition Measure** <Ref id="4.6.3" label="§4.6.3" />). The raw reciprocal filter rejects both accepted directions, rather than choosing an order-dependent winner.

**Lean 4 (`QBD.Ch04.Defs`):**

```lean
/-- §4.6.1. Reciprocal winners cancel before frozen deletions are applied. -/
def retainedAdditions {V : Type u} (A : Edge V → Prop) (e : Edge V) : Prop :=
  A e ∧ ¬ A (e.2, e.1)

def evolutionEdges {V : Type u} (E A D : Edge V → Prop) (e : Edge V) : Prop :=
  (E e ∨ A e) ∧ ¬ D e

noncomputable def evolutionOperator {N : Nat} (G : TimestampedGraph (Fin N))
    (A D : Edge (Fin N) → Prop) : TimestampedGraph (Fin N) := by
  classical
  exact ⟨fun e => decide (evolutionEdges G.edges (retainedAdditions A) D e),
    fun e => if retainedAdditions A e then newCreationHeight G e.1
      else if G.edges e ∧ ¬ D e then G.H e else 0⟩
```

### 4.6.1.1 Commentary: Anatomy of the Tick {#4.6.1.1}

:::info[**Decomposition separating the logical stages of time evolution into distinct physical roles**]
:::

The tick of logical time represents a structured, non-unitary physical cycle composed of four distinct operational stages. Each stage fulfills a necessary, specialized role in advancing the relational state of the universe while preserving background independence, causal consistency, and thermodynamic stability across the network.

* **Awareness (Diagnostic Sensing):** This step transforms the static topology into a self-referential state. By computing $\mathcal{C}_3(G_t)$ and mapping local stress counts $\mathrm{stress\_map}(x)$, the rewrite engine guarantees that subsequent dynamics are driven entirely by the graph's internal diagnostics rather than arbitrary external coordinates.
* **Proposal (Stochastic Sampling):** This step explores candidate updates via independent Bernoulli trials. By evaluating addition probabilities $P_{\mathrm{acc}}$ and catalytic deletion probabilities $Q_{\mathrm{del}}$ across disjoint topological sites, the engine samples from the physical state space without violating local move independence.
* **Merge (Idempotent Addition):** This step applies a symmetric reciprocal filter $A_{\mathrm{filt}}$ to eliminate bidirectional edge hazards and merges accepted directed chords into the intermediate graph $G'$. Because $A_{\mathrm{edges}} \cap E(G_t) = \emptyset$, additions introduce strictly new edges without mutating pre-existing edges.
* **Deletion (Deterministic Excision):** This step excises the accepted deletion set $D \subseteq E(G_t)$ from the intermediate graph $G'$. Because additions merge in Step 3 before deletions act in Step 4, and because $A_{\mathrm{edges}} \cap D = \emptyset$, no edge added in tick $t$ can be removed in tick $t$, guaranteeing race-free parallel execution.

---

### 4.6.2 Theorem: Emergent Dynamics {#4.6.2}

:::info[**Emergence of Classical Transition Probabilities and Entropic Arrow from the Evolution Operator**]
:::

Let a finite-horizon graph process use the four-stage realization map and its product sampling law (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />). Then its transition kernel is the pushforward of that law, its full-trajectory Shannon entropy is nondecreasing, and KL divergence contracts when two state distributions evolve under the same kernel.

### 4.6.2.1 Commentary: Argument Outline {#4.6.2.1}

:::tip[**Structure of the Emergent Dynamics Argument via Classical Product-Rule Weights and the Thermodynamic Arrow of Time**]
:::

The proof proceeds via Direct Construction, synthesizing the local independence of rewrite events with the information-theoretic irreversibility of sampling collapse and cumulative historical inclusion.

```text
• 4.6.2 Theorem Emergent Dynamics  [by construction]
│
├── 4.6.3 Lemma: Euclidean Transition Measure
│   ├── 4.6.3.1 Proof: Euclidean Transition Measure
│   ├── 4.6.3.2 Validation: Lean 4 and Mathlib
│   └── 4.6.3.3 Commentary: Thermodynamic Origin of the Modulus
│
├── 4.6.4 Lemma: Thermodynamic Arrow
│   ├── 4.6.4.1 Proof: Thermodynamic Arrow
│   ├── 4.6.4.2 Validation: Lean 4 and Mathlib
│   ├── 4.6.4.3 Diagram: Thermodynamic Arrow
│   └── 4.6.4.4 Commentary: Macroscopic Irreversibility
│
├── 4.6.5 Lemma: Conditional Triangle Drift
│   ├── 4.6.5.1 Proof: Conditional Triangle Drift
│   ├── 4.6.5.2 Validation: Lean 4 and Mathlib
│   └── 4.6.5.3 Commentary: Foundation for the Continuum Limit
│
├── 4.6.6 Lemma: Exact Unpumped Quiescence
│   ├── 4.6.6.1 Proof: Exact Unpumped Quiescence
│   ├── 4.6.6.2 Validation: Lean 4 Core
│   └── 4.6.6.3 Commentary: Quiescence and Candidate Cancellation
│
├── 4.6.7 Lemma: Finite-Horizon Height Bound
│   ├── 4.6.7.1 Proof: Finite-Horizon Height Bound
│   ├── 4.6.7.2 Validation: Lean 4 Core
│   └── 4.6.7.3 Commentary: State Variables on a Finite Horizon
│
├── 4.6.8 Lemma: Common-Height Shift Equivariance
│   ├── 4.6.8.1 Proof: Common-Height Shift Equivariance
│   ├── 4.6.8.2 Validation: Lean 4 Core
│   └── 4.6.8.3 Commentary: Relative Heights and Finite Reduction
│
└── 4.6.9 Proof: Emergent Dynamics
    ├── 4.6.9.1 Example: Loss of a Height Label in One Tick
    ├── 4.6.9.2 Validation: Lean 4 and Mathlib
    └── 4.6.9.3 Validation: Lean 4 Core
```

---

### 4.6.3 Lemma: Euclidean Transition Measure {#4.6.3}

:::info[**Emergence of Path Integral Weighting from Markovian Transition Probabilities**]
:::

Let $\xi$ comprise the independent addition and cycle-deletion outcomes (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />). Then $K(G,G')=\sum_{\xi:\mathcal U(G,\xi)=G'}\Pr(\xi\mid G)$ is normalized, and every positive realization probability has the additive negative-log action $-\log\Pr(\xi\mid G)$.

### 4.6.3.1 Proof: Euclidean Transition Measure {#4.6.3.1}

:::tip[**Derivation of the Exponential Action Functional from Local Probabilities**]
:::

**I. Local Outcome Normalization**

The proof uses the specified objects and conventions (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />).

For each addition, $\Pr(X_a=1)=p_a$ and $\Pr(X_a=0)=1-p_a$, with sum one. Each triangle has three distinct edges and

$$
\Pr(J_c=\bot)+\sum_{e\in E(c)}\Pr(J_c=e)
=(1-q_c)+3(q_c/3)=1.
$$

**II. Product Realization Measure**

For a specified realization, let $A=\{a:X_a=1\}$ and $C_D=\{c:J_c\ne\bot\}$. Independence gives

$$
\Pr(\xi\mid G)=
\prod_{a\in A}p_a\prod_{a\notin A}(1-p_a)
\prod_{c\in C_D}\frac{q_c}{3}\prod_{c\notin C_D}(1-q_c).
$$

The indices run through the fixed candidate sets of the input snapshot. Distributivity of the finite sums yields

$$
\sum_\xi\Pr(\xi\mid G)
=\prod_a[p_a+(1-p_a)]\prod_c[(1-q_c)+3q_c/3]=1.
$$

**III. Pushforward and Collision Preimages**

The deterministic map assigns each realization exactly one successor. The preimage sets $F_{G'}=\{\xi:\mathcal U(G,\xi)=G'\}$ are disjoint and cover the realization space. Hence

$$
\sum_{G'}K(G,G')
=\sum_{G'}\sum_{\xi\in F_{G'}}\Pr(\xi\mid G)
=\sum_\xi\Pr(\xi\mid G)=1.
$$

Shared deletion edges and reciprocal filtering can make $|F_{G'}|>1$; the summation therefore cannot generally be replaced by one product.

**IV. Realization Action**

For a positive-probability realization, logarithmic additivity gives

$$
\begin{aligned}
\mathcal S(\xi\mid G)
&=-\log\Pr(\xi\mid G)\\
&=-\sum_{a\in A}\log p_a-\sum_{a\notin A}\log(1-p_a)\\
&\quad-\sum_{c\in C_D}\log(q_c/3)-\sum_{c\notin C_D}\log(1-q_c).
\end{aligned}
$$

Thus $\Pr(\xi\mid G)=e^{-\mathcal S(\xi\mid G)}$ and $K(G,G')=\sum_{\xi\in F_{G'}}e^{-\mathcal S(\xi\mid G)}$. The accepted-addition contribution alone is $-\sum_{a\in A}\log p_a=\mu\sum_{a\in A}s_a$ (**Euclidean Transition Measure** <Ref id="4.6.3" label="§4.6.3" />).

Q.E.D.

### 4.6.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#4.6.3.2}

:::note[**Lean 4 Encoding of Euclidean Transition Measure via Product Laws and Action Additivity**]
:::

Type-theoretic certification of the pushforward normalization and additive Euclidean action established in **Euclidean Transition Measure** <Ref id="4.6.3" label="§4.6.3" /> proceeds via the following verification strategy:

1.  **Model:** Finite independent trial product laws, deterministic realization pushforwards, and negative-log Euclidean action sums represent the single-tick transition measure.
2.  **Certified Claims:** The module certifies nonnegativity and unit normalization of the pushforward transition measure, exact additivity of Euclidean action across independent trials, and exact support characterization of probability-one transitions in **Euclidean Transition Measure** <Ref id="4.6.3.1" label="§4.6.3.1" />.
3.  **Scope Boundary:** The certificate operates on finite frozen-snapshot trial spaces with real probabilities. Continuum path-integral limits remain outside this finite-tick measure check.

```lean
module

public import QBDMathlib.Ch04.Defs
public import Mathlib.Data.Fintype.Pi

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

noncomputable section

variable {I Ω X : Type*} [Fintype I] [Fintype Ω] [Fintype X]

/-- Independent local trials on a dependent product of finite outcome spaces. -/
def independentLaw [DecidableEq I] {O : I → Type*} [∀ i, Fintype (O i)]
    (localLaw : ∀ i, FiniteLaw (O i)) :
    FiniteLaw (∀ i, O i) := by
  classical
  exact ⟨fun ω => ∏ i, (localLaw i).weight (ω i),
    fun ω => Finset.prod_nonneg (fun i _ => (localLaw i).nonneg (ω i)),
    by rw [← Fintype.prod_sum]; simp only [(localLaw _).total, Finset.prod_const_one]⟩

theorem independent_event_mass {O : I → Type*} [∀ i, Fintype (O i)]
    [DecidableEq I] (localLaw : ∀ i, FiniteLaw (O i)) (allowed : ∀ i, O i → Prop)
    [∀ i, DecidablePred (allowed i)] :
    (∑ ω : ∀ i, O i, if ∀ i, allowed i (ω i) then (independentLaw localLaw).weight ω else 0) =
      ∏ i, ∑ o, if allowed i o then (localLaw i).weight o else 0 := by
  classical
  rw [Fintype.prod_sum]
  apply Finset.sum_congr rfl
  intro ω _
  by_cases all : ∀ i, allowed i (ω i)
  · simp [all, independentLaw]
  · obtain ⟨i, hi⟩ := not_forall.mp all
    have zero : (∏ j, if allowed j (ω j) then (localLaw j).weight (ω j) else 0) = 0 :=
      Finset.prod_eq_zero (Finset.mem_univ i) (by simp [hi])
    rw [ite_eq_right all, zero]

theorem pushforward_normalized [DecidableEq X] (realize : Ω → X) (law : FiniteLaw Ω) :
    ∑ x, pushWeight realize law.weight x = 1 := by
  unfold pushWeight
  rw [Finset.sum_comm]
  simpa using law.total

omit [Fintype X] in
theorem pushforward_nonnegative [DecidableEq X] (realize : Ω → X) (law : FiniteLaw Ω) (x : X) :
    0 ≤ pushWeight realize law.weight x :=
  Finset.sum_nonneg fun ω _ => by
    split
    · exact law.nonneg ω
    · exact le_rfl

theorem euclidean_action_additive [DecidableEq I] {O : I → Type*} [∀ i, Fintype (O i)]
    (localLaw : ∀ i, FiniteLaw (O i)) (ω : ∀ i, O i)
    (positive : ∀ i, 0 < (localLaw i).weight (ω i)) :
    -Real.log ((independentLaw localLaw).weight ω) =
      ∑ i, -Real.log ((localLaw i).weight (ω i)) := by
  change -Real.log (∏ i, (localLaw i).weight (ω i)) = _
  rw [Real.log_prod (fun i _ => (positive i).ne'), Finset.sum_neg_distrib]

omit [Fintype X] in
/-- A fiber has mass one exactly when every positive-weight outcome belongs to it. -/
theorem pushforward_eq_one_iff [DecidableEq X] (realize : Ω → X) (law : FiniteLaw Ω) (x : X) :
    pushWeight realize law.weight x = 1 ↔ ∀ ω, 0 < law.weight ω → realize ω = x := by
  let outside := fun ω => if realize ω = x then 0 else law.weight ω
  have nonneg (ω : Ω) : 0 ≤ outside ω := by
    dsimp [outside]
    split <;> first | exact le_rfl | exact law.nonneg ω
  have splitMass : pushWeight realize law.weight x + ∑ ω, outside ω = 1 := by
    unfold pushWeight
    rw [← Finset.sum_add_distrib, ← law.total]
    apply Finset.sum_congr rfl
    intro ω _
    by_cases h : realize ω = x <;> simp [outside, h]
  constructor
  · intro massOne ω positive
    by_contra notEqual
    have bound := Finset.single_le_sum (fun a _ => nonneg a) (Finset.mem_univ ω)
    rw [show outside ω = law.weight ω by simp [outside, notEqual]] at bound
    linarith
  · intro fixed
    have allZero (ω : Ω) : outside ω = 0 := by
      by_cases pos : 0 < law.weight ω
      · simp [outside, fixed ω pos]
      · simp [outside, (le_antisymm (le_of_not_gt pos) (law.nonneg ω))]
    simpa [allZero] using splitMass

end

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.independentLaw
#print axioms QBDMathlib.Ch04.pushforward_normalized
#print axioms QBDMathlib.Ch04.pushforward_nonnegative
#print axioms QBDMathlib.Ch04.euclidean_action_additive
#print axioms QBDMathlib.Ch04.pushforward_eq_one_iff
```

**Verification Summary:**

The machine-checked proofs confirm that independent frozen-snapshot trials induce a nonnegative normalized pushforward kernel whose Euclidean action adds linearly across trials and characterizes deterministic transitions exactly. Continuum path-integral limits remain outside this finite-tick formalization. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the transition-measure claims of **Euclidean Transition Measure** <Ref id="4.6.3" label="§4.6.3" />.

### 4.6.3.3 Commentary: Thermodynamic Origin of the Modulus {#4.6.3.3}

:::info[**Distinguishing Classical Transition Measures from Quantum Interference**]
:::

The action here is the negative logarithm of a complete classical realization probability. Rejected trials and the uniform edge choice are part of that probability. A successor graph can have multiple realization preimages, so its effective negative-log weight is a logarithm of a sum rather than the action of one arbitrarily selected update set. This positive Markov measure is distinct from a unitary amplitude or a Born-rule derivation.

Candidate-relative PUC implies that distinct legal addition sites have distinct directed target chords: equal targets fix the two endpoints, and the uniqueness clause forces equality of the intermediate vertices. This eliminates duplicate directed-addition preimages at the candidate stage. It does not eliminate reciprocal-filter or shared-deletion preimages at the full scheduler stage. The full kernel remains normalized even when these collision preimages are numerous, because they partition the already normalized realization space.

---

### 4.6.4 Lemma: Thermodynamic Arrow {#4.6.4}

:::info[**Irreversibility from entropy production in the evolution operator**]
:::

Let $G_0,\ldots,G_{t+1}$ be a Markov trajectory with finite entropies and kernel $K$, and let $p,q$ be two distributions on the finite-horizon state class propagated by that same kernel. Then $H(G_0,\ldots,G_{t+1})-H(G_0,\ldots,G_t)=H(G_{t+1}\mid G_t)\ge0$ and $D_{\mathrm{KL}}(pK\parallel qK)\le D_{\mathrm{KL}}(p\parallel q)$ (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />).

### 4.6.4.1 Proof: Thermodynamic Arrow {#4.6.4.1}

:::tip[**Decomposition into Non-invertible Components via Thermodynamic Arrow**]
:::

**I. Chain Rule on Full Trajectories**

The proof uses the specified objects and conventions (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />).

For fixed vertex count and horizon $T$, every active edge is absent or has a height in $\{0,\ldots,T\}$, giving at most $(T+2)^{N(N-1)}$ labeled configurations. The distributions below are on this finite class. Write $\Gamma_t=(G_0,\ldots,G_t)$. For each trajectory and successor of positive probability,

$$
\Pr(\Gamma_t,g')=\Pr(\Gamma_t)K(G_t,g'),\qquad
\log\Pr(\Gamma_t,g')=\log\Pr(\Gamma_t)+\log K(G_t,g').
$$

Multiply by the joint probability, sum, and use $\sum_{g'}K(G_t,g')=1$. The result is

$$
H(\Gamma_{t+1})=H(\Gamma_t)
-\sum_g p_t(g)\sum_{g'}K(g,g')\log K(g,g').
$$

The final sum with its minus sign is $H(G_{t+1}\mid G_t)$. Every summand $-K\log K$ is nonnegative for $0\le K\le1$, using $0\log0=0$. It is positive exactly when a positive-mass current state has a nondegenerate successor distribution.

**II. Log-Sum Inequality**

For nonnegative finite families $a_i,b_i$ with positive sums $A,B$, put $\alpha_i=a_i/A$ and $\beta_i=b_i/B$. If some $a_i>0=b_i$, the divergence is infinite and the inequality is immediate. Otherwise, $-\log z\ge1-z$ gives

$$
\begin{aligned}
\sum_i a_i\log\frac{a_i}{b_i}-A\log\frac AB
&=A\sum_{i:\alpha_i>0}\alpha_i\log\frac{\alpha_i}{\beta_i}\\
&\ge A\sum_{i:\alpha_i>0}(\alpha_i-\beta_i)\\
&=A\left(1-\sum_{i:\alpha_i>0}\beta_i\right)\ge0.
\end{aligned}
$$

**III. Common-Kernel Contraction**

At each output $y$, apply the inequality to $a_x=p(x)K(x,y)$ and $b_x=q(x)K(x,y)$. Summing over $y$ gives

$$
\begin{aligned}
D_{\mathrm{KL}}(pK\parallel qK)
&\le\sum_{x,y}p(x)K(x,y)\log\frac{p(x)K(x,y)}{q(x)K(x,y)}\\
&=\sum_xp(x)\log\frac{p(x)}{q(x)}\sum_yK(x,y)\\
&=D_{\mathrm{KL}}(p\parallel q).
\end{aligned}
$$

Zero-probability terms have their usual limiting values. If the input divergence is infinite, contraction is understood as an extended-value inequality. This proves both asserted information laws (**Thermodynamic Arrow** <Ref id="4.6.4" label="§4.6.4" />).

Q.E.D.

### 4.6.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#4.6.4.2}

:::note[**Lean 4 Encoding of Thermodynamic Arrow via Trajectory Entropy Chain Rule and Data Processing**]
:::

Type-theoretic certification of the trajectory entropy monotonicity and KL data processing established in **Thermodynamic Arrow** <Ref id="4.6.4" label="§4.6.4" /> proceeds via the following verification strategy:

1.  **Model:** Finite real probability distributions, Shannon trajectory entropies, finite Kullback-Leibler divergences, and Markov transition kernels represent macroscopic irreversibility.
2.  **Certified Claims:** The module certifies the trajectory entropy chain rule, nondecreasing trajectory entropy, the finite log-sum inequality, and the KL data-processing inequality under stochastic pushforwards in **Thermodynamic Arrow** <Ref id="4.6.4.1" label="§4.6.4.1" />.
3.  **Scope Boundary:** The inequalities hold for arbitrary finite-state Markov kernels with strictly positive reference support where required by the divergence formula. Infinite-state continuous entropy production lies outside this finite-kernel check.

```lean
module

public import QBDMathlib.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

noncomputable section

variable {X Y : Type*} [Fintype X] [Fintype Y]

theorem trajectory_entropy_chain_rule (p : FiniteLaw X) (K : X → FiniteLaw Y) :
    shannonEntropy (fun xy : X × Y => p.weight xy.1 * (K xy.1).weight xy.2) =
      shannonEntropy p.weight + ∑ x, p.weight x * shannonEntropy (K x).weight :=
  QBDMathlib.trajectory_entropy_chain_rule p K

theorem trajectory_entropy_monotone (p : FiniteLaw X) (K : X → FiniteLaw Y) :
    shannonEntropy p.weight ≤
      shannonEntropy (fun xy : X × Y => p.weight xy.1 * (K xy.1).weight xy.2) :=
  QBDMathlib.trajectory_entropy_monotone p K

/-- Log-sum inequality with the support condition for finite real KL. -/
theorem finite_log_sum (a b : X → ℝ) (ha : ∀ x, 0 ≤ a x) (hb : ∀ x, 0 ≤ b x)
    (support : ∀ x, 0 < a x → 0 < b x) :
    mass a * Real.log (mass a / mass b) ≤ finiteKL a b :=
  QBDMathlib.finite_log_sum a b ha hb support

theorem finite_kl_data_processing (p q : FiniteLaw X) (K : X → FiniteLaw Y)
    (support : ∀ x, 0 < p.weight x → 0 < q.weight x) :
    finiteKL (rowStep p.weight (fun x => (K x).weight))
      (rowStep q.weight (fun x => (K x).weight)) ≤ finiteKL p.weight q.weight := by
  unfold finiteKL
  calc
    _ ≤ ∑ y, ∑ x, (p.weight x * (K x).weight y) *
        Real.log ((p.weight x * (K x).weight y) / (q.weight x * (K x).weight y)) := by
      apply Finset.sum_le_sum
      intro y _
      apply finite_log_sum (fun x => p.weight x * (K x).weight y)
        (fun x => q.weight x * (K x).weight y)
      · intro x
        exact mul_nonneg (p.nonneg x) ((K x).nonneg y)
      · intro x
        exact mul_nonneg (q.nonneg x) ((K x).nonneg y)
      · intro x positive
        have pk : 0 < p.weight x := pos_of_mul_pos_left positive ((K x).nonneg y)
        have ky : 0 < (K x).weight y := pos_of_mul_pos_right positive (p.nonneg x)
        exact mul_pos (support x pk) ky
    _ = _ := by
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro x _
      calc
        _ = ∑ y, (p.weight x * Real.log (p.weight x / q.weight x)) * (K x).weight y := by
          apply Finset.sum_congr rfl
          intro y _
          by_cases zero : (K x).weight y = 0
          · simp [zero]
          · rw [mul_div_mul_right _ _ zero]
            ring
        _ = _ := by rw [← Finset.mul_sum, (K x).total, mul_one]

-- §4.6.4.2. Uniform binary input distribution p = (1/2, 1/2).
def counterexampleInputP : FiniteLaw Bool :=
  ⟨fun _ => 1 / 2, fun _ => by norm_num, by rw [Fintype.sum_bool]; norm_num⟩

-- §4.6.4.2. Biased binary comparison distribution q = (4/5, 1/5).
def counterexampleInputQ : FiniteLaw Bool :=
  ⟨fun b => if b then 4 / 5 else 1 / 5,
    fun b => by cases b <;> norm_num,
    by rw [Fintype.sum_bool]; norm_num⟩

-- §4.6.4.2. Constant binary Markov kernel with row (9/10, 1/10).
def counterexampleKernel (_ : Bool) : FiniteLaw Bool :=
  ⟨fun b => if b then 9 / 10 else 1 / 10,
    fun b => by cases b <;> norm_num,
    by rw [Fintype.sum_bool]; norm_num⟩

private theorem rowStep_counterexample (law : FiniteLaw Bool) (b : Bool) :
    rowStep law.weight (fun x => (counterexampleKernel x).weight) b =
      (counterexampleKernel true).weight b := by
  unfold rowStep
  calc
    ∑ x, law.weight x * (counterexampleKernel x).weight b
      = (∑ x, law.weight x) * (counterexampleKernel true).weight b := by
        rw [Finset.sum_mul]; rfl
    _ = (counterexampleKernel true).weight b := by rw [law.total, one_mul]

private theorem log_ten_div_nine_pow_pos : 0 < Real.log (10 ^ 10 / 9 ^ 9 : ℝ) :=
  Real.log_pos (by norm_num)

/-- §4.6.4.2. For p = (1/2, 1/2), q = (4/5, 1/5), and constant kernel K = ((9/10, 1/10)),
snapshot entropy strictly decreases while trajectory entropy strictly increases (via the chain
rule) and KL divergence strictly contracts to 0. -/
theorem snapshot_vs_trajectory_counterexample :
    let p := counterexampleInputP
    let q := counterexampleInputQ
    let K := counterexampleKernel
    let pK := rowStep p.weight (fun x => (K x).weight)
    let qK := rowStep q.weight (fun x => (K x).weight)
    let joint : Bool × Bool → ℝ := fun xy => p.weight xy.1 * (K xy.1).weight xy.2
    shannonEntropy pK < shannonEntropy p.weight ∧
    shannonEntropy joint =
      shannonEntropy p.weight + ∑ x, p.weight x * shannonEntropy (K x).weight ∧
    shannonEntropy p.weight < shannonEntropy joint ∧
    finiteKL pK qK = 0 ∧
    0 < finiteKL p.weight q.weight := by
  dsimp only
  have hpK : rowStep counterexampleInputP.weight (fun x => (counterexampleKernel x).weight) =
      (counterexampleKernel true).weight := funext (rowStep_counterexample counterexampleInputP)
  have hqK : rowStep counterexampleInputQ.weight (fun x => (counterexampleKernel x).weight) =
      (counterexampleKernel true).weight := funext (rowStep_counterexample counterexampleInputQ)
  have hchain := trajectory_entropy_chain_rule counterexampleInputP counterexampleKernel
  have hH_kernel : shannonEntropy (counterexampleKernel true).weight =
      Real.log (10 ^ 10 / 9 ^ 9 : ℝ) / 10 := by
    unfold shannonEntropy
    rw [Fintype.sum_bool]
    dsimp [counterexampleKernel]
    rw [Real.log_div (by norm_num) (by norm_num),
      Real.log_div (by norm_num) (by norm_num),
      Real.log_div (by norm_num) (by norm_num),
      Real.log_pow, Real.log_pow, Real.log_one]
    ring
  have hH_p : shannonEntropy counterexampleInputP.weight = Real.log 2 := by
    unfold shannonEntropy
    rw [Fintype.sum_bool]
    dsimp [counterexampleInputP]
    rw [Real.log_div (by norm_num) (by norm_num), Real.log_one]
    ring
  have hcond : (∑ x, counterexampleInputP.weight x *
      shannonEntropy (counterexampleKernel x).weight) =
      shannonEntropy (counterexampleKernel true).weight := by
    rw [Fintype.sum_bool]
    dsimp [counterexampleInputP, counterexampleKernel]
    ring
  refine ⟨?_, hchain, ?_, ?_, ?_⟩
  · rw [hpK, hH_kernel, hH_p]
    have hlog : 0 < Real.log (2 ^ 10 * 9 ^ 9 / 10 ^ 10 : ℝ) :=
      Real.log_pos (by norm_num)
    rw [Real.log_div (by norm_num) (by norm_num),
      Real.log_mul (by norm_num) (by norm_num),
      Real.log_pow, Real.log_pow, Real.log_pow] at hlog
    rw [Real.log_div (by norm_num) (by norm_num), Real.log_pow, Real.log_pow]
    norm_num at hlog ⊢
    linarith
  · rw [hchain, hcond, hH_kernel]
    linarith [log_ten_div_nine_pow_pos]
  · rw [hpK, hqK]
    unfold finiteKL
    rw [Fintype.sum_bool]
    dsimp [counterexampleKernel]
    norm_num
  · unfold finiteKL
    rw [Fintype.sum_bool]
    dsimp [counterexampleInputP, counterexampleInputQ]
    have hlog : 0 < Real.log (25 / 16 : ℝ) := Real.log_pos (by norm_num)
    have hsum :
        (1 / 2 : ℝ) * Real.log ((1 / 2 : ℝ) / (4 / 5 : ℝ)) +
        (1 / 2 : ℝ) * Real.log ((1 / 2 : ℝ) / (1 / 5 : ℝ)) =
        Real.log (25 / 16 : ℝ) / 2 := by
      have heq :
          Real.log ((1 / 2 : ℝ) / (4 / 5 : ℝ)) + Real.log ((1 / 2 : ℝ) / (1 / 5 : ℝ)) =
          Real.log (((1 / 2 : ℝ) / (4 / 5 : ℝ)) * ((1 / 2 : ℝ) / (1 / 5 : ℝ))) :=
        (Real.log_mul (by norm_num) (by norm_num)).symm
      have harg : ((1 / 2 : ℝ) / (4 / 5 : ℝ)) * ((1 / 2 : ℝ) / (1 / 5 : ℝ)) = 25 / 16 := by
        norm_num
      rw [harg] at heq
      linarith
    linarith

end

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.trajectory_entropy_chain_rule
#print axioms QBDMathlib.Ch04.trajectory_entropy_monotone
#print axioms QBDMathlib.Ch04.finite_log_sum
#print axioms QBDMathlib.Ch04.finite_kl_data_processing
#print axioms QBDMathlib.Ch04.snapshot_vs_trajectory_counterexample
```

**Verification Summary:**

The machine-checked proofs establish the finite trajectory entropy chain rule, monotone growth of trajectory entropy, the finite log-sum inequality, and contraction of Kullback-Leibler divergence under Markov kernels. Infinite-state continuous limits remain outside this finite-kernel module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the irreversibility claims of **Thermodynamic Arrow** <Ref id="4.6.4" label="§4.6.4" />.

### 4.6.4.3 Diagram: Thermodynamic Arrow {#4.6.4.3}

:::note[**Visualization of Irreversibility via Information Loss in Stochastic Selection and History Accumulation**]
:::

```text
      Why the evolution cycle cannot be inverted
      ------------------------------------------

      FORWARD (t -> t+1):
      Stochastic Bernoulli sampling and idempotent chord merging
      map many candidate branch trajectories to the same successor graph.
      
         Branch_A (2^M proposals) --\
                                     \
         Branch_B -------------------> Realized State G_{t+1}
                                     /
         Branch_C ------------------/

      REVERSE (t+1 -> t):
      Given only active routing G_{t+1}, which predecessor state and unselected
      alternative branches produced it?
      
         G_{t+1}  ---->  ??? (Cannot reconstruct G_t without external record)
         
      RESULT: Unselected alternatives are permanently discarded;
              cumulative history Hist grows monotonically.
              Entropy increases (ΔS_tick ≥ 0). Time is directed.
```

### 4.6.4.4 Commentary: Macroscopic Irreversibility {#4.6.4.4}

:::info[**Thermodynamic Arrow as the Result of Stochastic Selection and Historical Accumulation**]
:::

Trajectory entropy measures uncertainty in a sequence of graph states rather than uncertainty in its final member alone, following the Shannon entropy chain rule and Kullback-Leibler data-processing contraction under a common Markov kernel <Cite id="A.44" label="(Cover & Thomas, 2006)" />. Appending the next state adds a nonnegative conditional entropy, while concentration toward an absorbing class can reduce the instantaneous snapshot entropy. The two statements are compatible. Common-kernel KL contraction likewise compares two propagated ensembles and can hold with equality. Its physical interpretation depends on what the comparison ensemble represents, not just on the existence of a stochastic update.

The creation record and full trajectory have distinct information content unless a reconstruction map is supplied. A trajectory can encode rejected trials only through their visible effects, and different realizations can have the same successor graph. Discarding those random details does not by itself identify two predecessor graphs or establish thermodynamic dissipation. A physical entropy-production law needs its forward and reverse processes and its environment accounting. The proved path and relative-entropy identities provide exact information-theoretic statements while keeping that additional thermodynamic identification explicit.

---

### 4.6.5 Lemma: Conditional Triangle Drift {#4.6.5}

:::info[**Exact Conditional Triangle Drift via Frozen Trial Probabilities**]
:::

Let $G$ be a fixed-vertex snapshot of the frozen unpumped tick, with old triangles $\mathcal C_0$, eligible additions $\mathcal A$, and triangles $\mathcal T$ in the full candidate supergraph, where $p_e$ is the selection probability of $e$ with value zero outside $\mathcal A$, $q_C$ is the deletion trigger probability of $C\in\mathcal C_0$, $\nu_e$ counts members of $\mathcal T$ containing $e$, and $U(G)$ counts eligible chords of selection probability one with ineligible reverses and both supporting edges outside every old triangle. Then the conditional triangle drift satisfies the exact identity and bounds

$$
\begin{gathered}
a_T=\prod_{e\in E(T)\setminus E(G)}p_e(1-p_{\bar e}),\qquad
d_T=\prod_{C\in\mathcal C_0}\left(1-\frac{q_C}{3}|E(C)\cap E(T)|\right),\\[2pt]
\mathbb E[\Delta N_3\mid G]
=\sum_{T\in\mathcal T\setminus\mathcal C_0}a_Td_T
-\sum_{T\in\mathcal C_0}(1-d_T),\\[2pt]
U(G)-|\mathcal C_0|\le\mathbb E[\Delta N_3\mid G]
\le\sum_{e\in\mathcal A}p_e\nu_e-\sum_{C\in\mathcal C_0}q_C,
\end{gathered}
$$

where $\bar e$ is the reverse of $e$.

### 4.6.5.1 Proof: Conditional Triangle Drift {#4.6.5.1}

:::tip[**Triangle Presence via Reciprocal Filtering and Categorical Deletion Products**]
:::

**I. New and Lost Triangles**

The tick uses frozen candidate selection and old-triangle excision (**Conditional Triangle Drift** <Ref id="4.6.5" label="§4.6.5" />) (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />).

Let $A\subseteq\mathcal A$ be the retained batch and $D\subseteq E(G)$ the excisions. The final edge set is $(E(G)\cup A)\setminus D$. If $\mathcal C_3(G)$ and $\mathcal C_3(F)$ are the old and final triangle sets, respectively, then

$$
N_3(F)-N_3(G)=
|\mathcal C_3(F)\setminus\mathcal C_3(G)|-
|\mathcal C_3(G)\setminus\mathcal C_3(F)|.
$$

**II. Probability of Triangle Presence**

For $e\notin E(G)$, let $X_e$ be the indicator that $e$ was selected, with $X_e=0$ if $e\notin\mathcal A$. For any $T\in\mathcal T$, each missing edge must survive reciprocal filtering. The sets $\{e,\bar e\}$ for different edges of a directed triangle are pairwise disjoint. The conditional selection law (**Euclidean Transition Measure** <Ref id="4.6.3" label="§4.6.3" />) gives

$$
\begin{aligned}
\Pr(E(T)\setminus E(G)\subseteq A\mid G)
&=\Pr\left(\bigcap_{e\in E(T)\setminus E(G)}
\{X_e=1,\ X_{\bar e}=0\}\,\middle|\,G\right)\\
&=\prod_{e\in E(T)\setminus E(G)}p_e(1-p_{\bar e})
=a_T.
\end{aligned}
$$

Let $J_C$ be the outcome of the deletion trial for $C$, with $J_C=\varnothing$ for no trigger. With $m_{C,T}=|E(C)\cap E(T)|$, the trial spares $T$ with probability

$$
\Pr(J_C\notin E(T)\mid G)
=(1-q_C)+(3-m_{C,T})\frac{q_C}{3}
=1-\frac{q_Cm_{C,T}}3 .
$$

The deletion union meets $E(T)$ exactly when at least one trial chooses an edge of $T$. Independence across deletion trials and between the selection and deletion families gives

$$
\begin{aligned}
\Pr(D\cap E(T)=\varnothing\mid G)
&=\prod_{C\in\mathcal C_0}\Pr(J_C\notin E(T)\mid G)=d_T,\\
\Pr(T\in\mathcal C_3(F)\mid G)
&=\Pr(E(T)\setminus E(G)\subseteq A,\ D\cap E(T)=\varnothing\mid G)\\
&=a_Td_T.
\end{aligned}
$$

**III. Exact Drift and Sufficient Sign Conditions**

For $T\in\mathcal C_0$ the empty product gives $a_T=1$. Taking expectations of the triangle counts in Part I gives

$$
\begin{aligned}
\mathbb E[\Delta N_3\mid G]
&=\sum_{T\in\mathcal T\setminus\mathcal C_0}\Pr(T\in\mathcal C_3(F)\mid G)
-\sum_{T\in\mathcal C_0}\Pr(T\notin\mathcal C_3(F)\mid G)\\
&=\sum_{T\in\mathcal T\setminus\mathcal C_0}a_Td_T
-\sum_{T\in\mathcal C_0}(1-d_T).
\end{aligned}
$$

A chord counted by $U(G)$ specifies a triangle with exactly one missing edge. Distinct such chords specify distinct triangles because the missing edge identifies the chord. Its addition factor is $1(1-0)=1$. Its old support edges lie outside every old triangle, so $m_{C,T}=0$ for all $C$ and $d_T=1$. Thus

$$
\sum_{T\in\mathcal T\setminus\mathcal C_0}a_Td_T\ge U(G),\qquad
\sum_{T\in\mathcal C_0}(1-d_T)\le|\mathcal C_0|.
$$

For each new $T$, every missing edge $e$ gives $a_Td_T\le p_e$. Summing over all missing edges and interchanging the sums yields

$$
\begin{aligned}
\sum_{T\in\mathcal T\setminus\mathcal C_0}a_Td_T
&\le\sum_{T\in\mathcal T\setminus\mathcal C_0}
\sum_{e\in E(T)\setminus E(G)}p_e
=\sum_{e\in\mathcal A}p_e\nu_e .
\end{aligned}
$$

For each old $T$ the factor with $C=T$ is $1-q_T$. All other factors belong to $[0,1]$, so $d_T\le1-q_T$. Substituting gives

$$
\begin{aligned}
U(G)-|\mathcal C_0|&\le\mathbb E[\Delta N_3\mid G]
\le\sum_{e\in\mathcal A}p_e\nu_e-\sum_{C\in\mathcal C_0}q_C,\\
U(G)>|\mathcal C_0|&\ \Longrightarrow\ \mathbb E[\Delta N_3\mid G]>0,\\
\sum_{e\in\mathcal A}p_e\nu_e<\sum_{C\in\mathcal C_0}q_C
&\ \Longrightarrow\ \mathbb E[\Delta N_3\mid G]<0.
\end{aligned}
$$

For fixed $N>0$, the conditional density drift is

$$
\mathbb E[\Delta(N_3/N)\mid G]=N^{-1}\mathbb E[\Delta N_3\mid G].
$$

**IV. Degree and Stress Envelope**

If the old undirected degree is at most $\Delta$, each new neighbor is at old distance two. For each of at most $\Delta$ first neighbors, at most $\Delta-1$ second neighbors differ from the starting vertex. The merged undirected degree is bounded by

$$
\deg_{\text{merged}}(v)\le \Delta+\Delta(\Delta-1)=\Delta^2.
$$

If $|\mathcal A|\le M$, $s_e\ge s_*$, $\nu_e\le\nu_*$, and $q_C\ge q_*$, then for $\mu\ge0$,

$$
\begin{aligned}
\mathbb E[\Delta N_3\mid G]
&\le\sum_{e\in\mathcal A}\nu_e e^{-\mu s_e}-\sum_{C\in\mathcal C_0}q_C\\
&\le|\mathcal A|\nu_*e^{-\mu s_*}-|\mathcal C_0|q_*\\
&\le M\nu_*e^{-\mu s_*}-|\mathcal C_0|q_*.
\end{aligned}
$$

**V. Exact Drift in the Degree-Three Fixture**

The old edge heights are $H(a,b)=H(b,c)=H(c,d)=0$ and $H(c,a)=1$. The complete two-path and return-edge lists are

$$
\begin{array}{c|c|c}
\text{support} & \text{return edge} & \text{old membership}\\\hline
(a,b,c)&(c,a)&\text{present}\\
(b,c,a)&(a,b)&\text{present}\\
(c,a,b)&(b,c)&\text{present}\\
(b,c,d)&(d,b)&\text{absent}
\end{array}
$$

The candidate $(d,b)$ has height $1+H(c,d)=1$. The simple reverse route $b\to c\to d$ has height pair $(0,0)$ and fails $0<0$. The route through $c\to a$ can only continue to $b$, repeating the start. Thus the reverse-witness test passes. The old triangle counts at $a,b,c,d$ are $1,1,1,0$, giving

$$
s_{\mathrm{add}}(d,b)=1+1+0=2,\qquad
s_{\mathrm{del}}(a,b,c)=1+1+1-1=2 .
$$

The respective probabilities follow from (**Addition Probability** <Ref id="4.5.6" label="§4.5.6" />) (**Deletion Probability** <Ref id="4.5.7" label="§4.5.7" />)

$$
p=e^{-2\mu_0},\qquad q=\min\{1,\tfrac12(1+2\lambda_0)e^{-2\mu_0}\}.
$$

The old triangle is lost with probability $q$. The new triangle survives when its candidate is selected and edge $(b,c)$ is kept, which has probability $p(1-q/3)$ by independence and the uniform deletion choice. The exact triangle drift is therefore

$$
\mathbb E[\Delta N_3\mid G]=p(1-q/3)-q\le p-q<0
$$

at the canonical parameters, since $\tfrac12(1+2\lambda_0)>1$ and $p<1$.

**VI. Exact Drift at Breadth-First Ignition**

Label the vacuum tree in breadth-first order from root $0$, with three children at the root and two per subsequent parent up to vertex $N-1$ (**Regular Bethe Fragment** <Ref id="3.2.1" label="§3.2.1" />). All tree edges have height zero. Let $G_1$ be the tree after adding $(4,0)$ of height one, so $\mathcal C_0=\{C_0\}$ with $C_0=(0,1,4)$. The path $(0,1,4)$ already has its closing edge. The two-paths $(1,4,0)$ and $(4,0,1)$ also have their closing edges. For $N\ge11$ the remaining candidate supports are the other outward tree two-paths and the two paths $(4,0,2)$ and $(4,0,3)$.

An outward tree two-path ending at $u$ has a unique tree parent of $u$ as intermediate vertex. The added edge $(4,0)$ cannot supply a second intermediate vertex on such a path. For each path $(4,0,j)$ with $j\in\{2,3\}$, the only edge entering $j$ is $(0,j)$, so the support is unique. Each missing closing edge has a source of maximum incoming height zero, giving proposed height one. A strictly increasing reverse path ending below height one would consist of a single height-zero edge. The reverse edge is absent for each of these proposals. Thus, writing $\ell(v)$ for the original tree depth,

$$
\begin{aligned}
\#\{\text{outward tree two-paths}\}&=\#\{u:\ell(u)\ge2\}=N-4,\\
\#\{\text{eligible outward tree closures}\}&=(N-4)-1=N-5,\\
|\mathcal A|&=(N-5)+2=N-3 .
\end{aligned}
$$

Tree edges and the two added edges into $4$ have depth increment $+1$. The ignition edge and all other proposals have increment $-2$. In a triangle with $k$ edges of increment $-2$, the sum of increments is $(3-k)-2k=3-3k$, giving $k=1$. If a triangle uses a cross-branch addition $(j,4)$, its other advancing edge either enters $j$ from root $0$ or leaves $4$ for one of its children. In the first case the retreat is the old edge $(4,0)$. In the second case the retreat from the child of $4$ goes to its grandparent $1$, which differs from $j$. A triangle without a cross-branch addition has two old tree edges and its single retreat. Thus each new triangle uses exactly one proposal. The reverse increments $-1$ and $+2$ are absent, so each reciprocal factor equals one.

The triangle vertices $0,1,4$ each have one old incidence. The table groups all proposals of positive stress once their endpoint labels are present.

$$
\begin{array}{c|l|c}
s_e&\text{supporting paths}&|E(T)\cap E(C_0)|\\\hline
1&(0,2,6),\ (0,2,7),\ (0,3,8),\ (0,3,9)&0\\
1&(1,5,12),\ (1,5,13)&0\\
1&(4,10,22),\ (4,10,23),\ (4,11,24),\ (4,11,25)&0\\
2&(0,1,5),\ (1,4,10),\ (1,4,11)&1\\
2&(4,0,2),\ (4,0,3)&1
\end{array}
$$

For $N\ge26$ the table gives ten stress-one and five stress-two proposals. The other $(N-3)-10-5=N-18$ proposals have stress zero. With $a=e^{-\mu_0}$, the old trigger probability and the drift are

$$
\begin{aligned}
s_{\text{del}}(C_0)&=1+1+1-1=2,\\
q&=\min\{1,\tfrac12(1+2\lambda_0)a^2\},\\
\mathbb E[\Delta N_3\mid G_1]
&=(N-18)\cdot1+10a\cdot1+5a^2(1-q/3)-q\\
&=N-10.786755982\ldots .
\end{aligned}
$$

For $11\le N<26$, the four paths in the first row are present and each contributes $a$ expected births. The old loss is $q\le1$. Since $\mu_0=1/\sqrt{2\pi}<1/2$,

$$
a=e^{-\mu_0}\ge1-\mu_0>\frac12,\qquad
\mathbb E[\Delta N_3\mid G_1]\ge4a-q>1>0.
$$

Q.E.D.

### 4.6.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#4.6.5.2}

:::note[**Lean 4 Encoding of Conditional Triangle Drift via Frozen-Tick Pushforward Marginals and Incidence Bounds**]
:::

Type-theoretic certification of the conditional triangle drift decomposition and incidence bounds established in **Conditional Triangle Drift** <Ref id="4.6.5" label="§4.6.5" /> proceeds via the following verification strategy:

1.  **Model:** Normalized frozen-tick pushforward samplers over finite addition and deletion trials, local triangle avoidance events, and expected directed-triangle counts represent one-tick geometric drift.
2.  **Certified Claims:** The module derives both birth and retention marginals directly from the normalized frozen-tick pushforward sampler, certifies exact conditional triangle drift factorization and expected directed-triangle change, and establishes explicit upper and lower incidence bounds in **Conditional Triangle Drift** <Ref id="4.6.5.1" label="§4.6.5.1" />.
3.  **Scope Boundary:** Uniform bounded-degree graph snapshots and normalized independent-trial pushforward kernels are supplied as finite-tick hypotheses. Continuum partial-differential-equation limits remain outside this discrete-tick drift certificate.

```lean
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
```

**Verification Summary:**

The machine-checked proofs derive both birth and retention marginals directly from the normalized frozen-tick pushforward sampler, establish the exact expected change in the directed triangle count, and certify explicit upper and lower incidence bounds on one-tick drift. Continuum partial-differential-equation limits remain outside this finite-tick drift certificate. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the drift claims of **Conditional Triangle Drift** <Ref id="4.6.5" label="§4.6.5" />.

### 4.6.5.3 Commentary: Foundation for the Continuum Limit {#4.6.5.3}

:::info[**One-Tick Drift and Long-Time State Laws**]
:::

The exact product separates candidate supply from survival of the supports. An eligible chord with no stress or reciprocal competitor contributes a certain birth when its supporting edges are protected. When several deletion trials target the same edge, the categorical product gives its combined effect on each triangle. The site sum still provides a useful upper bound because it counts every possible new triangle containing an eligible chord.

The ignition tree supplies a positive-drift example with protected supports. The degree-three fixture gives the opposite sign when an old triangle contributes a larger loss than the available birth. Extending either sign to a region of reachable states in the Foster-Lyapunov drift framework <Cite id="A.129" label="(Meyn & Tweedie, 2009)" /> requires uniform control of those opportunities and losses. A driven scalar equilibrium describes the stipulated mean-field closure, and identifying it with a microscopic stationary law requires an estimate for the driven kernel.

---

### 4.6.6 Lemma: Exact Unpumped Quiescence {#4.6.6}

:::info[**Exact Unpumped Quiescence via Fixed Points of the Finite Unpumped Snapshot Kernel**]
:::

Let $G$ be a finite active snapshot for the canonical unpumped tick. Then $K(G,G)=1$ exactly when there are no old triangles and every eligible addition candidate has an eligible reciprocal partner.

### 4.6.6.1 Proof: Exact Unpumped Quiescence {#4.6.6.1}

:::tip[**Exact Unpumped Quiescence via Positive Deletion Trials and Reciprocal Filtering**]
:::

**I. One-Tick Outcomes**

In the canonical unpumped tick, every retained addition belongs to an absent ordered pair of $G$, and the deletion union contains only old edges selected by old triangles (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />). Write $\mathcal C$ for the old triangles and $A$ for the eligible additions. If $D$ is the deletion union and $A_{\mathrm{ret}}$ the retained additions, the final edge set is

$$
E'=(E\cup A_{\mathrm{ret}})\setminus D,\qquad
A_{\mathrm{ret}}\cap E=\varnothing,\quad D\subseteq E.
$$

Thus $E'=E$ holds exactly when both $A_{\mathrm{ret}}$ and $D$ are empty, in which case all active heights are also unchanged.

**II. Positive Deletion Event**

If $c\in\mathcal C$, its canonical trigger weight is

$$
q_c=\min\{1,\tfrac12(1+\lambda_0s_c)e^{-\mu_0s_c}\}>0,
$$

because the stress is finite and nonnegative and $\lambda_0,\mu_0>0$. If this trial triggers, one of its old edges belongs to $D$, regardless of the outcomes of other trials. Consequently

$$
K(G,G)=\Pr(E'=E\mid G)\le 1-q_c<1.
$$

**III. Triangle-Free Addition Outcomes**

If $\mathcal C=\varnothing$, then $D=\varnothing$ and each candidate has zero stress. Its selection probability is $e^0=1$, so all of $A$ is selected with probability one. The retained set is then deterministic,

$$
A_{\mathrm{ret}}=\{(u,v)\in A:(v,u)\notin A\}.
$$

Thus the output equals the input exactly when this set is empty. Together with Section II this gives the stated equivalence (**Exact Unpumped Quiescence** <Ref id="4.6.6" label="§4.6.6" />).

Q.E.D.

### 4.6.6.2 Type-Theoretic Validation via Lean 4 Core {#4.6.6.2}

:::note[**Lean 4 Encoding of Exact Unpumped Quiescence via Fixed-Point Support Characterization**]
:::

Type-theoretic certification of the exact fixed-point quiescence criterion established in **Exact Unpumped Quiescence** <Ref id="4.6.6" label="§4.6.6" /> proceeds via the following verification strategy:

1.  **Model:** Boolean active edge sets, reciprocal-cancelled retained additions, frozen deletions, and explicit triangle-free support predicates represent unpumped quiescence.
2.  **Certified Claims:** The module certifies the exact fixed-point characterization of evolution edges and proves exact unpumped quiescence whenever no deletion triggers and no retained triangle-forming additions occur in **Exact Unpumped Quiescence** <Ref id="4.6.6.1" label="§4.6.6.1" />.
3.  **Scope Boundary:** Quiescence consumes explicit support conditions for deletion triggers and triangle-free addition outcomes. Externally pumped boundary driving remains outside this unpumped fixed-point check.

```lean
module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem evolution_edges_fixed_iff {V : Type} {E A D : Edge V → Prop}
    (addLegal : IsLegalAdditionSet E A) (delLegal : IsLegalDeletionSet E D) :
    (∀ e, evolutionEdges E A D e ↔ E e) ↔ ((∀ e, ¬ A e) ∧ (∀ e, ¬ D e)) := by
  constructor
  · intro fixed
    refine ⟨?_, ?_⟩
    · intro e selected
      have absent := addLegal e selected
      have notDeleted : ¬ D e := fun removed => absent (delLegal e removed)
      exact absent ((fixed e).mp ⟨Or.inr selected, notDeleted⟩)
    · intro e removed
      exact ((fixed e).mpr (delLegal e removed)).2 removed
  · intro ⟨noAdd, noDelete⟩ e
    simp [evolutionEdges, noAdd e, noDelete e]

/-- The support of the tick records which outcomes have positive weight. -/
theorem exact_unpumped_quiescence {V Ω C : Type} {E eligible : Edge V → Prop}
    (supported : Ω → Prop) (selected deleted : Ω → Edge V → Prop)
    (addLegal : ∀ ω, IsLegalAdditionSet E (selected ω))
    (delLegal : ∀ ω, IsLegalDeletionSet E (deleted ω))
    (supportNonempty : ∃ ω, supported ω)
    (trigger : ∀ _c : C, ∃ ω e, supported ω ∧ deleted ω e)
    (triangleFree : (∀ _c : C, False) → ∀ ω, supported ω →
      (∀ e, selected ω e ↔ retainedAdditions eligible e) ∧ (∀ e, ¬ deleted ω e)) :
    (∀ ω, supported ω → ∀ e, evolutionEdges E (selected ω) (deleted ω) e ↔ E e) ↔
      ((∀ _c : C, False) ∧ ∀ e, eligible e → eligible (e.2, e.1)) := by
  classical
  constructor
  · intro fixed
    have noTriangles (c : C) : False := by
      obtain ⟨ω, e, support, removal⟩ := trigger c
      exact ((evolution_edges_fixed_iff (addLegal ω) (delLegal ω)).mp (fixed ω support)).2 e removal
    obtain ⟨ω, support⟩ := supportNonempty
    refine ⟨noTriangles, fun e candidate => ?_⟩
    by_cases reverse : eligible (e.2, e.1)
    · exact reverse
    · exact False.elim (((evolution_edges_fixed_iff (addLegal ω) (delLegal ω)).mp
        (fixed ω support)).1 e ((triangleFree noTriangles ω support).1 e |>.mpr ⟨candidate, reverse⟩))
  · intro ⟨noTriangles, reciprocal⟩ ω support
    have ⟨filters, noDelete⟩ := triangleFree noTriangles ω support
    apply (evolution_edges_fixed_iff (addLegal ω) (delLegal ω)).mpr
    exact ⟨fun e selectedEdge => let h := (filters e).mp selectedEdge
      h.2 (reciprocal e h.1), noDelete⟩

end QBD.Ch04

#print axioms QBD.Ch04.evolution_edges_fixed_iff
#print axioms QBD.Ch04.exact_unpumped_quiescence
```

**Verification Summary:**

The machine-checked proofs establish the exact fixed-point condition for evolved edges and confirm that unpumped snapshots lacking deletion triggers and surviving additions remain strictly quiescent. Driven open-boundary dynamics remain outside this unpumped fixed-point module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the quiescence claims of **Exact Unpumped Quiescence** <Ref id="4.6.6" label="§4.6.6" />.

### 4.6.6.3 Commentary: Quiescence and Candidate Cancellation {#4.6.6.3}

:::info[**Quiescence and Candidate Cancellation**]
:::

A cycle-free snapshot can still have eligible closing proposals, because its open two-paths can support chords. Zero stress makes those candidates certain to be selected in the unpumped rule. Whether their selection changes the graph depends on the reciprocal filter. In the four-cycle fixture every selected chord is canceled by its reciprocal partner.

An old triangle gives a separate way to leave a state. Its positive deletion chance can remove an edge that was already present, whereas the addition channel targets pairs absent from the frozen input. The criterion concerns the one-step transition kernel at a specified active snapshot. Reaching the set of quiescent states from an initial ensemble remains a question about the global dynamics.

---

### 4.6.7 Lemma: Finite-Horizon Height Bound {#4.6.7}

:::info[**Finite Active State Space through a Fixed Horizon**]
:::

Let the vertex set be finite and fixed, and the active heights be nonnegative integers. After $t$ unpumped ticks their maximum is bounded by $H_{\max}(0)+t$, with the maximum of an empty graph taken as zero, so the reachable active snapshots through any fixed horizon form a finite set.

### 4.6.7.1 Proof: Finite-Horizon Height Bound {#4.6.7.1}

:::tip[**Finite-Horizon Height Bound via Induction on the Maximum Active Height**]
:::

**I. Domain and Objects**

An admitted addition uses its incoming source maximum (**Finite-Horizon Height Bound** <Ref id="4.6.7" label="§4.6.7" />) (**Creation Timestamp** <Ref id="1.4.4" label="§1.4.4" />).

**II. Single-Tick Maximum**

Each retained chord has height one plus an incoming source maximum in the frozen snapshot, at most $H_{\max}(t)+1$. A retained old edge keeps its height and deletion cannot increase the maximum. Thus $H_{\max}(t+1)\le H_{\max}(t)+1$.

**III. Finite Horizon**

At $t=0$ the bound is equality. If $H_{\max}(t)\le H_{\max}(0)+t$, then

$$
H_{\max}(t+1)\le H_{\max}(t)+1
\le H_{\max}(0)+t+1 .
$$

Hence the bound holds through the horizon $T$. For each of the $P$ directed pairs, the possibilities are one absent state and $H_{\max}(0)+T+1$ present heights, including zero. Taking the product over pairs bounds the number of snapshots by

$$
\bigl(H_{\max}(0)+T+2\bigr)^P
$$

active snapshots in that horizon.

Q.E.D.

### 4.6.7.2 Type-Theoretic Validation via Lean 4 Core {#4.6.7.2}

:::note[**Lean 4 Encoding of Finite-Horizon Height Bound via Tick Induction and Injective Encoding**]
:::

Type-theoretic certification of the linear height ceiling and finite snapshot encoding established in **Finite-Horizon Height Bound** <Ref id="4.6.7" label="§4.6.7" /> proceeds via the following verification strategy:

1.  **Model:** Timestamped active graphs on a fixed finite vertex set, source-side incoming maxima, multi-tick evolution steps, and finite bounded-height state encodings represent finite-horizon state compactness.
2.  **Certified Claims:** The module certifies per-step incoming and evolution height bounds, the finite-horizon linear height ceiling, injectivity of the bounded active-state encoding, and exact recovery of active snapshots from bounded codes in **Finite-Horizon Height Bound** <Ref id="4.6.7.1" label="§4.6.7.1" />.
3.  **Scope Boundary:** The bound applies over any finite logical horizon starting from bounded initial heights on a fixed vertex set. Infinite-horizon unbounded height growth is reduced separately by shift equivariance.

```lean
module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem incoming_height_bound {N : Nat} (G : TimestampedGraph (Fin N)) (u : Fin N)
    (M : Nat) (bound : ∀ e, G.edges e → G.H e ≤ M) : G.incomingMaximum u ≤ M := by
  rcases (G.incomingMaximum_spec u).2 with zero | ⟨x, active, attained⟩
  · simp [zero]
  · rw [attained]
    exact bound _ active

theorem evolution_height_bound {N : Nat} (G : TimestampedGraph (Fin N))
    (A D : Edge (Fin N) → Prop) (M : Nat) (bound : ∀ e, G.edges e → G.H e ≤ M) :
    ∀ e, (evolutionOperator G A D).H e ≤ M + 1 := by
  classical
  intro e
  unfold evolutionOperator
  dsimp
  split
  · unfold newCreationHeight
    have h := incoming_height_bound G e.1 M bound
    omega
  · split
    · rename_i old
      have h := bound e old.1
      omega
    · omega

theorem finite_horizon_height_bound {N : Nat} (G : Nat → TimestampedGraph (Fin N))
    (A D : Nat → Edge (Fin N) → Prop) (step : ∀ t, G (t + 1) = evolutionOperator (G t) (A t) (D t))
    (M : Nat) (initial : ∀ e, (G 0).edges e → (G 0).H e ≤ M) :
    ∀ t e, (G t).edges e → (G t).H e ≤ M + t := by
  intro t
  induction t with
  | zero => exact initial
  | succ t ih =>
    intro e _
    rw [step t]
    exact evolution_height_bound _ _ _ _ ih e

/-- Absent coordinates use zero, and heights zero through `B` use codes one through `B+1`. -/
def encodeBoundedActiveHeights {P : Type} (B : Nat)
    (snapshot : P → Option (Fin (B + 1))) : P → Fin (B + 2) :=
  fun e => match snapshot e with
  | none => ⟨0, by omega⟩
  | some h => ⟨h.val + 1, by have := h.isLt; omega⟩

theorem bounded_active_encoding_injective {P : Type} (B : Nat)
    {s t : P → Option (Fin (B + 1))}
    (eq : encodeBoundedActiveHeights B s = encodeBoundedActiveHeights B t) : s = t := by
  funext e
  have atE := congrArg (fun f : P → Fin (B + 2) => (f e).val) eq
  cases hs : s e <;> cases ht : t e <;> simp [encodeBoundedActiveHeights, hs, ht] at atE ⊢
  exact Fin.ext (by omega)

def boundedActiveSnapshot {N : Nat} (G : TimestampedGraph (Fin N)) (B : Nat)
    (bound : ∀ e, G.edges e → G.H e ≤ B) : Edge (Fin N) → Option (Fin (B + 1)) :=
  fun e => if h : G.E e = true then some ⟨G.H e, Nat.lt_succ_of_le (bound e h)⟩ else none

theorem bounded_snapshot_codes_determine_active_state {N B : Nat} {G H : TimestampedGraph (Fin N)}
    (gBound : ∀ e, G.edges e → G.H e ≤ B) (hBound : ∀ e, H.edges e → H.H e ≤ B)
    (codes : encodeBoundedActiveHeights B (boundedActiveSnapshot G B gBound) =
      encodeBoundedActiveHeights B (boundedActiveSnapshot H B hBound)) :
    G.E = H.E ∧ ∀ e, G.edges e → G.H e = H.H e := by
  have same := bounded_active_encoding_injective B codes
  have point (e : Edge (Fin N)) : G.E e = H.E e ∧ (G.edges e → G.H e = H.H e) := by
    have eq := congrFun same e
    cases hg : G.E e <;> cases hh : H.E e <;>
      simp [boundedActiveSnapshot, TimestampedGraph.edges, hg, hh] at eq ⊢
    exact eq
  exact ⟨funext fun e => (point e).1, fun e => (point e).2⟩

end QBD.Ch04

#print axioms QBD.Ch04.incoming_height_bound
#print axioms QBD.Ch04.evolution_height_bound
#print axioms QBD.Ch04.finite_horizon_height_bound
#print axioms QBD.Ch04.bounded_active_encoding_injective
#print axioms QBD.Ch04.bounded_snapshot_codes_determine_active_state
```

**Verification Summary:**

The machine-checked proofs confirm that causal heights grow by at most one per logical tick, yielding an injective finite-state encoding of all active snapshots reachable within any finite horizon. Unbounded-horizon reduction is handled separately by shift equivariance. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the height-bound claims of **Finite-Horizon Height Bound** <Ref id="4.6.7" label="§4.6.7" />.

### 4.6.7.3 Commentary: State Variables on a Finite Horizon {#4.6.7.3}

:::info[**State Variables on a Finite Horizon**]
:::

Equal adjacency can conceal different incoming height comparisons. For a fixed two-path, assigning equal heights to its edges prevents it from serving as a strict reverse witness, whereas assigning increasing heights can make it one. The active state therefore carries the heights as well as the present directed edges.

A bound on the highest active height bounds the number of assignments for each adjacency through a chosen horizon. The counting argument applies even when the same pair is deleted and recreated many times, since every new assignment grows at most one beyond the old maximum. The cumulative ledger is a different object. The bound concerns the active snapshot used by the transition kernel. The observation horizon can be fixed independently of the spatial vertex count.

---

### 4.6.8 Lemma: Common-Height Shift Equivariance {#4.6.8}

:::info[**Common-Height Shift Equivariance via Common-Shift Quotient of the Active Unpumped Kernel**]
:::

Let two unpumped snapshots agree in adjacency and differ by a common integer shift on active heights, with both assignments nonnegative. Their transition probabilities agree on shift classes, and the quotient is finite on any invariant class with fixed vertices and a uniform finite height span.

### 4.6.8.1 Proof: Common-Height Shift Equivariance {#4.6.8.1}

:::tip[**Coupling by Shared Tick Outcomes**]
:::

**I. Translation of the Eligibility Tests**

Let $H'=H+c$ on the common active edge set $E$. For an eligible return chord $e=(u,v)$ the old incoming support at $u$ is nonempty (**Common-Height Shift Equivariance** <Ref id="4.6.8" label="§4.6.8" />) (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />). Writing $h_e$ and $h'_e$ for the two candidate heights gives

$$
h'_e=1+\max_{(x,u)\in E}\bigl(H(x,u)+c\bigr)
=1+\max_{(x,u)\in E}H(x,u)+c=h_e+c.
$$

For an old witness with edge list $e_1,\ldots,e_\ell$, the corresponding differences are

$$
H'(e_{j+1})-H'(e_j)=H(e_{j+1})-H(e_j),\qquad
h'_e-H'(e_\ell)=h_e-H(e_\ell).
$$

Every strict comparison therefore has the same truth value. The two-path counts and triangle stresses are functions of $E$, so both inputs also have the same uniqueness tests and trial probabilities.

**II. Equality on Output Classes**

Use the same vector $\omega$ of trial outcomes for the two inputs. It has the same law by equality of the snapshot-conditioned probabilities. The reciprocal filter and deletion rule applied to this vector produce the same set $E_\omega$ in both cases. For a surviving old edge the heights differ by $c$ by hypothesis. For a retained new edge they differ by $c$ by Section I. Thus the outputs $F(E,H;\omega)$ and $F(E,H';\omega)$ lie in the same shift class for every $\omega$. For any shift class $\mathcal C$, this gives

$$
\Pr(F(E,H;\omega)\in\mathcal C)
=\mathbb E[\mathbf 1_{\mathcal C}(F(E,H;\omega))]
=\mathbb E[\mathbf 1_{\mathcal C}(F(E,H';\omega))]
=\Pr(F(E,H';\omega)\in\mathcal C).
$$

**III. Counting Representatives under a Span Bound**

For nonempty $E$ with span at most $B$, subtract $\min_{e\in E}H(e)$ to get a representative whose active heights lie in $\{0,\ldots,B\}$. If $m$ is the number of possible directed edges on the fixed vertex set, the number of quotient states is at most

$$
1+\sum_{j=1}^{m}\binom mj(B+1)^j=(B+2)^m.
$$

The term one counts the empty adjacency. Hence the invariant quotient is finite.

Q.E.D.

### 4.6.8.2 Type-Theoretic Validation via Lean 4 Core {#4.6.8.2}

:::note[**Lean 4 Encoding of Common-Height Shift Equivariance via Uniform Offset Translation**]
:::

Type-theoretic certification of the uniform height-shift equivariance established in **Common-Height Shift Equivariance** <Ref id="4.6.8" label="§4.6.8" /> proceeds via the following verification strategy:

1.  **Model:** Uniform natural-number height shifts on active edges, pairwise height comparisons, source-side creation heights, and shifted evolution operators represent relative-height invariance.
2.  **Certified Claims:** The module certifies that uniform shifts preserve all active height comparisons, shift newly created heights by the identical offset, commute with the evolution operator, and yield bounded canonical shift representatives in **Common-Height Shift Equivariance** <Ref id="4.6.8.1" label="§4.6.8.1" />.
3.  **Scope Boundary:** Shift equivariance applies to active snapshot dynamics depending only on relative edge heights. Absolute birth-tick coordinates in the historical ledger are not shifted.

```lean
module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

def CommonHeightShift {N : Nat} (G G' : TimestampedGraph (Fin N)) (c : Int) : Prop :=
  G.E = G'.E ∧ ∀ e, G.edges e → (G'.H e : Int) = (G.H e : Int) + c

theorem active_comparisons_shift {N : Nat} {G G' : TimestampedGraph (Fin N)} {c : Int}
    (shift : CommonHeightShift G G' c) {e f : Edge (Fin N)} (he : G.edges e) (hf : G.edges f) :
    G'.H e < G'.H f ↔ G.H e < G.H f := by
  have first := shift.2 e he
  have second := shift.2 f hf
  omega

private theorem incoming_maximum_attained {N : Nat} (G : TimestampedGraph (Fin N)) (u : Fin N)
    (nonempty : ∃ x, G.edges (x, u)) :
    ∃ x, G.edges (x, u) ∧ G.incomingMaximum u = G.H (x, u) := by
  rcases (G.incomingMaximum_spec u).2 with zero | attained
  · obtain ⟨x, hx⟩ := nonempty
    have bound := (G.incomingMaximum_spec u).1 x hx
    change G.H (x, u) ≤ G.incomingMaximum u at bound
    exact ⟨x, hx, by omega⟩
  · exact attained

theorem new_height_shift {N : Nat} {G G' : TimestampedGraph (Fin N)} {c : Int}
    (shift : CommonHeightShift G G' c) (u : Fin N) (incoming : ∃ x, G.edges (x, u)) :
    (newCreationHeight G' u : Int) = (newCreationHeight G u : Int) + c := by
  obtain ⟨x, hx, maxX⟩ := incoming_maximum_attained G u incoming
  have same (y : Fin N) : G'.edges (y, u) ↔ G.edges (y, u) := by
    change G'.E (y, u) = true ↔ G.E (y, u) = true
    rw [shift.1]
  obtain ⟨y, hy, maxY⟩ := incoming_maximum_attained G' u
    (let ⟨z, hz⟩ := incoming; ⟨z, (same z).2 hz⟩)
  have lower := (G'.incomingMaximum_spec u).1 x ((same x).2 hx)
  have upper := (G.incomingMaximum_spec u).1 y ((same y).1 hy)
  change G'.H (x, u) ≤ G'.incomingMaximum u at lower
  change G.H (y, u) ≤ G.incomingMaximum u at upper
  have sx := shift.2 (x, u) hx
  have sy := shift.2 (y, u) ((same y).1 hy)
  unfold newCreationHeight
  omega

theorem evolution_height_shift {N : Nat} {G G' : TimestampedGraph (Fin N)} {c : Int}
    (shift : CommonHeightShift G G' c) (A D : Edge (Fin N) → Prop)
    (incoming : ∀ e, retainedAdditions A e → ∃ x, G.edges (x, e.1)) :
    CommonHeightShift (evolutionOperator G A D) (evolutionOperator G' A D) c := by
  classical
  have same : G.edges = G'.edges := congrArg (fun p => fun e => p e = true) shift.1
  constructor
  · unfold evolutionOperator
    simp only [same]
  · intro e active
    change decide (evolutionEdges G.edges (retainedAdditions A) D e) = true at active
    have present := of_decide_eq_true active
    by_cases added : retainedAdditions A e
    · simpa [evolutionOperator, added] using new_height_shift shift e.1 (incoming e added)
    · have old : G.edges e ∧ ¬ D e := ⟨present.1.resolve_right added, present.2⟩
      have old' : G'.edges e ∧ ¬ D e :=
        ⟨(congrFun same e).mp old.1, old.2⟩
      simpa only [evolutionOperator, ite_eq_right added, ite_eq_left old,
        ite_eq_left old'] using shift.2 e old.1

def normalizeActiveHeights {N : Nat} (G : TimestampedGraph (Fin N)) (minHeight : Nat) :
    TimestampedGraph (Fin N) :=
  ⟨G.E, fun e => if G.E e then G.H e - minHeight else 0⟩

theorem bounded_shift_representative {N : Nat} (G : TimestampedGraph (Fin N)) (minHeight span : Nat)
    (within : ∀ e, G.edges e → minHeight ≤ G.H e ∧ G.H e ≤ minHeight + span) :
    CommonHeightShift G (normalizeActiveHeights G minHeight) (-(minHeight : Int)) ∧
    ∀ e, (normalizeActiveHeights G minHeight).edges e →
      (normalizeActiveHeights G minHeight).H e ≤ span := by
  have height (e : Edge (Fin N)) (active : G.edges e) :
      (normalizeActiveHeights G minHeight).H e = G.H e - minHeight := by
    unfold normalizeActiveHeights
    exact ite_eq_left active
  refine ⟨⟨rfl, fun e active => ?_⟩, fun e active => ?_⟩
  · rw [height e active]
    have lower := (within e active).1
    omega
  · rw [height e active]
    have upper := (within e active).2
    omega

end QBD.Ch04

#print axioms QBD.Ch04.active_comparisons_shift
#print axioms QBD.Ch04.new_height_shift
#print axioms QBD.Ch04.evolution_height_shift
#print axioms QBD.Ch04.bounded_shift_representative
```

**Verification Summary:**

The machine-checked proofs establish that translating all active edge heights by a common offset preserves pairwise comparisons, commutes identically with source-side creation and one-tick evolution, and admits bounded shift representatives. Historical birth ticks remain unshifted in the archival ledger. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the shift-equivariance claims of **Common-Height Shift Equivariance** <Ref id="4.6.8" label="§4.6.8" />.

### 4.6.8.3 Commentary: Relative Heights and Finite Reduction {#4.6.8.3}

:::info[**Relative Heights and Finite Reduction**]
:::

A common shift preserves comparisons among active heights and the comparison with the height assigned to a new supported chord. The candidate source has an old incoming edge, so adding the same constant shifts the maximum used for the assignment. Using the same trial outcomes therefore couples the two updated snapshots modulo that shift.

Normalizing a representative by subtracting its smallest active height removes the absolute offset. Relative gaps still remain and can range over arbitrarily many integers without a preserved span bound. A proposed compression of those gaps must preserve transition probabilities on the proposed reduced states. The common-shift proof only identifies the equivalence classes for which the given coupling applies. An invariant bound would have to control the span after every possible retained batch.

---

### 4.6.9 Proof: Emergent Dynamics {#4.6.9}

:::tip[**Synthesis of Transition Probabilities via Entropy Production in the Evolution Cycle**]
:::

**I. Classical Transition Law**

The independent finite outcome law is normalized, and its deterministic pushforward gives the normalized graph kernel (**Euclidean Transition Measure** <Ref id="4.6.3" label="§4.6.3" />). Positive realization weights have the additive negative-log action displayed there.

**II. Information Monotonicity**

The trajectory chain rule gives a nonnegative conditional-entropy increment, while the log-sum inequality gives common-kernel KL contraction (**Thermodynamic Arrow** <Ref id="4.6.4" label="§4.6.4" />). These are the stated information-theoretic conclusions (**Emergent Dynamics** <Ref id="4.6.2" label="§4.6.2" />).

**III. Scope of the Dynamical Bound**

The finite-horizon bound supplies a finite state domain (**Finite-Horizon Height Bound** <Ref id="4.6.7" label="§4.6.7" />). Common shifts preserve the unpumped transition on height classes (**Common-Height Shift Equivariance** <Ref id="4.6.8" label="§4.6.8" />).

Quiescent states are identified by reciprocal filtering and deletion trials (**Exact Unpumped Quiescence** <Ref id="4.6.6" label="§4.6.6" />). The site-summed condition is a separate bound on the triangle drift (**Conditional Triangle Drift** <Ref id="4.6.5" label="§4.6.5" />). It is not used to prove normalization or either information identity. Thus those identities hold independently of an additional recurrence or sparse-density estimate.

Q.E.D.

### 4.6.9.1 Example: Loss of a Height Label in One Tick {#4.6.9.1}

:::tip[**Trajectory Entropy and Relative Entropy under a Shared Deletion**]
:::

**I. Two Active Triangles**

Let $A$ and $B$ both have edges $a\to b$, $b\to c$ and $c\to a$. All heights vanish except that $c\to a$ has height one in $B$. This second state arises by restoring the closing edge. Take $\lambda=1/2$ and $\mu=(\ln2)/2$. Both triangles have deletion stress two and hence $q=\tfrac12(1+2\lambda)e^{-2\mu}=1/2$ (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />).

**II. Four Outcomes from Each Input**

There are no addition sites. The kernel $K$ assigns mass $1/2$ to retention and $1/6$ to each of three gaps. Starting from $A$ with certainty gives zero initial entropy. The first tick increases the full trajectory entropy by

$$
H(G_1\mid G_0=A)
=-\tfrac12\ln\tfrac12-3\cdot\tfrac16\ln\tfrac16
=\tfrac12\ln12.
$$

Deleting $c\to a$ gives the same active gap from either input. The other three outcomes preserve the distinguishing height.

**III. Forgetting the Initial State**

Compare $P=\delta_A$ with $R=(\delta_A+\delta_B)/2$. Initially $D(P\Vert R)=\ln2$. On the shared gap both output laws assign $1/6$. On every other output of positive $PK$ mass, $RK$ assigns half as much as $PK$ (**Emergent Dynamics** <Ref id="4.6.2" label="§4.6.2" />).

$$
D(PK\Vert RK)=\tfrac16\ln1+\left(\tfrac12+\tfrac26\right)\ln2
=\tfrac56\ln2.
$$

Keeping the initial state in the observation instead gives likelihood ratio two on every trajectory from $A$. The loss of $\tfrac16\ln2$ occurs precisely when the final active graph alone represents the shared deletion outcome.

### 4.6.9.2 Type-Theoretic Validation via Lean 4 and Mathlib {#4.6.9.2}

:::note[**Lean 4 Encoding of Emergent Dynamics via Frozen-Tick Kernel Synthesis**]
:::

Type-theoretic certification of the emergent-dynamics synthesis wired directly to the frozen-tick transition kernel in **Emergent Dynamics** <Ref id="4.6.2" label="§4.6.2" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports the certified Chapter 4 frozen-tick kernel, conditional triangle drift, quiescence, and irreversibility modules into a unified discrete-tick dynamical certificate.
2.  **Certified Claims:** The module certifies conditional triangle drift, unpumped quiescence, positive trial-weight support, and the complete emergent-dynamics synthesis wired directly to the frozen-tick transition kernel in **Emergent Dynamics** <Ref id="4.6.9" label="§4.6.9" />.
3.  **Scope Boundary:** The synthesis certifies discrete-tick transition dynamics on the normalized frozen-tick kernel; permutation invariance of the discrete evolution operator is certified in **Type-Theoretic Validation via Lean 4 Core** <Ref id="4.6.9.3" label="§4.6.9.3" />.

```lean
module

public import QBDMathlib.Ch04.L4_6_3_EuclideanTransitionMeasure
public import QBDMathlib.Ch04.L4_6_4_ThermodynamicArrow
public import QBDMathlib.Ch04.L4_6_5_ConditionalTriangleDrift
public import QBDMathlib.Ch04.FrozenTickKernel
public import QBD.Ch04.L4_6_6_ExactUnpumpedQuiescence
public import QBD.Ch04.L4_6_7_FiniteHorizonHeightBound
public import QBD.Ch04.L4_6_8_CommonHeightShiftEquivariance

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem emergent_dynamics {X Y Ω : Type*} [Fintype X] [Fintype Y] [Fintype Ω] [DecidableEq Y]
    (realize : Ω → Y) (law : FiniteLaw Ω) (p q : FiniteLaw X) (K : X → FiniteLaw Y)
    (support : ∀ x, 0 < p.weight x → 0 < q.weight x) :
    (∑ y, pushWeight realize law.weight y = 1) ∧
    shannonEntropy p.weight ≤ shannonEntropy (fun xy : X × Y => p.weight xy.1 * (K xy.1).weight xy.2) ∧
    finiteKL (rowStep p.weight (fun x => (K x).weight))
      (rowStep q.weight (fun x => (K x).weight)) ≤ finiteKL p.weight q.weight :=
  ⟨pushforward_normalized realize law, trajectory_entropy_monotone p K,
    finite_kl_data_processing p q K support⟩

theorem emergent_dynamics_scheduler {N : ℕ} (G G' : TimestampedGraph (Fin N))
    {c : Int} (shift : CommonHeightShift G G' c) (A D : Edge (Fin N) → Prop)
    (incoming : ∀ e, retainedAdditions A e → ∃ x, G.edges (x, e.1))
    (M : ℕ) (bound : ∀ e, G.edges e → G.H e ≤ M) :
    CommonHeightShift (evolutionOperator G A D) (evolutionOperator G' A D) c ∧
    (∀ e, (evolutionOperator G A D).H e ≤ M + 1) :=
  ⟨evolution_height_shift shift A D incoming, evolution_height_bound G A D M bound⟩

theorem emergent_dynamics_frozen_kernel {N : ℕ} (G : TimestampedGraph (Fin N))
    (causal : CausalAdjacency G.E) (μ catalyst : ℝ) (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) :
    let kernel := frozenTickKernel G μ catalyst mu cat
    (∑ H : FrozenSuccessor G, kernel.weight H) = 1 ∧
    ((∑ H : FrozenSuccessor G, kernel.weight H *
        ((directedTriangleCount H.val.E : ℝ) - (directedTriangleCount G.E : ℝ))) =
      (∑ t ∈ canonicalCandidateTriads G \ canonicalActiveTriads G,
        frozenTriadBirth G μ t * frozenTriadRetention G μ catalyst t) -
      ∑ t ∈ canonicalActiveTriads G, (1 - frozenTriadRetention G μ catalyst t)) ∧
    ((∀ ξ : FrozenTickOutcome G, 0 < (frozenTickLaw G μ catalyst mu cat).weight ξ →
      (realizeFrozenTick G ξ).E = G.E) ↔
      (IsEmpty (TriangleSite G) ∧
        ∀ a : AdditionSite G, ∃ a' : AdditionSite G, additionSiteEdge a' = (additionSiteEdge a).swap)) :=
  ⟨frozen_tick_kernel_normalized G μ catalyst mu cat,
    frozen_kernel_conditional_triangle_drift G μ catalyst mu cat,
    frozen_tick_kernel_quiescent G causal μ catalyst mu cat⟩

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.emergent_dynamics
#print axioms QBDMathlib.Ch04.emergent_dynamics_scheduler
#print axioms QBDMathlib.Ch04.emergent_dynamics_frozen_kernel
```

**Verification Summary:**

The machine-checked proofs wire the emergent-dynamics synthesis directly to the normalized frozen-tick transition kernel, combining conditional triangle drift, quiescence, and trial-weight positivity. Discrete scheduler permutation invariance is certified in the companion Core module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying **Emergent Dynamics** <Ref id="4.6.9" label="§4.6.9" />.

### 4.6.9.3 Type-Theoretic Validation via Lean 4 Core {#4.6.9.3}

:::note[**Lean 4 Encoding of Emergent Dynamics via Disjoint Scheduler Permutation Invariance**]
:::

Type-theoretic certification of the scheduler confluence and permutation invariance of the discrete evolution operator established in **Emergent Dynamics** <Ref id="4.6.2" label="§4.6.2" /> proceeds via the following verification strategy:

1.  **Model:** Finite lists of disjoint local graph updates, list-permutation equivalences, and sequential evolution operators represent order-independent parallel scheduling.
2.  **Certified Claims:** The module certifies that executing any permutation of mutually disjoint local updates produces the exact same post-tick graph under the discrete evolution operator in **Emergent Dynamics** <Ref id="4.6.9" label="§4.6.9" />.
3.  **Scope Boundary:** Permutation invariance holds for mutually disjoint local update sets. Conflicting overlapping updates are resolved prior to execution by covariant conflict resolution.

```lean
module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem dynamic_move_disjointness {V : Type}
    (E A_edges D : Edge V → Prop)
    (hA : IsLegalAdditionSet E A_edges)
    (hD : IsLegalDeletionSet E D) :
    ∀ e, ¬ (A_edges e ∧ D e) := by
  intro e ⟨heA, heD⟩
  have h_not_in_E : ¬ (E e) := hA e heA
  have h_in_E : E e := hD e heD
  exact h_not_in_E h_in_E

theorem dynamic_race_free_invariance {V : Type}
    (E A_edges D : Edge V → Prop)
    (hA : IsLegalAdditionSet E A_edges)
    (hD : IsLegalDeletionSet E D) :
    ∀ e, A_edges e → ((E e ∨ A_edges e) ∧ ¬ (D e)) := by
  intro e heA
  constructor
  · exact Or.inr heA
  · intro heD
    have h_disjoint := dynamic_move_disjointness E A_edges D hA hD e
    exact h_disjoint ⟨heA, heD⟩

theorem parallel_addition_commutes {V : Type}
    (E : (Edge V → Prop)) (e1 e2 : Edge V) :
    merge_edge (merge_edge E e1) e2 = merge_edge (merge_edge E e2) e1 := by
  funext x
  dsimp [merge_edge]
  apply propext
  constructor
  · intro h
    rcases h with (hE | he1) | he2
    · exact Or.inl (Or.inl hE)
    · exact Or.inr he1
    · exact Or.inl (Or.inr he2)
  · intro h
    rcases h with (hE | he2) | he1
    · exact Or.inl (Or.inl hE)
    · exact Or.inr he2
    · exact Or.inl (Or.inr he1)

theorem parallel_addition_idempotent {V : Type}
    (E : (Edge V → Prop)) (e : Edge V) :
    merge_edge (merge_edge E e) e = merge_edge E e := by
  funext x
  dsimp [merge_edge]
  apply propext
  constructor
  · intro h
    rcases h with (hE | he1) | he2
    · exact Or.inl hE
    · exact Or.inr he1
    · exact Or.inr he2
  · intro h
    rcases h with hE | he
    · exact Or.inl (Or.inl hE)
    · exact Or.inr he

theorem evolutionOperator_perm_invariant {N : Nat} (G : TimestampedGraph (Fin N))
    (As As' Ds Ds' : List (Edge (Fin N))) (adds : As'.Perm As) (deletes : Ds'.Perm Ds) :
    evolutionOperator G (· ∈ As') (· ∈ Ds') = evolutionOperator G (· ∈ As) (· ∈ Ds) := by
  have addEq : (· ∈ As') = (· ∈ As) := funext fun _ => propext adds.mem_iff
  have delEq : (· ∈ Ds') = (· ∈ Ds) := funext fun _ => propext deletes.mem_iff
  rw [addEq, delEq]

end QBD.Ch04

#print axioms QBD.Ch04.dynamic_move_disjointness
#print axioms QBD.Ch04.dynamic_race_free_invariance
#print axioms QBD.Ch04.parallel_addition_commutes
#print axioms QBD.Ch04.parallel_addition_idempotent
#print axioms QBD.Ch04.evolutionOperator_perm_invariant
```

**Verification Summary:**

The machine-checked proofs establish permutation invariance of the discrete evolution operator across arbitrary reorderings of mutually disjoint local updates. Overlapping conflict resolution is handled separately in Chapter 3. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the scheduler-confluence claims of **Emergent Dynamics** <Ref id="4.6.9" label="§4.6.9" />.

---

### 4.6.Z Implications and Synthesis {#4.6.Z}

:::note[**Single Tick of Logical Time**]
:::

The complete snapshot selection, merge and deletion law specifies one stochastic tick (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />). Its realization probabilities include unsuccessful trials and the uniformly selected deletion edge. Summing all realizations with the same successor gives the normalized graph transition kernel (**Euclidean Transition Measure** <Ref id="4.6.3" label="§4.6.3" />). At fixed parameters, the unpumped kernel assigns the same transition probabilities whenever the same snapshot recurs. The merge inserts absent pairs, and the purge removes only input edges. Surviving edges retain their heights. Each insertion adds a fresh record to the cumulative ledger, where the record persists through later deletions (**Historical Category** <Ref id="4.1.2" label="§4.1.2" />). In a two-sided realization of this kernel, a finite complete observation ledger and an earlier active tick occur together with probability zero (**Temporal Finitude** <Ref id="1.3.11" label="§1.3.11" />).

Each candidate return chord has at most one supporting two-path (**Principle of Unique Causality (PUC)** <Ref id="2.3.4" label="§2.3.4" />). The tick therefore uses one binary trial per candidate chord and one trial with four outcomes per old triangle. The snapshot and trial list determine the successor, so these counts bound the information generated in one tick (**Finite Information Substrate** <Ref id="1.3.5" label="§1.3.5" />). With fixed initialization, the fixed finite vertex set also supplies the degree and vertex-growth bounds required for the trajectory estimate. The information conclusions concern trajectory entropy and common-kernel relative entropy (**Thermodynamic Arrow** <Ref id="4.6.4" label="§4.6.4" />). Snapshot Shannon entropy can decrease, and physical entropy production requires a separate forward/reverse and environmental accounting. The realization pushforward does not change those distinctions merely because it combines several outcomes into one graph.

These are the bounded conclusions of the revised synthesis (**Emergent Dynamics** <Ref id="4.6.2" label="§4.6.2" />). A global negative-drift estimate remains a separate obligation associated with the proposed dynamical bound (**Conditional Triangle Drift** <Ref id="4.6.5" label="§4.6.5" />). Stability of a chosen driven scalar closure does not by itself prove that graph-level estimate or persistent microscopic activity.

---

## 4.7 Finite-Kernel Quasi-Stationarity {#4.7}

Conditioning on remaining active changes the probability law of a finite chain. A substochastic transition matrix keeps only the active-to-active part of the tick. Its missing row mass is the chance of leaving the selected active set. By restricting the matrix powers to active states, the lost mass remains absent from all later terms. This permits survival probability and the conditioned state law to be read from the same calculation.

The conditioning problem asks when the distribution is preserved by an active transition followed by renormalization. Existence and lifetime depend on the spectrum of the chosen killed matrix, while convergence additionally depends on its cyclic structure. A primitive active class has a simple dominant mode with a strictly smaller subdominant spectral radius. The proof controls normalization separately because the unconditioned active mass can tend to zero.

The following statements take a finite killed class as a premise. They supply the spectral and lifetime implications for that class and separate them from the task of identifying a class for the physical dynamics. That identification requires a transition space on which the microscopic rule closes and on which communication can be proved. The finite-horizon bound supplies only the first time-limited control on the height variables.

---

### 4.7.1 Theorem: Finite-Kernel Quasi-Stationarity {#4.7.1}

:::info[**Finite-Kernel Quasi-Stationarity via Conditional Survival and Convergence on a Finite Active Class**]
:::

Let $Q$ be the finite substochastic active-to-active matrix of a killed transition, irreducible with Perron root $\lambda\in(0,1)$. Its unique quasi-stationary probability $\nu$ has mean exit time $(1-\lambda)^{-1}$ when used as the initial law, and if $Q$ is primitive the conditioned law converges to $\nu$ exponentially.

### 4.7.1.1 Commentary: Argument Outline {#4.7.1.1}

:::tip[**Structure of the Quasi-Stationarity Argument via Perron Normalization, Survival Summation, and Spectral Decay**]
:::

The proof proceeds by construction of the normalized Perron vector, then derives the survival tail and the conditioned convergence estimate.

```text
• 4.7.1 Theorem Finite-Kernel Quasi-Stationarity  [by construction]
│
├── 4.7.2 Lemma: Perron Characterization of the QSD
│   ├── 4.7.2.1 Proof: Perron Characterization of the QSD
│   ├── 4.7.2.2 Validation: Lean 4 and Mathlib
│   └── 4.7.2.3 Commentary: Stationarity and Active Communication
│
├── 4.7.3 Lemma: Geometric Lifetime from the QSD
│   ├── 4.7.3.1 Proof: Geometric Lifetime from the QSD
│   ├── 4.7.3.2 Validation: Lean 4 and Mathlib
│   └── 4.7.3.3 Commentary: Lifetime from the Conditioned Law
│
├── 4.7.4 Lemma: Conditional Spectral Convergence
│   ├── 4.7.4.1 Proof: Conditional Spectral Convergence
│   ├── 4.7.4.2 Validation: Lean 4 and Mathlib
│   └── 4.7.4.3 Commentary: Spectral Remainders under Conditioning
│
└── 4.7.5 Proof: Finite-Kernel Quasi-Stationarity
    ├── 4.7.5.1 Example: Alternating Survivors at Fixed Exit Risk
    └── 4.7.5.2 Validation: Lean 4 and Mathlib
```

---

### 4.7.2 Lemma: Perron Characterization of the QSD {#4.7.2}

:::info[**Perron Characterization of the QSD via Uniqueness of a Conditioned Stationary Probability**]
:::

Let $Q$ be a finite irreducible substochastic matrix with Perron root $\lambda>0$. A distribution $\nu$ is quasi-stationary for killing on exit exactly when it is the normalized left Perron eigenvector of $Q$.

### 4.7.2.1 Proof: Perron Characterization of the QSD {#4.7.2.1}

:::tip[**Perron Characterization of the QSD via Normalization and the Positive Right Eigenvector**]
:::

**I. Domain and Objects**

The killed matrix is substochastic on the finite active class (**Perron Characterization of the QSD** <Ref id="4.7.2" label="§4.7.2" />) (**Finite-Kernel Quasi-Stationarity** <Ref id="4.7.1" label="§4.7.1" />).

**II. Construction**

Perron-Frobenius gives positive vectors $\ell,r$ with $\ell Q=\lambda\ell$ and $Qr=\lambda r$. Set $\nu=\ell/(\ell\mathbf1)$. Then

$$
\nu Q\mathbf1=\lambda,\qquad \frac{\nu Q}{\nu Q\mathbf1}=\nu .
$$

**III. Uniqueness**

For any quasi-stationary probability $\pi$, put $a=\pi Q\mathbf1>0$, so $\pi Q=a\pi$. Associativity and $Qr=\lambda r$ give

$$
a(\pi r)=(a\pi)r=(\pi Q)r=\pi(Qr)=\pi(\lambda r)=\lambda(\pi r).
$$

In components, $\pi r=\sum_i\pi_i r_i\ge(\min_i r_i)\sum_i\pi_i=\min_i r_i>0$. Dividing the displayed identity by this scalar gives $a=\lambda$. The left Perron eigenspace is one-dimensional, so normalization gives $\pi=\nu$.

Q.E.D.

### 4.7.2.2 Type-Theoretic Validation via Lean 4 and Mathlib {#4.7.2.2}

:::note[**Lean 4 Encoding of Perron Characterization of the QSD via Left Eigenvector Equivalence**]
:::

Type-theoretic certification of the Perron-Frobenius quasi-stationary characterization established in **Perron Characterization of the QSD** <Ref id="4.7.2" label="§4.7.2" /> proceeds via the following verification strategy:

1.  **Model:** Finite nonnegative substochastic killed matrices, positive probability laws, total mass scaling, and irreducible Perron left-right eigenvector data represent quasi-stationary distributions.
2.  **Certified Claims:** The module certifies linearity of total mass, strict positivity of inner products on positive vectors, exact equivalence between quasi-stationarity and being a positive left Perron eigenvector, and existence of irreducible Perron data in **Perron Characterization of the QSD** <Ref id="4.7.2.1" label="§4.7.2.1" />.
3.  **Scope Boundary:** The characterization assumes a finite active state space and irreducibility of the killed substochastic matrix. Infinite-state killed chains remain outside this finite-matrix certificate.

```lean
module

public import QBDMathlib.Ch04.PerronExistence

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

open Matrix
open scoped Matrix

variable {X : Type*} [Fintype X]

/-- Perron-Frobenius input for a finite active class, with its left vector normalized. -/
structure PerronData (Q : Matrix X X ℝ) (root : ℝ) where
  left : FiniteLaw X
  left_pos : ∀ x, 0 < left.weight x
  right : X → ℝ
  right_pos : ∀ x, 0 < right x
  left_eigen : left.weight ᵥ* Q = root • left.weight
  right_eigen : Q *ᵥ right = root • right
  left_simple : ∀ v : X → ℝ, v ᵥ* Q = root • v → v = mass v • left.weight

theorem mass_smul (r : ℝ) (v : X → ℝ) : mass (r • v) = r * mass v := by
  simp [mass, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]

theorem dot_positive (p : FiniteLaw X) (r : X → ℝ) (positive : ∀ x, 0 < r x) :
    0 < p.weight ⬝ᵥ r := by
  classical
  have somePositive : ∃ x, 0 < p.weight x := by
    by_contra! none
    have allZero (x : X) : p.weight x = 0 := le_antisymm (none x) (p.nonneg x)
    have := p.total
    simp [allZero] at this
  obtain ⟨x, hx⟩ := somePositive
  exact (mul_pos hx (positive x)).trans_le
    (Finset.single_le_sum (fun y _ => mul_nonneg (p.nonneg y) (positive y).le) (Finset.mem_univ x))

theorem qsd_iff_perron (Q : Matrix X X ℝ) {root : ℝ} (positive : 0 < root)
    (data : PerronData Q root) (p : FiniteLaw X) :
    QuasiStationary Q p ↔ p.weight = data.left.weight := by
  constructor
  · rintro ⟨survival, fixed⟩
    let a := mass (p.weight ᵥ* Q)
    have eigen : p.weight ᵥ* Q = a • p.weight := by
      funext x
      have atX := congrFun fixed x
      change (p.weight ᵥ* Q) x / a = p.weight x at atX
      simpa [Pi.smul_apply, smul_eq_mul, mul_comm] using (div_eq_iff (ne_of_gt survival)).mp atX
    have dot : (p.weight ᵥ* Q) ⬝ᵥ data.right = p.weight ⬝ᵥ (Q *ᵥ data.right) :=
      (Matrix.dotProduct_mulVec _ _ _).symm
    rw [eigen, data.right_eigen, smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul] at dot
    have rootEq := mul_right_cancel₀ (dot_positive p data.right data.right_pos).ne' dot
    have one : mass p.weight = 1 := p.total
    simpa [one] using data.left_simple p.weight (rootEq ▸ eigen)
  · intro eq
    have eigen : p.weight ᵥ* Q = root • p.weight := by rw [eq, data.left_eigen]
    have survival : mass (p.weight ᵥ* Q) = root := by
      rw [eigen, mass_smul, show mass p.weight = 1 from p.total, mul_one]
    refine ⟨survival.symm ▸ positive, ?_⟩
    funext x
    unfold conditioned
    rw [survival, eigen]
    simp [Pi.smul_apply, smul_eq_mul, positive.ne']

theorem irreducible_perron_data [Nonempty X] [DecidableEq X]
    (Q : Matrix X X ℝ) (irr : Q.IsIrreducible) :
    ∃ (root : ℝ) (data : PerronData Q root), 0 < root ∧
      data.left.weight ⬝ᵥ data.right = 1 := by
  obtain ⟨root, ν, root₀, ν₀, left⟩ := irreducible_left_eigen Q irr
  obtain ⟨s, right, _, right₀, eigen⟩ := irreducible_left_eigen Qᵀ irr.transpose
  rw [Matrix.vecMul_transpose] at eigen
  have pairing : root * (ν.weight ⬝ᵥ right.weight) = s * (ν.weight ⬝ᵥ right.weight) := by
    have eq := (Matrix.dotProduct_mulVec ν.weight Q right.weight).symm
    simpa only [left, eigen, smul_dotProduct, dotProduct_smul, smul_eq_mul] using eq
  have overlap := dot_positive ν right.weight right₀
  have same := mul_right_cancel₀ overlap.ne' pairing
  subst s
  let r := (ν.weight ⬝ᵥ right.weight)⁻¹ • right.weight
  have rpos (i : X) : 0 < r i := mul_pos (inv_pos.mpr overlap) (right₀ i)
  have reigen : Q *ᵥ r = root • r := by
    unfold r
    rw [Matrix.mulVec_smul, eigen, smul_smul, smul_smul, mul_comm]
  refine ⟨root, ⟨ν, ν₀, r, rpos, left, reigen,
    fun v h => irreducible_left_eigenvector_simple Q irr ν ν₀ v root left h⟩, root₀, ?_⟩
  change ν.weight ⬝ᵥ r = 1
  rw [show r = (ν.weight ⬝ᵥ right.weight)⁻¹ • right.weight from rfl, dotProduct_smul,
    smul_eq_mul, inv_mul_cancel₀ overlap.ne']

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.mass_smul
#print axioms QBDMathlib.Ch04.dot_positive
#print axioms QBDMathlib.Ch04.qsd_iff_perron
#print axioms QBDMathlib.Ch04.irreducible_perron_data
```

**Verification Summary:**

The machine-checked proofs establish exact equivalence between quasi-stationary distributions and positive left Perron eigenvectors of finite substochastic matrices and construct irreducible Perron data directly. Infinite-state Markov chains remain outside this finite-matrix module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the Perron claims of **Perron Characterization of the QSD** <Ref id="4.7.2" label="§4.7.2" />.

### 4.7.2.3 Commentary: Stationarity and Active Communication {#4.7.2.3}

:::info[**Stationarity and Active Communication**]
:::

A quasi-stationary law is fixed after one transition conditioned on survival, following the finite-state Perron-Frobenius characterization of absorbing discrete-time Markov chains <Cite id="A.46" label="(Darroch & Seneta, 1965)" />. Before normalization the update loses mass and preserves the direction of the probability vector. The Perron eigenvalue records the retained fraction of mass from that law. Irreducibility gives a strictly positive eigenvector and makes that normalized choice unique in the finite active class.

The active set specifies what counts as killing. Its matrix records only transitions that stay inside the set, so the choice of set matters for both the eigenvector and the retained mass. In an application to timestamped graph dynamics, the matrix must be justified for the actual state variables. Establishing communication on that class is a separate premise of the application. Positivity of the right eigenvector also excludes a distinct eigenvalue for a conditioned probability.

---

### 4.7.3 Lemma: Geometric Lifetime from the QSD {#4.7.3}

:::info[**Geometric Lifetime from the QSD via Exit-Time Tail under a Quasi-Stationary Initial Law**]
:::

Let $\nu Q=\lambda\nu$ with $\nu\mathbf1=1$ and $0<\lambda<1$. The first exit time $\tau$ from the active set is geometric under $\nu$, with $\Pr_\nu(\tau>t)=\lambda^t$ for $t\ge0$ and $\mathbb E_\nu[\tau]=(1-\lambda)^{-1}$.

### 4.7.3.1 Proof: Geometric Lifetime from the QSD {#4.7.3.1}

:::tip[**Survival via Powers of the Killed Matrix**]
:::

**I. Domain and Objects**

The initial law is the normalized left Perron vector (**Geometric Lifetime from the QSD** <Ref id="4.7.3" label="§4.7.3" />) (**Perron Characterization of the QSD** <Ref id="4.7.2" label="§4.7.2" />).

**II. Survival Mass**

The active unnormalized law after $t$ steps is $\nu Q^t$. At $t=0$, $\nu Q^0=\nu=\lambda^0\nu$. If $\nu Q^t=\lambda^t\nu$, then

$$
\nu Q^{t+1}=(\nu Q^t)Q=(\lambda^t\nu)Q
=\lambda^t(\nu Q)=\lambda^{t+1}\nu .
$$

Thus the survival mass at every tick is $\Pr_\nu(\tau>t)=\nu Q^t\mathbf1=\lambda^t(\nu\mathbf1)=\lambda^t$.

**III. Mean Lifetime**

For integer $m\ge1$, $\min(\tau,m)=\sum_{t=0}^{m-1}\mathbf1_{\{\tau>t\}}$. The finite sum has expectation

$$
\mathbb E_\nu[\min(\tau,m)]
=\sum_{t=0}^{m-1}\Pr_\nu(\tau>t)
=\sum_{t=0}^{m-1}\lambda^t
=\frac{1-\lambda^m}{1-\lambda}.
$$

As $m\to\infty$, the left side tends to $\mathbb E_\nu[\tau]$ by monotone convergence, and $\lambda^m\to0$ because $0<\lambda<1$. Thus $\mathbb E_\nu[\tau]=1/(1-\lambda)$.

Q.E.D.

### 4.7.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#4.7.3.2}

:::note[**Lean 4 Encoding of Geometric Lifetime from the QSD via Exact Power Scaling**]
:::

Type-theoretic certification of the exact geometric survival law established in **Geometric Lifetime from the QSD** <Ref id="4.7.3" label="§4.7.3" /> proceeds via the following verification strategy:

1.  **Model:** Matrix powers of a finite killed transition kernel acting on a quasi-stationary distribution and survival-mass functionals represent absorption lifetimes.
2.  **Certified Claims:** The module certifies exact eigenvalue power scaling of the quasi-stationary vector, geometric decay of total survival mass, and the exact geometric lifetime law in **Geometric Lifetime from the QSD** <Ref id="4.7.3.1" label="§4.7.3.1" />.
3.  **Scope Boundary:** Exact geometric survival holds when initialized at a quasi-stationary distribution. Convergence from arbitrary initial distributions is certified in the next spectral module.

```lean
module

public import QBDMathlib.Ch04.L4_7_2_PerronCharacterizationQSD
public import Mathlib.Analysis.SpecificLimits.Basic

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

open Matrix Filter
open scoped Matrix Topology

variable {X : Type*} [Fintype X] [DecidableEq X]

theorem qsd_power (Q : Matrix X X ℝ) (p : X → ℝ) (root : ℝ)
    (eigen : p ᵥ* Q = root • p) (t : ℕ) : p ᵥ* Q ^ t = root ^ t • p :=
  left_eigen_power Q p root eigen t

theorem qsd_survival (Q : Matrix X X ℝ) (p : FiniteLaw X) (root : ℝ)
    (eigen : p.weight ᵥ* Q = root • p.weight) (t : ℕ) :
    mass (p.weight ᵥ* Q ^ t) = root ^ t := by
  rw [qsd_power Q p.weight root eigen, mass_smul, show mass p.weight = 1 from p.total, mul_one]

theorem geometric_lifetime_qsd (Q : Matrix X X ℝ) (p : FiniteLaw X) {root : ℝ}
    (eigen : p.weight ᵥ* Q = root • p.weight) (pos : 0 < root) (subunit : root < 1) :
    HasSum (fun t : ℕ => mass (p.weight ᵥ* Q ^ t)) (1 / (1 - root)) := by
  simp_rw [qsd_survival Q p root eigen]
  simpa [one_div] using hasSum_geometric_of_lt_one pos.le subunit

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.qsd_power
#print axioms QBDMathlib.Ch04.qsd_survival
#print axioms QBDMathlib.Ch04.geometric_lifetime_qsd
```

**Verification Summary:**

The machine-checked proofs confirm that evolving a quasi-stationary distribution under powers of a finite killed kernel scales the vector by exact powers of the Perron eigenvalue, yielding a strictly geometric absorption lifetime. Convergence from non-stationary initial laws is verified in the subsequent spectral module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the lifetime claims of **Geometric Lifetime from the QSD** <Ref id="4.7.3" label="§4.7.3" />.

### 4.7.3.3 Commentary: Lifetime from the Conditioned Law {#4.7.3.3}

:::info[**Lifetime from the Conditioned Law**]
:::

The geometric tail follows because the same law is recovered after every surviving step. Its surviving mass is multiplied by the Perron root each time. Summing this tail counts the expected number of ticks before the first exit, including the first attempted transition from the active set.

An arbitrary initial law can have a different short-time survival probability and a different lifetime expectation. The formula uses initialization in the quasi-stationary law and the specified killed matrix. If the conditioned law converges from another initial distribution, the same spectral data can describe its later survival behavior, with a prefactor determined by the initial law. That convergence uses the additional primitive-matrix hypothesis. For integer exit times the mean follows by summing the survival probabilities over all nonnegative ticks. For the triangle-active choice of the killed class, the initial graph is active and $\tau=\inf\{s\ge1:N_3(G_s)=0\}$. Thus $\{\tau>t\}=\bigcap_{s=0}^{t}\{N_3(G_s)>0\}$. This is the survival event used for the conditioned graph law in Chapter 5.

---

### 4.7.4 Lemma: Conditional Spectral Convergence {#4.7.4}

:::info[**Conditional Spectral Convergence via Exponential Conditional Convergence for a Primitive Killed Matrix**]
:::

Let $Q$ be primitive and finite with Perron root $\lambda>0$. For each initial law $\pi$ on the active set and every $\eta\in(0,1)$ larger than the ratio of the subdominant spectral radius to $\lambda$, the conditioned law satisfies $\|\pi Q^t/(\pi Q^t\mathbf1)-\nu\|_{\mathrm{TV}}\le C_\eta(\pi)\eta^t$.

### 4.7.4.1 Proof: Conditional Spectral Convergence {#4.7.4.1}

:::tip[**Conditional Spectral Convergence via Spectral Projection and Control of the Conditioning Denominator**]
:::

**I. Domain and Objects**

The positive Perron eigenvectors determine the limiting law (**Conditional Spectral Convergence** <Ref id="4.7.4" label="§4.7.4" />) (**Perron Characterization of the QSD** <Ref id="4.7.2" label="§4.7.2" />).

**II. Perron Projection and Remainder**

Normalize the positive right eigenvector by $\nu r=1$. The Perron projection is $r\nu$. The remaining Jordan blocks of $Q/\lambda$ have eigenvalues of modulus smaller than $\eta$. A block of size $m$ with eigenvalue $z$ contributes entries bounded by sums of $\binom{t}{j}|z|^{t-j}$ for $0\le j<m$. For $z\ne0$, dividing by $\eta^t$ bounds each term uniformly since $|z|/\eta<1$. For $z=0$, the block vanishes at $t\ge m$. Thus

$$
\pi Q^t/\lambda^t=(\pi r)\nu+e_t,\qquad
\|e_t\|_1\le A_\eta(\pi)\eta^t .
$$

**III. Normalization**

Write $b=\pi r>0$. Since $|e_t\mathbf1|\le\|e_t\|_1$, for sufficiently large $t$ the denominator $b+e_t\mathbf1$ is at least $b/2$. Subtracting $\nu$ gives

$$
\frac{\pi Q^t}{\pi Q^t\mathbf1}-\nu
=\frac{e_t-(e_t\mathbf1)\nu}{b+e_t\mathbf1}.
$$

The numerator has $\ell^1$ norm at most $2\|e_t\|_1$. Total variation is half that norm after division, so the error is at most $2A_\eta(\pi)\eta^t/b$. Every active state has a positive outgoing active transition under the stated hypotheses. The survival denominators are therefore positive at the finitely many earlier times, which are covered by increasing the constant.

Q.E.D.

### 4.7.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#4.7.4.2}

:::note[**Lean 4 Encoding of Conditional Spectral Convergence via Perron Projection Remainders**]
:::

Type-theoretic certification of the exponential conditioned convergence bounds established in **Conditional Spectral Convergence** <Ref id="4.7.4" label="§4.7.4" /> proceeds via the following verification strategy:

1.  **Model:** Rank-one Perron spectral projections, sub-dominant remainder powers, conditioned probability distributions, and total-variation distances represent convergence to quasi-stationarity.
2.  **Certified Claims:** The module certifies geometric decay of spectral remainders, exact power formulas for the Perron projection, uniform all-time conditioned total-variation bounds, and exponential matrix-power convergence rates in **Conditional Spectral Convergence** <Ref id="4.7.4.1" label="§4.7.4.1" />.
3.  **Scope Boundary:** Exponential convergence requires primitivity of the finite killed kernel so that the spectral remainder radius lies strictly below one. Periodic irreducible chains converge only in Cesàro mean.

```lean
module

public import QBDMathlib.Ch04.L4_7_2_PerronCharacterizationQSD
public import Mathlib.Analysis.Matrix.GelfandRadius
public import Mathlib.Analysis.SpecificLimits.Basic

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

open Matrix Filter
open scoped Matrix Matrix.Norms.Operator Topology

variable {X : Type*} [Fintype X] [DecidableEq X]

/-- The residual powers have the Gelfand rate in the matrix operator norm. -/
theorem spectral_remainder_rate (R : Matrix X X ℝ) {η : ℝ} (gap : gelfandRadius R < η) :
    ∃ C : ℝ, 0 < C ∧ ∀ t : ℕ, ‖R ^ t‖ ≤ C * η ^ t :=
  norm_pow_le_mul_pow_of_gelfandRadius_lt R gap

/-- A projection and an annihilating remainder give the positive-time power decomposition. -/
theorem perron_projection_power (P R : Matrix X X ℝ) (proj : P * P = P)
    (left : P * R = 0) (right : R * P = 0) (t : ℕ) :
    (P + R) ^ (t + 1) = P + R ^ (t + 1) := by
  induction t with
  | zero => simp
  | succ t ih =>
    have vanish : R ^ (t + 1) * P = 0 := by
      rw [pow_succ, Matrix.mul_assoc, right, mul_zero]
    rw [pow_succ, ih, add_mul, mul_add, mul_add, proj, left, vanish, zero_add, add_zero, ← pow_succ]

omit [DecidableEq X] in
/-- Conditioning divides out the leading mass; the TV error is controlled by the remainder. -/
theorem conditioned_remainder_bound (ν : FiniteLaw X) {b : ℝ} (b₀ : 0 < b)
    (e : X → ℝ) (small : (∑ x, |e x|) ≤ b / 2) :
    totalVariation (conditioned (fun x => b * ν.weight x + e x)) ν.weight ≤
      2 * (∑ x, |e x|) / b := by
  let d := ∑ x, e x
  have err : |d| ≤ ∑ x, |e x| := Finset.abs_sum_le_sum_abs _ _
  have dlow : b / 2 ≤ b + d := by linarith [neg_abs_le d]
  have pos : 0 < b + d := by linarith
  have normal : mass (fun x => b * ν.weight x + e x) = b + d := by
    simp [mass, Finset.sum_add_distrib, ← Finset.mul_sum, ν.total, d]
  have point (x : X) :
      conditioned (fun y => b * ν.weight y + e y) x - ν.weight x =
        (e x - ν.weight x * d) / (b + d) := by
    unfold conditioned
    rw [normal]
    field_simp; ring
  have triangle : (∑ x, |e x - ν.weight x * d|) ≤ 2 * (∑ x, |e x|) := by
    calc
      _ ≤ ∑ x, (|e x| + ν.weight x * |d|) := by
        apply Finset.sum_le_sum
        intro x _
        simpa [abs_mul, abs_of_nonneg (ν.nonneg x), sub_eq_add_neg] using
          abs_add_le (e x) (-(ν.weight x * d))
      _ = (∑ x, |e x|) + |d| := by
        rw [Finset.sum_add_distrib, ← Finset.sum_mul, ν.total, one_mul]
      _ ≤ _ := by linarith
  unfold totalVariation
  simp_rw [point, abs_div, abs_of_pos pos]
  rw [← Finset.sum_div]
  let E := ∑ x, |e x|
  have E₀ : 0 ≤ E := Finset.sum_nonneg (fun _ _ => abs_nonneg _)
  calc
    _ ≤ (2 * E / (b + d)) / 2 :=
      div_le_div_of_nonneg_right (div_le_div_of_nonneg_right triangle pos.le) (by norm_num)
    _ = E / (b + d) := by ring
    _ ≤ E / (b / 2) := div_le_div_of_nonneg_left E₀ (by positivity) dlow
    _ = _ := by ring

omit [DecidableEq X] in
theorem conditional_spectral_convergence (ν : FiniteLaw X) {b η : ℝ}
    (b₀ : 0 < b) (η₀ : 0 < η) (η₁ : η < 1) (e : ℕ → X → ℝ)
    (rate : ∃ A : ℝ, 0 ≤ A ∧ ∀ t, (∑ x, |e t x|) ≤ A * η ^ t) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ᶠ t : ℕ in atTop,
      totalVariation (conditioned (fun x => b * ν.weight x + e t x)) ν.weight ≤ C * η ^ t := by
  obtain ⟨A, nonneg, bound⟩ := rate
  have decay : Tendsto (fun t : ℕ => A * η ^ t) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one η₀.le η₁).const_mul A
  refine ⟨2 * A / b, by positivity, ?_⟩
  filter_upwards [decay.eventually_lt_const (show 0 < b / 2 by positivity)] with t small
  have normSmall : (∑ x, |e t x|) ≤ b / 2 := (bound t).trans small.le
  refine (conditioned_remainder_bound ν b₀ (e t) normSmall).trans ?_
  calc
    _ ≤ 2 * (A * η ^ t) / b :=
      div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left (bound t) (by norm_num)) b₀.le
    _ = _ := by ring

omit [DecidableEq X] in
theorem conditional_spectral_convergence_all_times (ν : FiniteLaw X) {b η : ℝ}
    (b₀ : 0 < b) (η₀ : 0 < η) (η₁ : η < 1) (e : ℕ → X → ℝ)
    (rate : ∃ A : ℝ, 0 ≤ A ∧ ∀ t, (∑ x, |e t x|) ≤ A * η ^ t) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ t : ℕ,
      totalVariation (conditioned (fun x => b * ν.weight x + e t x)) ν.weight ≤ C * η ^ t := by
  obtain ⟨C, C₀, eventuallyBound⟩ := conditional_spectral_convergence ν b₀ η₀ η₁ e rate
  obtain ⟨T, late⟩ := eventually_atTop.mp eventuallyBound
  let error := fun t => totalVariation (conditioned (fun x => b * ν.weight x + e t x)) ν.weight
  let early := ∑ t ∈ Finset.range T, error t / η ^ t
  have error₀ (t : ℕ) : 0 ≤ error t / η ^ t := by
    apply div_nonneg _ (pow_nonneg η₀.le _)
    exact div_nonneg (Finset.sum_nonneg (fun _ _ => abs_nonneg _)) (by norm_num)
  have early₀ : 0 ≤ early := Finset.sum_nonneg (fun t _ => error₀ t)
  refine ⟨C + early, add_nonneg C₀ early₀, fun t => ?_⟩
  have powerPos := pow_pos η₀ t
  by_cases past : T ≤ t
  · exact (late t past).trans (mul_le_mul_of_nonneg_right (le_add_of_nonneg_right early₀) powerPos.le)
  · have first : error t / η ^ t ≤ early := by
      unfold early
      exact Finset.single_le_sum (fun s _ => error₀ s) (Finset.mem_range.mpr (Nat.lt_of_not_ge past))
    exact (div_le_iff₀ powerPos).mp (first.trans (le_add_of_nonneg_left C₀))

/-- Exponential conditioned convergence for a normalized operator with its Perron projection. -/
theorem conditioned_matrix_power_rate (π ν : FiniteLaw X) (r : X → ℝ) (R : Matrix X X ℝ)
    (r₀ : ∀ x, 0 < r x) {η : ℝ} (η₀ : 0 < η) (η₁ : η < 1)
    (gap : gelfandRadius R < η)
    (proj : let P := Matrix.vecMulVec r ν.weight; P * P = P)
    (left : Matrix.vecMulVec r ν.weight * R = 0)
    (right : R * Matrix.vecMulVec r ν.weight = 0) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ t : ℕ,
      totalVariation (conditioned (π.weight ᵥ* (Matrix.vecMulVec r ν.weight + R) ^ (t + 1)))
        ν.weight ≤ C * η ^ t := by
  obtain ⟨D, D₀, powers⟩ := spectral_remainder_rate R gap
  let e := fun t : ℕ => π.weight ᵥ* R ^ (t + 1)
  have rate : ∃ A : ℝ, 0 ≤ A ∧ ∀ t, (∑ x, |e t x|) ≤ A * η ^ t := by
    refine ⟨(Fintype.card X : ℝ) * D * η, by positivity, fun t => ?_⟩
    have point (x : X) : |e t x| ≤ D * η ^ (t + 1) := by
      calc
        |e t x| ≤ ∑ i, |π.weight i * (R ^ (t + 1)) i x| :=
          Finset.abs_sum_le_sum_abs _ _
        _ ≤ ∑ i, π.weight i * (D * η ^ (t + 1)) := by
          apply Finset.sum_le_sum
          intro i _
          rw [abs_mul, abs_of_nonneg (π.nonneg i), ← Real.norm_eq_abs]
          exact mul_le_mul_of_nonneg_left
            ((Matrix.norm_apply_le_linfty_opNorm _ i x).trans (powers (t + 1))) (π.nonneg i)
        _ = _ := by rw [← Finset.sum_mul, π.total, one_mul]
    calc
      _ ≤ ∑ _x : X, D * η ^ (t + 1) := Finset.sum_le_sum (fun x _ => point x)
      _ = _ := by simp [pow_succ]; ring
  obtain ⟨C, C₀, bound⟩ := conditional_spectral_convergence_all_times ν
    (dot_positive π r r₀) η₀ η₁ e rate
  refine ⟨C, C₀, fun t => ?_⟩
  rw [perron_projection_power _ _ proj left right, Matrix.vecMul_add, Matrix.vecMul_vecMulVec]
  exact bound t
end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.spectral_remainder_rate
#print axioms QBDMathlib.Ch04.perron_projection_power
#print axioms QBDMathlib.Ch04.conditioned_remainder_bound
#print axioms QBDMathlib.Ch04.conditional_spectral_convergence_all_times
#print axioms QBDMathlib.Ch04.conditioned_matrix_power_rate
```

**Verification Summary:**

The machine-checked proofs decompose powers of a primitive killed kernel into the rank-one Perron projection plus a contracting spectral remainder, certifying uniform all-time exponential total-variation convergence of conditioned distributions. Periodic chains remain outside the primitive spectral-gap hypothesis. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the convergence claims of **Conditional Spectral Convergence** <Ref id="4.7.4" label="§4.7.4" />.

### 4.7.4.3 Commentary: Spectral Remainders under Conditioning {#4.7.4.3}

:::info[**Spectral Remainders under Conditioning**]
:::

The unnormalized active mass tends to zero when the Perron root is below one. Comparing it directly to a normalized probability obscures the rate of convergence. Factoring out the common leading power exposes a positive limiting denominator and a remainder controlled by the smaller spectral modes of the normalized matrix.

A defective subdominant eigenvalue can multiply its decay by a polynomial in the tick count. Choosing a decay ratio strictly above the subdominant ratio absorbs that factor. A nilpotent block instead vanishes after finitely many powers. This is a temporal mixing estimate for the finite primitive killed class, with the constants and decay rate tied to its actual spectrum. The normalization estimate uses the positive overlap between the initial probability and the right Perron eigenvector.

---

### 4.7.5 Proof: Finite-Kernel Quasi-Stationarity {#4.7.5}

:::tip[**Finite-Kernel Quasi-Stationarity via Assembly of the Conditioned Kernel Identities**]
:::

**I. Domain and Objects**

The stated theorem assumes irreducibility and a Perron root in the open unit interval (**Finite-Kernel Quasi-Stationarity** <Ref id="4.7.1" label="§4.7.1" />) (**Finite-Horizon Height Bound** <Ref id="4.6.7" label="§4.6.7" />).

**II. Conditioned Stationarity**

Irreducibility gives a unique normalized positive left eigenvector, and the conditioned update fixes it (**Perron Characterization of the QSD** <Ref id="4.7.2" label="§4.7.2" />).

**III. Exit Time and Convergence**

The left eigenvector gives survival mass $\lambda^t$ and its sum gives the mean lifetime (**Geometric Lifetime from the QSD** <Ref id="4.7.3" label="§4.7.3" />). If the matrix is primitive, its subdominant spectral radius is strictly below $\lambda$. A ratio $\eta$ strictly between the normalized radius and one therefore gives exponential convergence (**Conditional Spectral Convergence** <Ref id="4.7.4" label="§4.7.4" />).

Q.E.D.

### 4.7.5.1 Example: Alternating Survivors at Fixed Exit Risk {#4.7.5.1}

:::tip[**Identical Survival Tails with Convergence and Periodic Alternation**]
:::

**I. Two Active States**

Take active states $a,b$ and one absorbing exit. From either active state the exit probability per tick is $1/4$. Let the remaining mass follow the rows of the active matrix

$$
Q=\tfrac34\begin{pmatrix}3/4&1/4\\1/4&3/4\end{pmatrix}.
$$

Every entry is positive. Both column sums equal $3/4$, so the uniform row $\nu=(1/2,1/2)$ satisfies $\nu Q=(3/4)\nu$. Conditioning on survival restores $\nu$ (**Finite-Kernel Quasi-Stationarity** <Ref id="4.7.1" label="§4.7.1" />).

**II. Survival from a Single State**

Start at $a$ and let $T$ be the first exit tick. The common row sum gives the survival tail and mean directly.

$$
\Pr_a(T>n)=(3/4)^n,\qquad
\mathbb E_a T=\sum_{n=0}^{\infty}(3/4)^n=4.
$$

Write $p_n$ for the conditional probability of $a$ given survival through tick $n$. Dividing out the survival factor gives $p_{n+1}=3p_n/4+(1-p_n)/4$. Each tick halves the distance from equilibrium, so $p_n=1/2+2^{-(n+1)}$.

**III. Forced Alternation**

Keep the exit probability fixed and send every survivor to the other state. The new matrix remains irreducible and preserves the same quasi-stationary law.

$$
Q'=\tfrac34\begin{pmatrix}0&1\\1&0\end{pmatrix},
\qquad (Q')^2=\tfrac9{16}I.
$$

The survival tail and mean stay unchanged. From $a$ the conditioned probability of $a$ now alternates between one and zero. No power has all entries positive, and the conditioned law fails to converge despite the unchanged exit risk.

### 4.7.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#4.7.5.2}

:::note[**Lean 4 Encoding of Finite-Kernel Quasi-Stationarity via Irreducible Perron and Primitive Spectral Assembly**]
:::

Type-theoretic certification of the complete quasi-stationarity and conditioned convergence synthesis established in **Finite-Kernel Quasi-Stationarity** <Ref id="4.7.1" label="§4.7.1" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports the certified Perron-characterization, geometric-lifetime, and conditional-spectral-convergence modules together with irreducible Perron existence and primitive spectral-gap constructions.
2.  **Certified Claims:** The module certifies existence and uniqueness of the quasi-stationary distribution for irreducible killed kernels, exact geometric survival lifetimes, and exponential all-time conditioned total-variation convergence for primitive killed kernels in **Finite-Kernel Quasi-Stationarity** <Ref id="4.7.5" label="§4.7.5" />.
3.  **Scope Boundary:** The certificate assumes a finite active state space with irreducible or primitive killed transition matrix. Infinite-state or non-autonomous time-varying kernels remain outside this finite-matrix assembly.

```lean
module

public import QBDMathlib.Ch04.L4_7_2_PerronCharacterizationQSD
public import QBDMathlib.Ch04.L4_7_3_GeometricLifetimeQSD
public import QBDMathlib.Ch04.L4_7_4_ConditionalSpectralConvergence
public import QBDMathlib.Ch04.PrimitiveSpectralGap

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

open Matrix Filter
open scoped Matrix Matrix.Norms.Operator Topology

theorem finite_kernel_quasi_stationarity {X : Type*} [Fintype X] [DecidableEq X]
    (Q : Matrix X X ℝ) {root : ℝ} (positive : 0 < root) (subunit : root < 1)
    (data : PerronData Q root) :
    (∀ p : FiniteLaw X, QuasiStationary Q p ↔ p.weight = data.left.weight) ∧
    (∀ t : ℕ, mass (data.left.weight ᵥ* Q ^ t) = root ^ t) ∧
    HasSum (fun t : ℕ => mass (data.left.weight ᵥ* Q ^ t)) (1 / (1 - root)) :=
  ⟨qsd_iff_perron Q positive data, qsd_survival Q data.left root data.left_eigen,
    geometric_lifetime_qsd Q data.left data.left_eigen positive subunit⟩

/-- An irreducible finite active class with a leaking row has a unique QSD
and a geometric survival tail at a root strictly below one. -/
theorem irreducible_killed_kernel_qsd {X : Type*} [Fintype X] [Nonempty X] [DecidableEq X]
    (Q : Matrix X X ℝ) (irr : Q.IsIrreducible)
    (substochastic : ∀ i, (∑ j, Q i j) ≤ 1) (leaks : ∃ i, (∑ j, Q i j) < 1) :
    ∃ (root : ℝ) (data : PerronData Q root), 0 < root ∧ root < 1 ∧
      gelfandRadius Q = root ∧
      data.left.weight ⬝ᵥ data.right = 1 ∧
      (∀ p : FiniteLaw X, QuasiStationary Q p ↔ p.weight = data.left.weight) ∧
      (∀ t : ℕ, mass (data.left.weight ᵥ* Q ^ t) = root ^ t) ∧
      HasSum (fun t : ℕ => mass (data.left.weight ᵥ* Q ^ t)) (1 / (1 - root)) := by
  obtain ⟨root, data, root₀, normalized⟩ := irreducible_perron_data Q irr
  let ν := data.left
  obtain ⟨i, hLeak⟩ := leaks
  have row : mass (ν.weight ᵥ* Q) = ∑ i, ν.weight i * ∑ j, Q i j := by
    simp only [mass, Matrix.vecMul, dotProduct]
    rw [Finset.sum_comm]
    simp_rw [← Finset.mul_sum]
  have rootMass : mass (ν.weight ᵥ* Q) = root := by
    rw [show ν.weight ᵥ* Q = root • ν.weight from data.left_eigen,
      mass_smul, show mass ν.weight = 1 from ν.total, mul_one]
  have root₁ : root < 1 := by
    rw [← rootMass, row, ← ν.total]
    apply Finset.sum_lt_sum
    · intro j _
      simpa only [mul_one] using mul_le_mul_of_nonneg_left (substochastic j) (ν.nonneg j)
    · exact ⟨i, Finset.mem_univ i, by
        simpa only [mul_one] using mul_lt_mul_of_pos_left hLeak (data.left_pos i)⟩
  obtain ⟨characterize, survival, lifetime⟩ :=
    finite_kernel_quasi_stationarity Q root₀ root₁ data
  exact ⟨root, data, root₀, root₁,
    gelfand_radius_of_positive_right_eigenvector Q data.right root₀ irr.nonneg
      data.right_pos data.right_eigen, normalized, characterize, survival, lifetime⟩

theorem finite_kernel_conditioned_rate {X : Type*} [Fintype X] [DecidableEq X]
    (Q : Matrix X X ℝ) (π : FiniteLaw X) {root η : ℝ} (root₀ : 0 < root)
    (data : PerronData Q root) (normalized : data.left.weight ⬝ᵥ data.right = 1)
    (η₀ : 0 < η) (η₁ : η < 1)
    (gap : gelfandRadius (root⁻¹ • Q - Matrix.vecMulVec data.right data.left.weight) < η) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ t : ℕ,
      totalVariation (conditioned (π.weight ᵥ* Q ^ t)) data.left.weight ≤ C * η ^ t := by
  let P := Matrix.vecMulVec data.right data.left.weight
  let A := root⁻¹ • Q
  let R := A - P
  have proj : P * P = P := by
    unfold P
    rw [Matrix.vecMulVec_mul_vecMulVec, normalized, one_smul]
  have leftFixed : data.left.weight ᵥ* A = data.left.weight := by
    unfold A
    rw [Matrix.vecMul_smul, data.left_eigen, smul_smul, inv_mul_cancel₀ root₀.ne', one_smul]
  have rightFixed : A *ᵥ data.right = data.right := by
    unfold A
    rw [Matrix.smul_mulVec, data.right_eigen, smul_smul, inv_mul_cancel₀ root₀.ne', one_smul]
  have left : P * R = 0 := by
    rw [show R = A - P from rfl, mul_sub, proj]
    change Matrix.vecMulVec data.right data.left.weight * A - P = 0
    rw [Matrix.vecMulVec_mul, leftFixed, sub_self]
  have right : R * P = 0 := by
    rw [show R = A - P from rfl, sub_mul, proj]
    change A * Matrix.vecMulVec data.right data.left.weight - P = 0
    rw [Matrix.mul_vecMulVec, rightFixed, sub_self]
  obtain ⟨D, D₀, decay⟩ := conditioned_matrix_power_rate π data.left data.right R data.right_pos
    η₀ η₁ gap proj left right
  have decomp : P + R = A := by dsimp [R]; abel
  have noScaling (t : ℕ) :
      conditioned (π.weight ᵥ* A ^ t) = conditioned (π.weight ᵥ* Q ^ t) := by
    unfold A
    rw [smul_pow, Matrix.vecMul_smul]
    funext x
    rw [conditioned, conditioned, mass_smul]
    simp only [Pi.smul_apply, smul_eq_mul]
    exact mul_div_mul_left _ _ (pow_ne_zero _ (inv_ne_zero root₀.ne'))
  let initial := totalVariation π.weight data.left.weight
  have initial₀ : 0 ≤ initial :=
    div_nonneg (Finset.sum_nonneg (fun _ _ => abs_nonneg _)) (by norm_num)
  refine ⟨max initial (D / η), initial₀.trans (le_max_left _ _), fun t => ?_⟩
  cases t with
  | zero =>
    have fixed : conditioned π.weight = π.weight := by
      funext x
      simp only [conditioned, show mass π.weight = 1 from π.total, div_one]
    rw [pow_zero, Matrix.vecMul_one, fixed, pow_zero, mul_one]
    exact le_max_left _ _
  | succ t =>
    have atT := decay t
    change totalVariation (conditioned (π.weight ᵥ* (P + R) ^ (t + 1))) data.left.weight ≤ _ at atT
    rw [decomp, noScaling] at atT
    refine atT.trans ?_
    calc
      _ = (D / η) * η ^ (t + 1) := by rw [pow_succ]; field_simp
      _ ≤ _ := mul_le_mul_of_nonneg_right (le_max_right _ _) (pow_nonneg η₀.le _)

theorem primitive_killed_kernel_exponential {X : Type*} [Fintype X] [Nonempty X] [DecidableEq X]
    (Q : Matrix X X ℝ) (primitive : Q.IsPrimitive) (π : FiniteLaw X)
    {root : ℝ} (root₀ : 0 < root) (data : PerronData Q root)
    (normalized : data.left.weight ⬝ᵥ data.right = 1) :
    ∃ η : ℝ, 0 < η ∧ η < 1 ∧ ∃ C : ℝ, 0 ≤ C ∧ ∀ t : ℕ,
      totalVariation (conditioned (π.weight ᵥ* Q ^ t)) data.left.weight ≤ C * η ^ t := by
  let A := root⁻¹ • Q
  let P := Matrix.vecMulVec data.right data.left.weight
  have scaled : A.IsPrimitive := by
    constructor
    · intro i j
      exact mul_nonneg (inv_nonneg.mpr root₀.le) (primitive.nonneg i j)
    · obtain ⟨k, hk, positive⟩ := primitive.exists_pos_pow
      refine ⟨k, hk, fun i j => ?_⟩
      unfold A
      rw [smul_pow]
      exact mul_pos (pow_pos (inv_pos.mpr root₀) _) (positive i j)
  have fixedRight : A *ᵥ data.right = data.right := by
    unfold A
    rw [Matrix.smul_mulVec, data.right_eigen, smul_smul, inv_mul_cancel₀ root₀.ne', one_smul]
  have fixedLeft : data.left.weight ᵥ* A = data.left.weight := by
    unfold A
    rw [Matrix.vecMul_smul, data.left_eigen, smul_smul, inv_mul_cancel₀ root₀.ne', one_smul]
  have p₀ (i j : X) : 0 ≤ P i j := mul_nonneg (data.right_pos i).le (data.left.nonneg j)
  have pFixed : P *ᵥ data.right = data.right := by
    unfold P
    rw [Matrix.vecMulVec_mulVec, normalized, MulOpposite.op_one, one_smul]
  have proj : P * P = P := by
    unfold P
    rw [Matrix.vecMulVec_mul_vecMulVec, normalized, one_smul]
  have left : P * A = P := by unfold P; rw [Matrix.vecMulVec_mul, fixedLeft]
  have right : A * P = P := by unfold P; rw [Matrix.mul_vecMulVec, fixedRight]
  obtain ⟨η, over, subunit⟩ := exists_between
    (primitive_perron_remainder_lt_one A P scaled data.right data.right_pos fixedRight
      p₀ pFixed proj left right)
  have η₀ := (gelfandRadius_nonneg (A - P)).trans_lt over
  exact ⟨η, η₀, subunit, finite_kernel_conditioned_rate Q π root₀ data normalized η₀ subunit over⟩

theorem primitive_killed_kernel_quasi_stationarity {X : Type*}
    [Fintype X] [Nonempty X] [DecidableEq X] (Q : Matrix X X ℝ) (primitive : Q.IsPrimitive)
    (substochastic : ∀ i, (∑ j, Q i j) ≤ 1) (leaks : ∃ i, (∑ j, Q i j) < 1) :
    ∃ (root : ℝ) (data : PerronData Q root), 0 < root ∧ root < 1 ∧
      gelfandRadius Q = root ∧ QuasiStationary Q data.left ∧
      (∀ π : FiniteLaw X, QuasiStationary Q π → π.weight = data.left.weight) ∧
      HasSum (fun t : ℕ => mass (data.left.weight ᵥ* Q ^ t)) (1 / (1 - root)) ∧
      (∀ π : FiniteLaw X, ∃ η : ℝ, 0 < η ∧ η < 1 ∧ ∃ C : ℝ, 0 ≤ C ∧ ∀ t : ℕ,
        totalVariation (conditioned (π.weight ᵥ* Q ^ t)) data.left.weight ≤ C * η ^ t) := by
  obtain ⟨root, data, pos, small, radius, normalized, characterize, _, lifetime⟩ :=
    irreducible_killed_kernel_qsd Q primitive.isIrreducible substochastic leaks
  exact ⟨root, data, pos, small, radius, (characterize data.left).mpr rfl,
    fun π h => (characterize π).mp h, lifetime,
    fun π => primitive_killed_kernel_exponential Q primitive π pos data normalized⟩

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.finite_kernel_quasi_stationarity
#print axioms QBDMathlib.Ch04.irreducible_killed_kernel_qsd
#print axioms QBDMathlib.Ch04.finite_kernel_conditioned_rate
#print axioms QBDMathlib.Ch04.primitive_killed_kernel_exponential
#print axioms QBDMathlib.Ch04.primitive_killed_kernel_quasi_stationarity
```

**Verification Summary:**

The machine-checked proofs assemble Perron existence, exact geometric lifetimes, and primitive spectral-gap contraction into closed theorems certifying quasi-stationarity and exponential conditioned convergence for finite killed kernels. Infinite-state and time-inhomogeneous chains remain outside this finite-matrix assembly. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the logical synthesis of **Finite-Kernel Quasi-Stationarity** <Ref id="4.7.5" label="§4.7.5" />.

---

### 4.7.Z Implications and Synthesis {#4.7.Z}

:::note[**Conditioned Active Dynamics**]
:::

A finite killed matrix with the stated irreducibility and Perron root has a unique quasi-stationary distribution (**Perron Characterization of the QSD** <Ref id="4.7.2" label="§4.7.2" />). The lifetime has a geometric survival tail (**Geometric Lifetime from the QSD** <Ref id="4.7.3" label="§4.7.3" />). Primitivity gives convergence of the conditioned law (**Conditional Spectral Convergence** <Ref id="4.7.4" label="§4.7.4" />).

The active snapshot includes its heights. A finite-horizon bound is available for the unpumped tick (**Finite-Horizon Height Bound** <Ref id="4.6.7" label="§4.6.7" />), and a finite relative-height quotient follows under a preserved span bound. The long-time active class and its communication structure require evidence from the transition rule.

A driven kernel uses a different outcome law. On a finite driven class, irreducibility gives a unique stationary law and aperiodicity gives convergence. Relating that law to a scalar mean-field equilibrium requires a separate microscopic correspondence. These distinctions enter the synthesis of the evolution model.

---

## 4.8 Formal Synthesis {#4.8}

:::note[**End of Chapter 4**]
:::

Life breathes into the static frame, assembling the complete runtime for the relational engine. The **Internal Causal Category** and **Historical Category** provide a rigorous syntax for evolution, ensuring that every update is a valid morphism that preserves causal structure. By equipping the graph with "Awareness" via the product (coreader) comonad, the system gains the capacity to self-diagnose topological defects and guide its own growth without the need for an external observer.

Crucially, the information-theoretic constitutive coordinates ground this engine. Establishing the bit-to-nat information modulus $\beta_c = \ln 2$ (under which any auxiliary temperature $T > 0$ cancels identically in the purely entropic baseline) together with the catalytic and friction coordinates tunes the system to a self-regulating regime where information creation is barrierless while local density remains bounded. The **Evolution Operator $\mathcal{U}$** functions as a biased pump, cycling through awareness, proposal, symmetric merge, and deletion purge to drive the system forward. The thermodynamic arrow of time emerges here as the nondecreasing trajectory entropy and relative-entropy contraction of the stochastic kernel.

This runtime transforms the static tree into a living, breathing process. However, the question remains: what happens when this engine runs for billions of ticks? Does it produce a chaotic mess, or does it settle into a recognizable shape? We turn to **Chapter 5**, where the master equation supplies a conditional density model and the geometric limit has separate premises.

---

### Table of Symbols

| Symbol | Description | Context / First Used |
| :--- | :--- | :--- |
| $\mathbf{Caus}_t$ | Internal Causal Category (Path Category) | [§4.1.1](/monograph/rules/dynamics/4.1/#4.1.1) |
| $\mathbf{Hist}$ | Global Historical Category (Embeddings) | [§4.1.2](/monograph/rules/dynamics/4.1/#4.1.2) |
| $\mathbf{AnnCG}$ | Category of Annotated Causal Graphs | [§4.3.1](/monograph/rules/dynamics/4.3/#4.3.1) |
| $s_X$ | Freshly computed syndrome map ($\sigma_{G_X}$) | [§4.3.1](/monograph/rules/dynamics/4.3/#4.3.1) |
| $R_T$ | Awareness Endofunctor | [§4.3.2](/monograph/rules/dynamics/4.3/#4.3.2) |
| $\epsilon$ | Counit (Context Extraction) | [§4.3.3](/monograph/rules/dynamics/4.3/#4.3.3) |
| $\delta$ | Comultiplication (Meta-Check) | [§4.3.4](/monograph/rules/dynamics/4.3/#4.3.4) |
| $\beta_c$ | Base-Conversion Modulus ($\ln 2$, relating bits to nats) | [§4.4.2](/monograph/rules/dynamics/4.4/#4.4.2) |
| $\Delta S_{\mathrm{close}}$ | Entropy of Closure ($\ln 2$) | [§4.4.3](/monograph/rules/dynamics/4.4/#4.4.3) |
| $\varepsilon_0$ | Microscopic Channel Self-Energy ($\frac{\ln 2}{3} \approx 0.231049$) | [§4.4.4](/monograph/rules/dynamics/4.4/#4.4.4) |
| $\Lambda_0$ | Simplicial Permittivity / Cosmological Vacuum Drive ($2^{-6} = 0.015625$) | [§4.4.5](/monograph/rules/dynamics/4.4/#4.4.5) |
| $\lambda_0$ | Catalytic Defect Relaxation Generator ($e-1 \approx 1.7183$) | [§4.4.6.1](/monograph/rules/dynamics/4.4/#4.4.6.1) |
| $\mu_0$ | Modular S-Duality Friction Coefficient ($1/\sqrt{2\pi} \approx 0.3989$) | [§4.4.7](/monograph/rules/dynamics/4.4/#4.4.7) |
| $\mathcal{R}$ | Universal Constructor (Rewrite Rule) | [§4.5.1](/monograph/rules/dynamics/4.5/#4.5.1) |
| $\tau_{\mathrm{homeo}}$ | Operational Homeostatic Stopping Time | [§4.5.1.1](/monograph/rules/dynamics/4.5/#4.5.1.1) |
| $\chi_{\mathrm{add}}(s_a), \chi_{\mathrm{del}}(s_c)$ | Mode-separated Catalytic Tension Factors | [§4.5.2](/monograph/rules/dynamics/4.5/#4.5.2) |
| $P_{\mathrm{acc}}$ | Addition Proposal Probability | [§4.5.3](/monograph/rules/dynamics/4.5/#4.5.3) |
| $P_{\mathrm{del}}$ | Deletion Proposal Probability | [§4.5.4](/monograph/rules/dynamics/4.5/#4.5.4) |
| $\mathbb{P}_{\text{acc,thermo}}$ | Base Thermodynamic Acceptance Probability (Addition) | [§4.5.6](/monograph/rules/dynamics/4.5/#4.5.6) |
| $T_c$ | Auxiliary energy-scale normalization ($\ln 2$) | [§4.5.6.1](/monograph/rules/dynamics/4.5/#4.5.6.1) |
| $\mathbb{P}_{\text{del,thermo}}$ | Base Thermodynamic Deletion Probability | [§4.5.7](/monograph/rules/dynamics/4.5/#4.5.7) |
| $\mathcal{U}(G, \xi)$ | Four-stage Evolution Operator on snapshot $G$ and realization $\xi$ | [§4.6.1](/monograph/rules/dynamics/4.6/#4.6.1) |
| $\mathcal{A}(G)$ | Enumerated legal 2-path addition sites | [§4.6.1](/monograph/rules/dynamics/4.6/#4.6.1) |
| $s_G(v)$ | Directed 3-cycle incidence count at vertex $v$ | [§4.6.1](/monograph/rules/dynamics/4.6/#4.6.1) |
| $p_a, q_c$ | Mode-separated addition and triangle-deletion trial probabilities | [§4.6.1](/monograph/rules/dynamics/4.6/#4.6.1) |
| $B_{\mathrm{filt}}$ | Reciprocal-filtered accepted addition edge set | [§4.6.1](/monograph/rules/dynamics/4.6/#4.6.1) |
| $D$ | Aggregated deleted edge set excised after merge | [§4.6.1](/monograph/rules/dynamics/4.6/#4.6.1) |
| $\Pr(\xi \mid G), K(G, G')$ | Realization probability law and Markov graph transition kernel | [§4.6.3](/monograph/rules/dynamics/4.6/#4.6.3) |
| $D_{\mathrm{KL}}(p \parallel q)$ | Finite Kullback-Leibler relative entropy | [§4.6.4](/monograph/rules/dynamics/4.6/#4.6.4) |
| $H_{\max}(t)$ | Maximum active edge causal height at logical tick $t$ | [§4.6.7.1](/monograph/rules/dynamics/4.6/#4.6.7.1) |
| $\nu$ | Unique quasi-stationary distribution (normalized left Perron eigenvector) | [§4.7.2](/monograph/rules/dynamics/4.7/#4.7.2) |

{/* LEAN-LIBRARY-DEPENDENCIES:START */}

---

### Lean Library Dependencies

The following `QBD` and `QBDMathlib` modules are transitively imported by this chapter's Lean 4 formalizations and are not already printed in full in earlier subsections of this chapter.

#### `QBD.Core.Graph` (`code/lean/QBD/Core/Graph.lean`)

```lean
module

@[expose] public section

namespace QBD

universe u

/-- An ordered pair of vertices. -/
abbrev Edge (V : Type u) := V × V

/-- A directed graph on the vertex type `V`. -/
structure DiGraph (V : Type u) where
  Adj : V → V → Prop

/-- A Boolean adjacency table on a fixed finite vertex set. -/
abbrev FinDiGraph (n : Nat) := Edge (Fin n) → Bool

def FinDiGraph.toDiGraph {n : Nat} (G : FinDiGraph n) : DiGraph (Fin n) :=
  ⟨fun u v => G (u, v) = true⟩

def DiGraph.HasEdge {V : Type u} (G : DiGraph V) (e : Edge V) : Prop := G.Adj e.1 e.2

def DiGraph.Bipartite {V : Type u} (G : DiGraph V) : Prop :=
  ∃ side : V → Bool, ∀ ⦃u v⦄, G.Adj u v → side u ≠ side v

def DiGraph.TwoPath {V : Type u} (G : DiGraph V) (v w u : V) : Prop :=
  v ≠ w ∧ w ≠ u ∧ v ≠ u ∧ G.Adj v w ∧ G.Adj w u

def DiGraph.TwoCycle {V : Type u} (G : DiGraph V) (u v : V) : Prop :=
  u ≠ v ∧ G.Adj u v ∧ G.Adj v u

def DiGraph.ThreeCycle {V : Type u} (G : DiGraph V) (v w u : V) : Prop :=
  G.TwoPath v w u ∧ G.Adj u v

/-- Nonempty directed reachability for an arbitrary relation. -/
inductive Reachable {V : Type u} (adj : V → V → Prop) : V → V → Prop where
  | single {u v} : adj u v → Reachable adj u v
  | tail {u v w} : Reachable adj u v → adj v w → Reachable adj u w

/-- No nonempty directed walk returns to its start. -/
def DiGraph.DAG {V : Type u} (G : DiGraph V) : Prop :=
  ∀ v, ¬ Reachable G.Adj v v

/-- The active adjacency excludes self-edges and opposite orientations. -/
def CausalAdjacency {n : Nat} (G : FinDiGraph n) : Prop :=
  (∀ x, G (x, x) = false) ∧ (∀ u v, G (u, v) = true → G (v, u) = false)

/-- The ordered pairs of different vertices. -/
structure OffDiagonal (N : Nat) where
  source : Fin N
  target : Fin N
  different : target ≠ source

abbrev LoopFreeAdjacency (N : Nat) := OffDiagonal N → Bool

def OffDiagonal.reverse {N : Nat} (edge : OffDiagonal N) : OffDiagonal N :=
  ⟨edge.target, edge.source, Ne.symm edge.different⟩

/-- Replace a single coordinate of a function. -/
def updateAt {α : Type u} {β : Type v} [DecidableEq α]
    (f : α → β) (key : α) (value : β) : α → β :=
  fun x => if x = key then value else f x

-- The incoming neighbors of a vertex in ambient vertex order.
def inNeighbors {N : Nat} (G : FinDiGraph N) (x : Fin N) : List (Fin N) :=
  (List.finRange N).filter (fun y => G (y, x))

-- The outgoing neighbors of a vertex in ambient vertex order.
def outNeighbors {N : Nat} (G : FinDiGraph N) (x : Fin N) : List (Fin N) :=
  (List.finRange N).filter (fun y => G (x, y))

-- Incoming degree counts the sources of present incoming edges.
def d_in {N : Nat} (G : FinDiGraph N) (x : Fin N) : Nat := (inNeighbors G x).length

-- Outgoing degree counts the targets of present outgoing edges.
def d_out {N : Nat} (G : FinDiGraph N) (x : Fin N) : Nat := (outNeighbors G x).length

-- Total incidence degree is the sum of the incoming and outgoing degrees.
def d_tot {N : Nat} (G : FinDiGraph N) (x : Fin N) : Nat := d_in G x + d_out G x

-- An active vertex has positive total incidence degree.
def V_act {N : Nat} (G : FinDiGraph N) (x : Fin N) : Prop := 0 < d_tot G x

end QBD
```

#### `QBD.Core.Walk` (`code/lean/QBD/Core/Walk.lean`)

```lean
module

public import QBD.Core.Graph

@[expose] public section

namespace QBD

universe u

theorem Reachable.trans {V : Type u} {adj : V → V → Prop} {a b c : V}
    (first : Reachable adj a b) (second : Reachable adj b c) : Reachable adj a c := by
  induction second with
  | single step => exact .tail first step
  | tail _ step ih => exact .tail ih step

/-- A directed walk, including the length-zero walk at any vertex. -/
inductive Walk {V : Type u} (G : DiGraph V) : V → V → Type u where
  | nil (v : V) : Walk G v v
  | cons {u v w : V} : G.Adj u v → Walk G v w → Walk G u w

namespace Walk

variable {V : Type u} {G : DiGraph V} {u v w : V}

def length : {a b : V} → Walk G a b → Nat
  | _, _, .nil _ => 0
  | _, _, .cons _ rest => rest.length + 1

def vertices : {a b : V} → Walk G a b → List V
  | _, _, .nil x => [x]
  | x, _, .cons _ rest => x :: rest.vertices

def edges : {a b : V} → Walk G a b → List (Edge V)
  | _, _, .nil _ => []
  | x, _, @cons _ _ _ y _ _ rest => (x, y) :: rest.edges

theorem edge_adj (path : Walk G u v) {e : Edge V} (member : e ∈ path.edges) :
    G.Adj e.1 e.2 := by
  induction path with
  | nil => simp [edges] at member
  | cons step rest ih =>
    rcases List.mem_cons.mp member with rfl | tail
    · exact step
    · exact ih tail

theorem length_edges (path : Walk G u v) : path.edges.length = path.length := by
  induction path with
  | nil => rfl
  | cons step rest ih => simp [edges, length, ih]

def append : {a b c : V} → Walk G a b → Walk G b c → Walk G a c
  | _, _, _, .nil _, second => second
  | _, _, _, .cons step rest, second => .cons step (rest.append second)

theorem length_append (first : Walk G u v) (second : Walk G v w) :
    (first.append second).length = first.length + second.length := by
  induction first with
  | nil => simp [append, length]
  | cons step rest ih => simp only [append, length, ih]; omega

def snoc (p : Walk G u v) (step : G.Adj v w) : Walk G u w :=
  p.append (.cons step (.nil w))

@[simp] theorem length_snoc (p : Walk G u v) (step : G.Adj v w) :
    (p.snoc step).length = p.length + 1 := by simp [snoc, length_append, length]

theorem vertices_length (p : Walk G u v) : p.vertices.length = p.length + 1 := by
  induction p with
  | nil => rfl
  | cons _ _ ih => simp [vertices, length, ih]

theorem start_mem (p : Walk G u v) : u ∈ p.vertices := by cases p <;> exact List.mem_cons_self ..

theorem end_mem (p : Walk G u v) : v ∈ p.vertices := by
  induction p with
  | nil => exact List.mem_cons_self ..
  | cons _ _ ih => exact List.mem_cons_of_mem _ ih

theorem exists_snoc (p : Walk G u v) :
    (∃ eq : u = v, p = (eq ▸ Walk.nil u : Walk G u v)) ∨
      ∃ (mid : V) (q : Walk G u mid) (step : G.Adj mid v), p = q.snoc step := by
  induction p with
  | nil => exact Or.inl ⟨rfl, rfl⟩
  | cons first rest ih =>
    rcases ih with ⟨eq, rfl⟩ | ⟨mid, q, step, rfl⟩
    · cases eq
      exact Or.inr ⟨_, .nil _, first, rfl⟩
    · exact Or.inr ⟨mid, .cons first q, step, rfl⟩

def map {H : DiGraph V} (includeEdge : ∀ ⦃a b⦄, G.Adj a b → H.Adj a b) :
    {a b : V} → Walk G a b → Walk H a b
  | _, _, .nil x => .nil x
  | _, _, .cons step rest => .cons (includeEdge step) (map includeEdge rest)

theorem length_map {H : DiGraph V} (includeEdge : ∀ ⦃a b⦄, G.Adj a b → H.Adj a b)
    (p : Walk G u v) : (p.map includeEdge).length = p.length := by
  induction p with
  | nil => rfl
  | cons _ rest ih => exact congrArg (· + 1) ih

theorem vertices_map {H : DiGraph V} (includeEdge : ∀ ⦃a b⦄, G.Adj a b → H.Adj a b)
    (p : Walk G u v) : (p.map includeEdge).vertices = p.vertices := by
  induction p with
  | nil => rfl
  | cons _ rest ih => exact congrArg (_ :: ·) ih

def reverse (symm : ∀ ⦃a b⦄, G.Adj a b → G.Adj b a) : {a b : V} → Walk G a b → Walk G b a
  | _, _, .nil x => .nil x
  | _, _, .cons step rest => (reverse symm rest).snoc (symm step)

theorem predecessor (p : Walk G u v) {z : V} (visited : z ∈ p.vertices) (notStart : z ≠ u) :
    ∃ x ∈ p.vertices, G.Adj x z := by
  induction p with
  | nil => exact False.elim (notStart (List.mem_singleton.mp visited))
  | @cons a b c step rest ih =>
    have tail := (List.mem_cons.mp visited).resolve_left notStart
    by_cases atHead : z = b
    · exact ⟨a, List.mem_cons_self .., atHead.symm ▸ step⟩
    · obtain ⟨x, inside, edge⟩ := ih tail atHead
      exact ⟨x, List.mem_cons_of_mem _ inside, edge⟩

theorem vertices_snoc (p : Walk G u v) (step : G.Adj v w) :
    (p.snoc step).vertices = p.vertices ++ [w] := by
  induction p with
  | nil => rfl
  | cons _ _ ih => simp only [snoc, append, vertices, List.cons_append]; exact congrArg (_ :: ·) (ih step)

theorem closed_predecessor (p : Walk G u u) (positive : 0 < p.length) {z : V}
    (visited : z ∈ p.vertices) : ∃ x ∈ p.vertices, G.Adj x z := by
  by_cases equal : z = u
  · subst z
    rcases p.exists_snoc with ⟨eq, rfl⟩ | ⟨x, q, step, rfl⟩
    · exact False.elim (Nat.lt_irrefl 0 positive)
    · exact ⟨x, by rw [vertices_snoc]; exact List.mem_append_left _ q.end_mem, step⟩
  · exact p.predecessor visited equal

theorem suffix (p : Walk G u v) {z : V} (visited : z ∈ p.vertices) : Nonempty (Walk G z v) := by
  induction p with
  | nil => obtain rfl := List.mem_singleton.mp visited; exact ⟨.nil _⟩
  | cons step rest ih =>
    rcases List.mem_cons.mp visited with rfl | tail
    · exact ⟨.cons step rest⟩
    · exact ih tail

theorem simple_suffix (p : Walk G u v) (simple : p.vertices.Nodup) {z : V} (visited : z ∈ p.vertices) :
    ∃ q : Walk G z v, q.vertices.Nodup := by
  induction p with
  | nil => obtain rfl := List.mem_singleton.mp visited; exact ⟨.nil _, simple⟩
  | cons step rest ih =>
    rcases List.mem_cons.mp visited with rfl | tail
    · exact ⟨.cons step rest, simple⟩
    · exact ih (List.nodup_cons.mp simple).2 tail

theorem simple_prefix (p : Walk G u v) (simple : p.vertices.Nodup) {z : V} (visited : z ∈ p.vertices) :
    ∃ q : Walk G u z, q.vertices.Nodup ∧ q.vertices ⊆ p.vertices := by
  induction p with
  | nil => obtain rfl := List.mem_singleton.mp visited; exact ⟨.nil _, simple, fun _ h => h⟩
  | cons step rest ih =>
    rcases List.mem_cons.mp visited with rfl | tail
    · exact ⟨.nil _, by simp [vertices], fun _ h => List.mem_singleton.mp h ▸ List.mem_cons_self ..⟩
    · obtain ⟨q, distinct, sub⟩ := ih (List.nodup_cons.mp simple).2 tail
      refine ⟨.cons step q, List.nodup_cons.mpr ⟨fun h => (List.nodup_cons.mp simple).1 (sub h), distinct⟩, ?_⟩
      intro a member
      exact (List.mem_cons.mp member).elim (fun eq => List.mem_cons.mpr (Or.inl eq))
        (fun h => List.mem_cons_of_mem _ (sub h))

theorem exists_simple (p : Walk G u v) : ∃ q : Walk G u v, q.vertices.Nodup := by
  classical
  induction p with
  | nil => exact ⟨.nil _, by simp [vertices]⟩
  | @cons a b c step _ ih =>
    obtain ⟨q, distinct⟩ := ih
    by_cases repeated : a ∈ q.vertices
    · exact q.simple_suffix distinct repeated
    · exact ⟨.cons step q, List.nodup_cons.mpr ⟨repeated, distinct⟩⟩

def IsSimple (path : Walk G u v) : Prop := path.vertices.Nodup

/-- The endpoint is repeated once to close the walk. -/
def IsCycle (path : Walk G u u) : Prop := 0 < path.length ∧ path.vertices.dropLast.Nodup

theorem reachable_of_positive_length (path : Walk G u v) (positive : 0 < path.length) :
    Reachable G.Adj u v := by
  induction path with
  | nil => exact False.elim (Nat.lt_irrefl 0 positive)
  | cons step rest ih =>
    cases rest with
    | nil => exact .single step
    | cons next tail => exact (.single step : Reachable G.Adj _ _).trans (ih (Nat.zero_lt_succ _))

theorem exists_positive_walk (path : Reachable G.Adj u v) :
    ∃ walk : Walk G u v, 0 < walk.length := by
  induction path with
  | single step => exact ⟨.cons step (.nil _), Nat.zero_lt_succ _⟩
  | tail _ step ih =>
    obtain ⟨walk, _⟩ := ih
    refine ⟨walk.append (.cons step (.nil _)), ?_⟩
    rw [length_append]
    exact Nat.zero_lt_succ _

theorem dag_iff_no_closed_walk : G.DAG ↔ ∀ x (walk : Walk G x x), walk.length = 0 := by
  constructor
  · intro dag x walk
    by_cases zero : walk.length = 0
    · exact zero
    · exact False.elim (dag x (walk.reachable_of_positive_length (Nat.zero_lt_of_ne_zero zero)))
  · intro noClosedWalk x reachable
    obtain ⟨walk, positive⟩ := exists_positive_walk reachable
    rw [noClosedWalk x walk] at positive
    exact Nat.lt_irrefl 0 positive

theorem no_cycle_in_dag (dag : G.DAG) (walk : Walk G u u) : ¬ walk.IsCycle :=
  fun cycle => dag u (walk.reachable_of_positive_length cycle.1)

end Walk

end QBD
```

#### `QBD.Core.EdgePath` (`code/lean/QBD/Core/EdgePath.lean`)

```lean
module

public import QBD.Core.Walk

@[expose] public section

namespace QBD

universe u

variable {V : Type u}

/-- Ordered edge lists retain the endpoints of a directed walk. -/
def DirectedEdgePath (E : Edge V → Prop) (start finish : V) : List (Edge V) → Prop
  | [] => start = finish
  | e :: rest => E e ∧ e.1 = start ∧ DirectedEdgePath E e.2 finish rest

instance directedEdgePathDecidable [DecidableEq V] (E : Edge V → Prop) [DecidablePred E]
    (start finish : V) (path : List (Edge V)) : Decidable (DirectedEdgePath E start finish path) :=
  match path with
  | [] => inferInstanceAs (Decidable (start = finish))
  | e :: rest =>
    letI := directedEdgePathDecidable E e.2 finish rest
    inferInstanceAs (Decidable (E e ∧ e.1 = start ∧ DirectedEdgePath E e.2 finish rest))

def IsEdgePathMonotone (height : Edge V → Nat) (path : List (Edge V)) : Prop :=
  path.Pairwise (fun e next => height e < height next)

def IsAdjacentHeightIncreasing (height : Edge V → Nat) : List (Edge V) → Prop
  | [] => True
  | [_] => True
  | e :: next :: rest => height e < height next ∧ IsAdjacentHeightIncreasing height (next :: rest)

def IsSimple (start : V) (path : List (Edge V)) : Prop := (start :: path.map Prod.snd).Nodup

instance [DecidableEq V] (start : V) (path : List (Edge V)) : Decidable (IsSimple start path) :=
  inferInstanceAs (Decidable (start :: path.map Prod.snd).Nodup)

def edgesFrom (start : V) : List V → List (Edge V)
  | [] => []
  | next :: rest => (start, next) :: edgesFrom next rest

def cycleEdges : List V → List (Edge V)
  | [] => []
  | start :: rest => edgesFrom start (rest ++ [start])

def IsSimpleCycle (E : Edge V → Prop) (vertices : List V) : Prop :=
  vertices ≠ [] ∧ vertices.Nodup ∧ ∀ e ∈ cycleEdges vertices, E e

instance [DecidableEq V] (E : Edge V → Prop) [DecidablePred E] (vertices : List V) :
    Decidable (IsSimpleCycle E vertices) := by
  unfold IsSimpleCycle
  infer_instance

theorem DirectedEdgePath.append {E : Edge V → Prop} {a b c : V} {p q : List (Edge V)}
    (first : DirectedEdgePath E a b p) (second : DirectedEdgePath E b c q) :
    DirectedEdgePath E a c (p ++ q) := by
  induction p generalizing a with
  | nil => exact (show a = b from first) ▸ second
  | cons e rest ih => exact ⟨first.1, first.2.1, ih first.2.2⟩

theorem DirectedEdgePath.edgesFrom_rebuild {E : Edge V → Prop} {a b : V} {path : List (Edge V)}
    (directed : DirectedEdgePath E a b path) : edgesFrom a (path.map Prod.snd) = path := by
  induction path generalizing a with
  | nil => rfl
  | cons e rest ih =>
    obtain ⟨_, source, tail⟩ := directed
    rw [← source]
    change (e.1, e.2) :: edgesFrom e.2 (rest.map Prod.snd) = e :: rest
    rw [ih tail]

theorem Walk.directedEdgePath {G : DiGraph V} {a b : V} (walk : Walk G a b) :
    DirectedEdgePath G.HasEdge a b walk.edges := by
  induction walk with
  | nil => rfl
  | cons step rest ih => exact ⟨step, rfl, ih⟩

theorem Reachable.prepend {R : V → V → Prop} {a b c : V} (step : R a b)
    (rest : Reachable R b c) : Reachable R a c := (Reachable.single step).trans rest

theorem Reachable.first {R : V → V → Prop} {a b : V} (path : Reachable R a b) : ∃ x, R a x := by
  induction path with
  | single edge => exact ⟨_, edge⟩
  | tail _ _ ih => exact ih

/-- A nonempty relation chain with its number of steps. -/
inductive RelationChain (R : V → V → Prop) : Nat → V → V → Prop where
  | one {a b} : R a b → RelationChain R 1 a b
  | cons {a b c m} : R a b → RelationChain R m b c → RelationChain R (m + 1) a c

theorem RelationChain.toReachable {R : V → V → Prop} {m : Nat} {a b : V}
    (chain : RelationChain R m a b) : Reachable R a b := by
  induction chain with
  | one edge => exact .single edge
  | cons edge _ ih => exact .prepend edge ih

theorem RelationChain.snoc {R : V → V → Prop} {m : Nat} {a b c : V}
    (chain : RelationChain R m a b) (edge : R b c) : RelationChain R (m + 1) a c := by
  induction chain with
  | one first => exact .cons first (.one edge)
  | cons first _ ih => exact .cons first (ih edge)

theorem Reachable.toChain {R : V → V → Prop} {a b : V} (path : Reachable R a b) :
    ∃ m, RelationChain R m a b := by
  induction path with
  | single edge => exact ⟨1, .one edge⟩
  | tail _ edge ih =>
    obtain ⟨m, initial⟩ := ih
    exact ⟨m + 1, initial.snoc edge⟩

end QBD
```

#### `QBD.Core.Finite` (`code/lean/QBD/Core/Finite.lean`)

```lean
module

public import QBD.Core.Graph

@[expose] public section

namespace QBD

universe u

/-- Enumerate all lists of entries from a finite alphabet up to a length bound. -/
def boundedLists {α : Type u} (alphabet : List α) : Nat → List (List α)
  | 0 => [[]]
  | bound + 1 => [] :: alphabet.flatMap (fun a => (boundedLists alphabet bound).map (a :: ·))

theorem mem_boundedLists {n bound : Nat} {xs : List (Fin n)} (length : xs.length ≤ bound) :
    xs ∈ boundedLists (List.finRange n) bound := by
  induction bound generalizing xs with
  | zero => simp [List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero length), boundedLists]
  | succ bound ih =>
    cases xs with
    | nil => simp [boundedLists]
    | cons v rest =>
      exact List.mem_cons_of_mem _ (List.mem_flatMap.mpr ⟨v, List.mem_finRange v,
        List.mem_map.mpr ⟨rest, ih (by simpa using length), rfl⟩⟩)

theorem nodup_fin_length {n : Nat} {xs : List (Fin n)} (distinct : xs.Nodup) : xs.length ≤ n := by
  simpa using distinct.length_le_of_subset (fun v _ => List.mem_finRange v)

instance finForallDecidable {n : Nat} (P : Fin n → Prop) [DecidablePred P] : Decidable (∀ v, P v) :=
  decidable_of_iff (∀ v ∈ List.finRange n, P v)
    ⟨fun all v => all v (List.mem_finRange v), fun all v _ => all v⟩

-- Compress the indices of `Fin (n + 1)` after removing one index.
def removeIndex {n : Nat} (hole x : Fin (n + 1)) (different : x ≠ hole) : Fin n :=
  if below : x.val < hole.val then ⟨x.val, Nat.lt_of_lt_of_le below (Nat.le_of_lt_succ hole.isLt)⟩
  else ⟨x.val - 1, by
    have ne : x.val ≠ hole.val := fun eq => different (Fin.ext eq)
    have bound := x.isLt
    omega⟩

-- Expand a compressed index, skipping the removed index.
def insertIndex {n : Nat} (hole : Fin (n + 1)) (x : Fin n) : Fin (n + 1) :=
  if x.val < hole.val then ⟨x.val, by omega⟩ else ⟨x.val + 1, by omega⟩

-- The expanded index lies outside the hole.
/-- The retained index is below the hole or its successor is strictly above it. -/
theorem insertIndex_ne {n : Nat} (hole : Fin (n + 1)) (x : Fin n) :
    insertIndex hole x ≠ hole := by
  intro eq
  have values := congrArg Fin.val eq
  unfold insertIndex at values
  split at values <;> simp only at values <;> omega

-- Expansion recovers every original index other than the hole.
/-- Compression subtracts one only above the deleted index, where expansion adds it back. -/
private theorem insert_removeIndex {n : Nat} (hole x : Fin (n + 1)) (different : x ≠ hole) :
    insertIndex hole (removeIndex hole x different) = x := by
  have ne : x.val ≠ hole.val := fun eq => different (Fin.ext eq)
  apply Fin.ext
  unfold removeIndex
  split <;> rename_i side
  · unfold insertIndex
    simp only [ite_eq_left side]
  · have notBelow : ¬ x.val - 1 < hole.val := by omega
    unfold insertIndex
    simp only [ite_eq_right notBelow]
    omega

-- Compression recovers the index used to expand outside the hole.
/-- Expanding and then deleting the skipped index leaves a compressed index unchanged. -/
private theorem remove_insertIndex {n : Nat} (hole : Fin (n + 1)) (x : Fin n) :
    removeIndex hole (insertIndex hole x) (insertIndex_ne hole x) = x := by
  apply Fin.ext
  by_cases below : x.val < hole.val
  · have expandedBelow : (insertIndex hole x).val < hole.val := by
      simpa only [insertIndex, ite_eq_left below] using below
    rw [removeIndex, dite_eq_left expandedBelow]
    simp only [insertIndex, ite_eq_left below]
  · have expandedNotBelow : ¬ (insertIndex hole x).val < hole.val := by
      simp only [insertIndex, ite_eq_right below]
      omega
    rw [removeIndex, dite_eq_right expandedNotBelow]
    change (insertIndex hole x).val - 1 = x.val
    simp only [insertIndex, ite_eq_right below]
    omega

-- Injecting into a finite index type cannot increase its cardinality.
/-- Delete the last source index and its image, then apply induction on the target size. -/
theorem injective_history_capacity {h M : Nat} (encode : Fin h → Fin M)
    (injective : ∀ ⦃i j⦄, encode i = encode j → i = j) : h ≤ M := by
  induction M generalizing h with
  | zero =>
    cases h with
    | zero => exact Nat.le_refl _
    | succ h => exact Fin.elim0 (encode ⟨0, Nat.zero_lt_succ h⟩)
  | succ M ih =>
    cases h with
    | zero => exact Nat.zero_le _
    | succ h =>
      let hole := encode (Fin.last h)
      have avoids (i : Fin h) : encode i.castSucc ≠ hole := by
        intro eq
        have same := congrArg Fin.val (injective eq)
        exact (Nat.ne_of_lt i.isLt) same
      let reduced (i : Fin h) := removeIndex hole (encode i.castSucc) (avoids i)
      have reducedInjective : ∀ ⦃i j⦄, reduced i = reduced j → i = j := by
        intro i j eq
        have expanded := congrArg (insertIndex hole) eq
        change insertIndex hole (removeIndex hole _ _) = insertIndex hole (removeIndex hole _ _) at expanded
        rw [insert_removeIndex, insert_removeIndex] at expanded
        have same := congrArg Fin.val (injective expanded)
        exact Fin.ext same
      exact Nat.succ_le_succ (ih reduced reducedInjective)

-- Pigeonhole collisions can be given in increasing observation order.
/-- If all distinct indices had distinct images, capacity would imply `m + 1 ≤ m`. -/
theorem finite_pigeonhole (m : Nat) (f : Fin (m + 1) → Fin m) :
    ∃ i j, i < j ∧ f i = f j := by
  classical
  by_cases collision : ∃ i j, i < j ∧ f i = f j
  · exact collision
  · have injective : ∀ ⦃i j⦄, f i = f j → i = j := by
      intro i j same
      rcases Nat.lt_trichotomy i.val j.val with before | equal | after
      · exact False.elim (collision ⟨i, j, before, same⟩)
      · exact Fin.ext equal
      · exact False.elim (collision ⟨j, i, after, same.symm⟩)
    exact False.elim ((Nat.not_succ_le_self m) (injective_history_capacity f injective))

-- Row-major indexing of a product of two finite index types.
def productIndex {m n : Nat} (row : Fin m) (column : Fin n) : Fin (m * n) :=
  ⟨row.val * n + column.val, by
    have up := Nat.mul_le_mul_right n (Nat.succ_le_of_lt row.isLt)
    rw [Nat.succ_mul] at up
    omega⟩

-- Quotient and remainder recover both coordinates of a product index.
/-- The column is strictly less than the row width, so it cannot carry into the row. -/
private theorem productIndex_injective {m n : Nat} {a c : Fin m} {b d : Fin n}
    (equal : productIndex a b = productIndex c d) : a = c ∧ b = d := by
  have positive := Nat.lt_of_le_of_lt (Nat.zero_le _) b.isLt
  have values : a.val * n + b.val = c.val * n + d.val := congrArg Fin.val equal
  have columns := congrArg (· % n) values
  rw [Nat.mul_add_mod_self_right, Nat.mul_add_mod_self_right,
    Nat.mod_eq_of_lt b.isLt, Nat.mod_eq_of_lt d.isLt] at columns
  refine ⟨Fin.ext ?_, Fin.ext columns⟩
  have rows := congrArg (· / n) values
  rw [Nat.add_comm (a.val * n), Nat.add_comm (c.val * n),
    Nat.add_mul_div_right _ _ positive, Nat.add_mul_div_right _ _ positive,
    Nat.div_eq_of_lt b.isLt, Nat.div_eq_of_lt d.isLt, Nat.zero_add, Nat.zero_add] at rows
  exact rows

/-- More observations than an injective finite state code can represent force recurrence. -/
theorem finite_trajectory_recurrence {S : Type u} (m : Nat) (encode : S → Fin m)
    (injective : ∀ ⦃a b⦄, encode a = encode b → a = b) (trajectory : Fin (m + 1) → S) :
    ∃ i j, i < j ∧ trajectory i = trajectory j := by
  obtain ⟨i, j, ordered, collision⟩ := finite_pigeonhole m (fun t => encode (trajectory t))
  exact ⟨i, j, ordered, injective collision⟩

-- The two endpoints determine an off-diagonal pair.
/-- Proofs of different endpoints identify the same edge once its endpoints agree. -/
private theorem offDiagonal_ext {N : Nat} {a b : OffDiagonal N}
    (source : a.source = b.source) (target : a.target = b.target) : a = b := by
  cases a
  cases b
  cases source
  cases target
  rfl

-- Index each source row by the targets remaining after removing its diagonal entry.
def offDiagonalIndex : {N : Nat} → OffDiagonal N → Fin (N * (N - 1))
  | 0, edge => Fin.elim0 edge.source
  | _n + 1, edge => productIndex edge.source (removeIndex edge.source edge.target edge.different)

-- Recover the source and the target from an off-diagonal coordinate.
def offDiagonalAt : {N : Nat} → Fin (N * (N - 1)) → OffDiagonal N
  | 0, i => Fin.elim0 i
  | n + 1, i =>
    have positive : 0 < n := by
      have bound := i.isLt
      change i.val < (n + 1) * n at bound
      by_cases zero : n = 0
      · simp [zero] at bound
      · omega
    let source : Fin (n + 1) := ⟨i.val / n, (Nat.div_lt_iff_lt_mul positive).2 i.isLt⟩
    let column : Fin n := ⟨i.val % n, Nat.mod_lt _ positive⟩
    ⟨source, insertIndex source column, insertIndex_ne source column⟩

-- Every ordered pair is recovered from its coordinate.
/-- Quotient and remainder recover the compressed position, then expansion skips the diagonal. -/
theorem offDiagonal_at_index {N : Nat} (edge : OffDiagonal N) :
    offDiagonalAt (offDiagonalIndex edge) = edge := by
  cases N with
  | zero => exact Fin.elim0 edge.source
  | succ n =>
    obtain ⟨source, target, different⟩ := edge
    let column := removeIndex source target different
    have positive := Nat.lt_of_le_of_lt (Nat.zero_le _) column.isLt
    have row : (source.val * n + column.val) / n = source.val := by
      rw [Nat.add_comm, Nat.add_mul_div_right _ _ positive, Nat.div_eq_of_lt column.isLt, Nat.zero_add]
    have col : (source.val * n + column.val) % n = column.val := Nat.mul_add_mod_of_lt column.isLt
    have sameSource : (offDiagonalAt (offDiagonalIndex ⟨source, target, different⟩)).source = source :=
      Fin.ext row
    have sameColumn : (⟨(source.val * n + column.val) % n, Nat.mod_lt _ positive⟩ : Fin n) = column :=
      Fin.ext col
    have sameTarget : (offDiagonalAt (offDiagonalIndex ⟨source, target, different⟩)).target = target := by
      change insertIndex (offDiagonalAt (offDiagonalIndex ⟨source, target, different⟩)).source
        ⟨(source.val * n + column.val) % n, Nat.mod_lt _ positive⟩ = target
      rw [sameSource, sameColumn, insert_removeIndex]
    exact offDiagonal_ext sameSource sameTarget

-- Every coordinate is recovered from its ordered pair.
/-- Deleting the expanded target position recovers the remainder in the division algorithm. -/
theorem offDiagonal_index_at {N : Nat} (i : Fin (N * (N - 1))) :
    offDiagonalIndex (offDiagonalAt i) = i := by
  cases N with
  | zero => exact Fin.elim0 i
  | succ n =>
    have positive : 0 < n := by
      have bound := i.isLt
      change i.val < (n + 1) * n at bound
      by_cases zero : n = 0
      · simp [zero] at bound
      · omega
    let source := (offDiagonalAt i).source
    let column : Fin n := ⟨i.val % n, Nat.mod_lt _ positive⟩
    change productIndex source (removeIndex source (insertIndex source column) (insertIndex_ne _ _)) = i
    rw [remove_insertIndex]
    apply Fin.ext
    change i.val / n * n + i.val % n = i.val
    rw [Nat.mul_comm, Nat.add_comm, Nat.mod_add_div]

-- Encode a finite Boolean vector by adding the last bit as the least significant digit.
def bitVectorCode : (n : Nat) → (Fin n → Bool) → Fin (2 ^ n)
  | 0, _ => ⟨0, by decide⟩
  | n + 1, bits =>
    let earlier := bitVectorCode n (fun i => bits i.castSucc)
    let digit := (bits (Fin.last n)).toNat
    ⟨2 * earlier.val + digit, by
      have digitBound : digit < 2 := by
        dsimp [digit]
        cases bits (Fin.last n) <;> decide
      have prefixBound := earlier.isLt
      rw [Nat.pow_succ, Nat.mul_comm (2 ^ n)]
      omega⟩

-- Boolean vector codes distinguish all coordinates.
/-- Equality of codes gives equality of the final bit and of the two prefix codes. -/
private theorem bitVectorCode_injective (n : Nat) {a b : Fin n → Bool}
    (same : bitVectorCode n a = bitVectorCode n b) : a = b := by
  induction n with
  | zero => funext i; exact Fin.elim0 i
  | succ n ih =>
    have values := congrArg Fin.val same
    change 2 * (bitVectorCode n (fun i => a i.castSucc)).val + (a (Fin.last n)).toNat =
      2 * (bitVectorCode n (fun i => b i.castSucc)).val + (b (Fin.last n)).toNat at values
    have digitBound (digit : Bool) : digit.toNat < 2 := by cases digit <;> decide
    have aDigit := digitBound (a (Fin.last n))
    have bDigit := digitBound (b (Fin.last n))
    have digits : (a (Fin.last n)).toNat = (b (Fin.last n)).toNat := by omega
    have sameLast : a (Fin.last n) = b (Fin.last n) := by
      revert digits
      cases a (Fin.last n) <;> cases b (Fin.last n) <;> decide
    have sameEarlier : (bitVectorCode n (fun i => a i.castSucc)).val =
        (bitVectorCode n (fun i => b i.castSucc)).val := by omega
    have prefixes := ih (Fin.ext sameEarlier)
    funext i
    exact Fin.lastCases sameLast (fun j => congrFun prefixes j) i

/-- Encode each off-diagonal adjacency bit into a finite state index. -/
def loopFreeAdjacencyCode (N : Nat) (adjacency : LoopFreeAdjacency N) : Fin (2 ^ (N * (N - 1))) :=
  bitVectorCode _ (fun i => adjacency (offDiagonalAt i))

theorem loopFreeAdjacencyCode_injective {N : Nat} {a b : LoopFreeAdjacency N}
    (equal : loopFreeAdjacencyCode N a = loopFreeAdjacencyCode N b) : a = b := by
  funext edge
  have bits := congrFun (bitVectorCode_injective _ equal) (offDiagonalIndex edge)
  simpa only [offDiagonal_at_index] using bits

-- The active ordered pairs of an adjacency, listed in coordinate order.
def activeEdges {N : Nat} (adjacency : LoopFreeAdjacency N) : List (OffDiagonal N) :=
  (List.ofFn (fun i : Fin (N * (N - 1)) => offDiagonalAt i)).filter adjacency

-- Count the active ordered pairs at a snapshot.
def edgeCount {N : Nat} (adjacency : LoopFreeAdjacency N) : Nat := (activeEdges adjacency).length

-- An active edge excludes the reversed edge at the same snapshot.
def AsymmetricAdjacency {N : Nat} (adjacency : LoopFreeAdjacency N) : Prop :=
  ∀ edge, adjacency edge = true → adjacency edge.reverse = false

-- The active list is duplicate-free and contains precisely the present edges.
/-- The off-diagonal coordinates enumerate distinct edges, and filtering preserves distinctness. -/
private theorem activeEdges_spec {N : Nat} (adjacency : LoopFreeAdjacency N) :
    (activeEdges adjacency).Nodup ∧ ∀ edge, edge ∈ activeEdges adjacency ↔ adjacency edge = true := by
  constructor
  · have allDistinct : (List.ofFn (fun i : Fin (N * (N - 1)) => offDiagonalAt i)).Nodup := by
      apply List.nodup_iff_eq_of_getElem_eq.2
      intro i j hi hj eq
      simp only [List.getElem_ofFn] at eq
      have indices := congrArg offDiagonalIndex eq
      rw [offDiagonal_index_at, offDiagonal_index_at] at indices
      exact congrArg Fin.val indices
    exact allDistinct.filter _
  · intro edge
    unfold activeEdges
    rw [List.mem_filter]
    refine ⟨And.right, fun present => ⟨?_, present⟩⟩
    exact List.mem_ofFn.2 ⟨offDiagonalIndex edge, offDiagonal_at_index edge⟩

-- An asymmetric loop-free graph uses at most half the off-diagonal pairs.
/-- Assign each active edge both its own coordinate and the unused reverse coordinate.
    Asymmetry separates the two classes, and reversal is injective. -/
theorem asymmetric_adjacency_edge_bound {N : Nat} (adjacency : LoopFreeAdjacency N)
    (asymmetric : AsymmetricAdjacency adjacency) :
    2 * edgeCount adjacency ≤ N * (N - 1) ∧ edgeCount adjacency ≤ N * (N - 1) / 2 := by
  let edges := activeEdges adjacency
  let count := edgeCount adjacency
  have posInList (i : Fin (2 * count)) : i.val / 2 < edges.length := by
    change i.val / 2 < count
    have bound := i.isLt
    omega
  let edgeAt (i : Fin (2 * count)) := edges[i.val / 2]'(posInList i)
  let oriented (i : Fin (2 * count)) := if i.val % 2 = 0 then edgeAt i else (edgeAt i).reverse
  have present (i : Fin (2 * count)) : adjacency (edgeAt i) = true :=
    (activeEdges_spec adjacency).2 _ |>.1 (List.getElem_mem (posInList i))
  have sameEdgeIndex {i j : Fin (2 * count)} (eq : edgeAt i = edgeAt j) : i.val / 2 = j.val / 2 :=
    (activeEdges_spec adjacency).1.eq_of_getElem_eq (posInList i) (posInList j) eq
  have sameOrientation {i j : Fin (2 * count)} (eq : oriented i = oriented j) : i = j := by
    have orientation (k : Fin (2 * count)) : adjacency (oriented k) = decide (k.val % 2 = 0) := by
      by_cases even : k.val % 2 = 0
      · simpa [oriented, even] using present k
      · simpa [oriented, even] using asymmetric (edgeAt k) (present k)
    have parityTest := congrArg adjacency eq
    rw [orientation, orientation] at parityTest
    have parity : i.val % 2 = j.val % 2 := by
      by_cases even : i.val % 2 = 0 <;> by_cases other : j.val % 2 = 0 <;>
        simp [even, other] at parityTest <;> omega
    have original : edgeAt i = edgeAt j := by
      by_cases even : i.val % 2 = 0
      · have other : j.val % 2 = 0 := parity ▸ even
        simpa [oriented, even, other] using eq
      · have other : ¬ j.val % 2 = 0 := parity ▸ even
        have reversed : (edgeAt i).reverse = (edgeAt j).reverse := by
          simpa [oriented, even, other] using eq
        exact congrArg OffDiagonal.reverse reversed
    have positions := sameEdgeIndex original
    apply Fin.ext
    omega
  have doubled : 2 * count ≤ N * (N - 1) :=
    injective_history_capacity (fun i => offDiagonalIndex (oriented i)) (by
      intro i j eq
      exact sameOrientation (by simpa only [offDiagonal_at_index] using congrArg offDiagonalAt eq))
  exact ⟨doubled, (Nat.le_div_iff_mul_le (by decide : 0 < 2)).2
    (by rwa [Nat.mul_comm count 2])⟩

-- An unordered pair of distinct vertices, represented in canonical increasing order.
structure OrderedPair (N : Nat) where
  source : Fin N
  target : Fin N
  ordered : source.val < target.val

-- Enumerate all strictly increasing vertex pairs in `Fin N`.
def orderedPairs : (N : Nat) → List (OrderedPair N)
  | 0 => []
  | n + 1 =>
    (orderedPairs n).map (fun p => ⟨p.source.castSucc, p.target.castSucc, p.ordered⟩) ++
      (List.finRange n).map (fun i => ⟨i.castSucc, Fin.last n, i.isLt⟩)

private theorem mul_succ_step (k : Nat) : (k + 2) * (k + 1) = (k + 1) * k + 2 * (k + 1) := by
  calc
    (k + 2) * (k + 1) = (k + 1) * (k + 2) := Nat.mul_comm _ _
    _ = (k + 1) * k + (k + 1) * 2 := Nat.mul_add (k + 1) k 2
    _ = (k + 1) * k + 2 * (k + 1) := by rw [Nat.mul_comm (k + 1) 2]

private theorem even_mul_pred (n : Nat) : 2 ∣ n * (n - 1) := by
  induction n with
  | zero => exact ⟨0, rfl⟩
  | succ k ih =>
    cases k with
    | zero => exact ⟨0, rfl⟩
    | succ m =>
      obtain ⟨q, hq⟩ := ih
      refine ⟨q + (m + 1), ?_⟩
      simp only [Nat.succ_sub_one] at hq ⊢
      rw [mul_succ_step, hq]
      omega

-- There are exactly `N * (N - 1) / 2` unordered pairs of distinct vertices.
theorem orderedPairs_length (N : Nat) : (orderedPairs N).length = N * (N - 1) / 2 := by
  induction N with
  | zero => rfl
  | succ n ih =>
    simp only [orderedPairs, List.length_append, List.length_map, List.length_finRange, ih,
      Nat.succ_sub_one]
    cases n with
    | zero => rfl
    | succ k =>
      obtain ⟨q, hq⟩ := even_mul_pred (k + 1)
      simp only [Nat.succ_sub_one] at hq ⊢
      rw [mul_succ_step, hq, ← Nat.mul_add, Nat.mul_div_cancel_left _ (by decide : 0 < 2),
        Nat.mul_div_cancel_left _ (by decide : 0 < 2)]

-- Every strictly increasing pair appears in the canonical enumeration.
theorem orderedPairs_complete {N : Nat} (p : OrderedPair N) : p ∈ orderedPairs N := by
  induction N with
  | zero => exact Fin.elim0 p.source
  | succ n ih =>
    simp only [orderedPairs, List.mem_append, List.mem_map, List.mem_finRange, true_and]
    by_cases hLast : p.target.val = n
    · right
      have hsLt : p.source.val < n := by have := p.ordered; omega
      refine ⟨⟨p.source.val, hsLt⟩, ?_⟩
      cases p with
      | mk s t ord =>
        have hs : (⟨s.val, hsLt⟩ : Fin n).castSucc = s := Fin.ext rfl
        have ht : Fin.last n = t := Fin.ext hLast.symm
        cases hs; cases ht; rfl
    · left
      have htLt : p.target.val < n := by
        have := p.target.isLt
        omega
      have hsLt : p.source.val < n := Nat.lt_trans p.ordered htLt
      refine ⟨⟨⟨p.source.val, hsLt⟩, ⟨p.target.val, htLt⟩, p.ordered⟩, ih _, ?_⟩
      cases p; rfl

-- Encode a list of ternary digits into `Fin (3 ^ digits.length)`.
def ternaryListCode : (digits : List (Fin 3)) → Fin (3 ^ digits.length)
  | [] => ⟨0, by decide⟩
  | d :: rest =>
    let tailCode := ternaryListCode rest
    ⟨d.val + 3 * tailCode.val, by
      have hd := d.isLt
      have ht := tailCode.isLt
      rw [List.length_cons, Nat.pow_succ, Nat.mul_comm (3 ^ rest.length)]
      omega⟩

private theorem ternaryListCode_injective :
    ∀ {a b : List (Fin 3)}, a.length = b.length →
      (ternaryListCode a).val = (ternaryListCode b).val → a = b
  | [], [], _, _ => rfl
  | _ :: _, [], h, _ => by simp at h
  | [], _ :: _, h, _ => by simp at h
  | da :: ra, db :: rb, hLen, hVal => by
    have hLen' : ra.length = rb.length := by simpa using hLen
    change da.val + 3 * (ternaryListCode ra).val = db.val + 3 * (ternaryListCode rb).val at hVal
    have hda := da.isLt
    have hdb := db.isLt
    have hDigit : da.val = db.val := by omega
    have hTail : (ternaryListCode ra).val = (ternaryListCode rb).val := by omega
    rw [Fin.ext hDigit, ternaryListCode_injective hLen' hTail]

-- Canonical forward and reverse off-diagonal edges of a strictly increasing pair.
def OrderedPair.forward {N : Nat} (p : OrderedPair N) : OffDiagonal N :=
  ⟨p.source, p.target, fun h => Nat.ne_of_gt p.ordered (congrArg Fin.val h)⟩

def OrderedPair.backward {N : Nat} (p : OrderedPair N) : OffDiagonal N :=
  ⟨p.target, p.source, fun h => Nat.ne_of_lt p.ordered (congrArg Fin.val h)⟩

-- Ternary state of an unordered pair under an asymmetric adjacency: 0 absent, 1 forward, 2 reverse.
def pairOrientationState {N : Nat} (adjacency : LoopFreeAdjacency N) (p : OrderedPair N) : Fin 3 :=
  if adjacency p.forward then ⟨1, by decide⟩
  else if adjacency p.backward then ⟨2, by decide⟩
  else ⟨0, by decide⟩

/-- Encode an asymmetric loop-free adjacency into `Fin (3 ^ (N * (N - 1) / 2))`. -/
def asymmetricAdjacencyCode (N : Nat) (adjacency : LoopFreeAdjacency N) :
    Fin (3 ^ (N * (N - 1) / 2)) :=
  let digits := (orderedPairs N).map (pairOrientationState adjacency)
  have hLen : digits.length = N * (N - 1) / 2 := by
    simp [digits, orderedPairs_length]
  Fin.cast (congrArg (3 ^ ·) hLen) (ternaryListCode digits)

theorem asymmetricAdjacencyCode_injective {N : Nat} {a b : LoopFreeAdjacency N}
    (ha : AsymmetricAdjacency a) (hb : AsymmetricAdjacency b)
    (equal : asymmetricAdjacencyCode N a = asymmetricAdjacencyCode N b) : a = b := by
  have hVal : (ternaryListCode ((orderedPairs N).map (pairOrientationState a))).val =
      (ternaryListCode ((orderedPairs N).map (pairOrientationState b))).val := by
    simpa [asymmetricAdjacencyCode] using congrArg Fin.val equal
  have hList : (orderedPairs N).map (pairOrientationState a) =
      (orderedPairs N).map (pairOrientationState b) :=
    ternaryListCode_injective (by simp) hVal
  have hPair : ∀ p : OrderedPair N, pairOrientationState a p = pairOrientationState b p := by
    intro p
    have hMem := orderedPairs_complete p
    have hEq : ∀ (xs : List (OrderedPair N)),
        xs.map (pairOrientationState a) = xs.map (pairOrientationState b) →
        ∀ x ∈ xs, pairOrientationState a x = pairOrientationState b x := by
      intro xs
      induction xs with
      | nil => intro _ _ h; cases h
      | cons y ys ih =>
        intro h x hx
        simp only [List.map_cons, List.cons.injEq] at h
        rcases List.mem_cons.1 hx with rfl | hTail
        · exact h.1
        · exact ih h.2 x hTail
    exact hEq (orderedPairs N) hList p hMem
  funext edge
  obtain ⟨u, v, hne⟩ := edge
  have hLtOrGt : u.val < v.val ∨ v.val < u.val := by
    have : v.val ≠ u.val := fun h => hne (Fin.ext h)
    omega
  rcases hLtOrGt with hlt | hgt
  · let p : OrderedPair N := ⟨u, v, hlt⟩
    have hEdge : (⟨u, v, hne⟩ : OffDiagonal N) = p.forward := rfl
    rw [hEdge]
    have hp := congrArg Fin.val (hPair p)
    unfold pairOrientationState at hp
    cases hau : a p.forward <;> cases hbu : b p.forward
    · rfl
    · simp only [hau, hbu, Bool.false_eq_true, ↓reduceIte] at hp
      split at hp <;> simp at hp
    · simp only [hau, hbu, Bool.false_eq_true, ↓reduceIte] at hp
      split at hp <;> simp at hp
    · rfl
  · let p : OrderedPair N := ⟨v, u, hgt⟩
    have hEdge : (⟨u, v, hne⟩ : OffDiagonal N) = p.backward := rfl
    rw [hEdge]
    have hp := congrArg Fin.val (hPair p)
    unfold pairOrientationState at hp
    cases hau : a p.backward <;> cases hbu : b p.backward
    · rfl
    · have hbRev : b p.forward = false := hb p.backward hbu
      simp only [hau, hbu, hbRev, Bool.false_eq_true, ↓reduceIte] at hp
      split at hp <;> simp at hp
    · have haRev : a p.forward = false := ha p.backward hau
      simp only [hau, hbu, haRev, Bool.false_eq_true, ↓reduceIte] at hp
      split at hp <;> simp at hp
    · rfl

-- Sum a natural quantity over the vertices or other indices of a finite type.
def finSum {n : Nat} (f : Fin n → Nat) : Nat := ((List.finRange n).map f).sum

end QBD
```

#### `QBD.Core.Timestamp` (`code/lean/QBD/Core/Timestamp.lean`)

```lean
module

public import QBD.Core.Walk

@[expose] public section

namespace QBD

universe u

/-- A directed adjacency table and the creation height at each coordinate. -/
structure TimestampedGraph (V : Type u) (Membership : Type := Bool) where
  E : Edge V → Membership
  H : Edge V → Nat

theorem TimestampedGraph.ext {V : Type u} {Membership : Type}
    {first second : TimestampedGraph V Membership}
    (adjacency : first.E = second.E) (heights : first.H = second.H) : first = second := by
  cases first
  cases second
  exact (TimestampedGraph.mk.injEq ..).mpr ⟨adjacency, heights⟩

def TimestampedGraph.toDiGraph {V : Type u} (G : TimestampedGraph V) : DiGraph V :=
  ⟨fun u v => G.E (u, v) = true⟩

abbrev TimestampedGraph.edges {V : Type u} (G : TimestampedGraph V) (e : Edge V) : Prop :=
  G.E e = true

abbrev TimestampedGraph.height {V : Type u} (G : TimestampedGraph V) : Edge V → Nat := G.H

@[simp] theorem TimestampedGraph.toDiGraph_adj {V : Type u} (G : TimestampedGraph V) (a b : V) :
    G.toDiGraph.Adj a b ↔ G.edges (a, b) := Iff.rfl

instance {V : Type u} (G : TimestampedGraph V) (a b : V) : Decidable (G.toDiGraph.Adj a b) :=
  inferInstanceAs (Decidable (G.E (a, b) = true))

def TimestampedGraph.ofOptionalHeights {V : Type u} (heightAt : Edge V → Option Nat) : TimestampedGraph V :=
  ⟨fun e => (heightAt e).isSome, fun e => (heightAt e).getD 0⟩

abbrev RelTimestampedGraph (V : Type u) := TimestampedGraph V Prop

abbrev RelTimestampedGraph.edges {V : Type u} (G : RelTimestampedGraph V) : Edge V → Prop := G.E

abbrev RelTimestampedGraph.height {V : Type u} (G : RelTimestampedGraph V) : Edge V → Nat := G.H

def TimestampedGraph.toRel {V : Type u} (G : TimestampedGraph V) : RelTimestampedGraph V :=
  ⟨G.edges, G.H⟩

@[simp] theorem TimestampedGraph.toRel_edges {V : Type u} (G : TimestampedGraph V) (e : Edge V) :
    G.toRel.edges e ↔ G.edges e := Iff.rfl

@[simp] theorem TimestampedGraph.toRel_height {V : Type u} (G : TimestampedGraph V) (e : Edge V) :
    G.toRel.height e = G.height e := rfl

/-- The heights increase across direct dependencies between occurrences. -/
def StrictCausalMonotonicity {Ω : Type u} (D : Ω → Ω → Prop) (h : Ω → Nat) : Prop :=
  ∀ ⦃ω η⦄, D ω η → h ω < h η

theorem StrictCausalMonotonicity.onReachable {Ω : Type u} {D : Ω → Ω → Prop} {h : Ω → Nat}
    (monotone : StrictCausalMonotonicity D h) : StrictCausalMonotonicity (Reachable D) h := by
  intro ω η path
  induction path with
  | single step => exact monotone step
  | tail _ step ih => exact Nat.lt_trans ih (monotone step)

theorem StrictCausalMonotonicity.dag {Ω : Type u} {D : Ω → Ω → Prop} {h : Ω → Nat}
    (monotone : StrictCausalMonotonicity D h) : (DiGraph.mk D).DAG :=
  fun ω loop => Nat.lt_irrefl (h ω) (monotone.onReachable loop)

variable {Ω : Type u}

-- An attained maximum among zero and the heights of the selected elements.
def AttainedHeightMaximum (selected : Ω → Prop) (h : Ω → Nat) (m : Nat) : Prop :=
  (∀ ω, selected ω → h ω ≤ m) ∧ (m = 0 ∨ ∃ ω, selected ω ∧ m = h ω)

/-- The maximum active incoming height, with zero included for a source without incoming edges. -/
def TimestampedGraph.incomingMaximum {N : Nat} (G : TimestampedGraph (Fin N)) (source : Fin N) : Nat :=
  (0 :: (inNeighbors G.E source).map (fun x => G.H (x, source))).max (by simp)

theorem TimestampedGraph.incomingMaximum_spec {N : Nat} (G : TimestampedGraph (Fin N))
    (source : Fin N) : AttainedHeightMaximum (fun x => G.E (x, source) = true)
      (fun x => G.H (x, source)) (G.incomingMaximum source) := by
  constructor
  · intro x incoming
    have listed : x ∈ inNeighbors G.E source := by simpa [inNeighbors] using incoming
    have listedHeight : G.H (x, source) ∈ (inNeighbors G.E source).map (fun y => G.H (y, source)) :=
      List.mem_map.2 ⟨x, listed, rfl⟩
    have heightListed := List.mem_cons_of_mem 0 listedHeight
    exact List.le_max_of_mem heightListed
  · have member : G.incomingMaximum source ∈ 0 :: (inNeighbors G.E source).map (fun x => G.H (x, source)) :=
      List.max_mem _
    rcases List.mem_cons.1 member with zero | heightListed
    · exact Or.inl zero
    · obtain ⟨x, listed, height⟩ := List.mem_map.1 heightListed
      exact Or.inr ⟨x, by simpa [inNeighbors] using listed, height.symm⟩

-- The shifted attained maximum at a later creation occurrence.
def ShiftedSourceMaximum (D : Ω → Ω → Prop) (h : Ω → Nat) (η : Ω) : Prop :=
  (1 ≤ h η ∧ ∀ ω, D ω η → h ω + 1 ≤ h η) ∧
  (h η = 1 ∨ ∃ ω, D ω η ∧ h η = h ω + 1)

-- The birth conditions on direct dependencies between creation occurrences.
structure CausalBirthRules (birth : Ω → Nat) (D : Ω → Ω → Prop) : Prop where
  initial_no_predecessors : ∀ η, birth η = 0 → ∀ ω, ¬ D ω η
  predecessor_earlier : ∀ {ω η}, D ω η → birth ω < birth η

-- Zero initialization and the source-maximum recurrence at later births.
def SourceMaximumHeight (birth : Ω → Nat) (D : Ω → Ω → Prop) (h : Ω → Nat) : Prop :=
  (∀ η, birth η = 0 → h η = 0) ∧
  (∀ η, 0 < birth η → ShiftedSourceMaximum D h η)

-- The later-birth floor and direct dependency bounds on a natural labeling.
def AdmissibleLabeling (birth : Ω → Nat) (D : Ω → Ω → Prop) (c : Ω → Nat) : Prop :=
  (∀ η, 0 < birth η → 1 ≤ c η) ∧ (∀ ω η, D ω η → c ω + 1 ≤ c η)

-- An admissible labeling bounded above pointwise by every admissible labeling.
def PointwiseLeastAdmissible (birth : Ω → Nat) (D : Ω → Ω → Prop) (h : Ω → Nat) : Prop :=
  AdmissibleLabeling birth D h ∧ ∀ c, AdmissibleLabeling birth D c → ∀ η, h η ≤ c η

-- The unshifted and shifted source-maximum specifications are equivalent.
/-- Adding one to an attained maximum with floor zero gives exactly the attained maximum
    of successor heights with floor one. Subtracting one recovers the original maximum. -/
theorem source_max_shifted_iff (D : Ω → Ω → Prop) (h : Ω → Nat) (η : Ω) :
    (∃ m, AttainedHeightMaximum (fun ω => D ω η) h m ∧ h η = 1 + m) ↔
    ShiftedSourceMaximum D h η := by
  constructor
  · intro ⟨m, ⟨bounds, attained⟩, recurrence⟩
    rw [Nat.add_comm 1 m] at recurrence
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · rw [recurrence]
      exact Nat.succ_le_succ (Nat.zero_le m)
    · intro ω predecessor
      rw [recurrence]
      exact Nat.succ_le_succ (bounds ω predecessor)
    · rcases attained with zero | ⟨ω, predecessor, equal⟩
      · exact Or.inl (recurrence.trans (congrArg (· + 1) zero))
      · exact Or.inr ⟨ω, predecessor, recurrence.trans (congrArg (· + 1) equal)⟩
  · intro ⟨⟨floor, bounds⟩, attained⟩
    have recurrence : h η = (h η - 1) + 1 := (Nat.sub_add_cancel floor).symm
    refine ⟨h η - 1, ⟨?_, ?_⟩, recurrence.trans (Nat.add_comm _ _)⟩
    · intro ω predecessor
      have bound := bounds ω predecessor
      rw [recurrence] at bound
      exact Nat.le_of_succ_le_succ bound
    · rcases attained with one | ⟨ω, predecessor, equal⟩
      · exact Or.inl (congrArg (· - 1) one)
      · exact Or.inr ⟨ω, predecessor, (congrArg (· - 1) equal).trans (Nat.add_sub_cancel _ _)⟩

-- The source-maximum height is admissible.
/-- The shifted recurrence supplies the later-birth floor and every direct dependency bound. -/
theorem source_max_is_admissible {birth : Ω → Nat} {D : Ω → Ω → Prop} {h : Ω → Nat}
    (birthRules : CausalBirthRules birth D) (source : SourceMaximumHeight birth D h) :
    AdmissibleLabeling birth D h := by
  constructor
  · intro η later
    exact (source.2 η later).1.1
  · intro ω η predecessor
    rcases Nat.eq_zero_or_pos (birth η) with initial | later
    · exact False.elim (birthRules.initial_no_predecessors η initial ω predecessor)
    · exact (source.2 η later).1.2 ω predecessor

end QBD
```

#### `QBD.Core` (`code/lean/QBD/Core.lean`)

```lean
module

public import QBD.Core.Graph
public import QBD.Core.Walk
public import QBD.Core.EdgePath
public import QBD.Core.Finite
public import QBD.Core.Timestamp
```

#### `QBD.Ch01.Defs` (`code/lean/QBD/Ch01/Defs.lean`)

```lean
module

public import QBD.Core

@[expose] public section

namespace QBD.Ch01

universe u v

/-- §1.2.3 Directed path, including paths of length zero. -/
abbrev DirectedPath {V : Type u} (G : DiGraph V) (a b : V) := Walk G a b

/-- §1.2.5 Simple directed two-path. -/
abbrev TwoPath {V : Type u} (G : DiGraph V) (a b c : V) := G.TwoPath a b c

/-- §1.2.6 Positive-length closed path, simple before returning to its start. -/
abbrev Cycle {V : Type u} {G : DiGraph V} {a : V} (path : DirectedPath G a a) := path.IsCycle

/-- §1.2.7 Directed two-cycle. -/
abbrev TwoCycle {V : Type u} (G : DiGraph V) (a b : V) := G.TwoCycle a b

/-- §1.2.8 Directed three-cycle. -/
abbrev ThreeCycle {V : Type u} (G : DiGraph V) (a b c : V) := G.ThreeCycle a b c

/-- §1.3.2 Proper duration from the path length and its edge heights in path order. -/
def emergentPhysicalTime {V : Type u} {Duration : Type v} {a b : V}
    (G : TimestampedGraph V) (f : Nat → List Nat → Duration)
    (path : DirectedPath G.toDiGraph a b) : Duration :=
  f path.length (path.edges.map G.H)

/-- §1.3.3 Global logical time counts forward updates from zero. -/
abbrev LogicalTime := Nat

/-- §1.4.2 A persistent abstract event in a fixed ambient vertex type. -/
abbrev AbstractEvent (N : Nat) := Fin N

/-- An edge creation record, with separate birth tick and causal height. -/
structure CreationOccurrence (N : Nat) where
  edge : Edge (AbstractEvent N)
  birth : LogicalTime
  height : Nat
  deriving DecidableEq

/-- §1.4.1 The active graph, its birth coordinates, and the retained creation ledger. -/
structure CausalGraphSubstrate (N : Nat) where
  tick : LogicalTime
  snapshot : TimestampedGraph (AbstractEvent N)
  activeBirth : Edge (AbstractEvent N) → LogicalTime
  ledger : List (CreationOccurrence N)

/-- §1.4.3 A causal relation is an ordered pair present in the active graph. -/
abbrev CausalRelation {N : Nat} (G : CausalGraphSubstrate N) :=
  {e : Edge (AbstractEvent N) // G.snapshot.E e = true}

/-- §1.4.4 The height of the active occurrence of a causal relation. -/
def creationTimestamp {N : Nat} (G : CausalGraphSubstrate N) (e : CausalRelation G) : Nat :=
  G.snapshot.H e.val

def CausalGraphSubstrate.activeOccurrence {N : Nat} (G : CausalGraphSubstrate N)
    (e : CausalRelation G) : CreationOccurrence N :=
  ⟨e.val, G.activeBirth e.val, creationTimestamp G e⟩

/-- The spatial and historical invariants of a well-formed substrate snapshot. -/
def CausalGraphSubstrate.Valid {N : Nat} (G : CausalGraphSubstrate N) : Prop :=
  CausalAdjacency G.snapshot.E ∧
  (∀ e, G.snapshot.E e = false → G.snapshot.H e = 0) ∧
  (∀ e : CausalRelation G, G.activeOccurrence e ∈ G.ledger) ∧
  (G.ledger.map (fun ω => (ω.edge, ω.birth))).Nodup ∧
  (∀ ω ∈ G.ledger, ω.birth ≤ G.tick) ∧
  (∀ ω ∈ G.ledger, ω.birth = 0 → ω.height = 0)

/-- §1.4.4 Height assigned to a new edge from `source`, using the input snapshot. -/
def newCreationHeight {N : Nat} (G : TimestampedGraph (AbstractEvent N))
    (source : AbstractEvent N) : Nat :=
  1 + G.incomingMaximum source

def addRecordedEdge {V : Type u} [DecidableEq V] (e : Edge V) (height : Nat)
    (G : TimestampedGraph V) : TimestampedGraph V :=
  ⟨updateAt G.E e true, updateAt G.H e height⟩

def deleteRecordedEdge {V : Type u} [DecidableEq V] (e : Edge V)
    (G : TimestampedGraph V) : TimestampedGraph V × Nat :=
  (⟨updateAt G.E e false, updateAt G.H e 0⟩, G.H e)

def addAdjacency {N : Nat} (u v : Fin N) (G : FinDiGraph N) : FinDiGraph N :=
  updateAt G (u, v) true

def delAdjacency {N : Nat} (u v : Fin N) (G : FinDiGraph N) : FinDiGraph N :=
  updateAt G (u, v) false

inductive VacuumTask (N : Nat) where
  | add (u v : AbstractEvent N)
  | del (u v : AbstractEvent N)

def VacuumTask.result {N : Nat} (task : VacuumTask N) (G : FinDiGraph N) : FinDiGraph N :=
  match task with
  | .add u v => addAdjacency u v G
  | .del u v => delAdjacency u v G

def VacuumTask.Legal {N : Nat} (task : VacuumTask N) (G : FinDiGraph N) : Prop :=
  match task with
  | .add u v => u ≠ v ∧ G (u, v) = false ∧ G (v, u) = false
  | .del u v => u ≠ v ∧ G (u, v) = true

/-- §1.5.1 Elementary tasks admissible at the input snapshot. -/
abbrev ElementaryTaskSpace {N : Nat} (G : CausalGraphSubstrate N) :=
  {task : VacuumTask N // task.Legal G.snapshot.E}

/-- §1.5.2 Insert one edge with its source-side height and append its creation record. -/
def edgeAdditionTask {N : Nat} (G : CausalGraphSubstrate N) (u v : AbstractEvent N)
    (_legal : (VacuumTask.add u v).Legal G.snapshot.E) : CausalGraphSubstrate N :=
  let height := newCreationHeight G.snapshot u
  let birth := G.tick + 1
  { tick := birth
    snapshot := addRecordedEdge (u, v) height G.snapshot
    activeBirth := updateAt G.activeBirth (u, v) birth
    ledger := G.ledger ++ [⟨(u, v), birth, height⟩] }

/-- §1.5.3 Delete an active edge while retaining its record in the ledger. -/
def edgeDeletionTask {N : Nat} (G : CausalGraphSubstrate N) (u v : AbstractEvent N)
    (_legal : (VacuumTask.del u v).Legal G.snapshot.E) : CausalGraphSubstrate N :=
  { tick := G.tick + 1
    snapshot := (deleteRecordedEdge (u, v) G.snapshot).1
    activeBirth := updateAt G.activeBirth (u, v) 0
    ledger := G.ledger }

def ElementaryTaskSpace.apply {N : Nat} {G : CausalGraphSubstrate N} :
    ElementaryTaskSpace G → CausalGraphSubstrate N
  | ⟨.add u v, legal⟩ => edgeAdditionTask G u v legal
  | ⟨.del u v, legal⟩ => edgeDeletionTask G u v legal

end QBD.Ch01
```

#### `QBD.Ch01.L1_3_5_FiniteInformationSubstrate` (`code/lean/QBD/Ch01/L1_3_5_FiniteInformationSubstrate.lean`)

```lean
module

public import QBD.Ch01.Defs

@[expose] public section

namespace QBD.Ch01

-- Ordered endpoint pairs of simple two-paths through a given middle vertex.
def simpleTwoPathsThrough {N : Nat} (G : FinDiGraph N) (w : Fin N) : List (Fin N × Fin N) :=
  ((inNeighbors G w).flatMap (fun v => (outNeighbors G w).map (fun u => (v, u)))).filter
    (fun (v, u) => decide (v ≠ w ∧ w ≠ u ∧ v ≠ u))

-- Count simple directed two-paths by their unique middle vertex.
def simpleTwoPathCount {N : Nat} (G : FinDiGraph N) : Nat :=
  finSum (fun w => (simpleTwoPathsThrough G w).length)

-- Project every simple two-path to its ordered return chord and deduplicate the result.
def candidateChords {N : Nat} (G : FinDiGraph N) : List (Fin N × Fin N) :=
  ((List.finRange N).flatMap (fun w => (simpleTwoPathsThrough G w).map Prod.swap)).eraseDups

-- Count the distinct ordered return chords supported by the graph's simple two-paths.
def candidateChordCount {N : Nat} (G : FinDiGraph N) : Nat := (candidateChords G).length

-- Keep exactly the simple two-paths that start at the least vertex and close into a directed cycle.
def canonicalTrianglesThrough {N : Nat} (G : FinDiGraph N) (w : Fin N) : List (Fin N × Fin N) :=
  (simpleTwoPathsThrough G w).filter (fun (v, u) => decide (v < w ∧ v < u) && G (u, v))

-- Count each directed triangle by the middle vertex of its least-start rotation.
def directedTriangleCount {N : Nat} (G : FinDiGraph N) : Nat :=
  finSum (fun w => (canonicalTrianglesThrough G w).length)

-- Pointwise bounds survive summation over a finite list.
/-- Adding the pointwise inequality at each list element bounds the sum. -/
private theorem sum_map_le {α : Type} {f g : α → Nat} (bound : ∀ x, f x ≤ g x) (xs : List α) :
    (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons x xs ih => exact Nat.add_le_add (bound x) ih

-- Summing a constant once per list element multiplies it by the length.
/-- Induction adds one copy of the constant for each element. -/
private theorem sum_map_const {α : Type} (xs : List α) (c : Nat) :
    (xs.map (fun _ => c)).sum = xs.length * c := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.succ_mul, Nat.add_comm]

-- The endpoint list contains exactly the simple two-paths through its middle vertex.
/-- Membership requires the two directed edges and all three pairwise distinctness conditions. -/
theorem simple_two_path_membership {N : Nat} (G : FinDiGraph N) (v w u : Fin N) :
    (v, u) ∈ simpleTwoPathsThrough G w ↔
      G (v, w) = true ∧ G (w, u) = true ∧ v ≠ w ∧ w ≠ u ∧ v ≠ u := by
  simp only [simpleTwoPathsThrough, List.mem_filter, List.mem_flatMap, List.mem_map,
    inNeighbors, outNeighbors, List.mem_finRange, true_and, Prod.mk.injEq, decide_eq_true_eq]
  constructor
  · rintro ⟨⟨source, incoming, target, outgoing, rfl, rfl⟩, distinct⟩
    exact ⟨incoming, outgoing, distinct⟩
  · rintro ⟨incoming, outgoing, distinct⟩
    exact ⟨⟨v, incoming, u, outgoing, rfl, rfl⟩, distinct⟩

-- Pairing distinct entries from two lists enumerates each ordered pair once.
/-- Each row is duplicate-free by distinct right entries, and different rows have different left entries. -/
private theorem paired_neighbors_nodup {α : Type} {xs ys : List α}
    (left : xs.Nodup) (right : ys.Nodup) :
    (xs.flatMap (fun x => ys.map (fun y => (x, y)))).Nodup := by
  induction xs with
  | nil => exact List.nodup_nil
  | cons x xs ih =>
    obtain ⟨fresh, rest⟩ := List.nodup_cons.1 left
    rw [List.flatMap_cons, List.nodup_append]
    refine ⟨?_, ih rest, ?_⟩
    · exact List.Pairwise.map (fun y => (x, y)) (fun _ _ different eq => different (congrArg Prod.snd eq)) right
    · intro first inRow second inRest equal
      subst second
      obtain ⟨y, _, firstPair⟩ := List.mem_map.1 inRow
      obtain ⟨z, inOtherRow, inOtherMap⟩ := List.mem_flatMap.1 inRest
      obtain ⟨q, _, otherPair⟩ := List.mem_map.1 inOtherMap
      have same : x = z := congrArg Prod.fst (firstPair.trans otherPair.symm)
      exact fresh (same.symm ▸ inOtherRow)

-- Each simple two-path is counted once in its middle-vertex list.
/-- Filtering the duplicate-free list of incoming and outgoing neighbor pairs preserves distinctness. -/
theorem simple_two_path_nodup {N : Nat} (G : FinDiGraph N) (w : Fin N) :
    (simpleTwoPathsThrough G w).Nodup := by
  unfold simpleTwoPathsThrough
  exact (paired_neighbors_nodup ((List.nodup_finRange N).filter _) ((List.nodup_finRange N).filter _)).filter _

-- Deduplication preserves distinct entries and never increases length.
/-- Retain the head and remove all its copies from the tail before continuing. -/
private theorem eraseDups_distinct_and_shorter {α : Type} [BEq α] [LawfulBEq α] (xs : List α) :
    xs.eraseDups.Nodup ∧ xs.eraseDups.length ≤ xs.length := by
  induction size : xs.length using Nat.strongRecOn generalizing xs with
  | ind n ih =>
    rw [← size]
    cases xs with
    | nil => exact ⟨List.nodup_nil, Nat.le_refl _⟩
    | cons x tail =>
      let remaining := tail.filter (fun y => !y == x)
      have lengthBound : remaining.length ≤ tail.length := List.length_filter_le _ _
      have decreases : remaining.length < n := size ▸ Nat.lt_succ_of_le lengthBound
      obtain ⟨distinct, shorter⟩ := ih remaining.length decreases remaining rfl
      rw [List.eraseDups_cons, List.nodup_cons]
      refine ⟨⟨?_, distinct⟩, Nat.succ_le_succ (Nat.le_trans shorter lengthBound)⟩
      intro member
      have kept := (List.mem_filter.1 (List.mem_eraseDups.1 member)).2
      simp at kept

-- The candidate list contains every supported ordered return chord exactly once.
/-- Projection sends `(v, w, u)` to `(u, v)` and deduplication retains its membership. -/
theorem candidate_chords_spec {N : Nat} (G : FinDiGraph N) :
    (candidateChords G).Nodup ∧ ∀ u v, (u, v) ∈ candidateChords G ↔
      ∃ w, (v, u) ∈ simpleTwoPathsThrough G w := by
  refine ⟨(eraseDups_distinct_and_shorter _).1, ?_⟩
  intro u v
  simp only [candidateChords, List.mem_eraseDups, List.mem_flatMap, List.mem_finRange,
    true_and, List.mem_map]
  constructor
  · rintro ⟨w, ⟨v', u'⟩, path, equal⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.injEq .. |>.mp equal
    exact ⟨w, path⟩
  · rintro ⟨w, path⟩
    exact ⟨w, (v, u), path, rfl⟩

-- The number of distinct supported chords is bounded by the simple two-path count.
/-- The projection produces one list entry per path, and deduplication can only reduce its length. -/
theorem candidate_chord_count_le_two_paths {N : Nat} (G : FinDiGraph N) :
    candidateChordCount G ≤ simpleTwoPathCount G := by
  unfold candidateChordCount candidateChords simpleTwoPathCount finSum
  refine Nat.le_trans (eraseDups_distinct_and_shorter _).2 ?_
  rw [List.length_flatMap]
  simp only [List.length_map]
  exact Nat.le_refl _

-- The triangle list at a middle vertex contains exactly the canonical directed cycles through it.
/-- Closing the path supplies the third edge. The strictly least start selects one rotation
    per cycle, and each selected path occurs once in its middle-vertex list. -/
theorem canonical_triangles_spec {N : Nat} (G : FinDiGraph N) (w : Fin N) :
    (canonicalTrianglesThrough G w).Nodup ∧ ∀ v u, (v, u) ∈ canonicalTrianglesThrough G w ↔
      G (v, w) = true ∧ G (w, u) = true ∧ G (u, v) = true ∧ v < w ∧ v < u ∧ w ≠ u := by
  refine ⟨(simple_two_path_nodup G w).filter _, ?_⟩
  intro v u
  simp only [canonicalTrianglesThrough, List.mem_filter, simple_two_path_membership,
    Bool.and_eq_true, decide_eq_true_eq]
  constructor
  · rintro ⟨⟨first, second, _, middleNe, _⟩, ⟨least, closes⟩⟩
    exact ⟨first, second, closes, least.1, least.2, middleNe⟩
  · rintro ⟨first, second, closes, beforeMiddle, beforeLast, middleNe⟩
    exact ⟨⟨first, second, fun eq => (Nat.ne_of_lt beforeMiddle) (congrArg Fin.val eq),
      middleNe, fun eq => (Nat.ne_of_lt beforeLast) (congrArg Fin.val eq)⟩,
      ⟨⟨beforeMiddle, beforeLast⟩, closes⟩⟩

-- The number of canonical directed triangles is bounded by the simple two-path count.
/-- At each middle vertex, the triangle list is a filter of the simple two-path list. -/
theorem directed_triangle_count_le_two_paths {N : Nat} (G : FinDiGraph N) :
    directedTriangleCount G ≤ simpleTwoPathCount G :=
  sum_map_le (fun _ => List.length_filter_le _ _) _

-- Count the full neighbor-pair list for one middle vertex.
/-- Each incoming neighbor gives a row with exactly one pair per outgoing neighbor. -/
private theorem two_path_count_at_le_degree_product {N : Nat} (G : FinDiGraph N) (w : Fin N) :
    (simpleTwoPathsThrough G w).length ≤ d_in G w * d_out G w := by
  unfold simpleTwoPathsThrough
  refine Nat.le_trans (List.length_filter_le _ _) ?_
  rw [List.length_flatMap]
  simpa only [List.length_map, d_in, d_out, sum_map_const] using
    (Nat.le_refl ((inNeighbors G w).length * (outNeighbors G w).length))

-- Count simple two-paths by the degree product and the uniform degree bound.
/-- Each middle vertex contributes at most its incoming times outgoing degree, which is at most `Δ²`. -/
theorem two_path_count_bound {N : Nat} (G : FinDiGraph N) (Δ : Nat)
    (degreeBound : ∀ w, d_in G w ≤ Δ ∧ d_out G w ≤ Δ) :
    simpleTwoPathCount G ≤ finSum (fun w => d_in G w * d_out G w) ∧
      finSum (fun w => d_in G w * d_out G w) ≤ N * Δ ^ 2 := by
  refine ⟨sum_map_le (two_path_count_at_le_degree_product G) _, ?_⟩
  have pointwise (w : Fin N) : d_in G w * d_out G w ≤ Δ ^ 2 := by
    rw [Nat.pow_succ, Nat.pow_one]
    exact Nat.mul_le_mul (degreeBound w).1 (degreeBound w).2
  have total := sum_map_le pointwise (List.finRange N)
  simpa only [finSum, sum_map_const, List.length_finRange] using total

-- The snapshot exponent is bounded by three times the uniform path-count bound.
/-- At most one return chord and at most one triangle per supporting path yield `A + 2C ≤ 3NΔ²`. -/
theorem trial_exponent_bound {N : Nat} (G : FinDiGraph N) (Δ A C : Nat)
    (degreeBound : ∀ w, d_in G w ≤ Δ ∧ d_out G w ≤ Δ)
    (additions : A ≤ simpleTwoPathCount G) (deletions : C ≤ simpleTwoPathCount G) :
    A + 2 * C ≤ 3 * Δ ^ 2 * N := by
  obtain ⟨paths, products⟩ := two_path_count_bound G Δ degreeBound
  have count := Nat.le_trans paths products
  rw [Nat.mul_assoc, Nat.mul_comm (Δ ^ 2) N]
  omega

-- The concrete graph-derived trial exponent requires only the uniform degree bound.
/-- Distinct supported return chords and canonical directed triangles are both bounded by
    the same simple two-path count, so the snapshot exponent bound applies directly. -/
theorem graph_trial_exponent_bound {N : Nat} (G : FinDiGraph N) (Δ : Nat)
    (degreeBound : ∀ w, d_in G w ≤ Δ ∧ d_out G w ≤ Δ) :
    candidateChordCount G + 2 * directedTriangleCount G ≤ 3 * Δ ^ 2 * N :=
  trial_exponent_bound G Δ (candidateChordCount G) (directedTriangleCount G) degreeBound
    (candidate_chord_count_le_two_paths G) (directed_triangle_count_le_two_paths G)

-- Sum the quantities at ticks `0` through `T - 1`.
def tickSum (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | T + 1 => tickSum f T + f T

-- The product of all deletion-trial outcome counts.
def deletionOutcomeProduct {C : Nat} (d : Fin C → Nat) : Nat := (List.ofFn d).prod

-- Support of the list of realized trial outcomes in a frozen snapshot.
/-- Each deletion trial contributes at most `4 = 2 ^ 2` possible outcomes. The binary
    addition outcomes contribute a factor of `2 ^ A` to the Cartesian product size. -/
theorem support_product_bound (A : Nat) {C : Nat} (d : Fin C → Nat) (bound : ∀ j, d j ≤ 4) :
    2 ^ A * deletionOutcomeProduct d ≤ 2 ^ (A + 2 * C) := by
  have productBound : ∀ {n : Nat} (f : Fin n → Nat), (∀ j, f j ≤ 4) →
      deletionOutcomeProduct f ≤ 2 ^ (2 * n) := by
    intro n
    induction n with
    | zero => intro f _; simp [deletionOutcomeProduct]
    | succ n ih =>
      intro f bounded
      have rest := ih (fun j => f j.succ) (fun j => bounded j.succ)
      change (List.ofFn f).prod ≤ 2 ^ (2 * (n + 1))
      rw [List.ofFn_succ, List.prod_cons, Nat.mul_succ, Nat.pow_add, Nat.mul_comm (2 ^ (2 * n))]
      exact Nat.mul_le_mul (bounded 0) rest
  rw [Nat.pow_add]
  exact Nat.mul_le_mul_left _ (productBound d bound)

-- Linear vertex growth gives the time-dependent bound on the snapshot exponent.
/-- Substitute the bound `N ≤ a + b * t` into the snapshot counting inequality. -/
theorem trial_exponent_linear_growth {N : Nat} (G : FinDiGraph N) (Δ A C a b t : Nat)
    (degreeBound : ∀ w, d_in G w ≤ Δ ∧ d_out G w ≤ Δ)
    (additions : A ≤ simpleTwoPathCount G) (deletions : C ≤ simpleTwoPathCount G)
    (growth : N ≤ a + b * t) : A + 2 * C ≤ 3 * Δ ^ 2 * (a + b * t) :=
  Nat.le_trans (trial_exponent_bound G Δ A C degreeBound additions deletions)
    (Nat.mul_le_mul_left _ growth)

-- A pointwise comparison remains valid after summation over a horizon.
/-- The new tick at each induction step contributes its pointwise inequality. -/
private theorem tickSum_mono {f g : Nat → Nat} {T : Nat} (bound : ∀ t, t < T → f t ≤ g t) :
    tickSum f T ≤ tickSum g T := by
  induction T with
  | zero => exact Nat.le_refl _
  | succ T ih =>
    exact Nat.add_le_add (ih (fun t ht => bound t (Nat.lt_trans ht (Nat.lt_succ_self T))))
      (bound T (Nat.lt_succ_self T))

-- A constant factor can be taken out of a tick sum.
/-- Distributivity gives the factorization at every successor horizon. -/
private theorem tickSum_mul (c : Nat) (f : Nat → Nat) (T : Nat) :
    tickSum (fun t => c * f t) T = c * tickSum f T := by
  induction T with
  | zero => simp [tickSum]
  | succ T ih => simp only [tickSum, ih, Nat.mul_add]

-- Sum an affine bound by counting the constant term and summing the tick indices.
/-- Induction gives `a * T` for the constant term and `b` times the sum of tick indices. -/
private theorem tickSum_affine (a b T : Nat) :
    tickSum (fun t => a + b * t) T = a * T + b * tickSum id T := by
  induction T with
  | zero => simp [tickSum]
  | succ T ih =>
    simp only [tickSum, ih, id, Nat.mul_succ a T, Nat.mul_add]
    ac_rfl

-- Exact twice-triangular sum of the tick indices.
/-- Doubling the sum of tick indices below `T` gives the product `T * (T - 1)`. -/
theorem twice_tick_index_sum (T : Nat) : 2 * tickSum id T = T * (T - 1) := by
  induction T with
  | zero => rfl
  | succ T ih =>
    rw [tickSum, Nat.mul_add, ih]
    cases T with
    | zero => rfl
    | succ k =>
      simp only [id, Nat.succ_sub_one]
      rw [Nat.succ_mul (k + 1) (k + 1), Nat.mul_succ (k + 1) k]
      omega

-- Exact doubled horizon sum of the affine exponent bound.
/-- Factor out the degree coefficient and apply the twice-triangular identity to the linear term. -/
theorem twice_quadratic_horizon_sum (Δ a b T : Nat) :
    2 * tickSum (fun t => 3 * Δ ^ 2 * (a + b * t)) T =
      3 * Δ ^ 2 * (2 * a * T + b * T * (T - 1)) := by
  rw [tickSum_mul, tickSum_affine]
  calc
    _ = 3 * Δ ^ 2 * (2 * a * T + b * (2 * tickSum id T)) := by
      rw [Nat.mul_left_comm 2, Nat.mul_add]
      congr 1 <;> ac_rfl
    _ = _ := by rw [twice_tick_index_sum, Nat.mul_assoc b]

-- The sum of trial exponents is bounded by the quadratic horizon expression.
/-- Substitute the per-tick affine bounds and replace the index sum by its exact closed form.
    The numerator of the division by two is even by the doubled index-sum identity. -/
theorem trial_exponent_horizon_bound (A C : Nat → Nat) (Δ a b T : Nat)
    (pointwise : ∀ t, t < T → A t + 2 * C t ≤ 3 * Δ ^ 2 * (a + b * t)) :
    tickSum (fun t => A t + 2 * C t) T ≤
      3 * Δ ^ 2 * (a * T + b * T * (T - 1) / 2) := by
  refine Nat.le_trans (tickSum_mono pointwise) ?_
  rw [tickSum_mul, tickSum_affine, Nat.mul_assoc b, ← twice_tick_index_sum]
  have exactDivision : b * (2 * tickSum id T) / 2 = b * tickSum id T := by
    rw [Nat.mul_comm 2, ← Nat.mul_assoc, Nat.mul_div_cancel _ (by decide : 0 < 2)]
  rw [exactDivision]
  exact Nat.le_refl _

-- Apply the horizon bound to a family of snapshots with uniformly bounded degrees.
/-- The graph hypotheses at each tick give the pointwise trial bounds consumed by the horizon sum. -/
theorem substrate_horizon_bound (N A C : Nat → Nat) (G : (t : Nat) → FinDiGraph (N t)) (Δ a b T : Nat)
    (degreeBound : ∀ t, t < T → ∀ w, d_in (G t) w ≤ Δ ∧ d_out (G t) w ≤ Δ)
    (additions : ∀ t, t < T → A t ≤ simpleTwoPathCount (G t))
    (deletions : ∀ t, t < T → C t ≤ simpleTwoPathCount (G t))
    (growth : ∀ t, t < T → N t ≤ a + b * t) :
    tickSum (fun t => A t + 2 * C t) T ≤ 3 * Δ ^ 2 * (a * T + b * T * (T - 1) / 2) :=
  trial_exponent_horizon_bound A C Δ a b T (fun t ht =>
    trial_exponent_linear_growth (G t) Δ (A t) (C t) a b t
      (degreeBound t ht) (additions t ht) (deletions t ht) (growth t ht))

/-- The quadratic horizon bound with both trial counts derived from each input graph. -/
theorem graph_trial_exponent_horizon_bound (N : Nat → Nat) (G : (t : Nat) → FinDiGraph (N t))
    (Δ a b T : Nat) (degreeBound : ∀ t, t < T → ∀ w, d_in (G t) w ≤ Δ ∧ d_out (G t) w ≤ Δ)
    (growth : ∀ t, t < T → N t ≤ a + b * t) :
    tickSum (fun t => candidateChordCount (G t) + 2 * directedTriangleCount (G t)) T ≤
      3 * Δ ^ 2 * (a * T + b * T * (T - 1) / 2) :=
  trial_exponent_horizon_bound (fun t => candidateChordCount (G t))
    (fun t => directedTriangleCount (G t)) Δ a b T fun t within =>
      Nat.le_trans (graph_trial_exponent_bound (G t) Δ (degreeBound t within))
        (Nat.mul_le_mul_left _ (growth t within))

end QBD.Ch01

#print axioms QBD.Ch01.support_product_bound
#print axioms QBD.Ch01.substrate_horizon_bound
#print axioms QBD.Ch01.graph_trial_exponent_horizon_bound
```

#### `QBD.Ch01.L1_5_5_RelationalVertexEmergence` (`code/lean/QBD/Ch01/L1_5_5_RelationalVertexEmergence.lean`)

```lean
module

public import QBD.Ch01.Defs

@[expose] public section

namespace QBD.Ch01

-- The ambient vertex set in its canonical order, including isolated vertices.
def ambientVertices {N : Nat} (_G : FinDiGraph N) : List (Fin N) := List.finRange N

-- All snapshots of a run, including the input and final snapshots.
def vacuumTrace {N : Nat} (G : FinDiGraph N) : List (VacuumTask N) → List (FinDiGraph N)
  | [] => [G]
  | task :: rest => G :: vacuumTrace (task.result G) rest

-- Every task in a sequence is checked against its own input snapshot.
def LegalVacuumSequence {N : Nat} (G : FinDiGraph N) : List (VacuumTask N) → Prop
  | [] => True
  | task :: rest => task.Legal G ∧ LegalVacuumSequence (task.result G) rest

-- Positive total degree is exactly edge incidence.
/-- A vertex is active precisely when it is the source or target of some present directed edge. -/
theorem active_vertex_iff_incident {N : Nat} (G : FinDiGraph N) (x : Fin N) :
    V_act G x ↔ ∃ y, G (y, x) = true ∨ G (x, y) = true := by
  have incoming : 0 < d_in G x ↔ ∃ y, G (y, x) = true := by
    simp only [d_in, inNeighbors, ← List.countP_eq_length_filter,
      List.countP_pos_iff, List.mem_finRange, true_and]
  have outgoing : 0 < d_out G x ↔ ∃ y, G (x, y) = true := by
    simp only [d_out, outNeighbors, ← List.countP_eq_length_filter,
      List.countP_pos_iff, List.mem_finRange, true_and]
  constructor
  · intro active
    have positive : 0 < d_in G x ∨ 0 < d_out G x := by
      change 0 < d_in G x + d_out G x at active
      omega
    rcases positive with input | output
    · obtain ⟨y, edge⟩ := incoming.1 input
      exact ⟨y, Or.inl edge⟩
    · obtain ⟨y, edge⟩ := outgoing.1 output
      exact ⟨y, Or.inr edge⟩
  · rintro ⟨y, edge | edge⟩
    · have positive := incoming.2 ⟨y, edge⟩
      change 0 < d_in G x + d_out G x
      omega
    · have positive := outgoing.2 ⟨y, edge⟩
      change 0 < d_in G x + d_out G x
      omega

-- A one-coordinate update replaces exactly one contribution to a duplicate-free count.
/-- The updated count plus the old bit equals the old count plus the new bit when the key
    occurs. With the key absent, the old and new contributions are both zero. -/
private theorem countP_updateAt {α : Type} [DecidableEq α] (f : α → Bool) (key : α) (value : Bool)
    (xs : List α) (distinct : xs.Nodup) :
    xs.countP (updateAt f key value) + (if key ∈ xs then (f key).toNat else 0) =
      xs.countP f + (if key ∈ xs then value.toNat else 0) := by
  induction xs with
  | nil => simp
  | cons x tail ih =>
    obtain ⟨fresh, rest⟩ := List.nodup_cons.1 distinct
    by_cases here : x = key
    · subst x
      have unchanged : tail.countP (updateAt f key value) = tail.countP f := by
        apply List.countP_congr
        intro y member
        have different : y ≠ key := fun equal => fresh (equal ▸ member)
        simp [updateAt, different]
      rw [List.countP_cons, List.countP_cons, unchanged]
      simp only [List.mem_cons, true_or]
      cases f key <;> cases value <;> simp [updateAt, Bool.toNat, Nat.add_comm, Nat.add_left_comm]
    · have unchanged : updateAt f key value x = f x := by simp [updateAt, here]
      rw [List.countP_cons, List.countP_cons, unchanged]
      simp only [List.mem_cons, Ne.symm here, false_or]
      have counts := ih rest
      omega

-- Outgoing degree changes only in the row of the edited edge's source.
/-- Apply the one-coordinate count identity to the source row. All other rows are unchanged. -/
private theorem out_degree_update {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (value : Bool) :
    d_out (updateAt G (u, v) value) x + (if x = u then (G (u, v)).toNat else 0) =
      d_out G x + (if x = u then value.toNat else 0) := by
  by_cases source : x = u
  · subst x
    have counts := countP_updateAt (fun y => G (u, y)) v value (List.finRange N) (List.nodup_finRange N)
    unfold updateAt at counts
    simpa [d_out, outNeighbors, ← List.countP_eq_length_filter, updateAt] using counts
  · simp [d_out, outNeighbors, updateAt, source]

-- Incoming degree changes only in the column of the edited edge's target.
/-- Apply the one-coordinate count identity to the target column. All other columns are unchanged. -/
private theorem in_degree_update {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (value : Bool) :
    d_in (updateAt G (u, v) value) x + (if x = v then (G (u, v)).toNat else 0) =
      d_in G x + (if x = v then value.toNat else 0) := by
  by_cases target : x = v
  · subst x
    have counts := countP_updateAt (fun y => G (y, v)) u value (List.finRange N) (List.nodup_finRange N)
    unfold updateAt at counts
    simpa [d_in, inNeighbors, ← List.countP_eq_length_filter, updateAt] using counts
  · simp [d_in, inNeighbors, updateAt, target]

-- The outgoing degree change from inserting an absent pair.
/-- Only the source gains an outgoing edge. -/
theorem add_out_degree {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (absent : G (u, v) = false) :
    d_out (addAdjacency u v G) x = d_out G x + (if x = u then 1 else 0) := by
  simpa [addAdjacency, absent, Bool.toNat] using out_degree_update G u v x true

-- The incoming degree change from inserting an absent pair.
/-- Only the target gains an incoming edge. -/
theorem add_in_degree {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (absent : G (u, v) = false) :
    d_in (addAdjacency u v G) x = d_in G x + (if x = v then 1 else 0) := by
  simpa [addAdjacency, absent, Bool.toNat] using in_degree_update G u v x true

-- The total incidence change from inserting an absent pair.
/-- Sum the outgoing and incoming changes to add one contribution at each endpoint. -/
theorem add_total_degree {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (absent : G (u, v) = false) :
    d_tot (addAdjacency u v G) x = d_tot G x + (if x = u then 1 else 0) + (if x = v then 1 else 0) := by
  unfold d_tot
  rw [add_out_degree G u v x absent, add_in_degree G u v x absent]
  ac_rfl

-- Addition activates both endpoints and retains all previously active vertices.
/-- The degree increments make each endpoint active and leave all other degrees unchanged. -/
theorem add_active_vertices {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (absent : G (u, v) = false) :
    V_act (addAdjacency u v G) x ↔ V_act G x ∨ x = u ∨ x = v := by
  unfold V_act
  rw [add_total_degree G u v x absent]
  by_cases source : x = u <;> by_cases target : x = v <;> simp [source, target] <;> omega

-- The outgoing degree change from deleting a present pair.
/-- The source loses one outgoing incidence. The additive form avoids truncated subtraction. -/
theorem del_out_degree {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (present : G (u, v) = true) :
    d_out (delAdjacency u v G) x + (if x = u then 1 else 0) = d_out G x := by
  simpa [delAdjacency, present, Bool.toNat] using out_degree_update G u v x false

-- The incoming degree change from deleting a present pair.
/-- The target loses one incoming incidence. The additive form records the exact loss. -/
theorem del_in_degree {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (present : G (u, v) = true) :
    d_in (delAdjacency u v G) x + (if x = v then 1 else 0) = d_in G x := by
  simpa [delAdjacency, present, Bool.toNat] using in_degree_update G u v x false

-- The total incidence change from deleting a present pair.
/-- Add the incoming and outgoing losses to the new degree to recover the old degree. -/
theorem del_total_degree {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (present : G (u, v) = true) :
    d_tot (delAdjacency u v G) x + (if x = u then 1 else 0) + (if x = v then 1 else 0) = d_tot G x := by
  have output := del_out_degree G u v x present
  have input := del_in_degree G u v x present
  unfold d_tot
  omega

-- Deletion removes an endpoint from the active set exactly at old degree one.
/-- Distinct endpoints lose one incidence each, and every other total degree is unchanged. -/
theorem del_active_vertices {N : Nat} (G : FinDiGraph N) (u v x : Fin N)
    (distinct : u ≠ v) (present : G (u, v) = true) :
    V_act (delAdjacency u v G) x ↔ V_act G x ∧ ¬ ((x = u ∨ x = v) ∧ d_tot G x = 1) := by
  have oneLoss {old new : Nat} (loss : new + 1 = old) : 0 < new ↔ 0 < old ∧ old ≠ 1 := by
    constructor
    · intro positive
      exact ⟨by omega, fun one => by omega⟩
    · intro ⟨_, notOne⟩
      exact Nat.pos_of_ne_zero (fun zero => notOne (by omega))
  have balance := del_total_degree G u v x present
  unfold V_act
  by_cases source : x = u
  · have target : x ≠ v := fun equal => distinct (source.symm.trans equal)
    rw [ite_eq_left source, ite_eq_right target, Nat.add_zero] at balance
    simp only [show x = u ∨ x = v from Or.inl source, true_and]
    exact oneLoss balance
  · by_cases target : x = v
    · rw [ite_eq_right source, ite_eq_left target, Nat.add_zero] at balance
      simp only [show x = u ∨ x = v from Or.inr target, true_and]
      exact oneLoss balance
    · simp only [ite_eq_right source, ite_eq_right target, Nat.add_zero] at balance
      simp [source, target, balance]

-- Legal primitive tasks preserve irreflexivity and asymmetry.
/-- The diagonal is untouched. Insertion checks the reverse edge, and deletion only removes an edge. -/
theorem vacuum_task_preserves_causality {N : Nat} (G : FinDiGraph N) (task : VacuumTask N)
    (causal : CausalAdjacency G) (legal : task.Legal G) : CausalAdjacency (task.result G) := by
  have diagonalUnchanged (u v x : Fin N) (different : u ≠ v) (value : Bool) :
      updateAt G (u, v) value (x, x) = false := by
    have other : (x, x) ≠ (u, v) := by
      intro equal
      obtain ⟨source, target⟩ := Prod.mk.injEq .. |>.mp equal
      exact different (source.symm.trans target)
    simp [updateAt, other, causal.1 x]
  cases task with
  | add u v =>
    obtain ⟨different, _, reverseAbsent⟩ := legal
    refine ⟨fun x => diagonalUnchanged u v x different true, ?_⟩
    intro x y present
    change updateAt G (u, v) true (x, y) = true at present
    change updateAt G (u, v) true (y, x) = false
    by_cases edited : (x, y) = (u, v)
    · obtain ⟨rfl, rfl⟩ := Prod.mk.injEq .. |>.mp edited
      simp [updateAt, Ne.symm different, reverseAbsent]
    · have wasPresent : G (x, y) = true := by simpa [updateAt, edited] using present
      have reverseUnedited : (y, x) ≠ (u, v) := by
        intro equal
        obtain ⟨rfl, rfl⟩ := Prod.mk.injEq .. |>.mp equal
        rw [reverseAbsent] at wasPresent
        contradiction
      simp [updateAt, reverseUnedited, causal.2 x y wasPresent]
  | del u v =>
    obtain ⟨different, _⟩ := legal
    refine ⟨fun x => diagonalUnchanged u v x different false, ?_⟩
    intro x y present
    change updateAt G (u, v) false (x, y) = true at present
    change updateAt G (u, v) false (y, x) = false
    have wasPresent : G (x, y) = true := by
      unfold updateAt at present
      split at present
      · contradiction
      · exact present
    unfold updateAt
    split
    · rfl
    · exact causal.2 x y wasPresent

-- Ambient vertices and incidence throughout any finite primitive sequence.
/-- Every snapshot stays on the same `Fin N`. Its ambient enumeration is unchanged,
    and its active vertices are precisely the endpoints of its present edges. -/
theorem ambient_vertex_set_invariant {N : Nat} (G : FinDiGraph N) (tasks : List (VacuumTask N)) :
    ∀ S ∈ vacuumTrace G tasks,
      ambientVertices S = ambientVertices G ∧ (ambientVertices S).length = N ∧
      (∀ x, V_act S x ↔ ∃ y, S (y, x) = true ∨ S (x, y) = true) := by
  intro S _
  exact ⟨rfl, List.length_finRange, active_vertex_iff_incident S⟩

-- Causal adjacency holds at every step of a finite legal sequence.
/-- Induction checks each legal edit against its input and propagates the causal adjacency conditions. -/
theorem vacuum_trace_preserves_causality {N : Nat} (G : FinDiGraph N) (tasks : List (VacuumTask N))
    (causal : CausalAdjacency G) (legal : LegalVacuumSequence G tasks) :
    ∀ S ∈ vacuumTrace G tasks, CausalAdjacency S := by
  induction tasks generalizing G with
  | nil =>
    intro S member
    have same : S = G := by simpa [vacuumTrace] using member
    exact same.symm ▸ causal
  | cons task rest ih =>
    intro S member
    rcases List.mem_cons.1 member with same | later
    · exact same.symm ▸ causal
    · exact ih (task.result G) (vacuum_task_preserves_causality G task causal legal.1) legal.2 S later

/-- The vertex type belongs to the graph state, and can vary between initial states. -/
structure DynamicCausalGraph where
  V : Type u
  decEq : DecidableEq V
  edges : Edge V → Bool

/-- Each primitive is indexed by the state whose vertices it edits. -/
inductive DynamicEdit (G : DynamicCausalGraph.{u}) where
  | add (source target : G.V)
  | del (source target : G.V)

def DynamicEdit.endpoints {G : DynamicCausalGraph.{u}} : DynamicEdit G → Edge G.V
  | .add u v | .del u v => (u, v)

def DynamicEdit.apply {G : DynamicCausalGraph.{u}} (edit : DynamicEdit G) : DynamicCausalGraph.{u} :=
  letI := G.decEq
  { G with edges := updateAt G.edges edit.endpoints (match edit with | .add .. => true | .del .. => false) }

def DynamicCausalGraph.Incident (G : DynamicCausalGraph.{u}) (x : G.V) : Prop :=
  ∃ y, G.edges (y, x) = true ∨ G.edges (x, y) = true

/-- A primitive leaves incidence unchanged away from its two endpoints. -/
theorem dynamic_edit_preserves_carrier {G : DynamicCausalGraph.{u}} (edit : DynamicEdit G) :
    edit.apply.V = G.V ∧ ∀ x : G.V, x ≠ edit.endpoints.1 → x ≠ edit.endpoints.2 →
      (edit.apply.Incident x ↔ G.Incident x) := by
  refine ⟨rfl, ?_⟩
  intro x notSource notTarget
  have incoming (y : G.V) : (y, x) ≠ edit.endpoints :=
    fun equal => notTarget (congrArg Prod.snd equal)
  have outgoing (y : G.V) : (x, y) ≠ edit.endpoints :=
    fun equal => notSource (congrArg Prod.fst equal)
  simp [DynamicCausalGraph.Incident, DynamicEdit.apply, updateAt, incoming, outgoing]

/-- Each subsequent primitive edits the graph resulting from its predecessor. -/
inductive DynamicTrace : DynamicCausalGraph.{u} → Type (u + 1) where
  | nil (G) : DynamicTrace G
  | cons {G} (edit : DynamicEdit G) (rest : DynamicTrace edit.apply) : DynamicTrace G

def DynamicTrace.resultEdges {G : DynamicCausalGraph.{u}} : DynamicTrace G → Edge G.V → Bool
  | .nil G => G.edges
  | .cons _ rest => rest.resultEdges

def DynamicTrace.apply {G : DynamicCausalGraph.{u}} (trace : DynamicTrace G) : DynamicCausalGraph.{u} :=
  { G with edges := trace.resultEdges }

def DynamicTrace.Touches {G : DynamicCausalGraph.{u}} : DynamicTrace G → G.V → Prop
  | .nil _, _ => False
  | .cons edit rest, x => x = edit.endpoints.1 ∨ x = edit.endpoints.2 ∨ rest.Touches x

/-- Incidence can change over a finite trace only at a vertex touched by some edit. -/
theorem dynamic_trace_preserves_carrier {G : DynamicCausalGraph.{u}} (trace : DynamicTrace G) :
    trace.apply.V = G.V ∧ ∀ x : G.V, ¬ trace.Touches x →
      (trace.apply.Incident x ↔ G.Incident x) := by
  refine ⟨rfl, ?_⟩
  induction trace with
  | nil => intro x _; rfl
  | cons edit rest ih =>
    intro x untouched
    change ¬ (x = edit.endpoints.1 ∨ x = edit.endpoints.2 ∨ rest.Touches x) at untouched
    exact (ih x (fun touched => untouched (Or.inr (Or.inr touched)))).trans
      ((dynamic_edit_preserves_carrier edit).2 x
        (fun equal => untouched (Or.inl equal)) (fun equal => untouched (Or.inr (Or.inl equal))))

end QBD.Ch01

#print axioms QBD.Ch01.ambient_vertex_set_invariant
#print axioms QBD.Ch01.vacuum_trace_preserves_causality
#print axioms QBD.Ch01.dynamic_edit_preserves_carrier
#print axioms QBD.Ch01.dynamic_trace_preserves_carrier
```

#### `QBD.Ch02.Defs` (`code/lean/QBD/Ch02/Defs.lean`)

```lean
module

public import QBD.Core
public import QBD.Ch01.Defs

@[expose] public section

namespace QBD.Ch02

universe u

/-- §2.1.1 Axiom 1. Each active edge has distinct endpoints and excludes its reverse. -/
def DirectedCausalLink {V : Type u} (E : V → V → Prop) : Prop :=
  ∀ u v, E u v → u ≠ v ∧ ¬ E v u

/-- Exclude a direct bypass and alternative middle vertices. -/
def UniqueTwoPathSupport {V : Type u} (E : V → V → Prop) (v w u : V) : Prop :=
  ¬ E v u ∧ (∀ x, E v x ∧ E x u → x = w)

def IsCompliant2Path {V : Type u} (E : V → V → Prop) (v w u : V) : Prop :=
  E v w ∧ E w u ∧ UniqueTwoPathSupport E v w u

/-- §2.3.1 Axiom 2. The return chord of this simple two-path passes candidate-relative PUC. -/
def GeometricConstructibility {V : Type u} (G : DiGraph V) (v w u : V) : Prop :=
  G.TwoPath v w u ∧ UniqueTwoPathSupport G.Adj v w u

/-- A simple directed witness with at least two edges and strictly increasing active heights. -/
def IsMediatedPath {V : Type u} (G : RelTimestampedGraph V) (a b : V)
    (path : List (Edge V)) : Prop :=
  2 ≤ path.length ∧ DirectedEdgePath G.edges a b path ∧
    IsEdgePathMonotone G.height path ∧ IsSimple a path

def Mediated {V : Type u} (G : RelTimestampedGraph V) (a b : V) : Prop :=
  ∃ path, IsMediatedPath G a b path

/-- §2.7.1 Axiom 3. The nonempty closure of effective influence is irreflexive. -/
def AcyclicEffectiveCausality {V : Type u} (G : RelTimestampedGraph V) : Prop :=
  (DiGraph.mk (Mediated G)).DAG

def ThreeDistinct {V : Type u} (v w u : V) : Prop := v ≠ w ∧ v ≠ u ∧ w ≠ u

structure FourDistinct {V : Type u} (v w u x : V) : Prop where
  vw : v ≠ w
  vu : v ≠ u
  vx : v ≠ x
  wu : w ≠ u
  wx : w ≠ x
  ux : u ≠ x

def IsCreationHeight {V : Type u} (G : RelTimestampedGraph V) (source : V) (height : Nat) : Prop :=
  ∃ m, height = 1 + m ∧ AttainedHeightMaximum (fun x => G.edges (x, source))
    (fun x => G.height (x, source)) m

end QBD.Ch02
```

#### `QBD.Ch03.Defs` (`code/lean/QBD/Ch03/Defs.lean`)

```lean
module

public import QBD.Core
public import QBD.Ch01.Defs
public import QBD.Ch02.Defs

@[expose] public section

namespace QBD.Ch03

universe u

/-- §3.1.2. An initial rooted digraph with bounded branching and reachability,
and a unique parent wherever one exists. -/
structure VacuumTopology (N : Nat) where
  E : FinDiGraph N
  r : Fin N
  branching : Nat
  horizon : Nat
  root_no_incoming : ∀ x, E (x, r) = false
  non_reconvergence : ∀ x y z, E (x, z) = true → E (y, z) = true → x = y
  bounded_branching : ∀ x, d_out E x ≤ branching
  reachable : ∀ v, ∃ p : Walk E.toDiGraph r v, p.length ≤ horizon

namespace VacuumTopology

variable {N : Nat} (G : VacuumTopology N)

abbrev D (x y : Fin N) : Prop := G.E (x, y) = true
abbrev U (x y : Fin N) : Prop := G.D x y ∨ G.D y x
abbrev directed : DiGraph (Fin N) := G.E.toDiGraph
abbrev undirected : DiGraph (Fin N) := ⟨G.U⟩
abbrev parents := inNeighbors G.E
abbrev children := outNeighbors G.E
abbrev indegree := d_in G.E
abbrev outdegree := d_out G.E

def initialSnapshot : TimestampedGraph (Fin N) := ⟨G.E, fun _ => 0⟩

noncomputable def rootPath (v : Fin N) : Walk G.directed G.r v := Classical.choose (G.reachable v)

noncomputable def depth (v : Fin N) : Nat := (G.rootPath v).length

structure RegularBranching (b : Nat) : Prop where
  degree_bound : 3 ≤ b
  root_degree : G.outdegree G.r = b
  internal_degree : ∀ v, v ≠ G.r → 0 < G.outdegree v → G.outdegree v = b - 1

end VacuumTopology

/-- §3.2.1. A full outward trivalent fragment with a common positive leaf depth. -/
structure RegularBetheFragment {N : Nat} (G : VacuumTopology N) (d : Nat) : Prop where
  positive_depth : 0 < d
  branching : G.RegularBranching 3
  depth_bound : ∀ v, G.depth v ≤ d
  leaves_at_depth : ∀ v, G.outdegree v = 0 ↔ G.depth v = d

/-- §3.3.1. A timestamped active snapshot with finite vertex and active-edge labels. -/
structure AnnotatedStateSpace (N vertexLabels edgeLabels : Nat) where
  snapshot : TimestampedGraph (Fin N)
  vertexLabel : Fin N → Fin vertexLabels
  edgeLabel : {e : Edge (Fin N) // snapshot.edges e} → Fin edgeLabels

structure GraphAutomorphism (V : Type u) (E : Edge V → Prop) where
  perm : V → V
  bijective : Function.Injective perm ∧ ∀ y, ∃ x, perm x = y
  preserves_edges : ∀ u v, E (perm u, perm v) ↔ E (u, v)

structure AnnotatedAutomorphism {N nv ne : Nat} (G : AnnotatedStateSpace N nv ne) extends
    GraphAutomorphism (Fin N) G.snapshot.edges where
  height : ∀ u v, G.snapshot.edges (u, v) →
    G.snapshot.height (perm u, perm v) = G.snapshot.height (u, v)
  vertex : ∀ u, G.vertexLabel (perm u) = G.vertexLabel u
  edge : ∀ u v (active : G.snapshot.edges (u, v)),
    G.edgeLabel ⟨(perm u, perm v), (preserves_edges u v).mpr active⟩ = G.edgeLabel ⟨(u, v), active⟩

/-- §3.3.2. Eligibility, footprints, proposals, and deterministic joint updates respect relabeling. -/
structure FormalSymmetryFramework (Symmetry State Site Footprint Proposal : Type u) where
  relabelState : Symmetry → State → State
  relabelSite : Symmetry → Site → Site
  relabelFootprint : Symmetry → Footprint → Footprint
  relabelProposal : Symmetry → Proposal → Proposal
  footprint : Site → Footprint
  proposal : Site → Proposal
  eligible : State → Site → Prop
  update : State → (Site → Prop) → State
  site_bijective : ∀ g, Function.Injective (relabelSite g) ∧ ∀ y, ∃ x, relabelSite g x = y
  footprint_equivariant : ∀ g s, footprint (relabelSite g s) = relabelFootprint g (footprint s)
  proposal_equivariant : ∀ g s, proposal (relabelSite g s) = relabelProposal g (proposal s)
  eligibility_equivariant : ∀ g x s, eligible (relabelState g x) (relabelSite g s) ↔ eligible x s
  joint_equivariant : ∀ g x selected, relabelState g (update x selected) =
    update (relabelState g x) (fun s => ∃ t, selected t ∧ relabelSite g t = s)

/-- §3.5.1. A fixed mask on the off-diagonal occupancy basis. -/
structure GeneralizedStabilizerFormulation (N : Nat) where
  forbidden : OffDiagonal N → Bool

namespace GeneralizedStabilizerFormulation

variable {N : Nat} (F : GeneralizedStabilizerFormulation N)

def Valid (x : LoopFreeAdjacency N) : Prop :=
  AsymmetricAdjacency x ∧ ∀ e, F.forbidden e = true → x e = false

abbrev Configurations := {x : LoopFreeAdjacency N // F.Valid x}

def cycleKeeps (x : LoopFreeAdjacency N) (e : OffDiagonal N) : Bool := !(x e && x e.reverse)

def localityKeeps (x : LoopFreeAdjacency N) (e : OffDiagonal N) : Bool := !(F.forbidden e && x e)

end GeneralizedStabilizerFormulation

end QBD.Ch03
```

#### `QBD.Ch04.Defs` (`code/lean/QBD/Ch04/Defs.lean`)

```lean
module

public import QBD.Ch01.L1_3_5_FiniteInformationSubstrate
public import QBD.Ch01.L1_5_5_RelationalVertexEmergence
public import QBD.Ch02.Defs
public import QBD.Ch03.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

universe u

/-- §4.1.1. Snapshot morphisms are typed directed edge lists. -/
abbrev CausHom {V : Type u} (G : RelTimestampedGraph V) (a b : V) :=
  {p : List (Edge V) // DirectedEdgePath G.edges a b p}

def causId {V : Type u} (G : RelTimestampedGraph V) (a : V) : CausHom G a a := ⟨[], rfl⟩

def causComp {V : Type u} {G : RelTimestampedGraph V} {a b c : V}
    (p : CausHom G a b) (q : CausHom G b c) : CausHom G a c :=
  ⟨p.val ++ q.val, p.property.append q.property⟩

/-- §4.1.2. Historical objects are predicates on immutable creation occurrences. -/
abbrev History (N : Nat) := CreationOccurrence N → Prop

def HistoricalInclusion {α : Type u} (A B : α → Prop) : Prop := ∀ e, A e → B e

def historyInclude {α : Type u} {A B : α → Prop} (h : HistoricalInclusion A B)
    (x : Subtype A) : Subtype B := ⟨x.val, h x.val x.property⟩

def historySupport {N : Nat} (A : History N) (e : Edge (Fin N)) : Prop :=
  ∃ w, A w ∧ w.edge = e

/-- §4.2.8. Eligible morphisms encode mediated influence. -/
abbrev EffectiveHom {V : Type u} (G : RelTimestampedGraph V) (a b : V) :=
  {p : CausHom G a b // IsMediatedPath G a b p.val}

/-- §4.3.1. An annotated graph has a global three-bit diagnostic at each ordered triple. -/
abbrev Graph (V : Type) := Edge V → Bool
abbrev Field (V : Type) := (V × V × V) → Fin 3 → Bool

def add {V : Type} (a b : Field V) : Field V :=
  fun p i => xor (a p i) (b p i)

def observe {V : Type} (E : Graph V) : Field V :=
  fun p i => match i.val with
    | 0 => xor (E (p.1, p.2.1)) (E (p.2.1, p.2.2))
    | 1 => xor (E (p.2.1, p.2.2)) (E (p.2.2, p.1))
    | _ => xor (E (p.2.2, p.1)) (E (p.1, p.2.1))

def edgeDifference {V : Type} (E F : Graph V) : Graph V :=
  fun e => xor (E e) (F e)

def transport {V : Type} (E F : Graph V) (b : Field V) : Field V :=
  add b (add (observe E) (observe F))

/-- §4.3.2. The awareness lift transports diagnostics along the graph change. -/
def lift {V A B : Type} (E F : Graph V) (k : A → B)
    (x : A × Field V) : B × Field V :=
  (k x.1, transport E F x.2)

/-- §4.3.3. Context extraction is projection to the base. -/
def extract {A S : Type} (x : A × S) : A := x.1

/-- §4.3.4. The meta-check copies the same diagnostic field. -/
def duplicate {A S : Type} (x : A × S) : (A × S) × S := (x, x.2)

abbrev BitVector (n : Nat) := Fin n → Bool
def zeroVec (n : Nat) : BitVector n := fun _ => false
def xorVec {n : Nat} (a b : BitVector n) : BitVector n := fun i => xor (a i) (b i)
def shiftOp {n : Nat} (offset x : BitVector n) : BitVector n := xorVec x offset
def IsAffineShift {n : Nat} (k : BitVector n → BitVector n) (offset : BitVector n) : Prop :=
  k (zeroVec n) = offset ∧ ∀ x y, k (xorVec x y) = xorVec (k x) y

/-- §4.5.3. Addition candidates are absent return chords with PUC and AEC checks. -/
def AdditionMode {N : Nat} (G : TimestampedGraph (Fin N)) (v w u : Fin N) : Prop :=
  GeometricConstructibility G.toDiGraph v w u ∧
    Ch02.ThreeDistinct v w u ∧ ¬ G.edges (u, v) ∧
    AcyclicEffectiveCausality ((addRecordedEdge (u, v) (newCreationHeight G u) G).toRel)

/-- §4.5.4. Deletion candidates are old directed triangles. -/
def DeletionMode {N : Nat} (G : TimestampedGraph (Fin N)) (v w u : Fin N) : Prop :=
  Ch02.ThreeDistinct v w u ∧ G.toDiGraph.ThreeCycle v w u

def vertexStress {N : Nat} (G : TimestampedGraph (Fin N)) (v : Fin N) : Nat :=
  finSum fun middle => ((canonicalTrianglesThrough G.E middle).filter
    (fun (first, last) => decide (v = first ∨ v = middle ∨ v = last))).length

def additionStress {N : Nat} (G : TimestampedGraph (Fin N)) (v w u : Fin N) : Nat :=
  vertexStress G v + vertexStress G w + vertexStress G u

def deletionStress {N : Nat} (G : TimestampedGraph (Fin N)) (v w u : Fin N) : Nat :=
  additionStress G v w u - 1

/-- §4.5.1. The discrete scan yields candidates with data for weighting the frozen proposals. -/
structure UniversalConstructor {N : Nat} (G : TimestampedGraph (Fin N)) where
  additions : (Fin N × Fin N × Fin N) → Prop
  deletions : (Fin N × Fin N × Fin N) → Prop
  additions_spec : ∀ v w u, additions (v, w, u) ↔ AdditionMode G v w u
  deletions_spec : ∀ v w u, deletions (v, w, u) ↔ DeletionMode G v w u

def scanConstructor {N : Nat} (G : TimestampedGraph (Fin N)) : UniversalConstructor G where
  additions p := AdditionMode G p.1 p.2.1 p.2.2
  deletions p := DeletionMode G p.1 p.2.1 p.2.2
  additions_spec _ _ _ := Iff.rfl
  deletions_spec _ _ _ := Iff.rfl

def IsLegalAdditionSet {V : Type u} (E A : Edge V → Prop) : Prop := ∀ e, A e → ¬ E e
def IsLegalDeletionSet {V : Type u} (E D : Edge V → Prop) : Prop := ∀ e, D e → E e

def merge_edge {V : Type u} (E : Edge V → Prop) (e : Edge V) : Edge V → Prop :=
  fun x => E x ∨ x = e

/-- §4.6.1. Reciprocal winners cancel before frozen deletions are applied. -/
def retainedAdditions {V : Type u} (A : Edge V → Prop) (e : Edge V) : Prop :=
  A e ∧ ¬ A (e.2, e.1)

def evolutionEdges {V : Type u} (E A D : Edge V → Prop) (e : Edge V) : Prop :=
  (E e ∨ A e) ∧ ¬ D e

noncomputable def evolutionOperator {N : Nat} (G : TimestampedGraph (Fin N))
    (A D : Edge (Fin N) → Prop) : TimestampedGraph (Fin N) := by
  classical
  exact ⟨fun e => decide (evolutionEdges G.edges (retainedAdditions A) D e),
    fun e => if retainedAdditions A e then newCreationHeight G e.1
      else if G.edges e ∧ ¬ D e then G.H e else 0⟩

/-- Apply the realization to the substrate, appending a record for each retained birth. -/
noncomputable def evolveSubstrate {N : Nat} (G : CausalGraphSubstrate N)
    (A D : Edge (Fin N) → Prop) : CausalGraphSubstrate N := by
  classical
  let new := (List.finRange N).flatMap fun u =>
    (List.finRange N).filterMap fun v =>
      if retainedAdditions A (u, v) then
        some (CreationOccurrence.mk (u, v) (G.tick + 1) (newCreationHeight G.snapshot u))
      else none
  exact ⟨G.tick + 1, evolutionOperator G.snapshot A D,
    fun e => if retainedAdditions A e then G.tick + 1 else G.activeBirth e,
    G.ledger ++ new⟩

end QBD.Ch04
```

#### `QBD.Ch03.L3_1_5_ExclusionOfCyclicPaths` (`code/lean/QBD/Ch03/L3_1_5_ExclusionOfCyclicPaths.lean`)

```lean
module

public import QBD.Ch03.Defs

@[expose] public section

namespace QBD.Ch03.VacuumTopology

universe u

variable {N : Nat} (G : VacuumTopology N)

private theorem first_entry {V : Type u} {H : DiGraph V} {a b : V}
    (p : Walk H a b) {inside : V → Prop} [DecidablePred inside]
    (outside : ¬ inside a) (entered : inside b) :
    ∃ x y, ¬ inside x ∧ inside y ∧ H.Adj x y := by
  induction p with
  | nil => exact False.elim (outside entered)
  | @cons x y _ edge _ ih =>
    by_cases next : inside y
    · exact ⟨x, y, outside, next, edge⟩
    · exact ih next entered

/-- The first root-path edge entering a closed walk conflicts with an incoming edge
from inside that walk. The argument applies to every positive-length closed walk. -/
theorem no_directed_cycle (v : Fin N) (c : Walk G.directed v v) : ¬0 < c.length := by
  intro hc
  have rootOutside : G.r ∉ c.vertices := by
    intro hr
    obtain ⟨x, _, hxr⟩ := c.closed_predecessor hc hr
    have ht : G.E (x, G.r) = true := hxr
    rw [G.root_no_incoming x] at ht
    contradiction
  obtain ⟨p, _⟩ := G.reachable v
  obtain ⟨y, z, hy, hz, hyz⟩ :=
    first_entry p (inside := fun x => x ∈ c.vertices) rootOutside c.end_mem
  obtain ⟨x, hx, hxz⟩ := c.closed_predecessor hc hz
  exact hy (G.non_reconvergence x y z hxz hyz ▸ hx)

end QBD.Ch03.VacuumTopology

#print axioms QBD.Ch03.VacuumTopology.no_directed_cycle
```

#### `QBD.Ch03.L3_1_8_PathUniquenessAndSparsity` (`code/lean/QBD/Ch03/L3_1_8_PathUniquenessAndSparsity.lean`)

```lean
module

public import QBD.Ch03.L3_1_5_ExclusionOfCyclicPaths

@[expose] public section

namespace QBD.Ch03.VacuumTopology

universe u

variable {N : Nat} (G : VacuumTopology N)

theorem all_directed_walks_simple_and_bounded {x y : Fin N} (p : Walk G.directed x y) :
    p.vertices.Nodup ∧ p.length ≤ N - 1 := by
  have simple : p.vertices.Nodup := by
    induction p with
    | nil => simp [Walk.vertices]
    | @cons a b c step rest ih =>
      refine List.nodup_cons.mpr ⟨?_, ih⟩
      intro repeated
      obtain ⟨initial, _, _⟩ := rest.simple_prefix ih repeated
      exact G.no_directed_cycle a (.cons step initial) (Nat.zero_lt_succ _)
  have bound := nodup_fin_length simple
  rw [p.vertices_length] at bound
  exact ⟨simple, by omega⟩

private theorem root_walk_eq {v : Fin N} (p q : Walk G.directed G.r v) : p = q := by
  have unique (length : Nat) : ∀ {v : Fin N} (p q : Walk G.directed G.r v), p.length = length → p = q := by
    induction length using Nat.strongRecOn with
    | ind length ih =>
      intro v p q len
      rcases p.exists_snoc with ⟨equal, rfl⟩ | ⟨parent, before, step, rfl⟩
      · subst v
        rcases q.exists_snoc with ⟨_, rfl⟩ | ⟨other, early, last, rfl⟩
        · rfl
        · exact False.elim (G.no_directed_cycle G.r (early.snoc last) (by simp))
      · rcases q.exists_snoc with ⟨equal, rfl⟩ | ⟨other, early, last, rfl⟩
        · subst v
          exact False.elim (G.no_directed_cycle G.r (before.snoc step) (by simp))
        · have same := G.non_reconvergence parent other v step last
          subst other
          have shorter : before.length < length := by simp at len; omega
          rw [ih before.length shorter before early rfl]
  exact unique p.length p q rfl

theorem unique_root_path (v : Fin N) :
    ∃ p : Walk G.directed G.r v, p.vertices.Nodup ∧ ∀ q : Walk G.directed G.r v, q = p :=
  ⟨G.rootPath v, (G.all_directed_walks_simple_and_bounded (G.rootPath v)).1, fun q => G.root_walk_eq q _⟩

theorem root_path_length_eq_depth {v : Fin N} (p : Walk G.directed G.r v) : p.length = G.depth v :=
  congrArg Walk.length (G.root_walk_eq p (G.rootPath v))

-- Enumerate all directed edges grouped by their target.
def edges : List (Fin N × Fin N) :=
  (List.finRange N).flatMap (fun v => (G.parents v).map (fun x => (x, v)))

-- Count the entries of the directed edge list.
def edgeCount : Nat := G.edges.length

-- The edge enumeration reflects Boolean adjacency.
/-- An ordered pair is enumerated precisely when the corresponding edge exists. -/
theorem mem_edges {x y : Fin N} : (x, y) ∈ G.edges ↔ G.D x y := by
  simp only [edges, parents, inNeighbors, List.mem_flatMap, List.mem_finRange, true_and,
    List.mem_map, List.mem_filter, Prod.mk.injEq, D]
  constructor
  · rintro ⟨v, a, ha, rfl, rfl⟩
    exact ha
  · intro h
    exact ⟨y, x, h, rfl, rfl⟩

-- No directed edge is enumerated twice.
/-- Each target has distinct parents, and distinct targets give disjoint groups. -/
theorem edges_nodup : G.edges.Nodup := by
  unfold edges List.Nodup
  rw [List.pairwise_flatMap]
  constructor
  · intro v _
    rw [List.pairwise_map]
    exact ((List.nodup_finRange N).filter (fun a => G.E (a, v))).imp
      (fun h eq => h (congrArg Prod.fst eq))
  · apply (List.nodup_finRange N).imp
    intro v w h e he f hf eq
    obtain ⟨a, _, rfl⟩ := List.mem_map.mp he
    obtain ⟨b, _, rfl⟩ := List.mem_map.mp hf
    exact h (congrArg Prod.snd eq)

-- Indegree classification (§3.1.8).
/-- The root has no incoming edges. Each other vertex has exactly one, given
by the last edge of its root path and the non-reconvergence premise. -/
theorem nonroot_indegree_one :
    G.indegree G.r = 0 ∧ ∀ v, v ≠ G.r → G.indegree v = 1 := by
  refine ⟨?_, ?_⟩
  · simp [indegree, d_in, inNeighbors, G.root_no_incoming]
  · intro v hvr
    rcases (G.rootPath v).exists_snoc with ⟨equal, _⟩ | ⟨parent, _, h, _⟩
    · exact (hvr equal.symm).elim
    ·
      have same : (fun x => G.E (x, v)) = (fun x => x == parent) := by
        funext x
        apply Bool.eq_iff_iff.mpr
        simp only [beq_iff_eq]
        exact ⟨fun hx => G.non_reconvergence x parent v hx h, fun hx => hx.symm ▸ h⟩
      change ((List.finRange N).filter (fun x => G.E (x, v))).length = 1
      rw [same, ← List.count_eq_length_filter]
      exact (List.nodup_finRange N).count_of_mem (List.mem_finRange parent)

-- Summing zero-one weights is counting the entries with weight one.
/-- The sum of an indicator over a list equals the number of entries satisfying it. -/
theorem sum_indicator {V : Type u} (p : V → Bool) (xs : List V) :
    (xs.map (fun x => if p x then 1 else 0)).sum = xs.countP p := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, ih, List.countP_cons]
    exact Nat.add_comm _ _

-- Exact tree sparsity (§3.1.8).
/-- Grouping edges by target counts each edge once. Every vertex contributes one
incoming edge except the root, so the indegree sum is the vertex count minus one. -/
theorem tree_edge_count :
    G.edgeCount = ((List.finRange N).map G.indegree).sum ∧
    ((List.finRange N).map G.indegree).sum = N - 1 := by
  constructor
  · simp [edgeCount, edges, List.length_flatMap]
    rfl
  · let nonroot : Fin N → Bool := fun v => ¬(v == G.r)
    have weights : G.indegree = (fun v => if nonroot v then 1 else 0) := by
      funext v
      by_cases h : v = G.r
      · simp [nonroot, h, G.nonroot_indegree_one.1]
      · simp [nonroot, h, G.nonroot_indegree_one.2 v h]
    rw [weights, sum_indicator]
    have total := List.length_eq_countP_add_countP (fun v => v == G.r)
      (l := List.finRange N)
    have rootOnce := (List.nodup_finRange N).count_of_mem (List.mem_finRange G.r)
    rw [List.count_eq_countP] at rootOnce
    rw [List.length_finRange, rootOnce] at total
    change N = 1 + (List.finRange N).countP nonroot at total
    omega

end QBD.Ch03.VacuumTopology

#print axioms QBD.Ch03.VacuumTopology.all_directed_walks_simple_and_bounded
#print axioms QBD.Ch03.VacuumTopology.unique_root_path
#print axioms QBD.Ch03.VacuumTopology.nonroot_indegree_one
#print axioms QBD.Ch03.VacuumTopology.tree_edge_count
```

#### `QBD.Ch03.L3_2_14_ExtensiveLeafBoundary` (`code/lean/QBD/Ch03/L3_2_14_ExtensiveLeafBoundary.lean`)

```lean
module

public import QBD.Ch03.L3_1_8_PathUniquenessAndSparsity

@[expose] public section

namespace QBD.Ch03.VacuumTopology

universe u

variable {N : Nat} (G : VacuumTopology N)

-- Distinctness is preserved by mapping with a left inverse.
/-- An injective map preserves the absence of duplicates. -/
theorem nodup_map_of_left_inverse {α β : Type} {xs : List α}
    (f : α → β) (key : β → α) (hkey : ∀ x, key (f x) = x) (hs : xs.Nodup) :
    (xs.map f).Nodup := by
  unfold List.Nodup
  rw [List.pairwise_map]
  exact hs.imp (fun h eq => h (by simpa only [hkey] using congrArg key eq))

-- Distinct groups with distinct entries each have distinct combined entries.
/-- If each entry determines its grouping key, flattening duplicate-free groups
over duplicate-free keys preserves distinctness. -/
theorem nodup_grouped {α β : Type} {xs : List α} (group : α → List β) (key : β → α)
    (hs : xs.Nodup) (hg : ∀ x, (group x).Nodup)
    (hkey : ∀ x y, y ∈ group x → key y = x) : (xs.flatMap group).Nodup := by
  unfold List.Nodup
  rw [List.pairwise_flatMap]
  refine ⟨fun x _ => hg x, hs.imp ?_⟩
  intro x y h a ha b hb eq
  exact h ((hkey x a ha).symm.trans ((congrArg key eq).trans (hkey y b hb)))

-- Directed edges enumerated by their sources.
private def edgesBySource : List (Fin N × Fin N) :=
  (List.finRange N).flatMap (fun v => (G.children v).map (fun x => (v, x)))

-- The source-grouped edge enumeration reflects adjacency.
/-- The source-grouped list contains exactly the directed edges of the graph. -/
private theorem mem_edgesBySource {x y : Fin N} : (x, y) ∈ G.edgesBySource ↔ G.D x y := by
  simp only [edgesBySource, children, outNeighbors, List.mem_flatMap, List.mem_finRange, true_and,
    List.mem_map, List.mem_filter, Prod.mk.injEq, D]
  constructor
  · rintro ⟨v, a, ha, rfl, rfl⟩
    exact ha
  · intro h
    exact ⟨x, y, h, rfl, rfl⟩

-- The source-grouped edge list is duplicate-free.
/-- The source identifies its group, and each child occurs once within that group. -/
private theorem edgesBySource_nodup : G.edgesBySource.Nodup := by
  apply nodup_grouped _ Prod.fst (List.nodup_finRange N)
  · intro v
    exact nodup_map_of_left_inverse _ Prod.snd (fun _ => rfl)
      ((List.nodup_finRange N).filter fun x => G.E (v, x))
  · intro v e he
    obtain ⟨x, _, rfl⟩ := List.mem_map.mp he
    rfl

-- Outdegree handshaking.
/-- Counting each edge at its source gives the same total as counting at its target. -/
theorem edge_count_eq_outdegree_sum :
    G.edgeCount = ((List.finRange N).map G.outdegree).sum := by
  have equalLength : G.edges.length = G.edgesBySource.length := by
    apply Nat.le_antisymm
    · exact G.edges_nodup.length_le_of_subset (fun {e} h => by
        rcases e with ⟨x, y⟩
        exact G.mem_edgesBySource.mpr (G.mem_edges.mp h))
    · exact G.edgesBySource_nodup.length_le_of_subset (fun {e} h => by
        rcases e with ⟨x, y⟩
        exact G.mem_edges.mpr (G.mem_edgesBySource.mp h))
  rw [edgeCount, equalLength, edgesBySource, List.length_flatMap]
  simp only [List.length_map]
  rfl

-- Leaf routing exclusion (§3.2.14).
/-- A leaf has no outgoing edge and therefore cannot start a two-path
or serve as its middle vertex. -/
theorem leaf_routing_exclusion (v : Fin N) (h : G.outdegree v = 0) :
    (∀ x y, ¬(G.D v x ∧ G.D x y)) ∧ (∀ x y, ¬(G.D x v ∧ G.D v y)) := by
  have noEdge (x : Fin N) (hx : G.D v x) : False := by
    have hx' : x ∈ G.children v := List.mem_filter.mpr ⟨List.mem_finRange x, hx⟩
    have empty : G.children v = [] := List.length_eq_zero_iff.mp h
    rw [empty] at hx'
    exact List.not_mem_nil hx'
  exact ⟨fun x _ hp => noEdge x hp.1, fun _ y hp => noEdge y hp.2⟩

-- An internal vertex has a positive outdegree.
def isInternal (v : Fin N) : Bool := decide (0 < G.outdegree v)

-- The number of internal vertices includes the root when it has children.
def internalCount : Nat := (List.finRange N).countP G.isInternal

-- Leaves are precisely the vertices of outdegree zero.
def leafCount : Nat := (List.finRange N).countP (fun v => ¬G.isInternal v)

/-- Summing a fixed weight on selected entries multiplies their count by that weight. -/
theorem sum_selected {α : Type} (p : α → Bool) (weight : Nat) (xs : List α) :
    (xs.map (fun x => if p x then weight else 0)).sum = weight * xs.countP p := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    by_cases h : p x <;> simp [h, ih, Nat.mul_add, Nat.add_comm]

-- Addition of two vertex weights.
/-- The sum of pointwise sums equals the sum of the two totals. -/
theorem sum_weights_add {α : Type} (f g : α → Nat) (xs : List α) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [ih, Nat.add_assoc, Nat.add_left_comm]

-- Exact finite counts for a regular outward fragment.
structure BetheCounts (b : Nat) : Prop where
  partition : N = G.internalCount + G.leafCount
  internal_positive : 1 ≤ G.internalCount
  indegree_sum : G.edgeCount = ((List.finRange N).map G.indegree).sum
  outdegree_sum : G.edgeCount = ((List.finRange N).map G.outdegree).sum
  edge_count : G.edgeCount = N - 1
  branching_count : G.edgeCount = (b - 1) * G.internalCount + 1
  handshaking : N - 1 = (b - 1) * G.internalCount + 1
  internal_scaled : (b - 1) * G.internalCount = N - 2
  leaf_count : G.leafCount = (b - 2) * G.internalCount + 2
  leaf_scaled : (b - 1) * G.leafCount = (b - 2) * N + 2

-- Extensive leaf boundary (§3.2.14).
/-- The root adds one to the uniform internal outdegree contribution.
Equating the indegree and outdegree sums yields both exact leaf formulas. -/
theorem bethe_handshaking {b : Nat} (h : G.RegularBranching b) : G.BetheCounts b := by
  have partition : N = G.internalCount + G.leafCount := by
    simpa only [List.length_finRange, internalCount, leafCount] using
      List.length_eq_countP_add_countP G.isInternal (l := List.finRange N)
  have rootInternal : G.isInternal G.r = true := by
    have hb := h.degree_bound
    simp [isInternal, h.root_degree, show 0 < b by omega]
  have positive : 1 ≤ G.internalCount := by
    apply Nat.succ_le_of_lt
    exact List.countP_pos_iff.mpr ⟨G.r, List.mem_finRange G.r, rootInternal⟩
  have rootOnce := (List.nodup_finRange N).count_of_mem (List.mem_finRange G.r)
  rw [List.count_eq_countP] at rootOnce
  have weights : G.outdegree = fun v =>
      (if G.isInternal v then b - 1 else 0) + (if v == G.r then 1 else 0) := by
    funext v
    by_cases hr : v = G.r
    · subst v
      simp only [rootInternal, beq_self_eq_true, ite_true, h.root_degree]
      have := h.degree_bound
      omega
    · by_cases hp : 0 < G.outdegree v
      · simp [hr, isInternal, h.internal_degree v hr hp]
      · simp [hr, isInternal, show G.outdegree v = 0 by omega]
  have branch : G.edgeCount = (b - 1) * G.internalCount + 1 := by
    rw [G.edge_count_eq_outdegree_sum, weights, sum_weights_add, sum_selected, sum_indicator,
      rootOnce, internalCount]
  have edgesN := G.tree_edge_count.1.trans G.tree_edge_count.2
  have handshake := edgesN.symm.trans branch
  have hb := h.degree_bound
  have factor : b - 1 = (b - 2) + 1 := by omega
  have leaves : G.leafCount = (b - 2) * G.internalCount + 2 := by
    rw [factor, Nat.add_mul, Nat.one_mul] at handshake
    omega
  refine ⟨partition, positive, G.tree_edge_count.1, G.edge_count_eq_outdegree_sum,
    edgesN, branch, handshake, by omega, leaves, ?_⟩
  calc
    (b - 1) * G.leafCount = (b - 2) * G.leafCount + G.leafCount := by
      rw [factor, Nat.add_mul, Nat.one_mul]
    _ = (b - 2) * N + 2 := by
      have expanded := congrArg (fun n => (b - 2) * n) partition
      change (b - 2) * N = (b - 2) * (G.internalCount + G.leafCount) at expanded
      rw [Nat.mul_add] at expanded
      omega

-- Exact leaf and internal counts for the trivalent case.
/-- At coordination three, there are two more leaves than internal vertices. -/
theorem trivalent_counts (h : G.RegularBranching 3) :
    G.leafCount = G.internalCount + 2 ∧ 2 * G.internalCount = N - 2 ∧
    2 * G.leafCount = N + 2 := by
  have counts := G.bethe_handshaking h
  exact ⟨by simpa using counts.leaf_count, counts.internal_scaled,
    by simpa using counts.leaf_scaled⟩

end QBD.Ch03.VacuumTopology

#print axioms QBD.Ch03.VacuumTopology.edge_count_eq_outdegree_sum
#print axioms QBD.Ch03.VacuumTopology.leaf_routing_exclusion
#print axioms QBD.Ch03.VacuumTopology.bethe_handshaking
#print axioms QBD.Ch03.VacuumTopology.trivalent_counts
```

#### `QBD.Ch02.L2_7_7_LoopErasureOfReverseWitnesses` (`code/lean/QBD/Ch02/L2_7_7_LoopErasureOfReverseWitnesses.lean`)

```lean
module

public import QBD.Ch02.Defs

@[expose] public section

namespace QBD.Ch02

variable {V : Type}

-- A reverse walk has the same endpoint, length, and terminal-height tests as the guard.
def IsReverseWalk (G : RelTimestampedGraph V) (L h : Nat) (v u : V) (path : List (Edge V)) : Prop :=
  2 ≤ path.length ∧ path.length ≤ L ∧ DirectedEdgePath G.edges v u path ∧
    IsEdgePathMonotone G.height path ∧ ∃ last, path.getLast? = some last ∧ G.height last < h

-- A simple witness passes the walk tests and visits each vertex only once.
def IsReversePath (G : RelTimestampedGraph V) (L h : Nat) (v u : V) (path : List (Edge V)) : Prop :=
  IsReverseWalk G L h v u path ∧ IsSimple v path

-- Equivalence of the pairwise and adjacent height tests.
/-- Natural-number transitivity extends each adjacent comparison to all later edges. -/
theorem edge_monotone_iff_adjacent (height : Edge V → Nat) (path : List (Edge V)) :
    IsEdgePathMonotone height path ↔ IsAdjacentHeightIncreasing height path := by
  induction path with
  | nil => simp [IsEdgePathMonotone, IsAdjacentHeightIncreasing]
  | cons e tail ih =>
    cases tail with
    | nil => simp [IsEdgePathMonotone, IsAdjacentHeightIncreasing]
    | cons next rest =>
      constructor
      · intro increasing
        obtain ⟨lower, increasingTail⟩ := List.pairwise_cons.mp increasing
        exact ⟨lower next (by simp), ih.mp increasingTail⟩
      · rintro ⟨lt, adjacentTail⟩
        have increasingTail := ih.mpr adjacentTail
        refine List.pairwise_cons.mpr ⟨?_, increasingTail⟩
        intro later member
        rcases List.mem_cons.mp member with rfl | laterInRest
        · exact lt
        · exact Nat.lt_trans lt ((List.pairwise_cons.mp increasingTail).1 later laterInRest)

-- A suffix can start at any visited vertex.
/-- Dropping the prefix to a visited vertex preserves the endpoint and simplicity of the suffix. -/
private theorem simple_suffix {E : Edge V → Prop} {a b v : V} {path : List (Edge V)}
    (directed : DirectedEdgePath E a b path) (simple : IsSimple a path)
    (visited : v ∈ a :: path.map Prod.snd) :
    ∃ suffix, List.Sublist suffix path ∧ DirectedEdgePath E v b suffix ∧ IsSimple v suffix := by
  induction path generalizing a with
  | nil =>
    have eq : v = a := by simpa using visited
    exact ⟨[], .slnil, eq.trans directed, by simp [IsSimple]⟩
  | cons e rest ih =>
    rcases List.mem_cons.mp visited with eq | later
    · subst v
      exact ⟨e :: rest, List.Sublist.refl _, directed, simple⟩
    · obtain ⟨_, _, tail⟩ := directed
      have tailSimple := (List.nodup_cons.mp simple).2
      obtain ⟨suffix, sub, connects, suffixSimple⟩ := ih tail tailSimple later
      exact ⟨suffix, sub.cons e, connects, suffixSimple⟩

-- Loop erasure as a subsequence of original edges.
/-- Erase loops in the tail first. If the initial vertex occurs in that tail, erase through
its next occurrence. Otherwise prepend the initial edge to the simple tail. -/
theorem erase_loops [DecidableEq V] {E : Edge V → Prop} {a b : V} {path : List (Edge V)}
    (directed : DirectedEdgePath E a b path) :
    ∃ simple, List.Sublist simple path ∧ DirectedEdgePath E a b simple ∧ IsSimple a simple := by
  induction path generalizing a with
  | nil => exact ⟨[], .slnil, directed, by simp [IsSimple]⟩
  | cons e rest ih =>
    obtain ⟨present, source, tail⟩ := directed
    obtain ⟨simple, sub, connects, noRepeat⟩ := ih tail
    by_cases repeated : a ∈ e.2 :: simple.map Prod.snd
    · obtain ⟨suffix, suffixSub, suffixPath, suffixSimple⟩ :=
        simple_suffix connects noRepeat repeated
      exact ⟨suffix, (suffixSub.trans sub).cons e, suffixPath, suffixSimple⟩
    · exact ⟨e :: simple, sub.cons_cons e, ⟨present, source, connects⟩,
        List.nodup_cons.mpr ⟨repeated, noRepeat⟩⟩

-- The absence of a direct bypass forces mediation.
/-- Distinct endpoints with no direct edge require at least two edges in any directed walk. -/
theorem path_length_at_least_two {E : Edge V → Prop} {v u : V} {path : List (Edge V)}
    (distinct : v ≠ u) (noBypass : ¬ E (v, u)) (directed : DirectedEdgePath E v u path) :
    2 ≤ path.length := by
  cases path with
  | nil => exact False.elim (distinct directed)
  | cons e rest =>
    cases rest with
    | nil =>
      obtain ⟨present, source, target⟩ := directed
      have eq : e = (v, u) := Prod.ext source target
      exact False.elim (noBypass (eq ▸ present))
    | cons => simp

-- The terminal height bounds every edge of an increasing walk.
/-- All members of an increasing edge list lie below any strict bound on its final height. -/
private theorem increasing_below_last {H : Edge V → Nat} {path : List (Edge V)}
    {last : Edge V} {h : Nat} (monotone : IsEdgePathMonotone H path)
    (endpoint : path.getLast? = some last) (below : H last < h) :
    ∀ e ∈ path, H e < h := by
  obtain ⟨pre, rfl⟩ := List.getLast?_eq_some_iff.mp endpoint
  intro e member
  rcases List.mem_append.mp member with inPre | inLast
  · have lt := (List.pairwise_append.mp monotone).2.2 e inPre last (by simp)
    exact Nat.lt_trans lt below
  · simpa using (show H e < h from (List.mem_singleton.mp inLast).symm ▸ below)

-- Exact loop-erasure equivalence at a common horizon.
/-- The simple witness is an edge subsequence, preserves the terminal height bound, and
still has at least two edges because the endpoints are distinct and the bypass is absent. -/
theorem loop_erasure_reverse_witness [DecidableEq V] (G : RelTimestampedGraph V)
    (v u : V) (distinct : v ≠ u) (noBypass : ¬ G.edges (v, u)) (L h : Nat) :
    (∃ path, IsReverseWalk G L h v u path) ↔ (∃ path, IsReversePath G L h v u path) := by
  constructor
  · rintro ⟨path, _, upper, directed, monotone, last, endpoint, below⟩
    obtain ⟨simple, sub, connects, noRepeat⟩ := erase_loops directed
    have lower := path_length_at_least_two distinct noBypass connects
    have nonempty : simple ≠ [] := List.length_pos_iff.mp (by omega)
    have lastBound := increasing_below_last monotone endpoint below
    refine ⟨simple, ⟨lower, Nat.le_trans sub.length_le upper, connects,
      List.Pairwise.sublist sub monotone, simple.getLast nonempty,
      List.getLast?_eq_some_getLast nonempty, ?_⟩, noRepeat⟩
    exact lastBound _ (sub.subset (List.getLast_mem nonempty))
  · rintro ⟨path, walk, _⟩
    exact ⟨path, walk⟩

-- The comparison of bounded misses used in the assembly proof.
/-- An unbounded qualifying walk missed at cutoff L exists exactly when an unbounded
qualifying simple path is missed at the same cutoff. Each unbounded witness has finite length. -/
theorem reverse_witness_miss_equivalence [DecidableEq V] (G : RelTimestampedGraph V)
    (v u : V) (distinct : v ≠ u) (noBypass : ¬ G.edges (v, u)) (L h : Nat) :
    ((∃ bound path, IsReverseWalk G bound h v u path) ∧ ¬ (∃ path, IsReverseWalk G L h v u path)) ↔
    ((∃ bound path, IsReversePath G bound h v u path) ∧ ¬ (∃ path, IsReversePath G L h v u path)) := by
  have comparison (bound : Nat) := loop_erasure_reverse_witness G v u distinct noBypass bound h
  exact and_congr
    ⟨fun ⟨bound, witness⟩ => ⟨bound, (comparison bound).mp witness⟩,
      fun ⟨bound, witness⟩ => ⟨bound, (comparison bound).mpr witness⟩⟩
    (not_congr (comparison L))

/-- The strict adjacent comparisons along the list imply a strict first-to-last comparison. -/
theorem edge_path_monotonicity_transitive (H : Edge V → Nat)
    (first last : Edge V) (rest : List (Edge V))
    (monotone : IsAdjacentHeightIncreasing H (first :: rest ++ [last])) : H first < H last := by
  have pairwise := (edge_monotone_iff_adjacent H _).mpr monotone
  exact (List.pairwise_cons.mp pairwise).1 last (by simp)

/-- Strict increase over the list and across a closing comparison is impossible. -/
theorem edge_monotone_no_causal_cycle (H : Edge V → Nat) (first last : Edge V)
    (rest : List (Edge V)) (monotone : IsAdjacentHeightIncreasing H (first :: rest ++ [last]))
    (closes : H last < H first) : False :=
  Nat.lt_asymm (edge_path_monotonicity_transitive H first last rest monotone) closes

end QBD.Ch02

#print axioms QBD.Ch02.edge_monotone_iff_adjacent
#print axioms QBD.Ch02.erase_loops
#print axioms QBD.Ch02.loop_erasure_reverse_witness
#print axioms QBD.Ch02.reverse_witness_miss_equivalence
```

#### `QBDMathlib.Core.Entropy` (`code/lean-mathlib/QBDMathlib/Core/Entropy.lean`)

```lean
module

public import Mathlib.Analysis.SpecialFunctions.Log.Base

@[expose] public section

namespace QBDMathlib

noncomputable section

variable {X Y : Type*} [Fintype X] [Fintype Y]

/-- A finite outcome law with real probabilities. -/
structure FiniteLaw (Ω : Type*) [Fintype Ω] where
  weight : Ω → ℝ
  nonneg : ∀ x, 0 ≤ weight x
  total : ∑ x, weight x = 1

/-- Total real mass of a finite weight function. -/
def mass (p : X → ℝ) : ℝ := ∑ x, p x

/-- Natural-logarithm Shannon entropy on a finite type. -/
def shannonEntropy (p : X → ℝ) : ℝ :=
  ∑ x, -(p x * Real.log (p x))

/-- Shannon entropy as the negation of the positive-log product sum. -/
theorem shannonEntropy_eq_neg_sum (p : X → ℝ) :
    shannonEntropy p = -∑ x, p x * Real.log (p x) := by
  simp [shannonEntropy]

/-- Finite Kullback-Leibler divergence (natural logarithm). -/
def finiteKL (p q : X → ℝ) : ℝ :=
  ∑ x, p x * Real.log (p x / q x)

private theorem neg_mul_log_mul (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    -(a * b * Real.log (a * b)) =
      b * (-(a * Real.log a)) + a * (-(b * Real.log b)) := by
  rcases ha.eq_or_lt with zero | pos
  · simp [← zero]
  rcases hb.eq_or_lt with zero | positive
  · simp [← zero]
  rw [Real.log_mul pos.ne' positive.ne']
  ring

/-- Chain rule for the Shannon entropy of a joint finite law factored by a kernel. -/
theorem trajectory_entropy_chain_rule (p : FiniteLaw X) (K : X → FiniteLaw Y) :
    shannonEntropy (fun xy : X × Y => p.weight xy.1 * (K xy.1).weight xy.2) =
      shannonEntropy p.weight + ∑ x, p.weight x * shannonEntropy (K x).weight := by
  unfold shannonEntropy
  rw [Fintype.sum_prod_type]
  calc
    _ = ∑ x, (-(p.weight x * Real.log (p.weight x)) +
        p.weight x * ∑ y, -((K x).weight y * Real.log ((K x).weight y))) := by
      apply Finset.sum_congr rfl
      intro x _
      simp_rw [neg_mul_log_mul _ _ (p.nonneg x) ((K x).nonneg _), Finset.sum_add_distrib,
        ← Finset.mul_sum, ← Finset.sum_mul, (K x).total, one_mul]
    _ = _ := Finset.sum_add_distrib

/-- Monotonicity of finite joint Shannon entropy under kernel extension. -/
theorem trajectory_entropy_monotone (p : FiniteLaw X) (K : X → FiniteLaw Y) :
    shannonEntropy p.weight ≤
      shannonEntropy (fun xy : X × Y => p.weight xy.1 * (K xy.1).weight xy.2) := by
  rw [trajectory_entropy_chain_rule]
  apply le_add_of_nonneg_right
  apply Finset.sum_nonneg
  intro x _
  apply mul_nonneg (p.nonneg x)
  apply Finset.sum_nonneg
  intro y _
  have leOne : (K x).weight y ≤ 1 := by
    rw [← (K x).total]
    exact Finset.single_le_sum (fun z _ => (K x).nonneg z) (Finset.mem_univ y)
  exact neg_nonneg.mpr (mul_nonpos_of_nonneg_of_nonpos ((K x).nonneg y)
    (Real.log_nonpos ((K x).nonneg y) leOne))

private theorem relative_term_lower {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (support : 0 < a → 0 < b) : a - b ≤ a * Real.log (a / b) := by
  rcases ha.eq_or_lt with zero | pos
  · simpa [← zero] using (neg_nonpos.mpr hb)
  have bp := support pos
  have logBound := mul_le_mul_of_nonneg_left
    (Real.log_le_sub_one_of_pos (div_pos bp pos)) ha
  rw [Real.log_div bp.ne' pos.ne'] at logBound
  rw [Real.log_div pos.ne' bp.ne']
  have clear : a * (b / a - 1) = b - a := by field_simp
  rw [clear] at logBound
  linarith

/-- Log-sum inequality with the support condition for finite real KL. -/
theorem finite_log_sum (a b : X → ℝ) (ha : ∀ x, 0 ≤ a x) (hb : ∀ x, 0 ≤ b x)
    (support : ∀ x, 0 < a x → 0 < b x) :
    mass a * Real.log (mass a / mass b) ≤ finiteKL a b := by
  classical
  by_cases zero : mass a = 0
  · have zeroAt (x : X) : a x = 0 := by
      have bound : a x ≤ mass a := Finset.single_le_sum (fun y _ => ha y) (Finset.mem_univ x)
      linarith [ha x]
    simp [zero, finiteKL, zeroAt]
  have ap : 0 < mass a := lt_of_le_of_ne (Finset.sum_nonneg (fun x _ => ha x)) (Ne.symm zero)
  have bp : 0 < mass b := by
    by_contra! notPos
    have allZero : ∀ x, a x = 0 := by
      intro x
      have bound : b x ≤ mass b := Finset.single_le_sum (fun y _ => hb y) (Finset.mem_univ x)
      by_contra ne
      have := support x (lt_of_le_of_ne (ha x) (Ne.symm ne))
      linarith
    exact zero (by simp [mass, allZero])
  let ratio := mass a / mass b
  have ratioPos : 0 < ratio := div_pos ap bp
  have expand (x : X) :
      a x * Real.log (a x / (b x * ratio)) =
        a x * Real.log (a x / b x) - a x * Real.log ratio := by
    rcases (ha x).eq_or_lt with h | h
    · simp [← h]
    rw [show a x / (b x * ratio) = (a x / b x) / ratio by ring,
      Real.log_div (div_pos h (support x h)).ne' ratioPos.ne']
    ring
  have sumBound := Finset.sum_le_sum (s := (Finset.univ : Finset X)) (fun x _ =>
    relative_term_lower (ha x) (mul_nonneg (hb x) ratioPos.le)
      (fun positive => mul_pos (support x positive) ratioPos))
  simp_rw [expand, Finset.sum_sub_distrib, ← Finset.sum_mul] at sumBound
  change mass a - mass b * ratio ≤ finiteKL a b - mass a * Real.log ratio at sumBound
  have cancel : mass b * ratio = mass a := by dsimp [ratio]; field_simp
  rw [cancel, sub_self] at sumBound
  exact sub_nonneg.mp sumBound

end

end QBDMathlib
```

#### `QBDMathlib.Ch04.Defs` (`code/lean-mathlib/QBDMathlib/Ch04/Defs.lean`)

```lean
module

public import QBD.Ch04.Defs
public import QBDMathlib.Core.Entropy
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.LinearAlgebra.Matrix.Notation

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04
open scoped Matrix

namespace QBDMathlib.Ch04

noncomputable section

/-- §4.4. Dimensionless reference coordinates for the constitutive model. -/
def informationModulus : ℝ := Real.log 2
def BernoulliReference : ℝ := 1 / 2
def channelEnergy : ℝ := informationModulus / 3
def geometricSelfEnergy : ℝ := (1 / 2 : ℝ) ^ 6
def catalysisCoefficient : ℝ := Real.exp 1 - 1
def frictionCoefficient : ℝ := 1 / Real.sqrt (2 * Real.pi)

/-- §4.5. Thermodynamic and operational weights. -/
def freeEnergy (temperature energy entropy : ℝ) : ℝ := energy - temperature * entropy
def thermoAcceptance (temperature energy entropy : ℝ) : ℝ :=
  min 1 (Real.exp (-(freeEnergy temperature energy entropy) / temperature))

def additionTension (friction stress : ℝ) : ℝ := Real.exp (-friction * stress)
def deletionTension (friction catalysis stress : ℝ) : ℝ :=
  (1 + catalysis * stress) * additionTension friction stress

def additionProbability (friction stress : ℝ) : ℝ := additionTension friction stress
def deletionProbability (friction catalysis stress : ℝ) : ℝ :=
  min 1 ((1 / 2) * deletionTension friction catalysis stress)

def weightedAddition {N : ℕ} (G : TimestampedGraph (Fin N)) (friction : ℝ)
    (v w u : Fin N) : ℝ := additionProbability friction (additionStress G v w u)

def weightedDeletion {N : ℕ} (G : TimestampedGraph (Fin N)) (friction catalysis : ℝ)
    (v w u : Fin N) : ℝ := deletionProbability friction catalysis (deletionStress G v w u)

def triangleDeletionWeight (q : ℝ) : Option (Fin 3) → ℝ
  | none => 1 - q
  | some _ => q / 3

def pushWeight {Ω X : Type*} [Fintype Ω] [DecidableEq X] (realize : Ω → X) (w : Ω → ℝ)
    (x : X) : ℝ := ∑ ω, if realize ω = x then w ω else 0

def rowStep {X Y : Type*} [Fintype X] (p : X → ℝ) (K : X → Y → ℝ) (y : Y) : ℝ :=
  ∑ x, p x * K x y

/-- §4.7. Survival and conditioning for a finite killed transition. -/
def conditioned {X : Type*} [Fintype X] (p : X → ℝ) (x : X) : ℝ := p x / mass p

def QuasiStationary {X : Type*} [Fintype X] (Q : Matrix X X ℝ) (p : FiniteLaw X) : Prop :=
  0 < mass (p.weight ᵥ* Q) ∧ conditioned (p.weight ᵥ* Q) = p.weight

def totalVariation {X : Type*} [Fintype X] (p q : X → ℝ) : ℝ :=
  (∑ x, |p x - q x|) / 2

end

end QBDMathlib.Ch04
```

#### `QBD.Ch04.FrozenTick` (`code/lean/QBD/Ch04/FrozenTick.lean`)

```lean
module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

variable {N : Nat}

/-- The ordered support triple of an admitted return chord. -/
abbrev AdditionSite (G : TimestampedGraph (Fin N)) :=
  {p : Fin N × Fin N × Fin N // AdditionMode G p.1 p.2.1 p.2.2}

/-- Each old directed triangle is listed once, starting at its least vertex. -/
abbrev TriangleSite (G : TimestampedGraph (Fin N)) :=
  {p : Fin N × Fin N × Fin N // DeletionMode G p.1 p.2.1 p.2.2 ∧ p.1 < p.2.1 ∧ p.1 < p.2.2}

abbrev FrozenTickOutcome (G : TimestampedGraph (Fin N)) :=
  (AdditionSite G → Bool) × (TriangleSite G → Option (Fin 3))

def triangleCoordinate (p : Fin N × Fin N × Fin N) (j : Fin 3) : Edge (Fin N) :=
  match j.val with
  | 0 => (p.1, p.2.1)
  | 1 => (p.2.1, p.2.2)
  | _ => (p.2.2, p.1)

def frozenAdditions (G : TimestampedGraph (Fin N)) (ξ : FrozenTickOutcome G)
    (e : Edge (Fin N)) : Prop :=
  ∃ a : AdditionSite G, ξ.1 a = true ∧ (a.val.2.2, a.val.1) = e

def frozenDeletions (G : TimestampedGraph (Fin N)) (ξ : FrozenTickOutcome G)
    (e : Edge (Fin N)) : Prop :=
  ∃ (c : TriangleSite G) (j : Fin 3), ξ.2 c = some j ∧ triangleCoordinate c.val j = e

noncomputable def realizeFrozenTick (G : TimestampedGraph (Fin N)) (ξ : FrozenTickOutcome G) :
    TimestampedGraph (Fin N) :=
  evolutionOperator G (frozenAdditions G ξ) (frozenDeletions G ξ)

theorem frozen_additions_absent (G : TimestampedGraph (Fin N)) (ξ : FrozenTickOutcome G) :
    IsLegalAdditionSet G.edges (frozenAdditions G ξ) := by
  rintro e ⟨site, _, rfl⟩
  exact site.property.2.2.1

theorem triangle_coordinate_present (G : TimestampedGraph (Fin N)) (site : TriangleSite G) (j : Fin 3) :
    G.edges (triangleCoordinate site.val j) := by
  have edges := site.property.1.2
  obtain ⟨j, hj⟩ := j
  match j with
  | 0 => exact edges.1.2.2.2.1
  | 1 => exact edges.1.2.2.2.2
  | 2 => exact edges.2
  | n + 3 => omega

theorem frozen_deletions_present (G : TimestampedGraph (Fin N)) (ξ : FrozenTickOutcome G) :
    IsLegalDeletionSet G.edges (frozenDeletions G ξ) := by
  rintro e ⟨site, j, _, rfl⟩
  exact triangle_coordinate_present G site j

end QBD.Ch04

#print axioms QBD.Ch04.frozen_additions_absent
#print axioms QBD.Ch04.triangle_coordinate_present
#print axioms QBD.Ch04.frozen_deletions_present
```

#### `QBDMathlib.Ch04.FrozenTickKernel` (`code/lean-mathlib/QBDMathlib/Ch04/FrozenTickKernel.lean`)

```lean
module

public import QBDMathlib.Ch04.L4_5_6_AdditionProbability
public import QBDMathlib.Ch04.L4_5_7_DeletionProbability
public import QBDMathlib.Ch04.L4_6_3_EuclideanTransitionMeasure
public import QBD.Ch04.FrozenTick
public import QBD.Ch04.L4_6_6_ExactUnpumpedQuiescence
public import QBD.Ch04.L4_6_8_CommonHeightShiftEquivariance

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

noncomputable section

variable {N : ℕ}

instance additionSiteFintype (G : TimestampedGraph (Fin N)) : Fintype (AdditionSite G) :=
  Fintype.ofFinite _

instance triangleSiteFintype (G : TimestampedGraph (Fin N)) : Fintype (TriangleSite G) :=
  Fintype.ofFinite _

instance additionSiteDecidableEq (G : TimestampedGraph (Fin N)) : DecidableEq (AdditionSite G) :=
  Classical.decEq _

instance triangleSiteDecidableEq (G : TimestampedGraph (Fin N)) : DecidableEq (TriangleSite G) :=
  Classical.decEq _

def additionTrial (p : ℝ) (p₀ : 0 ≤ p) (p₁ : p ≤ 1) : FiniteLaw Bool :=
  ⟨fun b => if b then p else 1 - p, fun b => by cases b <;> simp [p₀, p₁],
    by rw [Fintype.sum_bool]; simp⟩

def deletionTrial (q : ℝ) (q₀ : 0 ≤ q) (q₁ : q ≤ 1) : FiniteLaw (Option (Fin 3)) :=
  ⟨triangleDeletionWeight q, (triangle_deletion_law q q₀ q₁).1, (triangle_deletion_law q q₀ q₁).2⟩

/-- The return chord proposed by a frozen addition site. -/
def additionSiteEdge {G : TimestampedGraph (Fin N)} (a : AdditionSite G) : Edge (Fin N) :=
  (a.val.2.2, a.val.1)

def frozenAdditionTrial (G : TimestampedGraph (Fin N)) (μ : ℝ) (mu : 0 ≤ μ)
    (a : AdditionSite G) : FiniteLaw Bool :=
    let p := weightedAddition G μ a.val.1 a.val.2.1 a.val.2.2
    have bound : 0 < p ∧ p ≤ 1 := addition_probability_bounds mu (by positivity)
    additionTrial p bound.1.le bound.2

def frozenDeletionTrial (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ) (cat : 0 ≤ catalyst)
    (c : TriangleSite G) : FiniteLaw (Option (Fin 3)) :=
    let q := weightedDeletion G μ catalyst c.val.1 c.val.2.1 c.val.2.2
    have bound : 0 < q ∧ q ≤ 1 := deletion_probability_bounds cat (by positivity)
    deletionTrial q bound.1.le bound.2

def frozenAdditionLaw (G : TimestampedGraph (Fin N)) (μ : ℝ) (mu : 0 ≤ μ) :
    FiniteLaw (AdditionSite G → Bool) :=
  independentLaw (frozenAdditionTrial G μ mu)

def frozenDeletionLaw (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ) (cat : 0 ≤ catalyst) :
    FiniteLaw (TriangleSite G → Option (Fin 3)) :=
  independentLaw (frozenDeletionTrial G μ catalyst cat)

theorem frozen_addition_trial_weight (G : TimestampedGraph (Fin N)) (μ : ℝ) (mu : 0 ≤ μ)
    (a : AdditionSite G) (b : Bool) :
    (frozenAdditionTrial G μ mu a).weight b =
      if b then weightedAddition G μ a.val.1 a.val.2.1 a.val.2.2
      else 1 - weightedAddition G μ a.val.1 a.val.2.1 a.val.2.2 := rfl

theorem frozen_deletion_trial_weight (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ) (cat : 0 ≤ catalyst)
    (c : TriangleSite G) (j : Option (Fin 3)) :
    (frozenDeletionTrial G μ catalyst cat c).weight j =
      triangleDeletionWeight (weightedDeletion G μ catalyst c.val.1 c.val.2.1 c.val.2.2) j := rfl

/-- Pre-tick proposals are sampled independently, including the one-edge choice of each triangle. -/
def frozenTickLaw (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ) (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) :
    FiniteLaw (FrozenTickOutcome G) := by
  let a := frozenAdditionLaw G μ mu
  let d := frozenDeletionLaw G μ catalyst cat
  exact ⟨fun ξ => a.weight ξ.1 * d.weight ξ.2,
    fun ξ => mul_nonneg (a.nonneg ξ.1) (d.nonneg ξ.2), by
      rw [Fintype.sum_prod_type]
      simp_rw [← Finset.mul_sum, d.total, mul_one]
      exact a.total⟩

abbrev FrozenSuccessor (G : TimestampedGraph (Fin N)) := Set.range (realizeFrozenTick G)

instance frozenSuccessorFintype (G : TimestampedGraph (Fin N)) : Fintype (FrozenSuccessor G) :=
  (Set.finite_range (realizeFrozenTick G)).fintype

/-- The row kernel is the normalized pushforward on realized successors. -/
def frozenTickKernel (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ) (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) :
    FiniteLaw (FrozenSuccessor G) := by
  classical
  let f := fun ξ => (⟨realizeFrozenTick G ξ, ⟨ξ, rfl⟩⟩ : FrozenSuccessor G)
  let law := frozenTickLaw G μ catalyst mu cat
  exact ⟨pushWeight f law.weight, pushforward_nonnegative f law, pushforward_normalized f law⟩

theorem frozen_tick_kernel_normalized (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ)
    (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) : ∑ g, (frozenTickKernel G μ catalyst mu cat).weight g = 1 :=
  (frozenTickKernel G μ catalyst mu cat).total

theorem finite_kernel_quiescent {V Ω C : Type} [Fintype Ω]
    (law : FiniteLaw Ω) (E eligible : Edge V → Prop) (selected deleted : Ω → Edge V → Prop)
    (addLegal : ∀ ω, IsLegalAdditionSet E (selected ω))
    (delLegal : ∀ ω, IsLegalDeletionSet E (deleted ω))
    (trigger : C → ∃ ω e, 0 < law.weight ω ∧ deleted ω e)
    (triangleFree : (C → False) → ∀ ω, 0 < law.weight ω →
      (∀ e, selected ω e ↔ retainedAdditions eligible e) ∧ (∀ e, ¬ deleted ω e)) :
    @pushWeight _ _ _ (Classical.decEq _) (fun ω => evolutionEdges E (selected ω) (deleted ω))
      law.weight E = 1 ↔ ((C → False) ∧ ∀ e, eligible e → eligible (e.2, e.1)) := by
  classical
  have supported : ∃ ω, 0 < law.weight ω := by
    by_contra! none
    have allZero (ω : Ω) : law.weight ω = 0 := le_antisymm (none ω) (law.nonneg ω)
    have total := law.total
    simp [allZero] at total
  rw [pushforward_eq_one_iff]
  have equal (ω : Ω) :
      evolutionEdges E (selected ω) (deleted ω) = E ↔
        ∀ e, evolutionEdges E (selected ω) (deleted ω) e ↔ E e :=
    ⟨fun eq e => Iff.of_eq (congrFun eq e), fun iff => funext fun e => propext (iff e)⟩
  simp_rw [equal]
  exact exact_unpumped_quiescence (fun ω => 0 < law.weight ω) selected deleted
    addLegal delLegal supported trigger triangleFree

theorem frozen_site_trial_weights_positive (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ)
    (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) :
    (∀ a : AdditionSite G, 0 < (frozenAdditionTrial G μ mu a).weight true) ∧
    (∀ (c : TriangleSite G) (j : Fin 3), 0 < (frozenDeletionTrial G μ catalyst cat c).weight (some j)) := by
  constructor
  · intro a
    rw [frozen_addition_trial_weight]
    exact (addition_probability_bounds mu (by positivity)).1
  · intro c j
    rw [frozen_deletion_trial_weight]
    exact div_pos (deletion_probability_bounds cat (by positivity)).1 (by norm_num)

private theorem vertex_stress_eq_zero_of_no_triangle_sites (G : TimestampedGraph (Fin N))
    (none : TriangleSite G → False) (v : Fin N) : vertexStress G v = 0 := by
  have empty (w : Fin N) : canonicalTrianglesThrough G.E w = [] := by
    apply List.eq_nil_iff_forall_not_mem.mpr
    rintro ⟨a, b⟩ h
    obtain ⟨aw, wb, ba, leastW, leastB, wbNe⟩ :=
      ((canonical_triangles_spec G.E w).2 a b).mp h
    exact none ⟨(a, w, b), ⟨⟨leastW.ne, leastB.ne, wbNe⟩,
      ⟨⟨leastW.ne, wbNe, leastB.ne, aw, wb⟩, ba⟩⟩, leastW, leastB⟩
  simp [vertexStress, empty, finSum]

private theorem all_addition_sites_fire_of_no_triangle_sites (G : TimestampedGraph (Fin N))
    (μ catalyst : ℝ) (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) (none : TriangleSite G → False)
    (ξ : FrozenTickOutcome G) (positive : 0 < (frozenTickLaw G μ catalyst mu cat).weight ξ)
    (a : AdditionSite G) : ξ.1 a = true := by
  cases bit : ξ.1 a
  · have p : weightedAddition G μ a.val.1 a.val.2.1 a.val.2.2 = 1 := by
      simp [weightedAddition, additionProbability, additionTension, additionStress,
        vertex_stress_eq_zero_of_no_triangle_sites G none]
    have zero : (frozenAdditionLaw G μ mu).weight ξ.1 = 0 := by
      change (∏ a', (frozenAdditionTrial G μ mu a').weight (ξ.1 a')) = 0
      exact Finset.prod_eq_zero (Finset.mem_univ a) (by simp [bit, frozen_addition_trial_weight, p])
    change 0 < (frozenAdditionLaw G μ mu).weight ξ.1 *
      (frozenDeletionLaw G μ catalyst cat).weight ξ.2 at positive
    simp [zero] at positive
  · rfl

theorem frozen_tick_kernel_quiescent (G : TimestampedGraph (Fin N)) (_causal : CausalAdjacency G.E)
    (μ catalyst : ℝ) (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) :
    (∀ ξ : FrozenTickOutcome G, 0 < (frozenTickLaw G μ catalyst mu cat).weight ξ →
      (realizeFrozenTick G ξ).E = G.E) ↔
      (IsEmpty (TriangleSite G) ∧
        ∀ a : AdditionSite G, ∃ a' : AdditionSite G, additionSiteEdge a' = (additionSiteEdge a).swap) := by
  classical
  let eligible : Edge (Fin N) → Prop := fun e => ∃ a : AdditionSite G, additionSiteEdge a = e
  let selected := fun ξ => retainedAdditions (frozenAdditions G ξ)
  let deleted := frozenDeletions G
  let law := frozenTickLaw G μ catalyst mu cat
  have addLegal (ξ : FrozenTickOutcome G) : IsLegalAdditionSet G.edges (selected ξ) :=
    fun e h => frozen_additions_absent G ξ e h.1
  have trigger (c : TriangleSite G) : ∃ ξ e, 0 < law.weight ξ ∧ deleted ξ e := by
    let ξ : FrozenTickOutcome G := (fun _ => true, fun _ => some 0)
    refine ⟨ξ, triangleCoordinate c.val 0, ?_, ⟨c, 0, rfl, rfl⟩⟩
    obtain ⟨addPos, delPos⟩ := frozen_site_trial_weights_positive G μ catalyst mu cat
    change 0 < (∏ a, (frozenAdditionTrial G μ mu a).weight true) *
      (∏ c, (frozenDeletionTrial G μ catalyst cat c).weight (some 0))
    exact mul_pos (Finset.prod_pos (fun a _ => addPos a)) (Finset.prod_pos (fun c _ => delPos c 0))
  have triangleFree (none : TriangleSite G → False) (ξ : FrozenTickOutcome G)
      (positive : 0 < law.weight ξ) :
      (∀ e, selected ξ e ↔ retainedAdditions eligible e) ∧ (∀ e, ¬ deleted ξ e) := by
    have adds (e : Edge (Fin N)) : frozenAdditions G ξ e ↔ eligible e :=
      ⟨fun ⟨a, _, eq⟩ => ⟨a, eq⟩, fun ⟨a, eq⟩ =>
        ⟨a, all_addition_sites_fire_of_no_triangle_sites G μ catalyst mu cat none ξ positive a, eq⟩⟩
    exact ⟨fun e => and_congr (adds e) (not_congr (adds e.swap)), fun _ ⟨c, _⟩ => none c⟩
  let evolve := fun ξ => evolutionEdges G.edges (selected ξ) (deleted ξ)
  have support := @pushforward_eq_one_iff _ _ _ (Classical.decEq _) evolve law G.edges
  have fixed := support.symm.trans (finite_kernel_quiescent law G.edges eligible selected deleted addLegal
    (frozen_deletions_present G) trigger triangleFree)
  have same (ξ : FrozenTickOutcome G) :
      (realizeFrozenTick G ξ).E = G.E ↔ evolve ξ = G.edges := by
    have bit (e : Edge (Fin N)) : (realizeFrozenTick G ξ).edges e ↔ evolve ξ e := by
      let P := evolve ξ e
      change @decide P (Classical.propDecidable P) = true ↔ P
      exact ⟨@of_decide_eq_true P (Classical.propDecidable P),
        @decide_eq_true P (Classical.propDecidable P)⟩
    constructor
    · intro eq
      funext e
      apply propext
      exact (bit e).symm.trans (Iff.of_eq (congrArg (· = true) (congrFun eq e)))
    · intro eq
      funext e
      exact Bool.eq_iff_iff.mpr ((bit e).trans (Iff.of_eq (congrFun eq e)))
  simp_rw [same]
  refine fixed.trans ⟨?_, ?_⟩
  · rintro ⟨noSites, reciprocal⟩
    exact ⟨⟨noSites⟩, fun a => reciprocal (additionSiteEdge a) ⟨a, rfl⟩⟩
  · rintro ⟨noSites, reciprocal⟩
    refine ⟨noSites.false, ?_⟩
    intro e he
    obtain ⟨a, ha⟩ := he
    change ∃ a' : AdditionSite G, additionSiteEdge a' = e.swap
    rw [← ha]
    exact reciprocal a

theorem shift_class_kernel_eq {Ω X : Type*} [Fintype Ω] [DecidableEq X]
    (law : FiniteLaw Ω) {G G' : TimestampedGraph (Fin N)} {c : Int}
    (shift : CommonHeightShift G G' c) (selected deleted : Ω → Edge (Fin N) → Prop)
    (incoming : ∀ ω e, retainedAdditions (selected ω) e → ∃ x, G.edges (x, e.1))
    (classOf : TimestampedGraph (Fin N) → X)
    (respects : ∀ G₁ G₂, CommonHeightShift G₁ G₂ c → classOf G₁ = classOf G₂) :
    pushWeight (fun ω => classOf (evolutionOperator G (selected ω) (deleted ω))) law.weight =
      pushWeight (fun ω => classOf (evolutionOperator G' (selected ω) (deleted ω))) law.weight := by
  congr 1
  funext ω
  exact respects _ _ (evolution_height_shift shift _ _ (incoming ω))

end

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.frozen_site_trial_weights_positive
#print axioms QBDMathlib.Ch04.frozenTickKernel
#print axioms QBDMathlib.Ch04.frozen_tick_kernel_normalized
#print axioms QBDMathlib.Ch04.finite_kernel_quiescent
#print axioms QBDMathlib.Ch04.frozen_tick_kernel_quiescent
```

#### `QBDMathlib.Ch04.FrozenTriangleMarginals` (`code/lean-mathlib/QBDMathlib/Ch04/FrozenTriangleMarginals.lean`)

```lean
module

public import QBDMathlib.Ch04.FrozenTickKernel

@[expose] public section

open QBD QBD.Ch02 QBD.Ch04
open scoped Classical

namespace QBDMathlib.Ch04

noncomputable section

variable {N : ℕ}

theorem addition_site_edge_injective (G : TimestampedGraph (Fin N)) :
    Function.Injective (additionSiteEdge (G := G)) := by
  rintro ⟨⟨v, w, u⟩, ha⟩ ⟨⟨v', w', u'⟩, hb⟩ eq
  have ueq : u = u' := congrArg Prod.fst eq
  have veq : v = v' := congrArg Prod.snd eq
  subst u'
  subst v'
  have middle : w' = w := ha.1.2.2 w' ⟨hb.1.1.2.2.2.1, hb.1.1.2.2.2.2⟩
  subst w'
  rfl

def HasAdditionSite (G : TimestampedGraph (Fin N)) (e : Edge (Fin N)) : Prop :=
  ∃ a : AdditionSite G, additionSiteEdge a = e

/-- The effective Bernoulli parameter on a directed pair. Fresh pairs without a site have parameter zero. -/
def frozenAdditionChance (G : TimestampedGraph (Fin N)) (μ : ℝ) (e : Edge (Fin N)) : ℝ := by
  classical
  exact if h : HasAdditionSite G e then
    let a := h.choose
    weightedAddition G μ a.val.1 a.val.2.1 a.val.2.2
    else 0

theorem frozen_addition_chance_at_site (G : TimestampedGraph (Fin N)) (μ : ℝ) (a : AdditionSite G) :
    frozenAdditionChance G μ (additionSiteEdge a) =
      weightedAddition G μ a.val.1 a.val.2.1 a.val.2.2 := by
  classical
  let present : HasAdditionSite G (additionSiteEdge a) := ⟨a, rfl⟩
  have chosen : present.choose = a := addition_site_edge_injective G present.choose_spec
  unfold frozenAdditionChance
  rw [dite_eq_left present, chosen]

theorem frozen_addition_chance_of_no_site (G : TimestampedGraph (Fin N)) (μ : ℝ) {e : Edge (Fin N)}
    (absent : ¬ HasAdditionSite G e) : frozenAdditionChance G μ e = 0 := by
  classical
  simp [frozenAdditionChance, absent]

def frozenDeletionChance (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ)
    (c : TriangleSite G) : ℝ :=
  weightedDeletion G μ catalyst c.val.1 c.val.2.1 c.val.2.2

def missingFrozenEdges (G : TimestampedGraph (Fin N)) (T : Finset (Edge (Fin N))) :
    Finset (Edge (Fin N)) := T.filter fun e => !G.E e

def frozenTriangleOverlap (G : TimestampedGraph (Fin N)) (T : Finset (Edge (Fin N)))
    (c : TriangleSite G) : ℕ :=
  (Finset.univ.filter fun j => triangleCoordinate c.val j ∈ T).card

def birthTrialAllowed {G : TimestampedGraph (Fin N)} (M : Finset (Edge (Fin N)))
    (a : AdditionSite G) (b : Bool) : Prop :=
  (additionSiteEdge a ∈ M → b = true) ∧ ((additionSiteEdge a).swap ∈ M → b = false)

def deletionTrialAllowed {G : TimestampedGraph (Fin N)} (T : Finset (Edge (Fin N)))
    (c : TriangleSite G) : Option (Fin 3) → Prop
  | none => True
  | some j => triangleCoordinate c.val j ∉ T

instance deletionTrialAllowedDecidable {G : TimestampedGraph (Fin N)}
    (T : Finset (Edge (Fin N))) (c : TriangleSite G) : DecidablePred (deletionTrialAllowed T c)
  | none => isTrue True.intro
  | some j => inferInstanceAs (Decidable (triangleCoordinate c.val j ∉ T))

theorem frozen_edge_present (G : TimestampedGraph (Fin N)) (ξ : FrozenTickOutcome G)
    (e : Edge (Fin N)) :
    (realizeFrozenTick G ξ).edges e ↔
      (G.edges e ∨ (frozenAdditions G ξ e ∧ ¬ frozenAdditions G ξ e.swap)) ∧
        ¬ frozenDeletions G ξ e := by
  classical
  let P := evolutionEdges G.edges (retainedAdditions (frozenAdditions G ξ)) (frozenDeletions G ξ) e
  change @decide P (Classical.propDecidable P) = true ↔ P
  exact ⟨@of_decide_eq_true P (Classical.propDecidable P),
    @decide_eq_true P (Classical.propDecidable P)⟩

/-- The four-stage realization preserves all required edges precisely when every
required chord is retained and every old triangle's deletion decision avoids them. -/
theorem frozen_all_edges_present_iff (G : TimestampedGraph (Fin N)) (ξ : FrozenTickOutcome G)
    (T : Finset (Edge (Fin N)))
    (eligible : ∀ e ∈ missingFrozenEdges G T, HasAdditionSite G e) :
    (∀ e ∈ T, (realizeFrozenTick G ξ).edges e) ↔
      (∀ a, birthTrialAllowed (missingFrozenEdges G T) a (ξ.1 a)) ∧
      ∀ c, deletionTrialAllowed T c (ξ.2 c) := by
  classical
  have missing (e : Edge (Fin N)) : e ∈ missingFrozenEdges G T ↔ e ∈ T ∧ ¬ G.edges e := by
    cases state : G.E e <;> simp [missingFrozenEdges, TimestampedGraph.edges, state]
  constructor
  · intro remains
    have kept (e : Edge (Fin N)) (h : e ∈ missingFrozenEdges G T) :
        frozenAdditions G ξ e ∧ ¬ frozenAdditions G ξ e.swap := by
      have he := (missing e).mp h
      exact ((frozen_edge_present G ξ e).mp (remains e he.1)).1.resolve_left he.2
    refine ⟨fun a => ⟨?_, ?_⟩, ?_⟩
    · intro m
      obtain ⟨a', selected, same⟩ := (kept (additionSiteEdge a) m).1
      exact (addition_site_edge_injective G same) ▸ selected
    · intro m
      cases bit : ξ.1 a with
      | false => rfl
      | true =>
        exact False.elim ((kept (additionSiteEdge a).swap m).2
          ⟨a, bit, by simp [additionSiteEdge, Prod.swap]⟩)
    · intro site
      cases h : ξ.2 site with
      | none => trivial
      | some j =>
        intro present
        exact ((frozen_edge_present G ξ _).mp (remains _ present)).2 ⟨site, j, h, rfl⟩
  · rintro ⟨birth, deletion⟩ e he
    apply (frozen_edge_present G ξ e).mpr
    refine ⟨?_, ?_⟩
    · by_cases old : G.edges e
      · exact Or.inl old
      · have em := (missing e).mpr ⟨he, old⟩
        obtain ⟨a, rfl⟩ := eligible e em
        refine Or.inr ⟨⟨a, (birth a).1 em, rfl⟩, ?_⟩
        rintro ⟨a', selected, eq⟩
        change additionSiteEdge a' = (additionSiteEdge a).swap at eq
        have swapped : (additionSiteEdge a').swap = additionSiteEdge a := by rw [eq, Prod.swap_swap]
        have rejected := (birth a').2 (swapped.symm ▸ em)
        rw [selected] at rejected
        contradiction
    · rintro ⟨c, j, selected, rfl⟩
      have avoids := deletion c
      rw [selected] at avoids
      exact avoids he

private theorem prod_over_trial_image {A E : Type*} [Fintype A] [DecidableEq E]
    (edge : A → E) (injective : Function.Injective edge) (M : Finset E) (factor : E → ℝ)
    (unit : ∀ e ∈ M, (¬ ∃ a, edge a = e) → factor e = 1) :
    (∏ a, if edge a ∈ M then factor (edge a) else 1) = ∏ e ∈ M, factor e := by
  classical
  let s : Finset A := Finset.univ.filter fun a => edge a ∈ M
  have within : s.image edge ⊆ M := by
    rintro e he
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp he
    exact (Finset.mem_filter.mp ha).2
  calc
    _ = ∏ a ∈ s, factor (edge a) := (Finset.prod_filter _ _).symm
    _ = ∏ e ∈ s.image edge, factor e :=
      (Finset.prod_image (fun _ _ _ _ h => injective h)).symm
    _ = _ := Finset.prod_subset within fun e he outside => unit e he fun ⟨a, ha⟩ =>
      outside (Finset.mem_image.mpr ⟨a, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ha.symm ▸ he⟩, ha⟩)

theorem frozen_birth_marginal (G : TimestampedGraph (Fin N)) (μ : ℝ) (mu : 0 ≤ μ)
    (M : Finset (Edge (Fin N))) (eligible : ∀ e ∈ M, HasAdditionSite G e)
    (noReverse : ∀ e ∈ M, e.swap ∉ M) :
    (∑ bits, if ∀ a, birthTrialAllowed M a (bits a) then (frozenAdditionLaw G μ mu).weight bits
      else 0) =
    ∏ e ∈ M, frozenAdditionChance G μ e * (1 - frozenAdditionChance G μ e.swap) := by
  classical
  unfold frozenAdditionLaw
  rw [independent_event_mass (O := fun _ => Bool) (frozenAdditionTrial G μ mu) (birthTrialAllowed M)]
  let p := frozenAdditionChance G μ
  have coordinate (a : AdditionSite G) :
      (∑ b : Bool, if birthTrialAllowed M a b then (frozenAdditionTrial G μ mu a).weight b else 0) =
      (if additionSiteEdge a ∈ M then p (additionSiteEdge a) else 1) *
      (if (additionSiteEdge a).swap ∈ M then 1 - p (additionSiteEdge a) else 1) := by
    rw [Fintype.sum_bool]
    simp only [frozen_addition_trial_weight, p, frozen_addition_chance_at_site]
    by_cases first : additionSiteEdge a ∈ M
    · simp [birthTrialAllowed, first, noReverse _ first]
    · by_cases second : (additionSiteEdge a).swap ∈ M
      · simp [birthTrialAllowed, first, second]
      · simp [birthTrialAllowed, first, second]
  simp_rw [coordinate]
  rw [Finset.prod_mul_distrib, Finset.prod_mul_distrib]
  congr 1
  · apply prod_over_trial_image additionSiteEdge (addition_site_edge_injective G)
    intro e he no
    exact False.elim (no (eligible e he))
  · have swapped : Function.Injective (fun a : AdditionSite G => (additionSiteEdge a).swap) := by
      intro a b h
      apply addition_site_edge_injective G
      simpa only [Prod.swap_swap] using congrArg Prod.swap h
    simpa only [Prod.swap_swap] using
      prod_over_trial_image (fun a : AdditionSite G => (additionSiteEdge a).swap) swapped M
        (fun e => 1 - p e.swap) (fun e _ absent => by
          have no : ¬ HasAdditionSite G e.swap := by
            rintro ⟨a, h⟩
            exact absent ⟨a, by simpa only [Prod.swap_swap] using congrArg Prod.swap h⟩
          simp [p, frozen_addition_chance_of_no_site G μ no])

theorem frozen_retention_marginal (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ)
    (cat : 0 ≤ catalyst) (T : Finset (Edge (Fin N))) :
    (∑ choices, if ∀ c, deletionTrialAllowed T c (choices c)
      then (frozenDeletionLaw G μ catalyst cat).weight choices else 0) =
      ∏ c : TriangleSite G, (1 - frozenDeletionChance G μ catalyst c *
        (frozenTriangleOverlap G T c : ℝ) / 3) := by
  classical
  unfold frozenDeletionLaw
  rw [independent_event_mass (O := fun _ => Option (Fin 3)) (frozenDeletionTrial G μ catalyst cat)
    (deletionTrialAllowed T)]
  apply Finset.prod_congr rfl
  intro c _
  let q := frozenDeletionChance G μ catalyst c
  rw [Fintype.sum_option]
  simp only [frozen_deletion_trial_weight, triangleDeletionWeight]
  change (1 - q) + (∑ j : Fin 3, if triangleCoordinate c.val j ∉ T then q / 3 else 0) = _
  rw [← Finset.sum_filter]
  let hit : Finset (Fin 3) := Finset.univ.filter fun j => triangleCoordinate c.val j ∈ T
  let safe : Finset (Fin 3) := Finset.univ.filter fun j => triangleCoordinate c.val j ∉ T
  have counts : hit.card + safe.card = 3 := by
    dsimp only [hit, safe]
    rw [Finset.card_filter_add_card_filter_not, Finset.card_univ, Fintype.card_fin]
  have castCounts : (hit.card : ℝ) + safe.card = 3 := by exact_mod_cast counts
  change (1 - q) + (∑ _ ∈ safe, q / 3) = 1 - q * (hit.card : ℝ) / 3
  rw [Finset.sum_const, nsmul_eq_mul]
  rw [show (safe.card : ℝ) = 3 - hit.card by linarith]
  ring

/-- The product sampler and the deterministic realization give the birth times
retention marginal for any group of required edges with no missing reciprocal pair. -/
theorem frozen_required_edges_marginal (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ)
    (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) (T : Finset (Edge (Fin N)))
    (eligible : ∀ e ∈ missingFrozenEdges G T, HasAdditionSite G e)
    (noReverse : ∀ e ∈ missingFrozenEdges G T, e.swap ∉ missingFrozenEdges G T) :
    (∑ ξ : FrozenTickOutcome G, if ∀ e ∈ T, (realizeFrozenTick G ξ).edges e
      then (frozenTickLaw G μ catalyst mu cat).weight ξ else 0) =
    (∏ e ∈ missingFrozenEdges G T,
      frozenAdditionChance G μ e * (1 - frozenAdditionChance G μ e.swap)) *
    ∏ c : TriangleSite G, (1 - frozenDeletionChance G μ catalyst c *
      (frozenTriangleOverlap G T c : ℝ) / 3) := by
  classical
  let A := frozenAdditionLaw G μ mu
  let D := frozenDeletionLaw G μ catalyst cat
  let allowedA := fun bits : AdditionSite G → Bool => ∀ a, birthTrialAllowed (missingFrozenEdges G T) a (bits a)
  let allowedD := fun choices : TriangleSite G → Option (Fin 3) => ∀ c, deletionTrialAllowed T c (choices c)
  rw [← frozen_birth_marginal G μ mu _ eligible noReverse, ← frozen_retention_marginal G μ catalyst cat]
  rw [Fintype.sum_prod_type, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro bits _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro choices _
  have iff := frozen_all_edges_present_iff G (bits, choices) T eligible
  change (∀ e ∈ T, (realizeFrozenTick G (bits, choices)).edges e) ↔
    allowedA bits ∧ allowedD choices at iff
  change (if ∀ e ∈ T, (realizeFrozenTick G (bits, choices)).edges e
    then A.weight bits * D.weight choices else 0) =
      (if allowedA bits then A.weight bits else 0) * (if allowedD choices then D.weight choices else 0)
  by_cases first : allowedA bits
  · by_cases second : allowedD choices
    · rw [ite_eq_left (iff.mpr ⟨first, second⟩), ite_eq_left first, ite_eq_left second]
    · rw [ite_eq_right (fun h => second (iff.mp h).2), ite_eq_right second, mul_zero]
  · rw [ite_eq_right (fun h => first (iff.mp h).1), ite_eq_right first, zero_mul]

end

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.addition_site_edge_injective
#print axioms QBDMathlib.Ch04.frozen_all_edges_present_iff
#print axioms QBDMathlib.Ch04.frozen_birth_marginal
#print axioms QBDMathlib.Ch04.frozen_retention_marginal
#print axioms QBDMathlib.Ch04.frozen_required_edges_marginal
```

#### `QBDMathlib.Ch04.PerronExistence` (`code/lean-mathlib/QBDMathlib/Ch04/PerronExistence.lean`)

```lean
module

public import QBDMathlib.Ch04.Defs
public import Mathlib.Algebra.BigOperators.Field
public import Mathlib.LinearAlgebra.Matrix.Irreducible.Defs
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Order.Compact
public import Mathlib.Analysis.Normed.Group.Constructions

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

open Matrix
open scoped Matrix

variable {X : Type*} [Fintype X] [Nonempty X] [DecidableEq X]

omit [Nonempty X] [DecidableEq X] in
private theorem nonnegative_row_product (Q : Matrix X X ℝ) (hQ : ∀ i j, 0 ≤ Q i j)
    (p : X → ℝ) (hp : ∀ i, 0 ≤ p i) (j : X) : 0 ≤ (p ᵥ* Q) j :=
  Finset.sum_nonneg (fun i _ => mul_nonneg (hp i) (hQ i j))

omit [Nonempty X] [DecidableEq X] in
private theorem positive_row_product (S : Matrix X X ℝ) (hS : ∀ i j, 0 < S i j)
    (v : X → ℝ) (v₀ : ∀ i, 0 ≤ v i) {i : X} (vi : 0 < v i) (j : X) :
    0 < (v ᵥ* S) j :=
  (mul_pos vi (hS i j)).trans_le
    (Finset.single_le_sum (fun k _ => mul_nonneg (v₀ k) (hS k j).le) (Finset.mem_univ i))

omit [Nonempty X] [DecidableEq X] in
private theorem law_has_positive_coordinate (p : FiniteLaw X) : ∃ i, 0 < p.weight i := by
  by_contra! none
  have zero (i : X) : p.weight i = 0 := le_antisymm (none i) (p.nonneg i)
  have total := p.total
  simp [zero] at total

omit [Nonempty X] [DecidableEq X] in
private theorem row_mass_bound (Q : Matrix X X ℝ) (hQ : ∀ i j, 0 ≤ Q i j) (p : FiniteLaw X) :
    mass (p.weight ᵥ* Q) ≤ ∑ i, ∑ j, Q i j := by
  let M := ∑ i, ∑ j, Q i j
  unfold mass
  simp only [Matrix.vecMul, dotProduct]
  rw [Finset.sum_comm]
  simp_rw [← Finset.mul_sum]
  calc
    _ ≤ ∑ i, p.weight i * M := by
      apply Finset.sum_le_sum
      intro i _
      apply mul_le_mul_of_nonneg_left _ (p.nonneg i)
      exact Finset.single_le_sum (fun k _ => Finset.sum_nonneg (fun j _ => hQ k j)) (Finset.mem_univ i)
    _ = _ := by rw [← Finset.sum_mul, p.total, one_mul]

set_option maxHeartbeats 800000 in
omit [DecidableEq X] in
/-- A positive matrix commuting with a nonnegative matrix makes every nonzero
nonnegative residual strictly positive, which forces equality at the compact maximum. -/
private theorem compact_left_eigen (Q S : Matrix X X ℝ) (hQ : ∀ i j, 0 ≤ Q i j)
    (hS : ∀ i j, 0 < S i j) (commutes : S * Q = Q * S) :
    ∃ (root : ℝ) (p : FiniteLaw X), 0 ≤ root ∧ (∀ i, 0 < p.weight i) ∧
      p.weight ᵥ* Q = root • p.weight := by
  let M := ∑ i, ∑ j, Q i j
  have M₀ : 0 ≤ M := Finset.sum_nonneg (fun i _ => Finset.sum_nonneg (fun j _ => hQ i j))
  let space : Set ((X → ℝ) × ℝ) :=
    (Set.Icc 0 1 ×ˢ Set.Icc 0 M) ∩
      {z | mass z.1 = 1 ∧ ∀ j, z.2 * z.1 j ≤ (z.1 ᵥ* Q) j}
  have massContinuous : Continuous (fun z : ((X → ℝ) × ℝ) => mass z.1) := by
    unfold mass
    fun_prop
  have constraintContinuous (j : X) :
      Continuous (fun z : ((X → ℝ) × ℝ) => (z.1 ᵥ* Q) j) := by
    simp only [Matrix.vecMul, dotProduct]
    fun_prop
  have closed : IsClosed {z : (X → ℝ) × ℝ | mass z.1 = 1 ∧
      ∀ j, z.2 * z.1 j ≤ (z.1 ᵥ* Q) j} := by
    let domain : Set ((X → ℝ) × ℝ) :=
      {z | mass z.1 = 1} ∩ ⋂ j, {z | z.2 * z.1 j ≤ (z.1 ᵥ* Q) j}
    have eq : {z : (X → ℝ) × ℝ | mass z.1 = 1 ∧
        ∀ j, z.2 * z.1 j ≤ (z.1 ᵥ* Q) j} = domain := by
      ext z
      simp [domain]
    rw [eq]
    exact (isClosed_eq massContinuous continuous_const).inter
      (isClosed_iInter (fun j => isClosed_le
        (show Continuous (fun z : (X → ℝ) × ℝ => z.2 * z.1 j) by fun_prop)
        (constraintContinuous j)))
  have compact : IsCompact space := (isCompact_Icc.prod isCompact_Icc).inter_right closed
  have feasible (p : FiniteLaw X) {a : ℝ} (a₀ : 0 ≤ a)
      (bound : ∀ i, a * p.weight i ≤ (p.weight ᵥ* Q) i) : (p.weight, a) ∈ space := by
    have single (i : X) : p.weight i ≤ 1 := by
      rw [← p.total]
      exact Finset.single_le_sum (fun k _ => p.nonneg k) (Finset.mem_univ i)
    have aM : a ≤ M := by
      have sums := Finset.sum_le_sum (s := (Finset.univ : Finset X)) (fun i _ => bound i)
      rw [← Finset.mul_sum, p.total, mul_one] at sums
      exact sums.trans (row_mass_bound Q hQ p)
    exact ⟨⟨⟨p.nonneg, single⟩, ⟨a₀, aM⟩⟩, p.total, bound⟩
  let uniform : FiniteLaw X :=
    ⟨fun _ => (Fintype.card X : ℝ)⁻¹, fun _ => by positivity,
      by simp [Fintype.card_ne_zero]⟩
  have inhabited : space.Nonempty :=
    ⟨(uniform.weight, 0), feasible uniform le_rfl (by
      intro i
      simpa only [zero_mul] using nonnegative_row_product Q hQ uniform.weight uniform.nonneg i)⟩
  obtain ⟨⟨v, root⟩, member, maximizes⟩ :=
    compact.exists_isMaxOn inhabited continuous_snd.continuousOn
  have root₀ : 0 ≤ root := member.1.2.1
  let p : FiniteLaw X := ⟨v, member.1.1.1, member.2.1⟩
  let d := p.weight ᵥ* Q - root • p.weight
  have d₀ (i : X) : 0 ≤ d i := sub_nonneg.mpr (member.2.2 i)
  let w := p.weight ᵥ* S
  obtain ⟨i, hi⟩ := law_has_positive_coordinate p
  have wpos (j : X) : 0 < w j := positive_row_product S hS p.weight p.nonneg hi j
  have normPos : 0 < mass w := Finset.sum_pos (fun j _ => wpos j) Finset.univ_nonempty
  let next : FiniteLaw X :=
    ⟨fun j => w j / mass w, fun j => (div_pos (wpos j) normPos).le, by
      rw [← Finset.sum_div]
      exact div_self normPos.ne'⟩
  have asScale : next.weight = (mass w)⁻¹ • w := by
    funext x
    exact div_eq_inv_mul (w x) (mass w)
  have step : w ᵥ* Q - root • w = d ᵥ* S := by
    unfold w d
    rw [Matrix.vecMul_vecMul, commutes, ← Matrix.vecMul_vecMul, Matrix.sub_vecMul, Matrix.smul_vecMul]
  have eq : d = 0 := by
    by_contra notZero
    have some : ∃ j, 0 < d j := by
      by_contra! none
      exact notZero (funext fun j => le_antisymm (none j) (d₀ j))
    obtain ⟨j, positive⟩ := some
    have residual (k : X) : 0 < (w ᵥ* Q) k - root * w k := by
      change 0 < (w ᵥ* Q - root • w) k
      rw [step]
      exact positive_row_product S hS d d₀ positive k
    let ratio := fun k : X => ((w ᵥ* Q) k - root * w k) / w k
    obtain ⟨k, _, minRatio⟩ := Finset.exists_min_image (Finset.univ : Finset X) ratio Finset.univ_nonempty
    have delta : 0 < ratio k := div_pos (residual k) (wpos k)
    have larger (j : X) : (root + ratio k) * next.weight j ≤ (next.weight ᵥ* Q) j := by
      have leRatio := (le_div_iff₀ (wpos j)).mp (minRatio j (Finset.mem_univ j))
      have before : (root + ratio k) * w j ≤ (w ᵥ* Q) j := by
        rw [add_mul]
        linarith
      change (root + ratio k) * (w j / mass w) ≤ (next.weight ᵥ* Q) j
      conv_rhs => rw [asScale, Matrix.smul_vecMul]
      change (root + ratio k) * (w j / mass w) ≤ (mass w)⁻¹ * (w ᵥ* Q) j
      rw [← mul_div_assoc, ← div_eq_inv_mul]
      exact div_le_div_of_nonneg_right before normPos.le
    have maxBound : root + ratio k ≤ root := maximizes (feasible next (add_nonneg root₀ delta.le) larger)
    linarith
  refine ⟨root, next, root₀, fun j => div_pos (wpos j) normPos, ?_⟩
  have fixedW : w ᵥ* Q = root • w := by
    apply sub_eq_zero.mp
    rw [step, eq, Matrix.zero_vecMul]
  rw [asScale, Matrix.smul_vecMul, fixedW, smul_smul, smul_smul, mul_comm ((mass w)⁻¹)]

omit [Nonempty X] in
theorem positive_commuting_matrix (Q : Matrix X X ℝ) (irr : Q.IsIrreducible) :
    ∃ S : Matrix X X ℝ, (∀ i j, 0 < S i j) ∧ S * Q = Q * S := by
  classical
  choose k hk using (Matrix.isIrreducible_iff_exists_pow_pos irr.nonneg).mp irr
  let N := ∑ i, ∑ j, k i j
  let S := ∑ t ∈ Finset.range (N + 1), Q ^ t
  refine ⟨S, ?_, ?_⟩
  · intro i j
    have bound : k i j ≤ N := calc
      _ ≤ ∑ x, k i x := Finset.single_le_sum (fun _ _ => Nat.zero_le _) (Finset.mem_univ j)
      _ ≤ N := Finset.single_le_sum (f := fun y => ∑ x, k y x)
        (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)
    unfold S
    simp only [Matrix.sum_apply]
    exact (hk i j).2.trans_le (Finset.single_le_sum
      (fun t _ => Matrix.pow_apply_nonneg irr.nonneg t i j) (Finset.mem_range.mpr (Nat.lt_succ_of_le bound)))
  · unfold S
    simp_rw [Finset.sum_mul, Finset.mul_sum, ← pow_succ, ← pow_succ']

theorem irreducible_left_eigen (Q : Matrix X X ℝ) (irr : Q.IsIrreducible) :
    ∃ (root : ℝ) (p : FiniteLaw X), 0 < root ∧ (∀ i, 0 < p.weight i) ∧
      p.weight ᵥ* Q = root • p.weight := by
  obtain ⟨S, positive, commutes⟩ := positive_commuting_matrix Q irr
  obtain ⟨root, p, root₀, ppos, eigen⟩ := compact_left_eigen Q S irr.nonneg positive commutes
  refine ⟨root, p, lt_of_le_of_ne root₀ ?_, ppos, eigen⟩
  intro zero
  have vanishes : p.weight ᵥ* Q = 0 := by simp [eigen, ← zero]
  have notZero : Q ≠ 0 := by
    intro h
    obtain ⟨k, positive, hk⟩ :=
      (Matrix.isIrreducible_iff_exists_pow_pos irr.nonneg).mp irr (Classical.arbitrary X) (Classical.arbitrary X)
    rw [h, zero_pow positive.ne'] at hk
    exact (lt_irrefl 0) hk
  apply notZero
  ext i j
  have bound : p.weight i * Q i j ≤ (p.weight ᵥ* Q) j :=
    Finset.single_le_sum (fun k _ => mul_nonneg (p.nonneg k) (irr.nonneg k j)) (Finset.mem_univ i)
  have eq := congrFun vanishes j
  change (p.weight ᵥ* Q) j = 0 at eq
  have nonpos : p.weight i * Q i j ≤ 0 := bound.trans (le_of_eq eq)
  exact le_antisymm (nonpos_of_mul_nonpos_right nonpos (ppos i)) (irr.nonneg i j)

omit [Nonempty X] in
theorem left_eigen_power (Q : Matrix X X ℝ) (v : X → ℝ) (root : ℝ)
    (eigen : v ᵥ* Q = root • v) (t : ℕ) : v ᵥ* Q ^ t = root ^ t • v := by
  induction t with
  | zero => simp
  | succ t ih =>
    rw [pow_succ, ← Matrix.vecMul_vecMul, ih, Matrix.smul_vecMul, eigen, smul_smul, pow_succ]

/-- A signed eigenvector at the same root is proportional to the positive left vector. -/
theorem irreducible_left_eigenvector_simple (Q : Matrix X X ℝ) (irr : Q.IsIrreducible)
    (p : FiniteLaw X) (ppos : ∀ i, 0 < p.weight i) (v : X → ℝ) (root : ℝ)
    (pEigen : p.weight ᵥ* Q = root • p.weight) (vEigen : v ᵥ* Q = root • v) :
    v = mass v • p.weight := by
  let ratio := fun j => v j / p.weight j
  obtain ⟨i, _, minRatio⟩ :=
    Finset.exists_min_image (Finset.univ : Finset X) ratio Finset.univ_nonempty
  let d := v - ratio i • p.weight
  have d₀ (j : X) : 0 ≤ d j := sub_nonneg.mpr
    ((le_div_iff₀ (ppos j)).mp (minRatio j (Finset.mem_univ j)))
  have di : d i = 0 := by
    change v i - (v i / p.weight i) * p.weight i = 0
    rw [div_mul_cancel₀ _ (ppos i).ne', sub_self]
  have deigen : d ᵥ* Q = root • d := by
    simp only [d, Matrix.sub_vecMul, Matrix.smul_vecMul, pEigen, vEigen,
      smul_sub, smul_smul, mul_comm (ratio i) root]
  have allZero (j : X) : d j = 0 := by
    by_contra ne
    have pos : 0 < d j := lt_of_le_of_ne (d₀ j) (Ne.symm ne)
    obtain ⟨k, _, entry⟩ := (Matrix.isIrreducible_iff_exists_pow_pos irr.nonneg).mp irr j i
    have value : (d ᵥ* Q ^ k) i = 0 := by
      rw [left_eigen_power Q d root deigen, Pi.smul_apply, di, smul_zero]
    have bound : d j * (Q ^ k) j i ≤ (d ᵥ* Q ^ k) i :=
      Finset.single_le_sum (fun l _ => mul_nonneg (d₀ l) (Matrix.pow_apply_nonneg irr.nonneg k l i))
        (Finset.mem_univ j)
    rw [value] at bound
    exact (not_lt_of_ge bound) (mul_pos pos entry)
  have scalar : v = ratio i • p.weight := sub_eq_zero.mp (funext allZero)
  have mr : mass v = ratio i := by
    rw [scalar]
    change (∑ j, ratio i * p.weight j) = _
    rw [← Finset.mul_sum, p.total, mul_one]
  rw [mr]
  exact scalar

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.positive_commuting_matrix
#print axioms QBDMathlib.Ch04.irreducible_left_eigen
#print axioms QBDMathlib.Ch04.irreducible_left_eigenvector_simple
```

#### `QBDMathlib.Ch04.PrimitiveSpectralGap` (`code/lean-mathlib/QBDMathlib/Ch04/PrimitiveSpectralGap.lean`)

```lean
module

public import QBDMathlib.Ch04.L4_7_4_ConditionalSpectralConvergence

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

open Matrix Filter
open scoped Matrix Matrix.Norms.Operator NNReal Topology

variable {X : Type*} [Fintype X] [DecidableEq X] [Nonempty X]

omit [Nonempty X] in
private theorem right_fixed_by_powers (A : Matrix X X ℝ) (r : X → ℝ) (fixed : A *ᵥ r = r)
    (n : ℕ) : A ^ n *ᵥ r = r := by
  induction n with
  | zero => simp
  | succ n ih => rw [pow_succ', ← Matrix.mulVec_mulVec, ih, fixed]

omit [DecidableEq X] [Nonempty X] in
private theorem weighted_entry_bound (A : Matrix X X ℝ) (r : X → ℝ)
    (positive : ∀ j, 0 < r j) (nonneg : ∀ i j, 0 ≤ A i j) (fixed : A *ᵥ r = r) (i j : X) :
    A i j ≤ r i / r j := by
  apply (le_div_iff₀ (positive j)).mpr
  have term : A i j * r j ≤ (A *ᵥ r) i :=
    Finset.single_le_sum (fun k _ => mul_nonneg (nonneg i k) (positive k).le) (Finset.mem_univ j)
  rwa [fixed] at term

omit [Nonempty X] in
private theorem operator_norm_le_entries (A : Matrix X X ℝ) (C : ℝ) (C₀ : 0 ≤ C)
    (bound : ∀ i, (∑ j, |A i j|) ≤ C) : ‖A‖ ≤ C := by
  let c : ℝ≥0 := ⟨C, C₀⟩
  rw [Matrix.linfty_opNorm_def]
  change ((Finset.univ.sup (fun i : X => ∑ j, ‖A i j‖₊) : ℝ≥0) : ℝ) ≤ (c : ℝ)
  have row (i : X) : (∑ j, ‖A i j‖₊) ≤ c := by
    change ((∑ j, ‖A i j‖₊ : ℝ≥0) : ℝ) ≤ (c : ℝ)
    simp only [NNReal.coe_sum, coe_nnNorm, Real.norm_eq_abs]
    change _ ≤ C
    exact bound i
  exact_mod_cast (Finset.sup_le (fun i _ => row i))

theorem gelfand_radius_of_positive_right_eigenvector (Q : Matrix X X ℝ) (r : X → ℝ)
    {root : ℝ} (root₀ : 0 < root) (hQ : ∀ i j, 0 ≤ Q i j) (hr : ∀ i, 0 < r i)
    (eigen : Q *ᵥ r = root • r) : gelfandRadius Q = root := by
  let A := root⁻¹ • Q
  have hA (i j : X) : 0 ≤ A i j := mul_nonneg (inv_nonneg.mpr root₀.le) (hQ i j)
  have fixed : A *ᵥ r = r := by
    unfold A
    rw [Matrix.smul_mulVec, eigen, smul_smul, inv_mul_cancel₀ root₀.ne', one_smul]
  let C := ∑ i : X, ∑ j : X, r i / r j
  have C₀ : 0 ≤ C := Finset.sum_nonneg (fun i _ => Finset.sum_nonneg
    (fun j _ => div_nonneg (hr i).le (hr j).le))
  have upper : gelfandRadius A ≤ 1 := by
    apply gelfandRadius_le_of_bound (C := C) (by norm_num)
    intro n
    rw [one_pow, mul_one]
    apply operator_norm_le_entries _ C C₀
    intro i
    calc
      _ ≤ ∑ j, r i / r j := by
        apply Finset.sum_le_sum
        intro j _
        rw [abs_of_nonneg (Matrix.pow_apply_nonneg hA n i j)]
        exact weighted_entry_bound (A ^ n) r hr (Matrix.pow_apply_nonneg hA n)
          (right_fixed_by_powers A r fixed n) i j
      _ ≤ C := Finset.single_le_sum (f := fun i : X => ∑ j : X, r i / r j)
        (fun i _ => Finset.sum_nonneg (fun j _ => div_nonneg (hr i).le (hr j).le))
        (Finset.mem_univ i)
  have nonzero : r ≠ 0 := by
    intro eq
    obtain ⟨i⟩ := ‹Nonempty X›
    exact (hr i).ne' (congrFun eq i)
  have normPos := norm_pos_iff.mpr nonzero
  have normLower (n : ℕ) : 1 ≤ ‖A ^ n‖ := by
    have vector := Matrix.linfty_opNorm_mulVec (A ^ n) r
    rw [right_fixed_by_powers A r fixed] at vector
    by_contra! lower
    have less := mul_lt_mul_of_pos_right lower normPos
    linarith
  have lower : 1 ≤ gelfandRadius A :=
    ge_of_tendsto (tendsto_gelfandRadius A)
      (Eventually.of_forall (fun n => Real.one_le_rpow (normLower n) (by positivity)))
  have one := le_antisymm upper lower
  rw [show A = root⁻¹ • Q from rfl, gelfandRadius_smul, Real.norm_eq_abs,
    abs_of_pos (inv_pos.mpr root₀)] at one
  exact (inv_mul_eq_iff_eq_mul₀ root₀.ne').mp one |>.trans (mul_one root)

omit [Nonempty X] in
private theorem radius_of_difference_le_one (A P : Matrix X X ℝ) (r : X → ℝ)
    (r₀ : ∀ j, 0 < r j) (a₀ : ∀ i j, 0 ≤ A i j) (p₀ : ∀ i j, 0 ≤ P i j)
    (ar : A *ᵥ r = r) (pr : P *ᵥ r = r) (proj : P * P = P)
    (left : P * (A - P) = 0) (right : (A - P) * P = 0) :
    gelfandRadius (A - P) ≤ 1 := by
  let B : ℝ := ∑ i : X, ∑ j : X, 2 * (r i / r j)
  have B₀ : 0 ≤ B := Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ =>
    mul_nonneg (by norm_num) (div_nonneg (r₀ i).le (r₀ j).le)
  refine gelfandRadius_le_of_bound (C := max ‖(1 : Matrix X X ℝ)‖ B)
    (by norm_num : (0 : ℝ) ≤ 1) ?_
  intro t
  cases t with
  | zero => simpa only [pow_zero, mul_one] using le_max_left ‖(1 : Matrix X X ℝ)‖ B
  | succ n =>
    have decomposition := perron_projection_power P (A - P) proj left right n
    have addCancel : P + (A - P) = A := by abel
    rw [addCancel] at decomposition
    have difference : (A - P) ^ (n + 1) = A ^ (n + 1) - P := by rw [decomposition]; abel
    rw [difference, one_pow, mul_one]
    apply le_trans _ (le_max_right _ _)
    apply operator_norm_le_entries _ B B₀
    intro i
    calc
      _ ≤ ∑ j, 2 * (r i / r j) := by
        apply Finset.sum_le_sum
        intro j _
        have hA := Matrix.pow_apply_nonneg a₀ (n + 1) i j
        have aBound := weighted_entry_bound (A ^ (n + 1)) r r₀
          (Matrix.pow_apply_nonneg a₀ _) (right_fixed_by_powers A r ar _) i j
        have pBound := weighted_entry_bound P r r₀ p₀ pr i j
        change |(A ^ (n + 1)) i j - P i j| ≤ _
        rw [abs_le]
        constructor <;> linarith [p₀ i j]
      _ ≤ B := Finset.single_le_sum (f := fun x : X => ∑ j : X, 2 * (r x / r j))
        (fun x _ => Finset.sum_nonneg (fun j _ => by positivity [(r₀ x).le, (r₀ j).le]))
        (Finset.mem_univ i)

/-- A primitive matrix fixing a strictly positive vector has a strictly contracting
Perron remainder when the projection fixes the same vector. -/
theorem primitive_perron_remainder_lt_one (A P : Matrix X X ℝ) (primitive : A.IsPrimitive)
    (r : X → ℝ) (r₀ : ∀ i, 0 < r i) (aFixed : A *ᵥ r = r)
    (p₀ : ∀ i j, 0 ≤ P i j) (pFixed : P *ᵥ r = r)
    (proj : P * P = P) (left : P * A = P) (right : A * P = P) :
    gelfandRadius (A - P) < 1 := by
  obtain ⟨k, k₀, positive⟩ := primitive.exists_pos_pow
  let ratio := fun ij : X × X => (A ^ k) ij.1 ij.2 / (P ij.1 ij.2 + 1)
  obtain ⟨ij, _, least⟩ :=
    Finset.exists_min_image (Finset.univ : Finset (X × X)) ratio Finset.univ_nonempty
  let δ := min (1 / 2 : ℝ) (ratio ij)
  have δ₀ : 0 < δ := lt_min (by norm_num) (div_pos (positive ij.1 ij.2) (by linarith [p₀ ij.1 ij.2]))
  have δ₁ : δ < 1 := (min_le_left _ _).trans_lt (by norm_num)
  have takePart (i j : X) : δ * P i j ≤ (A ^ k) i j := by
    have bound : δ ≤ ratio (i, j) := (min_le_right _ _).trans (least _ (Finset.mem_univ _))
    have clear := (le_div_iff₀ (show 0 < P i j + 1 by linarith [p₀ i j])).mp bound
    rw [mul_add, mul_one] at clear
    linarith
  let B := (1 - δ)⁻¹ • (A ^ k - δ • P)
  have cpos : 0 < 1 - δ := sub_pos.mpr δ₁
  have b₀ (i j : X) : 0 ≤ B i j := mul_nonneg (inv_nonneg.mpr cpos.le) (sub_nonneg.mpr (takePart i j))
  have leftPow (n : ℕ) : P * A ^ n = P := by
    induction n with
    | zero => simp
    | succ n ih => rw [pow_succ, ← Matrix.mul_assoc, ih, left]
  have rightPow (n : ℕ) : A ^ n * P = P := by
    induction n with
    | zero => simp
    | succ n ih => rw [pow_succ', Matrix.mul_assoc, ih, right]
  have scalarPart (z : Matrix X X ℝ) : z - δ • z = (1 - δ) • z := by rw [sub_smul, one_smul]
  have bLeft : P * B = P := by
    unfold B
    rw [mul_smul_comm, mul_sub, mul_smul_comm, leftPow, proj, scalarPart, smul_smul,
      inv_mul_cancel₀ cpos.ne', one_smul]
  have bRight : B * P = P := by
    unfold B
    rw [smul_mul_assoc, sub_mul, smul_mul_assoc, rightPow, proj, scalarPart, smul_smul,
      inv_mul_cancel₀ cpos.ne', one_smul]
  have bFixed : B *ᵥ r = r := by
    have residual : r - δ • r = (1 - δ) • r := by rw [sub_smul, one_smul]
    unfold B
    rw [Matrix.smul_mulVec, Matrix.sub_mulVec, Matrix.smul_mulVec, right_fixed_by_powers A r aFixed,
      pFixed, residual, smul_smul, inv_mul_cancel₀ cpos.ne', one_smul]
  have rr : gelfandRadius (B - P) ≤ 1 :=
    radius_of_difference_le_one B P r r₀ b₀ p₀ bFixed pFixed proj
      (by rw [mul_sub, bLeft, proj, sub_self]) (by rw [sub_mul, bRight, proj, sub_self])
  have difference : (A - P) ^ k = A ^ k - P := by
    obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero k₀.ne'
    have power := perron_projection_power P (A - P) proj
      (by rw [mul_sub, left, proj, sub_self]) (by rw [sub_mul, right, proj, sub_self]) n
    rw [show P + (A - P) = A by abel] at power
    rw [power]
    abel
  have factor : A ^ k - P = (1 - δ) • (B - P) := by
    unfold B
    rw [smul_sub, smul_smul, mul_inv_cancel₀ cpos.ne', one_smul, sub_smul, one_smul]
    abel
  have below : gelfandRadius (A - P) ^ k < 1 := by
    rw [← gelfandRadius_pow_of_ne_zero _ k₀.ne', difference, factor, gelfandRadius_smul,
      Real.norm_eq_abs, abs_of_pos cpos]
    exact (mul_le_mul_of_nonneg_left rr cpos.le).trans_lt (by linarith)
  by_contra! atLeast
  exact (not_lt_of_ge (one_le_pow₀ atLeast)) below

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.primitive_perron_remainder_lt_one
#print axioms QBDMathlib.Ch04.gelfand_radius_of_positive_right_eigenvector
```

{/* LEAN-LIBRARY-DEPENDENCIES:END */}

\newpage
# References

### 15. **Awodey, S. (2010).** {#A.15}
**"Category Theory (2nd ed.)"**
    * **Link:** [https://global.oup.com/academic/product/category-theory-9780199237180](https://global.oup.com/academic/product/category-theory-9780199237180)


**Overview:**
Awodey provides a systematic and accessible introduction to category theory, focusing on the structures and relations that unify different branches of mathematics. He covers functors, natural transformations, limits, colimits, and monads, emphasizing the structural perspective over set-theoretic foundations.

**Relevance to QBD:**
Category theory is the formal language used to define the computational syntax of QBD in Chapter 1. By representing the substrate as a category where vertices are objects and edges are morphisms, we formalize the rewrite rules as functors. Awodey's text is the core reference for these category-theoretic structures, ensuring that the algebraic foundations of our model are carefully defined.

---

### 44. **Cover, T. M., & Thomas, J. A. (2006).** {#A.44}
**"Elements of Information Theory (2nd ed.)"**
- *Wiley-Interscience*
    * **Link:** [https://doi.org/10.1002/047174882X](https://doi.org/10.1002/047174882X)


**Overview:**
Cover and Thomas present the standard graduate treatise on classical information theory, covering Shannon entropy, chain rules, the log-sum inequality, Kullback-Leibler divergence, and data-processing inequalities for Markov chains.

**Relevance to QBD:**
Chapter 4 uses the Shannon entropy chain rule, the finite log-sum inequality, and Kullback-Leibler data-processing contraction under a common Markov kernel to establish information-theoretic irreversibility of full graph trajectories.

---

### 46. **Darroch, J. N., & Seneta, E. (1965).** {#A.46}
**"On quasi-stationary distributions in absorbing discrete-time finite Markov chains"**
- *Journal of Applied Probability, 2(1), 88–100*
    * **Link:** [https://doi.org/10.2307/3211876](https://doi.org/10.2307/3211876)


**Overview:**
Darroch and Seneta establish the Perron-Frobenius theory of quasi-stationary distributions for finite-state discrete-time Markov chains with absorption, characterizing the unique quasi-stationary law as the normalized left Perron eigenvector of the killed substochastic matrix and proving geometric survival and conditioned convergence.

**Relevance to QBD:**
Chapter 4 formulates its finite-kernel quasi-stationarity theorems directly in this Perron-Frobenius framework, proving uniqueness of the conditioned invariant law, exact geometric exit lifetimes, and exponential conditioned convergence for primitive killed matrices.

---

### 54. **Eilenberg, S., & Mac Lane, S. (1945).** {#A.54}
**"General theory of natural equivalences"**
- *Transactions of the American Mathematical Society, 58(2), 231–294*
    * **Link:** [https://doi.org/10.1090/S0002-9947-1945-0013131-6](https://doi.org/10.1090/S0002-9947-1945-0013131-6)


**Overview:**
Eilenberg and Mac Lane introduce the foundational axioms of categories, functors, and natural transformations, formalizing structural preservation and naturality across mathematical constructions.

**Relevance to QBD:**
Chapter 4 verifies the Eilenberg-Mac Lane category axioms for the internal causal path category and the cumulative historical inclusion category, and checks functoriality and naturality for the awareness comonad.

---

### 67. **Gillespie, D. T. (1977).** {#A.67}
**"Exact stochastic simulation of coupled chemical reactions"**
- *The Journal of Physical Chemistry*, 81(25), 2340-2361
    * **Link:** [https://pubs.acs.org/doi/10.1021/j100540a008](https://pubs.acs.org/doi/10.1021/j100540a008)


**Overview:**
Gillespie develops the Stochastic Simulation Algorithm (SSA), a precise numerical method used to simulate the time evolution of coupled chemical reactions in a well-mixed volume. By integrating the reaction probabilities stochastically, the algorithm provides exact realizations of the master equation, capturing the discrete fluctuations that are ignored by deterministic rate equations.

**Relevance to QBD:**
The Gillespie algorithm is the numerical foundation for the stochastic update simulations conducted in Chapter 4. We model the application of the rewrite rules as a set of coupled stochastic reactions where the graph vertices behave as reactants. Gillespie's method anchors the exact stochastic simulation used to validate that the graph evolves toward a stable macroscopic vacuum.

---

### 83. **Hastings, W. K. (1970).** {#A.83}
**"Monte Carlo sampling methods using Markov chains and their applications"**
- *Biometrika, 57(1), 97–109*
    * **Link:** [https://doi.org/10.1093/biomet/57.1.97](https://doi.org/10.1093/biomet/57.1.97)


**Overview:**
Hastings generalizes the symmetric Metropolis acceptance rule to arbitrary proposal distributions on Markov chains, establishing the Metropolis-Hastings acceptance criterion for sampling target distributions.

**Relevance to QBD:**
Chapter 4 uses the clipped exponential acceptance form min(1, exp(-beta * Delta F)) as the baseline thermodynamic acceptance parameterization before incorporating local stress damping and catalysis.

---

### 95. **Jaynes, E. T. (1957).** {#A.95}
**"Information Theory and Statistical Mechanics"**
- *Physical Review*, 106(4), 620-630
    * **Link:** [https://doi.org/10.1103/PhysRev.106.620](https://doi.org/10.1103/PhysRev.106.620)


**Overview:**
Jaynes formulates statistical mechanics as a form of statistical inference based on Shannon's information theory. He demonstrates that thermodynamic entropy is an informational measure of missing microscopic information, and that the Boltzmann-Gibbs canonical distribution maximizes information entropy subject to expectation constraints without requiring mechanical ergodic hypotheses.

**Relevance to QBD:**
Jaynes's Maximum Entropy Principle provides the foundational justification for the microscopic update engine in Chapter 4 and Chapter 5. In QBD, probability is fundamental while temperature is not: the microscopic boolean edge space $\{0, 1\}$ is governed by Jaynes MaxEnt subject to topological cycle constraints. The critical parameter $\beta_c = \ln 2$ is established strictly as an informational base conversion modulus ($1\,\text{bit} = \ln 2\,\text{nats}$) rather than an inverse thermodynamic temperature, eliminating fictitious vacuum heat baths.

---

### 102. **Kobakhidze, A. (2011).** {#A.102}
**"Once More on the Entropic Origin of Gravity"**
- *Physical Review D*, 84(4), 044031
    * **Link:** [https://doi.org/10.1103/PhysRevD.84.044031](https://doi.org/10.1103/PhysRevD.84.044031)


**Overview:**
Kobakhidze presents a decisive critique of entropic gravity theories, pointing out that if gravity arises from an ambient thermal bath at the Unruh temperature, quantum particles (such as ultracold neutrons in Earth's gravitational field) must experience severe thermal decoherence. He demonstrates that experiments measuring discrete gravitational bound states (e.g., Nesvizhevsky et al. 2002) decisively rule out any gravity model involving thermal environmental decoherence on observable timescales.

**Relevance to QBD:**
Kobakhidze's critique serves as an exacting stress-test for Quantum Braid Dynamics in Chapter 13 and Chapter 14. QBD demonstrates complete immunity to this critique: the vacuum is an informational quantum ground state ($\Delta U = 0$) rather than a thermal gas. Discreteness fluctuations are suppressed by the square of the Planck-to-wavepacket ratio $(\ell_0 / z_1)^2 \approx 1.39 \times 10^{-60}$, yielding a quantum coherence lifetime $\tau_{\text{QBD}} > 10^{59}\,\text{s}$ and fully preserving unitary quantum mechanics.

---

### 119. **Mac Lane, S. (1971).** {#A.119}
**"Categories for the Working Mathematician"**
- *Graduate Texts in Mathematics, Vol. 5, Springer-Verlag*
    * **Link:** [https://doi.org/10.1007/978-1-4612-9839-7](https://doi.org/10.1007/978-1-4612-9839-7)


**Overview:**
Mac Lane provides the canonical reference monograph on category theory, systematically developing categories, functors, natural transformations, adjunctions, monads, and dual comonads.

**Relevance to QBD:**
Chapter 4 relies on Mac Lane's standard formulations of path categories, thin poset categories, and comonad coherence laws (counit identities and coassociativity) for the causal, historical, and awareness constructions.

---

### 127. **Metropolis, N., Rosenbluth, A. W., Rosenbluth, M. N., Teller, A. H., & Teller, E. (1953).** {#A.127}
**"Equation of State Calculations by Fast Computing Machines"**
- *The Journal of Chemical Physics, 21(6), 1087–1092*
    * **Link:** [https://doi.org/10.1063/1.1699114](https://doi.org/10.1063/1.1699114)


**Overview:**
Metropolis and collaborators introduce Markov-chain Monte Carlo importance sampling with the canonical acceptance probability min(1, exp(-Delta E / kT)) for evaluating statistical-mechanical ensembles.

**Relevance to QBD:**
Chapter 4 uses the Metropolis acceptance form to establish the purely entropic baseline acceptance probabilities P_0 = 1 and Q_0 = 1/2 and verify exact temperature cancellation at zero internal energy change.

---

### 129. **Meyn, S., & Tweedie, R. L. (2009).** {#A.129}
**"Markov Chains and Stochastic Stability (2nd ed.)"**
- *Cambridge University Press*
    * **Link:** [https://doi.org/10.1017/CBO9780511626630](https://doi.org/10.1017/CBO9780511626630)


**Overview:**
Meyn and Tweedie develop the general stability theory of discrete-time Markov chains, including Foster-Lyapunov drift criteria, positive recurrence, ergodicity, and geometric convergence bounds.

**Relevance to QBD:**
Chapter 4 formulates exact one-tick conditional triangle drift bounds in the Foster-Lyapunov drift framework to quantify when local graph evolution exhibits negative or positive expected cycle drift.

---

### 178. **Uustalu, T., & Vene, V. (2008).** {#A.178}
**"Comonadic notions of computation"**
    * **Link:** [https://www.sciencedirect.com/science/article/pii/S1571066108003435](https://www.sciencedirect.com/science/article/pii/S1571066108003435)


**Overview:**
Uustalu and Vene formulate a comonadic approach to describe context-dependent computations in computer science. They demonstrate that while monads are effective at modeling computations that produce effects, comonads are the natural category-theoretic tool to model computations that rely on surrounding context or historical execution states.

**Relevance to QBD:**
This comonadic structure is the direct tool used to formalize the local update rules in Chapter 2. Because our rewrite rules rely on the surrounding context of neighboring vertices and edges, they are modeled comonadically. This construction provides the category-theoretic foundations required to define these context-dependent updates, ensuring algebraic consistency.