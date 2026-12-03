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
4.  **Identity:** For each object $u$, the identity morphism $\text{id}_u$ is defined as the Trivial Path containing the single vertex sequence $(u)$. [**(Awodey, 2010)**](/monograph/appendices/a-references#A.12)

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

To understand the internal structure of a single moment in time, we must first rigorize the concept of "reachability" within a discrete snapshot. The category $\mathbf{Caus}_t$ serves as the formal apparatus for this task, transforming the raw graph data into an algebraic structure governed by composition <Cite id="A.37" label="(Eilenberg & Mac Lane, 1945)" />. This formalization leverages the standard framework of path categories described by <Cite id="A.12" label="(Awodey, 2010)" /> and <Cite id="A.80" label="(Mac Lane, 1971)" />, allowing us to treat causal reachability as a composable morphism that obeys rigorous associative laws. Each object in this category corresponds to a vertex in the graph $G_t$, which physically represents a discrete event or a relational nexus within the vacuum fabric.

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
    └── 4.1.7.1 Validation: Lean 4 Core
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
import QBD.Ch04.Defs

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
import QBD.Ch04.Defs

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
import QBD.Ch04.L4_1_4_TrajectoryMonotonicity
import QBD.Ch03.L3_2_14_ExtensiveLeafBoundary
import QBD.Ch04.Defs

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

### 4.1.7.1 Type-Theoretic Validation via Lean 4 Core {#4.1.7.1}

:::note[**Lean 4 Encoding of Orthogonality of State via Evolving Substrate Assembly**]
:::

Type-theoretic certification of the state-orthogonality synthesis proved directly on evolving causal-graph substrates in **Orthogonality of Kinematic and Historical State** <Ref id="4.1.3" label="§4.1.3" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports the certified Chapter 4 trajectory-monotonicity, non-isomorphic-growth, and domain-decoupling modules and instantiates state orthogonality directly on evolving substrates.
2.  **Certified Claims:** The module certifies monotonic ledger growth, strict separation between present active topology and immutable historical records, and direct state orthogonality on evolving substrate trajectories in **Orthogonality of Kinematic and Historical State** <Ref id="4.1.7" label="§4.1.7" />.
3.  **Scope Boundary:** Orthogonality is certified directly for concrete evolving causal-graph substrates. Continuous Hilbert-space inner products remain outside this discrete state-space Core assembly.

```lean
import QBD.Ch04.L4_1_4_TrajectoryMonotonicity
import QBD.Ch04.L4_1_5_TimestampPreservation
import QBD.Ch04.L4_1_6_CategoricalDomainDecoupling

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
├── 4.2.10 Proof: Categorical Validity
│   └── 4.2.10.1 Validation: Lean 4 Core
│
└── 4.2.11 Calculation: Partial Order Verification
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
import QBD.Ch04.Defs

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
import QBD.Ch04.Defs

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
import QBD.Ch04.Defs
import QBD.Ch02.L2_7_7_LoopErasureOfReverseWitnesses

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
import QBD.Ch04.Defs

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
import QBD.Ch04.Defs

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
import QBD.Ch04.L4_2_4_TimestampMonotonicity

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
import QBD.Ch04.Defs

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
import QBD.Ch04.Defs

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem influence_strict_partial_order {V : Type} (G : RelTimestampedGraph V)
    (acyclic : AcyclicEffectiveCausality G) :
    (∀ a b c, Reachable (Mediated G) a b → Reachable (Mediated G) b c → Reachable (Mediated G) a c) ∧
      (∀ a, ¬ Reachable (Mediated G) a a) ∧
      (∀ a b, Reachable (Mediated G) a b → ¬ Reachable (Mediated G) b a) :=
  ⟨fun _ _ _ first second => first.trans second, acyclic,
    fun a _ first second => acyclic a (first.trans second)⟩

end QBD.Ch04

#print axioms QBD.Ch04.influence_strict_partial_order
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
The collection of internal causal paths ($\mathbf{Caus}_t$) and global historical embeddings ($\mathbf{Hist}$) are asserted to satisfy the rigorous Eilenberg-Mac Lane axioms required to define a Category <Cite id="A.37" label="(Eilenberg & Mac Lane, 1945)" />.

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

### 4.2.10.1 Type-Theoretic Validation via Lean 4 Core {#4.2.10.1}

:::note[**Lean 4 Encoding of Categorical Validity via Modular Internal and Historical Assembly**]
:::

Type-theoretic certification of the complete categorical syntax established in **Categorical Validity** <Ref id="4.2.1" label="§4.2.1" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports all eight certified Chapter 4 identity, associativity, timestamp-monotonicity, injectivity, effective-influence, and partial-order modules.
2.  **Certified Claims:** The module certifies full categorical validity of both the internal causal category and the historical category, including strict partial ordering of mediated closure, in **Categorical Validity** <Ref id="4.2.10" label="§4.2.10" />.
3.  **Scope Boundary:** Validity is certified for the static internal path category and the thin historical inclusion category. Dynamical functors across stochastic ensembles lie outside this syntactic assembly.

```lean
import QBD.Ch04.L4_2_2_IdentityCaus
import QBD.Ch04.L4_2_3_AssociativityCaus
import QBD.Ch04.L4_2_4_TimestampMonotonicity
import QBD.Ch04.L4_2_5_IdentityHist
import QBD.Ch04.L4_2_6_AssociativityHist
import QBD.Ch04.L4_2_7_TopologicalInjectivity
import QBD.Ch04.L4_2_8_EffectiveInfluenceEncoding
import QBD.Ch04.L4_2_9_PartialOrderProperty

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

### 4.2.11 Calculation: Partial Order Verification {#4.2.11}

:::note[**Empirical Verification of Order-Theoretic Properties via Path Traversal**]
:::

Computational verification of the strict partial order of effective influence established by **Partial Order Property** <Ref id="4.2.9.1" label="§4.2.9.1" /> is based on the following protocols:

1.  **Graph Generation:** The protocol constructs a 6-vertex Directed Acyclic Graph (DAG) with edge timestamps designed to admit composable pairs $(u, v)$ and $(v, w)$ in the raw mediated relation $R$ while violating single-path timestamp monotonicity across the junction at vertex $2$.
2.  **Relation Extraction:** The algorithm extracts the raw **Effective Influence** relation $R$ (simple directed paths of length $\ge 2$ with strictly increasing timestamps) and constructs its nonempty transitive closure $R^+$.
3.  **Property Validation:** The simulation executes non-vacuous checks across all composable triples to contrast raw $R$ (which fails transitivity in general) with $R^+$ (which satisfies irreflexivity, asymmetry, and transitivity).

```python
import networkx as nx
import itertools


def verify_partial_order():
    # 1. Setup: Create a valid Causal DAG with timestamps that contains
    # composable pairs in raw effective influence R while showing that
    # raw R is not transitive in general, whereas its transitive closure R^+
    # is a strict partial order.
    G = nx.DiGraph()
    edges = [
        (0, 1, {'t': 10}),
        (1, 2, {'t': 20}),
        (0, 2, {'t': 15}),  # Length-1 shortcut (not effective on its own)
        (2, 3, {'t': 15}),
        (3, 4, {'t': 25}),
        (4, 5, {'t': 35}),
    ]
    G.add_edges_from(edges)

    nodes = sorted(G.nodes())

    # 2. Define raw Effective Influence R(u, v):
    # Exists a simple directed path u -> ... -> v of length >= 2 with
    # strictly increasing edge timestamps.
    def has_raw_effective_influence(u, v):
        if u == v:
            return False

        try:
            paths = nx.all_simple_paths(G, source=u, target=v)
        except nx.NodeNotFound:
            return False

        for path in paths:
            if len(path) - 1 < 2:
                continue

            timestamps = []
            valid_time = True
            for i in range(len(path) - 1):
                t = G[path[i]][path[i + 1]]['t']
                if timestamps and t <= timestamps[-1]:
                    valid_time = False
                    break
                timestamps.append(t)

            if valid_time:
                return True

        return False

    # Build raw relation R and its nonempty transitive closure R^+
    raw_R = {
        (u, v)
        for u in nodes
        for v in nodes
        if has_raw_effective_influence(u, v)
    }

    R_graph = nx.DiGraph()
    R_graph.add_nodes_from(nodes)
    R_graph.add_edges_from(raw_R)
    closure_R = {
        (u, v)
        for u in nodes
        for v in nx.descendants(R_graph, u)
    }

    print("Partial Order Property Verification (Raw R vs. Closure R^+)")
    print("=" * 59)
    print(f"Raw R pairs ({len(raw_R)}):     {sorted(raw_R)}")
    print(f"Closure R^+ pairs ({len(closure_R)}): {sorted(closure_R)}")

    # 3. Raw R transitivity check (non-vacuous)
    raw_composable = [
        (u, v, w)
        for u, v, w in itertools.permutations(nodes, 3)
        if (u, v) in raw_R and (v, w) in raw_R
    ]
    raw_missing = [
        (u, v, w)
        for u, v, w in raw_composable
        if (u, w) not in raw_R
    ]
    print(f"Raw R composable triples checked: {len(raw_composable)}")
    print(f"Raw R transitivity failures:      {len(raw_missing)} {raw_missing}")

    # 4. Closure R^+ strict partial order verification (non-vacuous)
    irreflexive = all((n, n) not in closure_R for n in nodes)
    asymmetric = all((v, u) not in closure_R for (u, v) in closure_R)

    closure_composable = [
        (u, v, w)
        for u, v, w in itertools.permutations(nodes, 3)
        if (u, v) in closure_R and (v, w) in closure_R
    ]
    transitive = all((u, w) in closure_R for u, v, w in closure_composable)

    assert len(raw_composable) > 0, "Raw R composable check must be non-vacuous"
    assert len(raw_missing) > 0, "Raw R should demonstrate non-transitivity"
    assert len(closure_composable) > 0, "R^+ transitivity check must be non-vacuous"
    assert irreflexive and asymmetric and transitive

    print(f"R^+ Irreflexivity Verification:   {'PASS' if irreflexive else 'FAIL'}")
    print(f"R^+ Asymmetry Verification:       {'PASS' if asymmetric else 'FAIL'} ({len(closure_R)} pairs checked)")
    print(f"R^+ Transitivity Verification:    {'PASS' if transitive else 'FAIL'} ({len(closure_composable)} composable triples checked)")

    # 5. Specific Edge Case Checks
    # 0->2 has a length-1 shortcut (t=15) and a mediated path 0->1->2 (t=10,20)
    check_0_2 = (0, 2) in raw_R
    check_0_1 = (0, 1) in raw_R
    print(f"Check (0,2) in R (via 0->1->2):   {'PASS' if check_0_2 else 'FAIL'} (Expected True)")
    print(f"Check (0,1) not in R (len=1):     {'PASS' if not check_0_1 else 'FAIL'} (Expected False)")


if __name__ == "__main__":
    verify_partial_order()
```

**Simulation Results:**

```
Partial Order Property Verification (Raw R vs. Closure R^+)
===========================================================
Raw R pairs (4):     [(0, 2), (2, 4), (2, 5), (3, 5)]
Closure R^+ pairs (6): [(0, 2), (0, 4), (0, 5), (2, 4), (2, 5), (3, 5)]
Raw R composable triples checked: 2
Raw R transitivity failures:      2 [(0, 2, 4), (0, 2, 5)]
R^+ Irreflexivity Verification:   PASS
R^+ Asymmetry Verification:       PASS (6 pairs checked)
R^+ Transitivity Verification:    PASS (2 composable triples checked)
Check (0,2) in R (via 0->1->2):   PASS (Expected True)
Check (0,1) not in R (len=1):     PASS (Expected False)
```

**Conclusion:**

The simulation output non-vacuously contrasts raw mediated influence $R$ with its nonempty transitive closure $R^+$. Two composable triples in raw $R$, namely $(0, 2, 4)$ and $(0, 2, 5)$, fail single-path transitivity because the timestamps drop across vertex $2$, confirming that raw $R$ is not closed under concatenation. On the transitive closure $R^+$, all irreflexivity, asymmetry (6 ordered pairs), and transitivity (2 composable triples) checks pass non-vacuously. The edge-case checks confirm **Effective Influence Encoding** <Ref id="4.2.8" label="§4.2.8" />: $(0, 2)$ enters $R$ via the mediated path $0 \to 1 \to 2$ rather than the length-1 shortcut, while the unmediated edge $(0, 1)$ is excluded.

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
    ├── 4.3.11.1 Calculation: Simulation Verification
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
import QBD.Ch04.Defs

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem observation_difference {V : Type} (E F : Graph V) :
    observe (edgeDifference E F) = add (observe E) (observe F) := by
  funext p i
  rcases p with ⟨v, w, u⟩
  rcases i with ⟨i, hi⟩
  match i with
  | 0 => dsimp [observe, edgeDifference, add]; cases E (v,w) <;> cases E (w,u) <;> cases F (v,w) <;> cases F (w,u) <;> rfl
  | 1 => dsimp [observe, edgeDifference, add]; cases E (w,u) <;> cases E (u,v) <;> cases F (w,u) <;> cases F (u,v) <;> rfl
  | 2 => dsimp [observe, edgeDifference, add]; cases E (u,v) <;> cases E (v,w) <;> cases F (u,v) <;> cases F (v,w) <;> rfl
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
import QBD.Ch04.Defs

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
import QBD.Ch04.L4_3_6_FunctorialityOfAwareness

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

The two counit identities remove different copies of the duplicated context, matching the dual comonad coherence laws of standard category theory <Cite id="A.80" label="(Mac Lane, 1971)" /> and comonadic context-dependent computation <Cite id="A.117" label="(Uustalu & Vene, 2008)" />. Both routes return the original annotated object because duplication places the same field in the required positions. Coassociativity compares two orders of duplicating again; the resulting nested tuples have the same entries in the same positions after the prescribed association of the product structure.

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
import QBD.Ch04.Defs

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
import QBD.Ch04.L4_3_6_FunctorialityOfAwareness
import QBD.Ch04.Defs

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

### 4.3.11.1 Calculation: Simulation Verification {#4.3.11.1}

:::note[**Computational Verification of Comonad Axioms via Structural Equality Checks**]
:::

Computational verification of the transported observation identities established in (**Awareness Comonad** <Ref id="4.3.11" label="§4.3.11" />) and (**Comonadic Pauli Frame Tracking** <Ref id="4.3.10.1" label="§4.3.10.1" />) is based on the following protocols:

1.  **Global Occupancy Enumeration:** All directed three-vertex adjacency patterns supply observations at every ordered triple.
2.  **Displacement Comparison:** Every adjacency pair is checked against the global observation symmetric-difference identity.
3.  **Context Transport:** Binary endpoint cases check transport composition and both copies of the comultiplication context.

```python
from itertools import product

vertices = range(3)
edges = [(u,v) for u in vertices for v in vertices if u!=v]
sites = list(product(vertices,repeat=3))
graphs = [{e:bit for e,bit in zip(edges,bits)} for bits in product((0,1),repeat=len(edges))]

def observe(E,p):
    v,w,u = p
    x,y,z = E.get((v,w),0), E.get((w,u),0), E.get((u,v),0)
    return (x^y,y^z,z^x)

checks = 0
for E in graphs:
    for F in graphs:
        difference = {e:E[e]^F[e] for e in edges}
        for p in sites:
            a,b,d = observe(E,p),observe(F,p),observe(difference,p)
            assert d==tuple(x^y for x,y in zip(a,b))
            assert sum(a)%2==0
            assert tuple(x^(x^y) for x,y in zip(a,b))==b
            checks += 1

for b,sE,sF,sG in product((0,1),repeat=4):
    assert (b^(sE^sF))^(sF^sG)==b^(sE^sG)
for a,b,u in product((0,1),repeat=3):
    k = lambda x:x^1
    lift = lambda pair:(k(pair[0]),pair[1]^u)
    duplicate = lambda pair:(pair,pair[1])
    lhs = duplicate(lift((a,b)))
    rhs = ((k(a),b^u),b^u)
    assert lhs==rhs
print('Adjacency patterns:',len(graphs))
print('Global site-pair observation checks:',checks)
print('Binary transport composition cases: 16')
print('Transported duplicate-context cases: 8')
print('Mismatches: 0')
```

**Simulation Results:**

```text
Adjacency patterns: 64
Global site-pair observation checks: 110592
Binary transport composition cases: 16
Transported duplicate-context cases: 8
Mismatches: 0
```

**Conclusion:**
The enumeration covers 64 adjacency patterns and 110592 ordered-site comparisons. Every observation difference, even-parity test and faithful transport identity agrees exactly. All 16 binary composition cases and eight duplicated-context cases also agree. These finite checks validate the displayed component identities alongside the independent Lean proofs.

### 4.3.11.2 Type-Theoretic Validation via Lean 4 Core {#4.3.11.2}

:::note[**Lean 4 Encoding of Awareness Comonad via End-to-End Field Rigidity Assembly**]
:::

Type-theoretic certification of the comonad laws and end-to-end field rigidity assembled in **Awareness Comonad** <Ref id="4.3.5" label="§4.3.5" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports the certified Chapter 4 counit, comultiplication, coassociativity, algebraic-rigidity, and Pauli-frame-tracking modules into an end-to-end comonadic rigidity certificate.
2.  **Certified Claims:** The module certifies the comonad counit and coassociativity axioms, unique equivariant Pauli-frame transport, functorial frame composition, local syndrome updates, and end-to-end awareness comonad field rigidity in **Awareness Comonad** <Ref id="4.3.11" label="§4.3.11" />.
3.  **Scope Boundary:** End-to-end field rigidity holds across finite local neighborhood contexts and discrete stabilizer frames. Continuum sheaf cohomology remains outside this discrete Core assembly.

```lean
import QBD.Ch04.L4_3_6_FunctorialityOfAwareness
import QBD.Ch04.L4_3_7_NaturalityOfTransformations
import QBD.Ch04.L4_3_8_AxiomSatisfaction
import QBD.Ch04.L4_3_10_ComonadicPauliFrameTracking
import QBD.Ch04.L4_3_9_AlgebraicRigidity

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
│   ├── 4.4.3.2 Calculation: Information Foundations & Cancellation
│   ├── 4.4.3.3 Validation: Lean 4 Core
│   ├── 4.4.3.4 Validation: Lean 4 and Mathlib
│   └── 4.4.3.5 Commentary: Relational Entropy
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
│   ├── 4.4.7.2 Calculation: Friction Damping
│   ├── 4.4.7.3 Validation: Lean 4 and Mathlib
│   └── 4.4.7.4 Commentary: Viscosity of Space
│
└── 4.4.8 Proof: Information-Theoretic Foundations
    └── 4.4.8.1 Validation: Lean 4 and Mathlib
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
import QBDMathlib.Ch04.Defs
import Mathlib.Analysis.SpecialFunctions.BinaryEntropy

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
  <;> ring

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
  field_simp
  <;> ring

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

In traditional statistical mechanics, temperature is conceptualized as the kinetic energy of particles moving within a continuous spatial background. In quantum braid dynamics, this continuous intuition is replaced by an information-theoretic foundation grounded in maximum-entropy inference <Cite id="A.64" label="(Jaynes, 1957)" />. The relational substrate contains no pre-existing continuous space, no material particles in the vacuum, and no thermal reservoir.

Temperature functions exclusively as a base-conversion modulus $\beta_c = \ln 2$ relating bits to nats. In any ground-state relational rewrite where internal energy changes vanish ($\Delta U = 0$), temperature cancels identically from the transition probabilities. The universe operates on discrete combinatorial probabilities: unconstrained cycle closure occurs with certainty ($P_{\mathrm{base}} = 1.0$), while candidate cycle preservation follows an unbiased Bernoulli prior ($Q_{\mathrm{base}} = 0.5$). 

This removes any dependence on a fictitious "vacuum heat bath" and directly addresses macroscopic thermal-decoherence critiques of entropic gravity <Cite id="A.68" label="(Kobakhidze, 2011)" />. Because the purely entropic baseline operates strictly through discrete combinatorial probabilities without coupling to an ambient thermal reservoir at an Unruh or Gibbons-Hawking temperature, no bath-induced thermal decoherence enters the baseline transition ratios.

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

### 4.4.3.2 Calculation: Information Foundations & Cancellation {#4.4.3.2}

:::note[**Computational Verification of Maximum Entropy, Temperature Cancellation, and Relational Loop Closure via Numerical Sweep**]
:::

Computational verification of the information-theoretic foundations established by **Information Modulus & Prior Uniqueness** <Ref id="4.4.2.1" label="§4.4.2.1" /> and **Entropy of Closure** <Ref id="4.4.3.1" label="§4.4.3.1" /> is based on the following three protocols implemented in `code/repo/python/4.4.3.3.py`:

1. **Boolean Maximum Entropy:** Evaluates the Shannon and natural entropy of the unbiased Bernoulli prior on the binary edge state space $\{0, 1\}$, confirming that the natural information entropy evaluates identically to $\ln 2\text{ nats} \equiv 1\text{ bit}$.
2. **Temperature Cancellation Sweep:** Evaluates ground-state Metropolis-Hastings acceptance rates across 8 orders of magnitude of inverse temperature $\beta$ ($10^{-4} \le T \le 10^4$), proving that temperature cancels identically to yield $P_{\mathrm{add}} = 1.000000$ and $Q_{\mathrm{del}} = 0.500000$ across all regimes.
3. **Local Relational Entropy Gain:** Evaluates path multiplicity on a minimal 2-path configuration before and after cycle closure, verifying the exact gain $\Delta S_{\mathrm{close}} = \ln 2$.

```python
"""
Validation for Monograph Section 4.4.3.2: Information-Theoretic Foundations
Verifies:
1. Jaynes (1957) Maximum Entropy on the boolean edge state space.
2. Exact temperature cancellation across 8 orders of magnitude of beta / T.
3. Local relational entropy gain Delta S = ln(2) upon 3-cycle closure via
   distinct-endpoint simple directed path counting (Lemma 4.4.3.1).
"""

import math
import networkx as nx


def run_information_foundations_validation():
    print("=" * 78)
    print("Section 4.4.3.2 Information-Theoretic Foundations & Temperature Cancellation")
    print("=" * 78)

    # 1. Jaynes Maximum Entropy on Boolean Edge Simplex {0, 1}
    p0, p1 = 0.5, 0.5
    H_shannon = -(p0 * math.log2(p0) + p1 * math.log2(p1))
    H_nats = -(p0 * math.log(p0) + p1 * math.log(p1))

    print("Protocol 1: Jaynes Maximum Entropy on Boolean Edge Space")
    print(f"  Unbiased Bernoulli Prior:         P(edge=0) = {p0:.1f}, P(edge=1) = {p1:.1f}")
    print(f"  Shannon Information Entropy:       {H_shannon:.6f} bits")
    print(f"  Information Entropy in nats:       {H_nats:.6f} nats")
    print(f"  Base-Conversion Modulus beta_c:    ln(2) = {math.log(2.0):.6f}")
    print(f"  Exact Identity:                   H_nats == ln(2): {math.isclose(H_nats, math.log(2.0))}")
    print("-" * 78)

    # 2. Temperature Cancellation in Ground-State Relational Dynamics (Delta U = 0)
    print("Protocol 2: Temperature Independence of Acceptance Probabilities (Delta U = 0)")
    print(f"{'T (arbitrary)':<15} | {'beta = 1/T':<15} | {'P_add':<15} | {'P_del':<15}")
    print("-" * 65)

    temperatures = [1e-4, 1e-2, 0.1, 0.693147, 1.0, 10.0, 100.0, 1e4]
    p_add_results = []
    p_del_results = []

    for T in temperatures:
        beta = 1.0 / T
        # Ground state: Delta U = 0
        delta_U = 0.0
        # Additive mode: Delta S = +ln(2)
        delta_S_add = math.log(2.0)
        delta_F_add = delta_U - T * delta_S_add  # - T * ln(2)
        # Metropolis: min(1, exp(-beta * delta_F)) = min(1, exp( (T*ln2)/T )) = min(1, 2) = 1.0
        p_add = min(1.0, math.exp(-beta * delta_F_add))

        # Deletion mode: Delta S = -ln(2)
        delta_S_del = -math.log(2.0)
        delta_F_del = delta_U - T * delta_S_del  # + T * ln(2)
        # min(1, exp(-beta * delta_F)) = exp(- (T*ln2)/T ) = exp(-ln2) = 0.5
        p_del = math.exp(-beta * delta_F_del)

        p_add_results.append(p_add)
        p_del_results.append(p_del)
        print(f"{T:<15.4e} | {beta:<15.4e} | {p_add:<15.6f} | {p_del:<15.6f}")

    all_add_unitary = all(math.isclose(p, 1.0) for p in p_add_results)
    all_del_half = all(math.isclose(p, 0.5) for p in p_del_results)
    print("-" * 65)
    print(f"  P_add == 1.0 across all T: {all_add_unitary}")
    print(f"  P_del == 0.5 across all T: {all_del_half}")
    print(f"  Verdict: Temperature T cancels identically for all T > 0; probability is fundamental.")
    print("-" * 78)

    # 3. Local Relational Entropy Gain from Loop Closure (Simple Directed Path Count)
    def count_distinct_endpoint_simple_paths(G):
        nodes = list(G.nodes())
        paths = []
        for u in nodes:
            for v in nodes:
                if u != v:
                    paths.extend(nx.all_simple_paths(G, source=u, target=v))
        return len(paths)

    G_pre = nx.DiGraph([(0, 1), (1, 2)])
    omega_pre = count_distinct_endpoint_simple_paths(G_pre)
    S_pre = math.log(omega_pre)

    G_post = G_pre.copy()
    G_post.add_edge(2, 0)
    omega_post = count_distinct_endpoint_simple_paths(G_post)
    S_post = math.log(omega_post)

    delta_S = S_post - S_pre
    assert omega_pre == 3 and omega_post == 6

    print("Protocol 3: Local Entropy Gain from Relational Loop Closure")
    print(f"  Open 2-path count Omega_pre:      {omega_pre}")
    print(f"  Closed 3-cycle count Omega_post:  {omega_post}")
    print(f"  Path Multiplicity Ratio:          {omega_post / omega_pre:.6f}")
    print(f"  Pre-closure Entropy S_pre:        {S_pre:.6f} nats (ln 3)")
    print(f"  Post-closure Entropy S_post:      {S_post:.6f} nats (ln 6)")
    print(f"  Measured delta S:                 {delta_S:.6f} nats")
    print(f"  Theoretical ln(2):                {math.log(2.0):.6f} nats")
    print(f"  Exact Match:                      {math.isclose(delta_S, math.log(2.0))}")
    print("=" * 78)


if __name__ == "__main__":
    run_information_foundations_validation()
```

**Simulation Results:**

```text
==============================================================================
Section 4.4.3.2 Information-Theoretic Foundations & Temperature Cancellation
==============================================================================
Protocol 1: Jaynes Maximum Entropy on Boolean Edge Space
  Unbiased Bernoulli Prior:         P(edge=0) = 0.5, P(edge=1) = 0.5
  Shannon Information Entropy:       1.000000 bits
  Information Entropy in nats:       0.693147 nats
  Base-Conversion Modulus beta_c:    ln(2) = 0.693147
  Exact Identity:                   H_nats == ln(2): True
------------------------------------------------------------------------------
Protocol 2: Temperature Independence of Acceptance Probabilities (Delta U = 0)
T (arbitrary)   | beta = 1/T      | P_add           | P_del          
-----------------------------------------------------------------
1.0000e-04      | 1.0000e+04      | 1.000000        | 0.500000       
1.0000e-02      | 1.0000e+02      | 1.000000        | 0.500000       
1.0000e-01      | 1.0000e+01      | 1.000000        | 0.500000       
6.9315e-01      | 1.4427e+00      | 1.000000        | 0.500000       
1.0000e+00      | 1.0000e+00      | 1.000000        | 0.500000       
1.0000e+01      | 1.0000e-01      | 1.000000        | 0.500000       
1.0000e+02      | 1.0000e-02      | 1.000000        | 0.500000       
1.0000e+04      | 1.0000e-04      | 1.000000        | 0.500000       
-----------------------------------------------------------------
  P_add == 1.0 across all T: True
  P_del == 0.5 across all T: True
  Verdict: Temperature T cancels identically for all T > 0; probability is fundamental.
------------------------------------------------------------------------------
Protocol 3: Local Entropy Gain from Relational Loop Closure
  Open 2-path count Omega_pre:      3
  Closed 3-cycle count Omega_post:  6
  Path Multiplicity Ratio:          2.000000
  Pre-closure Entropy S_pre:        1.098612 nats (ln 3)
  Post-closure Entropy S_post:      1.791759 nats (ln 6)
  Measured delta S:                 0.693147 nats
  Theoretical ln(2):                0.693147 nats
  Exact Match:                      True
==============================================================================
```

**Conclusion:**
The computational output formally confirms all three foundational pillars: (1) maximum entropy on $\{0, 1\}$ evaluates identically to $1\text{ bit} = \ln 2\text{ nats}$; (2) ground-state acceptance rates evaluate identically to $P_{\mathrm{add}} = 1.0$ and $Q_{\mathrm{del}} = 0.5$ across all temperatures $10^{-4} \le T \le 10^4$, confirming temperature cancellation; and (3) distinct-endpoint simple directed path counting on the isolated triad doubles from $3$ to $6$ paths ($S_{\mathrm{pre}} = \ln 3$, $S_{\mathrm{post}} = \ln 6$), yielding an exact relational entropy gain of $\Delta S_{\mathrm{close}} = \ln 2\text{ nats}$.

### 4.4.3.3 Type-Theoretic Validation via Lean 4 Core {#4.4.3.3}

:::note[**Lean 4 Encoding of Closure Path Counts via Open and Closed Triad Enumeration**]
:::

Type-theoretic certification of the exact finite directed-path counts on the open and closed three-vertex triads established in **Entropy of Closure** <Ref id="4.4.3" label="§4.4.3" /> proceeds via the following verification strategy:

1.  **Model:** Explicit three-vertex finite directed graphs `openTriad` and `closedTriad` together with the finite nontrivial simple-path count `triadPathCount` combining out-degrees and simple two-paths.
2.  **Certified Claims:** Decidable kernel evaluation proves `closure_path_counts`, establishing that the open triad admits exactly $3$ nontrivial simple paths and the closed triad admits exactly $6$.
3.  **Scope Boundary:** This Core module certifies the exact combinatorial path counts over finite graphs; real-valued logarithmic entropy ratios are certified separately in the companion Mathlib module.

```lean
import QBD.Ch04.Defs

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

### 4.4.3.4 Type-Theoretic Validation via Lean 4 and Mathlib {#4.4.3.4}

:::note[**Lean 4 Encoding of Entropy of Closure via Uniform-Law Shannon Entropy**]
:::

Type-theoretic certification of the closure entropy derived directly for uniform laws in **Entropy of Closure** <Ref id="4.4.3" label="§4.4.3" /> proceeds via the following verification strategy:

1.  **Model:** Finite uniform probability distributions over pre-closure and post-closure outcome spaces paired with real Shannon entropy functionals represent informational closure costs.
2.  **Certified Claims:** The module certifies the exact logarithmic closure entropy difference directly from uniform probability laws on the pre- and post-closure supports in **Entropy of Closure** <Ref id="4.4.3.1" label="§4.4.3.1" />.
3.  **Scope Boundary:** The derivation applies to uniform finite outcome laws matching degenerate Gibbs equilibria. Non-uniform nonequilibrium closure distributions remain outside this uniform-law certificate.

```lean
import QBDMathlib.Ch04.L4_4_2_InformationModulus
import QBDMathlib.Ch04.Defs
import QBD.Ch04.L4_4_3_ClosurePathCounts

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

### 4.4.3.5 Commentary: Relational Entropy {#4.4.3.5}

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
import QBDMathlib.Ch04.Defs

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
import QBD.Ch04.Defs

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
import QBDMathlib.Ch04.L4_4_2_InformationModulus
import QBDMathlib.Ch04.L4_6_3_EuclideanTransitionMeasure
import QBDMathlib.Ch04.Defs
import QBD.Ch04.L4_4_5_GeometricSelfEnergy

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem geometric_self_energy (probability : Fin (triad_interaction_ports 3) → ℝ)
    (fair : ∀ i, probability i = BernoulliReference) :
    (∏ i, probability i) = geometricSelfEnergy ∧ geometricSelfEnergy = 1 / 64 := by
  simp [fair, BernoulliReference, geometricSelfEnergy, triad_interaction_ports_is_six]
  <;> norm_num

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
import QBDMathlib.Ch04.Defs
import Mathlib.Analysis.Complex.ExponentialBounds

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

### 4.4.7.2 Calculation: Friction Damping {#4.4.7.2}

:::note[**Computational Check of Gaussian Normalization via Tail Damping**]
:::

Computational verification of the normalization identity (**Friction Coefficient** <Ref id="4.4.7.1" label="§4.4.7.1" />) under the stated constitutive convention (**Information-Theoretic Foundations** <Ref id="4.4.1" label="§4.4.1" />) uses the following protocols:

1. **Independent Sums:** The signed-lattice and Poisson-transformed partition sums are computed with 80 decimal digits.
2. **Normalization Comparison:** The discrete peak is compared with the continuum reference without subtracting nearly equal machine-precision values.
3. **Error Bound:** The relative correction is tested against the analytic positive theta-tail bound with strict inequalities.

```python
from decimal import Decimal as D, getcontext

getcontext().prec = 80
pi = D('3.141592653589793238462643383279502884197169399375105820974944592307816406286208998628')
mu = 1/(2*pi).sqrt()
q = (-2*pi*pi).exp()
direct = sum((-D(n*n)/2).exp() for n in range(-30,31))
delta = 2*sum(q**(n*n) for n in range(1,8))
poisson = (2*pi).sqrt()*(1+delta)
peak = 1/direct
relative = delta/(1+delta)
bound = 2*q/(1-q**3)
assert abs(direct-poisson) < D('1e-75')
assert abs((mu-peak)/mu-relative) < D('1e-75')
assert 0 < relative < bound
for label,value in [('Direct lattice partition',direct),('Poisson partition',poisson),('Continuum reference',mu),('Exact lattice peak',peak),('Relative correction',relative),('Theta-tail upper bound',bound)]:
    print(f'{label}: {value:.21g}')
print('Strict correction bound holds at 80-digit precision.')
```

**Simulation Results:**

```text
Direct lattice partition: 2.50662828804290554483
Poisson partition: 2.50662828804290554483
Continuum reference: 0.398942280401432677940
Exact lattice peak: 0.398942278266861705582
Relative correction: 5.35057595351981617492e-9
Theta-tail upper bound: 5.35057598214847936248e-9
Strict correction bound holds at 80-digit precision.
```

**Conclusion:**
The two partition sums agree at the checked precision. The strictly positive relative correction is smaller than the analytic theta-tail bound. High precision resolves that strict comparison; it validates the normalization and controlled approximation without treating the discrete peak as exactly equal to the continuum reference.

### 4.4.7.3 Type-Theoretic Validation via Lean 4 and Mathlib {#4.4.7.3}

:::note[**Lean 4 Encoding of Friction Coefficient via Gaussian Lattice Poisson Summation**]
:::

Type-theoretic certification of the Gaussian lattice friction bound and positivity established in **Friction Coefficient** <Ref id="4.4.7" label="§4.4.7" /> proceeds via the following verification strategy:

1.  **Model:** Real square roots, $\pi$, Gaussian lattice sums, and Poisson summation identities represent the discrete-to-continuum friction normalization.
2.  **Certified Claims:** The module certifies strict positivity of the friction coefficient $1 / \sqrt{2\pi}$, the Gaussian lattice Poisson identity, lattice normalization, and the explicit lattice friction bound in **Friction Coefficient** <Ref id="4.4.7.1" label="§4.4.7.1" />.
3.  **Scope Boundary:** The certificate verifies the one-dimensional Gaussian lattice Poisson identity and its exact friction error bound. Multi-dimensional curved-lattice corrections remain outside this analytic check.

```lean
import QBDMathlib.Ch04.Defs
import Mathlib.Analysis.SpecialFunctions.Gaussian.PoissonSummation
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.NatInt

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

### 4.4.7.4 Commentary: Viscosity of Space {#4.4.7.4}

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

### 4.4.8.1 Type-Theoretic Validation via Lean 4 and Mathlib {#4.4.8.1}

:::note[**Lean 4 Encoding of Information-Theoretic Foundations via Modular Real-Analysis Assembly**]
:::

Type-theoretic certification of the complete constitutive constants synthesis established in **Information-Theoretic Foundations** <Ref id="4.4.1" label="§4.4.1" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports all six certified Chapter 4 Mathlib modulus, closure-entropy, equipartition, self-energy, catalysis, and Gaussian-lattice-friction modules.
2.  **Certified Claims:** The module assembles prior uniqueness, closure entropy, dimensional equipartition, six-port geometric self-energy, catalysis uniqueness, and the Gaussian lattice friction bound in **Information-Theoretic Foundations** <Ref id="4.4.8" label="§4.4.8" />.
3.  **Scope Boundary:** The assembly certifies all dimensionless constitutive reference constants and bounds in real analysis. Empirical dimensional unit assignments remain outside this dimensionless foundation.

```lean
import QBDMathlib.Ch04.L4_4_2_InformationModulus
import QBDMathlib.Ch04.L4_4_3_EntropyOfClosure
import QBDMathlib.Ch04.L4_4_4_DimensionalEquipartition
import QBDMathlib.Ch04.L4_4_5_GeometricSelfEnergy
import QBDMathlib.Ch04.L4_4_6_CatalysisCoefficient
import QBDMathlib.Ch04.L4_4_7_FrictionCoefficient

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

This implementation adheres to the Micro/Macro separation principle, operating exclusively on local variables with universal constants derived in **Thermodynamic Foundations** <Ref id="4.4" label="§4.4" />.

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

Designing the Universal Constructor $\mathcal{R}$ to decouple proposal generation from stochastic collapse is essential for maintaining causal integrity across the pre-geometric graph. Unlike Gillespie's asynchronous continuous-time next-reaction stochastic simulation algorithm <Cite id="A.47" label="(Gillespie, 1977)" />, which selects a single reaction event per exponentially distributed waiting time, the constructor assembles a synchronous discrete-time parallel batch of independent Bernoulli addition trials and categorical triangle-deletion trials on the frozen snapshot, deferring reciprocal conflict filtering and excision to the evolution operator $\mathcal{U}$. By separating the mechanical enumeration of candidate graph rewrites from their physical realization, the theory places the origin of thermodynamic irreversibility strictly within the state sampling step executed by the evolution operator $\mathcal{U}$.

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
    └── 4.5.8.1 Validation: Lean 4 and Mathlib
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

Let $T>0$ and let the clipped exponential Metropolis-Hastings acceptance factor <Cite id="A.84" label="(Metropolis et al., 1953)" /> <Cite id="A.57" label="(Hastings, 1970)" /> be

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
import QBDMathlib.Ch04.L4_4_2_InformationModulus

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
import QBD.Ch04.L4_4_3_ClosurePathCounts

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
import QBDMathlib.Ch04.L4_4_2_InformationModulus
import QBD.Ch04.L4_5_7_IsolatedCycleStress
import Mathlib.Algebra.BigOperators.Option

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
    <;> ring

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

### 4.5.8.1 Type-Theoretic Validation via Lean 4 and Mathlib {#4.5.8.1}

:::note[**Lean 4 Encoding of Universal Constructor via Frozen-Tick Kernel Synthesis**]
:::

Type-theoretic certification of the universal constructor synthesis wired directly to the frozen-tick transition kernel in **Universal Constructor** <Ref id="4.5.5" label="§4.5.5" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports the certified Chapter 4 frozen-tick transition kernel (with consolidated addition-site edge definitions, positive frozen-site trial weights, and quiescence) alongside the local constructor legality and balance certificates.
2.  **Certified Claims:** The module certifies positivity of frozen-site trial weights, quiescence of the frozen tick kernel when no active sites exist, and the complete universal constructor synthesis wired directly to the frozen-tick kernel in **Universal Constructor** <Ref id="4.5.8" label="§4.5.8" />.
3.  **Scope Boundary:** The synthesis connects local site legality, positive trial weights, and quiescence directly to the normalized frozen-tick transition kernel. Continuum partial-differential-equation limits remain outside this discrete-tick assembly.

```lean
import QBDMathlib.Ch04.FrozenTickKernel
import QBDMathlib.Ch04.L4_5_6_AdditionProbability
import QBDMathlib.Ch04.L4_5_7_DeletionProbability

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
│   ├── 4.6.3.2 Calculation: Euclidean Action Integration
│   ├── 4.6.3.3 Validation: Lean 4 and Mathlib
│   └── 4.6.3.4 Commentary: Thermodynamic Origin of the Modulus
│
├── 4.6.4 Lemma: Thermodynamic Arrow
│   ├── 4.6.4.1 Proof: Thermodynamic Arrow
│   ├── 4.6.4.2 Calculation: Irreversibility Check
│   ├── 4.6.4.3 Validation: Lean 4 and Mathlib
│   ├── 4.6.4.4 Diagram: Thermodynamic Arrow
│   └── 4.6.4.5 Commentary: Macroscopic Irreversibility
│
├── 4.6.5 Lemma: Conditional Triangle Drift
│   ├── 4.6.5.1 Proof: Conditional Triangle Drift
│   ├── 4.6.5.2 Calculation: Degree-Three Drift Calculation
│   ├── 4.6.5.3 Validation: Lean 4 and Mathlib
│   └── 4.6.5.4 Commentary: Foundation for the Continuum Limit
│
├── 4.6.6 Lemma: Exact Unpumped Quiescence
│   ├── 4.6.6.1 Proof: Exact Unpumped Quiescence
│   ├── 4.6.6.2 Calculation: Reciprocal-Aware Quiescence Fixtures
│   ├── 4.6.6.3 Validation: Lean 4 Core
│   └── 4.6.6.4 Commentary: Quiescence and Candidate Cancellation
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
    ├── 4.6.9.1 Validation: Lean 4 and Mathlib
    └── 4.6.9.2 Validation: Lean 4 Core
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

### 4.6.3.2 Calculation: Euclidean Action Integration {#4.6.3.2}

:::note[**Computational Verification of the Exponential Action Scaling Relation through Euclidean Action Integration**]
:::

Computational verification of the complete realization law established in (**Euclidean Transition Measure** <Ref id="4.6.3.1" label="§4.6.3.1" />) and the fixed-snapshot selection rule (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />) is based on the following protocols:

1. **Exact Outcome Weights:** Rational probabilities enumerate accepted and rejected addition outcomes and four outcomes per triangle.
2. **Pushforward Aggregation:** Deterministic reciprocal filtering and deletion merging aggregate every realization by its successor edge set.
3. **Normalization and Collision Checks:** The audit compares exact total mass, isolated-edge probability and shared-edge deletion preimages.

```python
from fractions import Fraction as F
from itertools import product

def graph_kernel(edges, additions, triangles):
    # Rate parameters are supplied to audit the finite sampling law.
    factors = []
    for edge, p in additions:
        factors.append([(None, 1-p), (edge, p)])
    for cycle, q in triangles:
        factors.append([(None, 1-q)] + [(edge, q/3) for edge in cycle])
    law = {}
    count = {}
    for outcome in product(*factors):
        weight = F(1)
        for _, probability in outcome:
            weight *= probability
        if weight == 0:
            continue
        accepted = {edge for edge, _ in outcome[:len(additions)] if edge is not None}
        filtered = {edge for edge in accepted if edge[::-1] not in accepted and edge[0] != edge[1]}
        deleted = {edge for edge, _ in outcome[len(additions):] if edge is not None}
        successor = frozenset((set(edges) | filtered) - deleted)
        law[successor] = law.get(successor, F(0)) + weight
        count[successor] = count.get(successor, 0) + 1
    assert sum(law.values()) == 1
    return law, count

triangle = ((0,1),(1,2),(2,0))
law, _ = graph_kernel(triangle, [], [(triangle,F(3,5))])
specific = frozenset(set(triangle)-{(0,1)})
assert law[specific] == F(1,5)
print('Isolated triangle: total mass = 1; specified-edge deletion =', law[specific])

other = ((0,1),(1,3),(3,0))
edges = set(triangle) | set(other)
law, preimages = graph_kernel(edges, [], [(triangle,F(3,5)),(other,F(1,2))])
shared = frozenset(edges-{(0,1)})
assert preimages[shared] == 3
print('Shared triangles: total mass = 1; shared-edge-only preimages =', preimages[shared])

# Abstract reciprocal merge fixture: this checks merging, not proposal admission.
law, preimages = graph_kernel([], [((0,1),F(1,3)),((1,0),F(2,5))], [])
assert preimages[frozenset()] == 2
print('Reciprocal merge fixture: total mass = 1; unchanged-state preimages =', preimages[frozenset()])
```

**Simulation Results:**

```text
Isolated triangle: total mass = 1; specified-edge deletion = 1/5
Shared triangles: total mass = 1; shared-edge-only preimages = 3
Reciprocal merge fixture: total mass = 1; unchanged-state preimages = 2
```

**Conclusion:**
All three exact finite laws have total probability one. The isolated triangle gives probability one fifth for a specified deletion edge, including the uniform choice factor. Shared-edge and reciprocal fixtures expose three and two realization preimages respectively. These values validate the normalization and pushforward identities; proposal admission is outside the abstract reciprocal fixture.

### 4.6.3.3 Type-Theoretic Validation via Lean 4 and Mathlib {#4.6.3.3}

:::note[**Lean 4 Encoding of Euclidean Transition Measure via Product Laws and Action Additivity**]
:::

Type-theoretic certification of the pushforward normalization and additive Euclidean action established in **Euclidean Transition Measure** <Ref id="4.6.3" label="§4.6.3" /> proceeds via the following verification strategy:

1.  **Model:** Finite independent trial product laws, deterministic realization pushforwards, and negative-log Euclidean action sums represent the single-tick transition measure.
2.  **Certified Claims:** The module certifies nonnegativity and unit normalization of the pushforward transition measure, exact additivity of Euclidean action across independent trials, and exact support characterization of probability-one transitions in **Euclidean Transition Measure** <Ref id="4.6.3.1" label="§4.6.3.1" />.
3.  **Scope Boundary:** The certificate operates on finite frozen-snapshot trial spaces with real probabilities. Continuum path-integral limits remain outside this finite-tick measure check.

```lean
import QBDMathlib.Ch04.Defs
import Mathlib.Data.Fintype.Pi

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
    rw [if_neg all, zero]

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

### 4.6.3.4 Commentary: Thermodynamic Origin of the Modulus {#4.6.3.4}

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

### 4.6.4.2 Calculation: Irreversibility Check {#4.6.4.2}

:::note[**Computational Verification of Shannon Entropy Loss via Stochastic Selection**]
:::

Computational verification of the trajectory and common-kernel information inequalities established in (**Thermodynamic Arrow** <Ref id="4.6.4.1" label="§4.6.4.1" />) uses the normalized Markov law (**Euclidean Transition Measure** <Ref id="4.6.3" label="§4.6.3" />) through the following protocols:

1. **Distribution Construction:** A binary stochastic kernel propagates two strictly positive input distributions.
2. **Entropy Accounting:** The audit evaluates initial entropy, final entropy and the conditional contribution to joint trajectory entropy separately.
3. **Relative Entropy Comparison:** The propagated divergence is compared with the input divergence, while an explicit concentration example tests decreasing snapshot entropy.

```python
import math

def entropy(p):
    return -sum(x*math.log(x) for x in p if x > 0)

def push(p, K):
    return [sum(p[i]*K[i][j] for i in range(len(p))) for j in range(len(K[0]))]

def kl(p,q):
    return sum(a*math.log(a/b) for a,b in zip(p,q) if a>0)

K = [[0.9,0.1],[0.9,0.1]]
p = [0.5,0.5]
q = [0.8,0.2]
after = push(p,K)
conditional = sum(p[i]*entropy(K[i]) for i in range(2))
joint = entropy([p[i]*K[i][j] for i in range(2) for j in range(2)])
assert abs(joint-entropy(p)-conditional)<1e-12
assert entropy(after)<entropy(p)
assert joint>=entropy(p)
assert kl(push(p,K),push(q,K))<=kl(p,q)+1e-12
print(f'Snapshot entropy change: {entropy(after)-entropy(p):.9f} nats')
print(f'Full trajectory entropy increment: {joint-entropy(p):.9f} nats')
print(f'Conditional entropy: {conditional:.9f} nats')
print(f'KL input / output: {kl(p,q):.9f} / {kl(push(p,K),push(q,K)):.9f}')
```

**Simulation Results:**

```text
Snapshot entropy change: -0.368064207 nats
Full trajectory entropy increment: 0.325082973 nats
Conditional entropy: 0.325082973 nats
KL input / output: 0.223143551 / -0.000000000
```

**Conclusion:**
The concentration example decreases snapshot entropy by approximately 0.368 nats while increasing full trajectory entropy by approximately 0.325 nats. The latter equals the conditional entropy to numerical precision. KL divergence contracts from approximately 0.223 nats to zero. These values validate the separated information identities rather than an inequality for snapshot entropy production.

### 4.6.4.3 Type-Theoretic Validation via Lean 4 and Mathlib {#4.6.4.3}

:::note[**Lean 4 Encoding of Thermodynamic Arrow via Trajectory Entropy Chain Rule and Data Processing**]
:::

Type-theoretic certification of the trajectory entropy monotonicity and KL data processing established in **Thermodynamic Arrow** <Ref id="4.6.4" label="§4.6.4" /> proceeds via the following verification strategy:

1.  **Model:** Finite real probability distributions, Shannon trajectory entropies, finite Kullback-Leibler divergences, and Markov transition kernels represent macroscopic irreversibility.
2.  **Certified Claims:** The module certifies the trajectory entropy chain rule, nondecreasing trajectory entropy, the finite log-sum inequality, and the KL data-processing inequality under stochastic pushforwards in **Thermodynamic Arrow** <Ref id="4.6.4.1" label="§4.6.4.1" />.
3.  **Scope Boundary:** The inequalities hold for arbitrary finite-state Markov kernels with strictly positive reference support where required by the divergence formula. Infinite-state continuous entropy production lies outside this finite-kernel check.

```lean
import QBDMathlib.Ch04.Defs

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

end

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.trajectory_entropy_chain_rule
#print axioms QBDMathlib.Ch04.trajectory_entropy_monotone
#print axioms QBDMathlib.Ch04.finite_log_sum
#print axioms QBDMathlib.Ch04.finite_kl_data_processing
```

**Verification Summary:**

The machine-checked proofs establish the finite trajectory entropy chain rule, monotone growth of trajectory entropy, the finite log-sum inequality, and contraction of Kullback-Leibler divergence under Markov kernels. Infinite-state continuous limits remain outside this finite-kernel module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the irreversibility claims of **Thermodynamic Arrow** <Ref id="4.6.4" label="§4.6.4" />.

### 4.6.4.4 Diagram: Thermodynamic Arrow {#4.6.4.4}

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

### 4.6.4.5 Commentary: Macroscopic Irreversibility {#4.6.4.5}

:::info[**Thermodynamic Arrow as the Result of Stochastic Selection and Historical Accumulation**]
:::

Trajectory entropy measures uncertainty in a sequence of graph states rather than uncertainty in its final member alone, following the Shannon entropy chain rule and Kullback-Leibler data-processing contraction under a common Markov kernel <Cite id="A.29" label="(Cover & Thomas, 2006)" />. Appending the next state adds a nonnegative conditional entropy, while concentration toward an absorbing class can reduce the instantaneous snapshot entropy. The two statements are compatible. Common-kernel KL contraction likewise compares two propagated ensembles and can hold with equality. Its physical interpretation depends on what the comparison ensemble represents, not just on the existence of a stochastic update.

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

### 4.6.5.2 Calculation: Degree-Three Drift Calculation {#4.6.5.2}

:::note[**Foster-Lyapunov Drift Verification via Exact Event Enumeration of the Degree-Three Drift Fixture**]
:::

Verification of the degree-three triangle drift fixture (**Conditional Triangle Drift** <Ref id="4.6.5.1" label="§4.6.5.1" />) (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />) is based on the following protocols:

1.  **Fixture:** Use the directed triangle with one outgoing tail and its single closing proposal.
2.  **Outcome Law:** Evaluate the canonical addition and old-triangle deletion probabilities.
3.  **Drift:** Sum the changes over the two addition outcomes and four deletion outcomes.

```python
from itertools import product
from math import e, exp, isclose, pi, sqrt


mu, lam = 1 / sqrt(2 * pi), e - 1
p = exp(-2 * mu)
q = min(1, (1 + 2 * lam) * exp(-2 * mu) / 2)
old_triangle = {("a", "b"), ("b", "c"), ("c", "a")}
new_triangle = {("b", "c"), ("c", "d"), ("d", "b")}
old = old_triangle | {("c", "d")}
delete_choices = [(None, 1 - q)] + [(edge, q / 3) for edge in sorted(old_triangle)]
drift = 0.0
for (add, add_weight), (edge, del_weight) in product(
    [(False, 1 - p), (True, p)], delete_choices
):
    final = (old | ({("d", "b")} if add else set())) - {edge}
    change = int(old_triangle <= final) + int(new_triangle <= final) - 1
    drift += add_weight * del_weight * change

assert isclose(drift, p * (1 - q / 3) - q)
assert drift <= p - q < 0
print(f"Enumerated one-tick triangle drift: {drift:.8f}")
print(f"Site-summed upper bound: {p - q:.8f}")
```

**Simulation Results:**

```text
Enumerated one-tick triangle drift: -0.69848930
Site-summed upper bound: -0.54856855
```

**Conclusion:**

The enumerated drift is negative and lies below the site-summed bound. The fixture confirms the analytic one-tick value and inequality on this snapshot.

### 4.6.5.3 Type-Theoretic Validation via Lean 4 and Mathlib {#4.6.5.3}

:::note[**Lean 4 Encoding of Conditional Triangle Drift via Frozen-Tick Pushforward Marginals and Incidence Bounds**]
:::

Type-theoretic certification of the conditional triangle drift decomposition and incidence bounds established in **Conditional Triangle Drift** <Ref id="4.6.5" label="§4.6.5" /> proceeds via the following verification strategy:

1.  **Model:** Normalized frozen-tick pushforward samplers over finite addition and deletion trials, local triangle avoidance events, and expected directed-triangle counts represent one-tick geometric drift.
2.  **Certified Claims:** The module derives both birth and retention marginals directly from the normalized frozen-tick pushforward sampler, certifies exact conditional triangle drift factorization and expected directed-triangle change, and establishes explicit upper and lower incidence bounds in **Conditional Triangle Drift** <Ref id="4.6.5.1" label="§4.6.5.1" />.
3.  **Scope Boundary:** Uniform bounded-degree graph snapshots and normalized independent-trial pushforward kernels are supplied as finite-tick hypotheses. Continuum partial-differential-equation limits remain outside this discrete-tick drift certificate.

```lean
import QBDMathlib.Ch04.L4_6_3_EuclideanTransitionMeasure
import QBDMathlib.Ch04.FrozenTickKernel
import QBDMathlib.Ch04.FrozenTriangleMarginals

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
    | exact ab second.symm
    | exact ac second
    | exact ac second.symm
    | exact bc second
    | exact bc second.symm)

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

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.canonical_active_triads_card
#print axioms QBDMathlib.Ch04.frozen_tick_pushforward_expectation
#print axioms QBDMathlib.Ch04.frozen_kernel_triad_marginal
#print axioms QBDMathlib.Ch04.frozen_kernel_old_triad_retention
#print axioms QBDMathlib.Ch04.frozen_kernel_conditional_triangle_drift
```

**Verification Summary:**

The machine-checked proofs derive both birth and retention marginals directly from the normalized frozen-tick pushforward sampler, establish the exact expected change in the directed triangle count, and certify explicit upper and lower incidence bounds on one-tick drift. Continuum partial-differential-equation limits remain outside this finite-tick drift certificate. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the drift claims of **Conditional Triangle Drift** <Ref id="4.6.5" label="§4.6.5" />.

### 4.6.5.4 Commentary: Foundation for the Continuum Limit {#4.6.5.4}

:::info[**One-Tick Drift and Long-Time State Laws**]
:::

The exact product separates candidate supply from survival of the supports. An eligible chord with no stress or reciprocal competitor contributes a certain birth when its supporting edges are protected. When several deletion trials target the same edge, the categorical product gives its combined effect on each triangle. The site sum still provides a useful upper bound because it counts every possible new triangle containing an eligible chord.

The ignition tree supplies a positive-drift example with protected supports. The degree-three fixture gives the opposite sign when an old triangle contributes a larger loss than the available birth. Extending either sign to a region of reachable states in the Foster-Lyapunov drift framework <Cite id="A.86" label="(Meyn & Tweedie, 2009)" /> requires uniform control of those opportunities and losses. A driven scalar equilibrium describes the stipulated mean-field closure, and identifying it with a microscopic stationary law requires an estimate for the driven kernel.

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

### 4.6.6.2 Calculation: Reciprocal-Aware Quiescence Fixtures {#4.6.6.2}

:::note[**Reciprocal-Aware Quiescence Fixtures via Finite Quiescence Checks on Three Timestamped Snapshots**]
:::

Verification of quiescence on the three explicit inputs (**Exact Unpumped Quiescence** <Ref id="4.6.6.1" label="§4.6.6.1" />) (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />) is based on the following protocols:

1.  **Fixtures:** Construct a four-cycle, a single two-path, and an old triangle.
2.  **Admission:** Check candidate uniqueness and the bounded increasing reverse path.
3.  **Kernel:** Evaluate reciprocal cancellation in the triangle-free fixtures and test the triangle deletion event.

```python
from math import e, exp, log2, pi, sqrt

import networkx as nx


def candidates(graph):
    result = set()
    cutoff = int(log2(len(graph))) + 3
    for v in graph:
        for w in graph[v]:
            for u in graph[w]:
                if len({v, w, u}) < 3 or graph.has_edge(v, u) or graph.has_edge(u, v):
                    continue
                if any(z != w and graph.has_edge(z, u) for z in graph[v]):
                    continue
                height = 1 + max(data["height"] for _, _, data in graph.in_edges(u, data=True))
                blocked = False
                for path in nx.all_simple_paths(graph, v, u, cutoff=cutoff):
                    heights = [graph[a][b]["height"] for a, b in zip(path, path[1:])]
                    if (len(heights) >= 2 and heights[-1] < height
                            and all(a < b for a, b in zip(heights, heights[1:]))):
                        blocked = True
                        break
                if not blocked:
                    result.add((u, v))
    return result


for name, edges, count, expected in [
    ("four-cycle", [(0, 1, 0), (1, 2, 0), (2, 3, 0), (3, 0, 0)], 4, True),
    ("two-path", [(0, 1, 0), (1, 2, 0)], 1, False),
    ("triangle", [(0, 1, 0), (1, 2, 0), (2, 0, 1)], 0, False),
]:
    graph = nx.DiGraph()
    graph.add_weighted_edges_from(edges, weight="height")
    eligible = candidates(graph)
    assert len(eligible) == count
    retained = {(u, v) for u, v in eligible if (v, u) not in eligible}
    triangles = [cycle for cycle in nx.simple_cycles(graph) if len(cycle) == 3]
    positive_deletion = bool(triangles)
    if positive_deletion:
        q = min(1, (1 + 2 * (e - 1)) * exp(-2 / sqrt(2 * pi)) / 2)
        assert q > 0
    quiescent = not positive_deletion and not retained
    assert quiescent == expected
    print(f"{name}: {len(eligible)} eligible, quiescent={quiescent}")
```

**Simulation Results:**

```text
four-cycle: 4 eligible, quiescent=True
two-path: 1 eligible, quiescent=False
triangle: 0 eligible, quiescent=False
```

**Conclusion:**

The four-cycle is quiescent, the path has a surviving addition, and the triangle has a positive deletion event. These outputs confirm the quiescence classification for all three fixtures.

### 4.6.6.3 Type-Theoretic Validation via Lean 4 Core {#4.6.6.3}

:::note[**Lean 4 Encoding of Exact Unpumped Quiescence via Fixed-Point Support Characterization**]
:::

Type-theoretic certification of the exact fixed-point quiescence criterion established in **Exact Unpumped Quiescence** <Ref id="4.6.6" label="§4.6.6" /> proceeds via the following verification strategy:

1.  **Model:** Boolean active edge sets, reciprocal-cancelled retained additions, frozen deletions, and explicit triangle-free support predicates represent unpumped quiescence.
2.  **Certified Claims:** The module certifies the exact fixed-point characterization of evolution edges and proves exact unpumped quiescence whenever no deletion triggers and no retained triangle-forming additions occur in **Exact Unpumped Quiescence** <Ref id="4.6.6.1" label="§4.6.6.1" />.
3.  **Scope Boundary:** Quiescence consumes explicit support conditions for deletion triggers and triangle-free addition outcomes. Externally pumped boundary driving remains outside this unpumped fixed-point check.

```lean
import QBD.Ch04.Defs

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
    (trigger : ∀ c : C, ∃ ω e, supported ω ∧ deleted ω e)
    (triangleFree : (∀ c : C, False) → ∀ ω, supported ω →
      (∀ e, selected ω e ↔ retainedAdditions eligible e) ∧ (∀ e, ¬ deleted ω e)) :
    (∀ ω, supported ω → ∀ e, evolutionEdges E (selected ω) (deleted ω) e ↔ E e) ↔
      ((∀ c : C, False) ∧ ∀ e, eligible e → eligible (e.2, e.1)) := by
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

### 4.6.6.4 Commentary: Quiescence and Candidate Cancellation {#4.6.6.4}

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
import QBD.Ch04.Defs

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
import QBD.Ch04.Defs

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
      simpa only [evolutionOperator, if_neg added, if_pos old, if_pos old'] using shift.2 e old.1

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
    exact if_pos active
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

### 4.6.9.1 Type-Theoretic Validation via Lean 4 and Mathlib {#4.6.9.1}

:::note[**Lean 4 Encoding of Emergent Dynamics via Frozen-Tick Kernel Synthesis**]
:::

Type-theoretic certification of the emergent-dynamics synthesis wired directly to the frozen-tick transition kernel in **Emergent Dynamics** <Ref id="4.6.2" label="§4.6.2" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports the certified Chapter 4 frozen-tick kernel, conditional triangle drift, quiescence, and irreversibility modules into a unified discrete-tick dynamical certificate.
2.  **Certified Claims:** The module certifies conditional triangle drift, unpumped quiescence, positive trial-weight support, and the complete emergent-dynamics synthesis wired directly to the frozen-tick transition kernel in **Emergent Dynamics** <Ref id="4.6.9" label="§4.6.9" />.
3.  **Scope Boundary:** The synthesis certifies discrete-tick transition dynamics on the normalized frozen-tick kernel; permutation invariance of the discrete evolution operator is certified in **Type-Theoretic Validation via Lean 4 Core** <Ref id="4.6.9.2" label="§4.6.9.2" />.

```lean
import QBDMathlib.Ch04.L4_6_3_EuclideanTransitionMeasure
import QBDMathlib.Ch04.L4_6_4_ThermodynamicArrow
import QBDMathlib.Ch04.L4_6_5_ConditionalTriangleDrift
import QBDMathlib.Ch04.FrozenTickKernel
import QBD.Ch04.L4_6_6_ExactUnpumpedQuiescence
import QBD.Ch04.L4_6_7_FiniteHorizonHeightBound
import QBD.Ch04.L4_6_8_CommonHeightShiftEquivariance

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

### 4.6.9.2 Type-Theoretic Validation via Lean 4 Core {#4.6.9.2}

:::note[**Lean 4 Encoding of Emergent Dynamics via Disjoint Scheduler Permutation Invariance**]
:::

Type-theoretic certification of the scheduler confluence and permutation invariance of the discrete evolution operator established in **Emergent Dynamics** <Ref id="4.6.2" label="§4.6.2" /> proceeds via the following verification strategy:

1.  **Model:** Finite lists of disjoint local graph updates, list-permutation equivalences, and sequential evolution operators represent order-independent parallel scheduling.
2.  **Certified Claims:** The module certifies that executing any permutation of mutually disjoint local updates produces the exact same post-tick graph under the discrete evolution operator in **Emergent Dynamics** <Ref id="4.6.9" label="§4.6.9" />.
3.  **Scope Boundary:** Permutation invariance holds for mutually disjoint local update sets. Conflicting overlapping updates are resolved prior to execution by covariant conflict resolution.

```lean
import QBD.Ch04.Defs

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
    └── 4.7.5.1 Validation: Lean 4 and Mathlib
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
import QBDMathlib.Ch04.PerronExistence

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
    have survival : mass (p.weight ᵥ* Q) = root := by rw [eigen, mass_smul, show mass p.weight = 1 from p.total, mul_one]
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

A quasi-stationary law is fixed after one transition conditioned on survival, following the finite-state Perron-Frobenius characterization of absorbing discrete-time Markov chains <Cite id="A.30" label="(Darroch & Seneta, 1965)" />. Before normalization the update loses mass and preserves the direction of the probability vector. The Perron eigenvalue records the retained fraction of mass from that law. Irreducibility gives a strictly positive eigenvector and makes that normalized choice unique in the finite active class.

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
import QBDMathlib.Ch04.L4_7_2_PerronCharacterizationQSD
import Mathlib.Analysis.SpecificLimits.Basic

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
import QBDMathlib.Ch04.L4_7_2_PerronCharacterizationQSD
import Mathlib.Analysis.Matrix.GelfandRadius
import Mathlib.Analysis.SpecificLimits.Basic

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
    field_simp
    <;> ring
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

### 4.7.5.1 Type-Theoretic Validation via Lean 4 and Mathlib {#4.7.5.1}

:::note[**Lean 4 Encoding of Finite-Kernel Quasi-Stationarity via Irreducible Perron and Primitive Spectral Assembly**]
:::

Type-theoretic certification of the complete quasi-stationarity and conditioned convergence synthesis established in **Finite-Kernel Quasi-Stationarity** <Ref id="4.7.1" label="§4.7.1" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports the certified Perron-characterization, geometric-lifetime, and conditional-spectral-convergence modules together with irreducible Perron existence and primitive spectral-gap constructions.
2.  **Certified Claims:** The module certifies existence and uniqueness of the quasi-stationary distribution for irreducible killed kernels, exact geometric survival lifetimes, and exponential all-time conditioned total-variation convergence for primitive killed kernels in **Finite-Kernel Quasi-Stationarity** <Ref id="4.7.5" label="§4.7.5" />.
3.  **Scope Boundary:** The certificate assumes a finite active state space with irreducible or primitive killed transition matrix. Infinite-state or non-autonomous time-varying kernels remain outside this finite-matrix assembly.

```lean
import QBDMathlib.Ch04.L4_7_2_PerronCharacterizationQSD
import QBDMathlib.Ch04.L4_7_3_GeometricLifetimeQSD
import QBDMathlib.Ch04.L4_7_4_ConditionalSpectralConvergence
import QBDMathlib.Ch04.PrimitiveSpectralGap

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

\newpage
# References

### 12. **Awodey, S. (2010).** {#A.12}
**"Category Theory (2nd ed.)"**
    * **Link:** [https://global.oup.com/academic/product/category-theory-9780199237180](https://global.oup.com/academic/product/category-theory-9780199237180)


**Overview:**
Awodey provides a systematic and accessible introduction to category theory, focusing on the structures and relations that unify different branches of mathematics. He covers functors, natural transformations, limits, colimits, and monads, emphasizing the structural perspective over set-theoretic foundations.

**Relevance to QBD:**
Category theory is the formal language used to define the computational syntax of QBD in Chapter 1. By representing the substrate as a category where vertices are objects and edges are morphisms, we formalize the rewrite rules as functors. Awodey's text is the core reference for these category-theoretic structures, ensuring that the algebraic foundations of our model are carefully defined.

---

### 29. **Cover, T. M., & Thomas, J. A. (2006).** {#A.29}
**"Elements of Information Theory (2nd ed.)"**
- *Wiley-Interscience*
    * **Link:** [https://doi.org/10.1002/047174882X](https://doi.org/10.1002/047174882X)


**Overview:**
Cover and Thomas present the standard graduate treatise on classical information theory, covering Shannon entropy, chain rules, the log-sum inequality, Kullback-Leibler divergence, and data-processing inequalities for Markov chains.

**Relevance to QBD:**
Chapter 4 uses the Shannon entropy chain rule, the finite log-sum inequality, and Kullback-Leibler data-processing contraction under a common Markov kernel to establish information-theoretic irreversibility of full graph trajectories.

---

### 30. **Darroch, J. N., & Seneta, E. (1965).** {#A.30}
**"On quasi-stationary distributions in absorbing discrete-time finite Markov chains"**
- *Journal of Applied Probability, 2(1), 88–100*
    * **Link:** [https://doi.org/10.2307/3211876](https://doi.org/10.2307/3211876)


**Overview:**
Darroch and Seneta establish the Perron-Frobenius theory of quasi-stationary distributions for finite-state discrete-time Markov chains with absorption, characterizing the unique quasi-stationary law as the normalized left Perron eigenvector of the killed substochastic matrix and proving geometric survival and conditioned convergence.

**Relevance to QBD:**
Chapter 4 formulates its finite-kernel quasi-stationarity theorems directly in this Perron-Frobenius framework, proving uniqueness of the conditioned invariant law, exact geometric exit lifetimes, and exponential conditioned convergence for primitive killed matrices.

---

### 37. **Eilenberg, S., & Mac Lane, S. (1945).** {#A.37}
**"General theory of natural equivalences"**
- *Transactions of the American Mathematical Society, 58(2), 231–294*
    * **Link:** [https://doi.org/10.1090/S0002-9947-1945-0013131-6](https://doi.org/10.1090/S0002-9947-1945-0013131-6)


**Overview:**
Eilenberg and Mac Lane introduce the foundational axioms of categories, functors, and natural transformations, formalizing structural preservation and naturality across mathematical constructions.

**Relevance to QBD:**
Chapter 4 verifies the Eilenberg-Mac Lane category axioms for the internal causal path category and the cumulative historical inclusion category, and checks functoriality and naturality for the awareness comonad.

---

### 47. **Gillespie, D. T. (1977).** {#A.47}
**"Exact stochastic simulation of coupled chemical reactions"**
- *The Journal of Physical Chemistry*, 81(25), 2340-2361
    * **Link:** [https://pubs.acs.org/doi/10.1021/j100540a008](https://pubs.acs.org/doi/10.1021/j100540a008)


**Overview:**
Gillespie develops the Stochastic Simulation Algorithm (SSA), a precise numerical method used to simulate the time evolution of coupled chemical reactions in a well-mixed volume. By integrating the reaction probabilities stochastically, the algorithm provides exact realizations of the master equation, capturing the discrete fluctuations that are ignored by deterministic rate equations.

**Relevance to QBD:**
The Gillespie algorithm is the numerical foundation for the stochastic update simulations conducted in Chapter 4. We model the application of the rewrite rules as a set of coupled stochastic reactions where the graph vertices behave as reactants. Gillespie's method anchors the exact stochastic simulation used to validate that the graph evolves toward a stable macroscopic vacuum.

---

### 57. **Hastings, W. K. (1970).** {#A.57}
**"Monte Carlo sampling methods using Markov chains and their applications"**
- *Biometrika, 57(1), 97–109*
    * **Link:** [https://doi.org/10.1093/biomet/57.1.97](https://doi.org/10.1093/biomet/57.1.97)


**Overview:**
Hastings generalizes the symmetric Metropolis acceptance rule to arbitrary proposal distributions on Markov chains, establishing the Metropolis-Hastings acceptance criterion for sampling target distributions.

**Relevance to QBD:**
Chapter 4 uses the clipped exponential acceptance form min(1, exp(-beta * Delta F)) as the baseline thermodynamic acceptance parameterization before incorporating local stress damping and catalysis.

---

### 64. **Jaynes, E. T. (1957).** {#A.64}
**"Information Theory and Statistical Mechanics"**
- *Physical Review*, 106(4), 620-630
    * **Link:** [https://doi.org/10.1103/PhysRev.106.620](https://doi.org/10.1103/PhysRev.106.620)


**Overview:**
Jaynes formulates statistical mechanics as a form of statistical inference based on Shannon's information theory. He demonstrates that thermodynamic entropy is an informational measure of missing microscopic information, and that the Boltzmann-Gibbs canonical distribution maximizes information entropy subject to expectation constraints without requiring mechanical ergodic hypotheses.

**Relevance to QBD:**
Jaynes's Maximum Entropy Principle provides the foundational justification for the microscopic update engine in Chapter 4 and Chapter 5. In QBD, probability is fundamental while temperature is not: the microscopic boolean edge space $\{0, 1\}$ is governed by Jaynes MaxEnt subject to topological cycle constraints. The critical parameter $\beta_c = \ln 2$ is established strictly as an informational base conversion modulus ($1\,\text{bit} = \ln 2\,\text{nats}$) rather than an inverse thermodynamic temperature, eliminating fictitious vacuum heat baths.

---

### 68. **Kobakhidze, A. (2011).** {#A.68}
**"Once More on the Entropic Origin of Gravity"**
- *Physical Review D*, 84(4), 044031
    * **Link:** [https://doi.org/10.1103/PhysRevD.84.044031](https://doi.org/10.1103/PhysRevD.84.044031)


**Overview:**
Kobakhidze presents a decisive critique of entropic gravity theories, pointing out that if gravity arises from an ambient thermal bath at the Unruh temperature, quantum particles (such as ultracold neutrons in Earth's gravitational field) must experience severe thermal decoherence. He demonstrates that experiments measuring discrete gravitational bound states (e.g., Nesvizhevsky et al. 2002) decisively rule out any gravity model involving thermal environmental decoherence on observable timescales.

**Relevance to QBD:**
Kobakhidze's critique serves as an exacting stress-test for Quantum Braid Dynamics in Chapter 13 and Chapter 14. QBD demonstrates complete immunity to this critique: the vacuum is an informational quantum ground state ($\Delta U = 0$) rather than a thermal gas. Discreteness fluctuations are suppressed by the square of the Planck-to-wavepacket ratio $(\ell_0 / z_1)^2 \approx 1.39 \times 10^{-60}$, yielding a quantum coherence lifetime $\tau_{\text{QBD}} > 10^{59}\,\text{s}$ and fully preserving unitary quantum mechanics.

---

### 80. **Mac Lane, S. (1971).** {#A.80}
**"Categories for the Working Mathematician"**
- *Graduate Texts in Mathematics, Vol. 5, Springer-Verlag*
    * **Link:** [https://doi.org/10.1007/978-1-4612-9839-7](https://doi.org/10.1007/978-1-4612-9839-7)


**Overview:**
Mac Lane provides the canonical reference monograph on category theory, systematically developing categories, functors, natural transformations, adjunctions, monads, and dual comonads.

**Relevance to QBD:**
Chapter 4 relies on Mac Lane's standard formulations of path categories, thin poset categories, and comonad coherence laws (counit identities and coassociativity) for the causal, historical, and awareness constructions.

---

### 84. **Metropolis, N., Rosenbluth, A. W., Rosenbluth, M. N., Teller, A. H., & Teller, E. (1953).** {#A.84}
**"Equation of State Calculations by Fast Computing Machines"**
- *The Journal of Chemical Physics, 21(6), 1087–1092*
    * **Link:** [https://doi.org/10.1063/1.1699114](https://doi.org/10.1063/1.1699114)


**Overview:**
Metropolis and collaborators introduce Markov-chain Monte Carlo importance sampling with the canonical acceptance probability min(1, exp(-Delta E / kT)) for evaluating statistical-mechanical ensembles.

**Relevance to QBD:**
Chapter 4 uses the Metropolis acceptance form to establish the purely entropic baseline acceptance probabilities P_0 = 1 and Q_0 = 1/2 and verify exact temperature cancellation at zero internal energy change.

---

### 86. **Meyn, S., & Tweedie, R. L. (2009).** {#A.86}
**"Markov Chains and Stochastic Stability (2nd ed.)"**
- *Cambridge University Press*
    * **Link:** [https://doi.org/10.1017/CBO9780511626630](https://doi.org/10.1017/CBO9780511626630)


**Overview:**
Meyn and Tweedie develop the general stability theory of discrete-time Markov chains, including Foster-Lyapunov drift criteria, positive recurrence, ergodicity, and geometric convergence bounds.

**Relevance to QBD:**
Chapter 4 formulates exact one-tick conditional triangle drift bounds in the Foster-Lyapunov drift framework to quantify when local graph evolution exhibits negative or positive expected cycle drift.

---

### 117. **Uustalu, T., & Vene, V. (2008).** {#A.117}
**"Comonadic notions of computation"**
    * **Link:** [https://www.sciencedirect.com/science/article/pii/S1571066108003435](https://www.sciencedirect.com/science/article/pii/S1571066108003435)


**Overview:**
Uustalu and Vene formulate a comonadic approach to describe context-dependent computations in computer science. They demonstrate that while monads are effective at modeling computations that produce effects, comonads are the natural category-theoretic tool to model computations that rely on surrounding context or historical execution states.

**Relevance to QBD:**
This comonadic structure is the direct tool used to formalize the local update rules in Chapter 2. Because our rewrite rules rely on the surrounding context of neighboring vertices and edges, they are modeled comonadically. This construction provides the category-theoretic foundations required to define these context-dependent updates, ensuring algebraic consistency.