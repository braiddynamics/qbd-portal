# Chapter 2: Constraints (Axioms)

**Abstract**

Chapter 2 establishes the legislative bedrock of Quantum Braid Dynamics (QBD) by imposing inviolable global and local constraints on the pre-geometric graph substrate to eliminate causal pathologies and temporal stasis. It addresses the combinatorial explosion of unconstrained relational networks where events could act as their own antecedents or circulate influence recursively without producing thermodynamic progress. This structural resolution is achieved through a tripartite framework of orthogonal axioms. Axiom 1 (Directed Causal Link) defines the fundamental arrow of time via strict local irreflexivity and asymmetry, preventing immediate reciprocity and the solipsistic inertia of self-loops. Axiom 2 (Geometric Constructibility) isolates the directed 3-cycle as the minimal stable spatial quantum of area and enforces the Principle of Unique Causality to suppress local information cloning. Axiom 3 (Acyclic Effective Causality) governs the transitive closure of the network, promoting local arrow structures to a global strict partial order. To bridge the computational impossibility of absolute global topology scans, a preemptive local enforcement mechanism utilizes logarithmic-depth checks to exponentially suppress causal loops within the thermodynamic limit, guaranteeing a stable, globally covariance-preserving Lorentzian manifold.

---

---

# Chapter 2: Constraints (Axioms)

We find ourselves possessing a graph substrate that is topologically rich but dynamically inert. Without further instruction, a mere collection of points and lines allows for logical paradoxes, such as events that act as their own ancestors or influences that circulate endlessly without producing change. To transform this static web into a substrate capable of supporting physics, we must impose a set of inviolable rules that forbid self-reference and enforce a strict causal order. We are seeking the logical machinery that prevents the universe from collapsing into a tautology.

Our inquiry demands that we treat the causal link as a directed vector of influence, ensuring influence flows only in one direction and preventing stalling or reversing into incoherence. If we allowed a pair of events to influence each other simultaneously, we would destroy the distinction between cause and effect, collapsing the timeline into a single, undefined moment. We require a mechanism that preserves the distinctness of states, ensuring that the past is separated from the future by an impassable barrier of logic.

These constraints act as the legislative bedrock of our model, clamping down on the infinite degrees of freedom available to the graph. By forbidding loops and enforcing asymmetry, we ensure that every update pushes the system forward, converting undirected potential into a structured history. We are not just drawing shapes; we are defining the mechanical logic that permits the universe to become something new at every step. We proceed now to codify these requirements into the three fundamental axioms that will govern all subsequent evolution.

:::tip[Preconditions and Goals]

* Demonstrate independence through countermodels where one axiom holds and others fail.
* Verify cycle decomposition terminates at length 3 units linearly with parallel confluence.
* Expose how local primitives induce reflexive and asymmetric influences requiring global resolution.
* Confirm enforcement through local approximations with exponential error and logarithmic checks.
* Synthesize exclusions for unique constraints regarding arrows, quanta uniqueness, and strict partial order.
:::

---

## 2.1 Causal Primitive {#2.1}

We commence the structural definition of the universe by isolating the fundamental atom of physical relation, the single causal link, which we define as a vector of inevitable influence to distinguish it from a static geometric bond. The derivation of a physics capable of supporting the concept of becoming requires a primitive that inherently distinguishes the origin of an action from its destination, thereby embedding the thermodynamic arrow of time directly into the microscopic fabric of the graph. We are searching for a directed operator that transforms the state of the universe from a condition of potentiality into a condition of realized history without relying on a pre-existing background coordinate system to provide orientation. This inquiry demands that we treat the edge as an active vector of becoming that drives the evolution of the system from one moment to the next, ensuring that the topology itself encodes the passage of time.

The assumption of a symmetric bond as the fundamental unit generates a crystalline lattice of frozen relationships where cause and effect are interchangeable variables and the evolution of state remains mathematically undefined. Such a system destroys the distinction between the past and the future because it collapses the timeline into an undirected mesh where no event can be said to precede another in any meaningful causal sense. The graph devolves into a tautological web where information propagates in stagnant circles, lacking the intrinsic gradient necessary to distinguish the source from the target and drive the computation forward. A universe built on bidirectional connections lacks the asymmetry required to support entropy or information processing, resulting in a static void incapable of supporting a history.

We resolve this foundational crisis by defining the causal primitive through the strict and inviolable constraints of irreflexivity and asymmetry to create a geometric arrow of time at the smallest possible scale of existence. Mandating that every connection must distinguish source from target while forbidding any event from influencing itself ensures that the graph evolves as a strict one-way street capable of supporting irreversible processes. This establishes a logical ratchet mechanism at the absolute foundation of reality that seeds the directionality required for the macroscopic flow of time and the eventual emergence of entropy. By enforcing this directionality at the atomic level, we guarantee that the macroscopic universe inherits a coherent temporal order that prevents the reversal of cause and effect.

---

### 2.1.1 Definition: Axiom 1 Directed Causal Link {#2.1.1}

:::tip[**Establishment of the Directed Causal Link as the Fundamental Relational Unit by Irreflexivity and Asymmetry**]
:::

It is herein established that the fundamental unit of relation within the **Causal Graph Substrate** <Ref id="1.4.1" label="§1.4.1" /> shall be the **Directed Causal Link**, denoted as the ordered pair $(u, v)$, acting upon the set of Abstract Events $V$. The validity of the edge set $E \subset V \times V$ is strictly conditioned upon the absolute satisfaction of the following two invariant properties for all elements within the domain:

1.  **Strict Irreflexivity:** The relation shall not, under any circumstance, connect a vertex to itself. For every vertex $u$ contained within the set $V$, the edge $(u, u)$ is categorically excluded from the set $E$. This prohibition enforces the requirement that no event may serve as its own causal antecedent.
2.  **Strict Asymmetry:** The relation shall not permit immediate reciprocity. For every distinct pair of vertices $u$ and $v$ contained within $V$, the existence of the direct edge $(u, v)$ within $E$ necessitates the absolute absence of the inverse edge $(v, u)$ from $E$. This prohibition enforces the local directionality of causal influence.

The existence of an edge $e = (u, v)$ constitutes the physical encoding of the proposition that event $u$ acts as the necessary causal antecedent of event $v$ within the local reference frame.

**Lean 4 (`QBD.Ch02.Defs`):**

```lean
/-- §2.1.1 Axiom 1. Each active edge has distinct endpoints and excludes its reverse. -/
def DirectedCausalLink {V : Type u} (E : V → V → Prop) : Prop :=
  ∀ u v, E u v → u ≠ v ∧ ¬ E v u
```

---

### 2.1.2 Commentary: Physics of Directionality {#2.1.2}

:::info[**Derivation of Temporal Directionality from the Topological Rejection of Inertia and Simultaneity**]
:::

The selection of a strictly directed and irreflexive primitive constitutes the foundational requirement for modeling a universe of **becoming** (dynamic evolution) rather than a universe of **being** (static existence). This distinction aligns directly with the Causal Set program initiated by <Cite id="A.23" label="(Bombelli et al., 1987)" />, which posits that the causal order is the primary structure of spacetime, antecedent to metric geometry. However, while Causal Set Theory often assumes the partial order as a given, QBD constructs it mechanically from the edge primitive. In classical crystallography or standard network theory, an undirected edge $\{u, v\}$ signifies a mutual and persistent bond, a state of structural equilibrium where the relationship exists simultaneously for both nodes. However, a theory of fundamental causality requires a mechanism to drive the system strictly out of equilibrium. If the fundamental relations were symmetric, the system would settle into a static lattice. By enforcing directionality, we compel the system to compute its own future.

**The Rejection of Inertia (Irreflexivity)** serves as the topological enforcement of fundamental change. A reflexive link $u \to u$ represents a "closed loop of zero length," a pathological process wherein the output of an event instantaneously feeds back into its own input without traversing any distance in the causal graph. Such a structure models a state of pure inertia or solipsism, decoupling the event from the rest of the relational web. In a universe governed by information transfer, a state that only communicates with itself is thermodynamically indistinguishable from a state that does not exist. By axiomatically forbidding $u \to u$, the theory mandates that existence requires interaction with the external. An event cannot sustain itself through internal recurrence: it must derive its existence from a distinct antecedent and contribute its influence to a distinct consequent. This constraint effectively "hard-codes" the flow of time into the topology: the system must move to persist.

**The Rejection of Simultaneity (Asymmetry)** serves as the microscopic seed of the macroscopic arrow of time. If the substrate permitted symmetric relations (where $u \to v$ and $v \to u$ coexist), the distinction between "cause" and "effect" would vanish within that local neighborhood. This would collapse the temporal separation between $u$ and $v$ into a single simultaneous cluster, effectively reducing the causal graph to a rigid and undirected lattice akin to a spatial crystal. The imposition of strict asymmetry creates a local potential gradient. It ensures that every elementary interaction acts as a "ratchet," permitting influence to propagate in only one direction. This atomic directionality, resonating with <Cite id="A.125" label="(Sorkin, 2005)" />'s definition of discrete gravity, prevents the system from stagnating in reversible loops and provides the necessary thrust for the emergence of a global and irreversible causal order.

---

### 2.1.Z Implications and Synthesis {#2.1.Z}

:::note[**Axiom 1: The Causal Primitive**]
:::

Strict irreflexivity and strict asymmetry partition the ordered pairs $V \times V$ of any **Causal Graph Substrate** <Ref id="1.4.1" label="§1.4.1" /> snapshot into three mutually exclusive operational regimes: diagonal pairs $(u, u)$ permanently excluded from the **Causal Relation** <Ref id="1.4.3" label="§1.4.3" />, active directed edges $(u, v)$ whose reciprocals $(v, u)$ are simultaneously barred from entry, and uncommitted unordered dyads eligible to orient once. Because the **Directed Causal Link** <Ref id="2.1.1" label="§2.1.1" /> applies uniformly to every realized edge and candidate proposal, Axiom 1 operates concurrently as a static well-formedness constraint and as a dynamical feasibility filter that halves the pairwise topological capacity of the adjacency matrix before any higher-order geometric check runs.

Combining these two unary and binary prohibitions fixes an inescapable combinatorial invariant across every compliant state graph without yet invoking any multi-hop postulate. Prohibiting length-$1$ loops and length-$2$ mutual dyads compels every admissible snapshot $G_t$ to lie inside the class of oriented simple graphs, stripping every vertex neighborhood of self-feedback and local bidirectional symmetry. Because no cycle of length one or two can survive inside an oriented graph, any periodic or feedback motif permitted by Axiom 1 must traverse at least three distinct vertices and three causal hops, setting a rigid combinatoric floor beneath emergent spatial structures while narrowing potential acyclicity failures strictly to extended multi-step chains of mediated influence.

At the foundational level, however, encoding strict causal progression directly into directed-graph primitives exposes an acute formal subtlety regarding classical order theory. Because standard partial orders frequently take reflexive-antisymmetric conventions ($x \le y \land y \le x \implies x = y$) as primitive and suppress diagonals only externally, delegating irreflexivity and asymmetry to conventional antisymmetry over unconstrained edge sets would inadvertently leave self-loops algebraically admissible. We therefore isolate strict irreflexivity from standard antisymmetry directly in the next section, constructing both its minimal finite countermodel and its combinatorial-thermodynamic consequence for path counting.

---

## 2.2 Antisymmetry {#2.2}

We confront a critical deficiency in standard mathematical order theory where the condition of antisymmetry fails to enforce the demands of constructive physical causality required for a dynamic universe. The mathematical definition of antisymmetry successfully blocks mutual edges between distinct vertices yet creates a fatal loophole for structures that simulate activity while remaining state-invariant by permitting events to serve as their own antecedents. This mathematical permission structure allows for a universe populated by solipsistic loops where an entity requires no antecedent other than itself, violating the fundamental requirement that existence must be derived from interaction with the external world. We must recognize that mathematical consistency does not always equate to physical viability, especially when dealing with the generation of time itself.

Allowing such self-loops introduces inertial components into the computational engine of the universe because they create spinning wheels that consume logical resources and connectivity without generating thermodynamic progress. A physical system governed by such permissive rules risks stagnation by wasting its finite potential on echoes that return immediately to the source without affecting the broader environment or advancing the state of the world. These inert cycles effectively decouple from the causal history and render the passage of time locally meaningless for those isolated elements by trapping them in a state of permanent recursion where the output is identical to the input. We cannot tolerate a physics that permits parts of the universe to opt out of the flow of time.

We expose this theoretical vulnerability to justify the imposition of a stricter constraint by abandoning the permissive condition of antisymmetry in favor of absolute irreflexivity to guarantee motion. This prohibition ensures that every causal link bridges a gap between distinct states and guarantees that the passage of logical time correlates with the generation of new information and the propagation of influence across the graph. Closing the loophole of self-reference forces the universe to be purely relational where existence is defined solely by the capacity to affect something other than oneself, driving the system relentlessly toward novelty. This ensures that the universe is a machine that must move forward to exist at all.

---

### 2.2.1 Theorem: Insufficiency of Antisymmetry {#2.2.1}

:::info[**Non-Equivalence between Antisymmetry and Irreflexivity through the Permissibility of Self-Loops**]
:::

Let the condition of **Antisymmetry** be defined conventionally by the proposition $\forall u, v \in V : ((u, v) \in E \land (v, u) \in E) \implies u = v$. This condition is formally insufficient to satisfy the requirements of the **Directed Causal Link** <Ref id="2.1.1" label="§2.1.1" />, as it is satisfied vacuously by the reflexive relation $(u, u)$ whereas the Causal Primitive mandates Strict Irreflexivity. Consequently, a causal structure governed solely by Antisymmetry physically permits Directed Cycles of length $k=1$, which are prohibited otherwise.

### 2.2.1.1 Commentary: Argument Outline {#2.2.1.1}

:::tip[**Structure of the Insufficiency of Antisymmetry Argument via Topological Identification, Thermodynamic Nullity, and Counter-Model Construction**]
:::

The proof proceeds via Direct Construction, identifying a topological loop-defect and demonstrating its physical and thermodynamic inadmissibility.

```text
• 2.2.1 Theorem Insufficiency of Antisymmetry  [by construction]
├── 2.2.1.2 Diagram: Ordering Constraints
│
├── 2.2.2 Lemma: Pathology of Self-Loops
│   ├── 2.2.2.1 Proof: Pathology of Self-Loops
│   ├── 2.2.2.2 Validation: Lean 4 Core
│   ├── 2.2.2.3 Diagram: Inertia of Self-Loops
│   └── 2.2.2.4 Commentary: Atomic Violation
│
├── 2.2.3 Lemma: Thermodynamic Nullity
│   ├── 2.2.3.1 Proof: Thermodynamic Nullity
│   ├── 2.2.3.2 Validation: Lean 4 Core
│   ├── 2.2.3.3 Validation: Lean 4 and Mathlib
│   └── 2.2.3.4 Commentary: Entropic Barrenness
│
└── 2.2.4 Proof: Insufficiency of Antisymmetry
    └── 2.2.4.1 Validation: Lean 4 Core
```

### 2.2.1.2 Diagram: Ordering Constraints {#2.2.1.2}

:::note[**Visual Comparison of Ordering Constraints highlighting the Inertia via Self-Loops**]
:::

```text
┌───────────────────────────────────────────────────────────────────────┐
│               THE THERMODYNAMIC FAILURE OF REFLEXIVITY                │
└───────────────────────────────────────────────────────────────────────┘

   SCENARIO A: THE CAUSAL LINK (Valid)       SCENARIO B: THE SELF-LOOP (Invalid)
   "State A differs from State B"            "State A differs from... State A?"

         [ State A ]                                 [ State A ]
              │                                           │ ^
              │ (Information Transfer)                    │ │ (No Transfer)
              ▼                                           ▼ │
         [ State B ]                                      └─┘

   ANALYSIS:                                 ANALYSIS:
   1. Relation: u != v                       1. Relation: u == u
   2. Delta S > 0 (Entropy increases)        2. Delta S = 0 (Entropy static)
   3. Result: Time Advances                  3. Result: Logic Stalls

   VERDICT: ALLOWED                          VERDICT: FORBIDDEN
   (Axiom 1 Enforced)                        (Axiom 1 Violation)
```

---

### 2.2.2 Lemma: Pathology of Self-Loops {#2.2.2}

:::info[**Classification of Reflexive Edges as Directed Cycles of Length One**]
:::

Let a self-loop incident to a vertex $u$ be denoted by $e = (u, u)$, which constitutes a directed cycle of length $k=1$ representing a **Cycle** <Ref id="1.2.6" label="§1.2.6" />. Consequently, this configuration is excluded under **Directed Acyclic Graph (DAG)** <Ref id="1.2.1" label="§1.2.1" />.

### 2.2.2.1 Proof: Pathology of Self-Loops {#2.2.2.1}

:::tip[**Verification of the Cycle Definition via Length One**]
:::

**I. Cycle Witness**

Suppose $e=(u,u)\in E$. A directed cycle of positive length $k$ has successive edges $(v_j,v_{j+1})\in E$ for $0\le j<k$ and closure $v_k=v_0$ (**Cycle** <Ref id="1.2.6" label="§1.2.6" />). Set

$$
k=1,\qquad v_0=u,\qquad v_1=u.
$$

**II. Evaluation of Every Condition**

The index set for the edge condition has exactly one element:

$$
\{j\in\mathbb N_0:0\le j<1\}=\{0\}.
$$

At that index,

$$
(v_0,v_1)=(u,u)=e\in E.
$$

The endpoint condition is also satisfied:

$$
v_k=v_1=u=v_0.
$$

There is one traversed edge, so the length is one. If distinctness of the nonterminal cycle vertices is required, the list $(v_0)$ has one element and the condition is vacuous.

**III. Exclusion from the DAG Class**

A graph in the directed acyclic class has no directed cycle of any positive length (**Directed Acyclic Graph (DAG)** <Ref id="1.2.1" label="§1.2.1" />). If $G$ were in that class, its acyclicity condition applied to the witness $(u,u)$ would give

$$
\neg\bigl((u,u)\in E\bigr),
$$

contradicting the initial membership. Thus

$$
\boxed{(u,u)\in E\ \Longrightarrow\ C_1\subseteq G
\ \Longrightarrow\ G\text{ is not a DAG}.}
$$

Q.E.D.

### 2.2.2.2 Type-Theoretic Validation via Lean 4 Core {#2.2.2.2}

:::note[**Lean 4 Encoding of Self-Loop Pathology via Asymmetry Equivalence and Cycle Exclusion**]
:::

Type-theoretic certification of the self-loop exclusion and asymmetry equivalence established in **Pathology of Self-Loops** <Ref id="2.2.2" label="§2.2.2" /> proceeds via the following verification strategy:

1.  **Model:** Directed binary relations on an arbitrary vertex type, one-edge closed walks, directed acyclic graphs, and strict asymmetry predicates represent local causal links and self-loops.
2.  **Certified Claims:** The module certifies that a self-loop forms a directed one-cycle, that every directed acyclic graph excludes self-loops, that strict asymmetry implies irreflexivity, and that strict asymmetry is logically equivalent to combined irreflexivity and antisymmetry in **Pathology of Self-Loops** <Ref id="2.2.2.1" label="§2.2.2.1" />.
3.  **Scope Boundary:** The certificate operates on abstract directed relations without dynamical update probabilities. Physical interpretations of causal inertia remain outside this relational logic check.

```lean
import QBD.Ch02.Defs

namespace QBD.Ch02

universe u

-- Define a Causal Relation as a binary predicate mapping pairs to a Proposition
def CausalRelation (V : Type) := V → V → Prop

-- Define standard mathematical Antisymmetry
def IsAntisymmetric (V : Type) (R : CausalRelation V) : Prop :=
  ∀ u v : V, R u v → R v u → u = v

-- Define Strict Irreflexivity
def IsIrreflexive (V : Type) (R : CausalRelation V) : Prop :=
  ∀ v : V, ¬ R v v

-- Define Strict Asymmetry
def IsAsymmetric (V : Type) (R : CausalRelation V) : Prop :=
  ∀ u v : V, R u v → ¬ R v u

/--
THEOREM 2: Asymmetry Implies Irreflexivity
Proves the internal cohesion of Axiom 1: if a relation is asymmetric,
it is topologically impossible for an event to act as its own antecedent.
-/
theorem asymmetry_implies_irreflexivity (R : CausalRelation V) (h_asym : IsAsymmetric V R) :
    IsIrreflexive V R := by
  intro v h_loop
  -- Asymmetry on the same node (v, v) yields a direct contradiction
  exact h_asym v v h_loop h_loop

/--
THEOREM 3: Relational Completeness of the Primitive
Formally seals the logic of Chapter 2 by proving that Asymmetry is the exact
algebraic conjunction of Irreflexivity and Antisymmetry.
-/
theorem asymmetry_equiv_irreflexive_and_antisymmetric (R : CausalRelation V) :
    IsAsymmetric V R ↔ (IsIrreflexive V R ∧ IsAntisymmetric V R) := by
  constructor
  · intro h_asym
    constructor
    · -- Forward Direction: Asymmetry implies Irreflexivity
      intro v h_loop
      exact h_asym v v h_loop h_loop
    · -- Forward Direction: Asymmetry implies Antisymmetry vacuously via contradiction
      intro u v h_fwd h_rev
      have h_contra : False := h_asym u v h_fwd h_rev
      exact False.elim h_contra
  · intro h_conj
    intro u v h_fwd h_rev
    -- Reverse Direction: Unpack the conjunction
    have h_irref := h_conj.left
    have h_anti  := h_conj.right
    -- Antisymmetry forces the endpoints to be identical
    have h_eq : u = v := h_anti u v h_fwd h_rev
    rw [h_eq] at h_fwd
    -- Irreflexivity annihilates the resulting self-loop
    exact h_irref v h_fwd

/-- A self-edge is a simple closed walk of length one. -/
theorem self_loop_is_one_cycle {V : Type u} (G : DiGraph V) (x : V) (loop : G.Adj x x) :
    ∃ walk : Walk G x x, walk.IsCycle ∧ walk.length = 1 := by
  exact ⟨.cons loop (.nil x), ⟨Nat.zero_lt_succ 0, by simp [Walk.vertices]⟩, rfl⟩

theorem dag_excludes_self_loop {V : Type u} {G : DiGraph V} (dag : G.DAG) (x : V) : ¬ G.Adj x x := by
  intro loop
  obtain ⟨walk, cycle, _⟩ := self_loop_is_one_cycle G x loop
  exact Walk.no_cycle_in_dag dag walk cycle

end QBD.Ch02

#print axioms QBD.Ch02.self_loop_is_one_cycle
#print axioms QBD.Ch02.dag_excludes_self_loop
#print axioms QBD.Ch02.asymmetry_implies_irreflexivity
#print axioms QBD.Ch02.asymmetry_equiv_irreflexive_and_antisymmetric
```

**Verification Summary:**

The machine-checked proofs confirm that any self-loop forms a one-edge directed cycle incompatible with acyclicity, and that strict asymmetry is equivalent to irreflexivity combined with antisymmetry. Dynamical stability and physical inertia interpretations remain outside this relational module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the logical claims of **Pathology of Self-Loops** <Ref id="2.2.2" label="§2.2.2" />.

### 2.2.2.3 Diagram: Inertia of Self-Loops {#2.2.2.3}

:::note[**Visualization of Information Stasis due to the Absence of Relational Transfer**]
:::

```text
THE INERTIA OF SELF-LOOPS
      -------------------------

      1. The Causal Link (Axiom 1)        2. The Self-Loop (Pathology)
         (Information Transfer)              (Information Stasis)

         [ State A ]----->[ State B ]        [ State A ]--+
              ^                                  ^        |
              |                                  |        |
           Effective                          Ineffective |
           Entropy > 0                        Entropy = 0 |
                                                 ^        |
                                                 |________|

      PHYSICAL VERDICT:
      State 1 drives the Sequencer forward.
      State 2 consumes a logical tick but produces no change.
      Therefore, u -> u must be explicitly forbidden.
```

### 2.2.2.4 Commentary: Atomic Violation {#2.2.2.4}

:::info[**Identification of Self-Loops as the Primordial Violation of Causal Acyclicity**]
:::

While a macroscopic cycle represents a complex paradox involving the history of multiple events (a grandfather paradox distributed across time), the self-loop represents the atomic unit of causal paradox. It constitutes the minimal possible violation of the Directed Acyclic Graph structure, a singularity where the causal horizon collapses onto a single point.

Permission of self-loops equates to the permission of closed timelike curves of zero radius ($r=0$). In general relativity, a closed timelike curve allows an observer to influence their own past. In the discrete causal graph, the edge $u \to u$ asserts that the event $u$ is its own cause. This violation destroys the global partial ordering of the graph, which is the mathematical backbone of causality. Consider the implications for the depth function $d(u)$, which assigns a value to every event based on its distance from the root. In a valid causal history, every step must increase this depth ($d(v) > d(u)$). If a self-loop exists at $u$, we are forced into the contradiction $d(u) > d(u)$. Physically, this creates a trap: the system can traverse the loop indefinitely without advancing in logical time. This creates a singularity in the causal history, strictly preventing the rigorous definition of a "before" and "after" for that locality.

---

### 2.2.3 Lemma: Thermodynamic Nullity {#2.2.3}

:::info[**Thermodynamic Nullity via Invariance of Simple-Path Counts under a Self-Loop**]
:::

Let $\Omega(G)$ count a family of simple directed paths specified by their vertex and edge sequences. This family is unchanged by adding a self-loop, so its logarithmic path entropy is unchanged on the domain $\Omega(G)>0$.

### 2.2.3.1 Proof: Thermodynamic Nullity {#2.2.3.1}

:::tip[**Thermodynamic Nullity via Equality of the Path Families**]
:::

**I. Path Families**

For $G=(V,E)$, define the counted family $\mathcal P(G)$ by the specified path-selection predicate and the conditions

$$
(x_i,x_{i+1})\in E\quad(0\le i<m),\qquad
x_i\ne x_j\quad(0\le i<j\le m).
$$

These are conditions on a simple path (**Directed Path** <Ref id="1.2.3" label="§1.2.3" />). Let $E'=E\cup\{(u,u)\}$.

**II. Inclusions**

If $P=(x_0,\ldots,x_m)\in\mathcal P(G)$, then every edge of $P$ lies in $E\subseteq E'$. The vertex sequence and its selection predicate are unchanged, so $P\in\mathcal P(G')$. Conversely, for $P\in\mathcal P(G')$, an edge of $P$ in $E'\setminus E$ would satisfy

$$
(x_i,x_{i+1})=(u,u)\ \Longrightarrow\ x_i=x_{i+1}=u,
$$

contrary to pairwise distinctness. Hence every edge of $P$ lies in $E$, so $P\in\mathcal P(G)$. It follows that

$$
\mathcal P(G)\subseteq\mathcal P(G')\subseteq\mathcal P(G),
\qquad
\Omega(G')=|\mathcal P(G')|=|\mathcal P(G)|=\Omega(G).
$$

**III. Logarithmic Entropy on Its Domain**

For $\Omega(G)>0$, both logarithms exist and the count equality gives

$$
\begin{aligned}
S(G')-S(G)
&=k_B\log\Omega(G')-k_B\log\Omega(G)\\
&=k_B\log\frac{\Omega(G')}{\Omega(G)}
=k_B\log\frac{\Omega(G)}{\Omega(G)}
=k_B\log 1=0.
\end{aligned}
$$

For $\Omega(G)=0$, the equal families are both empty (**Thermodynamic Nullity** <Ref id="2.2.3" label="§2.2.3" />).

Q.E.D.

### 2.2.3.2 Type-Theoretic Validation via Lean 4 Core {#2.2.3.2}

:::note[**Lean 4 Encoding of Thermodynamic Nullity via Simple-Path Equivalence**]
:::

Type-theoretic certification of the simple-path invariance under self-loop removal established in **Thermodynamic Nullity** <Ref id="2.2.3" label="§2.2.3" /> proceeds via the following verification strategy:

1.  **Model:** Directed graphs on a fixed vertex type, loop-pruned adjacency relations, simple directed paths, and finite families of selected simple paths represent path-counting invariance under self-loop excision.
2.  **Certified Claims:** The module certifies that removing all self-loops preserves the exact set of simple directed paths and leaves the finite count of selected simple paths unchanged in **Thermodynamic Nullity** <Ref id="2.2.3.1" label="§2.2.3.1" />.
3.  **Scope Boundary:** The certificate verifies bijection and cardinality equality of simple-path families. Normalized path-law Shannon entropy invariance under self-loop excision is certified separately in **Type-Theoretic Validation via Lean 4 and Mathlib** <Ref id="2.2.3.3" label="§2.2.3.3" />, while thermodynamic interpretations remain outside this combinatorial Core module.

```lean
import QBD.Ch02.Defs

namespace QBD.Ch02

universe u

/-- Adding a self-edge leaves every selected simple directed path unchanged. -/
theorem self_loop_simple_path_equivalence {V : Type u} (E : Edge V → Prop) (x a b : V)
    (path : List (Edge V)) (simple : IsSimple a path) :
    DirectedEdgePath (fun e => E e ∨ e = (x, x)) a b path ↔ DirectedEdgePath E a b path := by
  induction path generalizing a with
  | nil => rfl
  | cons e rest ih =>
    have separated := (List.nodup_cons.mp simple).1
    have tailSimple : IsSimple e.2 rest := (List.nodup_cons.mp simple).2
    constructor
    · rintro ⟨present | loop, source, tail⟩
      · exact ⟨present, source, (ih _ tailSimple).mp tail⟩
      · subst e
        exact False.elim (separated (by simp [← source]))
    · exact fun ⟨present, source, tail⟩ => ⟨Or.inl present, source, (ih _ tailSimple).mpr tail⟩

/-- Equal path families give equal counts in any finite catalog, including the empty family. -/
theorem self_loop_selected_path_count {V : Type u} (E : Edge V → Prop) (x a b : V)
    (catalog : List (List (Edge V))) (select : List (Edge V) → Prop)
    [DecidablePred E] [DecidablePred select] [DecidableEq V] :
    (catalog.filter (fun p => decide (select p ∧ IsSimple a p ∧
      DirectedEdgePath (fun e => E e ∨ e = (x, x)) a b p))).length =
    (catalog.filter (fun p => decide (select p ∧ IsSimple a p ∧ DirectedEdgePath E a b p))).length := by
  unfold IsSimple
  congr 1
  apply List.filter_congr
  intro path _
  apply Bool.eq_iff_iff.mpr
  simp only [decide_eq_true_eq]
  exact ⟨fun ⟨h, simple, directed⟩ =>
    ⟨h, simple, (self_loop_simple_path_equivalence E x a b path simple).mp directed⟩,
    fun ⟨h, simple, directed⟩ =>
    ⟨h, simple, (self_loop_simple_path_equivalence E x a b path simple).mpr directed⟩⟩

end QBD.Ch02

#print axioms QBD.Ch02.self_loop_simple_path_equivalence
#print axioms QBD.Ch02.self_loop_selected_path_count
```

**Verification Summary:**

The machine-checked proofs establish that every simple directed path avoids self-loops, so pruning all diagonal loops preserves both simple-path membership and finite selected path counts exactly. Normalized path-law Shannon entropy invariance for self-loop excision is certified separately in the companion Mathlib validation. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the counting claims of **Thermodynamic Nullity** <Ref id="2.2.3" label="§2.2.3" />.

### 2.2.3.3 Type-Theoretic Validation via Lean 4 and Mathlib {#2.2.3.3}

:::note[**Lean 4 Encoding of Thermodynamic Nullity via Normalized Path-Law Shannon Entropy**]
:::

Type-theoretic certification of the real-valued Shannon entropy invariance for self-loop excision established in **Thermodynamic Nullity** <Ref id="2.2.3" label="§2.2.3" /> proceeds via the following verification strategy:

1.  **Model:** Finite sets of selected simple directed paths in loop-augmented versus loop-free graphs, normalized real path probability distributions, and base-two Shannon entropy functionals represent path-space entropy under self-loop excision.
2.  **Certified Claims:** The module certifies that adding or removing a self-loop leaves the finite set of selected simple paths identical, preserves nonnegativity and unit normalization of any path probability law, leaves its real Shannon entropy in bits strictly invariant and nonnegative, and yields exact $\log_2 |S|$ entropy for the uniform path law in **Thermodynamic Nullity** <Ref id="2.2.3.1" label="§2.2.3.1" />.
3.  **Scope Boundary:** Invariance applies to arbitrary normalized probability distributions over finite catalogs of selected simple paths. Infinite-path continuum thermodynamics remains outside this finite-catalog certificate.

```lean
import QBD.Ch02.L2_2_3_ThermodynamicNullity
import Mathlib.Analysis.SpecialFunctions.Log.Base

namespace QBDMathlib.Ch02

noncomputable section

/-- A self-loop gives a bijection on the selected simple paths and leaves every
transported path distribution's entropy unchanged. -/
theorem self_loop_shannon_entropy {V : Type*} (E : QBD.Edge V → Prop) (x a b : V)
    (select : List (QBD.Edge V) → Prop)
    (catalog : Finset (List (QBD.Edge V)))
    [DecidablePred (fun path => select path ∧ QBD.IsSimple a path ∧ QBD.DirectedEdgePath E a b path)]
    [DecidablePred (fun path => select path ∧ QBD.IsSimple a path ∧
      QBD.DirectedEdgePath (fun e => E e ∨ e = (x, x)) a b path)]
    (weights : List (QBD.Edge V) → ℝ) :
    (∑ path ∈ catalog.filter (fun path => select path ∧ QBD.IsSimple a path ∧
      QBD.DirectedEdgePath (fun e => E e ∨ e = (x, x)) a b path),
        -(weights path * Real.logb 2 (weights path))) =
    (∑ path ∈ catalog.filter (fun path => select path ∧ QBD.IsSimple a path ∧
      QBD.DirectedEdgePath E a b path), -(weights path * Real.logb 2 (weights path))) := by
  congr 1
  ext path
  simp only [Finset.mem_filter]
  constructor
  · rintro ⟨listed, selected, simple, directed⟩
    exact ⟨listed, selected, simple,
      (QBD.Ch02.self_loop_simple_path_equivalence E x a b path simple).mp directed⟩
  · rintro ⟨listed, selected, simple, directed⟩
    exact ⟨listed, selected, simple,
      (QBD.Ch02.self_loop_simple_path_equivalence E x a b path simple).mpr directed⟩

/-- Adding a self-loop preserves the normalized law and its Shannon entropy in bits. -/
theorem self_loop_path_law_entropy_invariant {V : Type*} (E : QBD.Edge V → Prop) (x a b : V)
    (select : List (QBD.Edge V) → Prop) (catalog : Finset (List (QBD.Edge V)))
    [DecidablePred (fun path => select path ∧ QBD.IsSimple a path ∧ QBD.DirectedEdgePath E a b path)]
    [DecidablePred (fun path => select path ∧ QBD.IsSimple a path ∧
      QBD.DirectedEdgePath (fun e => E e ∨ e = (x, x)) a b path)]
    (w : List (QBD.Edge V) → ℝ) :
    let S := catalog.filter (fun path => select path ∧ QBD.IsSimple a path ∧
      QBD.DirectedEdgePath E a b path)
    let S' := catalog.filter (fun path => select path ∧ QBD.IsSimple a path ∧
      QBD.DirectedEdgePath (fun e => E e ∨ e = (x, x)) a b path)
    let entropy := fun (paths : Finset (List (QBD.Edge V))) =>
      ∑ path ∈ paths, -(w path * Real.logb 2 (w path))
    (∀ path ∈ S, 0 ≤ w path) → (∑ path ∈ S, w path = 1) →
      S' = S ∧ (∀ path ∈ S', 0 ≤ w path) ∧ (∑ path ∈ S', w path = 1) ∧
      entropy S' = entropy S ∧ 0 ≤ entropy S ∧
      (S.Nonempty → (∀ path ∈ S, w path = (S.card : ℝ)⁻¹) →
        entropy S' = Real.logb 2 (S.card : ℝ) ∧ entropy S = Real.logb 2 (S.card : ℝ)) := by
  intro S S' entropy nonnegative normalized
  have paths_eq : S' = S := by
    ext path
    dsimp [S, S']
    simp only [Finset.mem_filter]
    by_cases simple : QBD.IsSimple a path
    · simp [simple, QBD.Ch02.self_loop_simple_path_equivalence E x a b path simple]
    · simp [simple]
  refine ⟨paths_eq, paths_eq.symm ▸ nonnegative, paths_eq.symm ▸ normalized,
    congrArg entropy paths_eq, ?_, ?_⟩
  · apply Finset.sum_nonneg
    intro path member
    have weight := nonnegative path member
    have upper : w path ≤ 1 := normalized ▸ Finset.single_le_sum nonnegative member
    exact neg_nonneg.mpr (mul_nonpos_of_nonneg_of_nonpos weight
      (Real.logb_nonpos (by norm_num) weight upper))
  · intro _ uniform
    have law : entropy S = Real.logb 2 (S.card : ℝ) := by
      change (∑ path ∈ S, -(w path * Real.logb 2 (w path))) = _
      calc
        _ = ∑ path ∈ S, w path * Real.logb 2 (S.card : ℝ) := by
          apply Finset.sum_congr rfl
          intro path member
          rw [uniform path member, Real.logb_inv, mul_neg, neg_neg]
        _ = _ := by rw [← Finset.sum_mul, normalized, one_mul]
    exact ⟨(congrArg entropy paths_eq).trans law, law⟩

end

end QBDMathlib.Ch02

#print axioms QBDMathlib.Ch02.self_loop_shannon_entropy
#print axioms QBDMathlib.Ch02.self_loop_path_law_entropy_invariant
```

**Verification Summary:**

The machine-checked proofs establish that self-loop excision preserves the exact finite set of selected simple paths, any normalized path law, its nonnegative real Shannon entropy in bits, and the exact $\log_2 |S|$ uniform entropy formula. Infinite-volume continuum thermodynamics remains outside this finite-catalog formalization. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the entropy-invariance claims of **Thermodynamic Nullity** <Ref id="2.2.3" label="§2.2.3" />.

### 2.2.3.4 Commentary: Entropic Barrenness {#2.2.3.4}

:::info[**Simple Paths and Path Entropy**]
:::

A self-loop makes one new edge available to a walk, yet using it requires a repeated vertex in consecutive positions. A simple path is specified by distinct vertex positions, so the loop never enters the counted family. The set equality applies directly to empty path families and also to families that allow trivial paths.

The entropy expression adds a domain requirement to the path count. A nonempty family has a positive count and a defined logarithm, so its unchanged count yields an unchanged logarithmic entropy. In an empty family the equality of sets remains valid. This distinction lets the counting argument apply uniformly while keeping ratios and logarithms on the domain where they are defined. A trivial path contributes exactly the same record to both graphs.

---

### 2.2.4 Proof: Insufficiency of Antisymmetry {#2.2.4}

:::tip[**Verification of Antisymmetry Insufficiency via Self-Loop Admissibility**]
:::

**I. Countermodel**

Take $V=\{u\}$ and $E=\{(u,u)\}$. For every $x,y\in V$, the consequent $x=y$ holds, so

$$
\forall x,y\in V,\quad ((x,y)\in E\land(y,x)\in E)\Longrightarrow x=y.
$$

The edge $(u,u)$ is present and violates irreflexivity (**Pathology of Self-Loops** <Ref id="2.2.2" label="§2.2.2" />).

**II. Path Count**

Adding this loop leaves the simple-path family unchanged (**Thermodynamic Nullity** <Ref id="2.2.3" label="§2.2.3" />). If the family is nonempty, its logarithmic entropy difference is zero. In the empty case the equality of families holds directly.

**III. Directed-Link Condition**

In the countermodel antisymmetry is true and irreflexivity is false. The directed-link restriction excludes the exhibited relation by its explicit irreflexivity condition (**Directed Causal Link** <Ref id="2.1.1" label="§2.1.1" />).

Q.E.D.

### 2.2.4.1 Type-Theoretic Validation via Lean 4 Core {#2.2.4.1}

:::note[**Lean 4 Encoding of Insufficiency of Antisymmetry via Modular Counter-Model Assembly**]
:::

Type-theoretic certification of the logical insufficiency of antisymmetry established in **Insufficiency of Antisymmetry** <Ref id="2.2.1" label="§2.2.1" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports the certified self-loop pathology and thermodynamic-nullity modules to construct a reflexive counter-model separating antisymmetry from strict asymmetry.
2.  **Certified Claims:** The module certifies that antisymmetry alone permits self-loops and therefore fails to imply strict asymmetry, while combining the cycle-exclusion and path-count invariants of **Insufficiency of Antisymmetry** <Ref id="2.2.4" label="§2.2.4" />.
3.  **Scope Boundary:** The certificate operates on abstract directed relations and finite simple-path counts. Real-valued entropy interpretations remain outside this relational Core assembly.

```lean
import QBD.Ch02.L2_2_2_PathologyOfSelfLoops
import QBD.Ch02.L2_2_3_ThermodynamicNullity

namespace QBD.Ch02

/--
THEOREM: Insufficiency of Antisymmetry
Formal counter-model proving that order-theoretic antisymmetry is physically
insufficient: the reflexive equality relation satisfies antisymmetry yet
contains a self-loop, demonstrating that irreflexivity is an independent axiom.
-/
theorem antisymmetry_insufficient :
    ∃ (V : Type) (R : CausalRelation V), IsAntisymmetric V R ∧ ¬ (IsIrreflexive V R) := by
  exact ⟨Bool, Eq, by
    intro u v h_fwd h_rev
    exact h_fwd
  , by
    intro h_irref
    have h_loop : ¬ (true = true) := h_irref true
    exact h_loop rfl
  ⟩

/-- An antisymmetric graph can contain a simple one-edge cycle which contributes no simple open path. -/
theorem insufficiency_of_antisymmetry :
    let E : Bool → Bool → Prop := Eq
    IsAntisymmetric Bool E ∧ ¬ DirectedCausalLink E ∧
    (∃ w : Walk ⟨E⟩ true true, w.IsCycle ∧ w.length = 1) ∧
    (∀ a b p, IsSimple a p →
      (DirectedEdgePath (fun e : Edge Bool => False ∨ e = (true, true)) a b p ↔
        DirectedEdgePath (fun _ => False) a b p)) := by
  exact ⟨fun _ _ eq _ => eq, fun directed => (directed true true rfl).1 rfl,
    self_loop_is_one_cycle ⟨Eq⟩ true rfl, fun a b p simple =>
      self_loop_simple_path_equivalence (fun _ => False) true a b p simple⟩

end QBD.Ch02

#print axioms QBD.Ch02.antisymmetry_insufficient
#print axioms QBD.Ch02.insufficiency_of_antisymmetry
```

**Verification Summary:**

The machine-checked proofs assemble the self-loop pathology and path-count invariance modules to exhibit an antisymmetric reflexive relation that violates strict asymmetry, establishing that antisymmetry is strictly weaker than irreflexive asymmetry. Real-valued entropic interpretations remain outside this discrete assembly. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the assembled claims of **Insufficiency of Antisymmetry** <Ref id="2.2.4" label="§2.2.4" />.

---

### 2.2.Z Implications and Synthesis {#2.2.Z}

:::note[**Antisymmetry**]
:::

Across order theory, combinatorics, and statistical counting, separating conventional antisymmetry (**Insufficiency of Antisymmetry** <Ref id="2.2.1" label="§2.2.1" />) from constructive causal primitives yields a unified formal equivalence eliminating unary loop degeneracy (**Pathology of Self-Loops** <Ref id="2.2.2" label="§2.2.2" />). Order-theoretically, antisymmetry permits coincident-endpoint pairs unconditionally, while topologically every such reflexive pair instantiates an explicit $k=1$ cycle obstructing membership in any DAG. Statistical-mechanically, adjoining a diagonal leaves every simple-path family invariant so that Boltzmann state-space entropy $S(G) = k_B \log \Omega(G)$ exhibits identically zero change on its positive-count domain (**Thermodynamic Nullity** <Ref id="2.2.3" label="§2.2.3" />). Because establishing **Insufficiency of Antisymmetry** <Ref id="2.2.4" label="§2.2.4" /> alongside its Lean 4 kernel witness requires no auxiliary edge labels or graph weights, no parameterization of edge attributes within antisymmetry alone can ever recover irreflexivity without asserting it independently at the axiom interface.

| Edge relation | Antisymmetry | Irreflexivity | Asymmetry |
| :--- | :---: | :---: | :---: |
| Single loop $u\to u$ | Passes | Fails | Fails |
| Both $u\to v$ and $v\to u$, with $u\ne v$ | Fails | Passes | Fails |
| Single edge $u\to v$, with $u\ne v$ | Passes | Passes | Passes |

Tying simple-path multiplicity directly to non-coincident endpoints imposes strict discipline on discrete update accounting across the dual-clock evolution architecture of Chapter 1. Because every link accepted under **Directed Causal Link** <Ref id="2.1.1" label="§2.1.1" /> bridges strictly distinct vertices ($u \ne v$), admitted ledger transitions genuinely extend inter-vertex adjacency rather than executing diagonal gauge mutations that increment logical ticks while preserving the entire simple-path repertoire $\mathcal{P}(G)$. The substrate therefore forbids zero-entropy dynamical stuttering, ensuring that macroscopic statistical irreversibility and emergent transition rates track authentic topological branching rather than reflexive self-updates.

Yet proving strict irreflexivity indispensable settles only the lowest unary boundary of graph structure and leaves open every constraint governing extended connectivity. Eliminating length-$1$ loops and length-$2$ reciprocals still permits directed graphs to assemble arbitrarily long non-local cycles ($L \ge 3$) and duplicate two-hop transmission channels between arbitrary distant pairs. To convert raw asymmetric graphs into sparse, finitely coordinated spatial cells capable of supporting metric geometry, an independent constructive principle is required to govern how paths close into elementary polygons and when alternative short routes must be barred. We now turn to the positive geometric rule and local uniqueness filter that establish elementary spatial quanta.

---

## 2.3 Geometric Constructibility {#2.3}

The immense combinatorial freedom of a raw causal graph presents a severe structural hazard because we must restrict how influence propagates to ensure that the universe builds itself out of coherent and indivisible units. Allowing connections to form randomly across the network generates a topology lacking the stable properties of distance and area required for the emergence of geometry and results in a featureless fog of relations. We must identify a constructive mechanism that weaves the raw threads of causality into a fabric capable of supporting dimensions and converts a chaotic tangle of relations into a structured manifold. Without such a mechanism, we are left with a system that has no defined scale or locality, rendering the emergence of physical laws impossible.

In the absence of a channeling mechanism to govern the formation of new links, the graph naturally devolves into a chaotic tangle where the concepts of near and far fluctuate wildly with every update cycle. This lack of structural discipline prevents the formation of a consistent vacuum and leaves a fluid substrate capable of supporting neither persistent objects nor meaningful spatial dimensions or coordinate systems. Information leaks across arbitrary shortcuts and destroys the locality that is essential for physical laws to operate consistently across different regions of the universe. We must prevent the universe from becoming a small-world network where every point is adjacent to every other point.

We solve this by imposing the axiom of geometric constructibility to mandate that space assembles exclusively through the closure of minimal 3-cycles while simultaneously blocking redundant paths via the principle of unique causality. This positive constraint forces the graph to tessellate into a lattice of fundamental triangular units that effectively defines the pixel of our reality and ensures the universe is constructed from discrete quanta. Coupling this with the negative constraint of path uniqueness ensures that the resulting geometry is both granular and efficient to construct a sparse and dimensional vacuum. This dual approach provides the rigidity necessary for a metric space to emerge from a topological web.

---

### 2.3.1 Definition: Axiom 2 Geometric Constructibility {#2.3.1}

:::tip[**Restriction of Topological Evolution to Geometric Quanta and Unique Paths by Positive and Negative Constraints**]
:::

Let **Geometric Constructibility** constrain candidate edge additions by two distinct requirements.

1. **Elementary closure:** A geometric addition is a return chord $(u,v)$ across a simple directed two-path $v\to w\to u$, creating the elementary directed triangle $v\to w\to u\to v$.
2. **Candidate-relative uniqueness:** The candidate passes PUC precisely when there is no direct edge $(v,u)$ and no other intermediate vertex $x\ne w$ with $v\to x\to u$.

$$
\operatorname{PUC}(G;v,w,u)\ \Longleftrightarrow\
(v,u)\notin E\ \land\
\forall x\ne w,\ \neg\bigl((v,x)\in E\land(x,u)\in E\bigr).
$$

The candidate path itself is not an alternative path. Absence of the proposed chord, irreflexivity, asymmetry, and the causal-admission check remain additional requirements. This is a rule on proposals and their elementary closure, not a theorem that every larger simple cycle in a spatial graph is absent.

**Lean 4 (`QBD.Ch02.Defs`):**

```lean
/-- Exclude a direct bypass and alternative middle vertices. -/
def UniqueTwoPathSupport {V : Type u} (E : V → V → Prop) (v w u : V) : Prop :=
  ¬ E v u ∧ (∀ x, E v x ∧ E x u → x = w)

/-- §2.3.1 Axiom 2. The return chord of this simple two-path passes candidate-relative PUC. -/
def GeometricConstructibility {V : Type u} (G : DiGraph V) (v w u : V) : Prop :=
  G.TwoPath v w u ∧ UniqueTwoPathSupport G.Adj v w u
```

### 2.3.1.1 Commentary: Physics of Constructibility {#2.3.1.1}

:::info[**Physical Intuition Behind Positive Construction and Path Uniqueness Constraints**]
:::

Geometric Constructibility operates as a local structural filter over pre-geometric transformations. By restricting loop closures exclusively to **3-cycles**, the positive clause prevents arbitrary high-dimensional shortcuts across the causal graph. This topological restriction forces elementary spatial area to assemble from indivisible triangular tiles, establishing the foundational discrete lattice required for an emergent **2D** simplicial manifold.

Simultaneously, the negative clause enforces the Principle of Unique Causality by barring redundant return paths of length **2** or less. This negative constraint preserves informational parsimony across local neighborhoods, preventing causal regions from collapsing into hyper-dense shortcut clusters. Together, these complementary rules stabilize the vacuum state, bounding local connectivity and ensuring that spatial distance and locality arise as well-defined properties of the underlying graph substrate.

---

### 2.3.2 Theorem: Geometric Constructibility {#2.3.2}

:::info[**Convergence of Constructible Graph States to Acyclic Unions via Geometric Quanta**]
:::

Let a sequence of reduction states have strictly decreasing natural-number cycle potential at every step. Then the sequence is finite; candidate-relative PUC and elementary triangle closure specify the local addition rule, while strict descent of a particular scheduler is an additional hypothesis (**Axiom 2 Geometric Constructibility** <Ref id="2.3.1" label="§2.3.1" />).

### 2.3.2.1 Commentary: Argument Outline {#2.3.2.1}

:::tip[**Structure of the Geometric Constructibility Argument via Quantum Definition, Sparsity Constraints, and Potential Metrics**]
:::

The proof proceeds via Direct Construction, separating the generative capacity of the graph from its restrictive bounds to establish a well-founded metric topology.

```text
• 2.3.2 Theorem Geometric Constructibility  [by construction]
│
├── 2.3.3 Lemma: Geometric Quantum
│   ├── 2.3.3.1 Proof: Geometric Quantum
│   ├── 2.3.3.2 Validation: Lean 4 Core
│   ├── 2.3.3.3 Diagram: Loop Hierarchy
│   └── 2.3.3.4 Commentary: Necessity of Three
│
├── 2.3.4 Lemma: Principle of Unique Causality (PUC)
│   ├── 2.3.4.1 Proof: Principle of Unique Causality (PUC)
│   ├── 2.3.4.2 Validation: Lean 4 Core
│   ├── 2.3.4.3 Diagram: Principle of Unique Causality
│   └── 2.3.4.4 Commentary: Operational Implementation and No-Cloning
│
├── 2.3.5 Lemma: Lexicographic Potential
│   ├── 2.3.5.1 Proof: Lexicographic Potential
│   ├── 2.3.5.2 Validation: Lean 4 Core
│   └── 2.3.5.3 Commentary: Descent to Simplicity
│
├── 2.3.6 Lemma: Well-Foundedness
│   ├── 2.3.6.1 Proof: Well-Foundedness
│   ├── 2.3.6.2 Validation: Lean 4 Core
│   └── 2.3.6.3 Commentary: Causal Well-Foundedness
│
└── 2.3.7 Proof: Geometric Constructibility
    └── 2.3.7.1 Validation: Lean 4 Core
```

---

### 2.3.3 Lemma: Geometric Quantum {#2.3.3}

:::info[**Minimal Closed Cycle Compatible by the Causal Primitive**]
:::

Let the Geometric Quantum $\gamma$ denote the subgraph induced by the ordered triplet of vertices $(u, v, w)$ such that the edge set contains exactly $\{(u, v), (v, w), (w, u)\}$. Then this structure constitutes the minimal closed cycle compatible with the **Directed Causal Link** <Ref id="2.1.1" label="§2.1.1" />, excluding cycles of length 1 and 2, and the set of all $\gamma \subset G$ constitutes the basis for emergent spatial area.

### 2.3.3.1 Proof: Geometric Quantum {#2.3.3.1}

:::tip[**Derivation of the Minimal Stable Cycle Length via Elimination of Forbidden Lower Orders**]
:::

**I. Positive Cycle Lengths**

Let a closed simple directed cycle have length $L\ge1$ (**Cycle** <Ref id="1.2.6" label="§1.2.6" />). The causal-link conditions required here are

$$
\forall x,\ (x,x)\notin E,\qquad
\forall x,y,\ (x,y)\in E\ \Longrightarrow\ (y,x)\notin E
$$

(**Directed Causal Link** <Ref id="2.1.1" label="§2.1.1" />).

**II. Exclusion of Lengths One and Two**

For $L=1$, closure and the edge condition give

$$
v_1=v_0,\qquad (v_0,v_1)=(v_0,v_0)\in E,
$$

contradicting irreflexivity. For $L=2$, simplicity gives $v_0\ne v_1$ and closure gives $v_2=v_0$. The two cycle edges are

$$
(v_0,v_1)\in E,\qquad(v_1,v_2)=(v_1,v_0)\in E,
$$

contradicting asymmetry. Therefore every cycle compatible with these two conditions has $L\ge3$.

**III. Explicit Compatible Length-Three Model**

For three pairwise distinct vertices $u,v,w$, the length-three witness has the following vertex and edge sets.

$$
V_\gamma=\{u,v,w\},\qquad
E_\gamma=\{(u,v),(v,w),(w,u)\}.
$$

Each outgoing set is a singleton, so the complete two-edge path family is

$$
\operatorname{Out}(u)=\{v\},\quad\operatorname{Out}(v)=\{w\},\quad
\operatorname{Out}(w)=\{u\},\qquad
\mathcal P_2=\{(u,v,w),(v,w,u),(w,u,v)\}.
$$

The endpoint inequalities $u\ne v$, $v\ne w$, $w\ne u$ exclude each possible self-loop. Reversing the three edges gives

$$
E_\gamma^{-1}=\{(v,u),(w,v),(u,w)\},\qquad
E_\gamma\cap E_\gamma^{-1}=\varnothing.
$$

The intersection is empty because equality of any ordered pair in the two lists would identify two of the three distinct vertices. Thus all irreflexivity and asymmetry conditions hold. The sequence

$$
u\to v\to w\to u
$$

has three edges and supplies a compatible cycle. Combining existence at three with exclusion below three yields

$$
\boxed{L_{min}=3\quad\text{under the causal-link conditions}.}
$$

**IV. Geometric Designation**

The geometric designation of this minimal cycle as an elementary area unit is supplied by the positive-construction clause (**Axiom 2 Geometric Constructibility** <Ref id="2.3.1" label="§2.3.1" />). Consequently the designated elementary area supports are precisely the copies of the specified $\gamma$; the preceding count establishes their minimal cycle length under the causal primitive.

Q.E.D.

### 2.3.3.2 Type-Theoretic Validation via Lean 4 Core {#2.3.3.2}

:::note[**Lean 4 Encoding of Geometric Quantum via Minimum Simple-Cycle Length**]
:::

Type-theoretic certification of the minimal cycle length and triangle attainment established in **Geometric Quantum** <Ref id="2.3.3" label="§2.3.3" /> proceeds via the following verification strategy:

1.  **Model:** Directed graphs satisfying irreflexivity and asymmetry, simple directed cycles, and an explicit three-vertex directed triangle witness represent minimal closed spatial motifs.
2.  **Certified Claims:** The module certifies that simple directed cycles of length one and two are impossible under **Axiom 1 Directed Causal Link** <Ref id="2.1.1" label="§2.1.1" />, that every simple cycle has length at least three, and that a directed three-cycle attains this minimum in **Geometric Quantum** <Ref id="2.3.3.1" label="§2.3.3.1" />.
3.  **Scope Boundary:** The bound applies to directed simple cycles under irreflexivity and asymmetry. Emergent area calibration and continuum geometric interpretations remain outside this graph-theoretic certificate.

```lean
import QBD.Ch02.Defs

namespace QBD.Ch02

universe u

variable {V : Type u}

def triangleEdges (v w : Fin 3) : Prop :=
  (v = 0 ∧ w = 1) ∨ (v = 1 ∧ w = 2) ∨ (v = 2 ∧ w = 0)

-- Counting edges of a vertex sequence.
/-- A walk built from a starting vertex contributes one edge per later vertex. -/
private theorem edgesFrom_length (start : V) (rest : List V) :
    (edgesFrom start rest).length = rest.length := by
  induction rest generalizing start with
  | nil => rfl
  | cons next rest ih => simp [edgesFrom, ih]

-- Cycle length in the closing-edge representation.
/-- The number of recorded vertices equals the edge count, including the closing edge. -/
theorem cycle_edges_length (vertices : List V) : (cycleEdges vertices).length = vertices.length := by
  cases vertices <;> simp [cycleEdges, edgesFrom_length]

-- Exclusion of a one-edge simple cycle.
/-- The only edge of a one-vertex cycle is the self-loop forbidden by irreflexivity. -/
theorem no_simple_cycle_length_one {E : V → V → Prop} (axiom1 : DirectedCausalLink E)
    {vertices : List V} (cycle : IsSimpleCycle (fun e => E e.1 e.2) vertices) : vertices.length ≠ 1 := by
  intro length
  rcases vertices with _ | ⟨v, _ | ⟨w, rest⟩⟩
  · simp at length
  · exact (axiom1 v v (cycle.2.2 (v, v) (by simp [cycleEdges, edgesFrom]))).1 rfl
  · simp at length

-- Exclusion of a two-edge simple cycle.
/-- Traversing the two edges would give an edge and its reverse, forbidden by asymmetry. -/
theorem no_simple_cycle_length_two {E : V → V → Prop} (axiom1 : DirectedCausalLink E)
    {vertices : List V} (cycle : IsSimpleCycle (fun e => E e.1 e.2) vertices) : vertices.length ≠ 2 := by
  intro length
  rcases vertices with _ | ⟨v, _ | ⟨w, _ | ⟨x, rest⟩⟩⟩
  · simp at length
  · simp at length
  · exact (axiom1 v w (cycle.2.2 (v, w) (by simp [cycleEdges, edgesFrom]))).2
      (cycle.2.2 (w, v) (by simp [cycleEdges, edgesFrom]))
  · simp at length

-- Universal lower bound on compatible simple-cycle length.
/-- Positive cycle length and the two local exclusions force at least three edges. -/
theorem simple_cycle_length_ge_three {E : V → V → Prop} (axiom1 : DirectedCausalLink E)
    {vertices : List V} (cycle : IsSimpleCycle (fun e => E e.1 e.2) vertices) : 3 ≤ vertices.length := by
  have positive := List.length_pos_iff.mpr cycle.1
  have notOne := no_simple_cycle_length_one axiom1 cycle
  have notTwo := no_simple_cycle_length_two axiom1 cycle
  omega

-- The lower bound is attained by the geometric quantum.
/-- The three cyclic orientations obey Axiom 1 and close the simple cycle 0, 1, 2. -/
theorem geometric_quantum_attains_minimum :
    DirectedCausalLink triangleEdges ∧ IsSimpleCycle (fun e => triangleEdges e.1 e.2) [0, 1, 2] ∧
      (cycleEdges ([0, 1, 2] : List (Fin 3))).length = 3 := by
  have directed (v w : Fin 3) : triangleEdges v w → v ≠ w ∧ ¬ triangleEdges w v := by
    rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> (unfold triangleEdges; decide)
  refine ⟨directed,
    ⟨by decide, by decide, ?_⟩, rfl⟩
  intro e member
  have listed : e = (0, 1) ∨ e = (1, 2) ∨ e = (2, 0) := by
    simpa [cycleEdges, edgesFrom] using member
  rcases listed with rfl | rfl | rfl <;> (unfold triangleEdges; decide)

end QBD.Ch02

#print axioms QBD.Ch02.simple_cycle_length_ge_three
#print axioms QBD.Ch02.geometric_quantum_attains_minimum
```

**Verification Summary:**

The machine-checked proofs establish that irreflexivity excludes length-one cycles, asymmetry excludes length-two cycles, every simple directed cycle has length at least three, and a concrete three-vertex triangle attains this lower bound. Continuum area interpretations remain outside this combinatorial formalization. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the minimal-cycle claims of **Geometric Quantum** <Ref id="2.3.3" label="§2.3.3" />.

### 2.3.3.3 Diagram: Loop Hierarchy {#2.3.3.3}

:::note[**Hierarchy of Causal Closures illustrating the Transition from Forbidden to Permitted Structures**]
:::

```text
      1. THE SELF-LOOP (Length 1)
         [ u ]--<--+       STATUS: FORBIDDEN (Axiom 1)
         |_________|       Reason: Violation of Irreflexivity.

      2. THE FEEDBACK (Length 2)
         [ u ] ------> [ v ]
         [ u ] <------ [ v ]
                           STATUS: FORBIDDEN (Axiom 1 / Asymmetry)
                           Reason: Instantaneous Mutual Causality.

      3. THE CLOSURE (Length 3)
            [ v ]
            /   \          STATUS: PERMITTED (Axiom 2)
           /     \         Reason: Smallest structure permitting
        [ u ]-----[ w ]    feedback without simultaneity.
                           "The Geometric Quantum"
```

### 2.3.3.4 Commentary: Necessity of Three {#2.3.3.4}

:::info[**Identification of the 3-Cycle as the First Stable Closure permitting Feedback without Simultaneity**]
:::

The integer $3$ represents the fundamental topological limit for causal closure. It constitutes the first structure capable of closing a causal loop without violating the logical constraints of time and causality. This mirrors the findings of <Cite id="A.7" label="(Ambjørn, Jurkiewicz, & Loll, 2005)" /> in Causal Dynamical Triangulations (CDT), where spacetime is constructed from simplicial building blocks (triangles in 2D, tetrahedra in 3D) that respect a strict causal foliation. In both QBD and CDT, the triangle is not just a shape but the atom of geometry, the minimal unit required to define an "interior" and thus generate manifold-like properties from discrete data.

Structures of length $1$ and $2$ imply logical contradictions within a directed causal framework. As established, the self-loop (length $1$) implies self-creation: a violation of the causal demand for antecedence. The feedback loop (length $2$) implies simultaneity: if $A$ causes $B$ and $B$ causes $A$, the temporal interval between them vanishes, collapsing them into a single event. The $3$-cycle, however, permits feedback (a return to the origin) while preserving local directionality. In the sequence $A \to B \to C \to A$, event $A$ precedes $B$, $B$ precedes $C$, and $C$ precedes $A$. Locally, every link maintains a strict forward orientation in logical time. The paradox of the loop is distributed across three events, creating a structure possessing an "interior" or area rather than a singularity. The triangle functions as the unique topological solution to the problem of creating a closed structure (a persistent object) from directed arrows of influence. Importantly, this spatial directed 3-cycle ($A \to B \to C \to A$) is a structural motif within the Spatial State Graph $G_t$ representing spatial adjacency and area. Because the timeline of global physical updates is governed by a strict Causal Poset of Events, the spatial loop does not constitute a chronological loop of events (**Monotonicity of History** <Ref id="1.4.5" label="§1.4.5" />). Consequently, spatial triangles form while the history remains a strict Directed Acyclic Graph (DAG) under **Acyclic Effective Causality** <Ref id="2.7.1" label="§2.7.1" />.

Minimality here is relative to irreflexivity and asymmetry of the directed causal primitive. It does not make the triangle a directed acyclic graph, nor does it certify a particular insertion against every additional legality check. Assigning an area to the three-edge support is the geometric axiom's designation. The combinatorial proof establishes the smallest cycle length admitted by the two local link conditions, leaving the consistency of the complete rewrite grammar to its separate checks.

---

### 2.3.4 Lemma: Principle of Unique Causality (PUC) {#2.3.4}

:::info[**Prohibition of Causal Redundancy via Path Set Sparsity**]
:::

Let $v\to w\to u$ be a simple directed two-path and let $\Pi_{\ell\le2}(v,u)$ contain all simple directed paths of length one or two from $v$ to $u$. Then the candidate passes PUC if and only if $|\Pi_{\ell\le2}(v,u)|=1$, with the sole path $v\to w\to u$ (**Axiom 2 Geometric Constructibility** <Ref id="2.3.1" label="§2.3.1" />).

### 2.3.4.1 Proof: Principle of Unique Causality (PUC) {#2.3.4.1}

:::tip[**Derivation of Path Uniqueness from the Principle of Informational Parsimony**]
:::

**I. Complete Short-Path Classification**

The construction uses candidate-relative geometric admission (**Axiom 2 Geometric Constructibility** <Ref id="2.3.1" label="§2.3.1" />).

For distinct $v,u$, every simple path of length at most two has exactly one of the forms

$$
(v,u),\qquad(v,x,u)\quad(x\notin\{v,u\}).
$$

The first exists exactly when $(v,u)\in E$. The second exists exactly when $(v,x),(x,u)\in E$. Different intermediate vertices give different vertex sequences.

**II. Cardinality Decomposition**

Put $M(v,u)=\{x\notin\{v,u\}:(v,x),(x,u)\in E\}$. The two path classes are disjoint, so

$$
|\Pi_{\ell\le2}(v,u)|=\mathbf1_{(v,u)\in E}+|M(v,u)|.
$$

The candidate supplies $w\in M(v,u)$ and hence $|M(v,u)|\ge1$.

**III. Both Implications**

If PUC holds (**Principle of Unique Causality (PUC)** <Ref id="2.3.4" label="§2.3.4" />), its first clause gives $\mathbf1_{(v,u)\in E}=0$ and its uniqueness clause gives $M(v,u)\subseteq\{w\}$. Together with $w\in M(v,u)$,

$$
M(v,u)=\{w\},\qquad |\Pi_{\ell\le2}(v,u)|=0+1=1.
$$

Conversely, suppose $|\Pi_{\ell\le2}(v,u)|=1$. The candidate gives $w\in M(v,u)$, so

$$
\begin{aligned}
(v,u)\in E&\Longrightarrow |\Pi_{\ell\le2}(v,u)|=1+|M(v,u)|\ge2,\\
x\in M(v,u)\setminus\{w\}&\Longrightarrow
|\Pi_{\ell\le2}(v,u)|\ge |M(v,u)|\ge|\{w,x\}|=2.
\end{aligned}
$$

Thus $(v,u)\notin E$ and $M(v,u)=\{w\}$. These are the two PUC clauses.

**IV. Conclusion**

$$
\boxed{\operatorname{PUC}(G;v,w,u)\Longleftrightarrow
\Pi_{\ell\le2}(v,u)=\{(v,w,u)\}.}
$$

Q.E.D.

### 2.3.4.2 Type-Theoretic Validation via Lean 4 Core {#2.3.4.2}

:::note[**Lean 4 Encoding of Principle of Unique Causality via Short-Path Cardinality and Unique Triangle Closure**]
:::

Type-theoretic certification of the unique-support characterization and unique directed-triangle closure established in **Principle of Unique Causality (PUC)** <Ref id="2.3.4" label="§2.3.4" /> proceeds via the following verification strategy:

1.  **Model:** Finite directed graphs, middle-vertex neighbor lists, candidate-relative unique two-path support predicates, and single-edge chord insertions represent local geometric constructibility.
2.  **Certified Claims:** The module certifies the equivalence between candidate-relative unique support and having exactly one short path of length at most two between the endpoints, proves uniqueness of the mediating vertex, and certifies that geometric closure creates a unique directed three-cycle on the inserted chord in **Principle of Unique Causality (PUC)** <Ref id="2.3.4.1" label="§2.3.4.1" />.
3.  **Scope Boundary:** The certificate checks the local candidate-relative predicate and unique triangle closure on a frozen snapshot. Global cycle absence and dynamical proposal weights remain outside this local structural check.

```lean
import QBD.Ch02.Defs

namespace QBD.Ch02

universe u

variable {V : Type u}

variable {n : Nat}

-- Filter the finite vertex set to the intermediate vertices of simple two-edge paths.
def middleVertices (E : Fin n → Fin n → Prop) [DecidableRel E] (v u : Fin n) : List (Fin n) :=
  (List.finRange n).filter (fun x => decide (x ≠ v ∧ x ≠ u ∧ E v x ∧ E x u))

-- List the direct path first when present, followed by one path per intermediate vertex.
def shortPaths (E : Fin n → Fin n → Prop) [DecidableRel E] (v u : Fin n) : List (List (Fin n)) :=
  if v = u then [] else
    (if E v u then [[v, u]] else []) ++ (middleVertices E v u).map (fun x => [v, x, u])

-- Exact membership in the list of possible middle vertices.
/-- Enumeration retains exactly the nonendpoint vertices with both directed support edges. -/
theorem mem_middleVertices {E : Fin n → Fin n → Prop} [DecidableRel E] {v u x : Fin n} :
    x ∈ middleVertices E v u ↔ x ≠ v ∧ x ≠ u ∧ E v x ∧ E x u := by
  simp only [middleVertices, List.mem_filter, decide_eq_true_eq]
  exact ⟨And.right, fun support => ⟨List.mem_finRange x, support⟩⟩

-- Complete classification of the short-path list.
/-- For distinct endpoints the only paths are the direct edge and the two-edge paths
through a different vertex with both support edges. -/
theorem mem_shortPaths {E : Fin n → Fin n → Prop} [DecidableRel E]
    {v u : Fin n} (distinct : v ≠ u) {p : List (Fin n)} :
    p ∈ shortPaths E v u ↔ (E v u ∧ p = [v, u]) ∨
      ∃ x, x ≠ v ∧ x ≠ u ∧ E v x ∧ E x u ∧ p = [v, x, u] := by
  simp only [shortPaths, ite_eq_right distinct, List.mem_append, List.mem_map, mem_middleVertices]
  constructor
  · rintro (direct | ⟨x, support, eq⟩)
    · by_cases edge : E v u
      · exact Or.inl ⟨edge, by simpa [edge] using direct⟩
      · simp [edge] at direct
    · exact Or.inr ⟨x, support.1, support.2.1, support.2.2.1, support.2.2.2, eq.symm⟩
  · rintro (⟨edge, rfl⟩ | ⟨x, fromStart, fromEnd, first, second, rfl⟩)
    · exact Or.inl (by simp [edge])
    · exact Or.inr ⟨x, ⟨fromStart, fromEnd, first, second⟩, rfl⟩

-- Cardinality of the short-path list.
/-- The direct edge contributes zero or one path, and each admissible middle contributes one. -/
theorem short_paths_cardinality {E : Fin n → Fin n → Prop} [DecidableRel E]
    {v u : Fin n} (distinct : v ≠ u) :
    (shortPaths E v u).length = (if E v u then 1 else 0) + (middleVertices E v u).length := by
  simp only [shortPaths, ite_eq_right distinct, List.length_append, List.length_map]
  split <;> rfl

-- Uniqueness of enumerated middle vertices.
/-- Filtering the duplicate-free vertex enumeration preserves the absence of duplicates. -/
private theorem middle_vertices_nodup (E : Fin n → Fin n → Prop) [DecidableRel E] (v u : Fin n) :
    (middleVertices E v u).Nodup :=
  (List.nodup_finRange n).filter _

-- The short-path representation is duplicate-free.
/-- Distinct intermediate vertices give distinct lists, and the direct path
has a different length from every two-edge path. -/
theorem short_paths_nodup (E : Fin n → Fin n → Prop) [DecidableRel E] (v u : Fin n) :
    (shortPaths E v u).Nodup := by
  by_cases distinct : v = u
  · simp [shortPaths, distinct]
  · have twoEdge : ((middleVertices E v u).map (fun x => [v, x, u])).Nodup :=
      List.pairwise_map.mpr ((middle_vertices_nodup E v u).imp (fun ne eq =>
        ne (List.cons.inj (List.cons.inj eq).2).1))
    by_cases direct : E v u
    · simp only [shortPaths, ite_eq_right distinct, ite_eq_left direct, List.singleton_append,
        List.nodup_cons]
      refine ⟨?_, twoEdge⟩
      intro member
      obtain ⟨x, _, eq⟩ := List.mem_map.mp member
      have len := congrArg List.length eq
      simp at len
    · simpa [shortPaths, distinct, direct] using twoEdge

-- A list of length one equals the singleton of any member.
/-- Membership fixes the unique element once the length fixes the list shape. -/
private theorem singleton_of_length_one {l : List V} {p : V} (length : l.length = 1)
    (member : p ∈ l) : l = [p] := by
  rcases l with _ | ⟨first, _ | ⟨second, rest⟩⟩
  · simp at length
  · have eq : p = first := List.mem_singleton.mp member
    subst first
    rfl
  · simp at length

-- PUC is exactly the short-path count of one.
/-- The candidate supplies one two-edge path. PUC excludes both a direct edge
and any other middle vertex, and the count of one enforces both exclusions. -/
theorem puc_iff_short_paths_cardinality {E : Fin n → Fin n → Prop} [DecidableRel E]
    {v w u : Fin n} (distinct : ThreeDistinct v w u) (first : E v w) (second : E w u) :
    IsCompliant2Path E v w u ↔ (shortPaths E v u).length = 1 := by
  obtain ⟨vw, vu, wu⟩ := distinct
  have inMiddle : w ∈ middleVertices E v u :=
    mem_middleVertices.mpr ⟨vw.symm, wu, first, second⟩
  have candidate : [v, w, u] ∈ shortPaths E v u :=
    (mem_shortPaths vu).mpr (Or.inr ⟨w, vw.symm, wu, first, second, rfl⟩)
  constructor
  · intro compliant
    have contained : middleVertices E v u ⊆ [w] := by
      intro x hx
      obtain ⟨_, _, into, out⟩ := mem_middleVertices.mp hx
      exact List.mem_singleton.mpr (compliant.2.2.2 x ⟨into, out⟩)
    have upper := (middle_vertices_nodup E v u).length_le_of_subset contained
    have lower := List.length_pos_iff.mpr (List.ne_nil_of_mem inMiddle)
    rw [short_paths_cardinality vu, ite_eq_right compliant.2.2.1]
    simp only [List.length_singleton] at upper
    omega
  · intro count
    have only := singleton_of_length_one count candidate
    have noDirect : ¬ E v u := by
      intro edge
      have direct : [v, u] ∈ shortPaths E v u := (mem_shortPaths vu).mpr (Or.inl ⟨edge, rfl⟩)
      rw [only] at direct
      have len := congrArg List.length (List.mem_singleton.mp direct)
      simp at len
    refine ⟨first, second, noDirect, fun x support => ?_⟩
    have xv : x ≠ v := fun eq => noDirect (eq ▸ support.2)
    have xu : x ≠ u := fun eq => noDirect (eq ▸ support.1)
    have member : [v, x, u] ∈ shortPaths E v u :=
      (mem_shortPaths vu).mpr (Or.inr ⟨x, xv, xu, support.1, support.2, rfl⟩)
    rw [only] at member
    exact (List.cons.inj (List.cons.inj (List.mem_singleton.mp member)).2).1

-- PUC identifies the sole short path.
/-- Whenever the count is one, the candidate is its unique member, so PUC
is also equivalent to having exactly the singleton list of the specified support. -/
theorem puc_iff_short_paths_singleton {E : Fin n → Fin n → Prop} [DecidableRel E]
    {v w u : Fin n} (distinct : ThreeDistinct v w u) (first : E v w) (second : E w u) :
    IsCompliant2Path E v w u ↔ shortPaths E v u = [[v, w, u]] := by
  rw [puc_iff_short_paths_cardinality distinct first second]
  constructor
  · intro count
    apply singleton_of_length_one count
    exact (mem_shortPaths distinct.2.1).mpr
      (Or.inr ⟨w, distinct.1.symm, distinct.2.2, first, second, rfl⟩)
  · intro only
    rw [only]
    rfl

/--
THEOREM 3: PUC Precludes Alternative Intermediate Nodes
Proves that under the Principle of Unique Causality, no alternative intermediate node z ≠ w
can form a 2-path from u to v, certifying that 2-path routing channels are unique.
-/
theorem puc_precludes_alternative_intermediate :
    ∀ (R : (V → V → Prop)) (u w v : V),
    IsCompliant2Path R u w v →
    ∀ z : V, R u z → R z v → z = w := by
  intro R u w v h_puc z h_uz h_zv
  exact h_puc.2.2.2 z ⟨h_uz, h_zv⟩

/-- An admissible geometric support becomes a directed triangle when its return chord is added. -/
theorem geometric_closure_triangle {V : Type u} {G : DiGraph V} {v w u : V}
    (admitted : GeometricConstructibility G v w u) :
    (DiGraph.mk (fun a b => G.Adj a b ∨ (a, b) = (u, v))).ThreeCycle v w u := by
  obtain ⟨⟨vw, wu, vu, first, second⟩, _⟩ := admitted
  exact ⟨⟨vw, wu, vu, Or.inl first, Or.inl second⟩, Or.inr rfl⟩

/-- The return edge closes the admitted triangle, whose two original edges have unique support. -/
theorem geometric_closure_unique_triangle {G : DiGraph V} {v w u : V}
    (admitted : GeometricConstructibility G v w u) :
    let G' := DiGraph.mk (fun a b => G.Adj a b ∨ (a, b) = (u, v))
    G'.ThreeCycle v w u ∧ ¬ G.Adj v u ∧
      (∀ z, G.TwoPath v z u → z = w) ∧
      (DirectedCausalLink G.Adj → ∀ z, G.Adj v z ∧ G.Adj z u → z = w) :=
  ⟨geometric_closure_triangle admitted, admitted.2.1,
    fun z path => admitted.2.2 z path.2.2.2, fun _ => admitted.2.2⟩

end QBD.Ch02

#print axioms QBD.Ch02.puc_iff_short_paths_cardinality
#print axioms QBD.Ch02.puc_iff_short_paths_singleton
#print axioms QBD.Ch02.puc_precludes_alternative_intermediate
#print axioms QBD.Ch02.geometric_closure_triangle
#print axioms QBD.Ch02.geometric_closure_unique_triangle
```

**Verification Summary:**

The machine-checked proofs establish equivalence between candidate-relative unique two-path support and singleton short-path cardinality, uniquely identify the mediating vertex, and certify that geometric chord closure produces a unique directed triangle. Global topology and dynamical selection probabilities remain outside this local formalization. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the logical claims of **Principle of Unique Causality (PUC)** <Ref id="2.3.4" label="§2.3.4" />.

### 2.3.4.3 Diagram: Principle of Unique Causality {#2.3.4.3}

:::note[**Visualization of Return-Chord Admission via a Unique Supporting Two-Path**]
:::

```text
+-----------------------------------------------------------------------+
|              PRINCIPLE OF UNIQUE CAUSALITY (PUC) FILTER               |
|          "Nature does not build two roads to the same house"          |
+-----------------------------------------------------------------------+

   EXISTING STATE:
   Information flows from U to V via W.
   Length(Path) = 2.

          (W)
         ^   \
        /     \
       /       v
     (U)       (V)

   PROPOSED UPDATE:
   Add return chord e_new = (V, U).

          (W)
         ^   \
        /     \
       /       v
     (U)<------(V)
         e_new

   ALGORITHMIC CHECK:
   1. Count frozen paths from U to V of length 1 or 2.
   2. Result: one path, U->W->V.
   3. Action: PASS the PUC check.

   STATUS: UNIQUE SUPPORT.
```

### 2.3.4.4 Commentary: Operational Implementation and No-Cloning {#2.3.4.4}

:::info[**Operational Query of PUC via Supporting Path Uniqueness**]
:::

The Principle of Unique Causality (PUC) restricts edge addition to prevent local causal redundancy across the relational network. The operationalization of this check queries the forward star of vertex $v$ to verify that the proposed closure $(u, v)$ does not duplicate an existing path of length $\ell \le 2$ in $O(\text{deg}(v))$ time, ensuring strict computational scalability across large graph volumes:

```python
def is_permissible(G: nx.DiGraph, v: int, w: int, u: int) -> bool:
    """
    Checks if adding edge (u, v) to close candidate 2-path v -> w -> u satisfies PUC.
    Constraint: No direct edge (v, u) and no alternative 2-path v -> x -> u (x != w).
    """
    # 1. Check for Direct Path (Length 1)
    if G.has_edge(v, u):
        # Forbidden: Cloning a direct link
        return False

    # 2. Check for Alternative 2-Paths (Length 2)
    # Scan neighbors of v to see if any connect to u (other than w)
    for x in G.successors(v):
        if x != w and G.has_edge(x, u):
            # Forbidden: Cloning an existing 2-path
            return False

    # 3. Path is Unique
    return True
```

From a physical standpoint, the PUC acts as a topological analog of the quantum no-cloning theorem within the discrete substrate. Quantum no-cloning excludes a universal copying operation for arbitrary unknown quantum states by linear quantum evolution <Cite id="A.149" label="(Wootters & Zurek, 1982)" />. The PUC applies to directed paths on a frozen graph. In Quantum Braid Dynamics, a directed path represents an irreducible trajectory of causal information transmission. The existence of the mediated **2-path** $v \to w \to u$ indicates that the state of $v$ influences $u$ specifically through the intermediate event $w$. Instantiating a secondary concurrent channel between the same endpoint pair would duplicate this causal dependency, introducing routing ambiguity at the candidate site.

Crucially, this uniqueness constraint operates under a strictly local path-length cutoff ($\ell \le 2$). Longer paths are outside the candidate's uniqueness test. While the PUC ensures a unique supporting route at the candidate site, global consistency must be policed by the stronger transitive constraint of **Acyclic Effective Causality** <Ref id="2.7.1" label="§2.7.1" />.

---

### 2.3.5 Lemma: Lexicographic Potential {#2.3.5}

:::info[**Quantification of Topological Complexity via Cycle Ordering**]
:::

Let the **Lexicographic Potential** $\Phi(G)$ be the ordered pair $(L_{\max}, N_{L_{\max}})$ mapping a finite graph $G$ to the state space $\mathcal{P} = \mathbb{N} \times \mathbb{N}$ ordered lexicographically. The relation $<$ on $\mathcal{P}$ constitutes a strict order satisfying irreflexivity, asymmetry, and transitivity.

### 2.3.5.1 Proof: Lexicographic Potential {#2.3.5.1}

:::tip[**Verification of the Strict Ordering Properties of the Lexicographic Product through Lexicographic Potential**]
:::

**I. Lexicographic Relation**

For $x=(a,b)$ and $y=(c,d)$ in $\mathbb N_0^2$, define

$$
x<_{lex}y\quad\Longleftrightarrow\quad
(a<c)\ \lor\ (a=c\ \land\ b<d)
$$

(**Lexicographic Potential** <Ref id="2.3.5" label="§2.3.5" />). For finite cycle sets, the potential coordinates $L_{max}$ and $N_{L_{max}}$ are natural numbers; the argument applies to all pairs in the codomain (**Cycle** <Ref id="1.2.6" label="§1.2.6" />).

**II. Irreflexivity and Asymmetry**

Substitution of $x=y$ gives

$$
x<_{lex}x\quad\Longleftrightarrow\quad
(a<a)\lor(a=a\land b<b),
$$

whose two alternatives are both false. Now suppose $x<_{lex}y$. If $a<c$, then both $c<a$ and $c=a$ are false, excluding both alternatives of $y<_{lex}x$. If $a=c$ and $b<d$, then $c<a$ is false and $d<b$ is false, again excluding both alternatives. Hence

$$
x<_{lex}y\ \Longrightarrow\ \neg(y<_{lex}x).
$$

**III. All Four Transitivity Cases**

Let $z=(e,f)$ and suppose $x<_{lex}y<_{lex}z$. Distributivity gives

$$
\begin{aligned}
&[(a<c)\lor(a=c\land b<d)]\land[(c<e)\lor(c=e\land d<f)]\\
&\quad\Longleftrightarrow (a<c\land c<e)\lor(a<c\land c=e\land d<f)\\
&\qquad{}\lor(a=c\land b<d\land c<e)\lor(a=c\land b<d\land c=e\land d<f).
\end{aligned}
$$

The comparisons in each disjunct give the following consequences.

$$
\begin{array}{c|c|c}
x<_{lex}y&y<_{lex}z&\text{consequence}\\\hline
a<c&c<e&a<e\\
a<c&c=e,\ d<f&a<c=e\ \Longrightarrow\ a<e\\
a=c,\ b<d&c<e&a=c<e\\
a=c,\ b<d&c=e,\ d<f&a=e,\ b<d<f
\end{array}
$$

The first three cases give the first alternative of $x<_{lex}z$. The last gives its second alternative, since $b<f$. Thus

$$
\boxed{\neg(x<_{lex}x),\qquad
x<_{lex}y\Rightarrow\neg(y<_{lex}x),\qquad
x<_{lex}y<_{lex}z\Rightarrow x<_{lex}z.}
$$

Q.E.D.

### 2.3.5.2 Type-Theoretic Validation via Lean 4 Core {#2.3.5.2}

:::note[**Lean 4 Encoding of Lexicographic Potential via Order Admissibility**]
:::

Type-theoretic certification of the lexicographic descent criterion established in **Lexicographic Potential** <Ref id="2.3.5" label="§2.3.5" /> proceeds via the following verification strategy:

1.  **Model:** Natural-number pairs recording maximal cycle length and maximal-cycle multiplicity, equipped with the strict lexicographic order, represent the termination potential.
2.  **Certified Claims:** The module certifies that either strictly decreasing maximal cycle length or preserving maximal cycle length while strictly decreasing its multiplicity yields strict lexicographic descent in **Lexicographic Potential** <Ref id="2.3.5.1" label="§2.3.5.1" />.
3.  **Scope Boundary:** The certificate verifies the order-theoretic descent criterion on abstract potential pairs. Linking concrete graph rewrites to strict descent is delegated to the cycle-reduction modules.

```lean
import QBD.Ch02.Defs

namespace QBD.Ch02

variable {n : Nat} {V : Type}

-- A simple cycle starts at its least vertex, so cyclic rotations are counted once.
def IsCanonicalCycle (cycle : List (Fin n)) : Prop :=
  cycle.Nodup ∧ ∃ start rest, cycle = start :: rest ∧ ∀ v ∈ rest, start.val ≤ v.val

-- Check simplicity and the canonical starting vertex on the finite list.
def simpleCycleCheck (cycle : List (Fin n)) : Bool :=
  decide cycle.Nodup && match cycle with
    | [] => false
    | start :: rest => rest.all (fun v => decide (start.val ≤ v.val))

-- Include the closing edge by taking successor indices modulo the cycle length.
def indexedCycleEdges (cycle : List V) : List (Edge V) :=
  List.ofFn fun i : Fin cycle.length =>
    (cycle[i.val], cycle[(i.val + 1) % cycle.length]'(Nat.mod_lt _ (Nat.zero_lt_of_lt i.isLt)))

-- The finite catalog enumerates all canonical simple cycles on the fixed vertex set.
def cycleCatalog (n : Nat) : List (List (Fin n)) :=
  (boundedLists (List.finRange n) n).filter simpleCycleCheck

-- Detect whether a cycle uses a particular edge.
def usesEdge (e : Edge (Fin n)) (cycle : List (Fin n)) : Bool :=
  decide (e ∈ indexedCycleEdges cycle)

-- A cycle is active exactly when all of its edges are present.
def activeCycles (edges : List (Edge (Fin n))) : List (List (Fin n)) :=
  (cycleCatalog n).filter (fun cycle => (indexedCycleEdges cycle).all (fun e => decide (e ∈ edges)))

-- Restrict the active cycles to one length.
def cyclesAt (edges : List (Edge (Fin n))) (length : Nat) : List (List (Fin n)) :=
  (activeCycles edges).filter (fun cycle => decide (cycle.length = length))

-- The longest active simple-cycle length is zero on an empty cycle list.
def longestCycle (edges : List (Edge (Fin n))) : Nat :=
  ((activeCycles edges).map List.length).max?.getD 0

-- The potential records the longest length and the number of active cycles of that length.
def potential (edges : List (Edge (Fin n))) : Nat × Nat :=
  (longestCycle edges, (cyclesAt edges (longestCycle edges)).length)

/-- Cycle potential compares maximal length, then the number at that length. -/
abbrev CyclePotentialLess : (Nat × Nat) → (Nat × Nat) → Prop := Prod.Lex (· < ·) (· < ·)

/--
THEOREM 2: Lexicographic Descent is Admissible
Proves that any update step reducing either the maximum cycle length
or its multiplicity transitions the state space along a strictly decreasing chain.
-/
theorem lexicographic_descent_admissible :
    ∀ (L1 N1 L2 N2 : Nat),
    (L2 < L1 ∨ (L2 = L1 ∧ N2 < N1)) →
    Prod.Lex (fun (a b : Nat) => a < b) (fun (a b : Nat) => a < b) (L2, N2) (L1, N1) := by
  intro L1 N1 L2 N2 h
  cases h with
  | inl h_left =>
    exact Prod.Lex.left N2 N1 h_left
  | inr h_right_and =>
    cases h_right_and with
    | intro h_eq h_right =>
      subst h_eq
      exact Prod.Lex.right _ h_right

end QBD.Ch02

#print axioms QBD.Ch02.lexicographic_descent_admissible
```

**Verification Summary:**

The machine-checked proof confirms that reducing maximal cycle length or holding it constant while reducing maximal-cycle multiplicity strictly lowers the lexicographic potential pair. Concrete graph rewrite mechanics remain outside this abstract order module. The Lean 4 kernel accepts the closed proof term using only standard axioms, certifying the descent criterion of **Lexicographic Potential** <Ref id="2.3.5" label="§2.3.5" />.

### 2.3.5.3 Commentary: Descent to Simplicity {#2.3.5.3}

:::info[**Directionality of Topological Evolution driven by the Thermodynamics of Geometric Ground States**]
:::

Physical systems inevitably seek ground states. For the causal graph, the geometry defined by Axiom $2$ (a network composed entirely of $3$-cycles) constitutes this topological ground state. Stochastic edge addition (driven by the Universal Constructor) naturally creates larger and unstable structures: cycles of length $4$, $5$, or greater. These structures represent "excited states" of the topology: they are geometric defects that possess higher potential energy (or lower entropy) than the simplicial vacuum.

The Lexicographic Potential provides a measure of the distance between a given graph and this simplicial ground state. It prioritizes the magnitude of the anomaly ($L_{\max}$) over the multiplicity of anomalies ($N_L$). A graph containing a single $5$-cycle possesses a higher potential than a graph containing multiple $4$-cycles; reflecting the greater deviation from the ideal geometry. This hierarchy dictates the direction of time evolution. Dynamical rules must strictly decrease this potential; guaranteeing an inexorable evolution toward the simplicial limit. This mechanism ensures that complex and non-local tangles of causality are transient; naturally decaying into the stable and triangulated fabric of spacetime.

---

### 2.3.6 Lemma: Well-Foundedness {#2.3.6}

:::info[**Termination via Strictly Decreasing Topological Processes**]
:::

Let $\Phi(G)$ denote the **Lexicographic Potential** <Ref id="2.3.5" label="§2.3.5" /> of a finite graph $G$. Then the codomain of $\Phi$ is well-ordered, and any trajectory $G_0, G_1, \dots$ satisfying the descent condition $\Phi(G_{t+1}) < \Phi(G_t)$ constitutes a finite sequence.

### 2.3.6.1 Proof: Well-Foundedness {#2.3.6.1}

:::tip[**Verification of the Descent Property due to the Finiteness of Graph Configurations**]
:::

**I. Least Element of a Nonempty Set**

Let $A\subseteq\mathbb N_0\times\mathbb N_0$ be nonempty, with the lexicographic relation (**Lexicographic Potential** <Ref id="2.3.5" label="§2.3.5" />). Its first-coordinate projection

$$
A_1=\{a\in\mathbb N_0:\exists b,\ (a,b)\in A\}
$$

is nonempty. The natural-number well-order supplies $a_* =\min A_1$. Its nonempty fiber has a least second coordinate:

$$
A_2=\{b\in\mathbb N_0:(a_*,b)\in A\},\qquad b_* =\min A_2.
$$

Then $(a_*,b_*)\in A$. For every $(a,b)\in A$, either $a_*<a$, or $a_*=a$ and $b_*\le b$. In the latter case either $b_*<b$ or the pairs are equal. Therefore $(a_*,b_*)$ is a least element of $A$.

**II. Exclusion of Infinite Descent**

Suppose an infinite sequence $\phi_0,\phi_1,\ldots$ satisfies $\phi_{j+1}<_{lex}\phi_j$. Its range

$$
A=\{\phi_j:j\in\mathbb N_0\}
$$

is nonempty. Let $\phi_m$ be its least element, whose existence follows from Section I. The next term satisfies

$$
\phi_{m+1}\in A,\qquad \phi_{m+1}<_{lex}\phi_m,
$$

contradicting leastness. Hence no such infinite sequence exists.

**III. Application to Graph Potentials**

For each finite graph $G_j$, the cycle length and cycle count are finite, so $\Phi(G_j)\in\mathbb N_0^2$ (**Well-Foundedness** <Ref id="2.3.6" label="§2.3.6" />). If an infinite graph trajectory satisfied the strict-descent condition, the sequence $\phi_j=\Phi(G_j)$ would be the forbidden sequence of Section II. Thus

$$
\boxed{\Phi(G_{j+1})<_{lex}\Phi(G_j)\text{ at every step}
\ \Longrightarrow\ \text{no infinite trajectory of those steps}.}
$$

Q.E.D.

### 2.3.6.2 Type-Theoretic Validation via Lean 4 Core {#2.3.6.2}

:::note[**Lean 4 Encoding of Well-Foundedness via Lexicographic Order and Graph-Potential Descent**]
:::

Type-theoretic certification of the lexicographic well-foundedness and exclusion of infinite graph-potential descent established in **Well-Foundedness** <Ref id="2.3.6" label="§2.3.6" /> proceeds via the following verification strategy:

1.  **Model:** The strict lexicographic relation on pairs of natural numbers, graph-valued potential functions, and infinite reduction sequences represent termination under iterative graph reduction.
2.  **Certified Claims:** The module certifies that the lexicographic order on natural-number pairs is well-founded, admits no infinite strictly descending pair sequence, and directly excludes any infinite sequence of graphs with strictly descending lexicographic potential in **Well-Foundedness** <Ref id="2.3.6.1" label="§2.3.6.1" />.
3.  **Scope Boundary:** Termination holds for any graph transition relation that strictly decreases the lexicographic potential at each step. Concrete multi-step cycle decomposition is assembled separately in the next section.

```lean
import QBD.Ch02.L2_3_5_LexicographicPotential

namespace QBD.Ch02

/--
THEOREM 1: Lexicographic Potential Relation is Well-Founded
Formally establishes that Prod.Lex on Nat × Nat is well-founded,
guaranteeing the existence of no infinite descending chains in the state space.
-/
theorem lexicographic_relation_wf :
    WellFounded (Prod.Lex (fun (a b : Nat) => a < b) (fun (a b : Nat) => a < b)) :=
  (inferInstance : WellFoundedRelation (Nat × Nat)).wf

/-- A reduction with strict lexicographic descent admits no infinite sequence. -/
theorem no_infinite_cycle_descent (state : Nat → Nat × Nat)
    (decreases : ∀ tick, CyclePotentialLess (state (tick + 1)) (state tick)) : False := by
  have impossible (p : Nat × Nat) (acc : Acc CyclePotentialLess p) :
      ∀ tick, state tick = p → False := by
    induction acc with
    | intro current below ih =>
      intro tick equal
      exact ih (state (tick + 1)) (equal ▸ decreases tick) (tick + 1) rfl
  exact impossible (state 0) (lexicographic_relation_wf.apply _) 0 rfl

/-- Finite-graph cycle potentials cannot decrease at every tick of an infinite schedule. -/
theorem no_infinite_graph_potential_descent {n : Nat} (G : Nat → List (Edge (Fin n)))
    (decreases : ∀ t, CyclePotentialLess (potential (G (t + 1))) (potential (G t))) : False :=
  no_infinite_cycle_descent (fun t => potential (G t)) decreases

end QBD.Ch02

#print axioms QBD.Ch02.lexicographic_relation_wf
#print axioms QBD.Ch02.no_infinite_cycle_descent
#print axioms QBD.Ch02.no_infinite_graph_potential_descent
```

**Verification Summary:**

The machine-checked proofs establish well-foundedness of the strict lexicographic order on natural-number pairs and directly rule out any infinite sequence of graphs with strictly descending lexicographic potential. Concrete cycle-pruning transitions realizing per-step descent are certified in the decomposition section. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the termination claims of **Well-Foundedness** <Ref id="2.3.6" label="§2.3.6" />.

### 2.3.6.3 Commentary: Causal Well-Foundedness {#2.3.6.3}

:::info[**Minimal Elements and the Boundary of Time**]
:::

Causal well-foundedness functions as the primary mathematical guarantor that every chain of physical transformations terminates at an absolute, irreducible boundary in the past. By precluding the existence of infinite descending causal sequences, this property eliminates infinite regress from the pre-geometric network. Every valid causal trajectory possesses a minimal element, securing a definitive structural floor above which all subsequent physical updates must accumulate.

In contrast to continuous continuum models that often suffer from ill-defined initial boundary conditions or singular origins, well-founded relational structures guarantee that transition histories remain algorithmically computable. The existence of guaranteed minimal elements ensures that every local patch of space builds up from a stable origin state. This well-ordered foundation enables the reliable evaluation of lexicographic potential metrics across the evolving universe.

Lexicographic well-foundedness does not require all graph states to lie in a single finite state space or to share a fixed vertex count. It requires each potential to have natural-number coordinates and every counted transition to decrease that potential strictly. The second coordinate can rise when the first decreases, so this argument does not supply a uniform numerical bound on the total number of steps. Neutral moves, additions and scheduler choices require their own descent analysis before this termination result applies.

---

### 2.3.7 Proof: Geometric Constructibility {#2.3.7}

:::tip[**Synthesis of Local Uniqueness, Quantum Minimality, via Well-Foundedness showing Geometric Convergence**]
:::

**I. Elementary Candidate Rule**

Irreflexive asymmetric links have minimum directed cycle length three (**Geometric Quantum** <Ref id="2.3.3" label="§2.3.3" />). Candidate-relative uniqueness is equivalent to exactly one short path, namely the candidate (**Principle of Unique Causality (PUC)** <Ref id="2.3.4" label="§2.3.4" />).

**II. Decreasing Potential Hypothesis**

The cycle potential is a natural-number pair in lexicographic order (**Lexicographic Potential** <Ref id="2.3.5" label="§2.3.5" />). For the stipulated reduction sequence, $\Phi(G_{j+1})\prec_{\mathrm{lex}}\Phi(G_j)$ at every step.

**III. Termination**

An infinite sequence would be an infinite descending chain in the well-founded lexicographic order, which is impossible (**Well-Foundedness** <Ref id="2.3.6" label="§2.3.6" />). Therefore the stated strictly descending sequence is finite. This conditional result does not supply a descent estimate for the physical stochastic scheduler.

Q.E.D.

### 2.3.7.1 Type-Theoretic Validation via Lean 4 Core {#2.3.7.1}

:::note[**Lean 4 Encoding of Geometric Constructibility via Cycle, Unique-Support, and Graph-Descent Assembly**]
:::

Type-theoretic certification of the minimal-cycle, unique-support, and graph-potential descent synthesis established in **Geometric Constructibility** <Ref id="2.3.2" label="§2.3.2" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports the certified geometric-quantum, unique-causality, lexicographic-potential, and well-foundedness modules into a unified structural and termination certificate.
2.  **Certified Claims:** The module assembles the length-three cycle minimum, triangle attainment, candidate-relative unique-support equivalence, unique triangle closure, lexicographic descent criterion, and exclusion of infinite graph-potential descent in **Geometric Constructibility** <Ref id="2.3.7" label="§2.3.7" />.
3.  **Scope Boundary:** The assembly certifies the structural and termination pillars of the second axiom under candidate-relative support. Concrete multi-step cycle decomposition is assembled separately in the next section.

```lean
import QBD.Ch02.L2_3_3_GeometricQuantum
import QBD.Ch02.L2_3_4_PrincipleOfUniqueCausality
import QBD.Ch02.L2_3_5_LexicographicPotential
import QBD.Ch02.L2_3_6_WellFoundedness

namespace QBD.Ch02

universe u

/-- Local triangle closure and the finite-descent conclusion under the scheduler's hypothesis. -/
theorem geometric_constructibility :
    (∀ {V : Type u} {G : DiGraph V} {v w u : V}, GeometricConstructibility G v w u →
      (DiGraph.mk (fun a b => G.Adj a b ∨ (a, b) = (u, v))).ThreeCycle v w u) ∧
    (∀ {V : Type u} {E : V → V → Prop}, DirectedCausalLink E →
      ∀ {vertices}, IsSimpleCycle (fun e => E e.1 e.2) vertices → 3 ≤ vertices.length) ∧
    (∀ state : Nat → Nat × Nat,
      (∀ t, (state (t + 1)).1 < (state t).1 ∨
        ((state (t + 1)).1 = (state t).1 ∧ (state (t + 1)).2 < (state t).2)) → False) := by
  refine ⟨@geometric_closure_triangle, fun ax _ cycle => simple_cycle_length_ge_three ax cycle, ?_⟩
  intro state descent
  exact no_infinite_cycle_descent state fun t => lexicographic_descent_admissible _ _ _ _ (descent t)

/-- Unique triangle closure, the minimum simple-cycle length, and finite-graph descent. -/
theorem geometric_constructibility_graph_descent :
    (∀ {V : Type u} {G : DiGraph V} {v w u : V}, GeometricConstructibility G v w u →
      let G' := DiGraph.mk (fun a b => G.Adj a b ∨ (a, b) = (u, v))
      G'.ThreeCycle v w u ∧ ¬ G.Adj v u ∧
        (∀ z, G.TwoPath v z u → z = w) ∧
        (DirectedCausalLink G.Adj → ∀ z, G.Adj v z ∧ G.Adj z u → z = w)) ∧
    (∀ {V : Type u} {E : V → V → Prop}, DirectedCausalLink E →
      ∀ {vertices}, IsSimpleCycle (fun e => E e.1 e.2) vertices → 3 ≤ vertices.length) ∧
    (∀ {n : Nat} (G : Nat → List (Edge (Fin n))),
      (∀ t, CyclePotentialLess (potential (G (t + 1))) (potential (G t))) → False) :=
  ⟨@geometric_closure_unique_triangle, fun causal _ cycle => simple_cycle_length_ge_three causal cycle,
    @no_infinite_graph_potential_descent⟩

end QBD.Ch02

#print axioms QBD.Ch02.geometric_constructibility
#print axioms QBD.Ch02.geometric_constructibility_graph_descent
```

**Verification Summary:**

The machine-checked proofs combine minimal simple-cycle length, candidate-relative unique two-path support, unique triangle closure, lexicographic descent admissibility, and exclusion of infinite graph-potential descent. General multi-step cycle reduction is certified in the subsequent decomposition section. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the logical synthesis of **Geometric Constructibility** <Ref id="2.3.7" label="§2.3.7" />.

---

### 2.3.Z Implications and Synthesis {#2.3.Z}

:::note[**Axiom 2: Geometric Constructibility**]
:::

The five supporting components beneath **Geometric Constructibility** <Ref id="2.3.2" label="§2.3.2" /> interlock through a tight division of labor linking graph structure, transition eligibility, and ordinal termination. Axiom 1's prohibition of lengths $1$ and $2$ fixes the exact lower bound at $L_{\min} = 3$ (**Geometric Quantum** <Ref id="2.3.3" label="§2.3.3" />), onto which Axiom 2 attaches an asymmetric pairing of syntax and exclusivity: each candidate chord $(u, v)$ closes an existing $2$-path $v \to w \to u$ into an elementary triangle while the **Principle of Unique Causality (PUC)** <Ref id="2.3.4" label="§2.3.4" /> narrows admissible candidates to the exact singleton family $\Pi_{\ell\le 2}(v, u) = \{(v, w, u)\}$. Because static local admissibility never settles convergence over extended rewrite histories, the Lexicographic Potential $\Phi(G) = (L_{\max}, N_{L_{\max}})$ and **Well-Foundedness** <Ref id="2.3.6" label="§2.3.6" /> embed graph complexity into the well-ordered lattice $\mathbb{N}_0 \times \mathbb{N}_0$, certifying finiteness for every evolution trajectory that decreases $\Phi$ at every transition.

Equally decisive is the boundary separating what these constructibility invariants certify from what remains unconstrained without further dynamical hypotheses. **Axiom 2 Geometric Constructibility** <Ref id="2.3.1" label="§2.3.1" /> acts strictly as an admission guard on individual proposed chords, never as a global invariant banning pre-existing or seed cycles of length $L \ge 4$ inside arbitrary graph snapshots. Passing $\operatorname{PUC}(G; v, w, u)$ guarantees that no redundant length-$\le 2$ shortcut competes at $(v, u)$, yet unconstrained additions can still spawn longer cross-cycles or enlarge $N_{L_{\max}}$ of the **Lexicographic Potential** <Ref id="2.3.5" label="§2.3.5" /> whenever no companion deletion mechanism prunes higher-order defects; moreover, because $N_{L_{\max}}$ can jump arbitrarily whenever $L_{\max}$ drops by one unit, order-theoretic well-foundedness yields qualitative termination without an explicit uniform step-count bound. Maintaining this boundary prevents conflating local proposal syntax with autonomous dynamical convergence.

Bridging that operational boundary motivates the constructive kinematics of the next section. While the preceding constructive analysis identifies elementary $3$-cycles as minimal constructs and establishes conditional finiteness under strict lexicographic descent, it leaves unresolved whether long defect cycles ($C_k$ with $k \ge 4$) actually furnish legal two-path chords without deadlocking, how concurrent edge additions across shared neighborhoods reconcile into deterministic snapshots, and what explicit mutation complexity suffices to compress a macroscopic loop into triangles. We therefore construct explicit decomposition benchmarks, local confluence proofs, and linear complexity bounds in the following section.

---

## 2.4 Decomposition {#2.4}

The local assembly of geometry inevitably produces topological defects in the form of macro-cycles which threaten to destroy the locality of the vacuum by creating shortcuts that bypass the metric structure. Permitting large loops to persist allows the graph to develop non-local wormholes connecting distant regions and destroys the neighborhood structure essential for a physical vacuum. These macroscopic cycles act as topological defects that create shortcuts through the fabric of spacetime and undermine the definition of distance by allowing influence to propagate instantaneously across vast regions. We must treat these structures not as features but as errors in the fabric of spacetime that must be corrected.

A universe populated by unchecked macro-cycles lacks coherent dimensionality because influence bypasses the intervening space to link disparate events directly and collapses the spatial separation between objects. This topological sprawl undermines the stability of the manifold and prevents the graph from settling into a recognizable metric space or supporting localized fields. The graph resembles a small-world network rather than a physical lattice without a mechanism to suppress these non-local connections and renders the speed of light effectively infinite. A universe without locality is a universe without distinct objects, as everything would be causally connected to everything else instantly.

We identify a decomposition process that acts as a topological restorative force by systematically breaking down complex polygons into their constituent 3-cycles through the insertion of chords. This mechanism utilizes the triangulation of void spaces to digest geometric anomalies and return the system to its ground state of simplicial purity. The process acts as a topological surface tension that ensures any complex structure is transient and inevitably decays into the simplicial foundation that defines the ground state of our geometry to maintain a consistent dimensionality. This guarantees that the vacuum remains flat and uniform on large scales, digesting topological anomalies before they can disrupt the global order.

---

### 2.4.1 Theorem: General Cycle Decomposition {#2.4.1}

:::info[**Finite Decomposition of General Cycles via the Alternating Application of Chordal Addition and Entropic Deletion**]
:::

Let the kinematic reduction benchmark start from an isolated directed cycle $C_k$, $k\ge4$, insert the frozen perimeter two-path chords once, and then delete an edge from a cycle longer than three until none remains. Then it terminates with $L_{\max}\le3$ after at most $3\cdot k$ edge mutations; for $k\ge5$ the output is asymmetric, while the unguarded four-cycle benchmark need not be.

### 2.4.1.1 Commentary: Argument Outline {#2.4.1.1}

:::tip[**Structure of the General Cycle Decomposition Argument via Deadlock Avoidance, Target Existence, Topological Ratcheting, and Finite Synthesis**]
:::

The proof proceeds by Direct Construction, defining a finite sequence of constructive triangulation operations that systematically decompose higher-order cycles into stable geometric quanta.

```text
• 2.4.1 Theorem General Cycle Decomposition  [by construction]
├── 2.4.1.2 Diagram: Digestion of Geometry
│
├── 2.4.2 Lemma: Confluence of the Constructor
│   ├── 2.4.2.1 Proof: Confluence of the Constructor
│   ├── 2.4.2.2 Validation: Lean 4 Core
│   └── 2.4.2.3 Commentary: Confluence Properties
│
├── 2.4.3 Lemma: Chordlessness of Maximal Cycles
│   ├── 2.4.3.1 Proof: Chordlessness of Maximal Cycles
│   ├── 2.4.3.2 Validation: Lean 4 Core
│   └── 2.4.3.3 Commentary: Chordless Cycles
│
├── 2.4.4 Lemma: Reduction via Deletion
│   ├── 2.4.4.1 Proof: Reduction via Deletion
│   ├── 2.4.4.2 Validation: Lean 4 Core
│   └── 2.4.4.3 Commentary: Reduction Properties
│
├── 2.4.5 Lemma: Decrease in Parallel Updates
│   ├── 2.4.5.1 Proof: Decrease in Parallel Updates
│   ├── 2.4.5.2 Validation: Lean 4 Core
│   └── 2.4.5.3 Commentary: Potential Increase after a Merge
│
├── 2.4.6 Lemma: Sequential Constructor Diamond
│   ├── 2.4.6.1 Proof: Sequential Constructor Diamond
│   ├── 2.4.6.2 Validation: Lean 4 Core
│   └── 2.4.6.3 Commentary: Sequential and Frozen Evaluation
│
├── 2.4.7 Proof: General Cycle Decomposition
│   └── 2.4.7.1 Validation: Lean 4 Core
│
├── 2.4.8 Example: 4-Cycle Reduction
│
├── 2.4.9 Example: 5-Cycle Reduction
│
├── 2.4.10 Example: 6-Cycle Reduction
│
└── 2.4.11 Calculation: Simulation Verification
```

### 2.4.1.2 Diagram: Digestion of Geometry {#2.4.1.2}

:::note[**Visualization of Square Reduction via the Full Frozen Chord List**]
:::

```text
      (Untimestamped benchmark, L=4 -> L=3; see Sec. 2.4.8)
      ============================================

      STEP 1: The Unstable "Square" (Directed 4-Cycle)
      (Clockwise 4-cycle A -> B -> C -> D -> A violates L <= 3)

           B ------------> C
           ^               |
           |               |
           |               v
           A <------------ D

      STEP 2: Insert All Four Return Chords
      (A->C and C->A on one diagonal; B->D and D->B on the other)

           B ------------> C
           ^  ^         ^  |
           |   \       /   |
           |     \   /     |
           |       X       |
           |     /   \     |
           |   /       \   |
           |  v         v  v
           A <------------ D

      STEP 3: The Entropic Split (Delete Perimeter Edge A -> B)
      (Breaking A->B leaves two triangles and two reciprocal pairs)

           B ------------> C
              ^         ^  |
               \       /   |
                 \   /     |     Triangle 1: B -> C -> D -> B  (L = 3)
                   X       |     Triangle 2: C -> D -> A -> C  (L = 3)
                 /   \     |     Reciprocal pairs: A <-> C, B <-> D
               /       \   |     Deleted: A -> B
              v         v  v
           A <------------ D

      Result: Max cycle length drops from 4 to 3.
              Both reciprocal pairs survive the benchmark pruning.
```

---

### 2.4.2 Lemma: Confluence of the Constructor {#2.4.2}

:::info[**Local Confluence via Edge-Overlapping Rewrite Operations**]
:::

Let legal proposals and their new heights be fixed from one input snapshot. Then merging the resulting directed edge-height pairs is independent of their accumulation order, with any reciprocal rejection evaluated on the same complete proposal set.

### 2.4.2.1 Proof: Confluence of the Constructor {#2.4.2.1}

:::tip[**Formal Verification of Commutativity through Edge-Overlapping Updates**]
:::

**I. Heights Computed Once**

Let $G=(V,E,H)$ be the input and $B_1,B_2$ the sets of proposed edges absent from $E$. If an edge $e=(u,v)$ belongs to both sets, both assign the same value (**Creation Timestamp** <Ref id="1.4.4" label="§1.4.4" />)

$$
h_1(e)=1+\max\bigl(\{H(x,u):(x,u)\in E\}\cup\{0\}\bigr)=h_2(e).
$$

Thus the two assignments define a common function $h$ on $B_1\cup B_2$.

**II. Directed-Pair Membership and Reciprocal Rejection**

For an ordered pair $e=(u,v)$ write $e^{-1}=(v,u)$. Accumulating the sets in the two orders gives

$$
\begin{aligned}
e\in B_{12}&\Longleftrightarrow e\in B_1\lor e\in B_2,\\
e\in B_{21}&\Longleftrightarrow e\in B_2\lor e\in B_1,\\
e\in F(B_{12})
&\Longleftrightarrow
(u\ne v)\land(e\in B_1\lor e\in B_2)
\land(e^{-1}\notin B_1)\land(e^{-1}\notin B_2)\\
&\Longleftrightarrow e\in F(B_{21}).
\end{aligned}
$$

For $u\ne v$, the reciprocal-pair example has $B_1=\{e\}$ and $B_2=\{e^{-1}\}$. Then

$$
\begin{aligned}
e^{-1}\notin B_1&\Longrightarrow F(B_1)=\{e\},\\
e\notin B_2&\Longrightarrow F(B_2)=\{e^{-1}\},\\
B_{12}=B_{21}&=\{e,e^{-1}\},\\
e^{-1}\in B_{12}&\Longrightarrow e\notin F(B_{12}),\\
e\in B_{12}&\Longrightarrow e^{-1}\notin F(B_{12}).
\end{aligned}
$$

Neither proposal survives the filter on the complete set, so $F(B_{12})=F(B_{21})=\varnothing$.

**III. Equality of the Height Fields**

Let $E_{ij}=E\cup F(B_{ij})$. Pointwise equality of retained membership gives $E_{12}=E_{21}$. For $e$ in this common edge set,

$$
H_{12}(e)=
\begin{cases}
H(e),&e\in E,\\
h(e),&e\in F(B_{12})
\end{cases}
=
\begin{cases}
H(e),&e\in E,\\
h(e),&e\in F(B_{21})
\end{cases}
=H_{21}(e).
$$

The vertex set is fixed, so $(V,E_{12},H_{12})=(V,E_{21},H_{21})$ (**Confluence of the Constructor** <Ref id="2.4.2" label="§2.4.2" />).

**IV. Worked Example of Vertex Sharing**

The two support paths are $(0,1,2)$ and $(2,3,4)$. They share vertex $2$. The old adjacency and the complete short-path families at their endpoint pairs are

$$
E_0=\{(0,1),(1,2),(2,3),(3,4),(0,4)\},\qquad
\Pi_{\ell\le2}^{E_0}(0,2)=\{(0,1,2)\},\quad
\Pi_{\ell\le2}^{E_0}(2,4)=\{(2,3,4)\}.
$$

Indeed, $0$ has successors $1,4$, of which only $1$ has an edge to $2$, and $2$ has only successor $3$, which has an edge to $4$. Neither endpoint pair has a direct edge. Thus each path passes the short-path uniqueness test (**Principle of Unique Causality (PUC)** <Ref id="2.3.4" label="§2.3.4" />).

If $(2,0)$ is inserted first, the successors of $2$ become $\{0,3\}$ and both have an edge to $4$. The updated count is

$$
\Pi_{\ell\le2}^{E_0\cup\{(2,0)\}}(2,4)
=\{(2,0,4),(2,3,4)\},\qquad
\left|\Pi_{\ell\le2}^{E_0\cup\{(2,0)\}}(2,4)\right|=2 .
$$

Thus reevaluating PUC at the second path rejects it. For a frozen batch consisting of these two proposals, the filter instead acts on $B=\{(2,0),(4,2)\}$. The reverse pairs $(0,2)$ and $(2,4)$ are both absent from $B$, so $F(B)=B$ and both accumulation orders produce $E_0\cup\{(2,0),(4,2)\}$ with the same snapshot-assigned heights.

Q.E.D.

### 2.4.2.2 Type-Theoretic Validation via Lean 4 Core {#2.4.2.2}

:::note[**Lean 4 Encoding of Constructor Confluence via Frozen-Snapshot Merge and Independent Heights**]
:::

Type-theoretic certification of the frozen-snapshot confluence, height-independence, and reciprocal cancellation established in **Confluence of the Constructor** <Ref id="2.4.2" label="§2.4.2" /> proceeds via the following verification strategy:

1.  **Model:** Finite timestamped graphs, source-side creation heights, frozen-snapshot candidate chord batches, reciprocal-conflict cancellation filters, and a four-vertex shared-vertex witness represent synchronous parallel merges.
2.  **Certified Claims:** The module certifies uniqueness of source-side creation heights, order-independence of frozen-snapshot batch merges, exact exclusion of reciprocal chord pairs by conflict cancellation, order-independence of both adjacency and creation heights for frozen constructor batches, and order-sensitivity in the shared-vertex sequential counterexample in **Confluence of the Constructor** <Ref id="2.4.2.1" label="§2.4.2.1" />.
3.  **Scope Boundary:** Confluence of both adjacency and creation heights applies to synchronous evaluation against a frozen input snapshot. Sequential evaluation without conflict cancellation is explicitly separated by the shared-vertex witness.

```lean
import QBD.Ch02.Defs

namespace QBD.Ch02

variable {V : Type}

-- Edges are ordered pairs, and an edge set is their membership predicate.
def EdgeSet (V : Type) := V × V → Prop

-- Accumulate two sets of directed edges.
def edgeUnion (A B : EdgeSet V) : EdgeSet V := fun e => A e ∨ B e

-- Reverse an ordered edge.
def reverseEdge (e : V × V) : V × V := (e.2, e.1)

-- Retain exactly the nonloop proposals whose reversals are absent from the entire batch.
def reciprocalFilter (B : EdgeSet V) : EdgeSet V :=
  fun e => B e ∧ e.1 ≠ e.2 ∧ ¬ B (reverseEdge e)

-- Both proposal sets consist of absent edges and share heights computed in the active snapshot.
structure FrozenBatch (G : RelTimestampedGraph V) (B₁ B₂ : EdgeSet V) where
  absent : ∀ e, edgeUnion B₁ B₂ e → ¬ G.edges e
  height : (e : V × V) → edgeUnion B₁ B₂ e → Nat
  creationHeight : ∀ e he, IsCreationHeight G e.1 (height e he)

-- The merge keeps an active edge's height and uses the frozen height for a retained proposal.
noncomputable def mergedHeight (G : RelTimestampedGraph V) (B : EdgeSet V)
    (h : (e : V × V) → B e → Nat) (e : V × V)
    (he : edgeUnion G.edges (reciprocalFilter B) e) : Nat := by
  classical
  exact if old : G.edges e then G.height e else
    h e (he.elim (fun active => False.elim (old active)) And.left)

-- The five-vertex snapshot from §2.4.2.1 Part IV.
def sharingEdges : EdgeSet (Fin 5) :=
  fun e => e ∈ ([(0, 1), (1, 2), (2, 3), (3, 4), (0, 4)] : List (Fin 5 × Fin 5))

-- The two return-edge proposals obtained in the five-vertex snapshot.
def sharingBatch : EdgeSet (Fin 5) :=
  edgeUnion (fun e => e = (2, 0)) (fun e => e = (4, 2))

-- Uniqueness of a snapshot creation height.
/-- Independent computations at the same source agree, including on overlapping proposals. -/
theorem creationHeight_unique {G : RelTimestampedGraph V} {u : V} {h₁ h₂ : Nat}
    (first : IsCreationHeight G u h₁) (second : IsCreationHeight G u h₂) : h₁ = h₂ := by
  obtain ⟨m₁, rfl, upper₁, attained₁⟩ := first
  obtain ⟨m₂, rfl, upper₂, attained₂⟩ := second
  have le₁₂ : m₁ ≤ m₂ := attained₁.elim (fun eq => eq.symm ▸ Nat.zero_le m₂)
    (fun ⟨x, hx, eq⟩ => eq.symm ▸ upper₂ x hx)
  have le₂₁ : m₂ ≤ m₁ := attained₂.elim (fun eq => eq.symm ▸ Nat.zero_le m₁)
    (fun ⟨x, hx, eq⟩ => eq.symm ▸ upper₁ x hx)
  rw [Nat.le_antisymm le₁₂ le₂₁]

-- Frozen constructor confluence.
/-- Swapping the two proposals preserves the filtered set, merged edges, and each merged height. -/
theorem frozen_constructor_confluence (G : RelTimestampedGraph V) (B₁ B₂ : EdgeSet V)
    (batch : FrozenBatch G B₁ B₂) :
    reciprocalFilter (edgeUnion B₁ B₂) = reciprocalFilter (edgeUnion B₂ B₁) ∧
    edgeUnion G.edges (reciprocalFilter (edgeUnion B₁ B₂)) =
      edgeUnion G.edges (reciprocalFilter (edgeUnion B₂ B₁)) ∧
    (∀ e
      (h₁₂ : edgeUnion G.edges (reciprocalFilter (edgeUnion B₁ B₂)) e)
      (h₂₁ : edgeUnion G.edges (reciprocalFilter (edgeUnion B₂ B₁)) e),
      mergedHeight G (edgeUnion B₁ B₂) batch.height e h₁₂ =
        mergedHeight G (edgeUnion B₂ B₁) (fun x hx => batch.height x hx.symm) e h₂₁) := by
  have filtered : reciprocalFilter (edgeUnion B₁ B₂) =
      reciprocalFilter (edgeUnion B₂ B₁) := by
    funext e
    apply propext
    exact ⟨fun ⟨inBatch, nonloop, noReverse⟩ =>
      ⟨inBatch.symm, nonloop, fun reverse => noReverse reverse.symm⟩,
      fun ⟨inBatch, nonloop, noReverse⟩ =>
        ⟨inBatch.symm, nonloop, fun reverse => noReverse reverse.symm⟩⟩
  refine ⟨filtered, congrArg (edgeUnion G.edges) filtered, ?_⟩
  intro e h₁₂ h₂₁
  classical
  by_cases old : G.edges e <;> simp [mergedHeight, old]

-- A reciprocal pair cancels on its complete proposal set.
/-- Neither of two distinct reverse proposals survives the symmetric filter. -/
theorem reciprocal_pair_cancellation (u v : V) (_distinct : u ≠ v) :
    reciprocalFilter (edgeUnion (fun e => e = (u, v)) (fun e => e = (v, u))) =
      (fun _ => False) := by
  funext e
  apply propext
  constructor
  · rintro ⟨incoming, _, noReverse⟩
    rcases incoming with eq | eq
    · subst e
      exact noReverse (Or.inr rfl)
    · subst e
      exact noReverse (Or.inl rfl)
  · exact False.elim

-- Vertex sharing in frozen and sequential evaluation.
/-- The old paths pass PUC, inserting (2,0) creates exactly two competing two-paths
from 2 to 4, and the complete frozen batch retains both new edges. -/
theorem vertex_sharing_example :
    let old := fun u v => sharingEdges (u, v)
    let inserted := fun u v => edgeUnion sharingEdges (fun e => e = (2, 0)) (u, v)
    IsCompliant2Path old 0 1 2 ∧ IsCompliant2Path old 2 3 4 ∧
    (∀ e, sharingBatch e → ¬ sharingEdges e) ∧
    ¬ inserted 2 4 ∧
    (∀ z, inserted 2 z ∧ inserted z 4 ↔ z = 0 ∨ z = 3) ∧
    ¬ IsCompliant2Path inserted 2 3 4 ∧ reciprocalFilter sharingBatch = sharingBatch := by
  dsimp only
  have first : IsCompliant2Path (fun u v => sharingEdges (u, v)) 0 1 2 := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · unfold sharingEdges
      decide
    · unfold sharingEdges
      decide
    · unfold sharingEdges
      decide
    · intro z hz
      simp (config := { decide := true }) [sharingEdges] at hz
      exact hz.2
  have second : IsCompliant2Path (fun u v => sharingEdges (u, v)) 2 3 4 := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · unfold sharingEdges
      decide
    · unfold sharingEdges
      decide
    · unfold sharingEdges
      decide
    · intro z hz
      simp (config := { decide := true }) [sharingEdges] at hz
      exact hz.1
  have paths (z : Fin 5) :
      edgeUnion sharingEdges (fun e => e = (2, 0)) (2, z) ∧
      edgeUnion sharingEdges (fun e => e = (2, 0)) (z, 4) ↔ z = 0 ∨ z = 3 := by
    constructor
    · intro hz
      simp (config := { decide := true }) [edgeUnion, sharingEdges] at hz
      exact hz.symm
    · rintro (rfl | rfl) <;> (unfold edgeUnion sharingEdges; decide)
  refine ⟨first, second, ?_, ?_, paths, ?_, ?_⟩
  · intro e he
    rcases he with rfl | rfl <;> (unfold sharingEdges; decide)
  · unfold edgeUnion sharingEdges
    decide
  · intro compliant
    have impossible := compliant.2.2.2 0 ((paths 0).mpr (Or.inl rfl))
    exact (by decide : (0 : Fin 5) ≠ 3) impossible
  · funext e
    apply propext
    refine ⟨And.left, ?_⟩
    intro he
    rcases he with rfl | rfl
    · exact ⟨Or.inl rfl, by decide, by unfold sharingBatch edgeUnion reverseEdge; decide⟩
    · exact ⟨Or.inr rfl, by decide, by unfold sharingBatch edgeUnion reverseEdge; decide⟩

/-- The merge gives equal heights even when each batch order computes its own creation heights. -/
theorem frozen_constructor_confluence_independent_heights
    (G : RelTimestampedGraph V) (B₁ B₂ : EdgeSet V)
    (h₁₂ : (e : V × V) → edgeUnion B₁ B₂ e → Nat)
    (h₂₁ : (e : V × V) → edgeUnion B₂ B₁ e → Nat)
    (creation₁₂ : ∀ e he, IsCreationHeight G e.1 (h₁₂ e he))
    (creation₂₁ : ∀ e he, IsCreationHeight G e.1 (h₂₁ e he))
    (e : V × V)
    (he₁₂ : edgeUnion G.edges (reciprocalFilter (edgeUnion B₁ B₂)) e)
    (he₂₁ : edgeUnion G.edges (reciprocalFilter (edgeUnion B₂ B₁)) e) :
    mergedHeight G (edgeUnion B₁ B₂) h₁₂ e he₁₂ =
      mergedHeight G (edgeUnion B₂ B₁) h₂₁ e he₂₁ := by
  classical
  by_cases old : G.edges e
  · simp [mergedHeight, old]
  · simp only [mergedHeight, dite_eq_right old]
    exact creationHeight_unique (creation₁₂ e _) (creation₂₁ e _)

end QBD.Ch02

#print axioms QBD.Ch02.creationHeight_unique
#print axioms QBD.Ch02.frozen_constructor_confluence
#print axioms QBD.Ch02.reciprocal_pair_cancellation
#print axioms QBD.Ch02.vertex_sharing_example
#print axioms QBD.Ch02.frozen_constructor_confluence_independent_heights
```

**Verification Summary:**

The machine-checked proofs confirm that frozen-snapshot candidate evaluation produces a unique merged graph with order-independent adjacency and creation heights, that reciprocal cancellation enforces asymmetry across concurrent proposals, and that sequential evaluation can depend on order at a shared vertex. Dynamical selection probabilities remain outside this kinematic formalization. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the confluence claims of **Confluence of the Constructor** <Ref id="2.4.2" label="§2.4.2" />.

### 2.4.2.3 Commentary: Confluence Properties {#2.4.2.3}

:::info[**Convergence of Alternative Path Branches in the Macro-Timeline**]
:::

Confluence properties guarantee that spatially independent rewrite paths eventually converge, ensuring that the macroscopic timeline remains unique regardless of the local update schedule. In a distributed pre-geometric substrate, updates execute concurrently across disparate regions, mirroring the Church-Rosser and critical-pair confluence theorems of algebraic graph transformation (<Cite id="A.41" label="(Ehrig et al., 2006)" />). Local confluence ensures that the final topological configuration depends exclusively on the set of applied rules rather than the arbitrary sequential ordering of intermediate operations.

In the absence of confluence, disparate sequences of local graph rewrites would branch into incompatible parallel geometries, destroying macroscopic coherence. By guaranteeing that local path choices reconcile into a unified global state, the confluent constructor prevents history splitting at the Planck scale. This mathematical property secures the uniqueness of classical spacetime histories, providing the structural foundation for determinism and macroscopic timeline stability.

---

### 2.4.3 Lemma: Chordlessness of Maximal Cycles {#2.4.3}

:::info[**Topological Chordlessness via Maximal Cycles**]
:::

Let the input be exactly the isolated directed cycle $C_k$ with edges $i\to i+1\pmod k$, $k\ge4$. Then this initial maximal cycle is chordless and each of its $k$ perimeter two-paths passes candidate-relative PUC (**Principle of Unique Causality (PUC)** <Ref id="2.3.4" label="§2.3.4" />).

### 2.4.3.1 Proof: Chordlessness of Maximal Cycles {#2.4.3.1}

:::tip[**Isolated Perimeter Chordlessness via Outgoing Adjacency**]
:::

**I. Perimeter Adjacency**

Let $V=\mathbb Z/k\mathbb Z$ with $k\ge4$ and $E_0=\{(i,i+1):i\in V\}$. The outgoing set of vertex $i$ is exactly $\{i+1\}$. Hence a directed edge joining nonconsecutive perimeter vertices would require its target to equal $i+1$, contrary to nonconsecutiveness.

**II. Path Existence and Uniqueness**

For fixed $i$, the ordered path $(i,i+1,i+2)$ has two edges of $E_0$. The congruences $0\not\equiv1,2\pmod k$ and $1\not\equiv2\pmod k$ give pairwise distinctness. Also

$$
\begin{aligned}
(i,i+2)\in E_0&\Longrightarrow i+2\equiv i+1\pmod k
\Longrightarrow k\mid 1,\\
(i+2,i)\in E_0&\Longrightarrow i\equiv i+3\pmod k
\Longrightarrow k\mid 3,
\end{aligned}
$$

both impossible for $k\ge4$. If $(i,x),(x,i+2)\in E_0$, the first condition gives $x=i+1$ and the second then gives $i+2=x+1$. Thus the unique path of length one or two from $i$ to $i+2$ is the displayed two-path (**Principle of Unique Causality (PUC)** <Ref id="2.3.4" label="§2.3.4" />).

**III. Enumeration of Candidates**

Every simple two-path beginning at $i$ must use $i+1$ and then $i+2$, since both outgoing sets are singletons. For the associated chord map,

$$
c_i=(i+2,i),\qquad
c_i=c_j\Longrightarrow i=j
$$

by equality of target coordinates. Therefore the full frozen list contains exactly $|V|=k$ distinct candidate chords (**Chordlessness of Maximal Cycles** <Ref id="2.4.3" label="§2.4.3" />).

Q.E.D.

### 2.4.3.2 Type-Theoretic Validation via Lean 4 Core {#2.4.3.2}

:::note[**Lean 4 Encoding of Chordlessness of Maximal Cycles via Chord Splitting and Shortest-Cycle Analysis**]
:::

Type-theoretic certification of the chord splitting, shortest-cycle chordlessness, and perimeter constructibility established in **Chordlessness of Maximal Cycles** <Ref id="2.4.3" label="§2.4.3" /> proceeds via the following verification strategy:

1.  **Model:** General simple directed cycles with internal chords, shortest-cycle minimality predicates, isolated directed cycles of length at least four, and reciprocal-chord thresholds represent chordless cycle decomposition.
2.  **Certified Claims:** The module certifies that any chord across a simple cycle splits it into a strictly shorter simple cycle, proves that every shortest cycle in an arbitrary directed graph is chordless, and verifies perimeter unique support and reciprocal-chord exclusion for isolated cycles of length at least five in **Chordlessness of Maximal Cycles** <Ref id="2.4.3.1" label="§2.4.3.1" />.
3.  **Scope Boundary:** Chord splitting and shortest-cycle chordlessness hold on arbitrary directed graphs, while perimeter unique-support and reciprocal-chord thresholds are analyzed on isolated cycles. Dynamical proposal probabilities remain outside this structural module.

```lean
import QBD.Ch02.L2_4_2_ConstructorConfluence

namespace QBD.Ch02

universe u

-- Advance a vertex by a given offset around an isolated cycle.
def cycleShift {k : Nat} (i : Fin k) (offset : Nat) : Fin k :=
  ⟨(i.val + offset) % k, Nat.mod_lt _ (Nat.zero_lt_of_lt i.isLt)⟩

-- The only outgoing perimeter edge advances by one modulo the cycle length.
def PerimeterEdge {k : Nat} (u v : Fin k) : Prop :=
  v.val = (u.val + 1) % k

-- The return chord closes the perimeter path with two edges.
def returnChord {k : Nat} (i : Fin k) : Fin k × Fin k := (cycleShift i 2, i)

-- The isolated cycle after adjoining every candidate return chord.
def ChordedCycleEdge {k : Nat} (u v : Fin k) : Prop :=
  PerimeterEdge u v ∨ ∃ i, returnChord i = (u, v)

/-- Successive displacements compose by adding their offsets before modular reduction. -/
private theorem cycleShift_add {k : Nat} (i : Fin k) (a b : Nat) :
    cycleShift (cycleShift i a) b = cycleShift i (a + b) := by
  apply Fin.ext
  simp [cycleShift, Nat.add_assoc]

-- Nontrivial displacements within one circuit.
/-- An offset strictly between zero and a full circuit changes the vertex. -/
private theorem cycleShift_ne_self {k : Nat} (i : Fin k) {offset : Nat}
    (positive : 0 < offset) (short : offset < k) : cycleShift i offset ≠ i := by
  intro eq
  have same : (i.val + offset) % k = i.val := congrArg Fin.val eq
  have bound := i.isLt
  by_cases wraps : k ≤ i.val + offset
  · rw [Nat.mod_eq_sub_mod wraps, Nat.mod_eq_of_lt (by omega : i.val + offset - k < k)] at same
    omega
  · rw [Nat.mod_eq_of_lt (by omega : i.val + offset < k)] at same
    omega

-- Outgoing adjacency on the perimeter.
/-- Perimeter membership is equivalent to being the unique one-step successor. -/
private theorem perimeter_iff {k : Nat} {u v : Fin k} :
    PerimeterEdge u v ↔ v = cycleShift u 1 :=
  ⟨fun edge => Fin.ext edge, fun eq => congrArg Fin.val eq⟩

-- Chordlessness of the isolated perimeter.
/-- Vertices nonconsecutive in either direction have no perimeter edge between them. -/
theorem isolated_cycle_chordless {k : Nat} (_size : 4 ≤ k) (u v : Fin k)
    (notNext : v ≠ cycleShift u 1) (notPrevious : u ≠ cycleShift v 1) :
    ¬ PerimeterEdge u v ∧ ¬ PerimeterEdge v u :=
  ⟨fun edge => notNext (perimeter_iff.mp edge),
    fun edge => notPrevious (perimeter_iff.mp edge)⟩

-- Distinctness and PUC for the isolated perimeter.
/-- Every perimeter two-path has distinct vertices, has neither endpoint shortcut,
and is the unique path of length at most two between its endpoints. -/
theorem isolated_cycle_two_path {k : Nat} (size : 4 ≤ k) (i : Fin k) :
    let next := cycleShift i 1
    let last := cycleShift i 2
    i ≠ next ∧ i ≠ last ∧ next ≠ last ∧ ¬ PerimeterEdge last i ∧
      IsCompliant2Path PerimeterEdge i next last := by
  dsimp only
  have distinct₁ : i ≠ cycleShift i 1 := Ne.symm (cycleShift_ne_self i (by decide) (by omega))
  have distinct₂ : i ≠ cycleShift i 2 := Ne.symm (cycleShift_ne_self i (by decide) (by omega))
  have steps : cycleShift (cycleShift i 1) 1 = cycleShift i 2 := cycleShift_add i 1 1
  have distinct₃ : cycleShift i 1 ≠ cycleShift i 2 := by
    rw [← steps]
    exact Ne.symm (cycleShift_ne_self _ (by decide) (by omega))
  refine ⟨distinct₁, distinct₂, distinct₃, ?_, ?_⟩
  · intro reverse
    have third : i = cycleShift i 3 := (perimeter_iff.mp reverse).trans (cycleShift_add i 2 1)
    exact cycleShift_ne_self i (by decide) (by omega) third.symm
  · exact ⟨perimeter_iff.mpr rfl, perimeter_iff.mpr steps.symm,
      fun direct => distinct₃ (perimeter_iff.mp direct).symm,
      fun _ path => perimeter_iff.mp path.1⟩

-- Enumeration of candidate return chords.
/-- The target coordinate recovers the index, giving exactly one distinct candidate per vertex. -/
theorem return_chord_injective {k : Nat} : Function.Injective (@returnChord k) :=
  fun _ _ eq => congrArg Prod.snd eq

-- Exact threshold for reciprocal return chords.
/-- Two candidates are reversals precisely at length four for indices two steps apart. -/
theorem reciprocal_chord_threshold {k : Nat} (size : 4 ≤ k) (i j : Fin k) :
    returnChord i = reverseEdge (returnChord j) ↔ k = 4 ∧ j.val = (i.val + 2) % 4 := by
  constructor
  · intro reverse
    have ahead : cycleShift i 2 = j := congrArg Prod.fst reverse
    have back : i = cycleShift j 2 := congrArg Prod.snd reverse
    have circuit : i = cycleShift i 4 := back.trans ((congrArg (fun x => cycleShift x 2)
      ahead.symm).trans (cycleShift_add i 2 2))
    have four : k = 4 := by
      by_cases equal : k = 4
      · exact equal
      · exact False.elim (cycleShift_ne_self i (by decide) (by omega) circuit.symm)
    exact ⟨four, by simpa [cycleShift, four] using congrArg Fin.val ahead.symm⟩
  · rintro ⟨rfl, ahead⟩
    have next : j = cycleShift i 2 := Fin.ext ahead
    have circuit : cycleShift i 4 = i := by
      apply Fin.ext
      exact (Nat.add_mod_right i.val 4).trans (Nat.mod_eq_of_lt i.isLt)
    subst j
    exact Prod.ext rfl ((cycleShift_add i 2 2).trans circuit).symm

-- Reciprocal candidates above the four-cycle threshold.
/-- At length five or above, the reversal of a return chord is never another candidate. -/
theorem no_reciprocal_return_chords {k : Nat} (size : 5 ≤ k) (i j : Fin k) :
    returnChord i ≠ reverseEdge (returnChord j) := by
  intro reverse
  have four := ((reciprocal_chord_threshold (by omega) i j).mp reverse).1
  omega

-- Reciprocal perimeter and return edges.
/-- The reverse of a return chord skips one perimeter step for every cycle of length at least four. -/
theorem return_chord_not_reciprocal_to_perimeter {k : Nat} (size : 4 ≤ k) (i : Fin k) :
    ¬ PerimeterEdge (returnChord i).2 (returnChord i).1 := by
  obtain ⟨_, _, _, _, _, _, noShortcut, _⟩ := isolated_cycle_two_path size i
  exact noShortcut

-- Asymmetry and irreflexivity of the fully chorded isolated cycle.
/-- At length five or above, the perimeter together with all return chords has
neither opposite directed edges nor loops. -/
theorem chorded_cycle_asymmetric_irreflexive {k : Nat} (size : 5 ≤ k) :
    (∀ u v : Fin k, ChordedCycleEdge u v → ¬ ChordedCycleEdge v u) ∧
    (∀ u : Fin k, ¬ ChordedCycleEdge u u) := by
  have atLeastFour : 4 ≤ k := by omega
  have asymmetric (u v : Fin k) (forward : ChordedCycleEdge u v)
      (backward : ChordedCycleEdge v u) : False := by
    rcases forward with perimeter | ⟨i, chord⟩
    · rcases backward with backPerimeter | ⟨j, backChord⟩
      · have first := perimeter_iff.mp perimeter
        have second := perimeter_iff.mp backPerimeter
        rw [first, cycleShift_add] at second
        exact cycleShift_ne_self u (offset := 2) (by decide) (by omega) second.symm
      · exact return_chord_not_reciprocal_to_perimeter atLeastFour j
          (by simpa only [backChord] using perimeter)
    · rcases backward with backPerimeter | ⟨j, backChord⟩
      · exact return_chord_not_reciprocal_to_perimeter atLeastFour i
          (by simpa only [chord] using backPerimeter)
      · exact no_reciprocal_return_chords size i j (by rw [chord, backChord]; rfl)
  exact ⟨asymmetric, fun u loop => asymmetric u u loop loop⟩

private theorem edgesFrom_eq_ofFn {V : Type u} (a : V) (xs : List V) :
    edgesFrom a xs = List.ofFn (fun k : Fin xs.length =>
      ((a :: xs)[k.val]'(by simp; omega), xs[k.val])) := by
  induction xs generalizing a with
  | nil => simp [edgesFrom]
  | cons b xs ih =>
    rw [List.ofFn_succ]
    simp only [edgesFrom, Fin.val_zero, Fin.val_succ, List.getElem_cons_zero, List.getElem_cons_succ]
    rw [ih]

/-- A directed cycle uses the successor edge at each vertex, including the last-to-first edge. -/
private theorem cycle_edge_iff_successors {V : Type u} (E : Edge V → Prop) (vertices : List V) :
    (∀ e ∈ cycleEdges vertices, E e) ↔
      ∀ k : Fin vertices.length, E (vertices[k.val], vertices[(k.val + 1) % vertices.length]'
        (Nat.mod_lt _ (Nat.zero_lt_of_lt k.isLt))) := by
  cases vertices with
  | nil => simp [cycleEdges]
  | cons a xs =>
    rw [cycleEdges, edgesFrom_eq_ofFn]
    have length_eq : (xs ++ [a]).length = (a :: xs).length := by simp
    have edge_eq (k : Nat) (hk : k < (xs ++ [a]).length) :
        ((a :: (xs ++ [a]))[k]'(by simpa using Nat.lt_succ_of_lt hk), (xs ++ [a])[k]) =
        ((a :: xs)[k]'(by omega),
          (a :: xs)[(k + 1) % (a :: xs).length]'(Nat.mod_lt _ (by simp))) := by
      congr 1
      · exact List.getElem_append_left (as := a :: xs) (bs := [a]) (by omega)
      · by_cases beforeLast : k < xs.length
        · have nowrap : (k + 1) % (a :: xs).length = k + 1 :=
            Nat.mod_eq_of_lt (by simp; omega)
          simp only [List.getElem_append_left beforeLast, nowrap, List.getElem_cons_succ]
        · have last : k = xs.length := by simp at hk; omega
          have wrap : (k + 1) % (a :: xs).length = 0 := by simp [last]
          simp only [List.getElem_append_right (show xs.length ≤ k by omega), wrap]
          simp [last]
    constructor
    · intro all k
      have hk : k.val < (xs ++ [a]).length := length_eq.symm ▸ k.isLt
      have onCycle := all _ (List.mem_ofFn.mpr ⟨⟨k.val, hk⟩, rfl⟩)
      simpa only [edge_eq] using onCycle
    · intro all e member
      obtain ⟨k, rfl⟩ := List.mem_ofFn.mp member
      rw [edge_eq]
      exact all ⟨k.val, by rw [← length_eq]; exact k.isLt⟩

private theorem split_at_chord {V : Type u} {E : Edge V → Prop} {cycle : List V}
    (simple : IsSimpleCycle E cycle) (i j : Fin cycle.length)
    (nonSuccessor : j.val ≠ (i.val + 1) % cycle.length)
    (chord : E (cycle[i.val], cycle[j.val])) :
    ∃ short : List V, IsSimpleCycle E short ∧ short.length < cycle.length := by
  let n := cycle.length
  -- Walk from the target of the chord to its source, then close with the chord.
  let distance := if j.val ≤ i.val then i.val - j.val else n - j.val + i.val
  have hi := i.isLt
  have hj := j.isLt
  have distance_lt : distance < n := by dsimp [distance, n]; split <;> omega
  have endpoint : cycleShift j distance = i := by
    apply Fin.ext
    change (j.val + distance) % n = i.val
    dsimp only [distance]
    split
    · rw [show j.val + (i.val - j.val) = i.val by omega, Nat.mod_eq_of_lt hi]
    · rw [show j.val + (n - j.val + i.val) = n + i.val by omega, Nat.add_mod_left,
        Nat.mod_eq_of_lt hi]
  have short_length : distance + 1 < n := by
    apply Nat.lt_of_not_ge
    intro bound
    have full : distance + 1 = n := by omega
    apply nonSuccessor
    have eq : cycleShift i 1 = j := by
      rw [← endpoint, cycleShift_add, full]
      apply Fin.ext
      exact (Nat.add_mod_right _ _).trans (Nat.mod_eq_of_lt hj)
    exact (congrArg Fin.val eq).symm
  let short := List.ofFn fun k : Fin (distance + 1) => cycle[(cycleShift j k.val).val]
  have len : short.length = distance + 1 := List.length_ofFn
  have index (k : Nat) (hk : k < short.length) :
      short[k] = cycle[(cycleShift j k).val] := List.getElem_ofFn _
  have start : cycleShift j 0 = j := Fin.ext (by simp [cycleShift, Nat.mod_eq_of_lt hj])
  refine ⟨short, ⟨List.length_pos_iff.mp (by omega), ?_, ?_⟩, by omega⟩
  · apply List.nodup_iff_eq_of_getElem_eq.mpr
    intro a b ha hb eq
    rw [index, index] at eq
    have shifted : cycleShift j a = cycleShift j b :=
      Fin.ext (simple.2.1.eq_of_getElem_eq _ _ eq)
    have offset_ne (a b : Nat) (ab : a < b) (hb : b < short.length)
        (same : cycleShift j a = cycleShift j b) : False := by
      apply cycleShift_ne_self (cycleShift j a) (offset := b - a) (by omega) (by omega)
      rw [cycleShift_add, show a + (b - a) = b by omega, same]
    rcases Nat.lt_trichotomy a b with ab | equal | ba
    · exact (offset_ne a b ab hb shifted).elim
    · exact equal
    · exact (offset_ne b a ba ha shifted.symm).elim
  · apply (cycle_edge_iff_successors E short).mpr
    intro k
    have hk := k.isLt
    rw [index, index]
    by_cases closing : k.val = distance
    · simpa only [closing, len, Nat.mod_self, endpoint, start] using chord
    · have next : k.val + 1 < short.length := by omega
      have step := (cycle_edge_iff_successors E cycle).mp simple.2.2 (cycleShift j k.val)
      change E (cycle[(cycleShift j k.val).val],
        cycle[(cycleShift (cycleShift j k.val) 1).val]) at step
      simpa only [Nat.mod_eq_of_lt next, cycleShift_add] using step

/-- An internal chord closes a strictly shorter simple cycle in the original graph. -/
theorem chord_splits_simple_cycle {V : Type u} {E : Edge V → Prop} {cycle : List V}
    (simple : IsSimpleCycle E cycle) (_size : 4 ≤ cycle.length) (i j : Fin cycle.length)
    (_distinct : i ≠ j) (nonSuccessor : j.val ≠ (i.val + 1) % cycle.length)
    (chord : E (cycle[i.val], cycle[j.val])) :
    ∃ short : List V, IsSimpleCycle E short ∧ short.length < cycle.length :=
  split_at_chord simple i j nonSuccessor chord

/-- A shortest simple directed cycle has no internal chord, even when it has fewer than four vertices. -/
theorem shortest_cycle_is_chordless {V : Type u} {E : Edge V → Prop} {cycle : List V}
    (simple : IsSimpleCycle E cycle)
    (shortest : ∀ other, IsSimpleCycle E other → cycle.length ≤ other.length)
    (i j : Fin cycle.length) (_distinct : i ≠ j)
    (nonSuccessor : j.val ≠ (i.val + 1) % cycle.length) :
    ¬ E (cycle[i.val], cycle[j.val]) := by
  intro chord
  obtain ⟨short, shortSimple, shorter⟩ := split_at_chord simple i j nonSuccessor chord
  exact (Nat.not_lt_of_ge (shortest short shortSimple)) shorter

end QBD.Ch02

#print axioms QBD.Ch02.isolated_cycle_chordless
#print axioms QBD.Ch02.reciprocal_chord_threshold
#print axioms QBD.Ch02.chorded_cycle_asymmetric_irreflexive
#print axioms QBD.Ch02.chord_splits_simple_cycle
#print axioms QBD.Ch02.shortest_cycle_is_chordless
```

**Verification Summary:**

The machine-checked proofs establish that any chord splits a simple cycle into a strictly shorter cycle, that every shortest cycle in a general graph is chordless, and that isolated cycles of length five or more yield asymmetric perimeter chords. Dynamical proposal weighting remains outside this combinatorial module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the structural claims of **Chordlessness of Maximal Cycles** <Ref id="2.4.3" label="§2.4.3" />.

### 2.4.3.3 Commentary: Chordless Cycles {#2.4.3.3}

:::info[**Isolation of the Initial Cycle in the Chord Enumeration**]
:::

Chordlessness here is a property of the isolated initial cycle $C_k$. Each vertex has only its perimeter successor, so the only supporting two-path from that vertex follows the next two perimeter edges. The enumeration of return-chord candidates uses this isolation. An additional outgoing edge within the perimeter could supply another two-path and change the candidate list.

The closed perimeter is reminiscent of a Wilson loop, where the trace of gauge transport around a closed lattice path defines a gauge-invariant observable <Cite id="A.143" label="(Wilson, 1974)" />. The stabilizer analogy concerns the idea of specifying constraints on elementary structures. In a quantum stabilizer code, commuting operators define the codespace through their common $+1$ eigenspace <Cite id="A.57" label="(Gottesman, 1997)" />. The graph lemma establishes a claim about perimeter edges and candidate chords. Gauge transport and stabilizer operators would require additional structure.

---

### 2.4.4 Lemma: Reduction via Deletion {#2.4.4}

:::info[**Strict Descent of the Lexicographic Potential via Edge Deletion**]
:::

Let $e$ denote an edge belonging to a simple cycle $C$ of maximal length within a graph $G$ characterized by the state valuation $\Phi(G)$ (**Lexicographic Potential** <Ref id="2.3.5" label="§2.3.5" />). Then the deletion of $e$ yields a graph $G'$ satisfying the strict descent condition $\Phi(G') < \Phi(G)$.

### 2.4.4.1 Proof: Reduction via Deletion {#2.4.4.1}

:::tip[**Demonstration of Order Descent via Path Set Reduction**]
:::

**I. Cycle Families Before Deletion**

Let $G=(V,E)$ have maximal simple-cycle length $L$ and $n_L$ cycles of that length (**Lexicographic Potential** <Ref id="2.3.5" label="§2.3.5" />). Fix one maximal cycle $C$ and $e\in E(C)$. For each length $k$, define

$$
\mathcal C_k(G)=\{D\subseteq G:D\text{ is a simple directed cycle of length }k\},\qquad
\mathcal D_k(e)=\{D\in\mathcal C_k(G):e\in E(D)\}.
$$

In particular $C\in\mathcal D_L(e)$, so $|\mathcal D_L(e)|\ge1$.

**II. Exact Cycle-Set Identity**

Deletion gives $G'=(V,E\setminus\{e\})$ (**Edge Deletion Task** <Ref id="1.5.3" label="§1.5.3" />). If $D\in\mathcal C_k(G')$, all its edges lie in $E\setminus\{e\}$, so $D\in\mathcal C_k(G)$ and $e\notin E(D)$. Conversely, if $D\in\mathcal C_k(G)$ and $e\notin E(D)$, all its edges remain in $G'$, so $D\in\mathcal C_k(G')$. Thus

$$
\mathcal C_k(G')=\mathcal C_k(G)\setminus\mathcal D_k(e)
\quad\Longrightarrow\quad
|\mathcal C_k(G')|=|\mathcal C_k(G)|-|\mathcal D_k(e)|.
$$

No cycle of length greater than $L$ can appear, since every remaining cycle already belonged to $G$.

**III. The Two Potential Cases**

At length $L$,

$$
0\le|\mathcal C_L(G')|
=n_L-|\mathcal D_L(e)|\le n_L-1<n_L.
$$

If this number is positive, then $L'_{max}=L$ and

$$
\Phi(G')=(L,n_L-|\mathcal D_L(e)|)<_{lex}(L,n_L)=\Phi(G).
$$

If it is zero, no length-$L$ cycle survives, and none longer exists. Thus $L'_{max}<L$; use $L'_{max}=0$ if no cycles remain. The first coordinate then gives $\Phi(G')<_{lex}\Phi(G)$ regardless of the second coordinate.

$$
\boxed{e\in E(C),\quad |C|=L_{max}(G)
\ \Longrightarrow\ \Phi(G-e)<_{lex}\Phi(G).}
$$

Q.E.D.

### 2.4.4.2 Type-Theoretic Validation via Lean 4 Core {#2.4.4.2}

:::note[**Lean 4 Encoding of Reduction via Deletion via Finite Cycle Catalogs and Strict Descent**]
:::

Type-theoretic certification of the deletion-based cycle reduction and finite termination established in **Reduction via Deletion** <Ref id="2.4.4" label="§2.4.4" /> proceeds via the following verification strategy:

1.  **Model:** Finite directed graphs, exact catalogs of simple directed cycles, single-edge deletion filters, lexicographic cycle potentials, and finite reduction prefixes represent iterative cycle pruning.
2.  **Certified Claims:** The module certifies exactness of the finite cycle catalog, strict lexicographic potential descent whenever an edge on a maximal cycle is deleted, finite termination of strictly descending deletion sequences, and prefix completion to a maximal-cycle-free state in **Reduction via Deletion** <Ref id="2.4.4.1" label="§2.4.4.1" />.
3.  **Scope Boundary:** Strict descent is certified for deletions targeting edges of maximal cycles. General addition steps that create longer cycles are analyzed separately in the parallel-update module.

```lean
import QBD.Ch02.L2_3_5_LexicographicPotential

namespace QBD.Ch02

variable {n : Nat} {V : Type}

-- Delete an ordered edge from the finite edge set.
def deleteEdge (edges : List (Edge (Fin n))) (e : Edge (Fin n)) : List (Edge (Fin n)) :=
  edges.filter (fun a => decide (a ≠ e))

-- One pruning step removes any edge of any active cycle longer than three.
inductive PruneStep {n : Nat} : List (Edge (Fin n)) → List (Edge (Fin n)) → Prop where
  | remove {edges : List (Edge (Fin n))} {cycle : List (Fin n)} {e : Edge (Fin n)}
      (active : cycle ∈ activeCycles edges) (long : 3 < cycle.length)
      (onCycle : e ∈ indexedCycleEdges cycle) : PruneStep edges (deleteEdge edges e)

-- A counted run can follow any sequence of legal pruning choices.
inductive PruneRun {n : Nat} : Nat → List (Edge (Fin n)) → List (Edge (Fin n)) → Prop where
  | zero (edges : List (Edge (Fin n))) : PruneRun 0 edges edges
  | next {j : Nat} {start middle finish : List (Edge (Fin n))}
      (step : PruneStep start middle) (rest : PruneRun j middle finish) :
      PruneRun (j + 1) start finish

/-- Every list of allowed vertices appears at each bound at least as large as its length. -/
private theorem mem_vertexLists {vertices : List V} {bound : Nat} {cycle : List V}
    (length : cycle.length ≤ bound) (allowed : cycle ⊆ vertices) :
    cycle ∈ boundedLists vertices bound := by
  induction bound generalizing cycle with
  | zero =>
    have empty : cycle = [] := List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero length)
    simp [empty, boundedLists]
  | succ bound ih =>
    cases cycle with
    | nil => simp [boundedLists]
    | cons v rest =>
      apply List.mem_cons_of_mem
      exact List.mem_flatMap.mpr ⟨v, allowed (by simp), List.mem_map.mpr
        ⟨rest, ih (by simpa using length) (fun _ h => allowed (List.mem_cons_of_mem _ h)), rfl⟩⟩

-- Uniqueness in the bounded enumeration.
/-- Different first vertices give disjoint blocks, with no duplicates in any block. -/
private theorem vertexLists_nodup {vertices : List V} (unique : vertices.Nodup) (bound : Nat) :
    (boundedLists vertices bound).Nodup := by
  induction bound with
  | zero => simp [boundedLists]
  | succ bound ih =>
    simp only [boundedLists, List.nodup_cons, List.mem_flatMap, List.mem_map, List.cons_ne_nil,
      and_false, exists_false, not_false_eq_true, true_and]
    apply List.pairwise_flatMap.mpr
    constructor
    · intro v _
      apply List.pairwise_map.mpr
      exact ih.imp (fun ne eq => ne (List.cons.inj eq).2)
    · exact unique.imp fun ne _ hx _ hy eq => by
        obtain ⟨xs, _, rfl⟩ := List.mem_map.mp hx
        obtain ⟨ys, _, rfl⟩ := List.mem_map.mp hy
        exact ne (List.cons.inj eq).1

-- The size of a simple cycle on Fin n is at most n.
/-- Distinct vertices inject into the full finite vertex enumeration. -/
theorem simpleCycle_length_le {cycle : List (Fin n)} (simple : IsCanonicalCycle cycle) :
    cycle.length ≤ n := by
  simpa using simple.1.length_le_of_subset (fun a _ => List.mem_finRange a)

-- Exactness of the cycle catalog.
/-- The catalog lists precisely the canonical simple cycles and lists each once. -/
theorem cycle_catalog_exact (n : Nat) :
    (cycleCatalog n).Nodup ∧
    (∀ cycle, cycle ∈ cycleCatalog n ↔ IsCanonicalCycle cycle) := by
  constructor
  · exact (vertexLists_nodup (List.nodup_finRange n) n).filter _
  · intro cycle
    have check : simpleCycleCheck cycle = true ↔ IsCanonicalCycle cycle := by
      cases cycle with
      | nil => simp [simpleCycleCheck, IsCanonicalCycle]
      | cons start rest =>
        simp only [simpleCycleCheck, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq,
          IsCanonicalCycle]
        exact ⟨fun ⟨distinct, minimum⟩ => ⟨distinct, start, rest, rfl, minimum⟩,
          fun ⟨distinct, a, tail, eq, minimum⟩ => by cases eq; exact ⟨distinct, minimum⟩⟩
    simp only [cycleCatalog, List.mem_filter, check]
    exact ⟨And.right, fun simple =>
      ⟨mem_vertexLists (simpleCycle_length_le simple) (fun a _ => List.mem_finRange a), simple⟩⟩

-- Active cycle membership.
/-- An active cycle is simple, canonical, and uses only active edges. -/
theorem mem_activeCycles {edges : List (Edge (Fin n))} {cycle : List (Fin n)} :
    cycle ∈ activeCycles edges ↔ IsCanonicalCycle cycle ∧ ∀ e ∈ indexedCycleEdges cycle, e ∈ edges := by
  simp [activeCycles, (cycle_catalog_exact n).2, List.all_eq_true]

-- Edge membership after deletion.
/-- Deletion keeps precisely the old edges other than the selected pair. -/
theorem mem_deleteEdge {edges : List (Edge (Fin n))} {e a : Edge (Fin n)} :
    a ∈ deleteEdge edges e ↔ a ∈ edges ∧ a ≠ e := by
  simp [deleteEdge]

-- Exact cycle survival under edge deletion.
/-- A cycle remains active precisely when it was active and did not traverse the deleted edge. -/
theorem deletion_cycle_filter (edges : List (Edge (Fin n))) (e : Edge (Fin n))
    (cycle : List (Fin n)) :
    cycle ∈ activeCycles (deleteEdge edges e) ↔ cycle ∈ activeCycles edges ∧
      e ∉ indexedCycleEdges cycle := by
  simp only [mem_activeCycles, mem_deleteEdge]
  constructor
  · rintro ⟨simple, keep⟩
    exact ⟨⟨simple, fun a ha => (keep a ha).1⟩, fun he => (keep e he).2 rfl⟩
  · rintro ⟨⟨simple, old⟩, avoids⟩
    exact ⟨simple, fun a ha => ⟨old a ha, fun eq => avoids (eq ▸ ha)⟩⟩

-- Preservation of the order of surviving length classes.
/-- Filtering a length class by the deleted edge yields the new length class as a list. -/
private theorem cyclesAt_deleteEdge (edges : List (Edge (Fin n))) (e : Edge (Fin n)) (k : Nat) :
    cyclesAt (deleteEdge edges e) k = (cyclesAt edges k).filter (fun c => !usesEdge e c) := by
  simp only [cyclesAt, activeCycles, List.filter_filter]
  apply List.filter_congr
  intro cycle _
  apply Bool.eq_iff_iff.mpr
  simp only [Bool.and_eq_true, Bool.not_eq_true', usesEdge, decide_eq_true_eq, decide_eq_false_iff_not,
    List.all_eq_true, mem_deleteEdge]
  constructor
  · rintro ⟨length, keep⟩
    exact ⟨fun he => (keep e he).2 rfl, length, fun a ha => (keep a ha).1⟩
  · rintro ⟨avoid, length, old⟩
    exact ⟨length, fun a ha => ⟨old a ha, fun eq => avoid (eq ▸ ha)⟩⟩

-- Every length-class count loses exactly the cycles through the deleted edge.
/-- The new count is the old count minus the count of active cycles of that length through the edge. -/
theorem deletion_cycle_count (edges : List (Edge (Fin n))) (e : Edge (Fin n)) (k : Nat) :
    (cyclesAt (deleteEdge edges e) k).length =
      (cyclesAt edges k).length - ((cyclesAt edges k).filter (usesEdge e)).length := by
  rw [cyclesAt_deleteEdge]
  have partition := List.countP_eq_countP_filter_add (cyclesAt edges k) (fun _ => true) (usesEdge e)
  simp only [List.countP_true] at partition
  omega

-- The longest length is bounded by any common bound on active lengths.
/-- This includes the empty graph, whose longest-cycle length is zero. -/
theorem longestCycle_le {edges : List (Edge (Fin n))} {bound : Nat}
    (upper : ∀ c ∈ activeCycles edges, c.length ≤ bound) : longestCycle edges ≤ bound := by
  unfold longestCycle
  cases h : ((activeCycles edges).map List.length).max? with
  | none => exact Nat.zero_le _
  | some m => exact (List.max?_le_iff h).mpr (by simpa using upper)

-- Every active cycle is bounded by the maximum.
/-- Membership supplies a lower bound on the longest active length. -/
theorem length_le_longestCycle {edges : List (Edge (Fin n))} {c : List (Fin n)}
    (active : c ∈ activeCycles edges) : c.length ≤ longestCycle edges :=
  List.le_max?_getD_of_mem (List.mem_map_of_mem active)

-- Removing an edge cannot increase the longest cycle.
/-- Every surviving cycle belonged to the old graph, so no greater length appears. -/
theorem longest_cycle_nonincrease (edges : List (Edge (Fin n))) (e : Edge (Fin n)) :
    longestCycle (deleteEdge edges e) ≤ longestCycle edges :=
  longestCycle_le fun c hc => length_le_longestCycle ((deletion_cycle_filter edges e c).mp hc).1

-- Strict lexicographic descent at a maximal-cycle deletion.
/-- If a maximal cycle is hit, the maximal length drops or its multiplicity strictly decreases. -/
theorem maximal_cycle_deletion_descends {edges : List (Edge (Fin n))}
    {e : Edge (Fin n)} {c : List (Fin n)} (active : c ∈ activeCycles edges)
    (maximal : c.length = longestCycle edges) (hit : e ∈ indexedCycleEdges c) :
    Prod.Lex (· < ·) (· < ·) (potential (deleteEdge edges e)) (potential edges) := by
  let L := longestCycle edges
  let new := deleteEdge edges e
  have positive : 0 < L := by
    obtain ⟨_, start, rest, eq, _⟩ := (mem_activeCycles.mp active).1
    change 0 < longestCycle edges
    rw [← maximal, eq]
    simp
  have destroyed : 0 < ((cyclesAt edges L).filter (usesEdge e)).length := by
    apply List.length_pos_iff.mpr
    exact List.ne_nil_of_mem (a := c) (by simp [cyclesAt, active, maximal, L, usesEdge, hit])
  by_cases survivors : 0 < (cyclesAt new L).length
  · obtain ⟨d, hd⟩ := List.exists_mem_of_ne_nil _ (List.length_pos_iff.mp survivors)
    have data : d ∈ activeCycles new ∧ d.length = L := by simpa [cyclesAt] using hd
    have same : longestCycle new = L := by
      have lower := length_le_longestCycle data.1
      exact Nat.le_antisymm (longest_cycle_nonincrease edges e) (data.2 ▸ lower)
    have count := deletion_cycle_count edges e L
    change (cyclesAt new L).length =
      (cyclesAt edges L).length - ((cyclesAt edges L).filter (usesEdge e)).length at count
    change Prod.Lex (· < ·) (· < ·)
      (longestCycle new, (cyclesAt new (longestCycle new)).length) (L, (cyclesAt edges L).length)
    rw [same]
    exact Prod.Lex.right L (by change (cyclesAt new L).length < _; omega)
  · have lower : longestCycle new ≤ L - 1 := longestCycle_le fun d hd => by
      have upper := length_le_longestCycle ((deletion_cycle_filter edges e d).mp hd).1
      have ne : d.length ≠ L := by
        intro eq
        have member : d ∈ cyclesAt new L := by simp [cyclesAt, hd, eq]
        exact survivors (List.length_pos_iff.mpr (List.ne_nil_of_mem member))
      omega
    exact Prod.Lex.left _ _ (show longestCycle new < L by omega)

-- The pruning edge budget for arbitrary legal prefixes.
/-- Each legal step removes one existing edge and keeps the edge list free of duplicates. -/
theorem pruning_edge_count {start finish : List (Edge (Fin n))} {j : Nat}
    (run : PruneRun j start finish) (unique : start.Nodup) :
    finish.length = start.length - j ∧ j ≤ start.length ∧ finish.Nodup := by
  induction run with
  | zero => exact ⟨by simp, Nat.zero_le _, unique⟩
  | @next j edges middle finish step rest ih =>
    cases step with
    | @remove cycle e active _ onCycle =>
      have present := (mem_activeCycles.mp active).2 e onCycle
      have nonempty := List.length_pos_iff.mpr (List.ne_nil_of_mem present)
      have filtered : (deleteEdge edges e).Nodup := unique.filter _
      have one : (deleteEdge edges e).length = edges.length - 1 := by
        have erase : edges.erase e = deleteEdge edges e := by
          rw [unique.erase_eq_filter]
          rfl
        rw [← erase, List.length_erase_of_mem present]
      obtain ⟨count, bounded, finishUnique⟩ := ih filtered
      exact ⟨by omega, by omega, finishUnique⟩

-- A nonterminal graph always supplies a pruning edge.
/-- Any active cycle longer than three has an edge that can legally be removed. -/
theorem pruning_progress {edges : List (Edge (Fin n))} (long : 3 < longestCycle edges) :
    ∃ finish, PruneStep edges finish := by
  by_cases existsLong : ∃ c ∈ activeCycles edges, 3 < c.length
  · obtain ⟨cycle, active, size⟩ := existsLong
    have nonempty : indexedCycleEdges cycle ≠ [] := by
      apply List.length_pos_iff.mp
      simpa [indexedCycleEdges] using (show 0 < cycle.length by omega)
    obtain ⟨e, he⟩ := List.exists_mem_of_ne_nil _ nonempty
    exact ⟨_, .remove active size he⟩
  · have bound := longestCycle_le (edges := edges) (bound := 3) fun c hc => by
      exact Nat.le_of_not_gt (fun size => existsLong ⟨c, hc, size⟩)
    exact False.elim (Nat.not_lt_of_ge bound long)

-- Termination of deletion-only pruning.
/-- Every finite state can reach a graph with longest cycle at most three within its edge budget.
The same theorem applies after any legal prefix, using the remaining edge count. -/
theorem pruning_terminates (edges : List (Edge (Fin n))) (unique : edges.Nodup) :
    ∃ j finish, PruneRun j edges finish ∧ j ≤ edges.length ∧ longestCycle finish ≤ 3 := by
  by_cases done : longestCycle edges ≤ 3
  · exact ⟨0, edges, .zero edges, Nat.zero_le _, done⟩
  · obtain ⟨next, step⟩ := pruning_progress (Nat.lt_of_not_ge done)
    obtain ⟨count, positive, nextUnique⟩ := pruning_edge_count (.next step (.zero next)) unique
    have decreases : next.length < edges.length := by omega
    obtain ⟨j, finish, rest, bounded, terminal⟩ := pruning_terminates next nextUnique
    exact ⟨j + 1, finish, .next step rest, by omega, terminal⟩
termination_by edges.length

-- Completion after arbitrary legal pruning choices.
/-- Every legal prefix can be extended to a terminal state within the original edge budget. -/
theorem pruning_prefix_completes {start current : List (Edge (Fin n))} {j : Nat}
    (run : PruneRun j start current) (unique : start.Nodup) :
    ∃ extra finish, PruneRun extra current finish ∧ j + extra ≤ start.length ∧
      longestCycle finish ≤ 3 := by
  obtain ⟨remaining, used, currentUnique⟩ := pruning_edge_count run unique
  obtain ⟨extra, finish, suffix, bounded, terminal⟩ := pruning_terminates current currentUnique
  exact ⟨extra, finish, suffix, by omega, terminal⟩

end QBD.Ch02

#print axioms QBD.Ch02.cycle_catalog_exact
#print axioms QBD.Ch02.deletion_cycle_filter
#print axioms QBD.Ch02.maximal_cycle_deletion_descends
#print axioms QBD.Ch02.pruning_terminates
#print axioms QBD.Ch02.pruning_prefix_completes
```

**Verification Summary:**

The machine-checked proofs confirm that deleting an edge belonging to a maximal simple cycle strictly decreases the lexicographic cycle potential, ensuring finite termination and prefix completion to a state free of cycles above the target length. Concurrent chord accretion is treated separately from pure deletion. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the reduction claims of **Reduction via Deletion** <Ref id="2.4.4" label="§2.4.4" />.

### 2.4.4.3 Commentary: Reduction Properties {#2.4.4.3}

:::info[**Thermodynamic Regulation of Graph Density via Cycle Dissolution**]
:::

Reduction via deletion describes the physical mechanism by which edge removal systematically decreases local cycle density across the network. In the absence of an active pruning operation, the unconstrained generative drive of edge addition would relentlessly increase relational connectivity. This structural runaway would quickly collapse the causal graph into a hyper-dense, all-to-all connected network that completely lacks spatial locality and meaningful metric distance.

Edge deletion operates as the thermodynamic cooling agent of the pre-geometric vacuum, selectively dissolving redundant relational connections to regulate graph dimensionality. By counteracting generative expansion, deletion preserves sparse connectivity patterns and maintains low-dimensional manifold structures near critical point equilibria. This essential balancing mechanism ensures that the emergent spacetime fabric retains well-defined spatial locality, finite informational capacity, and stable physical coordinates across all macroscopic scales.

Deletion destroys precisely the cycles that use the deleted edge; it cannot create new ones. This monotonicity is why the descent proof does not require the maximal cycle to be chordless or to be the only maximal cycle. The argument concerns deletion by itself. An atomic operation that also adds edges needs a separate bound on the cycles created by those additions before the same potential conclusion can be applied to the combined update.

---

### 2.4.5 Lemma: Decrease in Parallel Updates {#2.4.5}

:::info[**Net Reduction of Topological Complexity via Parallel Rewriting**]
:::

Let the isolated-cycle benchmark perform its single chord-addition phase followed by deletion-only pruning of cycles longer than three. Then it uses at most $k$ additions and $2\cdot k$ deletions, and its final cycle potential is smaller than that of its initial $C_k$ (**Chordlessness of Maximal Cycles** <Ref id="2.4.3" label="§2.4.3" />).

### 2.4.5.1 Proof: Decrease in Parallel Updates {#2.4.5.1}

:::tip[**Verification of Net Descent via Atomic Parallel Rewriting**]
:::

**I. Finite Edge Budget**

The input has $k$ edges. The frozen perimeter list has $k$ distinct proposed chords, so the addition phase leaves at most $2\cdot k$ edges.

**II. Deletion Termination**

Each pruning step selects an existing edge of a cycle longer than three and removes it. If $m_j$ is the current edge count, then $m_{j+1}=m_j-1$. After $j$ removals the edge count is

$$
m_j=m_0+\sum_{\ell=0}^{j-1}(m_{\ell+1}-m_\ell)
=m_0+\sum_{\ell=0}^{j-1}(-1)=m_0-j\ge0.
$$

Thus $j\le m_0\le2k$. A remaining cycle of length greater than three supplies an edge for one more deletion. At $j=m_0$ there are no edges, so the loop must stop by then with no cycle longer than three.

**III. Final Potential**

The initial longest cycle has length $k\ge4$. The final graph has $L_{\max}\le3<k$. Hence its lexicographic cycle potential is strictly smaller regardless of its remaining cycle multiplicity. The separate maximal-cycle edge-deletion lemma supplies strict lexicographic descent when that more specific deletion choice is used (**Reduction via Deletion** <Ref id="2.4.4" label="§2.4.4" />). The implementation's arbitrary long-cycle choice is certified here by edge count instead.

**IV. Mutation Bound**

$$
N_{\mathrm{add}}\le k,\qquad N_{\mathrm{delete}}\le2k,\qquad
N_{\mathrm{add}}+N_{\mathrm{delete}}\le3k.
$$

These are the claimed mutation and final-potential bounds (**Decrease in Parallel Updates** <Ref id="2.4.5" label="§2.4.5" />).

Q.E.D.

### 2.4.5.2 Type-Theoretic Validation via Lean 4 Core {#2.4.5.2}

:::note[**Lean 4 Encoding of Decrease in Parallel Updates via Benchmark Bounds and Termination**]
:::

Type-theoretic certification of the parallel-update bounds and isolated-cycle termination established in **Decrease in Parallel Updates** <Ref id="2.4.5" label="§2.4.5" /> proceeds via the following verification strategy:

1.  **Model:** Finite chord addition budgets, isolated-cycle benchmark progressions, and lexicographic potential bounds represent synchronous parallel accretion and pruning cycles.
2.  **Certified Claims:** The module certifies the finite addition budget bound, exact potential progression on the isolated-cycle benchmark, and finite termination of the benchmark update schedule in **Decrease in Parallel Updates** <Ref id="2.4.5.1" label="§2.4.5.1" />.
3.  **Scope Boundary:** Termination is certified under the stated addition budget and isolated-cycle benchmark hypotheses. Arbitrary concurrent merges in general ambient graphs can transiently increase potential as noted in the commentary.

```lean
import QBD.Ch02.L2_4_4_ReductionViaDeletion
import QBD.Ch02.L2_4_3_ChordlessnessOfMaximalCycles

namespace QBD.Ch02

variable {n : Nat}

-- The perimeter of the isolated cycle is the increasing enumeration with a closing edge.
def perimeter (n : Nat) : List (Edge (Fin n)) := indexedCycleEdges (List.finRange n)

-- Return chords are indexed by the target vertex.
def indexedReturnChord (i : Fin n) : Edge (Fin n) :=
  (⟨(i.val + 2) % n, Nat.mod_lt _ (Nat.zero_lt_of_lt i.isLt)⟩, i)

-- Phase one inserts the selected subset of the frozen return-chord candidates.
def chordedPerimeter (selected : List (Fin n)) : List (Edge (Fin n)) :=
  perimeter n ++ selected.map indexedReturnChord

/-- Its edge list has length n and the source coordinate recovers the perimeter index. -/
private theorem perimeter_size (n : Nat) : (perimeter n).length = n ∧ (perimeter n).Nodup := by
  constructor
  · simp [perimeter, indexedCycleEdges]
  · apply List.nodup_iff_eq_of_getElem_eq.mpr
    intro i j hi hj eq
    simpa [perimeter, indexedCycleEdges] using congrArg (fun e : Edge (Fin n) => e.1.val) eq

-- The isolated perimeter itself witnesses the initial maximum.
/-- The full canonical cycle has length n, and simplicity bounds every other length by n. -/
theorem isolated_perimeter_longest (size : 4 ≤ n) : longestCycle (perimeter n) = n := by
  have simple : IsCanonicalCycle (List.finRange n) := by
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
    exact ⟨List.nodup_finRange _, 0, _, List.finRange_succ, fun v _ => Nat.zero_le v.val⟩
  have active : List.finRange n ∈ activeCycles (perimeter n) :=
    mem_activeCycles.mpr ⟨simple, fun _ he => he⟩
  exact Nat.le_antisymm
    (longestCycle_le fun _ hc => simpleCycle_length_le (mem_activeCycles.mp hc).1)
    (by simpa using length_le_longestCycle active)

-- Return chords are fresh relative to the perimeter.
/-- A perimeter edge and a return chord cannot coincide when the perimeter has length at least four. -/
private theorem returnChord_not_perimeter (size : 4 ≤ n) (i : Fin n) :
    indexedReturnChord i ∉ perimeter n := by
  intro member
  obtain ⟨j, eq⟩ := List.mem_ofFn.mp member
  have source := congrArg (fun e : Edge (Fin n) => e.1.val) eq
  have target := congrArg (fun e : Edge (Fin n) => e.2.val) eq
  simp [indexedReturnChord] at source target
  rw [source, Nat.mod_add_mod] at target
  have within := i.isLt
  by_cases wraps : n ≤ i.val + 2 + 1
  · rw [Nat.mod_eq_sub_mod wraps,
      Nat.mod_eq_of_lt (by omega : i.val + 2 + 1 - n < n)] at target
    omega
  · rw [Nat.mod_eq_of_lt (by omega : i.val + 2 + 1 < n)] at target
    omega

-- Phase-one addition and edge budgets.
/-- A subset of the n indexed return chords supplies at most n distinct new edges,
and the resulting graph has at most twice the perimeter's edge count. -/
theorem parallel_addition_budget (size : 4 ≤ n) (selected : List (Fin n))
    (distinct : selected.Nodup) :
    selected.length ≤ n ∧ (chordedPerimeter selected).Nodup ∧
    (chordedPerimeter selected).length = n + selected.length ∧
    (chordedPerimeter selected).length ≤ 2 * n := by
  have bounded : selected.length ≤ n := by
    simpa using distinct.length_le_of_subset (fun a _ => List.mem_finRange a)
  have chordsUnique : (selected.map indexedReturnChord).Nodup :=
    List.pairwise_map.mpr (distinct.imp (fun ne eq => ne (congrArg Prod.snd eq)))
  have unique : (chordedPerimeter selected).Nodup := by
    apply List.nodup_append.mpr
    refine ⟨(perimeter_size n).2, chordsUnique, ?_⟩
    intro e old a added eq
    obtain ⟨i, _, rfl⟩ := List.mem_map.mp added
    exact returnChord_not_perimeter size i (eq ▸ old)
  have count : (chordedPerimeter selected).length = n + selected.length := by
    simp [chordedPerimeter, (perimeter_size n).1]
  exact ⟨bounded, unique, count, by omega⟩

-- Guarantees for every terminal result of the two-phase benchmark.
/-- Every completed deletion run meets the deletion and total mutation budgets
and ends at a strictly smaller potential than the original isolated perimeter. -/
theorem parallel_benchmark_bounds (size : 4 ≤ n) {selected : List (Fin n)}
    (distinct : selected.Nodup) {j : Nat} {finish : List (Edge (Fin n))}
    (run : PruneRun j (chordedPerimeter selected) finish) (terminal : longestCycle finish ≤ 3) :
    finish.length = (chordedPerimeter selected).length - j ∧
    j ≤ (chordedPerimeter selected).length ∧ (chordedPerimeter selected).length ≤ 2 * n ∧
    selected.length + j ≤ 3 * n ∧
    Prod.Lex (· < ·) (· < ·) (potential finish) (potential (perimeter n)) := by
  obtain ⟨adds, unique, _, budget⟩ := parallel_addition_budget size selected distinct
  obtain ⟨count, deletes, _⟩ := pruning_edge_count run unique
  refine ⟨count, deletes, budget, by omega, Prod.Lex.left _ _ ?_⟩
  rw [isolated_perimeter_longest size]
  omega

-- Termination of the two-phase benchmark within the perimeter budget.
/-- Every permissible chord selection has a completed pruning run in at most 2n deletions.
Every legal prefix obeys the same bound by the pruning edge count. -/
theorem parallel_benchmark_terminates (size : 4 ≤ n) (selected : List (Fin n))
    (distinct : selected.Nodup) :
    ∃ j finish, PruneRun j (chordedPerimeter selected) finish ∧ j ≤ 2 * n ∧
      longestCycle finish ≤ 3 := by
  obtain ⟨_, unique, _, budget⟩ := parallel_addition_budget size selected distinct
  obtain ⟨j, finish, run, deletes, terminal⟩ := pruning_terminates _ unique
  exact ⟨j, finish, run, Nat.le_trans deletes budget, terminal⟩

end QBD.Ch02

#print axioms QBD.Ch02.parallel_addition_budget
#print axioms QBD.Ch02.parallel_benchmark_bounds
#print axioms QBD.Ch02.parallel_benchmark_terminates
```

**Verification Summary:**

The machine-checked proofs establish the finite chord addition budget and verify exact potential bounds and finite termination for the isolated-cycle parallel update benchmark. Unrestricted concurrent merges on general ambient graphs remain outside this benchmark certificate. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the update claims of **Decrease in Parallel Updates** <Ref id="2.4.5" label="§2.4.5" />.

### 2.4.5.3 Commentary: Potential Increase after a Merge {#2.4.5.3}

:::info[**Potential Increase in a Merge Followed by a Perimeter Deletion**]
:::

The atomic cycle reduction $\mathcal{R}_{\text{atom}}$ functions as the thermodynamic engine driving discrete spacetime toward geometric equilibrium. Rather than executing a two-phase pipeline where intermediate unpruned chord networks could temporarily introduce dense cross-chords (such as the inscribed chord pentagram of an unpruned 5-cycle), the physical QBD substrate couples chord instantiation with perimeter edge pruning in a single atomic tick.

On an isolated directed six-cycle with vertices $0,\ldots,5$, every vertex has just its perimeter successor. The original perimeter is therefore the only simple cycle in the input. The unguarded frozen batch inserts the return chords $i\to i-2\pmod 6$. After deleting $0\to1$, label a surviving perimeter edge by $P$ and a new chord by $C$. Two distinct simple six-cycles survive.

$$
\begin{aligned}
0&\xrightarrow{C}4\xrightarrow{C}2\xrightarrow{P}3\xrightarrow{C}1\xrightarrow{C}5\xrightarrow{P}0,\\
0&\xrightarrow{C}4\xrightarrow{P}5\xrightarrow{C}3\xrightarrow{C}1\xrightarrow{P}2\xrightarrow{C}0.
\end{aligned}
$$

Each $P$ step adds one modulo six and avoids the deleted edge. Each $C$ step subtracts two modulo six. Each sequence visits all six vertices before returning to $0$, and their successors at $4$ differ, so the cycles are distinct even up to rotation. The six-vertex bound therefore gives $L_{\max}=6$ and $N_6\ge2$ after this merge and deletion. The output potential is at least $(6,2)$, above the initial $(6,1)$ (**Lexicographic Potential** <Ref id="2.3.5" label="§2.3.5" />).

The finite edge budget establishes descent between the initial and terminal benchmark states (**Decrease in Parallel Updates** <Ref id="2.4.5" label="§2.4.5" />). At a deletion-only step, removing an edge of a current longest cycle gives strict descent (**Reduction via Deletion** <Ref id="2.4.4" label="§2.4.4" />). A descent claim for the combined step therefore requires a separate estimate on the cycles introduced by the merge.

---

### 2.4.6 Lemma: Sequential Constructor Diamond {#2.4.6}

:::info[**Sequential Constructor Diamond via Order Independence of Two Overlapping Sequential Additions**]
:::

Let the four endpoints $v,w,u,x$ be distinct, both paths $v\to w\to u$ and $w\to u\to x$ pass PUC and the bounded reverse-witness guard, and the chord heights dominate old outgoing heights at their respective targets. Then both candidate admissions are preserved in either sequential order and the final active timestamped graph is the same.

### 2.4.6.1 Proof: Sequential Constructor Diamond {#2.4.6.1}

:::tip[**Sequential Constructor Diamond via Preservation of Candidate Data under the Other Addition**]
:::

**I. Candidate Paths and Source Maxima**

Write $e_1=(u,v)$, $e_2=(x,w)$, and let $E_j=E\cup\{e_j\}$. A new two-path from $w$ to $x$ in $E_1$ must use $e_1$ either as $(w,y)$ or as $(y,x)$. The first alternative forces $w=u$ and the second $x=v$. Both contradict distinctness. Neither $(w,x)$ nor $(x,w)$ equals $e_1$. Thus the candidate $w\to u\to x$ and both endpoint exclusions are unchanged (**Geometric Constructibility** <Ref id="2.3.1" label="§2.3.1" />).

For a new two-path from $v$ to $u$ in $E_2$, $e_2=(v,y)$ would force $v=x$ and $e_2=(y,u)$ would force $u=w$. Again neither is possible, and $e_2$ differs from both $(v,u)$ and $(u,v)$. The source maxima satisfy

$$
\begin{aligned}
\operatorname{In}_{E_1}(x)&=\operatorname{In}_E(x) && (v\ne x),\\
\operatorname{In}_{E_2}(u)&=\operatorname{In}_E(u) && (w\ne u).
\end{aligned}
$$

The retained old heights on these incoming sets are the same, so the height assigned to $e_2$ after $e_1$ is $h_2$, and that assigned to $e_1$ after $e_2$ is $h_1$.

**II. Exclusion of New Reverse Witnesses**

If a reverse witness from $w$ to $x$ after inserting $e_1$ uses $e_1$, that edge enters $v\ne x$, so the witness has a next edge $(v,z)\in E$. Strict increase would require

$$
h_1<H(v,z)\le \max_{(v,y)\in E}H(v,y)\le h_1.
$$

Similarly a new reverse witness from $v$ to $u$ using $e_2$ must leave $w\ne u$ along $(w,z)\in E$, requiring

$$
h_2<H(w,z)\le\max_{(w,y)\in E}H(w,y)\le h_2.
$$

Both inequalities are impossible. All other witnesses use only old edges, whose heights and common vertex-count cutoff are unchanged.

**III. Equality of the Two Outputs**

In both orders the output edge set is $E\cup\{e_1,e_2\}$. At any output edge $y$, both height functions equal

$$
H_*(y)=
\begin{cases}
H(y),&y\in E,\\
h_1,&y=e_1,\\
h_2,&y=e_2.
\end{cases}
$$

This proves equality as active timestamped graphs (**Sequential Constructor Diamond** <Ref id="2.4.6" label="§2.4.6" />).

Q.E.D.

### 2.4.6.2 Type-Theoretic Validation via Lean 4 Core {#2.4.6.2}

:::note[**Lean 4 Encoding of Sequential Constructor Diamond via Increasing-Path Preservation**]
:::

Type-theoretic certification of the sequential constructor diamond and monotone-path preservation established in **Sequential Constructor Diamond** <Ref id="2.4.6" label="§2.4.6" /> proceeds via the following verification strategy:

1.  **Model:** Timestamped directed graphs, two non-interfering sequential chord insertions, strictly increasing edge paths, and source-side creation heights represent sequential commutation.
2.  **Certified Claims:** The module certifies that non-interfering sequential insertions preserve strictly increasing edge paths and satisfy the sequential constructor diamond yielding identical adjacency and heights regardless of insertion order in **Sequential Constructor Diamond** <Ref id="2.4.6.1" label="§2.4.6.1" />.
3.  **Scope Boundary:** Commutation requires the explicit non-interference hypotheses between the two candidate chords. Interfering proposals sharing endpoints can yield order-dependent heights as separated in the confluence module.

```lean
import QBD.Ch02.L2_4_2_ConstructorConfluence

namespace QBD.Ch02

variable {V : Type}

-- Insert one fresh chord at its computed height.
def insertChord [DecidableEq V] (G : RelTimestampedGraph V) (chord : Edge V)
    (h : Nat) : RelTimestampedGraph V where
  E := fun e => G.edges e ∨ e = chord
  H := fun e => if e = chord then h else G.height e

-- Strictly increasing timestamps along successive edges, as in the asymmetry baseline.


-- The bounded constructor guard uses simple reverse paths ending below the proposed height.
def HasReverseWitness (G : RelTimestampedGraph V) (cutoff : Nat) (start finish : V)
    (height : Nat) : Prop :=
  ∃ (path : List (Edge V)) (last : Edge V),
    2 ≤ path.length ∧ path.length ≤ cutoff ∧
    DirectedEdgePath G.edges start finish path ∧ IsAdjacentHeightIncreasing G.height path ∧
    (start :: path.map Prod.snd).Nodup ∧ path.getLast? = some last ∧ G.height last < height

-- Admission includes an absent return chord, PUC, the snapshot height, and the reverse guard.
structure AdmissibleChord (G : RelTimestampedGraph V) (cutoff : Nat)
    (start middle finish : V) (height : Nat) : Prop where
  fresh : ¬ G.edges (finish, start)
  puc : IsCompliant2Path (fun a b => G.edges (a, b)) start middle finish
  creation : IsCreationHeight G finish height
  guard : ¬ HasReverseWitness G cutoff start finish height

-- Membership and height of an ordered pair unaffected by an insertion.
/-- Every pair distinct from the inserted chord keeps its old membership and height. -/
private theorem insertChord_other [DecidableEq V] (G : RelTimestampedGraph V)
    {chord pair : Edge V} (h : Nat) (different : pair ≠ chord) :
    ((insertChord G chord h).edges pair ↔ G.edges pair) ∧
    (insertChord G chord h).height pair = G.height pair := by
  simp [insertChord, RelTimestampedGraph.edges, RelTimestampedGraph.height, different]

/-- Every strictly increasing path ending away from the new chord's target avoids that chord
and remains the same strictly increasing path in the old snapshot, at any path length. -/
theorem increasing_path_after_insert [DecidableEq V] (G : RelTimestampedGraph V)
    (chord : Edge V) (h : Nat) (finish : V) (different : chord.2 ≠ finish)
    (dominates : ∀ z, G.edges (chord.2, z) → G.height (chord.2, z) ≤ h)
    (path : List (Edge V)) (start : V)
    (directed : DirectedEdgePath (insertChord G chord h).edges start finish path)
    (monotone : IsAdjacentHeightIncreasing (insertChord G chord h).height path) :
    (∀ e ∈ path, e ≠ chord) ∧
    DirectedEdgePath G.edges start finish path ∧ IsAdjacentHeightIncreasing G.height path := by
  induction path generalizing start with
  | nil => exact ⟨by simp, directed, trivial⟩
  | cons e rest ih =>
    obtain ⟨active, linked, tailPath⟩ := directed
    have tailMonotone : IsAdjacentHeightIncreasing (insertChord G chord h).height rest := by
      cases rest with
      | nil => trivial
      | cons => exact monotone.2
    obtain ⟨avoids, oldTail, oldMonotone⟩ := ih e.2 tailPath tailMonotone
    have firstOther : e ≠ chord := by
      intro eq
      subst e
      cases rest with
      | nil => exact different tailPath
      | cons next more =>
        obtain ⟨nextOld, nextSource, _⟩ := oldTail
        have nextOther := avoids next (by simp)
        have comparison := monotone.1
        have upper : G.height next ≤ h := by
          cases next
          cases nextSource
          exact dominates _ nextOld
        change (insertChord G chord h).height chord < (insertChord G chord h).height next
          at comparison
        rw [(insertChord_other G h nextOther).2] at comparison
        have chordHeight : (insertChord G chord h).height chord = h := by simp [insertChord, RelTimestampedGraph.height]
        rw [chordHeight] at comparison
        exact Nat.not_lt_of_ge upper comparison
    have firstOld := insertChord_other G h firstOther
    refine ⟨?_, ⟨firstOld.1.mp active, linked, oldTail⟩, ?_⟩
    · intro a ha
      rcases List.mem_cons.mp ha with eq | tail
      · exact eq.symm ▸ firstOther
      · exact avoids a tail
    · cases rest with
      | nil => trivial
      | cons next more =>
        have comparison := monotone.1
        change (insertChord G chord h).height e < (insertChord G chord h).height next
          at comparison
        rw [firstOld.2, (insertChord_other G h (avoids next (by simp))).2] at comparison
        exact ⟨comparison, oldMonotone⟩

-- Preserve the other candidate's local data after a single insertion.
/-- A chord away from the relevant incoming and outgoing sets preserves the candidate,
including its original height and its bounded reverse-witness guard. -/
private theorem admission_after_insert [DecidableEq V] (G : RelTimestampedGraph V)
    {a b start middle finish : V} {cutoff h hOther : Nat}
    (differentStart : a ≠ start) (differentSource : a ≠ finish)
    (differentTarget : b ≠ finish)
    (dominates : ∀ z, G.edges (b, z) → G.height (b, z) ≤ h)
    (candidate : AdmissibleChord G cutoff start middle finish hOther) :
    AdmissibleChord (insertChord G (a, b) h) cutoff start middle finish hOther ∧
    (∀ z, ((insertChord G (a, b) h).edges (z, finish) ↔ G.edges (z, finish)) ∧
      (insertChord G (a, b) h).height (z, finish) = G.height (z, finish)) := by
  let updated := insertChord G (a, b) h
  have outgoing (z : V) : updated.edges (start, z) ↔ G.edges (start, z) :=
    (insertChord_other G h (fun eq => differentStart (congrArg Prod.fst eq).symm)).1
  have incoming (z : V) : (updated.edges (z, finish) ↔ G.edges (z, finish)) ∧
      updated.height (z, finish) = G.height (z, finish) :=
    insertChord_other G h (fun eq => differentTarget (congrArg Prod.snd eq).symm)
  have unchangedReturn : updated.edges (finish, start) ↔ G.edges (finish, start) :=
    (insertChord_other G h (fun eq => differentSource (congrArg Prod.fst eq).symm)).1
  refine ⟨⟨fun present => candidate.fresh (unchangedReturn.mp present), ?_, ?_, ?_⟩, incoming⟩
  · obtain ⟨first, second, noBypass, unique⟩ := candidate.puc
    exact ⟨(outgoing middle).mpr first, (incoming middle).1.mpr second,
      fun bypass => noBypass ((outgoing finish).mp bypass), fun z path =>
        unique z ⟨(outgoing z).mp path.1, (incoming z).1.mp path.2⟩⟩
  · have creation := candidate.creation
    change IsCreationHeight updated finish hOther
    simpa only [IsCreationHeight, fun z => (incoming z).1, fun z => (incoming z).2] using creation
  · rintro ⟨path, last, minimum, bound, directed, mono, simple, endpoint, below⟩
    obtain ⟨avoids, oldPath, oldMono⟩ :=
      increasing_path_after_insert G (a, b) h finish differentTarget dominates path start
        directed mono
    have lastOther := avoids last (List.mem_of_getLast? endpoint)
    rw [(insertChord_other G h lastOther).2] at below
    exact candidate.guard ⟨path, last, minimum, bound, oldPath, oldMono, simple, endpoint, below⟩

-- Sequential constructor diamond for the two overlapping support paths.
/-- Inserting either candidate preserves the other's PUC, both endpoint exclusions,
incoming heights, and bounded guard. The two completed orders have the same union and heights. -/
theorem sequential_constructor_diamond [DecidableEq V] (G : RelTimestampedGraph V)
    (v w u x : V) (distinct : FourDistinct v w u x)
    (cutoff h₁ h₂ : Nat)
    (first : AdmissibleChord G cutoff v w u h₁)
    (second : AdmissibleChord G cutoff w u x h₂)
    (dominates₁ : ∀ z, G.edges (v, z) → G.height (v, z) ≤ h₁)
    (dominates₂ : ∀ z, G.edges (w, z) → G.height (w, z) ≤ h₂) :
    let G₁ := insertChord G (u, v) h₁
    let G₂ := insertChord G (x, w) h₂
    let G₁₂ := insertChord G₁ (x, w) h₂
    let G₂₁ := insertChord G₂ (u, v) h₁
    AdmissibleChord G₁ cutoff w u x h₂ ∧ AdmissibleChord G₂ cutoff v w u h₁ ∧
    (∀ z, (G₁.edges (z, x) ↔ G.edges (z, x)) ∧ G₁.height (z, x) = G.height (z, x)) ∧
    (∀ z, (G₂.edges (z, u) ↔ G.edges (z, u)) ∧ G₂.height (z, u) = G.height (z, u)) ∧
    (∀ h, IsCreationHeight G₁ x h → h = h₂) ∧
    (∀ h, IsCreationHeight G₂ u h → h = h₁) ∧
    G₁₂.edges = (fun e => G.edges e ∨ e = (u, v) ∨ e = (x, w)) ∧
    G₁₂.edges = G₂₁.edges ∧ (∀ e, G₁₂.height e = G₂₁.height e) := by
  obtain ⟨secondAfter, incomingX⟩ :=
    admission_after_insert G distinct.wu.symm distinct.ux distinct.vx dominates₁ second
  obtain ⟨firstAfter, incomingU⟩ :=
    admission_after_insert G distinct.vx.symm distinct.ux.symm distinct.wu dominates₂ first
  refine ⟨secondAfter, firstAfter, incomingX, incomingU,
    fun _ height => creationHeight_unique height secondAfter.creation,
    fun _ height => creationHeight_unique height firstAfter.creation, ?_, ?_, ?_⟩
  · funext e
    exact propext or_assoc
  · funext e
    apply propext
    change (G.edges e ∨ e = (u, v)) ∨ e = (x, w) ↔
      (G.edges e ∨ e = (x, w)) ∨ e = (u, v)
    rw [or_assoc, or_assoc]
    exact or_congr Iff.rfl or_comm
  · intro e
    have different : (u, v) ≠ (x, w) := fun eq => distinct.ux (congrArg Prod.fst eq)
    by_cases eq₁ : e = (u, v)
    · subst e
      simp [insertChord, RelTimestampedGraph.edges, RelTimestampedGraph.height, different]
    · by_cases eq₂ : e = (x, w)
      · simp only [insertChord, RelTimestampedGraph.edges, RelTimestampedGraph.height, ite_eq_right eq₁, ite_eq_left eq₂]
      · simp only [insertChord, RelTimestampedGraph.edges, RelTimestampedGraph.height, ite_eq_right eq₁, ite_eq_right eq₂]

end QBD.Ch02

#print axioms QBD.Ch02.increasing_path_after_insert
#print axioms QBD.Ch02.sequential_constructor_diamond
```

**Verification Summary:**

The machine-checked proofs confirm that non-interfering sequential chord insertions commute on both active adjacency and assigned creation heights while preserving strictly increasing edge paths. Interfering proposals that share incidence endpoints remain outside the diamond hypothesis. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the commutation claims of **Sequential Constructor Diamond** <Ref id="2.4.6" label="§2.4.6" />.

### 2.4.6.3 Commentary: Sequential and Frozen Evaluation {#2.4.6.3}

:::info[**Sequential and Frozen Evaluation**]
:::

The frozen merge fixes every proposal and height before updating adjacency. In the sequential diamond, each order evaluates its second proposal on a modified snapshot. The second candidate could in principle acquire a competing path, a changed source maximum, or a newly increasing reverse witness. The four endpoints and dominance premise let these questions be checked separately.

The equality concerns the active graph and its height assignment at the end of the two branches. The ledger can distinguish the order of creation events. A simultaneous pair also has a separate global causal question because two locally legal chords can generate new mediated pairs together. The dominance criterion for the full batch uses the transitive closure of those pairs. The result treats just these two overlapping chords at their constructor heights.

---

### 2.4.7 Proof: General Cycle Decomposition {#2.4.7}

:::tip[**Derivation of General Cycle Decomposition via Confluence and Potential Reduction**]
:::

**I. Initial Accessibility and Merge**

The isolated input has the $k$ PUC-compliant perimeter paths (**Chordlessness of Maximal Cycles** <Ref id="2.4.3" label="§2.4.3" />). Its frozen proposal union has the stated accumulation-order property (**Confluence of the Constructor** <Ref id="2.4.2" label="§2.4.2" />).

**II. Pruning and Termination**

The maximal-cycle deletion identity is valid independently of chordlessness (**Reduction via Deletion** <Ref id="2.4.4" label="§2.4.4" />). For the actual benchmark's arbitrary long-cycle choices, the decreasing edge budget gives termination, the $3\cdot k$ mutation bound and final $L_{\max}\le3$ (**Decrease in Parallel Updates** <Ref id="2.4.5" label="§2.4.5" />).

**III. Reciprocal-Chord Cases**

Two proposed chords $(i+2,i)$ and $(j+2,j)$ are reciprocal exactly when $j=i+2$ and $i=j+2$ modulo $k$. These equations imply $k\mid4$, so among $k\ge4$ only $k=4$ admits such a pair. No proposed chord is reciprocal to a perimeter edge for $k\ge4$. Thus for $k\ge5$ no two-cycle is created; deletions cannot create one later.

**IV. Scope of the Conclusion**

For $k\ge5$, absence of loops and reciprocal pairs together with $L_{\max}\le3$ leaves only directed three-cycles if any cycles remain. For $k=4$, the asserted stopping condition alone is $L_{\max}\le3$ (**General Cycle Decomposition** <Ref id="2.4.1" label="§2.4.1" />).

The sequential diamond applies to its two individually admissible proposals under the height-dominance premises (**Sequential Constructor Diamond** <Ref id="2.4.6" label="§2.4.6" />).

Q.E.D.

### 2.4.7.1 Type-Theoretic Validation via Lean 4 Core {#2.4.7.1}

:::note[**Lean 4 Encoding of General Cycle Decomposition via Confluence and General-Graph Pruning Assembly**]
:::

Type-theoretic certification of the cycle decomposition, confluence, and general-graph pruning synthesis established in **General Cycle Decomposition** <Ref id="2.4.1" label="§2.4.1" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports all five certified Chapter 2 confluence, chordlessness, deletion-reduction, parallel-update, and sequential-diamond modules alongside general finite-graph pruning and unguarded four-cycle witnesses.
2.  **Certified Claims:** The module assembles frozen-snapshot confluence, shortest-cycle chordlessness, deletion termination, parallel benchmark bounds, sequential commutation, general finite-graph cycle pruning preserving Axiom 1, and explicit unguarded four-cycle reciprocity in **General Cycle Decomposition** <Ref id="2.4.7" label="§2.4.7" />.
3.  **Scope Boundary:** Termination and pruning are certified for general finite directed graphs alongside the frozen-snapshot and non-interference benchmarks. The four-cycle witness explicitly documents retained reciprocity under unguarded chords.

```lean
import QBD.Ch02.L2_4_2_ConstructorConfluence
import QBD.Ch02.L2_4_3_ChordlessnessOfMaximalCycles
import QBD.Ch02.L2_4_4_ReductionViaDeletion
import QBD.Ch02.L2_4_5_DecreaseInParallelUpdates
import QBD.Ch02.L2_4_6_SequentialConstructorDiamond

namespace QBD.Ch02

private theorem prune_subset {n j : Nat} {start finish : List (Edge (Fin n))}
    (run : PruneRun j start finish) : finish ⊆ start := by
  induction run with
  | zero => exact fun _ present => present
  | next step _ ih =>
    cases step
    exact fun _ present => (mem_deleteEdge.mp (ih present)).1

private theorem chorded_perimeter_membership {n : Nat} (selected : List (Fin n)) (u v : Fin n)
    (member : (u, v) ∈ chordedPerimeter selected) : ChordedCycleEdge u v := by
  rcases List.mem_append.mp member with old | added
  · obtain ⟨i, edge⟩ := List.mem_ofFn.mp old
    left
    have source := congrArg (fun e : Edge (Fin n) => e.1.val) edge
    have target := congrArg (fun e : Edge (Fin n) => e.2.val) edge
    simp at source target
    exact target.symm.trans (congrArg (fun x => (x + 1) % n) source)
  · obtain ⟨i, _, edge⟩ := List.mem_map.mp added
    exact Or.inr ⟨i, edge⟩

/-- Every pruned output of the chord-addition benchmark on at least five vertices satisfies Axiom 1. -/
theorem pruning_preserves_chorded_perimeter_axiom1 {n j : Nat} (size : 5 ≤ n)
    {selected : List (Fin n)} {finish : List (Edge (Fin n))}
    (run : PruneRun j (chordedPerimeter selected) finish) :
    DirectedCausalLink (fun a b => (a, b) ∈ finish) := by
  obtain ⟨asymmetric, irreflexive⟩ := chorded_cycle_asymmetric_irreflexive size
  intro u v forward
  have chorded := chorded_perimeter_membership selected u v (prune_subset run forward)
  refine ⟨fun same => irreflexive u (same ▸ chorded), ?_⟩
  exact fun backward => asymmetric u v chorded
    (chorded_perimeter_membership selected v u (prune_subset run backward))

/-- The four-cycle's unguarded phase can produce opposite return chords. -/
theorem unguarded_four_cycle_reciprocity :
    ((0, 2) : Edge (Fin 4)) ∈ chordedPerimeter [0, 2] ∧
    ((2, 0) : Edge (Fin 4)) ∈ chordedPerimeter [0, 2] := by decide

/-- A completed four-cycle run can keep both opposite chords. -/
theorem unguarded_four_cycle_terminal_reciprocity :
    ∃ finish, PruneRun 1 (chordedPerimeter ([0, 2] : List (Fin 4))) finish ∧
      longestCycle finish ≤ 3 ∧ ((0, 2) : Edge (Fin 4)) ∈ finish ∧ ((2, 0) : Edge (Fin 4)) ∈ finish := by
  let start := chordedPerimeter ([0, 2] : List (Fin 4))
  let finish := deleteEdge start (0, 1)
  have prune : PruneStep start finish :=
    .remove (cycle := [0, 1, 2, 3]) (by decide) (by decide) (by decide)
  refine ⟨finish, .next prune (.zero finish), ?_, ?_, ?_⟩ <;> dsimp only [finish, start] <;> decide

/-- §2.4.1. The isolated-cycle benchmark reaches length at most three within `3n` mutations. -/
theorem general_cycle_decomposition {n : Nat} (size : 4 ≤ n)
    (selected : List (Fin n)) (distinct : selected.Nodup) :
    ∃ j finish, PruneRun j (chordedPerimeter selected) finish ∧ longestCycle finish ≤ 3 ∧
      selected.length + j ≤ 3 * n ∧ CyclePotentialLess (potential finish) (potential (perimeter n)) ∧
      (5 ≤ n → DirectedCausalLink (fun a b => (a, b) ∈ finish)) := by
  obtain ⟨j, finish, run, _, terminal⟩ := parallel_benchmark_terminates size selected distinct
  obtain ⟨_, _, _, total, descent⟩ := parallel_benchmark_bounds size distinct run terminal
  exact ⟨j, finish, run, terminal, total, descent, fun large =>
    pruning_preserves_chorded_perimeter_axiom1 large run⟩

/-- Deletion prunes any finite graph to cycles of length at most three and preserves causal links. -/
theorem general_finite_graph_cycle_pruning {n : Nat} (edges : List (Edge (Fin n)))
    (distinct : edges.Nodup) :
    ∃ (j : Nat) (finish : List (Edge (Fin n))), j ≤ edges.length ∧
      PruneRun j edges finish ∧ longestCycle finish ≤ 3 ∧ finish ⊆ edges ∧
      (j > 0 → CyclePotentialLess (potential finish) (potential edges)) ∧
      (DirectedCausalLink (fun a b => (a, b) ∈ edges) →
        DirectedCausalLink (fun a b => (a, b) ∈ finish)) := by
  obtain ⟨j, finish, run, budget, terminal⟩ := pruning_terminates edges distinct
  have subset := prune_subset run
  refine ⟨j, finish, budget, run, terminal, subset, ?_, ?_⟩
  · intro positive
    cases run with
    | zero => omega
    | next step _ =>
      cases step with
      | remove active long _ =>
        have lower := length_le_longestCycle active
        exact Prod.Lex.left _ _ (show longestCycle finish < longestCycle edges by omega)
  · intro causal a b forward
    obtain ⟨distinct, noReverse⟩ := causal a b (subset forward)
    exact ⟨distinct, fun backward => noReverse (subset backward)⟩

end QBD.Ch02

#print axioms QBD.Ch02.general_cycle_decomposition
#print axioms QBD.Ch02.pruning_preserves_chorded_perimeter_axiom1
#print axioms QBD.Ch02.unguarded_four_cycle_reciprocity
#print axioms QBD.Ch02.unguarded_four_cycle_terminal_reciprocity
#print axioms QBD.Ch02.general_finite_graph_cycle_pruning
```

**Verification Summary:**

The machine-checked proofs assemble frozen confluence, shortest-cycle chordlessness, strict deletion descent, general finite-graph cycle pruning preserving Axiom 1, parallel benchmark termination, sequential commutation, and unguarded four-cycle reciprocity. Unrestricted concurrent merges without reciprocal cancellation remain outside the guarded hypotheses. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the assembled claims of **General Cycle Decomposition** <Ref id="2.4.7" label="§2.4.7" />.

---

### 2.4.8 Example: 4-Cycle Reduction {#2.4.8}

:::tip[**Algorithmic Verification of 4-Cycle Reduction via Iterative Chordal Decomposition**]
:::

**I. Initial State Definition**

Let $G_0 = (V, E_0)$ denote an isolated directed cycle of length $L=4$.
* **Vertices:** $V = \{0, 1, 2, 3\}$
* **Edges:** $E_0 = \{(0, 1), (1, 2), (2, 3), (3, 0)\}$
* **Topological Metrics:** $L_{\max} = 4$, Potential $\Phi(G_0) = (4, 1)$.

*(Remark on Untimestamped Pedagogical Model vs. Physical QBD Substrate):*
The four-cycle walkthrough below traces the unweighted, untimestamped topological decomposition used in early pedagogical illustrations and benchmark calculations such as **Simulation Verification** <Ref id="2.4.11" label="§2.4.11" />. In the physical substrate equipped with edge timestamps $H(e)$ and the Symmetric Reciprocal Filter $\mathcal{M}(A)$, proposals $(2, 0)$ and $(0, 2)$ colliding on an exact unweighted tie are simultaneously suppressed ($\mathcal{M}(A)$ drops colliding pairs $(u, v)$ and $(v, u)$), preventing reciprocal 2-cycles from nucleating and strictly preserving Axiom 1. Once local asymmetry is broken by ambient field timestamps or non-uniform path histories, atomic chord insertion resolves the defect directly into simplicial 3-cycles without intermediate reciprocal states.

**II. Phase 1: Chordal Addition ($k=4$)**

The rewrite rule $\mathcal{R}$ identifies all compliant 2-paths.
1.  **Site Identification:**
    * $\pi_1 = (0, 1, 2) \implies$ Add chord $(2, 0)$
    * $\pi_2 = (1, 2, 3) \implies$ Add chord $(3, 1)$
    * $\pi_3 = (2, 3, 0) \implies$ Add chord $(0, 2)$
    * $\pi_4 = (3, 0, 1) \implies$ Add chord $(1, 3)$
2.  **Operational Execution:**

    $$
    E_{add} = E_0 \cup \{(2, 0), (3, 1), (0, 2), (1, 3)\}
    $$

    **Total Additions:** 4

**III. Phase 2: Entropic Deletion**

1.  **Cycle Detection:** The original cycle $(0, 1, 2, 3)$ persists.
2.  **Target Selection:** The algorithm selects edge $e = (0, 1)$.
3.  **Operational Execution:**

    $$
    E_{final} = E_{add} \setminus \{(0, 1)\}
    $$

    **Total Deletions:** 1

**IV. Final State Analysis**

* **Topological Check:**
    * Removing $(0, 1)$ breaks the 4-cycle.
    * The reciprocal chord pairs $(0,2,0)$ and $(1,3,1)$ also survive.
    * **Cycle A:** $(2, 3, 0, 2)$ via edges $(2, 3)$, $(3, 0)$, chord $(0, 2)$.
    * **Cycle B:** $(1, 2, 3, 1)$ via edges $(1, 2)$, $(2, 3)$, chord $(3, 1)$.
* **Result:** $L_{\max} = 3$. Total reduction steps = 5.

---

### 2.4.9 Example: 5-Cycle Reduction {#2.4.9}

:::tip[**Algorithmic Verification of 5-Cycle Reduction demonstrating Iterative Decomposition**]
:::

**I. Initial State Definition**

Let $G_0$ consist of a directed cycle of length $L=5$.
* **Vertices:** $V = \{0, 1, 2, 3, 4\}$
* **Edges:** $E_0 = \{(0, 1), (1, 2), (2, 3), (3, 4), (4, 0)\}$
* **Metrics:** $L_{\max} = 5$.

**II. Phase 1: Chordal Addition ($k=5$)**

1.  **Site Identification:**
    * $(0, 1, 2) \to (2, 0)$
    * $(1, 2, 3) \to (3, 1)$
    * $(2, 3, 4) \to (4, 2)$
    * $(3, 4, 0) \to (0, 3)$
    * $(4, 0, 1) \to (1, 4)$
2.  **Operational Execution:**

    $$
    E_{add} = E_0 \cup \{(2, 0), (3, 1), (4, 2), (0, 3), (1, 4)\}
    $$

    **Total Additions:** 5

**III. Phase 2: Entropic Deletion**

1.  **Iteration 1:**
    * **Detect:** Cycle $(0, 1, 2, 3, 4)$. Length 5.
    * **Delete:** Edge $(0, 1)$.
    * **State:** $E_1 = E_{add} \setminus \{(0, 1)\}$.
2.  **Iteration 2:**
    * **Detect:** Cycle $(1, 4, 2, 3, 1)$.
        * Path components: $(1, 4)$ [Chord], $(4, 2)$ [Chord], $(2, 3)$ [Perimeter], $(3, 1)$ [Chord].
        * Length: 4.
    * **Delete:** Edge $(1, 4)$.
    * **State:** $E_2 = E_1 \setminus \{(1, 4)\}$.
3.  **Iteration 3:**
    * **Detect:** Cycle $(2, 0, 3, 4, 2)$.
        * Path components: $(2, 0)$ [Chord], $(0, 3)$ [Chord], $(3, 4)$ [Perimeter], $(4, 2)$ [Chord].
        * Length: 4.
    * **Delete:** Edge $(2, 0)$.
    * **State:** $E_3 = E_2 \setminus \{(2, 0)\}$.
    * **Total Deletions:** 3.

**IV. Final State Analysis**

* **Result:** No cycles of length $> 3$ remain. Remaining structure consists of 3-cycles such as $(1, 2, 3)$ via chord $(3, 1)$. Total reduction steps = 8.

---

### 2.4.10 Example: 6-Cycle Reduction {#2.4.10}

:::tip[**Algorithmic Verification of 6-Cycle Reduction highlighting Operational Confluence**]
:::

**I. Initial State Definition**

Let $G_0$ consist of a directed cycle of length $L=6$.
* **Vertices:** $V = \{0, 1, 2, 3, 4, 5\}$
* **Edges:** $E_0 = \{(0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (5, 0)\}$

**II. Phase 1: Chordal Addition ($k=6$)**

1.  **Site Identification:**
    Six compliant sites: $(0, 1, 2) \to (2, 0)$, $(1, 2, 3) \to (3, 1)$, $(2, 3, 4) \to (4, 2)$, $(3, 4, 5) \to (5, 3)$, $(4, 5, 0) \to (0, 4)$, $(5, 0, 1) \to (1, 5)$.
2.  **Operational Execution:**

    $$
    E_{add} = E_0 \cup \{(2, 0), (3, 1), (4, 2), (5, 3), (0, 4), (1, 5)\}
    $$

    **Total Additions:** 6

**III. Phase 2: Entropic Deletion**

1.  **Iteration 1:**
    * **Detect:** Cycle $(0, 1, 2, 3, 4, 5)$. Length 6.
    * **Delete:** Edge $(0, 1)$.
    * **State:** $E_1 = E_{add} \setminus \{(0, 1)\}$.
2.  **Iteration 2:**
    * **Detect:** Cycle $(0,4,5,3,1,2,0)$.
        * Perimeter edges: $(4,5),(1,2)$.
        * Chords: $(0,4),(5,3),(3,1),(2,0)$.
        * Length: 6.
    * **Delete:** Chord $(0,4)$.
    * **State:** $E_2=E_1\setminus\{(0,4)\}=E_{add}\setminus\{(0,1),(0,4)\}$.
    * **Total Deletions:** 2.

**IV. Final State Analysis**

The only outgoing edges from $0$ were $(0,1)$ and $(0,4)$. Both were removed, so $0$ lies on no remaining cycle. On the vertices $\{1,2,3,4,5\}$ the successors in $E_2$ are

$$
1\mapsto\{2,5\},\quad 2\mapsto\{3\},\quad
3\mapsto\{1,4\},\quad 4\mapsto\{2,5\},\quad 5\mapsto\{3\}.
$$

A cycle through $1$ must enter it from $3$. Its first edge out of $1$ goes to $2$ or $5$, either of which returns to $3$. To close without repeating $3$ the cycle must then take $(3,1)$. A cycle avoiding $1$ must contain $3$, since deleting $1$ and $3$ leaves just the edges $(4,2)$ and $(4,5)$. It must leave $3$ along $(3,4)$, after which $2$ and $5$ both return to $3$. Thus the complete cycle family up to rotation is

$$
(1,2,3,1),\qquad (1,5,3,1),\qquad
(2,3,4,2),\qquad (3,4,5,3).
$$

The pruning criterion is met with $L_{\max}=3$. The benchmark performs six additions and two deletions, for eight edge mutations.

---

### 2.4.11 Calculation: Simulation Verification {#2.4.11}

:::note[**Simulation Verification of the Cycle Reduction Algorithm via Deterministic Execution**]
:::

Verification of finite isolated-cycle termination (**General Cycle Decomposition** <Ref id="2.4.7" label="§2.4.7" />) (**Confluence of the Constructor** <Ref id="2.4.2" label="§2.4.2" />) is based on the following protocols:

1.  **Defect Initialization:** The algorithm constructs isolated directed cycles of length $k \in [4, 12]$ to serve as standardized topological defects. This mapping represents the initialization of unstable macroscopic loops within the vacuum.
2.  **Topological Reduction:** The protocol simulates an unweighted topological reduction by instantiating chords across open 2-paths and subsequently pruning macro-cycles ($L > 3$) via entropic deletion to resolve topological tension.
3.  **Operation Counting:** The metric tracks the total additions and deletions required for the system to reach the simplicial ground state ($L_{\max} = 3$), checking the benchmark’s terminal reduction in $\Phi(G)$ (**Lexicographic Potential** <Ref id="2.3.5" label="§2.3.5" />).

*(Pedagogical Benchmark vs. Physical Dynamic Execution):*  
The script below is a topological demonstrator of cycle-length reduction on unweighted defect graphs. In the physical QBD substrate, graph rewriting executes via the timestamp-aware atomic scheduler with the Symmetric Reciprocal Filter $\mathcal{M}(A)$ (shown in `atomic_cycle_reduction_step`), strictly preventing reciprocal 2-cycles during parallel collapse.

```python
"""
Pedagogical Topological Cycle Digestion Demonstrator (§2.4.11).

Demonstrates cycle-length reduction on unweighted directed k-cycles
to verify termination at simplicial ground states (L_max <= 3).
Physical rewrites use the timestamp-aware atomic scheduler (Axioms 1-3).
"""

import networkx as nx
import pandas as pd
import math 

def create_directed_cycle(k):
    """Creates a simple directed $k$-cycle graph: the initial topological defect."""
    G = nx.DiGraph()
    nodes = list(range(k))
    for i in range(k):
        G.add_edge(nodes[i], nodes[(i + 1) % k])
    return G

def get_max_cycle_len(G):
    """Returns the length of the longest simple cycle, or 0 if acyclic."""
    try:
        cycles = list(nx.simple_cycles(G))
        if not cycles:
            return 0
        return max(len(c) for c in cycles)
    except nx.NetworkXNoCycle:
        return 0

def find_compliant_2_paths(G):
    """
    Identifies all open 2-paths (v→w→u) that satisfy the
    Principle of Unique Causality (PUC) for chord addition.
    This is the recognition phase of the rewrite rule.
    """
    paths = []
    for v in G.nodes():
        for w in G.successors(v):
            for u in G.successors(w):
                if u == v: 
                    continue  # Prevent trivial loops
                
                # Constraint 1: Direct chord must not exist
                if G.has_edge(v, u): 
                    continue
                
                # Constraint 2: No parallel 2-path (PUC)
                redundant = False
                for x in G.successors(v):
                    if x != w and G.has_edge(x, u):
                        redundant = True
                        break
                if not redundant:
                    paths.append((v, w, u))
    return paths

def phase_1_add_chords(G):
    """Phase 1: Exhaustive chord insertion on all compliant sites (parallel update)."""
    paths = find_compliant_2_paths(G)  # Collect all sites first, simulating parallel application
    ops = 0
    for v, w, u in paths:
        if not G.has_edge(u, v):        # Direction: close with (u → v)
            G.add_edge(u, v)
            ops += 1
    return ops

def phase_2_delete_cycles(G):
    """Phase 2: Entropic deletion: break remaining macro-cycles by removing perimeter edges."""
    ops = 0
    while True:
        max_len = get_max_cycle_len(G)
        if max_len <= 3:
            break
           
        # Find and break one macro-cycle
        target_cycle = None
        for c in nx.simple_cycles(G):
            if len(c) > 3:
                target_cycle = c
                break
       
        if target_cycle:
            # Delete the first edge of the detected cycle: thermodynamic pruning
            u, v = target_cycle[0], target_cycle[1]
            if G.has_edge(u, v):
                G.remove_edge(u, v)
                ops += 1
        else:
            break
    return ops

def run_reduction_protocol(k):
    """Full reduction protocol for a single $k$-cycle, returning (add_ops, del_ops)."""
    if k <= 3: 
        return 0, 0
   
    G = create_directed_cycle(k)
    add_ops = phase_1_add_chords(G)
    del_ops = phase_2_delete_cycles(G)
   
    return add_ops, del_ops


def atomic_cycle_reduction_step(G):
    """
    Companion reference: Timestamp-aware atomic cycle reduction step (Lemma 2.4.5).
    Applies chord addition and perimeter deletion in a single atomic rewrite step,
    filtering reciprocal collision pairs to strictly preserve Axiom 1 (no 2-cycles).
    """
    paths = find_compliant_2_paths(G)
    if not paths:
        return 0, 0
    
    proposals_add = {(u, v) for v, w, u in paths}
    # Symmetric Reciprocal Filter (Corollary 2.2): drop colliding pairs and self-loops
    filtered_add = {
        (u, v) for (u, v) in proposals_add
        if (v, u) not in proposals_add and u != v
    }
    
    proposals_del = set()
    for c in nx.simple_cycles(G):
        if len(c) > 3:
            proposals_del.add((c[0], c[1]))
            break
            
    for u, v in filtered_add:
        G.add_edge(u, v)
    for u, v in proposals_del:
        if G.has_edge(u, v):
            G.remove_edge(u, v)
            
    return len(filtered_add), len(proposals_del)


# === Execution and Verification ===
results = []
for k in range(4, 13):
    adds, dels = run_reduction_protocol(k)
    results.append({
        "Cycle Length (k)": k,
        "Add Ops": adds,
        "Del Ops": dels,
        "Total Steps": adds + dels
    })

df = pd.DataFrame(results)
print(df.to_markdown(index=False))
```

**Simulation Results:**

|   Cycle Length (k) |   Add Ops |   Del Ops |   Total Steps |
|-------------------:|----------:|----------:|--------------:|
|                  4 |         4 |         1 |             5 |
|                  5 |         5 |         3 |             8 |
|                  6 |         6 |         2 |             8 |
|                  7 |         7 |         3 |            10 |
|                  8 |         8 |         3 |            11 |
|                  9 |         9 |         3 |            12 |
|                 10 |        10 |         3 |            13 |
|                 11 |        11 |         3 |            14 |
|                 12 |        12 |         3 |            15 |

**Conclusion:**
The tabulated data establishes an exact linear addition count ($Ops_{add} = k$) across $k \in [4, 12]$. Under this deterministic NetworkX cycle-enumeration schedule, the deletion count plateaus at $Ops_{del} = 3$ for $k \in [7, 12]$, well within the schedule-independent $2\cdot k$ upper bound of **General Cycle Decomposition** <Ref id="2.4.1" label="§2.4.1" /> and confirming linear $O(k)$ benchmark scaling.

---

### 2.4.Z Implications and Synthesis {#2.4.Z}

:::note[**Decomposition**]
:::

Taken together, the kinematic, order-independence, and kernel-certified results of cycle decomposition assemble an exact finite reduction theory without leaving unconditional convergence claims unstated. By coupling chordlessness of maximal cycles, **Reduction via Deletion** <Ref id="2.4.4" label="§2.4.4" />, and parallel phase bounds, any isolated defect cycle $C_k$ ($k \ge 4$) yields at most $k$ chord additions followed by at most $2\cdot k$ deletions of non-simplicial perimeter links, reaching $L_{\max} \le 3$ within at most $3\cdot k$ primitive edge mutations (**General Cycle Decomposition** <Ref id="2.4.1" label="§2.4.1" />). Order independence holds under two rigorously separated evaluation modes: evaluating proposals and creation-timestamp heights against a single frozen snapshot makes set accumulation and symmetric reciprocal filtering $F(B)$ strictly commutative (**Confluence of the Constructor** <Ref id="2.4.2" label="§2.4.2" />), whereas sequential updates commute under an explicit four-endpoint timestamp dominance premise (**Sequential Constructor Diamond** <Ref id="2.4.6" label="§2.4.6" />). Simultaneously, the closed Lean 4 proofs certify the shared order-theoretic core (well-foundedness of $<_{lex}$ and intermediate-node uniqueness of `IsCompliant2Path`), delineating universal termination invariants from protocol-specific step bounds.

Two subtle structural asymmetries uncovered across the parallel mutation bounds of **Decrease in Parallel Updates** <Ref id="2.4.5" label="§2.4.5" /> and **Simulation Verification** <Ref id="2.4.11" label="§2.4.11" /> clarify the exact interplay between snapshot confluence and historical records. First, the kinematic transition from $k=4$ to $k \ge 5$ exposes an algebraic symmetry threshold: on uniform-height $4$-cycles, diametric return chords form reciprocal opposing pairs canceled globally by symmetric filtering unless ambient heights lift endpoint degeneracy, whereas every $k \ge 5$ defect breaks chord reciprocity automatically and finishes with an asymmetric reduced graph. Second, determinism in active topology does not obliterate dynamical history: while commuting frozen or dominated evaluations recover an identical active graph $(V, E, H)$, the chronological event ledger continues to resolve distinct sequential birth orders through scheduler birth ticks, cleanly separating spatial state confluence from microscopic execution traces.

Having established that directed causal links and geometric $2$-path constructibility work in tandem to compress arbitrary macro-cycles into simplicial triangulations within linear mutation cost, one central structural question remains regarding the foundational postulate set itself: whether Axiom 1 and Axiom 2 encode mutually independent laws of the substrate or harbor hidden logical entailments when tested across static snapshots and accreting histories. We isolate and prove the complete mutual non-entailment of both local axioms in the next section.

---

## 2.5 Independence {#2.5}

We must pause to verify that our foundational rules are distinct pillars of the theory rather than redundant restatements of a single underlying principle to ensure the logical parsimony of our framework. It is necessary to prove that a system can enforce directed links without automatically compelling triangular geometry and that the existence of closed quanta does not presuppose the directionality of the arrows. We are searching for the logical orthogonality of our axioms to ensure that each one carves out a specific and unique aspect of the physical reality we are constructing. If our axioms were interdependent, we would risk building a theory on circular logic rather than fundamental principles.

A theory carrying excess conceptual baggage fails to identify the true atomic elements of the physics if the axioms are not logically orthogonal and indicates a failure to isolate the independent variables of the system. Relying on interdependent rules obscures the specific role each constraint plays in shaping reality and leaves a confused map of the dependencies between time and space and causality. A theory built on circular assumptions cannot stand because we must demonstrate that each rule brings something unique and necessary to the table to define the universe completely. We must be certain that we are not simply renaming the same constraint in different ways.

We achieve this by constructing explicit countermodels where one axiom holds firmly while the other is flagrantly breached to demonstrate the separability of these physical concepts. A directed square obeys causality yet lacks geometry while a reflexive triangle possesses area yet fails time-ordering which proves the concepts are distinct. These examples serve as logical proofs of independence that validate our choice of axioms as the irreducible basis for a directed geometry and confirm we have isolated the origins of time and space. This analysis confirms that we have successfully decomposed the universe into its prime constituent rules.

---

### 2.5.1 Theorem: Independence of Axioms 1 and 2 {#2.5.1}

:::info[**Independence of Axioms 1 and 2 via Mutual Non-Entailment on Raw Directed Graphs**]
:::

Let the raw universe consist of finite timestamped directed graphs permitting loops and reciprocal pairs. The static geometric diagnostic requires all simple cycles of length at least two to be triangles and each simple two-path to be unique among paths of length at most two, while the constructive predicate starts from a base with no such cycles and the same two-path uniqueness and accretes PUC return chords at constructor heights without creating simple cycles of length at least four. For each geometric predicate, it and Axiom 1 are logically independent even with Axiom 3 imposed.

### 2.5.1.1 Commentary: Argument Outline {#2.5.1.1}

:::tip[**Structure of the Independence of Axioms Argument via Causal Satisfaction, Geometric Satisfaction, and Mutual Non-Entailment**]
:::

The proof proceeds by Direct Construction, establishing logical orthogonality between the causal and geometric primitives by instantiating explicit counter-models.

```text
• 2.5.1 Theorem Independence of Axioms 1 and 2  [by construction]
├── 2.5.1.2 Diagram: Independence Matrix
│
├── 2.5.2 Lemma: Independence Case A
│   ├── 2.5.2.1 Proof: Independence Case A
│   ├── 2.5.2.2 Validation: Lean 4 Core
│   └── 2.5.2.3 Commentary: Local Independence A
│
├── 2.5.3 Lemma: Independence Case B
│   ├── 2.5.3.1 Proof: Independence Case B
│   ├── 2.5.3.2 Validation: Lean 4 Core
│   └── 2.5.3.3 Commentary: Local Independence B
│
├── 2.5.4 Lemma: Raw Proposal Independence
│   ├── 2.5.4.1 Proof: Raw Proposal Independence
│   ├── 2.5.4.2 Calculation: Raw Proposal Predicate Table
│   ├── 2.5.4.3 Validation: Lean 4 Core
│   └── 2.5.4.4 Commentary: Domain of the Transition Witnesses
│
└── 2.5.5 Proof: Independence of Axioms 1 and 2
    └── 2.5.5.1 Validation: Lean 4 Core
```

### 2.5.1.2 Diagram: Independence Matrix {#2.5.1.2}

:::note[**Independence Matrix via Truth Table of Static and Constructive Independence Witnesses**]
:::

```text
Graph                       Ax1    Static Ax2    Accretion Ax2    Ax3
Zero-height initial tree   true      true           true         true
Uniform-height four-cycle  true      false          false        true
Triangle and isolated loop false     true           true         true
Five-vertex butterfly      true      true           true         false
```

---

### 2.5.2 Lemma: Independence Case A {#2.5.2}

:::info[**Independence Case A via Independence Witness for Failure of Geometric Constructibility**]
:::

Let $G_A$ be a directed four-cycle with all heights zero. It satisfies Axioms 1 and 3 and fails the static diagnostic and constructive accretion predicates.

### 2.5.2.1 Proof: Independence Case A {#2.5.2.1}

:::tip[**Independence Case A via Evaluation on a Uniform-Height Four-Cycle**]
:::

**I. Directed-Link and Mediated Conditions**

The residue model has all heights zero and the edge sets

$$
E_A=\{(0,1),(1,2),(2,3),(3,0)\},\quad
E_A^{-1}=\{(1,0),(2,1),(3,2),(0,3)\},\quad
E_A\cap E_A^{-1}=\varnothing .
$$

The loop and reciprocity tests reduce to

$$
(i,i+1)=(i,i)\Longrightarrow 1\equiv0\pmod4,\qquad
(i+1,i)\in E_A\Longrightarrow 2\equiv0\pmod4,
$$

both false. A spatial path of length at least two has first two heights $(0,0)$, failing $0<0$. Hence $R(G_A)=\varnothing$ and all its nonempty powers are empty.

**II. Failure of the Static Predicate**

The perimeter $(0,1,2,3,0)$ has all its directed edges in $E_A$ and its first four vertices are pairwise distinct. Thus

$$
(0,1,2,3,0)\in\mathcal C_4(G_A),
\qquad
\mathcal C_4(G_A)\ne\varnothing.
$$

The static predicate requires all simple cycles of length at least two to have length three (**Independence of Axioms 1 and 2** <Ref id="2.5.1" label="§2.5.1" />).

**III. Failure of the Accretion Predicate**

For a hypothetical constructive sequence $G^{(0)},\ldots,G^{(m)}=G_A$, the base has $\mathcal C_4(G^{(0)})=\varnothing$. At each accretion step a four-cycle would either consist wholly of old edges or contain the new chord. The former would lie in $\mathcal C_4(G^{(j)})$ and the latter is prohibited by the accretion rule. Therefore

$$
\mathcal C_4(G^{(j)})=\varnothing\Longrightarrow
\mathcal C_4(G^{(j+1)})=\varnothing.
$$

Induction gives $\mathcal C_4(G_A)=\varnothing$, contradicting the exhibited perimeter (**Independence Case A** <Ref id="2.5.2" label="§2.5.2" />).

Q.E.D.

### 2.5.2.2 Type-Theoretic Validation via Lean 4 Core {#2.5.2.2}

:::note[**Lean 4 Encoding of Independence Case A via Explicit Non-Constructible Witness**]
:::

Type-theoretic certification of the finite witness separating the first two axioms established in **Independence Case A** <Ref id="2.5.2" label="§2.5.2" /> proceeds via the following verification strategy:

1.  **Model:** Explicit finite timestamped directed graphs, irreflexivity and asymmetry predicates, mediated acyclicity checks, and geometric-constructibility failure witnesses represent logical independence.
2.  **Certified Claims:** The module certifies empty mediation on the witness graph and verifies a concrete finite graph satisfying directed-link and acyclic-causality constraints while violating geometric constructibility in **Independence Case A** <Ref id="2.5.2.1" label="§2.5.2.1" />.
3.  **Scope Boundary:** The witness demonstrates logical independence on a finite static graph. Dynamical reachability from a specific initial state is not claimed by this independence countermodel.

```lean
import QBD.Ch02.FiniteModels

namespace QBD.Ch02

-- Closed data for the uniform-height directed square.
def G_A : FinTimestampedGraph 4 := graphFrom [((0, 1), 0), ((1, 2), 0), ((2, 3), 0), ((3, 0), 0)]

-- The Case A cycle witness.
/-- The four distinct perimeter vertices close to the starting vertex. -/
private theorem square_cycle : FinSimpleCycle G_A [0, 1, 2, 3] := by decide

-- Case A has no mediated pairs.
/-- The square's uniform height prevents every increasing two-edge prefix. -/
theorem case_a_mediated_empty : ∀ a b, ¬ FinMediated G_A a b :=
  uniform_no_mediated (height := 0) (by decide)

-- Independence Case A.
/-- The uniform-height square satisfies Axioms 1 and 3 but its four-cycle
violates both the static and constructive geometry predicates. -/
theorem independence_case_a :
    SatisfiesAxiom1 G_A ∧ SatisfiesAxiom3 G_A ∧
      ¬ SatisfiesStaticAxiom2 G_A ∧ ¬ SatisfiesConstructiveAxiom2 G_A := by
  refine ⟨?_, axiom3_of_empty case_a_mediated_empty, ?_, ?_⟩
  · unfold SatisfiesAxiom1 DirectedCausalLink TimestampedGraph.toDiGraph
    decide
  · intro static
    exact (by decide : ([0, 1, 2, 3] : List (Fin 4)).length ≠ 3)
      (static.1 _ square_cycle (by decide))
  · intro built
    exact accretion_no_long_cycle built _ square_cycle (by decide)

end QBD.Ch02

#print axioms QBD.Ch02.case_a_mediated_empty
#print axioms QBD.Ch02.independence_case_a
```

**Verification Summary:**

The machine-checked proofs construct an explicit finite graph satisfying directed-link irreflexivity, asymmetry, and acyclic effective causality while violating geometric constructibility, proving that the first axiom does not entail the second. Dynamical reachability from arbitrary initial seeds remains outside this independence witness. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the logical separation of **Independence Case A** <Ref id="2.5.2" label="§2.5.2" />.

### 2.5.2.3 Commentary: Local Independence A {#2.5.2.3}

:::info[**An Acyclic Mediated Relation on a Spatial Cycle**]
:::

The directed four-cycle isolates the effect of the geometric cycle condition. Its perimeter has no reciprocal edges and therefore satisfies the local directed-link requirement. Assigning equal active heights also prevents the perimeter from furnishing a strictly increasing path of two or more edges, so the mediated relation has no arrows at all.

The static diagnostic rejects the cycle because of its length. The constructive diagnostic rejects it for a different reason. The permitted accretion starts without a long simple cycle and keeps that property at each step. Their agreement on this graph is useful for the truth table. It leaves room for the diagnostics to give different answers on other graphs, such as a pair of closed triangles sharing a stem.

---

### 2.5.3 Lemma: Independence Case B {#2.5.3}

:::info[**Independence Case B via Independence Witness for Failure of Directed Causality**]
:::

Let $G_B$ consist of a directed triangle with successive heights $0,0,1$ and a disjoint self-loop. It satisfies both geometric predicates and Axiom 3 and fails Axiom 1.

### 2.5.3.1 Proof: Independence Case B {#2.5.3.1}

:::tip[**Independence Case B via Evaluation on a Triangle and a Disjoint Loop**]
:::

**I. Complete Static Path Enumeration**

Let $E=\{(a,b),(b,c),(c,a),(z,z)\}$ with heights $0,0,1,0$ in the listed order. The successor map is $a\mapsto b\mapsto c\mapsto a$ and $z\mapsto z$. For each of $a,b,c$ the first return is at step three, so their cycles differ only by rotation. The first edge from $z$ already repeats $z$, so it cannot start a simple two-path. The full two-path set and the direct edges at its endpoint pairs are

$$
\mathcal P_2(G_B)=\{(a,b,c),(b,c,a),(c,a,b)\},\qquad
\{(a,c),(b,a),(c,b)\}\cap E=\varnothing.
$$

Each ordered endpoint pair appears exactly once. This establishes both clauses of the static predicate (**Independence of Axioms 1 and 2** <Ref id="2.5.1" label="§2.5.1" />).

**II. Constructive Witness**

Let $E_0=E\setminus\{(c,a)\}$. Its only simple two-path is $(a,b,c)$ and its only cycle is the isolated length-one loop. For the candidate $(c,a)$ the incoming height set at $c$ is $\{0\}$, and

$$
h_{\mathrm{new}}=1+\max\{0\}=1,\qquad
E_0\cup\{(c,a)\}=E .
$$

The only simple cycle created by the chord is $(a,b,c,a)$, so this is a valid accretion sequence.

**III. Directed-Link and Mediated Conditions**

The edge $(z,z)\in E$ fails irreflexivity. There are no simple paths of length at least three. For the three two-paths the comparisons are

$$
(a,b,c):0<0\ \text{false},\qquad
(b,c,a):0<1\ \text{true},\qquad
(c,a,b):1<0\ \text{false}.
$$

Hence $R=\{(b,a)\}$ and $R^2=\varnothing$, since no mediated edge leaves $a$. The closure $R^+=R$ has no diagonal (**Independence Case B** <Ref id="2.5.3" label="§2.5.3" />).

Q.E.D.

### 2.5.3.2 Type-Theoretic Validation via Lean 4 Core {#2.5.3.2}

:::note[**Lean 4 Encoding of Independence Case B via Accretion Witness and Consistent Initial Tree**]
:::

Type-theoretic certification of the finite witness separating the second axiom from the first established in **Independence Case B** <Ref id="2.5.3" label="§2.5.3" /> proceeds via the following verification strategy:

1.  **Model:** Finite timestamped graphs, mediated reachability relations, accretion steps, a reciprocal-violating constructible witness, and a consistent initial tree represent independence and joint satisfiability.
2.  **Certified Claims:** The module certifies the mediated relation and accretion witness satisfying geometric constructibility while violating **Axiom 1 Directed Causal Link** <Ref id="2.1.1" label="§2.1.1" />, alongside a consistent initial tree satisfying all three axioms in **Independence Case B** <Ref id="2.5.3.1" label="§2.5.3.1" />.
3.  **Scope Boundary:** The certificate establishes logical independence and consistency via finite witnesses. General dynamical attractors and infinite-graph behavior remain outside this model-theoretic check.

```lean
import QBD.Ch02.FiniteModels

namespace QBD.Ch02

-- The two-edge base and the disjoint loop in Case B.
def G_B_base : FinTimestampedGraph 4 := graphFrom [((0, 1), 0), ((1, 2), 0), ((3, 3), 0)]

-- The Case B triangle is closed at height one.
def G_B : FinTimestampedGraph 4 := insertFiniteChord G_B_base (2, 0) 1

-- The initial tree also supplies the pre-state of the first raw proposal.
def initialTree : FinTimestampedGraph 4 := graphFrom [((0, 1), 0), ((1, 2), 0), ((2, 3), 0)]

-- Case B has exactly one mediated arrow.
/-- The only simple increasing edge list of length at least two runs from vertex 1 to vertex 0. -/
theorem case_b_mediated_relation : ∀ a b, FinMediated G_B a b ↔ a = 1 ∧ b = 0 := by decide

-- Allow kernel reduction through the full list of bounded vertex sequences.
set_option maxRecDepth 4096

-- The Case B constructive sequence.
/-- The base passes the two-path rule and has no cycles of length at least two.
The fresh return chord has source-maximum height one and adds no long simple cycle. -/
theorem case_b_accretion : SatisfiesConstructiveAxiom2 G_B := by
  have base : SatisfiesConstructiveAxiom2 G_B_base := by
    apply SatisfiesConstructiveAxiom2.base
    · exact certify_cycles (by decide)
    · unfold AllSimple2PathsCompliant
      decide
  change SatisfiesConstructiveAxiom2 (insertFiniteChord G_B_base (2, 0) (creationHeight G_B_base 2))
  exact .accrete base 0 1 2 (by decide) (by decide) (by decide) (certify_cycles (by decide))

-- Independence Case B.
/-- The triangle with an isolated loop satisfies both geometry predicates and
has acyclic mediated closure. The loop violates Axiom 1. -/
theorem independence_case_b :
    ¬ SatisfiesAxiom1 G_B ∧ SatisfiesStaticAxiom2 G_B ∧
      SatisfiesConstructiveAxiom2 G_B ∧ SatisfiesAxiom3 G_B := by
  refine ⟨?_, ⟨certify_cycles (by decide), ?_⟩, case_b_accretion,
    axiom3_of_single_arrow (by decide) (fun a b => (case_b_mediated_relation a b).mp)⟩
  · intro directed
    exact (directed 3 3 (by decide)).1 rfl
  · unfold AllSimple2PathsCompliant
    decide

-- Consistency row of the independence matrix.
/-- The zero-height directed initial tree satisfies the directed-link, static,
constructive, and mediated-closure predicates simultaneously. -/
theorem initial_tree_all_axioms :
    SatisfiesAxiom1 initialTree ∧ SatisfiesStaticAxiom2 initialTree ∧
      SatisfiesConstructiveAxiom2 initialTree ∧ SatisfiesAxiom3 initialTree := by
  have noCycle : ∀ c, FinSimpleCycle initialTree c → 2 ≤ c.length → False :=
    certify_cycles (by decide)
  have puc : AllSimple2PathsCompliant initialTree := by
    unfold AllSimple2PathsCompliant
    decide
  refine ⟨?_, ⟨fun c simple long => (noCycle c simple long).elim, puc⟩,
    .base noCycle puc, axiom3_of_empty (uniform_no_mediated (height := 0) (by decide))⟩
  unfold SatisfiesAxiom1 DirectedCausalLink TimestampedGraph.toDiGraph
  decide

end QBD.Ch02

#print axioms QBD.Ch02.case_b_mediated_relation
#print axioms QBD.Ch02.case_b_accretion
#print axioms QBD.Ch02.independence_case_b
#print axioms QBD.Ch02.initial_tree_all_axioms
```

**Verification Summary:**

The machine-checked proofs exhibit a concrete finite witness that satisfies geometric constructibility while violating directed-link constraints, together with a consistent initial tree satisfying all axioms simultaneously. Infinite-graph dynamics remain outside this finite model-theoretic certificate. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the logical separation of **Independence Case B** <Ref id="2.5.3" label="§2.5.3" />.

### 2.5.3.3 Commentary: Local Independence B {#2.5.3.3}

:::info[**Scope of the Raw Graph Universe**]
:::

The isolated loop tests the irreflexivity requirement independently of the triangle. It belongs to the raw input universe and persists in the proposed output, which makes the first axiom false there. The simple two-paths and the directed triangles of interest all lie in the other connected component, so their tests are unaffected by the added loop.

The accretion witness starts with a two-path and the isolated loop. Closing the two-path is legal for the chosen geometric diagnostic, whose base restriction concerns cycles on at least two vertices. This arrangement makes the geometric and directed-link truth values independently visible. For the live evolution, admissible inputs already respect the directed-link restriction, so the raw witness is a logical independence test on an enlarged domain.

---

### 2.5.4 Lemma: Raw Proposal Independence {#2.5.4}

:::info[**Raw Proposal Independence via Independence of Predicates on the Raw Proposal Space**]
:::

Let a raw proposal specify a graph, a triple $(v,w,u)$ and an absent chord $(u,v)$ at its source-maximum height, with a reverse-witness horizon of at least two. The output Axiom 1 test, geometric admission of the specified support and either causal test (bounded reverse witness or full output closure) are mutually independent in the sense that each can fail while the other two pass.

### 2.5.4.1 Proof: Raw Proposal Independence {#2.5.4.1}

:::tip[**Raw Proposal Independence via Evaluation of Three Explicit Proposals**]
:::

**I. Failure of Geometric Admission**

Geometric admission evaluates the candidate-relative two-path test (**Raw Proposal Independence** <Ref id="2.5.4" label="§2.5.4" />) (**Axiom 2 Geometric Constructibility** <Ref id="2.3.1" label="§2.3.1" />).

On $0\xrightarrow{0}1\xrightarrow{0}2\xrightarrow{0}3$ propose $(3,0)$ at height one with specified middle vertex $1$. The edge $(1,3)$ is absent, so the support fails. The added edge produces no loop or reciprocal pair. The reverse path has equal old heights, and the output has $R=\{(2,0)\}$, so both causal tests pass.

**II. Failure of Axiom 1**

On $0\xrightarrow{0}1\xrightarrow{0}2$ with an isolated height-zero loop at $3$, propose $(2,0)$ at height one. The support is unique, the old reverse path has equal heights, and $R$ of the output is $\{(1,0)\}$. The isolated loop remains, so Axiom 1 fails.

**III. Failure of the Causal Tests**

Use $A\xrightarrow{1}Z\xrightarrow{2}D\xrightarrow{3}C\xrightarrow{4}Z\xrightarrow{5}B$ and propose $(B,A)$ at height six. The only simple two-path from $A$ to $B$ is $A\to Z\to B$ and $(A,B)$ is absent. The chord is neither a loop nor reciprocal. The reverse witness has $1<5<6$, so it fails the bounded test. In the output, $A\xrightarrow{1}Z\xrightarrow{2}D$ and $D\xrightarrow{3}C\xrightarrow{4}Z\xrightarrow{5}B\xrightarrow{6}A$ give $A R D R A$, violating the closure test.

Q.E.D.

### 2.5.4.2 Calculation: Raw Proposal Predicate Table {#2.5.4.2}

:::note[**Raw Proposal Predicate Table via Finite Evaluation of the Three Raw Proposal Witnesses**]
:::

Verification of the raw proposal truth table (**Raw Proposal Independence** <Ref id="2.5.4.1" label="§2.5.4.1" />) (**Geometric Constructibility** <Ref id="2.3.1" label="§2.3.1" />) is based on the following protocols:

1.  **Fixtures:** Set the pre-state edge heights and proposed chord for each witness.
2.  **Predicates:** Evaluate geometric admission, the bounded reverse test, and the output closure independently.
3.  **Comparison:** Check the four truth values in each row.

```python
import networkx as nx


def relations(graph):
    relation = nx.DiGraph()
    relation.add_nodes_from(graph)
    for a in graph:
        for b in graph:
            if a == b:
                continue
            if any(len(path) >= 3 and increasing(graph, path)
                   for path in nx.all_simple_paths(graph, a, b)):
                relation.add_edge(a, b)
    return relation


def increasing(graph, path):
    heights = [graph[a][b]["height"] for a, b in zip(path, path[1:])]
    return all(left < right for left, right in zip(heights, heights[1:]))


def evaluate(edges, v, w, u):
    graph = nx.DiGraph()
    graph.add_weighted_edges_from(edges, weight="height")
    height = 1 + max(data["height"] for _, _, data in graph.in_edges(u, data=True))
    middle = {z for z in graph[v] if z not in {v, u} and graph.has_edge(z, u)}
    geometric = (len({v, w, u}) == 3 and middle == {w}
                 and not graph.has_edge(v, u) and not graph.has_edge(u, v))
    reverse_ok = not any(
        len(path) >= 3 and increasing(graph, path)
        and graph[path[-2]][u]["height"] < height
        for path in nx.all_simple_paths(graph, v, u, cutoff=5)
    )
    graph.add_edge(u, v, height=height)
    directed = all(a != b and not graph.has_edge(b, a) for a, b in graph.edges)
    return directed, geometric, reverse_ok, nx.is_directed_acyclic_graph(relations(graph))


fixtures = [
    ([(0, 1, 0), (1, 2, 0), (2, 3, 0)], 0, 1, 3),
    ([(0, 1, 0), (1, 2, 0), (3, 3, 0)], 0, 1, 2),
    ([("A", "Z", 1), ("Z", "D", 2), ("D", "C", 3),
      ("C", "Z", 4), ("Z", "B", 5)], "A", "Z", "B"),
]
expected = [(True, False, True, True), (False, True, True, True),
            (True, True, False, False)]
for index, (fixture, target) in enumerate(zip(fixtures, expected), 1):
    actual = evaluate(*fixture)
    assert actual == target
    print(f"Proposal {index}: {actual}")
```

**Simulation Results:**

```text
Proposal 1: (True, False, True, True)
Proposal 2: (False, True, True, True)
Proposal 3: (True, True, False, False)
```

**Conclusion:**

The three explicit proposals yield the stated truth table and confirm the predicate evaluations on the raw domain.

### 2.5.4.3 Type-Theoretic Validation via Lean 4 Core {#2.5.4.3}

:::note[**Lean 4 Encoding of Raw Proposal Independence via Predicate Equivalence and Transition Witnesses**]
:::

Type-theoretic certification of the raw proposal predicate independence established in **Raw Proposal Independence** <Ref id="2.5.4" label="§2.5.4" /> proceeds via the following verification strategy:

1.  **Model:** Raw candidate edge proposals on finite directed graphs, separate irreflexivity, asymmetry, and unique-support admissibility predicates, and three explicit proposal witnesses represent transition-level independence.
2.  **Certified Claims:** The module certifies three concrete raw proposal witnesses separating each admissibility condition from the others and proves that geometric admission is equivalent to **Axiom 2 Geometric Constructibility** <Ref id="2.3.1" label="§2.3.1" /> in **Raw Proposal Independence** <Ref id="2.5.4.1" label="§2.5.4.1" />.
3.  **Scope Boundary:** The certificate separates raw proposal predicates on individual candidate transitions. Downstream thermodynamic filtering and global causal admission are evaluated separately.

```lean
import QBD.Ch02.L2_5_3_IndependenceCaseB

namespace QBD.Ch02

variable {n : Nat}

-- A raw proposal records a fresh chord at its constructor height and a valid search horizon.
structure RawProposal (n : Nat) where
  old : FinTimestampedGraph n
  v : Fin n
  w : Fin n
  u : Fin n
  h : Nat
  L : Nat
  fresh : ¬ old.edges (u, v)
  heightCorrect : h = creationHeight old u
  horizon : 2 ≤ L

-- The raw output inserts the chord without evaluating any admission predicate.
def RawProposal.output (p : RawProposal n) : FinTimestampedGraph n :=
  insertFiniteChord p.old (p.u, p.v) p.h

-- The output directed-link test.
def outputAxiom1 (p : RawProposal n) : Prop := SatisfiesAxiom1 p.output

-- The geometric test uses the specified middle vertex and an absent return edge.
def geometricAdmission (p : RawProposal n) : Prop :=
  ThreeDistinct p.v p.w p.u ∧ FinitePUC p.old p.v p.w p.u ∧ ¬ p.old.edges (p.u, p.v)

/-- On a raw proposal the freshness proof is supplied, so the geometric test is Axiom 2. -/
theorem geometric_admission_iff_axiom2 (p : RawProposal n) :
    geometricAdmission p ↔ GeometricConstructibility p.old.toDiGraph p.v p.w p.u := by
  exact ⟨fun ⟨⟨vw, vu, wu⟩, ⟨first, second, unique⟩, _⟩ => ⟨⟨vw, wu, vu, first, second⟩, unique⟩,
    fun ⟨⟨vw, wu, vu, first, second⟩, unique⟩ => ⟨⟨vw, vu, wu⟩, ⟨first, second, unique⟩, p.fresh⟩⟩

-- The bounded guard excludes a simple increasing reverse witness below the chord height.
def boundedReverseOk (p : RawProposal n) : Prop :=
  ¬ ∃ path, FinMediatedPath p.old p.v p.u path ∧ path.length ≤ p.L ∧
    ∃ last, path.getLast? = some last ∧ p.old.height last < p.h

-- The output closure test examines the entire merged graph.
def outputClosureOk (p : RawProposal n) : Prop := SatisfiesAxiom3 p.output

-- Butterfly vertex labels in order A, Z, D, C, B.
def butterflyOld : FinTimestampedGraph 5 :=
  graphFrom [((0, 1), 1), ((1, 2), 2), ((2, 3), 3), ((3, 1), 4), ((1, 4), 5)]

-- Raw proposal with a missing second support edge.
def proposal1 (L : Nat) (minimum : 2 ≤ L) : RawProposal 4 where
  old := initialTree
  v := 0
  w := 1
  u := 3
  h := 1
  L := L
  fresh := by decide
  heightCorrect := by decide
  horizon := minimum

-- Raw proposal whose output retains the isolated loop.
def proposal2 (L : Nat) (minimum : 2 ≤ L) : RawProposal 4 where
  old := G_B_base
  v := 0
  w := 1
  u := 2
  h := 1
  L := L
  fresh := by decide
  heightCorrect := by decide
  horizon := minimum

-- Raw butterfly proposal closing the support A, Z, B at height six.
def proposal3 (L : Nat) (minimum : 2 ≤ L) : RawProposal 5 where
  old := butterflyOld
  v := 0
  w := 1
  u := 4
  h := 6
  L := L
  fresh := by decide
  heightCorrect := by decide
  horizon := minimum

/-- Adding the height-one return edge to the four-vertex path mediates only vertex 2 to vertex 0. -/
private theorem proposal1_mediated_relation :
    ∀ a b, FinMediated (insertFiniteChord initialTree (3, 0) 1) a b ↔ a = 2 ∧ b = 0 := by decide

-- Raw proposal truth-table row one.
/-- The malformed support fails geometry. The directed-link test and both causal tests pass. -/
theorem raw_proposal_1 (L : Nat) (minimum : 2 ≤ L) :
    outputAxiom1 (proposal1 L minimum) ∧ ¬ geometricAdmission (proposal1 L minimum) ∧
      boundedReverseOk (proposal1 L minimum) ∧ outputClosureOk (proposal1 L minimum) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · change ∀ a b, (insertFiniteChord initialTree (3, 0) 1).edges (a, b) →
      a ≠ b ∧ ¬ (insertFiniteChord initialTree (3, 0) 1).edges (b, a)
    decide
  · intro admission
    exact (by decide : ¬ initialTree.edges (1, 3)) admission.2.1.2.1
  · rintro ⟨path, witness, _, _⟩
    exact uniform_no_mediated (G := initialTree) (height := 0) (by decide) 0 3 ⟨path, witness⟩
  · exact axiom3_of_single_arrow (by decide) (fun a b => (proposal1_mediated_relation a b).mp)

-- Raw proposal truth-table row two.
/-- The isolated loop fails the directed-link test. The supported chord passes geometry and both causal tests. -/
theorem raw_proposal_2 (L : Nat) (minimum : 2 ≤ L) :
    ¬ outputAxiom1 (proposal2 L minimum) ∧ geometricAdmission (proposal2 L minimum) ∧
      boundedReverseOk (proposal2 L minimum) ∧ outputClosureOk (proposal2 L minimum) := by
  refine ⟨independence_case_b.1, ?_, ?_, independence_case_b.2.2.2⟩
  · change ThreeDistinct (0 : Fin 4) 1 2 ∧ FinitePUC G_B_base 0 1 2 ∧
      ¬ G_B_base.edges (2, 0)
    decide
  · rintro ⟨path, witness, _, _⟩
    exact uniform_no_mediated (G := G_B_base) (height := 0) (by decide) 0 2 ⟨path, witness⟩

-- Raw proposal truth-table row three.
/-- The butterfly passes the directed-link and geometry tests. Its old two-edge
reverse witness fails the guard at every permitted horizon, and its output has a mediated diagonal. -/
theorem raw_proposal_3 (L : Nat) (minimum : 2 ≤ L) :
    outputAxiom1 (proposal3 L minimum) ∧ geometricAdmission (proposal3 L minimum) ∧
      ¬ boundedReverseOk (proposal3 L minimum) ∧ ¬ outputClosureOk (proposal3 L minimum) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · change ∀ a b, (insertFiniteChord butterflyOld (4, 0) 6).edges (a, b) →
      a ≠ b ∧ ¬ (insertFiniteChord butterflyOld (4, 0) 6).edges (b, a)
    decide
  · change ThreeDistinct (0 : Fin 5) 1 4 ∧ FinitePUC butterflyOld 0 1 4 ∧
      ¬ butterflyOld.edges (4, 0)
    decide
  · intro guard
    apply guard
    have witness : FinMediatedPath butterflyOld 0 4 [(0, 1), (1, 4)] := by decide
    have below : butterflyOld.height (1, 4) < 6 := by decide
    exact ⟨[(0, 1), (1, 4)], witness, minimum, (1, 4), rfl, below⟩
  · intro acyclic
    let output := insertFiniteChord butterflyOld (4, 0) 6
    have forward : FinMediatedPath output 0 2 [(0, 1), (1, 2)] := by decide
    have backward : FinMediatedPath output 2 0 [(2, 3), (3, 1), (1, 4), (4, 0)] := by decide
    exact acyclic 0 (.prepend ⟨_, forward⟩ (.single ⟨_, backward⟩))

end QBD.Ch02

#print axioms QBD.Ch02.raw_proposal_1
#print axioms QBD.Ch02.raw_proposal_2
#print axioms QBD.Ch02.raw_proposal_3
#print axioms QBD.Ch02.geometric_admission_iff_axiom2
```

**Verification Summary:**

The machine-checked proofs verify three finite raw proposal witnesses demonstrating mutual independence of the local transition predicates and establish exact equivalence between geometric admission and the second axiom. Global causal filtering and dynamical selection weights remain outside this transition-level module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the independence claims of **Raw Proposal Independence** <Ref id="2.5.4" label="§2.5.4" />.

### 2.5.4.4 Commentary: Domain of the Transition Witnesses {#2.5.4.4}

:::info[**Domain of the Transition Witnesses**]
:::

A raw proposal specifies a proposed chord before testing the geometric and causal predicates. This enlarged domain is useful because one can ask which particular predicate rejects a candidate. The malformed support in the first example tests the geometric condition. The isolated loop in the second example lets the directed-link test fail while the proposed triangle remains locally well formed.

The two causal tests act on different objects. The bounded guard looks for a single reverse witness in the old graph. The full test computes the closure of all mediated pairs in the graph containing the chord. The third proposal fails each test by an explicit witness. Their agreement on this small table leaves the distinction between the predicates intact.

---

### 2.5.5 Proof: Independence of Axioms 1 and 2 {#2.5.5}

:::tip[**Independence of Axioms 1 and 2 via Comparison of Opposite Truth Assignments**]
:::

**I. Failure of Geometric Entailment**

$G_A$ satisfies Axioms 1 and 3 and fails both specified geometric predicates (**Independence Case A** <Ref id="2.5.2" label="§2.5.2" />).

**II. Failure of Causal Entailment**

The triangle and loop meet both geometric tests and have acyclic mediated closure, while the loop violates directed-link irreflexivity (**Independence Case B** <Ref id="2.5.3" label="§2.5.3" />).

**III. Scope of the Predicate Tests**

The two opposite assignments establish mutual non-entailment for each geometric predicate on the raw graph universe. Separate countermodels give the truth assignments on the raw proposal universe (**Raw Proposal Independence** <Ref id="2.5.4" label="§2.5.4" />).

Q.E.D.

### 2.5.5.1 Type-Theoretic Validation via Lean 4 Core {#2.5.5.1}

:::note[**Lean 4 Encoding of Independence of Axioms 1 and 2 via Modular Model Assembly**]
:::

Type-theoretic certification of the mutual logical independence established in **Independence of Axioms 1 and 2** <Ref id="2.5.1" label="§2.5.1" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports the certified Case A, Case B, and raw-proposal independence modules to package both graph-level and transition-level independence.
2.  **Certified Claims:** The module certifies mutual independence of the first two axioms at the graph level together with full predicate independence on raw candidate transitions in **Independence of Axioms 1 and 2** <Ref id="2.5.5" label="§2.5.5" />.
3.  **Scope Boundary:** Independence is established via explicit finite model-theoretic and transition-level witnesses. Dynamical selection probabilities and infinite-graph behavior remain outside this logical independence certificate.

```lean
import QBD.Ch02.L2_5_2_IndependenceCaseA
import QBD.Ch02.L2_5_3_IndependenceCaseB
import QBD.Ch02.L2_5_4_RawProposalIndependence

namespace QBD.Ch02

-- Assembly of the graph-level independence witnesses.
/-- Both directions of non-entailment hold on the same four-vertex universe with Axiom 3 imposed. -/
theorem axioms_one_two_independent :
    (∃ G : FinTimestampedGraph 4, SatisfiesAxiom1 G ∧ SatisfiesAxiom3 G ∧
      ¬ SatisfiesStaticAxiom2 G ∧ ¬ SatisfiesConstructiveAxiom2 G) ∧
    (∃ G : FinTimestampedGraph 4, ¬ SatisfiesAxiom1 G ∧ SatisfiesStaticAxiom2 G ∧
      SatisfiesConstructiveAxiom2 G ∧ SatisfiesAxiom3 G) :=
  ⟨⟨G_A, independence_case_a⟩, ⟨G_B, independence_case_b⟩⟩

/-- At each permitted cutoff, each raw test can fail on a proposal satisfying the other tests. -/
theorem raw_proposal_tests_independent (L : Nat) (minimum : 2 ≤ L) :
    (∃ p : RawProposal 4, p.L = L ∧ ¬ outputAxiom1 p ∧ geometricAdmission p ∧
      boundedReverseOk p ∧ outputClosureOk p) ∧
    (∃ p : RawProposal 4, p.L = L ∧ outputAxiom1 p ∧ ¬ geometricAdmission p ∧
      boundedReverseOk p ∧ outputClosureOk p) ∧
    (∃ p : RawProposal 5, p.L = L ∧ outputAxiom1 p ∧ geometricAdmission p ∧
      ¬ boundedReverseOk p ∧ ¬ outputClosureOk p) :=
  ⟨⟨proposal2 L minimum, rfl, raw_proposal_2 L minimum⟩,
    ⟨proposal1 L minimum, rfl, raw_proposal_1 L minimum⟩,
    ⟨proposal3 L minimum, rfl, raw_proposal_3 L minimum⟩⟩

end QBD.Ch02

#print axioms QBD.Ch02.axioms_one_two_independent
#print axioms QBD.Ch02.raw_proposal_tests_independent
```

**Verification Summary:**

The machine-checked proofs assemble the finite Case A, Case B, consistent-tree, and raw-proposal witnesses into closed theorems certifying both graph-level and transition-level independence of the first two axioms. Dynamical transition frequencies remain outside this model-theoretic assembly. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the independence claims of **Independence of Axioms 1 and 2** <Ref id="2.5.5" label="§2.5.5" />.

---

### 2.5.Z Implications and Synthesis {#2.5.Z}

:::note[**Independence**]
:::

Taken across static graphs, accreting trajectories, and raw candidate transitions, **Independence of Axioms 1 and 2** <Ref id="2.5.1" label="§2.5.1" /> and **Raw Proposal Independence** <Ref id="2.5.4" label="§2.5.4" /> rule out any hidden reduction between local rules even in the presence of global causality. Because the uniform-height $4$-cycle $G_A$ (**Independence Case A** <Ref id="2.5.2" label="§2.5.2" />) and the triangle-plus-loop union $G_B$ (**Independence Case B** <Ref id="2.5.3" label="§2.5.3" />) both leave Axiom 3 completely satisfied while separating Axiom 1 from both the static diagnostic and constructive accretion versions of Axiom 2, neither axiom can be recovered even by conjoining the other with the global strict-order postulate. Equally, isolating post-insertion link legality, geometric $2$-path support, and reverse-witness acyclicity across explicit transition witnesses proves that these three runtime predicates carve the space of single-step moves into genuinely independent binary gates.

That formal orthogonality carries direct architectural consequences for how an admissible constructor must verify updates and diagnose pathologies. Because neither local rule acts as a proxy for the other (even when evaluated around a single candidate chord $(u, v)$), a scheduler cannot compress Axiom 1 and Axiom 2 into one monolithic invariant or infer proposal legality solely from current snapshot topology. Moreover, separating the static diagnostic from constructive accretion underscores why compliance is partly path-dependent across multi-step histories: static state inspection checks only final structural properties of a snapshot, whereas constructive admissibility governs how proposals extend an existing base graph without seeding forbidden long cycles. Guarding transitions through orthogonal, non-overlapping checks guarantees that every rejected update maps unambiguously to an isolated violated postulate.

Crucially, however, the fourth witness row of the **Independence Matrix** signals an inverse structural question that pairwise independence leaves unresolved. Establishing that Axiom 1 cannot deduce Axiom 2 and Axiom 2 cannot deduce Axiom 1 demonstrates non-redundancy, yet settles nothing about whether *conjoining* both local axioms everywhere across edges and length-$\le 2$ neighborhoods suffices to forbid closed causal loops globally. We now confront that converse failure directly, demonstrating through multi-hop countermodels why local legality does not protect the global transitive closure of influence from paradox.

---

## 2.6 Inadequacy of Local Axioms {#2.6}

A critical realization confronts us when we examine the behavior of extended causal chains because we find that local rules alone fail to prevent global paradoxes from emerging in the transitive closure of the graph. Our primitives successfully police individual links yet remain blind to longer paths that bend around to touch their own origins to create time machines out of mediated influence. We must address the subtle danger that a sequence of individually valid steps could collectively form a structure that violates the logical consistency of the whole and creates a conflict between local legality and global causality. This forces us to confront the limits of reductionism in a system where global topology emerges from local rules.

The system remains vulnerable to transitive snarls where an event indirectly becomes its own ancestor through a sequence of valid steps if we rely solely on local constraints to govern the evolution. This failure destroys the partial order of the universe and collapses the distinction between past and future to render the timeline incoherent and physically impossible. A universe that permits such circular dependencies cannot support computation or evolution because the state of the system would become undefined and riddled with logical contradictions that prevent the consistent propagation of information. We cannot allow the local freedom of the graph to destroy its global consistency.

We address this inadequacy by exposing the specific failure modes of local axioms such as the mediated return illustrated by a directed four-cycle or the symmetric dependency in a bowtie configuration to diagnose the root of the instability. This diagnosis demonstrates the necessity of a third global constraint to enforce acyclicity across all scales and ensures that the arrow of time remains consistent not just for immediate neighbors but for the entire history of the universe. This moves our theory from a description of local interactions to a framework for global consistency and ensures that the causal order is an invariant property.

---

### 2.6.1 Theorem: Inadequacy of Local Axioms {#2.6.1}

:::info[**Demonstration of Global Inconsistency under Local Axioms due to Transitive Reflexivity and Symmetry Failures**]
:::

Let a system be constrained exclusively by Axioms 1 and 2. The transitive causal precedence relation $R^+$ closing **Effective Influence** <Ref id="2.6.2" label="§2.6.2" /> is not guaranteed to constitute a strict partial order. Specifically, the transitive closure of locally valid structures permits violations of strict irreflexivity ($u R^+ u$) and asymmetry ($u R^+ v \land v R^+ u$), thereby failing to enforce global causal consistency.

### 2.6.1.1 Commentary: Argument Outline {#2.6.1.1}

:::tip[**Structure of the Inadequacy of Local Axioms Argument via Local Limit Diagnosis, Reflexive Loop Exposure, Symmetric Loop Construction, and Global Prophylaxis Necessity**]
:::

The proof proceeds via Contradiction, assuming that local constraints alone suffice for global consistency to expose the emergent causal violations that refute this assumption.

```text
• 2.6.1 Theorem Inadequacy of Local Axioms  [by contradiction]
│
├── 2.6.2 Lemma: Effective Influence
│   ├── 2.6.2.1 Proof: Effective Influence
│   ├── 2.6.2.2 Validation: Lean 4 Core
│   └── 2.6.2.3 Commentary: Causal Mediation and Simultaneity Evasion
│
├── 2.6.3 Lemma: Strict Timestamps
│   ├── 2.6.3.1 Proof: Strict Timestamps
│   ├── 2.6.3.2 Validation: Lean 4 Core
│   └── 2.6.3.3 Commentary: Timestamp Strictness
│
├── 2.6.4 Lemma: Failure of Reflexivity
│   ├── 2.6.4.1 Proof: Failure of Reflexivity
│   ├── 2.6.4.2 Validation: Lean 4 Core
│   └── 2.6.4.3 Commentary: Non-Reflexive Causality
│
├── 2.6.5 Lemma: Failure of Asymmetry
│   ├── 2.6.5.1 Proof: Failure of Asymmetry
│   ├── 2.6.5.2 Validation: Lean 4 Core
│   ├── 2.6.5.3 Diagram: Bowtie Paradox
│   └── 2.6.5.4 Commentary: Asymmetry Constraints
│
├── 2.6.6 Lemma: Causal Acyclicity vs. Spatial Triangulation
│   ├── 2.6.6.1 Proof: Causal Acyclicity vs. Spatial Triangulation
│   ├── 2.6.6.2 Validation: Lean 4 Core
│   └── 2.6.6.3 Commentary: Causal and Spatial Interactions
│
├── 2.6.7 Lemma: Least Constructive Countermodel
│   ├── 2.6.7.1 Proof: Least Constructive Countermodel
│   ├── 2.6.7.2 Validation: Lean 4 Core
│   └── 2.6.7.3 Commentary: Candidate and Snapshot Uniqueness
│
├── 2.6.8 Lemma: Least Static Countermodel
│   ├── 2.6.8.1 Proof: Least Static Countermodel
│   ├── 2.6.8.2 Validation: Lean 4 Core
│   └── 2.6.8.3 Commentary: Butterfly Accretion
│
└── 2.6.9 Proof: Inadequacy of Local Axioms
    ├── 2.6.9.1 Corollary: Global Constraint
    ├── 2.6.9.2 Validation: Lean 4 Core
    └── 2.6.9.3 Diagram: Mediated Closure Loop
```

---

### 2.6.2 Lemma: Effective Influence {#2.6.2}

:::info[**Effective Influence via Strictly Increasing Simple Witnesses of Mediated Influence**]
:::

Let $uRv$ mean that there is a directed path from $u$ to $v$ of at least two edges, with pairwise distinct vertices and strictly increasing active heights. The relation $R$ is irreflexive and every witness admits a split at an interior vertex into two strictly increasing subpaths.

### 2.6.2.1 Proof: Effective Influence {#2.6.2.1}

:::tip[**Effective Influence via Decomposition of a Simple Increasing Witness**]
:::

**I. Witness and Endpoint Conditions**

For $P=(x_0,\ldots,x_k)$ with $k\ge2$, put $h_i=H(x_{i-1},x_i)$ for $1\le i\le k$ (**Creation Timestamp** <Ref id="1.4.4" label="§1.4.4" />). The witness conditions are

$$
\forall\,0\le i<j\le k,\ x_i\ne x_j,\qquad
\forall\,1\le i<k,\ h_i<h_{i+1}.
$$

A diagonal pair would give a witness with $0<k$ and $x_0=x_k=u$. At the distinct indices $0,k$, simplicity requires $x_0\ne x_k$. Thus

$$
(u,u)\in R\Longrightarrow (x_0=x_k\land x_0\ne x_k),\qquad
R\cap\{(u,u):u\in V\}=\varnothing .
$$

**II. Restriction to Two Subpaths**

For $1\le j<k$, set $P_-=(x_0,\ldots,x_j)$ and $P_+=(x_j,\ldots,x_k)$. Every edge of either path is an edge of $P$. Their height lists are $(h_1,\ldots,h_j)$ and $(h_{j+1},\ldots,h_k)$, respectively. For consecutive heights inside either list the comparisons are inherited from the displayed witness conditions, and at the shared vertex $x_j$ the comparison is $h_j<h_{j+1}$.

**III. Concatenation under a Strict Join**

Conversely, let $P_-,P_+$ be simple increasing paths of positive length with intersection of vertex sets exactly $\{x_j\}$ and with terminal and initial heights satisfying $h_j<h_{j+1}$. The concatenated vertex sequence uses the join once. A repeated vertex would have to repeat within one subpath, or belong to both outside the join, and each possibility contradicts a hypothesis. All height comparisons are

$$
h_1<\cdots<h_j,\qquad h_j<h_{j+1},\qquad
h_{j+1}<\cdots<h_k .
$$

These give one increasing list of length at least two, so the concatenation witnesses $x_0Rx_k$ (**Effective Influence** <Ref id="2.6.2" label="§2.6.2" />).

Q.E.D.

### 2.6.2.2 Type-Theoretic Validation via Lean 4 Core {#2.6.2.2}

:::note[**Lean 4 Encoding of Effective Influence via Mediated Path Decomposition and Strict Joins**]
:::

Type-theoretic certification of the structural properties of mediated causal paths established in **Effective Influence** <Ref id="2.6.2" label="§2.6.2" /> proceeds via the following verification strategy:

1.  **Model:** Timestamped directed graphs, simple directed edge paths of length at least two with strictly increasing heights, interior vertex splits, and strict join operations represent mediated effective influence.
2.  **Certified Claims:** The module certifies irreflexivity of mediated paths, interior vertex splitting, indexed path splitting, and strict height-ordered path joins in **Effective Influence** <Ref id="2.6.2.1" label="§2.6.2.1" />.
3.  **Scope Boundary:** The certificate establishes structural properties of mediated paths on arbitrary timestamped graphs. Acyclicity of the transitive closure requires additional global constraints.

```lean
import QBD.Ch02.FiniteModels

namespace QBD.Ch02

variable {n : Nat} {V : Type}

theorem directed_split {E : Edge V → Prop} {a b : V} {p q : List (Edge V)}
    (path : DirectedEdgePath E a b (p ++ q)) :
    ∃ mid, DirectedEdgePath E a mid p ∧ DirectedEdgePath E mid b q := by
  induction p generalizing a with
  | nil => exact ⟨a, rfl, path⟩
  | cons e rest ih =>
    obtain ⟨mid, left, right⟩ := ih path.2.2
    exact ⟨mid, ⟨path.1, path.2.1, left⟩, right⟩

-- Membership and the endpoint of a directed walk.
/-- The final vertex occurs in the vertex list, including in the targets if there is an edge. -/
private theorem finish_mem {E : Edge V → Prop} {a b : V} {p : List (Edge V)}
    (path : DirectedEdgePath E a b p) : b ∈ a :: p.map Prod.snd := by
  induction p generalizing a with
  | nil => exact List.mem_cons.mpr (Or.inl path.symm)
  | cons e rest ih => exact List.mem_cons_of_mem _ (ih path.2.2)

-- The endpoint is an edge target in a nonempty directed walk.
/-- The last vertex of a nonempty walk belongs to the list of edge targets. -/
private theorem finish_mem_targets {E : Edge V → Prop} {a b : V} {p : List (Edge V)}
    (path : DirectedEdgePath E a b p) (nonempty : p ≠ []) : b ∈ p.map Prod.snd := by
  cases p with
  | nil => exact False.elim (nonempty rfl)
  | cons e rest => exact finish_mem path.2.2

-- Irreflexivity of effective influence.
/-- The targets of a nonempty simple path cannot contain its starting vertex. -/
theorem mediated_irreflexive (G : FinTimestampedGraph n) : ∀ u, ¬ FinMediated G u u := by
  rintro u ⟨path, length, directed, _, simple⟩
  exact (List.nodup_cons.mp simple).1
    (finish_mem_targets directed (List.length_pos_iff.mp (by omega)))

-- Interior splits of mediated witnesses.
/-- Any decomposition into positive-length pieces yields simple increasing subpaths,
with a strictly increasing comparison between the terminal and initial edges at the join. -/
theorem mediated_interior_split {G : FinTimestampedGraph n} {a b : Fin n}
    {left right : List (Edge (Fin n))} (leftNonempty : left ≠ []) (rightNonempty : right ≠ [])
    (witness : FinMediatedPath G a b (left ++ right)) :
    ∃ mid last first, DirectedEdgePath G.edges a mid left ∧ DirectedEdgePath G.edges mid b right ∧
      IsSimple a left ∧ IsSimple mid right ∧
      IsEdgePathMonotone G.height left ∧ IsEdgePathMonotone G.height right ∧
      left.getLast? = some last ∧ right.head? = some first ∧ G.height last < G.height first := by
  obtain ⟨_, directed, monotone, simple⟩ := witness
  obtain ⟨mid, leftPath, rightPath⟩ := directed_split directed
  have allDistinct : ((a :: left.map Prod.snd) ++ right.map Prod.snd).Nodup := by
    simpa [IsSimple] using simple
  obtain ⟨leftSimple, rightTargets, disjoint⟩ := List.nodup_append.mp allDistinct
  have rightSimple : IsSimple mid right := List.nodup_cons.mpr
    ⟨fun overlap => disjoint mid (List.mem_cons_of_mem _ (finish_mem_targets leftPath leftNonempty))
      mid overlap rfl, rightTargets⟩
  obtain ⟨leftMono, rightMono, across⟩ := List.pairwise_append.mp monotone
  let last := left.getLast leftNonempty
  let first := right.head rightNonempty
  exact ⟨mid, last, first, leftPath, rightPath, leftSimple, rightSimple, leftMono, rightMono,
    List.getLast?_eq_some_getLast leftNonempty, List.head?_eq_some_head rightNonempty,
    across last (List.getLast_mem _) first (List.head_mem _)⟩

-- Splitting at an arbitrary interior edge count.
/-- Taking and dropping any positive number of edges less than the witness length
gives the two nonempty simple increasing subpaths and the strict join comparison. -/
theorem mediated_split_at {G : FinTimestampedGraph n} {a b : Fin n} {p : List (Edge (Fin n))}
    (witness : FinMediatedPath G a b p) {j : Nat} (positive : 0 < j) (inside : j < p.length) :
    let left := p.take j
    let right := p.drop j
    ∃ mid last first, left ≠ [] ∧ right ≠ [] ∧
      DirectedEdgePath G.edges a mid left ∧ DirectedEdgePath G.edges mid b right ∧
      IsSimple a left ∧ IsSimple mid right ∧
      IsEdgePathMonotone G.height left ∧ IsEdgePathMonotone G.height right ∧
      left.getLast? = some last ∧ right.head? = some first ∧ G.height last < G.height first := by
  have left : p.take j ≠ [] := List.length_pos_iff.mp (by
    rw [List.length_take]
    omega)
  have right : p.drop j ≠ [] := List.length_pos_iff.mp (by
    rw [List.length_drop]
    omega)
  have splitWitness : FinMediatedPath G a b (p.take j ++ p.drop j) := by
    rw [List.take_append_drop]
    exact witness
  obtain ⟨mid, last, first, properties⟩ := mediated_interior_split left right splitWitness
  exact ⟨mid, last, first, left, right, properties⟩

private theorem height_le_last {H : Edge V → Nat} {path : List (Edge V)} {last : Edge V}
    (mono : IsEdgePathMonotone H path) (ending : path.getLast? = some last) :
    ∀ e ∈ path, H e ≤ H last := by
  obtain ⟨pre, rfl⟩ := List.getLast?_eq_some_iff.mp ending
  intro e member
  rcases List.mem_append.mp member with inside | lastOnly
  · exact Nat.le_of_lt ((List.pairwise_append.mp mono).2.2 e inside last (by simp))
  · simpa using (show H e ≤ H last from (List.mem_singleton.mp lastOnly).symm ▸ Nat.le_refl _)

-- Monotonicity bounds every edge below by the initial height.
/-- The initial height is a lower bound for every later edge's height. -/
private theorem first_height_le {H : Edge V → Nat} {path : List (Edge V)} {first : Edge V}
    (mono : IsEdgePathMonotone H path) (starting : path.head? = some first) :
    ∀ e ∈ path, H first ≤ H e := by
  cases path with
  | nil => simp at starting
  | cons e rest =>
    have eq : e = first := by simpa using starting
    subst e
    exact List.forall_mem_cons.mpr ⟨Nat.le_refl _, fun next member =>
      Nat.le_of_lt ((List.pairwise_cons.mp mono).1 next member)⟩

-- Strict concatenation at a simple join.
/-- Positive-length simple increasing paths join to a mediated witness when their
only common vertex is the join and the heights strictly increase across it. -/
theorem mediated_strict_join {G : FinTimestampedGraph n} {a mid b : Fin n}
    {left right : List (Edge (Fin n))} {last first : Edge (Fin n)}
    (leftPath : DirectedEdgePath G.edges a mid left) (rightPath : DirectedEdgePath G.edges mid b right)
    (leftSimple : IsSimple a left) (rightSimple : IsSimple mid right)
    (leftMono : IsEdgePathMonotone G.height left) (rightMono : IsEdgePathMonotone G.height right)
    (common : ∀ z, z ∈ a :: left.map Prod.snd → z ∈ mid :: right.map Prod.snd → z = mid)
    (ending : left.getLast? = some last) (starting : right.head? = some first)
    (increases : G.height last < G.height first) :
    FinMediatedPath G a b (left ++ right) := by
  have leftLength := List.length_pos_iff.mpr (List.ne_nil_of_mem (List.mem_of_getLast? ending))
  have rightLength := List.length_pos_iff.mpr (List.ne_nil_of_mem (List.mem_of_head? starting))
  refine ⟨by simp only [List.length_append]; omega, DirectedEdgePath.append leftPath rightPath, ?_, ?_⟩
  · exact List.pairwise_append.mpr ⟨leftMono, rightMono, fun e he f hf =>
      Nat.lt_of_le_of_lt (height_le_last leftMono ending e he)
        (Nat.lt_of_lt_of_le increases (first_height_le rightMono starting f hf))⟩
  · have combined : ((a :: left.map Prod.snd) ++ right.map Prod.snd).Nodup :=
      List.nodup_append.mpr ⟨leftSimple, (List.nodup_cons.mp rightSimple).2, fun z hz y hy eq => by
        subst y
        have join := common z hz (List.mem_cons_of_mem _ hy)
        exact (List.nodup_cons.mp rightSimple).1 (join ▸ hy)⟩
    simpa [IsSimple] using combined

end QBD.Ch02

#print axioms QBD.Ch02.mediated_irreflexive
#print axioms QBD.Ch02.mediated_interior_split
#print axioms QBD.Ch02.mediated_split_at
#print axioms QBD.Ch02.mediated_strict_join
```

**Verification Summary:**

The machine-checked proofs establish that mediated effective influence is irreflexive, decomposes cleanly at interior vertices and indices, and supports strict height-monotone joins. Global acyclicity of the transitive closure requires further constraints outside this path-structure module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the path properties of **Effective Influence** <Ref id="2.6.2" label="§2.6.2" />.

### 2.6.2.3 Commentary: Causal Mediation and Simultaneity Evasion {#2.6.2.3}

:::info[**Single Witnesses and Transitive Closure**]
:::

The two descriptions of mediated influence use different composition operations. A single witness is a spatial path with pairwise distinct vertices and increasing heights. Its split into two subpaths preserves the comparisons because both pieces come from the same witness. Either piece can be a direct edge if the split lies one step from an endpoint.

Taking the transitive closure composes pairs of the mediated relation. The relation composition only identifies the common endpoint. It can combine witnesses whose heights reset at that endpoint, or whose vertex lists would repeat a position when concatenated. This is how a diagonal of the closure can arise even though every individual witness has distinct endpoints and the relation itself has no diagonal. The closure is built from nonempty chains of mediated pairs.

---

### 2.6.3 Lemma: Strict Timestamps {#2.6.3}

:::info[**Strict Timestamps via Strict and Weak Height Filtering**]
:::

Let $R_{\le}$ use the same simple paths of length at least two as $R$, with nondecreasing heights in place of strictly increasing heights. Then $R\subseteq R_{\le}$, and the inclusion can be strict even when both relations have acyclic closure.

### 2.6.3.1 Proof: Strict Timestamps {#2.6.3.1}

:::tip[**Strict Timestamps via Comparison of Strict and Weak Inequalities**]
:::

**I. Domain and Objects**

Both tests use the same underlying spatial path family (**Strict Timestamps** <Ref id="2.6.3" label="§2.6.3" />) (**Effective Influence** <Ref id="2.6.2" label="§2.6.2" />).

**II. Inclusion**

For every witness of $uRv$, each comparison $h_i<h_{i+1}$ implies $h_i\le h_{i+1}$, giving $uR_{\le}v$.

**III. Equal-Height Witness**

The graph $a\xrightarrow{0}b\xrightarrow{0}c$ has outgoing sets $\{b\},\{c\},\varnothing$ in that order. Its only two-edge path is $(a,b,c)$ and $c$ has no successor. The height pair $(0,0)$ fails $0<0$ and satisfies $0\le0$. Hence

$$
R=\varnothing,\qquad R_{\le}=\{(a,c)\}.
$$

No pair in $R_{\le}$ starts at $c$, so $R_{\le}^2=\varnothing$ and $R_{\le}^+=\{(a,c)\}$. Also $R^+=\varnothing$. Both closures have empty diagonal. Acyclicity of the weak relation therefore permits equal heights along a mediated path.

Q.E.D.

### 2.6.3.2 Type-Theoretic Validation via Lean 4 Core {#2.6.3.2}

:::note[**Lean 4 Encoding of Strict Timestamps via Weak Mediation and Equal-Height Separation**]
:::

Type-theoretic certification of the strict-versus-weak timestamp mediation established in **Strict Timestamps** <Ref id="2.6.3" label="§2.6.3" /> proceeds via the following verification strategy:

1.  **Model:** Timestamped directed graphs, strictly increasing versus non-decreasing edge-height path predicates, and an explicit equal-height finite counterexample represent the strictness requirement.
2.  **Certified Claims:** The module certifies that strict timestamp mediation implies weak timestamp mediation and exhibits an explicit equal-height counterexample showing the converse fails in **Strict Timestamps** <Ref id="2.6.3.1" label="§2.6.3.1" />.
3.  **Scope Boundary:** The separation applies to active snapshot edge-height labels. Chronological creation-occurrence ordering is tracked separately on the historical ledger.

```lean
import QBD.Ch02.L2_6_2_EffectiveInfluence

namespace QBD.Ch02

variable {n : Nat} {V : Type}

-- A weak witness keeps the same endpoint, length, and simplicity conditions.
def IsWeakMediatedPath (G : FinTimestampedGraph n) (a b : Fin n) (path : List (Edge (Fin n))) : Prop :=
  2 ≤ path.length ∧ DirectedEdgePath G.edges a b path ∧
    path.Pairwise (fun e f => G.height e ≤ G.height f) ∧ IsSimple a path

-- Weak mediation uses nondecreasing heights.
def MediatedWeak (G : FinTimestampedGraph n) (a b : Fin n) : Prop :=
  ∃ path, IsWeakMediatedPath G a b path

instance (G : FinTimestampedGraph n) (a b : Fin n) (p : List (Edge (Fin n))) :
    Decidable (IsWeakMediatedPath G a b p) := by
  unfold IsWeakMediatedPath
  infer_instance

instance (G : FinTimestampedGraph n) (a b : Fin n) : Decidable (MediatedWeak G a b) :=
  decideSimplePaths a b (IsWeakMediatedPath G a b) (fun _ witness => witness.2.1)
    (fun _ witness => witness.2.2.2)

/-- Every strictly increasing simple witness also witnesses nondecreasing mediation. -/
theorem mediated_implies_weak {G : FinTimestampedGraph n} {a b : Fin n}
    (arrow : FinMediated G a b) : MediatedWeak G a b := by
  obtain ⟨p, length, directed, mono, simple⟩ := arrow
  exact ⟨p, length, directed, List.Pairwise.imp (fun lt => Nat.le_of_lt lt) mono, simple⟩

-- The outward equal-height two-path.
def equalHeightPath : FinTimestampedGraph 3 := graphFrom [((0, 1), 0), ((1, 2), 0)]

-- Weak filtering is strictly weaker even when both closures are acyclic.
/-- The only weak arrow is 0 to 2, while equal heights exclude every strict arrow. -/
theorem strict_weak_timestamp_example :
    (∀ a b, ¬ FinMediated equalHeightPath a b) ∧
    (∀ a b, MediatedWeak equalHeightPath a b ↔ a = 0 ∧ b = 2) ∧
    SatisfiesAxiom3 equalHeightPath ∧ (∀ a, ¬ Reachable (MediatedWeak equalHeightPath) a a) ∧
    FinMediated equalHeightPath ≠ MediatedWeak equalHeightPath := by
  have weak : ∀ a b, MediatedWeak equalHeightPath a b ↔ a = 0 ∧ b = 2 := by decide
  have uniform (a b : Fin 3) : equalHeightPath.height (a, b) = 0 := by
    have all : ∀ a b : Fin 3, equalHeightPath.height (a, b) = 0 := by decide
    exact all a b
  have empty (a b : Fin 3) : ¬ FinMediated equalHeightPath a b := by
    rintro ⟨p, length, _, mono, _⟩
    rcases p with _ | ⟨first, _ | ⟨second, rest⟩⟩
    · simp at length
    · simp at length
    have comparison := (List.pairwise_cons.mp mono).1 second (by simp)
    change equalHeightPath.height (first.1, first.2) <
      equalHeightPath.height (second.1, second.2) at comparison
    rw [uniform first.1 first.2, uniform second.1 second.2] at comparison
    exact Nat.lt_irrefl _ comparison
  refine ⟨empty, weak, ?_, ?_, ?_⟩
  · exact axiom3_of_empty empty
  · have increases {a b} (arrow : MediatedWeak equalHeightPath a b) : a.val < b.val := by
      obtain ⟨rfl, rfl⟩ := (weak a b).mp arrow
      decide
    exact fun a loop => Nat.lt_irrefl _ (StrictCausalMonotonicity.onReachable (h := Fin.val) (fun _ _ step => increases step) loop)
  · intro eq
    have arrow := (weak 0 2).mpr ⟨rfl, rfl⟩
    exact empty 0 2 (eq.symm ▸ arrow)

end QBD.Ch02

#print axioms QBD.Ch02.mediated_implies_weak
#print axioms QBD.Ch02.strict_weak_timestamp_example
```

**Verification Summary:**

The machine-checked proofs confirm that strictly increasing edge heights along a mediated path imply weak monotonicity, while an explicit equal-height finite graph witnesses that weak monotonicity does not entail strict causal mediation. Historical ledger ordering remains outside this snapshot-level check. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the separation claims of **Strict Timestamps** <Ref id="2.6.3" label="§2.6.3" />.

### 2.6.3.3 Commentary: Timestamp Strictness {#2.6.3.3}

:::info[**Active Heights and Occurrence Order**]
:::

Replacing a strict comparison with a weak one introduces spatial paths along edges of equal height. This change matters even on an outward two-path, where no directed cycle is possible. The example isolates the effect of the height predicate because the graph and the underlying family of simple paths are fixed.

The occurrence order uses the supporting inputs of a creation event, whereas the spatial witness test compares the active heights along a path in one snapshot. Strict increase for occurrence dependencies comes from the source maximum at creation. The absence of a cycle in a relation constructed with weak comparisons supplies no numerical inequality for the heights of its individual edges. An increasing numerical sequence is a sufficient witness condition under the stated path test.

---

### 2.6.4 Lemma: Failure of Reflexivity {#2.6.4}

:::info[**Violation of Irreflexivity through Closure of Four-Cycle Witnesses**]
:::

Let $R$ denote mediated simple-path influence on the timestamped directed four-cycle $A\xrightarrow1B\xrightarrow2C\xrightarrow3D\xrightarrow4A$. Then $AR^+A$ in the nonempty transitive closure, although the simple-path relation $R$ is itself irreflexive (**Axiom 3 Acyclic Effective Causality** <Ref id="2.7.1" label="§2.7.1" />).

### 2.6.4.1 Proof: Failure of Reflexivity {#2.6.4.1}

:::tip[**Demonstration of Self-Influence via Transitive Analysis**]
:::

**I. The Two Simple Witnesses**

The vertices $A,B,C,D$ are distinct. The sequences $(A,B,C)$ and $(C,D,A)$ have no repeated vertices, have length two, and satisfy the respective height tests $1<2$ and $3<4$ (**Effective Influence** <Ref id="2.6.2" label="§2.6.2" />). Hence

$$
A\,R\,C,\qquad C\,R\,A.
$$

**II. Nonempty Transitive Closure**

A witness for $xR^+y$ is a finite sequence $x=x_0R x_1R\cdots R x_m=y$ with $m\ge1$. The sequence of intermediate vertices $(A,C,A)$ has two $R$-steps, so

$$
A\,R\,C\land C\,R\,A\Longrightarrow AR^+A.
$$

The composed witness is an $R$-chain. It is not required to be one simple spatial path.

**III. Irreflexivity of the Original Filter**

If $x\,R\,x$, a simple path of length at least two would have identical first and last vertices, contrary to pairwise vertex distinctness. Therefore $\neg(x\,R\,x)$ for every $x$, even in this countermodel.

**IV. Conclusion**

$$
\boxed{\forall x,\ \neg(x\,R\,x),\qquad AR^+A.}
$$

The closure violates the required causal irreflexivity (**Failure of Reflexivity** <Ref id="2.6.4" label="§2.6.4" />).

Q.E.D.

### 2.6.4.2 Type-Theoretic Validation via Lean 4 Core {#2.6.4.2}

:::note[**Lean 4 Encoding of Failure of Reflexivity via Square Closure Witness**]
:::

Type-theoretic certification of the reflexive closure counterexample established in **Failure of Reflexivity** <Ref id="2.6.4" label="§2.6.4" /> proceeds via the following verification strategy:

1.  **Model:** A finite four-vertex timestamped square graph, mediated effective-influence witnesses, and the nonempty transitive closure relation represent reflexive causal closure.
2.  **Certified Claims:** The module certifies that the mediated transitive closure on the four-vertex square graph contains a reflexive self-reachability pair in **Failure of Reflexivity** <Ref id="2.6.4.1" label="§2.6.4.1" />.
3.  **Scope Boundary:** The counterexample demonstrates that local irreflexivity of mediated paths does not prevent reflexivity of the transitive closure. Global enforcement requires the third axiom.

```lean
import QBD.Ch02.L2_6_2_EffectiveInfluence

namespace QBD.Ch02

-- The increasing-height square from §2.6.4.
def reflexivitySquare : FinTimestampedGraph 4 :=
  graphFrom [((0, 1), 1), ((1, 2), 2), ((2, 3), 3), ((3, 0), 4)]

/-- The two perimeter halves witness mutual influence although direct mediated self-pairs are impossible. -/
theorem square_closure_reflexive :
    (∀ x, ¬ FinMediated reflexivitySquare x x) ∧ FinMediated reflexivitySquare 0 2 ∧
      FinMediated reflexivitySquare 2 0 ∧ Reachable (FinMediated reflexivitySquare) 0 0 := by
  have forward : FinMediated reflexivitySquare 0 2 := ⟨[(0, 1), (1, 2)], by decide⟩
  have back : FinMediated reflexivitySquare 2 0 := ⟨[(2, 3), (3, 0)], by decide⟩
  exact ⟨mediated_irreflexive _, forward, back, .prepend forward (.single back)⟩

end QBD.Ch02

#print axioms QBD.Ch02.square_closure_reflexive
```

**Verification Summary:**

The machine-checked proof exhibits a four-vertex timestamped square whose mediated effective-influence relation produces a reflexive pair in its nonempty transitive closure, proving that irreflexive mediation alone does not prevent causal loops. Global loop prevention remains outside this counterexample module. The Lean 4 kernel accepts the closed proof term using only standard axioms, certifying the counterexample of **Failure of Reflexivity** <Ref id="2.6.4" label="§2.6.4" />.

### 2.6.4.3 Commentary: Non-Reflexive Causality {#2.6.4.3}
:::tip[**Elimination of Self-Causation at the Micro-Scale**]
:::

The simple-path definition already excludes a self-pair in the original mediated influence relation. The independent causal requirement concerns cycles formed by chains of those influence steps. A chain can return to its starting vertex even though every individual witness has distinct vertices and increasing internal heights. The four-vertex example isolates that distinction: it supplies two valid mediated witnesses, while their composition belongs to a transitive closure rather than to the original class of simple chronological paths.

This separation also explains why a closed spatial walk is insufficient as a simple-path witness. Repeating the starting vertex changes the mathematical object being used. The temporal filter and the nonempty transitive closure must therefore remain visible in both statements and proofs. Acyclicity of the closure gives an actual strict order; its preservation by a particular bounded scheduler check is a further dynamical obligation. The countermodel motivates that obligation without claiming that a chronology-violating spatial assignment is an admissible physical trajectory.

---

### 2.6.5 Lemma: Failure of Asymmetry {#2.6.5}

:::info[**Mutual Influence from Increasing Spatial Arcs**]
:::

Let $G$ be a directed cycle of length $L\ge4$. There is a height assignment under which two vertices $a,b$ satisfy $aRb$ and $bRa$ along simple spatial arcs with disjoint interiors.

### 2.6.5.1 Proof: Failure of Asymmetry {#2.6.5.1}

:::tip[**Failure of Asymmetry via Separate Height Assignments on the Two Cycle Arcs**]
:::

**I. Domain and Objects**

The arc endpoints define mediated pairs when each arc passes the strict test (**Failure of Asymmetry** <Ref id="2.6.5" label="§2.6.5" />) (**Effective Influence** <Ref id="2.6.2" label="§2.6.2" />).

**II. Splitting the Perimeter**

Index the perimeter $x_0,\ldots,x_{L-1},x_0$. Put $a=x_0$ and $b=x_2$. The two directed arcs have lengths $2$ and $L-2$, and their interiors are $\{x_1\}$ and $\{x_3,\ldots,x_{L-1}\}$.

**III. Witness Heights**

Assign heights $1,2$ on the first arc and $1,2,\ldots,L-2$ on the second. Each arc has at least two edges, pairwise distinct vertices, and strictly increasing heights. Thus

$$
a\mathrel R b,\qquad b\mathrel R a,\qquad (a,a)\in R^+ .
$$

Q.E.D.

### 2.6.5.2 Type-Theoretic Validation via Lean 4 Core {#2.6.5.2}

:::note[**Lean 4 Encoding of Failure of Asymmetry via Increasing Perimeter Arcs**]
:::

Type-theoretic certification of the mutual mediation established in **Failure of Asymmetry** <Ref id="2.6.5" label="§2.6.5" /> proceeds via the following verification strategy:

1.  **Model:** Finite timestamped bowtie graphs, strictly increasing perimeter arcs, and bidirectional mediated influence witnesses represent failure of asymmetry.
2.  **Certified Claims:** The module certifies strictly increasing perimeter arcs in both directions and proves mutual effective mediation between distinct vertices in **Failure of Asymmetry** <Ref id="2.6.5.1" label="§2.6.5.1" />.
3.  **Scope Boundary:** The witness shows that local edge asymmetry does not imply asymmetry of mediated effective influence. Global asymmetry requires the third axiom.

```lean
import QBD.Ch02.L2_6_2_EffectiveInfluence

namespace QBD.Ch02

-- Wrap an integer index onto the finite perimeter.
def wrapVertex (L : Nat) (positive : 0 < L) (i : Nat) : Fin L :=
  ⟨i % L, Nat.mod_lt _ positive⟩

-- The perimeter carries heights 1,2 on its first arc and 1 through L-2 on its second.
def timestampedPerimeter (L : Nat) (positive : 0 < L) : FinTimestampedGraph L :=
  TimestampedGraph.ofOptionalHeights fun e =>
    if e.2 = wrapVertex L positive (e.1.val + 1) then
      some (if e.1.val < 2 then e.1.val + 1 else e.1.val - 1)
    else none

-- A contiguous segment of successor edges on the perimeter.
def perimeterArc (L : Nat) (positive : 0 < L) (start length : Nat) : List (Edge (Fin L)) :=
  (List.range' start length).map (fun i => (wrapVertex L positive i, wrapVertex L positive (i + 1)))

-- The perimeter edge set is exactly the successor edges.
/-- The height map is present exactly when the target is the source's cyclic successor. -/
theorem perimeter_edge {L : Nat} (positive : 0 < L) (u v : Fin L) :
    (timestampedPerimeter L positive).edges (u, v) ↔ v = wrapVertex L positive (u.val + 1) := by
  simp [TimestampedGraph.edges, timestampedPerimeter, TimestampedGraph.ofOptionalHeights]

-- Successor commutes with reduction modulo the perimeter length.
/-- A step after wrapping is identical to wrapping after the step. -/
theorem wrap_successor {L : Nat} (positive : 0 < L) (i : Nat) :
    wrapVertex L positive (i + 1) = wrapVertex L positive ((wrapVertex L positive i).val + 1) :=
  Fin.ext (Nat.mod_add_mod i L 1).symm

-- A contiguous list of perimeter indices forms a directed path.
/-- It starts at the wrapped first index and finishes at the wrapped index after the last edge. -/
theorem perimeter_arc_directed {L : Nat} (positive : 0 < L) (start length : Nat) :
    DirectedEdgePath (timestampedPerimeter L positive).edges (wrapVertex L positive start)
      (wrapVertex L positive (start + length)) (perimeterArc L positive start length) := by
  induction length generalizing start with
  | zero => simp [perimeterArc, DirectedEdgePath]
  | succ length ih =>
    simp only [perimeterArc, List.range'_succ, List.map_cons]
    refine ⟨(perimeter_edge positive _ _).mpr (wrap_successor positive start), rfl, ?_⟩
    have endpoint : start + (length + 1) = start + 1 + length := by omega
    rw [endpoint]
    exact ih (start + 1)

-- Perimeter vertices in a contiguous segment.
/-- The initial vertex and all targets are the consecutive indices including both endpoints. -/
theorem perimeter_arc_vertices {L : Nat} (positive : 0 < L) (start length : Nat) :
    wrapVertex L positive start :: (perimeterArc L positive start length).map Prod.snd =
      (List.range' start (length + 1)).map (wrapVertex L positive) := by
  simp only [perimeterArc, List.map_map, List.range'_succ, List.map_cons]
  congr 1
  rw [List.range'_succ_left, List.map_map]
  rfl

-- Simplicity of a segment through at most one wrap.
/-- Two increasing indices in the segment remain distinct after wrapping when
the segment either stops short of the wrap or starts strictly after zero. -/
theorem perimeter_arc_simple {L : Nat} (positive : 0 < L) {start length : Nat}
    (bound : start + length ≤ L) (noRepeat : 0 < start ∨ start + length < L) :
    IsSimple (wrapVertex L positive start) (perimeterArc L positive start length) := by
  unfold IsSimple
  rw [perimeter_arc_vertices]
  apply List.pairwise_map.mpr
  apply (List.pairwise_lt_range' (s := start) (n := length + 1)).imp_of_mem
  intro i j hi hj lt eq
  have lo := (List.mem_range'_1.mp hi).1
  have high := (List.mem_range'_1.mp hj).2
  have iLt : i < L := by omega
  have vals : i % L = j % L := congrArg Fin.val eq
  rw [Nat.mod_eq_of_lt iLt] at vals
  by_cases jLt : j < L
  · rw [Nat.mod_eq_of_lt jLt] at vals
    omega
  · have atWrap : j = L := by omega
    subst j
    simp at vals
    omega

-- Perimeter heights in the unwrapped source index range.
/-- Each edge in either arc reads the height assigned to its natural-number source index. -/
private theorem perimeter_arc_edge_height {L : Nat} (positive : 0 < L) {i : Nat} (inside : i < L) :
    (timestampedPerimeter L positive).height (wrapVertex L positive i, wrapVertex L positive (i + 1)) =
      (if i < 2 then i + 1 else i - 1) := by
  change (if wrapVertex L positive (i + 1) = wrapVertex L positive ((wrapVertex L positive i).val + 1)
    then some (if (wrapVertex L positive i).val < 2 then (wrapVertex L positive i).val + 1
      else (wrapVertex L positive i).val - 1) else none).getD 0 = _
  rw [ite_eq_left (wrap_successor positive i)]
  simp [wrapVertex, Nat.mod_eq_of_lt inside]

-- Strict increase along either side of the split.
/-- An arc within one height range inherits strict increase from its unwrapped indices. -/
private theorem perimeter_arc_mono {L : Nat} (positive : 0 < L) {start length : Nat}
    (bound : start + length ≤ L) (side : start + length ≤ 2 ∨ 2 ≤ start) :
    IsEdgePathMonotone (timestampedPerimeter L positive).height
      (perimeterArc L positive start length) := by
  unfold IsEdgePathMonotone perimeterArc
  apply List.pairwise_map.mpr
  apply (List.pairwise_lt_range' (s := start) (n := length)).imp_of_mem
  intro i j hi hj lt
  obtain ⟨iLo, iHi⟩ := List.mem_range'_1.mp hi
  obtain ⟨jLo, jHi⟩ := List.mem_range'_1.mp hj
  rw [perimeter_arc_edge_height positive (by omega : i < L),
    perimeter_arc_edge_height positive (by omega : j < L)]
  rcases side with before | after
  · simp only [ite_eq_left (by omega : i < 2), ite_eq_left (by omega : j < 2)]
    omega
  · simp only [ite_eq_right (by omega : ¬ i < 2), ite_eq_right (by omega : ¬ j < 2)]
    omega

-- The two simple increasing arcs of every directed perimeter of length at least four.
/-- The arcs have lengths two and L minus two. Vertex 1 is the sole interior
vertex of the first arc and cannot occur in the interior of the return arc. -/
theorem perimeter_increasing_arcs (L : Nat) (size : 4 ≤ L) :
    let positive : 0 < L := by omega
    let G := timestampedPerimeter L positive
    let a := wrapVertex L positive 0
    let b := wrapVertex L positive 2
    let left := perimeterArc L positive 0 2
    let right := perimeterArc L positive 2 (L - 2)
    left.length = 2 ∧ right.length = L - 2 ∧
    (∀ v, v ∈ (left.map Prod.snd).dropLast → v ∉ (right.map Prod.snd).dropLast) ∧
    FinMediatedPath G a b left ∧ FinMediatedPath G b a right := by
  dsimp only
  have positive : 0 < L := by omega
  have wrapEnd : wrapVertex L positive (2 + (L - 2)) = wrapVertex L positive 0 := by
    have sum : 2 + (L - 2) = L := by omega
    apply Fin.ext
    simp [wrapVertex, sum]
  refine ⟨by simp [perimeterArc], by simp [perimeterArc], ?_, ?_, ?_⟩
  · intro v inside inRight
    have eq : v = wrapVertex L positive 1 := by
      simpa [perimeterArc, List.range'_succ] using inside
    have inTargets := List.dropLast_subset _ inRight
    simp only [perimeterArc, List.map_map, List.mem_map, Function.comp_apply] at inTargets
    obtain ⟨i, hi, target⟩ := inTargets
    obtain ⟨lower, upper⟩ := List.mem_range'_1.mp hi
    have vals : (i + 1) % L = 1 % L := congrArg Fin.val (target.trans eq)
    rw [Nat.mod_eq_of_lt (by omega : 1 < L)] at vals
    by_cases beforeWrap : i + 1 < L
    · rw [Nat.mod_eq_of_lt beforeWrap] at vals
      omega
    · have atWrap : i + 1 = L := by omega
      rw [atWrap, Nat.mod_self] at vals
      omega
  · exact ⟨by simp [perimeterArc], perimeter_arc_directed positive 0 2,
      perimeter_arc_mono positive (by omega) (Or.inl (by decide)),
      perimeter_arc_simple positive (by omega) (Or.inr (by omega))⟩
  · refine ⟨by simp [perimeterArc]; omega, ?_,
      perimeter_arc_mono positive (by omega) (Or.inr (by decide)),
      perimeter_arc_simple positive (by omega) (Or.inl (by decide))⟩
    rw [← wrapEnd]
    exact perimeter_arc_directed positive 2 (L - 2)

-- Failure of asymmetry for an arbitrary perimeter.
/-- The two increasing arcs witness both directions of mediated influence and a diagonal in its closure. -/
theorem perimeter_mutual_mediation (L : Nat) (size : 4 ≤ L) :
    let positive : 0 < L := by omega
    let G := timestampedPerimeter L positive
    let a := wrapVertex L positive 0
    let b := wrapVertex L positive 2
    a.val = 0 ∧ b.val = 2 ∧ FinMediated G a b ∧ FinMediated G b a ∧ Reachable (FinMediated G) a a := by
  obtain ⟨_, _, _, left, right⟩ := perimeter_increasing_arcs L size
  exact ⟨by simp [wrapVertex], Nat.mod_eq_of_lt (by omega),
    ⟨_, left⟩, ⟨_, right⟩, .prepend ⟨_, left⟩ (.single ⟨_, right⟩)⟩

end QBD.Ch02

#print axioms QBD.Ch02.perimeter_increasing_arcs
#print axioms QBD.Ch02.perimeter_mutual_mediation
```

**Verification Summary:**

The machine-checked proofs construct strictly increasing perimeter arcs yielding mutual mediated influence between distinct vertices, proving that local link asymmetry fails to enforce asymmetry of mediated influence. Global enforcement mechanisms remain outside this counterexample module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the counterexample of **Failure of Asymmetry** <Ref id="2.6.5" label="§2.6.5" />.

### 2.6.5.3 Diagram: Bowtie Paradox {#2.6.5.3}

:::note[**Visualization of the Five-Vertex Butterfly Counter-Model via Local Constraints Violating Strict Partial Order**]
:::

```text
┌───────────────────────────────────────────────────────────────────────┐
│        THE BOWTIE PARADOX (5-Vertex Butterfly Counter-Model, §2.7.6)  │
│      Satisfies Axioms 1 & 2 (Local) -> Violates Axiom 3 (Global R+)   │
└───────────────────────────────────────────────────────────────────────┘

      B <---(5)-----\     /-----(2)---> D
      |              \   /              |
   (6)|               \ /               |(3)
      |                Z                |
      |               ^ ^               |
      |              /   \              |
      v             /     \             v
      A ----(1)----/       \----(4)---- C

   TWO AXIOM-1 TRIANGLES SHARING HUB Z (Axiom 2 Edge Heights 1..6):
   - Left  triangle: Z -(5)-> B -(6)-> A -(1)-> Z   (L = 3)
   - Right triangle: Z -(2)-> D -(3)-> C -(4)-> Z   (L = 3)

   ANALYSIS UNDER EFFECTIVE INFLUENCE (§2.6.2, §2.7.1):
   1. Chain A -(1)-> Z -(2)-> D:                  1 < 2          => A R D
   2. Chain D -(3)-> C -(4)-> Z -(5)-> B -(6)-> A: 3 < 4 < 5 < 6 => D R A

   STRICT PARTIAL ORDER CONTRADICTION:
   A R D and D R A yield (A, A) in R+ (violating Irreflexivity),
   while A R+ D and D R+ A jointly violate Asymmetry (with A != D).
   Therefore: R+ under Axioms 1 & 2 alone is NOT a Strict Partial Order.
```

### 2.6.5.4 Commentary: Asymmetry Constraints {#2.6.5.4}

:::tip[**Arc Endpoints and Mediated Closure**]
:::

The perimeter splits at two chosen vertices into arcs that share their endpoints and have disjoint interiors. Each witness is a simple path on its own. The heights along the second arc can begin again at a low value, because its comparison test is independent of the first arc's terminal height.

The two opposite mediated arrows produce a diagonal after taking transitive closure. The joined spatial traversal repeats its starting vertex, so it cannot be a simple witness for a diagonal of the original relation. Keeping these two operations separate explains how local checks of individual increasing paths can coexist with a failure of acyclicity in their full relational closure. The construction assigns heights to the perimeter separately on the two arcs with no shared edges.

---

### 2.6.6 Lemma: Causal Acyclicity vs. Spatial Triangulation {#2.6.6}

:::info[**Independence of Spatial Area Closures from Causal Timeline Ordering**]
:::

Let $G_{\mathrm{space}} = (V, E)$ denote the instantaneous Spatial State Graph, and let $G_{\mathrm{event}} = (E, \prec)$ denote the Causal History Poset. Then the existence of directed 3-cycles representing discrete spatial area elements in $G_{\mathrm{space}}$ does not induce or construct directed causal cycles in $G_{\mathrm{event}}$, which remains a strict directed acyclic graph.

### 2.6.6.1 Proof: Causal Acyclicity vs. Spatial Triangulation {#2.6.6.1}

:::tip[**Topological Distinctions between Spatial Boundaries via Chronological Ordering**]
:::

**I. Two Distinct Incidence Relations**

Let $G_{space}=(V,E)$ be the spatial graph, and let $\mathcal E$ be the set of edge-creation events. The event graph has event vertices and causal dependency edges:

$$
G_{event}=(\mathcal E,D),\qquad D\subseteq\prec,
$$

where $\prec$ is the stipulated strict history order (**Causal Acyclicity vs. Spatial Triangulation** <Ref id="2.6.6" label="§2.6.6" />). Spatial adjacency is a relation on $V$; causal precedence is a relation on $\mathcal E$. They are not identified by sharing an incidence symbol (**Causal Graph Substrate** <Ref id="1.4.1" label="§1.4.1" />).

**II. No Cycle in a Strict Event Order**

Suppose the event graph contained a positive-length directed cycle

$$
\varepsilon_0\ D\ \varepsilon_1\ D\ \cdots\ D\ \varepsilon_{m-1}\ D\ \varepsilon_0.
$$

Since $D\subseteq\prec$, transitivity of $\prec$ gives, inductively,

$$
\varepsilon_0\prec\varepsilon_j\quad(1\le j<m),\qquad
\varepsilon_0\prec\varepsilon_{m-1}\prec\varepsilon_0
\ \Longrightarrow\ \varepsilon_0\prec\varepsilon_0.
$$

This contradicts irreflexivity. For $m=1$, the first edge already gives that contradiction. Therefore $G_{event}$ has no directed cycles.

**III. A Spatial Triangle Does Not Supply the Missing Dependency**

The spatial witness is a triangle with distinct supports

$$
e_1=(u,v),\qquad e_2=(v,w),\qquad e_3=(w,u)
$$

(**Geometric Quantum** <Ref id="2.3.3" label="§2.3.3" />). Denote their creation events by $\varepsilon_1,\varepsilon_2,\varepsilon_3$. A consistent event order can have

$$
\varepsilon_1\prec\varepsilon_2\prec\varepsilon_3,
\qquad H(\varepsilon_1)=1,\ H(\varepsilon_2)=2,\ H(\varepsilon_3)=3.
$$

The spatial equality of the final endpoint of $e_3$ and the first endpoint of $e_1$ is an equality in $V$. It does not assert the event dependency $\varepsilon_3\prec\varepsilon_1$. In the concrete order the missing dependency would require $H(\varepsilon_3)<H(\varepsilon_1)$, or $3<1$. In the abstract order,

$$
\varepsilon_1\prec\varepsilon_2\prec\varepsilon_3
\Longrightarrow \varepsilon_1\prec\varepsilon_3,\qquad
(\varepsilon_1\prec\varepsilon_3)\land(\varepsilon_3\prec\varepsilon_1)
\Longrightarrow\varepsilon_1\prec\varepsilon_1 .
$$

Both are contradictions. Thus

$$
\boxed{C_3\subseteq G_{space}\ \text{is compatible with}\
\operatorname{Cycles}(G_{event})=\varnothing}
$$

under the stated separate strict event-order structure.

Q.E.D.

### 2.6.6.2 Type-Theoretic Validation via Lean 4 Core {#2.6.6.2}

:::note[**Lean 4 Encoding of Causal Acyclicity vs. Spatial Triangulation via Event Dependency Separation**]
:::

Type-theoretic certification of the compatibility between acyclic causal dependencies and spatial triangles established in **Causal Acyclicity vs. Spatial Triangulation** <Ref id="2.6.6" label="§2.6.6" /> proceeds via the following verification strategy:

1.  **Model:** Creation-occurrence dependency graphs with strictly increasing causal heights alongside an explicit active spatial three-cycle witness represent the two-tier separation between chronological history and spatial geometry.
2.  **Certified Claims:** The module certifies acyclicity of the event dependency order and exhibits a finite spatial triangle witness that satisfies all three axioms simultaneously in **Causal Acyclicity vs. Spatial Triangulation** <Ref id="2.6.6.1" label="§2.6.6.1" />.
3.  **Scope Boundary:** The witness demonstrates coexistence of spatial triangles with acyclic effective causality on a finite graph. Macroscopic triangulated manifolds remain outside this finite witness.

```lean
import QBD.Ch02.L2_6_2_EffectiveInfluence

namespace QBD.Ch02

variable {V : Type}

/-- Every nonempty dependency chain remains inside the transitive strict order. -/
theorem event_dependency_acyclic (prec D : V → V → Prop)
    (transitive : ∀ {a b c}, prec a b → prec b c → prec a c)
    (irreflexive : ∀ a, ¬ prec a a) (included : ∀ {a b}, D a b → prec a b) :
    ∀ a, ¬ Reachable D a a := by
  have order {a b} (chain : Reachable D a b) : prec a b := by
    induction chain with
    | single step => exact included step
    | tail _ step ih => exact transitive ih (included step)
  exact fun a chain => irreflexive a (order chain)

-- The three spatial edges and their associated creation occurrences.
def triangleSupport (occurrence : Fin 3) : Edge (Fin 3) :=
  (occurrence, ⟨(occurrence.val + 1) % 3, by omega⟩)

-- The creation height belongs to the occurrence, indexed separately from the spatial walk.
def triangleEventHeight (occurrence : Fin 3) : Nat := occurrence.val + 1

-- Event precedence is strict order by creation height.
def triangleEventOrder (first second : Fin 3) : Prop :=
  triangleEventHeight first < triangleEventHeight second

-- The event dependencies use the first two successive creation pairs.
def triangleEventDependency (first second : Fin 3) : Prop :=
  (first = 0 ∧ second = 1) ∨ (first = 1 ∧ second = 2)

-- The spatial snapshot for the creation-event example.
def spatialTriangle : FinTimestampedGraph 3 := graphFrom [((0, 1), 1), ((1, 2), 2), ((2, 0), 3)]

/-- The spatial triangle coexists with an acyclic order on its creation occurrences. -/
theorem spatial_triangle_event_acyclic :
    FinSimpleCycle spatialTriangle [0, 1, 2] ∧
    (∀ e, spatialTriangle.height (triangleSupport e) = triangleEventHeight e) ∧
    triangleEventOrder 0 1 ∧ triangleEventOrder 1 2 ∧ ¬ triangleEventOrder 2 0 ∧
    (∀ a, ¬ Reachable triangleEventDependency a a) := by
  refine ⟨by decide, by decide, ?_, ?_, ?_, ?_⟩
  · change 1 < 2
    decide
  · change 2 < 3
    decide
  · change ¬ 3 < 1
    decide
  · apply event_dependency_acyclic triangleEventOrder triangleEventDependency
    · exact fun h h' => Nat.lt_trans h h'
    · exact fun a => Nat.lt_irrefl (triangleEventHeight a)
    · rintro a b (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
      · change 1 < 2
        decide
      · change 2 < 3
        decide

end QBD.Ch02

#print axioms QBD.Ch02.event_dependency_acyclic
#print axioms QBD.Ch02.spatial_triangle_event_acyclic
```

**Verification Summary:**

The machine-checked proofs establish that strictly increasing event dependencies remain acyclic while an explicit spatial three-cycle satisfies directed-link rules, geometric constructibility, and acyclic effective causality simultaneously. Continuum manifold assembly remains outside this finite witness module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the coexistence claims of **Causal Acyclicity vs. Spatial Triangulation** <Ref id="2.6.6" label="§2.6.6" />.

### 2.6.6.3 Commentary: Causal and Spatial Interactions {#2.6.6.3}

:::info[**Prevention of Closed Timelike Loops in Curvature Fields**]
:::

The structural decoupling between spatial triangulation and causal history resolves a fundamental tension in discrete quantum gravity. In Quantum Braid Dynamics, space is constructed from oriented **3-cycles** that tile the graph into simplicial 2-complexes, endowing the substrate with metric area and discrete curvature. However, because edge creation events are assigned discrete, monotonically advancing timestamps $H(e) \in \mathbb{N}_0$, spatial closed loops remain purely relational boundaries that do not circulate causal influence through historical time.

At the cosmological origin ($t=0$), the pre-geometric Bethe tree represents an instantaneous spatial leaf where all constituent edges share the ground-state timestamp $H=0$ (**Topological Tunneling** <Ref id="3.4.2" label="§3.4.2" />). This timestamp degeneracy ensures that tree 2-paths are not strictly monotone under historical accumulation ($0 \not< 0$). Consequently, the Acyclic Pre-Check `pre_check_aec` finds no strictly increasing reverse witness for a supplied return edge. The first triangle closes through the same-parity tunneling return. The next-tick probability of a surviving descendant is evaluated in that seeded snapshot (**Ignition Probability** <Ref id="3.4.5" label="§3.4.5" />).

If spatial loops were permitted to circulate influence across monotonically increasing historical timestamps, the causal substrate would degenerate into closed timelike curves, destroying the well-founded partial order of history. Enforcing strict chronological monotonicity on causal paths ensures that the emergent spacetime satisfies discrete global hyperbolicity. While local constructibility rules (Axioms 1 and 2) govern the formation of spatial simplices, the global transitivity of **Acyclic Effective Causality** <Ref id="2.7.1" label="§2.7.1" /> protects the timeline against large-scale acausal reconvergence, securing a consistent Lorentzian background for matter and gauge interactions.

The separation result consumes a distinct strict event-order structure as specified in the statement. It does not derive that structure merely from assigning birth numbers to the edges of a spatial graph. A concrete constructor must identify its event objects and dependency edges, and establish that updates preserve their order. Once that structure is supplied, a spatial triangle is not a closed causal history simply because its spatial endpoints close.

---

### 2.6.7 Lemma: Least Constructive Countermodel {#2.6.7}

:::info[**Existence of a Minimum Four-Vertex Constructive Countermodel via Two Return Chords**]
:::

Let $\mathcal C$ denote the class of finite timestamped graphs satisfying Axiom 1 and the constructive geometric predicate. The least vertex count in $\mathcal C$ with $(u,u)\in R^+$ for some vertex $u$ is four.

### 2.6.7.1 Proof: Least Constructive Countermodel {#2.6.7.1}

:::tip[**Minimality via Triangle Acyclicity and Two Return-Chord Insertions**]
:::

**I. Reduction to a Directed Triangle**

Let $G$ denote a graph satisfying **Axiom 1 Directed Causal Link** <Ref id="2.1.1" label="§2.1.1" /> on at most three vertices. If $uR^+u$, then a finite nonempty chain has the form

$$
u=u_0Ru_1R\cdots Ru_m=u,\qquad m\ge1.
$$

For each $1\le j\le m$, let $P_j=(x_{j,0},\ldots,x_{j,k_j})$ denote a witness of $u_{j-1}Ru_j$ (**Effective Influence** <Ref id="2.6.2" label="§2.6.2" />). Its endpoints satisfy

$$
k_j\ge2,\qquad x_{j,0}=u_{j-1},\qquad x_{j,k_j}=u_j,
\qquad x_{j,k_j}=x_{j+1,0}\quad (j<m).
$$

Let $s_j$ denote $\sum_{\ell=1}^j k_\ell$, with $s_0=0$. Define $W=(w_0,\ldots,w_{s_m})$ as the concatenation with $w_{s_{j-1}+a}=x_{j,a}$ for $0\le a\le k_j$. The endpoint equality makes the two assignments at $s_j$ agree. For $0\le a<k_j$,

$$
(w_{s_{j-1}+a},w_{s_{j-1}+a+1})=(x_{j,a},x_{j,a+1})\in E,\qquad
w_0=x_{1,0}=u=w_{s_m},\qquad s_m\ge2m>0.
$$

Let $(i,j)$ denote equal-vertex indices in $W$ with $0\le i<j\le s_m$ minimizing $d=j-i$. Any equal pair $w_a=w_b$ with $i\le a<b<j$ would give a smaller positive difference $b-a\le j-1-i<d$. Thus $w_i,\ldots,w_{j-1}$ are distinct, so $d\le |V|\le3$. For the two shorter possibilities,

$$
\begin{aligned}
d=1&\ \Longrightarrow\ (w_i,w_{i+1})=(w_i,w_i)\in E,\\
d=2&\ \Longrightarrow\ w_{i+1}\ne w_i,\quad
       (w_i,w_{i+1})\in E,\quad (w_{i+1},w_{i+2})=(w_{i+1},w_i)\in E .
\end{aligned}
$$

The first contradicts irreflexivity and the second contradicts the reciprocal-edge exclusion. Hence $d=3$. Let $(x,y,z)$ denote $(w_i,w_{i+1},w_{i+2})$. Since these are all three vertices of $G$,

$$
\{(x,y),(y,z),(z,x)\}\subseteq E,\qquad
E\setminus\{(x,y),(y,z),(z,x)\}
 \subseteq\{(x,x),(y,y),(z,z),(y,x),(z,y),(x,z)\}.
$$

All six pairs in the second set are forbidden by Axiom 1. Thus $E=\{(x,y),(y,z),(z,x)\}$.

**II. Mediated Closure on a Triangle**

Let $x\to y\to z\to x$ denote the triangle, with respective heights $a,b,c$. A simple witness in this graph has at most two edges, and membership in $R$ requires at least two. Each start vertex has one outgoing edge and its successor also has one, so the complete list of candidates is

$$
\begin{array}{c|c|c}
\text{witness} & \text{ordered pair in }R & \text{height test}\\ \hline
x\to y\to z & (x,z) & a<b\\
y\to z\to x & (y,x) & b<c\\
z\to x\to y & (z,y) & c<a
\end{array}
$$

The three tests together imply $a<b<c<a$, hence $a<a$. At least one test fails. In each row below, $S$ denotes the relation formed by the other two candidate pairs. The only composition within $S$ joins its two arrows at their common vertex:

$$
\begin{array}{c|c|c}
\text{failed test} & S & S^2\\ \hline
a<b & \{(y,x),(z,y)\} & \{(z,x)\}\\
b<c & \{(x,z),(z,y)\} & \{(x,y)\}\\
c<a & \{(x,z),(y,x)\} & \{(y,z)\}
\end{array}
$$

The terminal vertex of the sole pair in $S^2$ has no outgoing pair in $S$ in each row. Thus $S^n=\varnothing$ for $n\ge3$. The inclusion $R\subseteq S$ yields $R^+\subseteq S\cup S^2$, whose displayed pairs have distinct endpoints. This contradicts $uR^+u$.

**III. Construction of a Four-Vertex Accretion**

Let $G_0$ denote the graph on $V=\{A,B,C,D\}$ with edges $C\xrightarrow{1}A$, $A\xrightarrow{2}B$, and $B\xrightarrow{4}D$. Let $E_i$ and $O_i(v)$ denote the edge set and outgoing neighbors of $v$ after $i$ insertions. The base satisfies

$$
E_0=\{(C,A),(A,B),(B,D)\},\qquad
E_0^{-1}=\{(A,C),(B,A),(D,B)\},\qquad E_0\cap E_0^{-1}=\varnothing.
$$

Define $r$ as the rank function with $(r(C),r(A),r(B),r(D))=(0,1,2,3)$. Every base edge increases $r$ by one. A directed cycle $v_0,\ldots,v_\ell=v_0$ in $G_0$ would yield

$$
0=r(v_\ell)-r(v_0)=\sum_{j=0}^{\ell-1}\bigl(r(v_{j+1})-r(v_j)\bigr)=\ell>0.
$$

Let $I_0(v)$ denote the incoming neighbors of $v$ in $G_0$. Pairing each incoming tail with each outgoing head lists the two-paths:

$$
\begin{array}{c|c|c|c}
v & I_0(v) & O_0(v) & I_0(v)\times O_0(v) \\ \hline
A & \{C\} & \{B\} & \{(C,B)\}\\
B & \{A\} & \{D\} & \{(A,D)\}\\
C & \varnothing & \{A\} & \varnothing\\
D & \{B\} & \varnothing & \varnothing
\end{array}
$$

The two endpoint pairs differ, and $\{(C,B),(A,D)\}\cap E_0=\varnothing$. Each of the two paths is therefore unique among paths of length at most two with its endpoints, as required of the base (**Independence of Axioms 1 and 2** <Ref id="2.5.1" label="§2.5.1" />).

For the first candidate $B\to C$, the support from $C$ to $B$ is obtained from the $A$ row of the table:

$$
\Pi_{\ell\le2}^{\,G_0}(C,B)=\varnothing\cup\{(C,A,B)\}=\{(C,A,B)\},
\qquad
\{(B,C),(C,B)\}\cap E_0=\varnothing.
$$

The first equality establishes candidate-relative PUC and the second excludes an existing edge or its reverse (**Principle of Unique Causality (PUC)** <Ref id="2.3.4" label="§2.3.4" />). The $B$ row and the timestamp recurrence yield

$$
E_1=E_0\cup\{(B,C)\},\qquad
H_1(B,C)=1+\max\bigl(\{H_0(A,B)\}\cup\{0\}\bigr)=1+\max\{2,0\}=3
$$

(**Creation Timestamp** <Ref id="1.4.4" label="§1.4.4" />).

For the second candidate $D\to A$, the outgoing sets yield the two-path family

$$
\{(A,v,w):v\in O_1(A),\ w\in O_1(v)\}
=\{(A,B,C),(A,B,D)\}.
$$

Here $O_1(A)=\{B\}$ and $O_1(B)=\{C,D\}$. The subfamily ending at $D$ consists of $(A,B,D)$ alone, and $D\notin O_1(A)$ excludes the direct bypass. Hence

$$
\Pi_{\ell\le2}^{\,G_1}(A,D)=\varnothing\cup\{(A,B,D)\}=\{(A,B,D)\},
\qquad
\{(D,A),(A,D)\}\cap E_1=\varnothing.
$$

These conditions establish PUC and preserve Axiom 1. Since the only incoming edge of $D$ is $B\to D$ and its height is unchanged, the recurrence yields

$$
E_2=E_1\cup\{(D,A)\},\qquad
H_2(D,A)=1+\max\bigl(\{H_1(B,D)\}\cup\{0\}\bigr)=1+\max\{4,0\}=5.
$$

The restriction of either $E_1$ or $E_2$ to $V\setminus\{A\}$ is $\{(B,C),(B,D)\}$. Both heads have no outgoing edge in this restriction, so every directed cycle contains $A$. For a simple cycle $(v_0,\ldots,v_\ell=v_0)$ with $v_j=A$, the sequence $(v_j,\ldots,v_{\ell-1},v_0,\ldots,v_j)$ is a rotation starting and ending at $A$. Since $O_i(A)=\{B\}$ and $O_i(B)=\{C,D\}$ for $i=1,2$, the two possible two-edge prefixes are $(A,B,C)$ and $(A,B,D)$. Their continuations use

$$
\begin{array}{c|cc}
& O_i(C) & O_i(D) \\ \hline
i=1 & \{A\} & \varnothing\\
i=2 & \{A\} & \{A\}
\end{array}
$$

The table allows only a return to $A$ or termination after the two-edge prefix. Continuation past a return would repeat $A$, contrary to simplicity. Therefore the cycle families, with each cycle written from $A$, are

$$
\begin{aligned}
\{(A,B,v,A):v\in O_1(B),\ A\in O_1(v)\}
  &=\{(A,B,C,A)\},\\
\{(A,B,v,A):v\in O_2(B),\ A\in O_2(v)\}
  &=\{(A,B,C,A),(A,B,D,A)\}.
\end{aligned}
$$

Both insertions satisfy the cycle condition of the constructive predicate.

**IV. Attainment of a Diagonal**

The final adjacency and height lists yield the following distinct-vertex witnesses with increasing heights:

$$
\begin{array}{c|c|c}
\text{witness in }G_2 & \text{height comparison} & \text{relation}\\ \hline
A\to B\to C & 2<3 & AR C\\
C\to A\to B & 1<2 & CR B\\
B\to D\to A & 4<5 & BR A
\end{array}
$$

These three relations compose in the nonempty closure:

$$
\begin{aligned}
(A,C),(C,B)\in R &\ \Longrightarrow\ (A,B)\in R^2,\\
(A,B)\in R^2,\ (B,A)\in R &\ \Longrightarrow\ (A,A)\in R^3\subseteq R^+.
\end{aligned}
$$

The four-vertex construction and the exclusion for at most three vertices establish the minimum.

Q.E.D.

### 2.6.7.2 Type-Theoretic Validation via Lean 4 Core {#2.6.7.2}

:::note[**Lean 4 Encoding of Least Constructive Countermodel via Exhaustive Small-Vertex Lower Bounds**]
:::

Type-theoretic certification of the minimal vertex count for constructive violation established in **Least Constructive Countermodel** <Ref id="2.6.7" label="§2.6.7" /> proceeds via the following verification strategy:

1.  **Model:** Exhaustive finite timestamped graphs on three and four vertices, single-step geometric accretion, and a four-vertex constructive countermodel represent the minimality threshold.
2.  **Certified Claims:** The module certifies that all three-vertex Axiom-1 graphs and four-vertex static graphs are acyclic under mediated influence, while an explicit four-vertex constructive countermodel attains the exact minimum in **Least Constructive Countermodel** <Ref id="2.6.7.1" label="§2.6.7.1" />.
3.  **Scope Boundary:** Minimality is established with respect to vertex count for constructive accretion under the local axioms. Static countermodels without constructive accretion are treated in the next module.

```lean
import QBD.Ch02.L2_6_2_EffectiveInfluence

namespace QBD.Ch02

variable {n : Nat} {V : Type}

-- The three directed edges of one triangle.
def TriangleEdge (a b c : V) (e : Edge V) : Prop :=
  e = (a, b) ∨ e = (b, c) ∨ e = (c, a)

-- A directed triangle has all three cyclic edges active.
def Triangle (G : FinTimestampedGraph n) (a b c : Fin n) : Prop :=
  G.edges (a, b) ∧ G.edges (b, c) ∧ G.edges (c, a)

-- Mediation restricted to a specified set of edges keeps the original heights.
def MediatedOn (G : FinTimestampedGraph n) (allowed : Edge (Fin n) → Prop) (a b : Fin n) : Prop :=
  ∃ p, FinMediatedPath G a b p ∧ ∀ e ∈ p, allowed e

-- A simple suffix beginning at a visited vertex.
/-- Dropping a prefix to a visited vertex leaves a simple path to the original endpoint. -/
private theorem simple_suffix {E : Edge V → Prop} {a b v : V} {p : List (Edge V)}
    (directed : DirectedEdgePath E a b p) (simple : IsSimple a p)
    (visited : v ∈ a :: p.map Prod.snd) :
    ∃ suffix, DirectedEdgePath E v b suffix ∧ IsSimple v suffix := by
  induction p generalizing a with
  | nil =>
    have eq : v = a := by simpa using visited
    exact ⟨[], eq.trans directed, by simp [IsSimple]⟩
  | cons e rest ih =>
    rcases List.mem_cons.mp visited with rfl | later
    · exact ⟨e :: rest, directed, simple⟩
    · exact ih directed.2.2 (List.nodup_cons.mp simple).2 later

-- Loop erasure for the spatial return walk.
/-- Erase the tail first, then either retain the initial edge or erase through
the next visit to the initial vertex. Endpoints stay fixed. -/
private theorem simple_walk {E : Edge V → Prop} {a b : V} {p : List (Edge V)}
    (directed : DirectedEdgePath E a b p) :
    ∃ simple, DirectedEdgePath E a b simple ∧ IsSimple a simple := by
  classical
  induction p generalizing a with
  | nil => exact ⟨[], directed, by simp [IsSimple]⟩
  | cons e rest ih =>
    obtain ⟨tail, connects, noRepeat⟩ := ih directed.2.2
    by_cases repeated : a ∈ e.2 :: tail.map Prod.snd
    · exact simple_suffix connects noRepeat repeated
    · exact ⟨e :: tail, ⟨directed.1, directed.2.1, connects⟩,
        List.nodup_cons.mpr ⟨repeated, noRepeat⟩⟩

-- A closed spatial walk supplies a simple cycle through each of its edges.
/-- Rotate the closed walk around a chosen edge, erase loops in its return walk,
and then prepend that edge to the simple return path. -/
private theorem cycle_through_edge {G : FinTimestampedGraph n} (ax : SatisfiesAxiom1 G)
    {a : Fin n} {p : List (Edge (Fin n))} (walk : DirectedEdgePath G.edges a a p)
    {e : Edge (Fin n)} (member : e ∈ p) :
    ∃ c, FinSimpleCycle G c ∧ 2 ≤ c.length ∧ e ∈ cycleEdges c := by
  obtain ⟨pre, tail, rfl⟩ := List.append_of_mem member
  obtain ⟨mid, before, present, source, after⟩ := directed_split walk
  have returnWalk : DirectedEdgePath G.edges e.2 e.1 (tail ++ pre) :=
    DirectedEdgePath.append after (source.symm ▸ before)
  obtain ⟨path, returns, simple⟩ := simple_walk returnWalk
  have nonempty : path ≠ [] := by
    intro empty
    subst path
    exact (ax _ _ present).1 returns.symm
  obtain ⟨endEdge, endpoint⟩ : ∃ endEdge, path.getLast? = some endEdge :=
    ⟨path.getLast nonempty, List.getLast?_eq_some_getLast nonempty⟩
  obtain ⟨rest, rfl⟩ := List.getLast?_eq_some_iff.mp endpoint
  obtain ⟨_, _, ending⟩ := directed_split returns
  have lastTarget : endEdge.2 = e.1 := ending.2.2
  let c := e.1 :: e.2 :: rest.map Prod.snd
  have cSimple : c.Nodup := by
    have rotated : ((e.2 :: rest.map Prod.snd) ++ [e.1]).Nodup := by
      simpa [IsSimple, lastTarget] using simple
    obtain ⟨front, _, disjoint⟩ := List.nodup_append.mp rotated
    exact List.nodup_cons.mpr ⟨fun he => disjoint e.1 he e.1 (by simp) rfl, front⟩
  have rebuild := DirectedEdgePath.edgesFrom_rebuild returns
  have edgeList : cycleEdges c = e :: (rest ++ [endEdge]) := by
    simp only [List.map_append, List.map_cons, List.map_nil, lastTarget] at rebuild
    change (e.1, e.2) :: edgesFrom e.2 (rest.map Prod.snd ++ [e.1]) = _
    rw [rebuild]
  have edgesPresent {start finish : Fin n} {q : List (Edge (Fin n))}
      (directed : DirectedEdgePath G.edges start finish q) : ∀ f ∈ q, G.edges f := by
    induction q generalizing start with
    | nil => simp
    | cons f rest ih => exact List.forall_mem_cons.mpr ⟨directed.1, ih directed.2.2⟩
  refine ⟨c, ⟨by simp [c], cSimple, ?_⟩, by simp [c], ?_⟩
  · rw [edgeList]
    exact List.forall_mem_cons.mpr ⟨present, edgesPresent returns⟩
  · rw [edgeList]
    simp

-- Axiom 1 excludes a two-vertex spatial cycle.
/-- Any simple cycle with at least two vertices therefore has at least three vertices. -/
private theorem cycle_length_ge_three {G : FinTimestampedGraph n} (ax : SatisfiesAxiom1 G)
    {c : List (Fin n)} (simple : FinSimpleCycle G c) (length : 2 ≤ c.length) :
    3 ≤ c.length := by
  rcases c with _ | ⟨a, _ | ⟨b, _ | ⟨d, rest⟩⟩⟩
  · simp at length
  · simp at length
  · have ab : G.edges (a, b) := simple.2.2 _ (by simp [cycleEdges, edgesFrom])
    have ba : G.edges (b, a) := simple.2.2 _ (by simp [cycleEdges, edgesFrom])
    exact False.elim ((ax _ _ ab).2 ba)
  · simp

-- A simple three-cycle presents a directed triangle.
/-- Every edge of a three-vertex simple cycle is one of its three cyclic edges. -/
private theorem triangle_of_cycle {G : FinTimestampedGraph n} {c : List (Fin n)}
    (simple : FinSimpleCycle G c) (length : c.length = 3) :
    ∃ a b d, Triangle G a b d ∧ ∀ e ∈ cycleEdges c, TriangleEdge a b d e := by
  rcases c with _ | ⟨a, _ | ⟨b, _ | ⟨d, _ | ⟨z, rest⟩⟩⟩⟩
  · simp at length
  · simp at length
  · simp at length
  · refine ⟨a, b, d, ⟨simple.2.2 _ (by simp [cycleEdges, edgesFrom]),
      simple.2.2 _ (by simp [cycleEdges, edgesFrom]),
      simple.2.2 _ (by simp [cycleEdges, edgesFrom])⟩, ?_⟩
    simp [TriangleEdge, cycleEdges, edgesFrom]
  · simp at length

-- Expanding a mediated chain retains all the individual witnesses.
/-- A nonempty closure chain expands to a nonempty spatial walk. Any restriction
containing all walk edges retains the same chain of mediated witnesses. -/
private theorem expand_chain {G : FinTimestampedGraph n} {a b : Fin n}
    (chain : Reachable (FinMediated G) a b) :
    ∃ p, p ≠ [] ∧ DirectedEdgePath G.edges a b p ∧
      ∀ allowed, (∀ e ∈ p, allowed e) → Reachable (MediatedOn G allowed) a b := by
  induction chain with
  | single step =>
    obtain ⟨p, witness⟩ := step
    have length := witness.1
    exact ⟨p, List.length_pos_iff.mp (by omega), witness.2.1,
      fun allowed includeAll => .single ⟨p, witness, includeAll⟩⟩
  | tail _ last ih =>
    obtain ⟨p, nonempty, directed, remaining⟩ := ih
    obtain ⟨q, witness⟩ := last
    exact ⟨p ++ q, by simp [nonempty], directed.append witness.2.1,
      fun allowed includeAll => .tail
        (remaining allowed (fun e he => includeAll e (List.mem_append_left q he)))
        ⟨q, witness, fun e he => includeAll e (List.mem_append_right p he)⟩⟩

-- Triangle vertices are distinct under Axiom 1.
/-- Distinctness follows from the presence of all three cyclic directed edges. -/
private theorem triangle_distinct {G : FinTimestampedGraph n} {a b c : Fin n}
    (ax : SatisfiesAxiom1 G) (triangle : Triangle G a b c) : ThreeDistinct a b c :=
  ⟨(ax _ _ triangle.1).1, (ax _ _ triangle.2.2).1.symm, (ax _ _ triangle.2.1).1⟩

-- The orientation on any pair of triangle vertices is forced.
/-- Axiom 1 rules out the reverse of every triangle edge as well as each loop. -/
private theorem edge_inside_triangle {G : FinTimestampedGraph n} {a b c x y : Fin n}
    (ax : SatisfiesAxiom1 G) (triangle : Triangle G a b c)
    (hx : x ∈ [a, b, c]) (hy : y ∈ [a, b, c]) (edge : G.edges (x, y)) :
    TriangleEdge a b c (x, y) := by
  have noBA := (ax _ _ triangle.1).2
  have noCB := (ax _ _ triangle.2.1).2
  have noAC := (ax _ _ triangle.2.2).2
  have ne := (ax _ _ edge).1
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hx hy
  rcases hx with rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl <;>
    simp_all [TriangleEdge]

-- Re-index a triangle from any chosen cyclic edge.
/-- A cyclic rotation preserves all three edge memberships and fixes the chosen edge as first. -/
private theorem rotate_triangle {G : FinTimestampedGraph n} {a b c x y : Fin n}
    (triangle : Triangle G a b c) (chosen : TriangleEdge a b c (x, y)) :
    ∃ z, Triangle G x y z ∧ ∀ e, TriangleEdge a b c e ↔ TriangleEdge x y z e := by
  rcases chosen with eq | eq | eq <;> obtain ⟨rfl, rfl⟩ := Prod.mk.inj eq
  · exact ⟨c, triangle, fun _ => Iff.rfl⟩
  · exact ⟨a, ⟨triangle.2.1, triangle.2.2, triangle.1⟩, fun e => by
      simp only [TriangleEdge]; exact or_comm.trans or_assoc⟩
  · exact ⟨b, ⟨triangle.2.2, triangle.1, triangle.2.1⟩, fun e => by
      simp only [TriangleEdge]; exact or_assoc.symm.trans or_comm⟩

-- Two triangles with a common oriented edge have identical third vertices under PUC.
/-- The return two-path across the shared edge must have the same middle vertex. -/
private theorem shared_triangle_identical {G : FinTimestampedGraph n}
    {a b c x y z : Fin n} (ax : SatisfiesAxiom1 G) (puc : AllSimple2PathsCompliant G)
    (first : Triangle G a b c) (second : Triangle G x y z)
    {edge : Edge (Fin n)} (inFirst : TriangleEdge a b c edge) (inSecond : TriangleEdge x y z edge) :
    ∀ e, TriangleEdge x y z e → TriangleEdge a b c e := by
  obtain ⟨u, v⟩ := edge
  obtain ⟨m, rotatedFirst, eqFirst⟩ := rotate_triangle first inFirst
  obtain ⟨k, rotatedSecond, eqSecond⟩ := rotate_triangle second inSecond
  obtain ⟨uv, um, vm⟩ := triangle_distinct ax rotatedFirst
  have compliant := puc v m u ⟨vm, uv.symm, um.symm⟩ rotatedFirst.2.1 rotatedFirst.2.2
  have same := compliant.2.2.2 k ⟨rotatedSecond.2.1, rotatedSecond.2.2⟩
  subst k
  exact fun e he => (eqFirst e).mpr ((eqSecond e).mp he)

-- On at most four vertices, two triangle vertex sets share an unordered pair.
/-- There is room for at most one vertex outside a fixed triangle, so another
triangle shares two vertices. Axiom 1 then fixes the same orientation in both. -/
private theorem triangles_share_edge {G : FinTimestampedGraph n} (size : n ≤ 4)
    (ax : SatisfiesAxiom1 G) {a b c x y z : Fin n} (first : Triangle G a b c)
    (second : Triangle G x y z) :
    ∃ e, TriangleEdge a b c e ∧ TriangleEdge x y z e := by
  obtain ⟨ab, ac, bc⟩ := triangle_distinct ax first
  obtain ⟨xy, xz, yz⟩ := triangle_distinct ax second
  have oneOutside (s t : Fin n) (hs : s ∉ [a, b, c]) (ht : t ∉ [a, b, c])
      (ne : s ≠ t) : False := by
    have distinct : ([s, t, a, b, c] : List (Fin n)).Nodup := by
      simp [hs, ht, ne, ab, ac, bc]
    have bound := nodup_fin_length distinct
    simp at bound
    omega
  by_cases hx : x ∈ [a, b, c]
  · by_cases hy : y ∈ [a, b, c]
    · exact ⟨(x, y), edge_inside_triangle ax first hx hy second.1, Or.inl rfl⟩
    · have hz : z ∈ [a, b, c] := Decidable.byContradiction (fun hz => oneOutside y z hy hz yz)
      exact ⟨(z, x), edge_inside_triangle ax first hz hx second.2.2, Or.inr (Or.inr rfl)⟩
  · have hy : y ∈ [a, b, c] := Decidable.byContradiction (fun hy => oneOutside x y hx hy xy)
    have hz : z ∈ [a, b, c] := Decidable.byContradiction (fun hz => oneOutside x z hx hz xz)
    exact ⟨(y, z), edge_inside_triangle ax first hy hz second.2.1, Or.inr (Or.inl rfl)⟩

-- Complete classification of mediated arrows restricted to a triangle.
/-- A simple mediated path inside a triangle has exactly two edges, so each
candidate arrow is determined by its start and the corresponding height comparison. -/
private theorem triangle_mediated_cases {G : FinTimestampedGraph n} {a b c x y : Fin n}
    (distinct : ThreeDistinct a b c) (arrow : MediatedOn G (TriangleEdge a b c) x y) :
    (x = a ∧ y = c ∧ G.height (a, b) < G.height (b, c)) ∨
    (x = b ∧ y = a ∧ G.height (b, c) < G.height (c, a)) ∨
    (x = c ∧ y = b ∧ G.height (c, a) < G.height (a, b)) := by
  obtain ⟨p, ⟨length, directed, mono, simple⟩, restricted⟩ := arrow
  have supported (e : Edge (Fin n)) (member : e ∈ p) :
      e.1 ∈ [a, b, c] ∧ e.2 ∈ [a, b, c] := by
    rcases restricted e member with rfl | rfl | rfl <;> simp
  rcases p with _ | ⟨e, _ | ⟨f, rest⟩⟩
  · simp at length
  · simp at length
  have contained : (x :: (e :: f :: rest).map Prod.snd) ⊆ [a, b, c] := by
    intro v member
    rcases List.mem_cons.mp member with rfl | target
    · exact directed.2.1 ▸ (supported e (by simp)).1
    · obtain ⟨edge, he, rfl⟩ := List.mem_map.mp target
      exact (supported edge he).2
  have bound := simple.length_le_of_subset contained
  have empty : rest = [] := List.length_eq_zero_iff.mp (by
    change (x :: (e :: f :: rest).map Prod.snd).length ≤ [a, b, c].length at bound
    simp only [List.length_cons, List.length_map, List.length_nil] at bound
    omega)
  subst rest
  obtain ⟨_, source, _, join, finish⟩ := directed
  change f.2 = y at finish
  have compare := (List.pairwise_cons.mp mono).1 f (by simp)
  have first := restricted e (by simp)
  have second := restricted f (by simp)
  obtain ⟨ab, ac, bc⟩ := distinct
  rcases first with rfl | rfl | rfl <;> rcases second with rfl | rfl | rfl <;> simp_all

-- Two consecutive arrows on distinct vertices have acyclic closure.
/-- Assign ranks zero, one, and two along the two allowed directed steps. -/
private theorem two_arrows_acyclic {R : Fin n → Fin n → Prop} {s m t : Fin n}
    (distinct : ThreeDistinct s m t)
    (included : ∀ {a b}, R a b → (a = s ∧ b = m) ∨ (a = m ∧ b = t)) :
    ∀ x, ¬ Reachable R x x := by
  let rank (v : Fin n) : Nat := if v = s then 0 else if v = m then 1 else 2
  have up {a b} (edge : R a b) : rank a < rank b := by
    obtain ⟨sm, st, mt⟩ := distinct
    rcases included edge with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · simp [rank, sm.symm]
    · simp [rank, sm.symm, st.symm, mt.symm]
  exact fun x loop => Nat.lt_irrefl _ (StrictCausalMonotonicity.onReachable (h := rank) (fun _ _ step => up step) loop)

-- A triangle's mediated closure is acyclic for all heights.
/-- The three possible comparisons cannot all hold around a triangle. The two
remaining arrows form at most a directed chain, which has acyclic closure. -/
theorem triangle_mediated_acyclic (G : FinTimestampedGraph n) (a b c : Fin n)
    (distinct : ThreeDistinct a b c) : ∀ x, ¬ Reachable (MediatedOn G (TriangleEdge a b c)) x x := by
  obtain ⟨ab, ac, bc⟩ := distinct
  by_cases first : G.height (a, b) < G.height (b, c)
  · by_cases second : G.height (b, c) < G.height (c, a)
    · apply two_arrows_acyclic (s := b) (m := a) (t := c) ⟨ab.symm, bc, ac⟩
      intro x y arrow
      rcases triangle_mediated_cases ⟨ab, ac, bc⟩ arrow with p | q | r
      · exact Or.inr ⟨p.1, p.2.1⟩
      · exact Or.inl ⟨q.1, q.2.1⟩
      · exact False.elim (Nat.lt_irrefl _ (Nat.lt_trans first (Nat.lt_trans second r.2.2)))
    · apply two_arrows_acyclic (s := a) (m := c) (t := b) ⟨ac, ab, bc.symm⟩
      intro x y arrow
      rcases triangle_mediated_cases ⟨ab, ac, bc⟩ arrow with p | q | r
      · exact Or.inl ⟨p.1, p.2.1⟩
      · exact False.elim (second q.2.2)
      · exact Or.inr ⟨r.1, r.2.1⟩
  · apply two_arrows_acyclic (s := c) (m := b) (t := a) ⟨bc.symm, ac.symm, ab.symm⟩
    intro x y arrow
    rcases triangle_mediated_cases ⟨ab, ac, bc⟩ arrow with p | q | r
    · exact False.elim (first p.2.2)
    · exact Or.inr ⟨q.1, q.2.1⟩
    · exact Or.inl ⟨r.1, r.2.1⟩

-- Localization of a closed mediated chain to the unique directed triangle.
/-- Every edge of the expanded walk is on a simple cycle. If each such cycle is
a triangle and all triangles have the same edges, the whole chain lives there. -/
private theorem acyclic_of_unique_triangle {G : FinTimestampedGraph n} (ax : SatisfiesAxiom1 G)
    (onlyTriangles : ∀ c, FinSimpleCycle G c → 2 ≤ c.length → c.length = 3)
    (unique : ∀ {a b c x y z}, Triangle G a b c → Triangle G x y z →
      ∀ e, TriangleEdge x y z e → TriangleEdge a b c e) :
    ∀ u, ¬ Reachable (FinMediated G) u u := by
  intro u loop
  obtain ⟨p, nonempty, directed, keep⟩ := expand_chain loop
  have onTriangle (e : Edge (Fin n)) (member : e ∈ p) :
      ∃ a b c, Triangle G a b c ∧ TriangleEdge a b c e := by
    obtain ⟨cycle, simple, length, through⟩ := cycle_through_edge ax directed member
    obtain ⟨a, b, c, triangle, edges⟩ := triangle_of_cycle simple (onlyTriangles _ simple length)
    exact ⟨a, b, c, triangle, edges e through⟩
  obtain ⟨e, member⟩ := List.exists_mem_of_ne_nil _ nonempty
  obtain ⟨a, b, c, triangle, _⟩ := onTriangle e member
  apply triangle_mediated_acyclic G a b c (triangle_distinct ax triangle) u
  apply keep
  intro f hf
  obtain ⟨x, y, z, another, inside⟩ := onTriangle f hf
  exact unique triangle another f inside

-- Lower bound for the constructive countermodel.
/-- On at most three vertices every possible spatial cycle is a triangle.
Its vertices exhaust the graph, and Axiom 1 fixes the orientation of all its edges. -/
theorem three_vertex_axiom1_acyclic {G : FinTimestampedGraph n} (size : n ≤ 3)
    (ax : SatisfiesAxiom1 G) : SatisfiesAxiom3 G := by
  apply acyclic_of_unique_triangle ax
  · intro c active length
    have lower := cycle_length_ge_three ax active length
    have upper := nodup_fin_length active.2.1
    omega
  · intro a b c x y z triangle other edge inside
    obtain ⟨ab, ac, bc⟩ := triangle_distinct ax triangle
    have covers (v : Fin n) : v ∈ [a, b, c] := by
      by_cases present : v ∈ [a, b, c]
      · exact present
      · have tooMany : ([v, a, b, c] : List (Fin n)).Nodup := by simp [present, ab, ac, bc]
        have bound := nodup_fin_length tooMany
        simp at bound
        omega
    rcases inside with rfl | rfl | rfl
    · exact edge_inside_triangle ax triangle (covers x) (covers y) other.1
    · exact edge_inside_triangle ax triangle (covers y) (covers z) other.2.1
    · exact edge_inside_triangle ax triangle (covers z) (covers x) other.2.2

-- Lower bound for the static countermodel.
/-- On at most four vertices static PUC forces any two directed triangles
sharing an edge to coincide, leaving every closed mediated walk inside one triangle. -/
theorem four_vertex_static_acyclic {G : FinTimestampedGraph n} (size : n ≤ 4)
    (ax : SatisfiesAxiom1 G) (static : SatisfiesStaticAxiom2 G) : SatisfiesAxiom3 G := by
  apply acyclic_of_unique_triangle ax static.1
  intro a b c x y z first second
  obtain ⟨e, inFirst, inSecond⟩ := triangles_share_edge size ax first second
  exact shared_triangle_identical ax static.2 first second inFirst inSecond

-- The four-vertex base uses labels A, B, C, D in that order.
def constructiveBase : FinTimestampedGraph 4 := graphFrom [((2, 0), 1), ((0, 1), 2), ((1, 3), 4)]

-- Add B to C at the constructor height three.
def constructiveFirst : FinTimestampedGraph 4 := insertFiniteChord constructiveBase (1, 2) 3

-- Add D to A at the constructor height five.
def constructiveCountermodel : FinTimestampedGraph 4 := insertFiniteChord constructiveFirst (3, 0) 5

-- Allow reduction through the finite lists in the cycle certificates.
set_option maxRecDepth 4096

-- Exact two-step constructive history on four vertices.
/-- Both specified support paths pass PUC in their own snapshot, and the two
constructor heights are three and five. No step adds a long simple cycle. -/
theorem constructive_four_accretion : SatisfiesConstructiveAxiom2 constructiveCountermodel := by
  have base : SatisfiesConstructiveAxiom2 constructiveBase := by
    refine .base (certify_cycles (by decide)) ?_
    unfold AllSimple2PathsCompliant
    decide
  have afterFirst : SatisfiesConstructiveAxiom2 constructiveFirst := by
    change SatisfiesConstructiveAxiom2 (insertFiniteChord constructiveBase (1, 2)
      (creationHeight constructiveBase 1))
    exact .accrete base 2 0 1 (by decide) (by decide) (by decide) (certify_cycles (by decide))
  change SatisfiesConstructiveAxiom2 (insertFiniteChord constructiveFirst (3, 0)
    (creationHeight constructiveFirst 3))
  exact .accrete afterFirst 0 1 3 (by decide) (by decide) (by decide) (certify_cycles (by decide))

-- Four-vertex constructive attainment.
/-- Three increasing two-edge witnesses give A to C, C to B, and B to A. -/
theorem constructive_four_countermodel :
    SatisfiesAxiom1 constructiveCountermodel ∧ SatisfiesConstructiveAxiom2 constructiveCountermodel ∧
    FinMediated constructiveCountermodel 0 2 ∧ FinMediated constructiveCountermodel 2 1 ∧
    FinMediated constructiveCountermodel 1 0 ∧ Reachable (FinMediated constructiveCountermodel) 0 0 := by
  have ac : FinMediated constructiveCountermodel 0 2 := ⟨[(0, 1), (1, 2)], by decide⟩
  have cb : FinMediated constructiveCountermodel 2 1 := ⟨[(2, 0), (0, 1)], by decide⟩
  have ba : FinMediated constructiveCountermodel 1 0 := ⟨[(1, 3), (3, 0)], by decide⟩
  refine ⟨?_, constructive_four_accretion, ac, cb, ba, .prepend ac (.prepend cb (.single ba))⟩
  unfold SatisfiesAxiom1 DirectedCausalLink TimestampedGraph.toDiGraph
  decide

/-- Axiom 1 alone rules out smaller examples, and the four-vertex accretion attains the bound. -/
theorem least_constructive_countermodel :
    (∀ {n} (G : FinTimestampedGraph n), n < 4 → SatisfiesAxiom1 G → SatisfiesAxiom3 G) ∧
    (∃ G : FinTimestampedGraph 4, SatisfiesAxiom1 G ∧ SatisfiesConstructiveAxiom2 G ∧
      ¬ SatisfiesAxiom3 G) := by
  refine ⟨fun G size ax => three_vertex_axiom1_acyclic (G := G) (by omega) ax, ?_⟩
  obtain ⟨ax, constructed, _, _, _, diagonal⟩ := constructive_four_countermodel
  exact ⟨constructiveCountermodel, ax, constructed, fun acyclic => acyclic 0 diagonal⟩

end QBD.Ch02

#print axioms QBD.Ch02.triangle_mediated_acyclic
#print axioms QBD.Ch02.three_vertex_axiom1_acyclic
#print axioms QBD.Ch02.four_vertex_static_acyclic
#print axioms QBD.Ch02.constructive_four_countermodel
#print axioms QBD.Ch02.least_constructive_countermodel
```

**Verification Summary:**

The machine-checked proofs establish that no three-vertex Axiom-1 graph or four-vertex static graph violates acyclic effective causality, and exhibit a four-vertex constructive accretion sequence attaining the exact minimal countermodel size. Larger multi-step trajectories remain outside this minimality certificate. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the minimality claims of **Least Constructive Countermodel** <Ref id="2.6.7" label="§2.6.7" />.

### 2.6.7.3 Commentary: Candidate and Snapshot Uniqueness {#2.6.7.3}

:::info[**Difference between Proposal Support and Final-Graph Path Multiplicity**]
:::

In the four-vertex example the support of the second proposal starts at $A$, whose only successor is $B$. The resulting snapshot contains the separate paths $B\to C\to A$ and $B\to D\to A$. They share endpoints and have different intermediates, so the static diagnostic fails at $(B,A)$. The proposal checked the path from $A$ to $D$ in the input snapshot. The static diagnostic checks every pair of endpoints in the output snapshot.

The example starts from a timestamped base, as permitted in the constructive predicate. Its argument recomputes the heights of the two new edges from the corresponding input snapshots. Those computations fix the heights needed for the three mediated pairs in the final graph. The base heights are specified data for an independence witness. Establishing the same witness from a particular initialized evolution requires proving that such a base is reachable under its update rules.

---

### 2.6.8 Lemma: Least Static Countermodel {#2.6.8}

:::info[**Existence of a Minimum Five-Vertex Static Countermodel via the Butterfly**]
:::

Let $\mathcal S$ denote the class of finite timestamped graphs satisfying Axiom 1 and the static geometric diagnostic. The least vertex count in $\mathcal S$ with $(u,u)\in R^+$ for some vertex $u$ is five.

### 2.6.8.1 Proof: Least Static Countermodel {#2.6.8.1}

:::tip[**Minimality via Shared-Edge Triangles and the Five-Vertex Butterfly**]
:::

**I. Exclusion of Two Triangles on Four Vertices**

Let $G$ denote a graph on at most four vertices satisfying Axiom 1 and the static geometric diagnostic (**Independence of Axioms 1 and 2** <Ref id="2.5.1" label="§2.5.1" />). Let $S,T$ denote the vertex sets of two directed triangles. Then

$$
|S\cap T|=|S|+|T|-|S\cup T|\ge3+3-4=2.
$$

If $|S\cap T|=3$, then $S=T$. Let $E_S$ and $E_T$ denote the triangle edge sets. For any unordered pair $\{p,q\}$ in $S$, both intersections of the triangle edge sets with $\{(p,q),(q,p)\}$ are singletons. If the singletons differed, their union would include both orientations in $E$, contrary to Axiom 1. Thus

$$
E_S\cap\{(p,q),(q,p)\}=E_T\cap\{(p,q),(q,p)\}
\qquad(\{p,q\}\subseteq S,\ p\ne q).
$$

The union over the three unordered pairs yields $E_S=E_T$.

For distinct triangles, $|S\cap T|=2$. Let $\{u,v\}$ denote the intersection, with the shared edge oriented $u\to v$, and let $x$ and $y$ denote the third vertices in $S$ and $T$, respectively. Closure of each triangle determines its other two edges:

$$
\begin{array}{c|c|c}
\text{vertex set} & \text{edge set} & \text{two-path from }v\text{ to }u \\ \hline
\{u,v,x\} & \{(u,v),(v,x),(x,u)\} & (v,x,u)\\
\{u,v,y\} & \{(u,v),(v,y),(y,u)\} & (v,y,u)
\end{array}
$$

Since $x\ne y$, the set of simple paths of length at most two from $v$ to $u$ includes both distinct triples and has cardinality at least two. This contradicts uniqueness under the static diagnostic. Thus $G$ contains at most one directed triangle.

**II. Localization of a Closed Mediated Chain**

Suppose $uR^+u$. Then $u=u_0Ru_1R\cdots Ru_m=u$ for some $m\ge1$, and each link admits a simple witness (**Effective Influence** <Ref id="2.6.2" label="§2.6.2" />). Let $W=(w_0,\ldots,w_q)$ denote the closed walk given by substituting those witnesses at the shared endpoints (**Least Constructive Countermodel** <Ref id="2.6.7" label="§2.6.7" />). For $0\le i<q$, let $x$ and $y$ denote $w_i$ and $w_{i+1}$, respectively. The return walk from $y$ to $x$ along the other edges of $W$ is

$$
(w_{i+1},\ldots,w_{q-1},w_0,\ldots,w_i),
$$

where the first segment is empty if $i+1=q$, because $w_q=w_0$. Let $P=(p_0,\ldots,p_k)$ denote a shortest walk from $p_0=y$ to $p_k=x$ using edges of $W$. If $p_a=p_b$ for $0\le a<b\le k$, deleting that segment yields

$$
P'=
\begin{cases}
(p_0,\ldots,p_a,p_{b+1},\ldots,p_k), & b<k,\\
(p_0,\ldots,p_a), & b=k .
\end{cases}
$$

In the first case $(p_a,p_{b+1})=(p_b,p_{b+1})$ is an edge of $W$. In the second case $p_a=p_k=x$, so the terminal vertex is preserved. Both walks have $k-(b-a)<k$ edges, contrary to the choice of $P$. Thus the vertices of $P$ are distinct. Since $x\ne y$, prefixing $x$ to $P$ yields the simple cycle $(x,p_0,\ldots,p_k=x)$ containing $x\to y$.

The static diagnostic requires each of these cycles to have length three. Since $W$ has an edge, there is at least one such triangle, and Part I establishes that there is at most one. Let $T$ denote this triangle, let $E_T$ denote its edges, and let $R_T$ denote mediated influence computed using only these edges and their original heights. For the vertices $u_0,\ldots,u_m$ of the original $R$-chain, each witness uses only edges of $W$, and $E(W)\subseteq E_T$. Consequently,

$$
(u_{j-1},u_j)\in R_T\quad(1\le j\le m),\qquad u_0=u_m=u
\quad\Longrightarrow\quad (u,u)\in R_T^+.
$$

The closure on the triangle is irreflexive for any assignment of its active heights (**Least Constructive Countermodel** <Ref id="2.6.7" label="§2.6.7" />). Thus $\{(v,v):v\in V(T)\}\cap R_T^+=\varnothing$, contrary to $(u,u)\in R_T^+$.

**III. Verification of the Five-Vertex Static Diagnostic**

Let $G$ denote the graph on $\{A,B,C,D,Z\}$ given by

$$
A\xrightarrow{1}Z,\quad Z\xrightarrow{2}D,\quad D\xrightarrow{3}C,\quad
C\xrightarrow{4}Z,\quad Z\xrightarrow{5}B,\quad B\xrightarrow{6}A.
$$

The edge set and its reverse satisfy

$$
\begin{aligned}
E&=\{(A,Z),(Z,D),(D,C),(C,Z),(Z,B),(B,A)\},\\
E^{-1}&=\{(Z,A),(D,Z),(C,D),(Z,C),(B,Z),(A,B)\},\\
E\cap E^{-1}&=\varnothing .
\end{aligned}
$$

Each pair in $E$ has distinct coordinates, establishing Axiom 1 together with the disjointness. The restriction to $V\setminus\{Z\}$ is $\{(B,A),(D,C)\}$, whose heads have no outgoing edges in that restriction. Thus every simple cycle contains $Z$. Following each first edge out of $Z$ yields the following successive choices:

$$
\begin{array}{c|c|c|c}
\text{first edge} & \text{next edge} & \text{first return edge} & \text{cycle}\\ \hline
Z\to B & B\to A & A\to Z & (Z,B,A,Z)\\
Z\to D & D\to C & C\to Z & (Z,D,C,Z)
\end{array}
$$

The only outgoing edges from $Z$ are the two first edges in the table, and each subsequent choice is unique until the return. Continuing past that return would repeat $Z$. Hence the listed triangles are the only simple cycles up to rotation.

Every two-path through a middle vertex $w$ comes from pairing an incoming edge of $w$ with an outgoing edge of $w$. The complete choices and their endpoint pairs are

$$
\begin{array}{c|c|c|l|l}
w & \text{incoming tails} & \text{outgoing heads}
  & \text{paths} & \text{endpoint pairs}\\ \hline
A & B & Z & B\to A\to Z & (B,Z)\\
B & Z & A & Z\to B\to A & (Z,A)\\
C & D & Z & D\to C\to Z & (D,Z)\\
D & Z & C & Z\to D\to C & (Z,C)\\
Z & A,C & B,D & A\to Z\to B,\ A\to Z\to D,\ C\to Z\to B,\ C\to Z\to D
  & (A,B),\ (A,D),\ (C,B),\ (C,D)
\end{array}
$$

Each triple in the table has distinct vertices. Let $D_2(s)$ denote the set of destinations of its two-paths starting at $s$, and let $O(s)$ denote the destinations of the direct edges from $s$. The row-by-row counts and intersections are

$$
\begin{array}{c|c|c|c|c}
s & D_2(s) & \text{two-path count from }s & O(s) & D_2(s)\cap O(s)\\ \hline
A & \{B,D\} & 2 & \{Z\}   & \varnothing\\
B & \{Z\}   & 1 & \{A\}   & \varnothing\\
C & \{B,D\} & 2 & \{Z\}   & \varnothing\\
D & \{Z\}   & 1 & \{C\}   & \varnothing\\
Z & \{A,C\} & 2 & \{B,D\} & \varnothing
\end{array}
$$

In each row $|D_2(s)|$ equals the number of two-paths in that row. Thus each destination occurs once among the two-paths from $s$. The empty intersections exclude a direct edge with the same endpoints. Together with the two triangle cycles, this establishes the static diagnostic.

**IV. Attainment of a Diagonal**

The graph contains the two simple directed witnesses

$$
A\xrightarrow{1}Z\xrightarrow{2}D,\qquad
D\xrightarrow{3}C\xrightarrow{4}Z\xrightarrow{5}B\xrightarrow{6}A.
$$

The first satisfies $1<2$, and the second satisfies $3<4<5<6$. The two paths yield $AR D$ and $DR A$, so

$$
(A,D),(D,A)\in R\ \Longrightarrow\ (A,A)\in R^2\subseteq R^+.
$$

The five-vertex example and the exclusion for graphs on at most four vertices establish the minimum.

Q.E.D.

### 2.6.8.2 Type-Theoretic Validation via Lean 4 Core {#2.6.8.2}

:::note[**Lean 4 Encoding of Least Static Countermodel via Butterfly Accretion**]
:::

Type-theoretic certification of the five-vertex static countermodel established in **Least Static Countermodel** <Ref id="2.6.8" label="§2.6.8" /> proceeds via the following verification strategy:

1.  **Model:** A five-vertex butterfly timestamped graph, its stepwise geometric accretion sequence, and the exhaustive four-vertex acyclicity lower bound represent the least static countermodel.
2.  **Certified Claims:** The module certifies that the five-vertex butterfly arises by valid local accretion, satisfies the local axioms while violating **Axiom 3 Acyclic Effective Causality** <Ref id="2.7.1" label="§2.7.1" />, and attains the exact five-vertex minimum for static countermodels in **Least Static Countermodel** <Ref id="2.6.8.1" label="§2.6.8.1" />.
3.  **Scope Boundary:** Minimality applies to static timestamped graphs satisfying the local axioms while admitting a mediated causal loop. Non-constructive arbitrary labelings on larger graphs are not restricted.

```lean
import QBD.Ch02.L2_6_7_LeastConstructiveCountermodel

namespace QBD.Ch02

-- The butterfly uses vertex order A, Z, D, C, B.
def butterflyBase : FinTimestampedGraph 5 :=
  graphFrom [((0, 1), 1), ((1, 2), 2), ((2, 3), 3), ((1, 4), 5)]

-- Add C to Z at the constructor height four.
def butterflyFirst : FinTimestampedGraph 5 := insertFiniteChord butterflyBase (3, 1) 4

-- Add B to A at the constructor height six to complete the butterfly.
def butterfly : FinTimestampedGraph 5 := insertFiniteChord butterflyFirst (4, 0) 6

-- Allow reduction through the finite lists in the cycle certificates.
set_option maxRecDepth 4096

/-- Two constructor steps produce the butterfly at the source-maximum heights. -/
theorem butterfly_accretion : SatisfiesConstructiveAxiom2 butterfly := by
  have base : SatisfiesConstructiveAxiom2 butterflyBase := by
    refine .base (certify_cycles (by decide)) ?_
    unfold AllSimple2PathsCompliant
    decide
  have afterFirst : SatisfiesConstructiveAxiom2 butterflyFirst := by
    change SatisfiesConstructiveAxiom2 (insertFiniteChord butterflyBase (3, 1)
      (creationHeight butterflyBase 3))
    exact .accrete base 1 2 3 (by decide) (by decide) (by decide) (certify_cycles (by decide))
  change SatisfiesConstructiveAxiom2 (insertFiniteChord butterflyFirst (4, 0)
    (creationHeight butterflyFirst 4))
  exact .accrete afterFirst 0 1 4 (by decide) (by decide) (by decide) (certify_cycles (by decide))

-- Five-vertex static attainment and independence of Axiom 3.
/-- Both geometric predicates and Axiom 1 hold. The paths from A to D and D to A
are individually simple and strictly increasing, giving a closure diagonal at A. -/
theorem butterfly_countermodel :
    SatisfiesAxiom1 butterfly ∧ SatisfiesStaticAxiom2 butterfly ∧
    SatisfiesConstructiveAxiom2 butterfly ∧ FinMediated butterfly 0 2 ∧ FinMediated butterfly 2 0 ∧
    Reachable (FinMediated butterfly) 0 0 ∧ ¬ SatisfiesAxiom3 butterfly := by
  have ad : FinMediated butterfly 0 2 := ⟨[(0, 1), (1, 2)], by decide⟩
  have da : FinMediated butterfly 2 0 := ⟨[(2, 3), (3, 1), (1, 4), (4, 0)], by decide⟩
  have diagonal : Reachable (FinMediated butterfly) 0 0 := .prepend ad (.single da)
  refine ⟨?_, ⟨certify_cycles (by decide), ?_⟩, butterfly_accretion, ad, da,
    diagonal, fun acyclic => acyclic 0 diagonal⟩
  · unfold SatisfiesAxiom1 DirectedCausalLink TimestampedGraph.toDiGraph
    decide
  · unfold AllSimple2PathsCompliant
    decide

/-- Smaller graphs satisfying both local static predicates are acyclic, while the butterfly is cyclic. -/
theorem least_static_countermodel :
    (∀ {n} (G : FinTimestampedGraph n), n < 5 → SatisfiesAxiom1 G →
      SatisfiesStaticAxiom2 G → SatisfiesAxiom3 G) ∧
    (∃ G : FinTimestampedGraph 5, SatisfiesAxiom1 G ∧ SatisfiesStaticAxiom2 G ∧
      SatisfiesConstructiveAxiom2 G ∧ ¬ SatisfiesAxiom3 G) := by
  refine ⟨fun G size ax static => four_vertex_static_acyclic (G := G) (by omega) ax static, ?_⟩
  obtain ⟨ax, static, constructed, _, _, _, cyclic⟩ := butterfly_countermodel
  exact ⟨butterfly, ax, static, constructed, cyclic⟩

end QBD.Ch02

#print axioms QBD.Ch02.butterfly_accretion
#print axioms QBD.Ch02.butterfly_countermodel
#print axioms QBD.Ch02.least_static_countermodel
```

**Verification Summary:**

The machine-checked proofs establish that the five-vertex butterfly graph is reachable by local geometric accretion, satisfies the local axioms while exhibiting a mediated causal loop, and attains the exact minimum vertex count of five for a static countermodel. General multi-butterfly dynamics remain outside this finite minimality module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the minimality claims of **Least Static Countermodel** <Ref id="2.6.8" label="§2.6.8" />.

### 2.6.8.3 Commentary: Butterfly Accretion {#2.6.8.3}

:::info[**Butterfly Construction via Two Return-Chord Insertions**]
:::

The butterfly can also be built from the acyclic base $\{AZ,ZD,DC,ZB\}$ with respective heights $1,2,3,5$. Insert $CZ$ across $ZDC$ and then $BA$ across $AZB$. Each supporting path is already present in its input and remains unique among paths of length at most two with the same endpoints in the final graph. Since the construction only inserts edges, a competing route in either input would also occur in the final graph. Each candidate edge is absent in its own input.

Before each insertion, the unique incoming edge at the source has height $3$ or $5$, giving the new heights $4$ and $6$. Each intermediate snapshot is a subgraph of the final butterfly, whose simple cycles are triangles. The final graph therefore meets both geometric tests. In the four-vertex construction the triangles share an edge, creating two return routes across that edge in the final snapshot. In the butterfly the triangles share a vertex, and the enumerated two-paths retain distinct endpoint pairs.

---

### 2.6.9 Proof: Inadequacy of Local Axioms {#2.6.9}

:::tip[**Inadequacy of Local Axioms via Composition of Local Influence Witnesses**]
:::

**I. Spatial Witnesses**

Every $R$ witness is a simple increasing spatial path (**Effective Influence** <Ref id="2.6.2" label="§2.6.2" />). Weak height filtering allows additional equal-height witnesses (**Strict Timestamps** <Ref id="2.6.3" label="§2.6.3" />).

**II. Closure Failure**

A composite cycle gives a diagonal pair in $R^+$ (**Failure of Reflexivity** <Ref id="2.6.4" label="§2.6.4" />). In particular, the two increasing arcs of the directed perimeter yield $(a,b),(b,a)\in R$, and hence $(a,a)\in R^+$ (**Failure of Asymmetry** <Ref id="2.6.5" label="§2.6.5" />).

The four-vertex accretion satisfies Axiom 1 and the constructive geometric predicate with a diagonal in $R^+$ (**Least Constructive Countermodel** <Ref id="2.6.7" label="§2.6.7" />). The five-vertex butterfly satisfies Axiom 1 and the static geometric diagnostic with a diagonal in $R^+$ (**Least Static Countermodel** <Ref id="2.6.8" label="§2.6.8" />).

**III. Spatial Closure**

Spatial triangle closure can coexist with acyclic mediated closure (**Causal Acyclicity vs. Spatial Triangulation** <Ref id="2.6.6" label="§2.6.6" />). The two local constraints thus permit both acyclic and cyclic mediated closures.

Q.E.D.

### 2.6.9.1 Corollary: Global Constraint {#2.6.9.1}

:::info[**Necessity of an Explicit Global Constraint via Causal Unidirectionality**]
:::

A physical theory requires a well-defined causal ordering (a "direction of time"). The proven failure of Axioms 1 and 2 to entail such an order necessitates a third axiom. This axiom must explicitly forbid states containing causal paradoxes, acting as a global topological constraint.

Q.E.D.

### 2.6.9.2 Type-Theoretic Validation via Lean 4 Core {#2.6.9.2}

:::note[**Lean 4 Encoding of Inadequacy of Local Axioms via Modular Countermodel Assembly**]
:::

Type-theoretic certification of the inadequacy of local constraints established in **Inadequacy of Local Axioms** <Ref id="2.6.1" label="§2.6.1" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports all seven certified Chapter 2 effective-influence, strict-timestamp, reflexivity-failure, asymmetry-failure, spatial-triangulation, and minimal-countermodel modules.
2.  **Certified Claims:** The module assembles mediated path structure, strict-versus-weak separation, failure of closure irreflexivity and asymmetry, coexistence of spatial triangles with acyclic dependencies, and the exact four-vertex constructive and five-vertex static countermodel minima in **Inadequacy of Local Axioms** <Ref id="2.6.9" label="§2.6.9" />.
3.  **Scope Boundary:** The assembly certifies finite graph-theoretic countermodels and exact small-vertex lower bounds under the local axioms. Global enforcement protocols are certified in the next section.

```lean
import QBD.Ch02.L2_6_2_EffectiveInfluence
import QBD.Ch02.L2_6_3_StrictTimestamps
import QBD.Ch02.L2_6_4_FailureOfReflexivity
import QBD.Ch02.L2_6_5_FailureOfAsymmetry
import QBD.Ch02.L2_6_6_CausalAcyclicityVsSpatialTriangulation
import QBD.Ch02.L2_6_7_LeastConstructiveCountermodel
import QBD.Ch02.L2_6_8_LeastStaticCountermodel

namespace QBD.Ch02

/-- The two local axioms permit both mutual effective influence and a closure diagonal. -/
theorem inadequacy_of_local_axioms :
    (∃ G : FinTimestampedGraph 4, SatisfiesAxiom1 G ∧ SatisfiesConstructiveAxiom2 G ∧
      ¬ SatisfiesAxiom3 G) ∧
    (∃ G : FinTimestampedGraph 5, SatisfiesAxiom1 G ∧ SatisfiesStaticAxiom2 G ∧
      SatisfiesConstructiveAxiom2 G ∧ (∀ a, ¬ FinMediated G a a) ∧
      ∃ a b, a ≠ b ∧ FinMediated G a b ∧ FinMediated G b a ∧ Reachable (FinMediated G) a a) := by
  obtain ⟨links, static, built, forward, backward, loop, _⟩ := butterfly_countermodel
  exact ⟨least_constructive_countermodel.2,
    ⟨butterfly, links, static, built, mediated_irreflexive _, 0, 2, by decide, forward, backward, loop⟩⟩

end QBD.Ch02

#print axioms QBD.Ch02.inadequacy_of_local_axioms
```

**Verification Summary:**

The machine-checked proof unifies all seven per-lemma certificates into a single closed theorem confirming that local directed-link and geometric-constructibility constraints cannot prevent mediated causal loops, with exact four-vertex constructive and five-vertex static minima. Global enforcement algorithms remain outside this inadequacy assembly. The Lean 4 kernel accepts the closed proof term using only standard axioms, certifying the logical synthesis of **Inadequacy of Local Axioms** <Ref id="2.6.9" label="§2.6.9" />.

### 2.6.9.3 Diagram: Mediated Closure Loop {#2.6.9.3}

:::note[**Visualization of a Closure Diagonal via Two Increasing Spatial Witnesses**]
:::

```text
1. TIMESTAMPED EDGES      2. TWO PAIRS IN R       3. COMPOSE IN R+

  A -----1------> B         +------ R -----+             +-----+
  ^               |         |              v             |     |
  |               |         A              C             |     v
  4               2         ^              |             +---- A
  |               |         +------ R -----+
  |               v                                 A R C R A
  D <-----3------ C         A-B-C: 1 < 2            yields A R+ A.
                            C-D-A: 3 < 4

Each spatial witness increases. The return in R+ joins the two witnesses.
```

---

### 2.6.Z Implications and Synthesis {#2.6.Z}

:::note[**Inadequacy of Local Axioms**]
:::

Taken together, **Inadequacy of Local Axioms** <Ref id="2.6.1" label="§2.6.1" /> and the mediated path hierarchy demonstrate precisely why local timestamp filtering fails to produce a strict partial order under Axioms 1 and 2 alone. Even when every single link satisfies directedness and every witness in **Effective Influence** <Ref id="2.6.2" label="§2.6.2" /> passes **Strict Timestamps** <Ref id="2.6.3" label="§2.6.3" /> (tightening weak inequality $R_\le$ to strict pathwise increase $R$), monotonicity applies only inside individual simple paths rather than as a global potential on vertices. Concatenating separate locally valid paths whose edge heights reset at a shared vertex creates both reflexive pairs $(u, u) \in R^+$ (**Failure of Reflexivity** <Ref id="2.6.4" label="§2.6.4" />) and mutual reachability $(a, b), (b, a) \in R$ across long cycles or two-triangle butterflies, breaking strict partial ordering of $R^+$ while every individual edge and $2$-path neighborhood remains locally valid.

Combining that negative closure result with **Causal Acyclicity vs. Spatial Triangulation** <Ref id="2.6.6" label="§2.6.6" /> isolates a dual structural lesson separating topology from chronology across the two-graph substrate. Neither direction of reduction works: purging spatial cycles of length $L \ge 4$ never guarantees acyclic transitive mediation in $R^+$ (since two Axiom-2-compliant $3$-cycles joined at a vertex already form a cyclic witness, **Independence of Axiom 3** <Ref id="2.7.6" label="§2.7.6" />), whereas closing spatial triangles in $G_{\mathrm{space}}$ never by itself forces causal paradoxes once an independent chronological event order $(G_{\mathrm{event}}, \prec)$ is supplied. Global causal consistency can therefore neither be reduced to spatial subgraph prohibitions nor verified solely from local edge inequalities; it must govern the transitive closure $R^+$ directly.

This proven insufficiency imposes a double mandate that drives the final section of Chapter 2. First, irreflexivity of $R^+$ must be instituted explicitly as an independent third foundational postulate (via **Acyclic Effective Causality** <Ref id="2.7.1" label="§2.7.1" />), turning global cyclic closures from admissible countermodels into excluded states. Second, because direct evaluation of unbounded $R^+$-chains conflicts with finite local observation horizons whenever large perimeters evade neighborhood probes, global enforcement must distinguish the full batch closure test from the conditional miss bound for a bounded reverse-witness guard. Coordination and erasure costs depend on the chosen repair protocol.

---

## 2.7 Global Consistency & Enforcement {#2.7}

The enforcement of global acyclicity presents a computational paradox because a local agent within the graph cannot instantaneously perceive the topology of the entire universe to prevent the formation of a large loop. We require a mechanism to enforce acyclicity across the entire graph without resorting to exhaustive global scans that would require infinite computational energy at every step. It is physically impossible for a local agent to perceive the global topology instantly yet the consistency of the timeline depends upon preventing circular paths that may span the entire universe. We are faced with the challenge of imposing a global law using only local resources.

Relying on post-hoc correction proves thermodynamically untenable because it forces the system to wait for a macroscopic paradox to form before paying a steep, global energetic bill to unwind it. This wait-and-fix approach violates the finiteness of resources and leaves the universe constantly on the brink of logical collapse and energetic divergence. A reality that must constantly rewind time to fix its own errors is not a stable physical system but a failed simulation so we must find a way to prevent these errors from occurring in the first place without requiring omniscience. The cost of fixing a broken timeline exceeds the energy available in the universe.

We solve this by implementing a preemptive local enforcement mechanism that approximates global consistency through logarithmic-depth probes to filter out potential violations before they manifest. Bounding the error probability exponentially allows us to design a system that is robust by default and utilizes the thermodynamics of the rewrite rule to ensure that the present advances as a coherent wavefront. This statistical enforcement aligns the computational limits of the graph with the physical requirements of causality and ensures that the arrow of time is protected by the laws of probability rather than an impossible requirement for global knowledge.

---

### 2.7.1 Definition: Axiom 3 Acyclic Effective Causality {#2.7.1}

:::tip[**Imposition of Global Causal Consistency through the Enforcement of a Strict Partial Order**]
:::

Let $R$ be the **Effective Influence** relation of mediated simple spatial paths with strictly increasing causal heights (**Effective Influence** <Ref id="2.6.2" label="§2.6.2" />). **Acyclic Effective Causality** requires its nonempty transitive closure $R^+$ to be irreflexive:

$$
\forall v\in V,\ \neg(vR^+v).
$$

Concatenation of finite $R$-chains makes $R^+$ transitive. If $uR^+v$ and $vR^+u$, concatenation would give $uR^+u$, so $R^+$ is asymmetric as well. The strict partial order in this axiom is $R^+$; the original time-respecting simple-path relation need not be transitive. The occurrence dependency order is a separate chronological relation on creation records (**Monotonicity of History** <Ref id="1.4.5" label="§1.4.5" />).

**Lean 4 (`QBD.Ch02.Defs`):**

```lean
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
```

### 2.7.1.1 Commentary: Arrow of Causality {#2.7.1.1}

:::tip[**Derivation of Causal Unidirectionality from the Partial Order Constraint**]
:::

The mathematical requirement that effective influence forms a strict partial order is not a matter of abstract taxonomy: it is the encoding of the fundamental physical principle of **Causal Unidirectionality**. When we assert that the graph must be a partial order, we are asserting that the universe has a distinct grain, a directionality that cannot be smoothed away by coordinate transformations.

The condition of **Irreflexivity** ($\neg(v R^+ v)$) forbids "closed timelike curves" at the level of individual events. In a computational universe, this is a prohibition against a process waiting for its own output before it begins. An event cannot be its own ancestor: it cannot trigger its own execution. This prevents the logical paradoxes associated with self-creation (the Bootstrap Paradox), ensuring that every event has a lineage that traces back to a distinct origin.

The condition of **Asymmetry** ($\neg(v R^+ u)$ if $u R^+ v$) extends this prohibition to mutual influence between distinct entities. If Event $A$ influences Event $B$, then Event $B$ is forever barred from influencing Event $A$. This is the definition of "Past" and "Future." This constraint segregates the universe into a strict "Past" (events that influence $v$), "Future" (events influenced by $v$), and "Elsewhere" (events causally disconnected from $v$). Without this axiom, the distinction between cause and effect would vanish. We would inhabit a static crystal of relations where dependence runs in circles, and time would effectively cease to flow. The imposition of asymmetry forces the system out of equilibrium, rendering the "flow" of time physically well-defined.

### 2.7.1.2 Commentary: Operational Enforcement {#2.7.1.2}

:::info[**Bounded Reverse Witnesses in the Operational Guard**]
:::

The engine enumerates simple paths from the proposed chord's target to its source up to the configured cutoff. It rejects the chord when such a reverse path has at least two edges, strictly increasing heights and terminal height below the proposed height. The inputs to this check come from the frozen active snapshot, before the simultaneous batch is merged.

The Lean edge-list predicate can include repeated vertices and uses an unbounded search specification. Loop erasure relates the witness representations at a common horizon when the endpoints are distinct and the candidate passes the direct-bypass test. That bridge concerns one reverse witness in the old snapshot. Even a single retained chord can create a new mediated pair $wRv$ that composes with an old $vRw$, giving $(v,v)\in R^+$ in the updated graph. The full target-diagonal test applies under old acyclicity and target height dominance (**Batch Causal Preservation under Dominance** <Ref id="2.7.8" label="§2.7.8" />). The first-tick result uses both uniform old heights and a grading that increases along each old edge (**First-Tick Causality on Graded Graphs** <Ref id="2.7.9" label="§2.7.9" />).

---

### 2.7.2 Theorem: Causal Admission of Chord Batches {#2.7.2}

:::info[**Validity of Causal Admission via Target Diagonals**]
:::

Let $R_0$ and $R_f$ denote the mediated relations before and after a chord batch, with $R_0^+$ irreflexive and each retained chord's height at least every old outgoing height at its target, and let $T$ denote the set of retained chord targets. Then $R_f^+$ is irreflexive if and only if $(t,t)\notin R_f^+$ for every $t\in T$, with irreflexivity in particular on a first tick with old edges of uniform height $h$ raising a vertex grading by one and elementary return chords of height $h+1$. Moreover, (i) occurrence-order acyclicity and the local geometric predicates are compatible with cyclic mediated closure, (ii) for every fixed radius $r\ge1$ there exists a pair of timestamped graphs with identical rooted radius-$r$ induced balls and opposite mediated acyclicity, and (iii) for elementary return-chord candidates between distinct vertices with no direct reverse edge on a fixed $N$-vertex support of maximum undirected degree three, the simple-path and walk reverse-witness tests are equivalent at a common cutoff, with the one-tick miss probability at $L_{\mathrm{cut}}=\lfloor\log_2 N\rfloor+3$ bounded by $18N(2p)^{L_{\mathrm{cut}}}/(1-2p)$ under a conditional height-comparison success bound $0<p<1/4$ given each exposed prefix.

### 2.7.2.1 Commentary: Argument Outline {#2.7.2.1}

:::tip[**Structure of the Causal Admission Argument via Local Obstructions, Target Closure, and Bounded Search**]
:::

The proof proceeds by construction of finite countermodels, localization of closure diagonals, and comparison of reverse-witness tests.

```text
• 2.7.2 Theorem Causal Admission of Chord Batches  [by construction]
│
├── 2.7.3 Lemma: Finite-Radius Indistinguishability
│   ├── 2.7.3.1 Proof: Finite-Radius Indistinguishability
│   ├── 2.7.3.2 Validation: Lean 4 Core
│   ├── 2.7.3.3 Diagram: Horizon Problem
│   └── 2.7.3.4 Commentary: Blindness of Locality
│
├── 2.7.4 Lemma: Bounded Reverse-Witness Misses
│   ├── 2.7.4.1 Proof: Bounded Reverse-Witness Misses
│   ├── 2.7.4.2 Validation: Lean 4 Core
│   ├── 2.7.4.3 Validation: Lean 4 and Mathlib
│   └── 2.7.4.4 Commentary: Cost of Certainty
│
├── 2.7.5 Lemma: Exact Poset Invariance
│   ├── 2.7.5.1 Proof: Exact Poset Invariance
│   ├── 2.7.5.2 Validation: Lean 4 Core
│   └── 2.7.5.3 Commentary: Two-Tier Causal Hierarchy
│
├── 2.7.6 Lemma: Independence of Axiom 3
│   ├── 2.7.6.1 Proof: Independence of Axiom 3
│   ├── 2.7.6.2 Validation: Lean 4 Core
│   └── 2.7.6.3 Commentary: Tripartite Foundation
│
├── 2.7.7 Lemma: Loop Erasure of Reverse Witnesses
│   ├── 2.7.7.1 Proof: Loop Erasure of Reverse Witnesses
│   ├── 2.7.7.2 Validation: Lean 4 Core
│   └── 2.7.7.3 Commentary: Paths, Walks, and Search Horizons
│
├── 2.7.8 Lemma: Batch Causal Preservation under Dominance
│   ├── 2.7.8.1 Proof: Batch Causal Preservation under Dominance
│   ├── 2.7.8.2 Validation: Lean 4 Core
│   └── 2.7.8.3 Commentary: Final Closure and Batch Admission
│
├── 2.7.9 Lemma: First-Tick Causality on Graded Graphs
│   ├── 2.7.9.1 Proof: First-Tick Causality on Graded Graphs
│   ├── 2.7.9.2 Validation: Lean 4 Core
│   └── 2.7.9.3 Commentary: Scope of the Grading Hypothesis
│
├── 2.7.10 Proof: Causal Admission of Chord Batches
│   └── 2.7.10.1 Validation: Lean 4 Core
│
├── 2.7.11 Example: Target Diagonals in a Five-Vertex Batch
├── 2.7.12 Example: Conditional Distributed Rollback Cost
│
├── 2.7.13 Calculation: Verification of the Bounded Reverse-Path Guard
├── 2.7.14 Calculation: Target Closure Verification
└── 2.7.15 Calculation: First-Tick Grading Verification
```

---

### 2.7.3 Lemma: Finite-Radius Indistinguishability {#2.7.3}

:::info[**Cycle Diameter Growth via Finite-Radius Indistinguishability of Distant Causal Closure**]
:::

For any observation radius $r_{\mathrm{obs}}\ge1$, there are timestamped directed graphs whose rooted radius-$r_{\mathrm{obs}}$ induced balls coincide, with one graph having acyclic mediated closure and the other having a mediated cycle.

### 2.7.3.1 Proof: Finite-Radius Indistinguishability {#2.7.3.1}

:::tip[**Cycle Diameter Growth via Opening a Directed Perimeter Outside the Observed Ball**]
:::

**I. The Closed and Open Perimeters**

Let $m=2r_{\mathrm{obs}}+4$ and $V=\{0,\ldots,m-1\}$. Use the cycle $C$ with edges $e_j=(j,j+1\bmod m)$ and the open graph $P=C\setminus\{e_{r_{\mathrm{obs}}+1}\}$ (**Finite-Radius Indistinguishability** <Ref id="2.7.3" label="§2.7.3" />) (**Failure of Asymmetry** <Ref id="2.6.5" label="§2.6.5" />). Assign edge heights by

$$
H(e_j)=
\begin{cases}
j & 0\le j\le r_{\mathrm{obs}}+1,\\
j-(r_{\mathrm{obs}}+2) & r_{\mathrm{obs}}+2\le j\le 2r_{\mathrm{obs}}+3 .
\end{cases}
$$

Use the restriction of $H$ on $P$.

**II. Equality of the Rooted Balls**

In the undirected support of $C$, the two routes from $0$ to $j$ have lengths $j$ and $m-j$. Consequently,

$$
\begin{aligned}
d_C(0,j)&=\min(j,m-j),\\
B_C(0,r_{\mathrm{obs}})&=\{0,\ldots,r_{\mathrm{obs}}\}\cup\{r_{\mathrm{obs}}+4,\ldots,2r_{\mathrm{obs}}+3\}.
\end{aligned}
$$

The endpoints of the removed edge satisfy

$$
d_C(0,r_{\mathrm{obs}}+1)=\min(r_{\mathrm{obs}}+1,r_{\mathrm{obs}}+3)=r_{\mathrm{obs}}+1>r_{\mathrm{obs}},\qquad
d_C(0,r_{\mathrm{obs}}+2)=\min(r_{\mathrm{obs}}+2,r_{\mathrm{obs}}+2)=r_{\mathrm{obs}}+2>r_{\mathrm{obs}}.
$$

For $0\le j\le r_{\mathrm{obs}}$, the route $0,1,\ldots,j$ remains in $P$ and has length $j=d_C(0,j)$. For $r_{\mathrm{obs}}+4\le j\le 2r_{\mathrm{obs}}+3$, the route $0,2r_{\mathrm{obs}}+3,\ldots,j$ remains in $P$ and has length $m-j=d_C(0,j)$. Every route in $P$ also occurs in $C$. The distance comparisons are therefore

$$
\begin{aligned}
j\in B_C(0,r_{\mathrm{obs}})&\Longrightarrow d_C(0,j)\le d_P(0,j)\le d_C(0,j),\\
j\notin B_C(0,r_{\mathrm{obs}})&\Longrightarrow d_P(0,j)\ge d_C(0,j)>r_{\mathrm{obs}} .
\end{aligned}
$$

Thus $B_P(0,r_{\mathrm{obs}})=B_C(0,r_{\mathrm{obs}})$. The deleted edge has neither endpoint in this ball, so the induced edges have the same directions and heights.

**III. Opposite Closure Outcomes**

The two directed arcs in $C$ give

$$
0\xrightarrow{0}1\xrightarrow{1}\cdots\xrightarrow{r_{\mathrm{obs}}+1}r_{\mathrm{obs}}+2,\qquad
r_{\mathrm{obs}}+2\xrightarrow{0}r_{\mathrm{obs}}+3\xrightarrow{1}\cdots\xrightarrow{r_{\mathrm{obs}}+1}0 .
$$

Each arc is a simple path of length $r_{\mathrm{obs}}+2$ and its heights increase strictly. Hence $(0,r_{\mathrm{obs}}+2),(r_{\mathrm{obs}}+2,0)\in R_C$ and $(0,0)\in R_C^+$. In $P$, let $\ell$ denote the index in the order $(r_{\mathrm{obs}}+2,\ldots,2r_{\mathrm{obs}}+3,0,\ldots,r_{\mathrm{obs}}+1)$. For every edge $(u,v)$ of $P$, $\ell(v)=\ell(u)+1$. A path of length $k$ therefore has $\ell(v)-\ell(u)=k$. Every $R_P$ witness has positive length, so a composition of $a$ such witnesses satisfies

$$
\ell(v_a)-\ell(v_0)=\sum_{i=1}^a\bigl(\ell(v_i)-\ell(v_{i-1})\bigr)>0 .
$$

This proves $(v,v)\notin R_P^+$ for all $v$.

Q.E.D.

### 2.7.3.2 Type-Theoretic Validation via Lean 4 Core {#2.7.3.2}

:::note[**Lean 4 Encoding of Finite-Radius Indistinguishability via Local Ball Isomorphism**]
:::

Type-theoretic certification of the local-horizon blindness established in **Finite-Radius Indistinguishability** <Ref id="2.7.3" label="§2.7.3" /> proceeds via the following verification strategy:

1.  **Model:** Pairs of finite timestamped graphs parameterized by an arbitrary inspection radius, radius-bounded neighborhood balls, and global mediated acyclicity predicates represent finite-radius observability.
2.  **Certified Claims:** The module certifies that for every finite inspection radius there exist two graphs with identical local neighborhoods around the candidate site that disagree on **Axiom 3 Acyclic Effective Causality** <Ref id="2.7.1" label="§2.7.1" /> in **Finite-Radius Indistinguishability** <Ref id="2.7.3.1" label="§2.7.3.1" />.
3.  **Scope Boundary:** Indistinguishability applies to deterministic checks restricted to a fixed combinatorial ball radius. Global search or probabilistic depth-scaled guards are analyzed in the subsequent modules.

```lean
import QBD.Ch02.L2_6_5_FailureOfAsymmetry

namespace QBD.Ch02

universe u

/-- A rooted ball uses distance in the undirected support of the snapshot. -/
def InRootedBall {V : Type u} (G : RelTimestampedGraph V) (root : V) (r : Nat) (x : V) : Prop :=
  ∃ path, DirectedEdgePath (fun e => G.edges e ∨ G.edges e.swap) root x path ∧ path.length ≤ r

/-- Equality of rooted vertex sets and induced directed edges and active heights. -/
def SameRootedBall {V : Type u} (G H : RelTimestampedGraph V) (root : V) (r : Nat) : Prop :=
  (∀ x, InRootedBall G root r x ↔ InRootedBall H root r x) ∧
  ∀ a b, InRootedBall G root r a → InRootedBall G root r b →
    (G.edges (a, b) ↔ H.edges (a, b)) ∧ (G.edges (a, b) → G.height (a, b) = H.height (a, b))

private abbrev Ring (r : Nat) := Fin (2 * (r + 2))

private def ringVertex (r i : Nat) : Ring r := wrapVertex _ (by omega) i

private def closedRing (r : Nat) : RelTimestampedGraph (Ring r) :=
  ⟨fun e => e.2 = ringVertex r (e.1.val + 1), fun e => e.1.val % (r + 2)⟩

private def openRing (r : Nat) : RelTimestampedGraph (Ring r) :=
  ⟨fun e => (closedRing r).edges e ∧ e.1.val ≠ r + 1, (closedRing r).height⟩

private def ringDistance {r : Nat} (v : Ring r) : Nat := min v.val (2 * (r + 2) - v.val)

private def openRank {r : Nat} (v : Ring r) : Nat :=
  if v.val < r + 2 then v.val + r + 2 else v.val - (r + 2)

private theorem ring_successor {r : Nat} {a b : Ring r} (edge : (closedRing r).edges (a, b)) :
    b.val = a.val + 1 ∨ (a.val + 1 = 2 * (r + 2) ∧ b.val = 0) := by
  have bValue : b.val = (a.val + 1) % (2 * (r + 2)) := congrArg Fin.val edge
  have within := a.isLt
  by_cases last : a.val + 1 = 2 * (r + 2)
  · exact Or.inr ⟨last, by simpa [last] using bValue⟩
  · exact Or.inl (bValue.trans (Nat.mod_eq_of_lt (by omega)))

private theorem ring_distance_step {r : Nat} {a b : Ring r} (edge : (closedRing r).edges (a, b)) :
    ringDistance b ≤ ringDistance a + 1 ∧ ringDistance a ≤ ringDistance b + 1 := by
  rcases ring_successor edge with next | ⟨last, zero⟩ <;>
    simp only [ringDistance, Nat.min_def] <;> split <;> split <;> omega

private theorem ring_distance_walk {r : Nat} {a b : Ring r} {path : List (Edge (Ring r))}
    (walk : DirectedEdgePath (fun e => (closedRing r).edges e ∨ (closedRing r).edges e.swap) a b path) :
    ringDistance b ≤ ringDistance a + path.length := by
  induction path generalizing a with
  | nil =>
    have equal : a = b := walk
    simp [equal]
  | cons e rest ih =>
    have next : ringDistance e.2 ≤ ringDistance a + 1 := by
      rw [← walk.2.1]
      exact walk.1.elim (fun edge => (ring_distance_step edge).1) (fun edge => (ring_distance_step edge).2)
    have tail := ih walk.2.2
    simp only [List.length_cons]
    omega

private theorem open_walk {r : Nat} {a b : Ring r} {path : List (Edge (Ring r))}
    (walk : DirectedEdgePath (fun e => (closedRing r).edges e ∨ (closedRing r).edges e.swap) a b path)
    (budget : ringDistance a + path.length ≤ r) :
    DirectedEdgePath (fun e => (openRing r).edges e ∨ (openRing r).edges e.swap) a b path := by
  induction path generalizing a with
  | nil => exact walk
  | cons e rest ih =>
    have far (x : Ring r) (value : x.val = r + 1) : ringDistance x = r + 1 := by
      simp only [ringDistance, Nat.min_def, value]
      split <;> omega
    obtain ⟨edge, source, tail⟩ := walk
    have step : ringDistance e.2 ≤ ringDistance a + 1 := by
      rw [← source]
      exact edge.elim (fun edge => (ring_distance_step edge).1) (fun edge => (ring_distance_step edge).2)
    have smaller : ringDistance e.2 + rest.length ≤ r := by
      simp only [List.length_cons] at budget
      omega
    refine ⟨?_, source, ih tail smaller⟩
    rcases edge with forward | reverse
    · exact Or.inl ⟨forward, fun equal => by
        have distance := far e.1 equal
        rw [source] at distance
        omega⟩
    · exact Or.inr ⟨reverse, fun equal => by have distance := far e.2 equal; omega⟩

private theorem same_ring_balls (r : Nat) : SameRootedBall (closedRing r) (openRing r) (ringVertex r 0) r := by
  have rootDistance : ringDistance (ringVertex r 0) = 0 := by simp [ringDistance, ringVertex, wrapVertex]
  constructor
  · intro x
    constructor
    · rintro ⟨p, walk, length⟩
      exact ⟨p, open_walk walk (by simpa [rootDistance] using length), length⟩
    · rintro ⟨p, walk, length⟩
      have liftWalk (a b : Ring r) {edges : List (Edge (Ring r))}
          (w : DirectedEdgePath (fun e => (openRing r).edges e ∨ (openRing r).edges e.swap) a b edges) :
          DirectedEdgePath (fun e => (closedRing r).edges e ∨ (closedRing r).edges e.swap) a b edges := by
        induction edges generalizing a with
        | nil => exact w
        | cons _ _ ih => exact ⟨w.1.imp And.left And.left, w.2.1, ih _ w.2.2⟩
      exact ⟨p, liftWalk _ _ walk, length⟩
  · intro a b aBall _
    obtain ⟨p, walk, length⟩ := aBall
    have close := ring_distance_walk walk
    have inside : ringDistance a ≤ r := by omega
    have notRemoved : a.val ≠ r + 1 := by
      intro equal
      simp only [ringDistance, equal, Nat.min_def] at inside
      split at inside <;> omega
    exact ⟨⟨fun edge => ⟨edge, notRemoved⟩, And.left⟩, fun _ => rfl⟩

private theorem open_rank_step {r : Nat} {a b : Ring r} (edge : (openRing r).edges (a, b)) :
    openRank b = openRank a + 1 := by
  obtain ⟨present, cut⟩ := edge
  change a.val ≠ r + 1 at cut
  have aBound := a.isLt
  have bBound := b.isLt
  rcases ring_successor present with next | ⟨last, zero⟩ <;>
    simp only [openRank] <;> split <;> split <;> omega

private theorem open_rank_walk {r : Nat} {a b : Ring r} {path : List (Edge (Ring r))}
    (walk : DirectedEdgePath (openRing r).edges a b path) : openRank b = openRank a + path.length := by
  induction path generalizing a with
  | nil =>
    have equal : a = b := walk
    simp [equal]
  | cons e rest ih =>
    have step := open_rank_step walk.1
    rw [walk.2.1] at step
    have tail := ih walk.2.2
    simp only [List.length_cons]
    omega

private theorem open_ring_acyclic (r : Nat) : AcyclicEffectiveCausality (openRing r) := by
  have rises : StrictCausalMonotonicity (Mediated (openRing r)) openRank := by
    rintro a b ⟨p, length, directed, _, _⟩
    have distance := open_rank_walk directed
    omega
  exact rises.dag

private theorem closed_ring_arc (r start : Nat) (half : start = 0 ∨ start = r + 2) :
    Mediated (closedRing r) (ringVertex r start) (ringVertex r (start + (r + 2))) := by
  let p := perimeterArc (2 * (r + 2)) (by omega) start (r + 2)
  refine ⟨p, by simp [p, perimeterArc], ?_, ?_, ?_⟩
  · have directed := perimeter_arc_directed (L := 2 * (r + 2)) (by omega) start (r + 2)
    have transport {a b : Ring r} {path : List (Edge (Ring r))}
        (walk : DirectedEdgePath (timestampedPerimeter (2 * (r + 2)) (by omega)).edges a b path) :
        DirectedEdgePath (closedRing r).edges a b path := by
      induction path generalizing a with
      | nil => exact walk
      | cons e rest ih =>
        exact ⟨(perimeter_edge (by omega) e.1 e.2).mp walk.1, walk.2.1, ih walk.2.2⟩
    exact transport directed
  · unfold IsEdgePathMonotone
    apply List.pairwise_map.mpr
    apply (List.pairwise_lt_range' (s := start) (n := r + 2)).imp_of_mem
    intro i j hi hj order
    obtain ⟨iLo, _⟩ := List.mem_range'_1.mp hi
    obtain ⟨_, jHi⟩ := List.mem_range'_1.mp hj
    change (i % (2 * (r + 2))) % (r + 2) < (j % (2 * (r + 2))) % (r + 2)
    rw [Nat.mod_eq_of_lt (by omega : i < 2 * (r + 2)), Nat.mod_eq_of_lt (by omega : j < 2 * (r + 2))]
    rcases half with zero | midpoint
    · rwa [Nat.mod_eq_of_lt (by omega : i < r + 2), Nat.mod_eq_of_lt (by omega : j < r + 2)]
    · rw [Nat.mod_eq_sub_mod (by omega : r + 2 ≤ i), Nat.mod_eq_sub_mod (by omega : r + 2 ≤ j)]
      rw [Nat.mod_eq_of_lt (by omega : i - (r + 2) < r + 2),
        Nat.mod_eq_of_lt (by omega : j - (r + 2) < r + 2)]
      omega
  · exact perimeter_arc_simple (by omega) (by omega) (by omega)

/-- §2.7.3. Deleting a single perimeter edge outside the observed ball changes Axiom 3. -/
theorem finite_radius_indistinguishability (r : Nat) (_positive : 1 ≤ r) :
    ∃ (closed opened : RelTimestampedGraph (Fin (2 * r + 4))) (root : Fin (2 * r + 4)),
      SameRootedBall closed opened root r ∧ AcyclicEffectiveCausality opened ∧
      Reachable (Mediated closed) root root := by
  have first := closed_ring_arc r 0 (Or.inl rfl)
  rw [Nat.zero_add] at first
  have second := closed_ring_arc r (r + 2) (Or.inr rfl)
  have closes : ringVertex r (r + 2 + (r + 2)) = ringVertex r 0 := by
    apply Fin.ext
    have length : r + 2 + (r + 2) = 2 * (r + 2) := by omega
    simp [ringVertex, wrapVertex, length]
  have loop : Reachable (Mediated (closedRing r)) (ringVertex r 0) (ringVertex r 0) :=
    .tail (.single first) (closes ▸ second)
  have size : 2 * r + 4 = 2 * (r + 2) := by omega
  rw [size]
  exact ⟨closedRing r, openRing r, ringVertex r 0, same_ring_balls r, open_ring_acyclic r, loop⟩

end QBD.Ch02

#print axioms QBD.Ch02.finite_radius_indistinguishability
```

**Verification Summary:**

The machine-checked proof constructs, for every finite inspection radius, two timestamped graphs sharing identical local neighborhoods around the candidate site while differing in global mediated acyclicity, confirming that no fixed-radius local rule can decide the third axiom. Probabilistic and depth-scaled guards remain outside this deterministic impossibility module. The Lean 4 kernel accepts the closed proof term using only standard axioms, certifying the horizon limitation of **Finite-Radius Indistinguishability** <Ref id="2.7.3" label="§2.7.3" />.

### 2.7.3.3 Diagram: Horizon Problem {#2.7.3.3}

:::note[**Opposite Global Decisions via Identical Root Views**]
:::

```text
+-----------------------------------------------------------------------+
|                     THE HORIZON PROBLEM (Blindness)                   |
+-----------------------------------------------------------------------+

                      Global Cycle (Length L = 100)
             ...............................................
            .'                                               '.
          .'                                                   '.
         .                                                       .
        .                                                         .
       .                                                           .
      .                         [ r_obs ]                           .
      .                       (Local Scope)                         .
      .                          .-----.                            .
      |                         /       \                           |
      |          Edge U->V     |   (O)   |      Edge X->Y           |
      |          (Input)       | Observer|      (Output)            ?
      |                         \       /                           |
      |                          '-----'                            .
      .                                                             .
      .     The radius-r_obs view is the same in both cases.        .
      .     The far edge marked ? lies outside that view.           .
      .     The closed case has that edge. The open case omits it.  .
       .                                                           .
        .                                                         .
         '.                                                     .'
           '.                                                 .'
             '...............................................'

   CONCLUSION:
   The same finite view can belong to a path or a closed perimeter.
   The local view alone cannot decide global mediated acyclicity.
```

### 2.7.3.4 Commentary: Blindness of Locality {#2.7.3.4}

:::info[**Local Information and Ambient Distance**]
:::

A bounded observation can see the same induced neighborhood in an open directed path and in a distant closed perimeter. The indistinguishability argument depends on placing the differing edge outside the observation radius. It identifies a limitation of the information delivered by that local observation, independent of any probability assigned to the two input graphs. This use of rooted neighborhoods follows the locality perspective of distributed graph algorithms <Cite id="A.86" label="(Linial, 1992)" />.

For a repair algorithm, the distance that matters is measured in the ambient graph. A perimeter can have no chords among its own vertices and still have short routes through vertices outside it. Establishing a coordination cost from the perimeter length therefore requires a premise about the routes available to the algorithm. The conditional repair example uses the ambient distance directly. The two finite examples separate the local view from the global closure.

---

### 2.7.4 Lemma: Bounded Reverse-Witness Misses {#2.7.4}

:::info[**Local PUC Approximation via Conditional Miss Probability for a Bounded Reverse Search**]
:::

Let the fixed candidate support have $N$ vertices of maximum undirected degree three, with each new height comparison on a fixed simple path having conditional success probability at most $0<p<1/4$ given its exposed prefix. At $L_{\mathrm{cut}}=\lfloor\log_2 N\rfloor+3$, the probability of any missed reverse witness in one tick is at most $18N(2p)^{L_{\mathrm{cut}}}/(1-2p)$, and uniform conditional control across ticks gives the sum of their respective one-tick bounds.

### 2.7.4.1 Proof: Bounded Reverse-Witness Misses {#2.7.4.1}

:::tip[**Local PUC Approximation via Conditional Path Counting and Union Bounds**]
:::

**I. Path Probabilities**

The reverse-witness guard evaluates paths from a fixed candidate target (**Bounded Reverse-Witness Misses** <Ref id="2.7.4" label="§2.7.4" />) (**Acyclic Effective Causality** <Ref id="2.7.1" label="§2.7.1" />).

For a fixed length-$L$ path let $A_j$ be the event that its first $j$ comparisons succeed. Since $\Pr(A_j)\le p\Pr(A_{j-1})$ and $\Pr(A_0)=1$, $\Pr(A_{L-1})\le p^{L-1}$. Requiring its final height below the candidate height only restricts this event.

**II. Path and Site Counts**

The first edge has at most three choices. Subsequent edges have at most two after excluding the predecessor. Thus for a fixed starting vertex at most $3\cdot2^{L-1}$ length-$L$ simple paths are possible. With $q=2p$ the site bound is

$$
\begin{aligned}
\sum_{L=L_{\mathrm{cut}}+1}^{\infty}3\cdot2^{L-1}p^{L-1}
&=3\sum_{L=L_{\mathrm{cut}}+1}^{\infty}q^{L-1}\\
&=3q^{L_{\mathrm{cut}}}\lim_{m\to\infty}\frac{1-q^{m+1}}{1-q}
=\frac{3q^{L_{\mathrm{cut}}}}{1-q}.
\end{aligned}
$$

Let $S$ be the candidate set and $M_s$ the miss event at site $s$. The candidate count and union bound give

$$
|S|\le\sum_{v\in V}3\cdot2=6N,\qquad
\Pr\left(\bigcup_{s\in S}M_s\right)
\le\sum_{s\in S}\Pr(M_s)
\le 6N\frac{3q^{L_{\mathrm{cut}}}}{1-q}
=\frac{18Nq^{L_{\mathrm{cut}}}}{1-q}.
$$

**III. Dependence on Horizon**

Since $L_{\mathrm{cut}}\ge\log_2 N+2$ and $0<q<1/2$,

$$
\frac{18Nq^{L_{\mathrm{cut}}}}{1-q}
\le\frac{18q^2}{1-q}N^{1+\log_2 q}.
$$

Since $q<1/2$, $1+\log_2 q<0$. Let $M_t$ be the event of a miss at tick $t$, let $\mathcal F_{t-1}$ be the history before it, and let $B_N$ be the displayed bound. Under the uniform conditional premise,

$$
\Pr(M_t)=\mathbb E[\Pr(M_t\mid\mathcal F_{t-1})]\le B_N,\qquad
\Pr\!\left(\bigcup_{t=1}^{T}M_t\right)
\le\sum_{t=1}^{T}\Pr(M_t)\le T B_N .
$$

Q.E.D.

### 2.7.4.2 Type-Theoretic Validation via Lean 4 Core {#2.7.4.2}

:::note[**Lean 4 Encoding of Bounded Reverse-Witness Misses via Degree-Three Catalogs and Prefix Tails**]
:::

Type-theoretic certification of the finite rational reverse-witness miss bounds established in **Bounded Reverse-Witness Misses** <Ref id="2.7.4" label="§2.7.4" /> proceeds via the following verification strategy:

1.  **Model:** Degree-three support catalogs, finite simple-route enumerations, rational prefix weights, finite geometric tails, and multi-tick union bounds represent bounded-depth reverse-path screening.
2.  **Certified Claims:** The module certifies degree-three catalog size bounds, prefix probability bounds, finite geometric tail inequalities, one-tick miss bounds from abstract and cataloged counts, and the multi-tick reverse-witness miss bound at logarithmic depth plus three in **Bounded Reverse-Witness Misses** <Ref id="2.7.4.1" label="§2.7.4.1" />.
3.  **Scope Boundary:** The probabilistic interface accepts finite rational event weights and a union-bound premise. Measure-theoretic finite union bounds and real-valued asymptotic convergence at the logarithmic cutoff are certified separately in **Type-Theoretic Validation via Lean 4 and Mathlib** <Ref id="2.7.4.3" label="§2.7.4.3" />.

```lean
import QBD.Ch02.Defs
import Init.Data.Rat
import Init.Grind.Ordered.Rat

namespace QBD.Ch02

/-- The cutoff used in the bounded reverse search. -/
def reverseWitnessCutoff (N : Nat) : Nat := Nat.log2 N + 3

def reverseWitnessMissBound (N : Nat) (p : Rat) : Rat :=
  18 * (N : Rat) * (2 * p) ^ reverseWitnessCutoff N / (1 - 2 * p)

/-- A finite sum over indices from zero to `terms - 1`. -/
def rationalPrefixSum (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | terms + 1 => rationalPrefixSum f terms + f terms

variable {N : Nat}

/-- Checkable hypotheses on a degree-three undirected support. -/
structure DegreeThreeSupport (neighbors : Fin N → List (Fin N)) : Prop where
  distinct : ∀ v, (neighbors v).Nodup
  degree : ∀ v, (neighbors v).length ≤ 3
  symmetric : ∀ {u v}, v ∈ neighbors u → u ∈ neighbors v

/-- After the first edge, exclude the immediately preceding vertex. -/
def reverseExtensions (neighbors : Fin N → List (Fin N)) (previous current : Fin N) :
    Nat → List (List (Fin N))
  | 0 => [[]]
  | length + 1 => ((neighbors current).erase previous).flatMap fun next =>
      (reverseExtensions neighbors current next length).map (next :: ·)

def reverseRouteCatalog (neighbors : Fin N → List (Fin N)) (root : Fin N) :
    Nat → List (List (Fin N))
  | 0 => [[]]
  | length + 1 => (neighbors root).flatMap fun next =>
      (reverseExtensions neighbors root next length).map (next :: ·)

/-- A site starts with an ordered pair of distinct neighbors of a middle vertex. -/
def candidateSiteCatalog (neighbors : Fin N → List (Fin N)) : List (Fin N × Fin N × Fin N) :=
  (List.finRange N).flatMap fun middle => (neighbors middle).flatMap fun v =>
    ((neighbors middle).erase v).map fun u => (v, middle, u)

private theorem flatMap_length_bound {α β : Type} (xs : List α) (branch : α → List β) (width : Nat)
    (bounded : ∀ x ∈ xs, (branch x).length ≤ width) :
    (xs.flatMap branch).length ≤ xs.length * width := by
  induction xs with
  | nil => simp
  | cons x rest ih =>
    have current := bounded x (by simp)
    have remaining := ih (fun y member => bounded y (List.mem_cons_of_mem _ member))
    simp only [List.flatMap_cons, List.length_append, List.length_cons, Nat.succ_mul]
    omega

private theorem DegreeThreeSupport.erase_length {neighbors : Fin N → List (Fin N)}
    (support : DegreeThreeSupport neighbors) {v previous : Fin N} (present : previous ∈ neighbors v) :
    ((neighbors v).erase previous).length ≤ 2 := by
  rw [List.length_erase_of_mem present]
  have degree := support.degree v
  omega

private theorem reverse_extension_count {neighbors : Fin N → List (Fin N)}
    (support : DegreeThreeSupport neighbors) (length : Nat) {previous current : Fin N}
    (edge : previous ∈ neighbors current) : (reverseExtensions neighbors previous current length).length ≤ 2 ^ length := by
  induction length generalizing previous current with
  | zero => simp [reverseExtensions]
  | succ length ih =>
    have branches := flatMap_length_bound ((neighbors current).erase previous)
      (fun next => (reverseExtensions neighbors current next length).map (next :: ·)) (2 ^ length)
      (fun next member => by
        rw [List.length_map]
        exact ih (support.symmetric (List.mem_of_mem_erase member)))
    exact Nat.le_trans branches (by
      rw [Nat.pow_succ']
      exact Nat.mul_le_mul_right _ (support.erase_length edge))

/-- Degree three bounds the first step by three, each extension by two, and sites by `6N`. -/
theorem degree_three_catalog_bounds {neighbors : Fin N → List (Fin N)}
    (support : DegreeThreeSupport neighbors) :
    (candidateSiteCatalog neighbors).length ≤ 6 * N ∧
    ∀ root length, (reverseRouteCatalog neighbors root (length + 1)).length ≤ 3 * 2 ^ length := by
  constructor
  · have budget := flatMap_length_bound (List.finRange N) (fun middle =>
      (neighbors middle).flatMap fun v => ((neighbors middle).erase v).map fun u => (v, middle, u)) 6
      (fun middle _ => by
        apply Nat.le_trans (flatMap_length_bound (neighbors middle) _ 2 ?_)
        · exact Nat.mul_le_mul_right _ (support.degree middle)
        · intro v member
          simpa using support.erase_length member)
    simpa [candidateSiteCatalog, Nat.mul_comm] using budget
  · intro root length
    apply Nat.le_trans (flatMap_length_bound (neighbors root) _ (2 ^ length) ?_)
    · exact Nat.mul_le_mul_right _ (support.degree root)
    · intro next member
      rw [List.length_map]
      exact reverse_extension_count support length (support.symmetric member)

private theorem reverse_extension_complete {neighbors : Fin N → List (Fin N)}
    (support : DegreeThreeSupport neighbors) {E : Edge (Fin N) → Prop}
    (covered : ∀ a b, E (a, b) → b ∈ neighbors a) {previous current finish : Fin N} {ds : List (Fin N)}
    (walk : DirectedEdgePath E current finish (edgesFrom current ds))
    (distinct : (previous :: current :: ds).Nodup) :
    ds ∈ reverseExtensions neighbors previous current ds.length := by
  induction ds generalizing previous current with
  | nil => simp [reverseExtensions]
  | cons next rest ih =>
    have different : next ≠ previous := fun eq => (List.nodup_cons.mp distinct).1 (by simp [← eq])
    have choice := (support.distinct current).mem_erase_iff.mpr ⟨different, covered _ _ walk.1⟩
    exact List.mem_flatMap.mpr ⟨next, choice,
      List.mem_map.mpr ⟨rest, ih walk.2.2 (List.nodup_cons.mp distinct).2, rfl⟩⟩

/-- Every directed simple path on the support is represented in the route catalog. -/
theorem simple_route_in_catalog {neighbors : Fin N → List (Fin N)}
    (support : DegreeThreeSupport neighbors) {E : Edge (Fin N) → Prop}
    (covered : ∀ a b, E (a, b) → b ∈ neighbors a) {a b : Fin N} {path : List (Edge (Fin N))}
    (walk : DirectedEdgePath E a b path) (simple : IsSimple a path) :
    path.map Prod.snd ∈ reverseRouteCatalog neighbors a path.length := by
  have rebuilt := walk.edgesFrom_rebuild
  have directed : DirectedEdgePath E a b (edgesFrom a (path.map Prod.snd)) := rebuilt.symm ▸ walk
  have length : (path.map Prod.snd).length = path.length := List.length_map Prod.snd
  rw [← length]
  unfold IsSimple at simple
  generalize path.map Prod.snd = ds at directed simple ⊢
  cases ds with
  | nil => simp [reverseRouteCatalog]
  | cons next rest =>
    exact List.mem_flatMap.mpr ⟨next, covered _ _ directed.1,
      List.mem_map.mpr ⟨rest, reverse_extension_complete support covered directed.2.2 simple, rfl⟩⟩

/-- The site catalog contains each simple two-path in the directed support. -/
theorem candidate_in_site_catalog {neighbors : Fin N → List (Fin N)}
    (support : DegreeThreeSupport neighbors) {G : DiGraph (Fin N)}
    (covered : ∀ a b, G.Adj a b → b ∈ neighbors a) {v w u : Fin N} (path : G.TwoPath v w u) :
    (v, w, u) ∈ candidateSiteCatalog neighbors := by
  obtain ⟨_, _, different, first, second⟩ := path
  refine List.mem_flatMap.mpr ⟨w, List.mem_finRange _, List.mem_flatMap.mpr ⟨v, ?_, ?_⟩⟩
  · exact support.symmetric (covered _ _ first)
  · exact List.mem_map.mpr ⟨u, (support.distinct w).mem_erase_iff.mpr
      ⟨different.symm, covered _ _ second⟩, rfl⟩

/-- A conditional comparison bound compounds along an exposed prefix. -/
theorem comparison_prefix_probability (mass : Nat → Rat) (p : Rat) (pNonneg : 0 ≤ p)
    (initial : mass 0 ≤ 1) (conditional : ∀ j, mass (j + 1) ≤ p * mass j) (k : Nat) :
    mass k ≤ p ^ k := by
  induction k with
  | zero => simpa using initial
  | succ k ih =>
    rw [Rat.pow_succ, Rat.mul_comm]
    exact Rat.le_trans (conditional k) (Rat.mul_le_mul_of_nonneg_left ih pNonneg)

theorem rational_sum_mono {f g : Nat → Rat} {terms : Nat}
    (bound : ∀ j, j < terms → f j ≤ g j) : rationalPrefixSum f terms ≤ rationalPrefixSum g terms := by
  induction terms with
  | zero => exact Rat.le_refl
  | succ terms ih =>
    have initial := ih (fun j h => bound j (Nat.lt_trans h (Nat.lt_succ_self _)))
    have last := bound terms (Nat.lt_succ_self _)
    change rationalPrefixSum f terms + f terms ≤ rationalPrefixSum g terms + g terms
    grind

theorem rational_sum_mul (c : Rat) (f : Nat → Rat) (terms : Nat) :
    rationalPrefixSum (fun j => c * f j) terms = c * rationalPrefixSum f terms := by
  induction terms with
  | zero => simp [rationalPrefixSum]
  | succ _ ih => simp only [rationalPrefixSum, ih, Rat.mul_add]

private theorem rational_sum_const (c : Rat) (terms : Nat) :
    rationalPrefixSum (fun _ => c) terms = (terms : Rat) * c := by
  induction terms with
  | zero => simp [rationalPrefixSum]
  | succ terms ih =>
    change rationalPrefixSum (fun _ => c) terms + c = ((terms + 1 : Nat) : Rat) * c
    rw [ih, Rat.natCast_add]
    grind

private theorem geometric_sum_identity (q : Rat) (start terms : Nat) :
    (1 - q) * rationalPrefixSum (fun j => q ^ (start + j)) terms + q ^ (start + terms) = q ^ start := by
  induction terms with
  | zero => simp [rationalPrefixSum, Rat.zero_add]
  | succ terms ih =>
    rw [rationalPrefixSum, ← Nat.add_assoc, Rat.pow_succ, Rat.mul_add]
    grind

/-- The finite geometric sum is bounded by the stated tail with no limit argument. -/
theorem finite_geometric_tail (q : Rat) (nonnegative : 0 ≤ q) (belowOne : q < 1) (start terms : Nat) :
    rationalPrefixSum (fun j => q ^ (start + j)) terms ≤ q ^ start / (1 - q) := by
  have positive : 0 < 1 - q := by grind
  have nonzero : 1 - q ≠ 0 := by grind
  have tail := geometric_sum_identity q start terms
  have residual := Rat.pow_nonneg (n := start + terms) nonnegative
  apply Rat.le_of_mul_le_mul_right (c := 1 - q) _ positive
  rw [Rat.div_mul_cancel nonzero, Rat.mul_comm _ (1 - q)]
  grind

theorem list_mass_le (weights : List Rat) (bound : Rat)
    (each : ∀ w ∈ weights, w ≤ bound) : weights.sum ≤ (weights.length : Rat) * bound := by
  induction weights with
  | nil => simp
  | cons w rest ih =>
    have current := each w (by simp)
    have remaining := ih (fun x hx => each x (List.mem_cons_of_mem _ hx))
    simp only [List.sum_cons, List.length_cons, Rat.natCast_add]
    grind

private theorem rat_mul_pow (a b : Rat) (k : Nat) : (a * b) ^ k = a ^ k * b ^ k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Rat.pow_succ, Rat.pow_succ a, Rat.pow_succ b, ih]
    grind

/-- §2.7.4. A finite union estimate using the site count, path counts, and conditional prefix bounds.
    Each list holds the reverse-witness probabilities at one site and one length above the cutoff. -/
theorem bounded_reverse_witness_misses (N sites terms : Nat) (p miss : Rat)
    (pPositive : 0 < p) (pSmall : p < 1 / 4)
    (weights : Nat → Nat → List Rat) (siteCount : sites ≤ 6 * N)
    (pathCount : ∀ s j, s < sites → j < terms →
      (weights s j).length ≤ 3 * 2 ^ (reverseWitnessCutoff N + j))
    (pathProb : ∀ s j, s < sites → j < terms →
      ∀ w ∈ weights s j, w ≤ p ^ (reverseWitnessCutoff N + j))
    (unionBound : miss ≤ rationalPrefixSum
      (fun s => rationalPrefixSum (fun j => (weights s j).sum) terms) sites) :
    miss ≤ reverseWitnessMissBound N p := by
  let q : Rat := 2 * p
  let K := reverseWitnessCutoff N
  let tail := q ^ K / (1 - q)
  have pNonneg : 0 ≤ p := Rat.le_of_lt pPositive
  have qNonneg : 0 ≤ q := by dsimp [q]; grind
  have qLt : q < 1 := by dsimp [q]; grind
  have tailNonneg : 0 ≤ tail := by
    have finite := finite_geometric_tail q qNonneg qLt K 0
    exact finite
  have perLength (s j : Nat) (hs : s < sites) (hj : j < terms) :
      (weights s j).sum ≤ 3 * q ^ (K + j) := by
    calc
      _ ≤ ((weights s j).length : Rat) * p ^ (K + j) := list_mass_le _ _ (pathProb s j hs hj)
      _ ≤ ((3 * 2 ^ (K + j) : Nat) : Rat) * p ^ (K + j) :=
        Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.mpr (pathCount s j hs hj))
          (Rat.pow_nonneg pNonneg)
      _ = 3 * q ^ (K + j) := by
        rw [Rat.natCast_mul, Rat.natCast_pow, rat_mul_pow]
        exact Rat.mul_assoc ..
  have perSite (s : Nat) (hs : s < sites) :
      rationalPrefixSum (fun j => (weights s j).sum) terms ≤ 3 * tail := by
    apply Rat.le_trans (rational_sum_mono (perLength s · hs ·))
    rw [rational_sum_mul]
    exact Rat.mul_le_mul_of_nonneg_left (finite_geometric_tail q qNonneg qLt K terms) (by decide)
  calc
    miss ≤ rationalPrefixSum (fun s => rationalPrefixSum (fun j => (weights s j).sum) terms) sites := unionBound
    _ ≤ rationalPrefixSum (fun _ => 3 * tail) sites := rational_sum_mono perSite
    _ = (sites : Rat) * (3 * tail) := rational_sum_const _ _
    _ ≤ ((6 * N : Nat) : Rat) * (3 * tail) :=
      Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.mpr siteCount)
        (Rat.mul_nonneg (by decide) tailNonneg)
    _ = reverseWitnessMissBound N p := by
      unfold reverseWitnessMissBound tail K q
      rw [Rat.natCast_mul, Rat.div_def, Rat.div_def]
      grind

/-- The degree-three catalogs and conditional prefix controls supply the one-tick estimate. -/
theorem bounded_reverse_witness_misses_from_catalogs {neighbors : Fin N → List (Fin N)}
    (support : DegreeThreeSupport neighbors) (sites terms : Nat) (p miss : Rat)
    (pPositive : 0 < p) (pSmall : p < 1 / 4) (rootOf : Nat → Fin N)
    (weights : Nat → Nat → List Rat) (siteCover : sites ≤ (candidateSiteCatalog neighbors).length)
    (pathCover : ∀ s j, s < sites → j < terms → (weights s j).length ≤
      (reverseRouteCatalog neighbors (rootOf s) (reverseWitnessCutoff N + j + 1)).length)
    (conditional : ∀ s j, s < sites → j < terms → ∀ w ∈ weights s j,
      ∃ prefixMass : Nat → Rat, prefixMass 0 ≤ 1 ∧
        (∀ k, prefixMass (k + 1) ≤ p * prefixMass k) ∧
        w ≤ prefixMass (reverseWitnessCutoff N + j))
    (unionBound : miss ≤ rationalPrefixSum
      (fun s => rationalPrefixSum (fun j => (weights s j).sum) terms) sites) :
    miss ≤ reverseWitnessMissBound N p := by
  obtain ⟨siteCount, paths⟩ := degree_three_catalog_bounds support
  refine bounded_reverse_witness_misses N sites terms p miss pPositive pSmall weights
    (Nat.le_trans siteCover siteCount) (fun s j hs hj => Nat.le_trans (pathCover s j hs hj) (paths _ _))
    ?_ unionBound
  intro s j hs hj w member
  obtain ⟨prefixMass, initial, comparison, weightBound⟩ := conditional s j hs hj w member
  exact Rat.le_trans weightBound
    (comparison_prefix_probability prefixMass p (Rat.le_of_lt pPositive) initial comparison _)

/-- Apply the one-tick bound under uniform conditional control across a finite horizon. -/
theorem reverse_witness_misses_over_ticks (N ticks : Nat) (p miss : Rat) (tickMass : Nat → Rat)
    (perTick : ∀ t, t < ticks → tickMass t ≤ reverseWitnessMissBound N p)
    (unionBound : miss ≤ rationalPrefixSum tickMass ticks) :
    miss ≤ (ticks : Rat) * reverseWitnessMissBound N p := by
  apply Rat.le_trans unionBound
  rw [← rational_sum_const]
  exact rational_sum_mono perTick

end QBD.Ch02

#print axioms QBD.Ch02.comparison_prefix_probability
#print axioms QBD.Ch02.degree_three_catalog_bounds
#print axioms QBD.Ch02.bounded_reverse_witness_misses
#print axioms QBD.Ch02.bounded_reverse_witness_misses_from_catalogs
#print axioms QBD.Ch02.reverse_witness_misses_over_ticks
```

**Verification Summary:**

The machine-checked proofs establish the degree-three catalog counts, prefix probability bounds, and finite rational one-tick and multi-tick miss bounds for reverse-witness screening at depth $\lfloor\log_2 N\rfloor + 3$. Measure-theoretic union bounds and real asymptotic convergence are established in the companion Mathlib validation. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the screening bounds of **Bounded Reverse-Witness Misses** <Ref id="2.7.4" label="§2.7.4" />.

### 2.7.4.3 Type-Theoretic Validation via Lean 4 and Mathlib {#2.7.4.3}

:::note[**Lean 4 Encoding of Bounded Reverse-Witness Misses via Prefix Chains and Support Measure Bounds**]
:::

Type-theoretic certification of the prefix-chain measure bound, support-derived reverse-witness probability bound, and asymptotic cutoff convergence established in **Bounded Reverse-Witness Misses** <Ref id="2.7.4" label="§2.7.4" /> proceeds via the following verification strategy:

1.  **Model:** Measure-theoretic probability spaces, nested prefix event chains with conditional step bounds, degree-three graph supports, finite indexed miss-event families, and real exponential tail bounds represent probabilistic reverse-witness screening.
2.  **Certified Claims:** The module certifies the finite measure-theoretic union bound, the inductive prefix-chain measure bound, the one-tick reverse-witness miss probability bound derived directly from a degree-three support and conditional prefix controls, and asymptotic convergence of the miss bound to zero at cutoff $\lfloor \log_2 N \rfloor + 3$ for $0 < p < 1/4$ in **Bounded Reverse-Witness Misses** <Ref id="2.7.4.1" label="§2.7.4.1" />.
3.  **Scope Boundary:** Catalog coverage of the miss event and conditional prefix step bounds are supplied as explicit measure-theoretic hypotheses on the degree-three support. Multi-tick history-filtration measurability remains outside this one-tick asymptotic certificate.

```lean
import QBD.Ch02.L2_7_4_BoundedReverseWitnessMisses
import Mathlib.MeasureTheory.Measure.Real
import Mathlib.MeasureTheory.Measure.Typeclasses.Probability
import Mathlib.Analysis.SpecificLimits.Basic

open MeasureTheory Filter
open scoped ENNReal Topology

namespace QBDMathlib.Ch02

noncomputable def realReverseWitnessMissBound (N : ℕ) (p : ℝ) : ℝ :=
  18 * N * (2 * p) ^ QBD.Ch02.reverseWitnessCutoff N / (1 - 2 * p)

theorem finite_measure_union_bound {Ω I : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsFiniteMeasure μ] (sites : Finset I) (events : I → Set Ω)
    {miss : Set Ω} (covered : miss ⊆ ⋃ i ∈ sites, events i) :
    μ.real miss ≤ ∑ i ∈ sites, μ.real (events i) := by
  have bound := (measure_mono (μ := μ) covered).trans
    (measure_biUnion_finset_le (μ := μ) sites events)
  have finite : (∑ i ∈ sites, μ (events i)) ≠ ∞ :=
    ENNReal.sum_ne_top.mpr fun i _ => measure_ne_top μ (events i)
  simpa only [measureReal_def, ENNReal.toReal_sum (fun i _ => measure_ne_top μ (events i))]
    using ENNReal.toReal_mono finite bound

theorem reverse_witness_measure_bound {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (N sites terms : ℕ) {p : ℝ}
    (p₀ : 0 ≤ p) (p₁ : p < 1 / 4) (paths : Fin sites → Fin terms → ℕ → Set Ω)
    (count : Fin sites → Fin terms → ℕ) (siteBound : sites ≤ 6 * N)
    (pathBound : ∀ s j, count s j ≤ 3 * 2 ^ (QBD.Ch02.reverseWitnessCutoff N + j.val))
    (pathMass : ∀ s j i, μ.real (paths s j i) ≤ p ^ (QBD.Ch02.reverseWitnessCutoff N + j.val))
    {miss : Set Ω}
    (cover : miss ⊆ ⋃ s, ⋃ j, ⋃ i ∈ Finset.range (count s j), paths s j i) :
    μ.real miss ≤ realReverseWitnessMissBound N p := by
  let K := QBD.Ch02.reverseWitnessCutoff N
  let q := 2 * p
  have q₀ : 0 ≤ q := by dsimp [q]; positivity
  have q₁ : q < 1 := by dsimp [q]; linarith
  have tail : ∑ j ∈ Finset.range terms, q ^ (K + j) ≤ q ^ K / (1 - q) := by
    have series := (hasSum_geometric_of_lt_one q₀ q₁).mul_left (q ^ K)
    have leSeries := series.summable.sum_le_tsum (Finset.range terms) (fun j _ => by positivity)
    rw [series.tsum_eq] at leSeries
    simpa only [pow_add, div_eq_mul_inv] using leSeries
  have perSite (s : Fin sites) :
      μ.real (⋃ j, ⋃ i ∈ Finset.range (count s j), paths s j i) ≤ 3 * (q ^ K / (1 - q)) := by
    calc
      _ ≤ ∑ j : Fin terms, μ.real (⋃ i ∈ Finset.range (count s j), paths s j i) :=
        measureReal_iUnion_fintype_le _
      _ ≤ ∑ j : Fin terms, 3 * q ^ (K + j.val) := by
        apply Finset.sum_le_sum
        intro j _
        calc
          _ ≤ ∑ i ∈ Finset.range (count s j), μ.real (paths s j i) :=
            finite_measure_union_bound μ _ _ (fun _ h => h)
          _ ≤ ∑ _i ∈ Finset.range (count s j), p ^ (K + j.val) :=
            Finset.sum_le_sum fun i _ => pathMass s j i
          _ = (count s j : ℝ) * p ^ (K + j.val) := by simp
          _ ≤ (3 * 2 ^ (K + j.val) : ℝ) * p ^ (K + j.val) :=
            mul_le_mul_of_nonneg_right (by exact_mod_cast pathBound s j) (pow_nonneg p₀ _)
          _ = _ := by rw [mul_pow]; ring
      _ ≤ _ := by
        rw [← Finset.mul_sum, Fin.sum_univ_eq_sum_range (fun j => q ^ (K + j)) terms]
        exact mul_le_mul_of_nonneg_left tail (by norm_num)
  calc
    _ ≤ μ.real (⋃ s, ⋃ j, ⋃ i ∈ Finset.range (count s j), paths s j i) := measureReal_mono cover
    _ ≤ ∑ s : Fin sites, μ.real (⋃ j, ⋃ i ∈ Finset.range (count s j), paths s j i) :=
      measureReal_iUnion_fintype_le _
    _ ≤ ∑ _s : Fin sites, 3 * (q ^ K / (1 - q)) := Finset.sum_le_sum fun s _ => perSite s
    _ = (sites : ℝ) * (3 * (q ^ K / (1 - q))) := by simp
    _ ≤ (6 * N : ℝ) * (3 * (q ^ K / (1 - q))) :=
      mul_le_mul_of_nonneg_right (by exact_mod_cast siteBound) (by positivity)
    _ = _ := by simp only [realReverseWitnessMissBound, q, K]; ring

theorem reverse_witness_miss_bound_tendsto {p : ℝ} (p₀ : 0 ≤ p) (p₁ : p < 1 / 4) :
    Tendsto (fun N : ℕ => realReverseWitnessMissBound N p) atTop (𝓝 0) := by
  let q := 2 * p
  have q₀ : 0 ≤ q := by dsimp [q]; positivity
  have q₁ : 0 < 1 - q := by dsimp [q]; linarith
  have logGrows : Tendsto Nat.log2 atTop atTop := tendsto_atTop.2 fun k => by
    filter_upwards [eventually_ge_atTop (2 ^ k)] with N hN
    exact (Nat.le_log2 (by have := Nat.two_pow_pos k; omega)).2 hN
  have small : 2 * q < 1 := by dsimp [q]; linarith
  have decay := ((tendsto_pow_atTop_nhds_zero_of_lt_one
    (show 0 ≤ 2 * q by positivity) small).comp logGrows).const_mul (36 * q ^ 3 / (1 - q))
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
    (by simpa only [Function.comp_def, mul_zero] using decay) (fun N => ?_) (fun N => ?_)
  · change 0 ≤ 18 * (N : ℝ) * q ^ QBD.Ch02.reverseWitnessCutoff N / (1 - q)
    positivity
  · have size : (N : ℝ) ≤ 2 ^ (N.log2 + 1) := by exact_mod_cast Nat.lt_log2_self.le
    change 18 * (N : ℝ) * q ^ (N.log2 + 3) / (1 - q) ≤ _
    calc
      _ ≤ 18 * 2 ^ (N.log2 + 1) * q ^ (N.log2 + 3) / (1 - q) :=
        div_le_div_of_nonneg_right (by gcongr) q₁.le
      _ = _ := by
        rw [pow_add (2 : ℝ) N.log2 1, pow_add q N.log2 3,
          show (2 * q) ^ N.log2 = 2 ^ N.log2 * q ^ N.log2 from mul_pow _ _ _]
        ring

/-- Each additional prefix constraint multiplies the probability bound by at most `p`. -/
theorem prefix_chain_measure_bound {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ] {p : ℝ} (p₀ : 0 ≤ p)
    (chain : ℕ → Set Ω) (m : ℕ)
    (contracts : ∀ k < m, μ.real (chain (k + 1)) ≤ p * μ.real (chain k)) :
    μ.real (chain m) ≤ p ^ m := by
  induction m with
  | zero => simp [measureReal_le_one]
  | succ m ih =>
    calc
      _ ≤ p * μ.real (chain m) := contracts m (Nat.lt_succ_self m)
      _ ≤ p * p ^ m := mul_le_mul_of_nonneg_left
        (ih fun k hk => contracts k (Nat.lt_succ_of_lt hk)) p₀
      _ = _ := (pow_succ' p m).symm

/-- The candidate-site and route budgets follow from degree three, and route mass follows
from prefix contraction. -/
theorem reverse_witness_measure_bound_from_support {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ] {N : ℕ} {neighbors : Fin N → List (Fin N)}
    (support : QBD.Ch02.DegreeThreeSupport neighbors) {p : ℝ}
    (p₀ : 0 ≤ p) (p₁ : p < 1 / 4) (terms : ℕ) :
    let sites := QBD.Ch02.candidateSiteCatalog neighbors
    let depth := fun j : Fin terms => QBD.Ch02.reverseWitnessCutoff N + j.val
    let routes := fun (s : Fin N × Fin N × Fin N) j =>
      QBD.Ch02.reverseRouteCatalog neighbors s.1 (depth j)
    ∀ (routeEvent : ∀ s ∈ sites, ∀ j, ∀ r ∈ routes s j, Set Ω)
      (chain : ∀ s ∈ sites, ∀ j, ∀ r ∈ routes s j, ℕ → Set Ω),
      (∀ s hs j r hr, routeEvent s hs j r hr = chain s hs j r hr (depth j)) →
      (∀ s hs j r hr k, chain s hs j r hr (k + 1) ⊆ chain s hs j r hr k) →
      (∀ s hs j r hr k, k < depth j →
        μ.real (chain s hs j r hr (k + 1)) ≤ p * μ.real (chain s hs j r hr k)) →
      ∀ {miss : Set Ω},
        miss ⊆ ⋃ s, ⋃ hs : s ∈ sites, ⋃ j, ⋃ r, ⋃ hr : r ∈ routes s j, routeEvent s hs j r hr →
        μ.real miss ≤ realReverseWitnessMissBound N p := by
  intro sites depth routes routeEvent chain terminal _ contracts miss cover
  obtain ⟨siteBound, routeBound⟩ := QBD.Ch02.degree_three_catalog_bounds support
  let count := fun (s : Fin sites.length) j => (routes sites[s.val] j).length
  let paths := fun (s : Fin sites.length) j (i : ℕ) =>
    if hi : i < count s j then
      routeEvent sites[s.val] (List.getElem_mem s.isLt) j (routes sites[s.val] j)[i]
        (List.getElem_mem hi)
    else ∅
  apply reverse_witness_measure_bound μ N sites.length terms p₀ p₁ paths count siteBound
  · intro s j
    change (routes sites[s.val] j).length ≤ 3 * 2 ^ depth j
    have positive : 0 < depth j := by
      simp [depth, QBD.Ch02.reverseWitnessCutoff]
    cases h : depth j with
    | zero => omega
    | succ k =>
      rw [show routes sites[s.val] j =
        QBD.Ch02.reverseRouteCatalog neighbors sites[s.val].1 (k + 1) by simp [routes, h]]
      exact (routeBound _ k).trans (Nat.mul_le_mul_left 3 (Nat.pow_le_pow_right (by decide) (by omega)))
  · intro s j i
    dsimp only [paths]
    split
    · rw [terminal]
      exact prefix_chain_measure_bound μ p₀ _ _ (contracts _ _ _ _ _)
    · simp only [measureReal_empty]
      positivity
  · intro x hx
    have covered := cover hx
    simp only [Set.mem_iUnion] at covered
    obtain ⟨s, hs, j, r, hr, member⟩ := covered
    obtain ⟨si, hsi, rfl⟩ := List.getElem_of_mem hs
    obtain ⟨ri, hri, rfl⟩ := List.getElem_of_mem hr
    refine Set.mem_iUnion.mpr ⟨⟨si, hsi⟩, Set.mem_iUnion.mpr ⟨j, ?_⟩⟩
    refine Set.mem_iUnion.mpr ⟨ri, Set.mem_iUnion.mpr ⟨Finset.mem_range.mpr hri, ?_⟩⟩
    have inRange : ri < count ⟨si, hsi⟩ j := hri
    simpa only [paths, dite_eq_left inRange] using member

end QBDMathlib.Ch02

#print axioms QBDMathlib.Ch02.finite_measure_union_bound
#print axioms QBDMathlib.Ch02.reverse_witness_measure_bound
#print axioms QBDMathlib.Ch02.reverse_witness_miss_bound_tendsto
#print axioms QBDMathlib.Ch02.prefix_chain_measure_bound
#print axioms QBDMathlib.Ch02.reverse_witness_measure_bound_from_support
```

**Verification Summary:**

The machine-checked proofs establish the finite measure-theoretic union bound, inductive prefix-chain probability decay, the one-tick reverse-witness miss bound derived directly from a degree-three support, and asymptotic convergence to zero at cutoff $\lfloor \log_2 N \rfloor + 3$ for $0 < p < 1/4$. Multi-tick filtration measurability remains outside this one-tick asymptotic formalization. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the measure-theoretic and asymptotic claims of **Bounded Reverse-Witness Misses** <Ref id="2.7.4" label="§2.7.4" />.

### 2.7.4.4 Commentary: Cost of Certainty {#2.7.4.4}

:::info[**Scope of the Reverse-Witness Estimate**]
:::

The cutoff estimate uses a bound on the probability of another successful timestamp comparison after the earlier comparisons have been exposed. A cycle density or a marginal edge frequency gives a different kind of information. The conditional form allows a product estimate along the path without assuming that the comparisons themselves are independent.

A union bound over candidate sites converts the path estimate into a one-tick reverse-witness bound. Extending that estimate through multiple ticks requires uniform control over the relevant histories and candidate supports. A cycle in the full mediated closure can instead use newly created witnesses from different candidates, even if every individual reverse check finds no witness. The probability estimate addresses the finite search cutoff. A finite horizon and an estimate uniform over histories are both explicit inputs.

---

### 2.7.5 Lemma: Exact Poset Invariance {#2.7.5}

:::info[**Strict Acyclicity of the Causal History Poset through Timestamp Monotonicity**]
:::

Let $\Omega_{\mathrm{occ}}$ be the set of immutable creation occurrences and let $\omega D\eta$ mean that $\omega$ is an incoming occurrence present at the source of $\eta$ in its creation snapshot. Under the source-maximum recurrence, the nonempty dependency closure $D^+$ is a strict partial order on $\Omega_{\mathrm{occ}}$, independently of the spatial search horizon (**Monotonicity of History** <Ref id="1.4.5" label="§1.4.5" />).

### 2.7.5.1 Proof: Exact Poset Invariance {#2.7.5.1}

:::tip[**Well-Founded Induction from Strict Timestamp Monotonicity**]
:::

**I. Immediate Dependency Inequality**

Let $\omega D\eta$. By the creation-snapshot definition, $h(\omega)$ belongs to the source incoming-height set $M_\eta$. The recurrence (**Creation Timestamp** <Ref id="1.4.4" label="§1.4.4" />) gives

$$
h(\eta)=1+\max(M_\eta\cup\{0\})\ge1+h(\omega)>h(\omega).
$$

This uses membership at creation, without retimestamping an older outgoing edge.

**II. Nonempty Dependency Paths**

For a chain $\omega_0D\omega_1D\cdots D\omega_m$ with $m\ge1$, induction gives $h(\omega_j)\ge h(\omega_0)+j$: the case $j=0$ is equality, and the step follows from

$$
h(\omega_{j+1})\ge h(\omega_j)+1
\ge h(\omega_0)+j+1.
$$

Hence $\omega D^+\eta$ implies $h(\eta)>h(\omega)$. A self-pair would require $h(\omega)>h(\omega)$, which is impossible.

**III. Strict Partial Order**

Concatenation of positive-length $D$-chains proves transitivity of $D^+$. If both $\omega D^+\eta$ and $\eta D^+\omega$, the height inequalities give

$$
h(\omega)<h(\eta)<h(\omega),
$$

a contradiction. Thus $D^+$ is transitive, irreflexive and asymmetric.

**IV. Preservation and Scope**

When a new occurrence is appended, each of its recorded predecessors satisfies the same strict height inequality, and old labels and dependencies are unchanged. Therefore every finite stage and their cumulative union have no finite dependency cycle: any proposed cycle lies in some finite stage and would yield the contradiction above. This proves the occurrence-order assertion (**Exact Poset Invariance** <Ref id="2.7.5" label="§2.7.5" />). The separate spatial relation $R^+$ still requires its own causal-admission condition; this proof supplies no quantitative bound on missed spatial influence paths.

Q.E.D.

### 2.7.5.2 Type-Theoretic Validation via Lean 4 Core {#2.7.5.2}

:::note[**Lean 4 Encoding of Exact Poset Invariance via Source-Maximum Dependency Strictness**]
:::

Type-theoretic certification of the creation-occurrence poset invariance established in **Exact Poset Invariance** <Ref id="2.7.5" label="§2.7.5" /> proceeds via the following verification strategy:

1.  **Model:** Creation-occurrence dependency relations, source-maximum height recurrences, finite dependency chains, and the Chapter 1 history-monotonicity structure represent exact chronological order.
2.  **Certified Claims:** The module certifies strict height increase across direct dependencies, chain height lower bounds, exact poset invariance under strict height monotonicity, and invariance for the source-maximum recurrence in **Exact Poset Invariance** <Ref id="2.7.5.1" label="§2.7.5.1" />.
3.  **Scope Boundary:** Poset invariance governs the chronological creation-occurrence ledger rather than mediated spatial closure on active snapshots, which requires separate enforcement.

```lean
import QBD.Ch02.Defs
import QBD.Ch01.T1_4_5_HistoryMonotonicity

namespace QBD.Ch02

variable {Ω : Type}

-- An occurrence's creation snapshot bounds all recorded predecessor heights.
def UsesSourceMaximum (D : Ω → Ω → Prop) (height : Ω → Nat) : Prop :=
  ∀ η, ∃ maximum : Nat, height η = maximum + 1 ∧
    AttainedHeightMaximum (fun ω => D ω η) height maximum

-- RelationChain lengths are always positive.
/-- Every recorded chain contains at least one relation step. -/
private theorem chain_positive {R : V → V → Prop} {m : Nat} {a b : V}
    (chain : RelationChain R m a b) : 0 < m := by
  cases chain <;> omega

-- Height increase for one recorded dependency.
/-- A dependency belongs to the creation maximum's incoming set, so its height is smaller. -/
theorem source_maximum_dependency_strict {D : Ω → Ω → Prop} {height : Ω → Nat}
    (maximum : UsesSourceMaximum D height) {ω η : Ω} (edge : D ω η) :
    height ω < height η := by
  obtain ⟨bound, eq, upper, _⟩ := maximum η
  have le := upper ω edge
  omega

-- Quantitative increase along recorded dependency chains.
/-- A chain of m dependencies increases causal height by at least m. -/
theorem dependency_chain_height {D : Ω → Ω → Prop} {height : Ω → Nat}
    (strict : ∀ ω η, D ω η → height ω < height η) {m : Nat} {ω η : Ω}
    (chain : RelationChain D m ω η) : height ω + m ≤ height η := by
  induction chain with
  | one edge => have lt := strict _ _ edge; omega
  | cons edge _ ih => have lt := strict _ _ edge; omega

/-- The occurrence-order conclusion is independent of the spatial search horizon. -/
theorem exact_poset_invariance {D : Ω → Ω → Prop} {height : Ω → Nat}
    (strict : ∀ ω η, D ω η → height ω < height η) :
    (∀ ω η, Reachable D ω η → height ω < height η) ∧
    (∀ ω η θ, Reachable D ω η → Reachable D η θ → Reachable D ω θ) ∧
    (∀ ω, ¬ Reachable D ω ω) ∧ (∀ ω η, Reachable D ω η → ¬ Reachable D η ω) := by
  have rising : StrictCausalMonotonicity D height := fun _ _ step => strict _ _ step
  have chainRising := rising.onReachable
  exact ⟨fun _ _ step => chainRising step, fun _ _ _ => Reachable.trans, rising.dag,
    fun _ _ forward backward => Nat.lt_asymm (chainRising forward) (chainRising backward)⟩

theorem source_maximum_poset_invariance {birth : Ω → Nat} {D : Ω → Ω → Prop} {height : Ω → Nat}
    (rules : CausalBirthRules birth D) (source : SourceMaximumHeight birth D height) :
    Ch01.HistoryMonotonicity birth D height := Ch01.monotonicity_of_history rules source

end QBD.Ch02

#print axioms QBD.Ch02.source_maximum_dependency_strict
#print axioms QBD.Ch02.dependency_chain_height
#print axioms QBD.Ch02.exact_poset_invariance
#print axioms QBD.Ch02.source_maximum_poset_invariance
```

**Verification Summary:**

The machine-checked proofs confirm that direct source-maximum dependencies strictly increase causal height, preserving an exact irreflexive transitive partial order on creation occurrences across all legal transitions. Active-snapshot mediated closure remains a distinct tier governed by the third axiom. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the invariance claims of **Exact Poset Invariance** <Ref id="2.7.5" label="§2.7.5" />.

### 2.7.5.3 Commentary: Two-Tier Causal Hierarchy {#2.7.5.3}

:::info[**Architectural Decoupling of Physical Acyclicity from Computational Search Optimization**]
:::

The occurrence-order theorem uses immutable creation records as its vertices. A dependency points from an incoming occurrence in the creation snapshot to the new occurrence it helps determine. The height inequality is consequently justified at the moment of creation and survives later spatial deletion or recreation. Two occurrences of the same ordered pair can have different birth ticks and remain distinct members of the record set.

The spatial mediated influence relation has a different domain and a separate acyclicity requirement. An arbitrary walk assembled from spatial edges is not automatically a dependency chain, even when individual pieces are time-respecting. A finite search horizon may affect which spatial configurations the scheduler admits, but it cannot invalidate the displayed inequality on actual recorded predecessors. Conversely, the occurrence inequality does not prove a bound on search-horizon errors or establish that every spatial influence closure remains acyclic.

---

### 2.7.6 Lemma: Independence of Axiom 3 {#2.7.6}

:::info[**Independence of Axiom 3 via A Five-Vertex Countermodel for Mediated Acyclicity**]
:::

Let $G$ have edges $A\to Z\to D\to C\to Z\to B\to A$ in the displayed order with heights $1,2,3,4,5,6$. It satisfies Axiom 1 and both specified geometric predicates, while $R^+$ has a diagonal.

### 2.7.6.1 Proof: Independence of Axiom 3 {#2.7.6.1}

:::tip[**Independence of Axiom 3 via Butterfly Accretion and Composition of Simple Witnesses**]
:::

**I. The Static Butterfly**

The butterfly has edge set $E=\{AZ,ZD,DC,CZ,ZB,BA\}$, where $UV$ denotes $(U,V)$ (**Independence of Axiom 3** <Ref id="2.7.6" label="§2.7.6" />) (**Independence of Axioms 1 and 2** <Ref id="2.5.1" label="§2.5.1" />). Each edge has distinct endpoints and the six reversed edges are absent. Deleting $Z$ leaves only $BA$ and $DC$, which contain no directed cycle. Every simple cycle therefore has a rotation beginning at $Z$. After either first edge, the other vertices each have a unique outgoing edge. The first returns are

$$
ZD\Longrightarrow (Z,D,C,Z),\qquad
ZB\Longrightarrow (Z,B,A,Z).
$$

A longer cycle would repeat $Z$ before closing. Thus these two triangles exhaust the simple cycles up to rotation.

The complete set of length-two paths is

$$
\begin{array}{c|l}
\text{middle vertex} & \text{paths}\\ \hline
Z & A Z D,\ A Z B,\ C Z D,\ C Z B\\
D & Z D C\\
C & D C Z\\
B & Z B A\\
A & B A Z
\end{array}
$$

Thus their endpoint pairs form $S=\{AD,AB,CD,CB,ZC,DZ,ZA,BZ\}$. These eight pairs are distinct and $S\cap E=\varnothing$.

**II. The Two Accretions**

Start from $E_0=\{AZ,ZD,DC,ZB\}$, with heights $1,2,3,5$ respectively. Its two-paths are $AZD$, $AZB$ and $ZDC$, with distinct endpoints and absent bypasses. Its vertex order $(A,Z,D,C,B)$ advances along every edge, so the base is acyclic. The first return chord is $CZ$, supported by $ZDC$. The second is $BA$, supported by $AZB$. The two height checks are

$$
\begin{aligned}
H(CZ)&=1+\max H_{\mathrm{in}}(C)=1+H(DC)=4,&2<3<4,\\
H(BA)&=1+\max H_{\mathrm{in}}(B)=1+H(ZB)=6,&1<5<6.
\end{aligned}
$$

By the complete two-path list, the support endpoint pairs $ZC$ and $AB$ have one witness each even in the final graph. Each update therefore has its displayed unique witness in its pre-addition graph. After each addition the edges are a subset of $E$, so the cycle analysis above excludes any longer simple cycle.

**III. The Mediated Cycle**

The simple paths

$$
A\xrightarrow{1}Z\xrightarrow{2}D,\qquad
D\xrightarrow{3}C\xrightarrow{4}Z\xrightarrow{5}B\xrightarrow{6}A
$$

give $A R D$ and $D R A$. Their composition gives $(A,A)\in R^+$.

Q.E.D.

### 2.7.6.2 Type-Theoretic Validation via Lean 4 Core {#2.7.6.2}

:::note[**Lean 4 Encoding of Independence of Axiom 3 via Shared Butterfly Witness**]
:::

Type-theoretic certification of the logical independence established in **Independence of Axiom 3** <Ref id="2.7.6" label="§2.7.6" /> proceeds via the following verification strategy:

1.  **Model:** The five-vertex butterfly countermodel and its verified local-axiom compliance alongside mediated-acyclicity failure represent independence of the global constraint.
2.  **Certified Claims:** The module certifies that global acyclic effective causality is logically independent of the local directed-link and geometric-constructibility constraints via the shared butterfly witness in **Independence of Axiom 3** <Ref id="2.7.6.1" label="§2.7.6.1" />.
3.  **Scope Boundary:** Independence is established by a finite model-theoretic witness. Dynamical frequency of mediated loops in large stochastic ensembles remains outside this logical separation certificate.

```lean
import QBD.Ch02.L2_6_8_LeastStaticCountermodel

namespace QBD.Ch02

/-- The five-vertex butterfly satisfies both local geometry tests and violates Axiom 3. -/
theorem axiom3_independent_of_local_axioms :
    ∃ G : FinTimestampedGraph 5, SatisfiesAxiom1 G ∧ SatisfiesStaticAxiom2 G ∧
      SatisfiesConstructiveAxiom2 G ∧ ¬ SatisfiesAxiom3 G := by
  obtain ⟨links, static, constructed, _, _, _, cyclic⟩ := butterfly_countermodel
  exact ⟨butterfly, links, static, constructed, cyclic⟩

end QBD.Ch02

#print axioms QBD.Ch02.axiom3_independent_of_local_axioms
```

**Verification Summary:**

The machine-checked proof reuses the five-vertex butterfly witness to certify that the local directed-link and geometric-constructibility axioms do not entail acyclic effective causality. Ensemble frequencies of causal loops remain outside this model-theoretic separation. The Lean 4 kernel accepts the closed proof term using only standard axioms, certifying the independence claim of **Independence of Axiom 3** <Ref id="2.7.6" label="§2.7.6" />.

### 2.7.6.3 Commentary: Tripartite Foundation {#2.7.6.3}

:::info[**Separate Geometric and Mediated Tests**]
:::

The butterfly shares a central vertex between two directed triangles. A simple cycle cannot cross from one triangle into the other and return without repeating that vertex. The static test can therefore accept the geometry even though the heights permit opposite mediated witnesses that use different parts of the two triangles.

The constructive witness orders the two chord additions and computes each height from its source snapshot. It evaluates the accretion predicate with the causal guard omitted, because the purpose is to check whether geometric admissibility entails mediated acyclicity. The witness also clarifies how a walk through the butterfly can repeat the shared vertex while the two constituent simple paths each retain distinct vertices. The raw base and each added chord meet the prescribed geometric conditions.

---

### 2.7.7 Lemma: Loop Erasure of Reverse Witnesses {#2.7.7}

:::info[**Loop Erasure of Reverse Witnesses via Equivalence of Simple and Walk Witnesses at a Common Cutoff**]
:::

Let $v\ne u$ with $(v,u)\notin E$. A directed walk from $v$ to $u$ of at least two and at most $L$ edges with strictly increasing heights and terminal height below $h$ exists if and only if a simple path with those properties exists.

### 2.7.7.1 Proof: Loop Erasure of Reverse Witnesses {#2.7.7.1}

:::tip[**Loop Erasure of Reverse Witnesses via Erasure of Repeated-Vertex Segments**]
:::

**I. Erasure Preserves an Edge Subsequence**

Let $(x_0,\ldots,x_k)$ be a witness walk from $v$ to $u$ with $k\le L$ and heights $h_1<\cdots<h_k<h$. If $x_i=x_j$ for $i<j$, erase the segment from position $i$ to $j$. The new walk and its height sequence are

$$
(x_0,\ldots,x_i,x_{j+1},\ldots,x_k),\qquad
(h_1,\ldots,h_i,h_{j+1},\ldots,h_k),
$$

with the suffix empty if $j=k$. When $j<k$, the new join edge $(x_i,x_{j+1})$ is the original edge $(x_j,x_{j+1})$. When $j=k$, its new endpoint $x_i=x_k$ is still $u$. If both height pieces are nonempty then $h_i<h_{j+1}$ by strict increase in the original list. Thus the new list is increasing and its terminal entry remains below $h$.

**II. Finite Reduction**

At one erasure the length changes from $k$ to $k-(j-i)\le k-1$. After $m$ erasures the lengths satisfy

$$
0\le k_m\le k_0-m\le L-m.
$$

The endpoints remain distinct, so $k_m\ge1$. The erasures must therefore terminate with no repeated vertex and with length at most $L$.

**III. Mediation at the Final Length**

The candidate has no direct forward bypass $(v,u)$ (**Geometric Constructibility** <Ref id="2.3.1" label="§2.3.1" />). A final simple path of length one would be precisely that edge, which is absent. Hence the path has length at least two and obeys the original height cutoff. Conversely, any such simple path is a walk with the required properties. This proves equivalence at the same search horizon (**Loop Erasure of Reverse Witnesses** <Ref id="2.7.7" label="§2.7.7" />).

Q.E.D.

### 2.7.7.2 Type-Theoretic Validation via Lean 4 Core {#2.7.7.2}

:::note[**Lean 4 Encoding of Loop Erasure of Reverse Witnesses via Monotone Walk Reduction**]
:::

Type-theoretic certification of the walk-to-simple-path loop erasure established in **Loop Erasure of Reverse Witnesses** <Ref id="2.7.7" label="§2.7.7" /> proceeds via the following verification strategy:

1.  **Model:** Directed edge walks with strictly increasing adjacent heights, loop-erasure reduction functions, and reverse-witness miss predicates represent search equivalence between walks and simple paths.
2.  **Certified Claims:** The module certifies equivalence between global and adjacent edge-height monotonicity, loop erasure preserving endpoints and strict monotonicity, simple reverse-witness extraction, and exact miss-event equivalence in **Loop Erasure of Reverse Witnesses** <Ref id="2.7.7.1" label="§2.7.7.1" />.
3.  **Scope Boundary:** Loop erasure relies on strict monotonicity of edge heights along the walk. Non-monotone walks or equal-height edges do not preserve strictness under shortcut removal.

```lean
import QBD.Ch02.Defs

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

**Verification Summary:**

The machine-checked proofs confirm that erasing repeated-vertex loops from any strictly height-increasing directed walk yields a simple strictly increasing path with the same endpoints, establishing exact equivalence between walk-based and simple-path reverse-witness misses. Non-monotone walks remain outside this reduction certificate. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the loop-erasure claims of **Loop Erasure of Reverse Witnesses** <Ref id="2.7.7" label="§2.7.7" />.

### 2.7.7.3 Commentary: Paths, Walks, and Search Horizons {#2.7.7.3}

:::info[**Paths, Walks, and Search Horizons**]
:::

The path representation assigns a distinct vertex to every position. The walk representation permits a vertex to occur more than once, even with strictly increasing heights. Erasing the portion between two occurrences keeps the endpoints and removes a contiguous portion of the edge list. The remaining height list inherits its strict ordering as a subsequence.

The common horizon matters because erasure supplies a path no longer than the given walk. An unbounded witness can still have a shortest simple representative beyond a chosen finite cutoff. The direct-bypass condition matters at the other end of the range. It prevents erasure from leaving a single edge when the causal guard requires a mediated reverse witness. Erasure preserves the candidate's endpoint pair at every stage. The equivalence preserves the test for one increasing reverse witness at the common horizon. It leaves the test for compositions of multiple witnesses to the full target-diagonal criterion under its stated hypotheses (**Batch Causal Preservation under Dominance** <Ref id="2.7.8" label="§2.7.8" />).

---

### 2.7.8 Lemma: Batch Causal Preservation under Dominance {#2.7.8}

:::info[**Batch Causal Preservation under Dominance via Exact Target-Diagonal Test for a Dominant Batch**]
:::

Let old $R$ be acyclic, with every retained new chord's height dominating the old outgoing heights at its target. The final $R$ is acyclic exactly when its full closure has no target diagonal, with the pre-deletion test sufficient and the two-chord sequential diamond also acyclic when both targets are old $R$-sinks.

### 2.7.8.1 Proof: Batch Causal Preservation under Dominance {#2.7.8.1}

:::tip[**Batch Causal Preservation under Dominance via Localization of New Influence Pairs at Batch Targets**]
:::

**I. Localization by Height Dominance**

Let $B$ be the retained chord set, $T=\{v:(u,v)\in B\}$ its targets, and $E_f=(E\cup B)\setminus D$. Denote the old and final mediated relations by $R_0,R_f$ (**Effective Influence** <Ref id="2.6.2" label="§2.6.2" />). For $(a,b)\in R_f\setminus R_0$, choose a simple increasing witness $(x_0,\ldots,x_k)$. It uses at least one chord, because a witness made solely of retained old edges would also exist in the old graph. If its $j$-th edge $(x_{j-1},x_j)$ is new and the next edge is old, the two hypotheses give

$$
H(x_{j-1},x_j)<H(x_j,x_{j+1})
\le \max_{(x_j,y)\in E}H(x_j,y)
\le H(x_{j-1},x_j),
$$

a contradiction. Starting at its first new edge and applying the same argument at each successive position shows that its final edge is new. Hence

$$
R_f\setminus R_0\subseteq V\times T.
$$

**II. Equivalence of Target Diagonals and Acyclicity**

If $R_f^+$ has a diagonal, there is a nonempty closed walk of $R_f$ pairs $(y_0,y_1),\ldots,(y_{m-1},y_m)$, with $y_m=y_0$. Since $R_0$ has acyclic closure, some pair $(y_{j-1},y_j)$ is outside $R_0$. By localization $y_j\in T$. Rotating the same list of pairs gives a nonempty return walk at $y_j$, so $(y_j,y_j)\in R_f^+$. Conversely a target diagonal is already a diagonal in the full closure. This proves

$$
R_f^+\cap\{(x,x):x\in V\}=\varnothing
\quad\Longleftrightarrow\quad
R_f^+\cap\{(x,x):x\in T\}=\varnothing .
$$

Let $R_m$ be the relation just after merge. Every final witness uses edges of the merged graph with identical heights, giving $R_f\subseteq R_m$ and therefore $R_f^+\subseteq R_m^+$. The pre-deletion target test implies the final one.

**III. The Two Old Sinks**

For the sequential diamond the added edges are $(u,v)$ and $(x,w)$ with four distinct endpoints (**Sequential Constructor Diamond** <Ref id="2.4.6" label="§2.4.6" />). They cannot occur consecutively, since their sources $\{u,x\}$ are disjoint from their targets $\{v,w\}$. By Section I every new witness therefore has exactly one new edge, at its end. If $v,w$ are sinks in $R_0$, localization and irreflexivity give

$$
R_f\cap(\{v\}\times V)\subseteq\{(v,w)\},
\qquad
R_f\cap(\{w\}\times V)\subseteq\{(w,v)\}.
$$

A witness of $(v,w)$ would end with $(x,w)$. Its prefix from $v$ to $x$ uses old edges and has at least two edges, since $(v,x)\notin E$. It would give $(v,x)\in R_0$, contradicting the sink condition. Thus $v$ remains a sink and any arrow from $w$ ends at $v$. Neither target admits a nonempty return walk. Section II gives acyclicity of the full relation.

Q.E.D.

### 2.7.8.2 Type-Theoretic Validation via Lean 4 Core {#2.7.8.2}

:::note[**Lean 4 Encoding of Batch Causal Preservation via Target-Diagonal Closure and Dominance**]
:::

Type-theoretic certification of the batch causal preservation and target-diagonal screening established in **Batch Causal Preservation under Dominance** <Ref id="2.7.8" label="§2.7.8" /> proceeds via the following verification strategy:

1.  **Model:** Synchronous chord batch merges, retained subgraphs under deletion, target-height dominance hypotheses, and mediated reachability closures represent concurrent batch admission.
2.  **Certified Claims:** The module certifies that every newly created mediated witness terminates at a batch target, establishes the target-diagonal equivalence and pre-deletion target test, and certifies acyclicity for two old sinks and sequential diamonds in **Batch Causal Preservation under Dominance** <Ref id="2.7.8.1" label="§2.7.8.1" />.
3.  **Scope Boundary:** The target-diagonal equivalence assumes prior acyclicity of the input snapshot and target-height dominance of the admitted batch. Unbounded height inversions across concurrent batches lie outside these hypotheses.

```lean
import QBD.Ch02.L2_7_7_LoopErasureOfReverseWitnesses
import QBD.Ch02.L2_4_6_SequentialConstructorDiamond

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

end QBD.Ch02

#print axioms QBD.Ch02.new_mediated_witness_ends_at_target
#print axioms QBD.Ch02.target_diagonal_equivalence
#print axioms QBD.Ch02.pre_deletion_target_test
#print axioms QBD.Ch02.two_old_sinks_acyclic
#print axioms QBD.Ch02.sequential_diamond_acyclic
```

**Verification Summary:**

The machine-checked proofs establish that under prior acyclicity and target-height dominance, mediated acyclicity of a synchronous chord batch is equivalent to the target-diagonal test on the merged or pre-deletion graph, and holds automatically for two old sinks and sequential diamonds. Batches violating target-height dominance remain outside this certificate. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the batch-admission claims of **Batch Causal Preservation under Dominance** <Ref id="2.7.8" label="§2.7.8" />.

### 2.7.8.3 Commentary: Final Closure and Batch Admission {#2.7.8.3}

:::info[**Final Closure and Batch Admission**]
:::

Dominance constrains where a newly created witness can end. Every such witness enters the target set at its last edge, so any new directed cycle of mediated pairs passes through that set. The diagonal test still uses the full relation closure. It includes walks that move between the targets through vertices outside the target set.

The pre-deletion test is sufficient because deleting edges can only remove witnesses. The final test also permits cases where a deletion removes the sole witness for one of the cycle's mediated pairs. The five-vertex example exhibits this difference. The batch criterion applies under its dominance premises. The reference bounded guard evaluates proposals individually on the frozen graph. For two old sinks the extra overlap conditions provide an analytic sufficient case.

---

### 2.7.9 Lemma: First-Tick Causality on Graded Graphs {#2.7.9}

:::info[**First-Tick Causality on Graded Graphs via One-Tick Mediated Acyclicity on Uniform-Height Graded Inputs**]
:::

Let every old edge have height $h$ and raise a vertex grading by one, and let a batch of elementary return chords have height $h+1$. The mediated closure after the tick is acyclic.

### 2.7.9.1 Proof: First-Tick Causality on Graded Graphs {#2.7.9.1}

:::tip[**First-Tick Causality on Graded Graphs via Strict Decrease of Grading along Mediated Pairs**]
:::

**I. Height and Grading Changes**

An elementary chord closes a directed two-path in the frozen graph (**First-Tick Causality on Graded Graphs** <Ref id="2.7.9" label="§2.7.9" />) (**Axiom 2 Geometric Constructibility** <Ref id="2.3.1" label="§2.3.1" />).

Every candidate chord $u\to v$ closes a two-path $v\to w\to u$ and has at least one old incoming edge at $u$. Its source maximum is $h$, so its height is $h+1$. For the grading $d$,

$$
d(u)=d(w)+1=d(v)+2,\qquad d(v)-d(u)=-2.
$$

**II. Mediated Witness**

Every increasing witness of length at least two uses exactly the two heights $h<h+1$. Its first edge raises the grading by one and its second lowers it by two. Thus $aRb$ implies $d(b)=d(a)-1$ in the merged graph, and the same implication holds after deletions.

**III. Exclusion of Closure Diagonals**

A chain of $m\ge1$ mediated pairs from $a$ to $b$ has $d(b)=d(a)-m$. It cannot return to $a$. Hence the final $R^+$ is irreflexive.

Q.E.D.

### 2.7.9.2 Type-Theoretic Validation via Lean 4 Core {#2.7.9.2}

:::note[**Lean 4 Encoding of First-Tick Causality on Graded Graphs via Vertex-Potential Drop**]
:::

Type-theoretic certification of the first-tick causal acyclicity on graded graphs established in **First-Tick Causality on Graded Graphs** <Ref id="2.7.9" label="§2.7.9" /> proceeds via the following verification strategy:

1.  **Model:** Uniform-height initial snapshots equipped with a strict integer vertex grading, first-tick chord batches, and mediated edge chains represent graded first-tick evolution.
2.  **Certified Claims:** The module certifies that every mediated pair in the first-tick merged graph strictly drops the vertex grading by at least one, that mediated chains accumulate this drop, and that the resulting snapshot satisfies **Axiom 3 Acyclic Effective Causality** <Ref id="2.7.1" label="§2.7.1" /> in **First-Tick Causality on Graded Graphs** <Ref id="2.7.9.1" label="§2.7.9.1" />.
3.  **Scope Boundary:** First-tick acyclicity assumes uniform initial edge heights and a strict vertex grading on the input graph. Multi-tick evolution after heterogeneous heights develop requires the general batch-admission test.

```lean
import QBD.Ch02.L2_7_8_BatchCausalPreservation

namespace QBD.Ch02

variable {V : Type}

-- The graded first-tick inputs.
structure GradedFirstTick (old merged : RelTimestampedGraph V) (B : Edge V → Prop)
    (grade : V → Nat) (h : Nat) : Prop where
  oldEdge : ∀ a b, old.edges (a, b) → old.height (a, b) = h ∧ grade b = grade a + 1
  chord : ∀ u v, B (u, v) →
    merged.height (u, v) = h + 1 ∧ ∃ w, old.edges (v, w) ∧ old.edges (w, u)

-- Exact grading drop for every mediated pair in the merged snapshot.
/-- The only possible increasing witness uses exactly one old edge followed by one
return chord, so the total grading change is one up and two down. -/
theorem first_tick_pair_drops_one {old merged : RelTimestampedGraph V} {B : Edge V → Prop}
    {grade : V → Nat} {h : Nat} (merge : BatchMerge old merged B)
    (graded : GradedFirstTick old merged B grade h) {a b : V}
    (arrow : Mediated merged a b) : grade b + 1 = grade a := by
  have edgeProfile (e : Edge V) (present : merged.edges e) :
      (merged.height e = h ∧ grade e.2 = grade e.1 + 1) ∨
      (merged.height e = h + 1 ∧ grade e.1 = grade e.2 + 2) := by
    rcases (merge.edges e).mp present with existing | newChord
    · obtain ⟨height, up⟩ := graded.oldEdge e.1 e.2 existing
      exact Or.inl ⟨(merge.oldHeight e existing).trans height, up⟩
    · obtain ⟨height, w, first, second⟩ := graded.chord e.1 e.2 newChord
      have up₁ := (graded.oldEdge e.2 w first).2
      have up₂ := (graded.oldEdge w e.1 second).2
      exact Or.inr ⟨height, by omega⟩
  obtain ⟨path, length, directed, mono, _⟩ := arrow
  rcases path with _ | ⟨first, _ | ⟨second, rest⟩⟩
  · simp at length
  · simp at length
  · obtain ⟨firstActive, start, secondActive, join, tailPath⟩ := directed
    obtain ⟨firstLt, tailMono⟩ := List.pairwise_cons.mp mono
    have increases := firstLt second (by simp)
    have steps : (merged.height first = h ∧ grade first.2 = grade first.1 + 1) ∧
        (merged.height second = h + 1 ∧ grade second.1 = grade second.2 + 2) := by
      rcases edgeProfile first firstActive with before | before <;>
        rcases edgeProfile second secondActive with after | after
      · omega
      · exact ⟨before, after⟩
      · omega
      · omega
    cases rest with
    | nil =>
      have endpoint : second.2 = b := tailPath
      have up := steps.1.2
      have down := steps.2.2
      rw [start] at up
      rw [join, endpoint] at down
      omega
    | cons third rest =>
      have tooHigh := (List.pairwise_cons.mp tailMono).1 third (by simp)
      have secondHeight := steps.2.1
      rcases edgeProfile third tailPath.1 with profile | profile <;> omega

-- Exact grading loss along counted chains.
/-- Each step drops the grading by one, so a chain of m steps drops it by exactly m. -/
theorem graded_chain_drop {R : V → V → Prop} {grade : V → Nat}
    (drops : ∀ a b, R a b → grade b + 1 = grade a) {m : Nat} {a b : V}
    (chain : RelationChain R m a b) : grade b + m = grade a := by
  induction chain with
  | one edge => exact drops _ _ edge
  | cons edge _ ih => have drop := drops _ _ edge; omega

-- Graded first-tick acyclicity before and after arbitrary deletion.
/-- Both relations drop the grading by one per witnessed step. A positive-length
chain has a positive grading loss, which excludes both closure diagonals. -/
theorem graded_first_tick_acyclic {old merged final : RelTimestampedGraph V} {B : Edge V → Prop}
    {grade : V → Nat} {h : Nat} (merge : BatchMerge old merged B)
    (graded : GradedFirstTick old merged B grade h)
    (retained : RetainedSubgraph merged final) :
    (∀ a b, Mediated final a b → grade b + 1 = grade a) ∧
    (∀ m a b, RelationChain (Mediated merged) m a b → grade b + m = grade a) ∧
    (∀ m a b, RelationChain (Mediated final) m a b → grade b + m = grade a) ∧
    (∀ a, ¬ Reachable (Mediated merged) a a) ∧ (∀ a, ¬ Reachable (Mediated final) a a) := by
  have mergedDrop (a b : V) := @first_tick_pair_drops_one V old merged B grade h merge graded a b
  have finalDrop (a b : V) (arrow : Mediated final a b) : grade b + 1 = grade a :=
    mergedDrop a b ((deletion_mediated_inclusion retained).1 a b arrow)
  have acyclic {R : V → V → Prop} (drops : ∀ a b, R a b → grade b + 1 = grade a)
      (a : V) (loop : Reachable R a a) : False := by
    obtain ⟨m, chain⟩ := loop.toChain
    have positive : 0 < m := by cases chain <;> omega
    have drop := graded_chain_drop drops chain
    omega
  exact ⟨finalDrop, fun _ _ _ => graded_chain_drop mergedDrop, fun _ _ _ => graded_chain_drop finalDrop,
    acyclic mergedDrop, acyclic finalDrop⟩

end QBD.Ch02

#print axioms QBD.Ch02.first_tick_pair_drops_one
#print axioms QBD.Ch02.graded_chain_drop
#print axioms QBD.Ch02.graded_first_tick_acyclic
```

**Verification Summary:**

The machine-checked proofs confirm that on a uniform-height graded graph, every first-tick mediated pair strictly decreases the vertex grading, forcing global acyclicity of mediated effective influence across the entire first-tick chord batch. Subsequent ticks with non-uniform heights remain outside this graded first-tick module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the graded-causality claims of **First-Tick Causality on Graded Graphs** <Ref id="2.7.9" label="§2.7.9" />.

### 2.7.9.3 Commentary: Scope of the Grading Hypothesis {#2.7.9.3}

:::info[**Scope of the Grading Hypothesis**]
:::

An outward tree carries a grading given by root depth. Its old edges increase depth by one, so a return chord across two such edges decreases depth by two. Uniform old heights and the constructor height rule force any mediated witness after the merge to consist of exactly one old edge followed by one new chord.

Uniform height without a grading can give a different result. The directed six-cycle has no grading that increases by one around the whole perimeter. Its six admitted return chords create mediated arrows around a cycle. This fixture distinguishes the first-tick theorem for graded inputs from the general batch criterion and from later ticks with nonuniform active heights. Edge deletion preserves the grading decrease of every surviving witness.

---

### 2.7.10 Proof: Causal Admission of Chord Batches {#2.7.10}

:::tip[**Assembly of the Admission Criterion via Target Closure and Witness Comparison**]
:::

**I. Occurrence Order and Limits of Observation**

Number the butterfly edges $e_1,\ldots,e_6$ in their displayed order (**Independence of Axiom 3** <Ref id="2.7.6" label="§2.7.6" />). Assign births in that order. The first source has no incoming edge, so its birth height is $1+\max\{0\}=1$. For each $i\ge2$, $e_{i-1}$ enters the source of $e_i$, and every earlier height is at most $i-1$. The source-maximum rule yields $h(e_i)=1+(i-1)=i$. Strict increase along each dependency chain yields irreflexivity of $D^+$ (**Exact Poset Invariance** <Ref id="2.7.5" label="§2.7.5" />). The same butterfly satisfies the local geometric predicates and has $A R D$ and $D R A$, which yield $(A,A)\in R^+$.

For any $r\ge1$, the open perimeter $P$ and the closed perimeter $C$ have identical rooted radius-$r$ induced balls, whereas $R_P^+$ is irreflexive and $R_C^+$ has a diagonal (**Finite-Radius Indistinguishability** <Ref id="2.7.3" label="§2.7.3" />). A decision determined by the rooted ball would assign the same value to $P$ and $C$, which have different acyclicity values.

**II. Localization of Batch Diagonals**

Height dominance yields $R_f\setminus R_0\subseteq V\times T$ (**Batch Causal Preservation under Dominance** <Ref id="2.7.8" label="§2.7.8" />). For any $(a,a)\in R_f^+$, a nonempty closed chain of $R_f$ pairs contains a pair outside $R_0$, since otherwise $(a,a)\in R_0^+$. Its endpoint $t$ belongs to $T$, and rotating the chain to begin at $t$ yields $(t,t)\in R_f^+$. Conversely, a target diagonal is a diagonal of $R_f^+$.

For the graded first tick, uniform old heights imply $R_0=\varnothing$, and $h+1>h$ yields dominance. Each final mediated pair decreases the grading by one (**First-Tick Causality on Graded Graphs** <Ref id="2.7.9" label="§2.7.9" />). A closed chain of $m\ge1$ pairs at any target $t$ would imply $d(t)=d(t)-m$, so the target test yields irreflexivity.

**III. Equivalence and Miss Probability for Bounded Witness Tests**

For a candidate chord with source $u$, target $v$, and height $h$, let $S_L$ denote the event of a qualifying simple reverse path of length at most $L$ and let $W_L$ denote the event of a qualifying reverse walk at the same cutoff. Every simple path is a walk, so $S_L\subseteq W_L$, and loop erasure with $v\ne u$ and $(v,u)\notin E$ implies $W_L\subseteq S_L$ (**Loop Erasure of Reverse Witnesses** <Ref id="2.7.7" label="§2.7.7" />). The inclusions also hold without a cutoff, since each witness has finite length. Thus $W_\infty\setminus W_L=S_\infty\setminus S_L$, and the unions of these miss events over the candidates are equal. Under the elementary candidate, degree, and conditional comparison hypotheses the one-tick simple-path miss bound is $18N(2p)^{L_{\mathrm{cut}}}/(1-2p)$, which bounds the same walk-miss event (**Bounded Reverse-Witness Misses** <Ref id="2.7.4" label="§2.7.4" />).

Q.E.D.

### 2.7.10.1 Type-Theoretic Validation via Lean 4 Core {#2.7.10.1}

:::note[**Lean 4 Encoding of Causal Admission of Chord Batches via Modular Enforcement Assembly**]
:::

Type-theoretic certification of the global causal enforcement and batch admission established in **Causal Admission of Chord Batches** <Ref id="2.7.2" label="§2.7.2" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports all seven certified Chapter 2 horizon-indistinguishability, bounded-miss, poset-invariance, Axiom-3-independence, loop-erasure, batch-preservation, and graded-first-tick modules.
2.  **Certified Claims:** The module certifies that **Axiom 3 Acyclic Effective Causality** <Ref id="2.7.1" label="§2.7.1" /> defines a strict partial order on mediated closure and assembles horizon blindness, finite rational miss bounds, creation-ledger poset invariance, Axiom-3 independence, walk loop erasure, target-diagonal batch equivalence, and graded first-tick acyclicity in **Causal Admission of Chord Batches** <Ref id="2.7.10" label="§2.7.10" />.
3.  **Scope Boundary:** Batch target-diagonal equivalence assumes prior acyclicity and target-height dominance, first-tick acyclicity assumes uniform initial heights and a vertex grading, and the probabilistic miss bound operates over finite rational event weights rather than real-valued asymptotics.

```lean
import QBD.Ch02.L2_7_3_FiniteRadiusIndistinguishability
import QBD.Ch02.L2_7_4_BoundedReverseWitnessMisses
import QBD.Ch02.L2_7_5_ExactPosetInvariance
import QBD.Ch02.L2_7_6_IndependenceOfAxiom3
import QBD.Ch02.L2_7_7_LoopErasureOfReverseWitnesses
import QBD.Ch02.L2_7_8_BatchCausalPreservation
import QBD.Ch02.L2_7_9_FirstTickCausalityOnGradedGraphs

namespace QBD.Ch02

/-- Axiom 3 makes the nonempty mediated closure a strict partial order. -/
theorem acyclic_effective_causality_strict_order {V : Type u} {G : RelTimestampedGraph V}
    (acyclic : AcyclicEffectiveCausality G) :
    (∀ a b c, Reachable (Mediated G) a b → Reachable (Mediated G) b c → Reachable (Mediated G) a c) ∧
    (∀ a, ¬ Reachable (Mediated G) a a) ∧
    (∀ a b, Reachable (Mediated G) a b → ¬ Reachable (Mediated G) b a) :=
  ⟨fun _ _ _ => Reachable.trans, acyclic, fun a _ ab ba => acyclic a (ab.trans ba)⟩

/-- The exact tests and the bounded-search conclusions of §2.7.2. -/
structure CausalAdmissionGuarantees : Prop where
  targetTest : ∀ {V : Type} {old merged final : RelTimestampedGraph V} {B : Edge V → Prop},
    BatchMerge old merged B → RetainedSubgraph merged final → Dominates old merged B →
    AcyclicEffectiveCausality old →
    (AcyclicEffectiveCausality final ↔ ∀ t, Target B t → ¬ Reachable (Mediated final) t t)
  gradedFirstTick : ∀ {V : Type} {old merged final : RelTimestampedGraph V} {B : Edge V → Prop}
    {grade : V → Nat} {h : Nat}, BatchMerge old merged B → GradedFirstTick old merged B grade h →
    RetainedSubgraph merged final → AcyclicEffectiveCausality merged ∧ AcyclicEffectiveCausality final
  occurrenceOrder : ∀ {Ω : Type} {birth : Ω → Nat} {D : Ω → Ω → Prop} {height : Ω → Nat},
    CausalBirthRules birth D → SourceMaximumHeight birth D height → Ch01.HistoryMonotonicity birth D height
  localIndependence : ∃ G : FinTimestampedGraph 5, SatisfiesAxiom1 G ∧ SatisfiesStaticAxiom2 G ∧
    SatisfiesConstructiveAxiom2 G ∧ ¬ SatisfiesAxiom3 G
  radiusIndistinguishability : ∀ r, 1 ≤ r →
    ∃ (closed opened : RelTimestampedGraph (Fin (2 * r + 4))) (root : Fin (2 * r + 4)),
      SameRootedBall closed opened root r ∧ AcyclicEffectiveCausality opened ∧
      Reachable (Mediated closed) root root
  witnessEquivalence : ∀ {V : Type} [DecidableEq V] (G : RelTimestampedGraph V) (v u : V),
    v ≠ u → ¬ G.edges (v, u) → ∀ L h,
    ((∃ bound path, IsReverseWalk G bound h v u path) ∧ ¬ (∃ path, IsReverseWalk G L h v u path)) ↔
    ((∃ bound path, IsReversePath G bound h v u path) ∧ ¬ (∃ path, IsReversePath G L h v u path))
  missBound : ∀ (N sites terms : Nat) (p miss : Rat), 0 < p → p < 1 / 4 →
    ∀ (weights : Nat → Nat → List Rat), sites ≤ 6 * N →
    (∀ s j, s < sites → j < terms → (weights s j).length ≤ 3 * 2 ^ (reverseWitnessCutoff N + j)) →
    (∀ s j, s < sites → j < terms → ∀ w ∈ weights s j, w ≤ p ^ (reverseWitnessCutoff N + j)) →
    miss ≤ rationalPrefixSum (fun s => rationalPrefixSum (fun j => (weights s j).sum) terms) sites →
    miss ≤ reverseWitnessMissBound N p

theorem causal_admission_of_chord_batches : CausalAdmissionGuarantees := by
  refine ⟨@target_diagonal_equivalence, ?_, @source_maximum_poset_invariance,
    axiom3_independent_of_local_axioms, finite_radius_indistinguishability,
    @reverse_witness_miss_equivalence, bounded_reverse_witness_misses⟩
  intro V old merged final B grade h merge graded retained
  exact (graded_first_tick_acyclic merge graded retained).2.2.2

end QBD.Ch02

#print axioms QBD.Ch02.acyclic_effective_causality_strict_order
#print axioms QBD.Ch02.causal_admission_of_chord_batches
```

**Verification Summary:**

The machine-checked proofs certify that acyclic effective causality yields a strict partial order and assemble all seven per-lemma enforcement, screening, invariance, and batch-admission certificates into a single closed theorem. Real-valued asymptotic limits and batches violating target-height dominance remain outside this discrete Core assembly. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the assembled claims of **Causal Admission of Chord Batches** <Ref id="2.7.10" label="§2.7.10" />.

---

### 2.7.11 Example: Target Diagonals in a Five-Vertex Batch {#2.7.11}

:::tip[**Calculation of Mediated Closure Before and After Deletion**]
:::

**I. Old Snapshot and Dominance**

The label above each arrow is its height. The old edges and two new chords are

$$
\begin{aligned}
E_0&=\{v\xrightarrow{0}w,\ w\xrightarrow{0}u,\ u\xrightarrow{0}x,\ v\xrightarrow{0}z,\ z\xrightarrow{1}x\},\\
B&=\{u\xrightarrow{1}v,\ x\xrightarrow{2}w\}.
\end{aligned}
$$

An increasing old path of length at least two must end with the sole height-$1$ edge $z\to x$. The only incoming edge at $z$ is $v\to z$, so $R_0=\{(v,x)\}$ and $R_0^+$ has no diagonal. The path $v\to w\to u$ supplies the return chord $u\to v$, whose height is $0+1=1$ from the sole incoming edge $w\to u$. The path $w\to u\to x$ supplies $x\to w$, whose height is $\max(0,1)+1=2$ from $u\to x$ and $z\to x$. The old outgoing heights at $v$ are $0,0$, and the only old outgoing height at $w$ is $0$. Thus the chord heights $1$ at target $v$ and $2$ at target $w$ satisfy dominance on $T=\{v,w\}$.

**II. Closure after Merge**

The second edge of any increasing two-edge witness has positive height. The only such edges are $z\to x$, $u\to v$, and $x\to w$. Matching each of these with every lower incoming edge at its source gives

$$
v\xrightarrow{0}z\xrightarrow{1}x,\qquad
w\xrightarrow{0}u\xrightarrow{1}v,\qquad
u\xrightarrow{0}x\xrightarrow{2}w,\qquad
z\xrightarrow{1}x\xrightarrow{2}w.
$$

Neither path ending at height $2$ can extend. The path ending at $v$ has only height-$0$ outgoing edges. The path ending at $x$ extends along $x\xrightarrow{2}w$, so the only longer witness is $v\xrightarrow{0}z\xrightarrow{1}x\xrightarrow{2}w$. Hence

$$
R_m=\{(v,x),(w,v),(u,w),(z,w),(v,w)\},\qquad
v R_m w R_m v,\qquad w R_m v R_m w.
$$

The target diagonal set is $\{v,w\}$.

**III. Closure after Deletion**

Deleting $z\to x$ removes the witnesses for $(v,x)$, $(z,w)$, and $(v,w)$, leaving $R_f=\{(w,v),(u,w)\}$. The sole two-pair chain is $u R_f w R_f v$, and $v$ has no outgoing pair, so

$$
R_f^+=\{(w,v),(u,w),(u,v)\}.
$$

The final target diagonal set is empty. The batch fails the pre-deletion check and satisfies the final-state test (**Batch Causal Preservation under Dominance** <Ref id="2.7.8" label="§2.7.8" />). The same graph is checked computationally in **Target Closure Verification** <Ref id="2.7.14" label="§2.7.14" />.

---

### 2.7.12 Example: Conditional Distributed Rollback Cost {#2.7.12}

:::tip[**Calculation of Coordination and Memory Reset Costs in a Specified Repair Model**]
:::

Let $D_G(C)=\max_{u,v\in V(C)}d_G(u,v)$ denote the diameter of the vertices of a perimeter $C$, measured in the ambient undirected support. Suppose a repair must transmit a message between vertices $u_*,v_*\in V(C)$ attaining this distance, at a cost of at least $\epsilon_{\mathrm{hop}}>0$ per hop. Suppose also that repair requires a cyclic isothermal reset of at least $b$ independent, unbiased bits whose values are unavailable in retained side information. The Landauer work cost is at least $k_BT_{\mathrm{bath}}\log 2$ per such bit <Cite id="A.20" label="(Bennett, 1982)" /> <Cite id="A.80" label="(Landauer, 1961)" />.

Let $n_{\mathrm{hop}}$ denote the number of hops in the required route and $n_{\mathrm{bit}}$ the number of such bits reset. The distance and reset premises yield $n_{\mathrm{hop}}\ge d_G(u_*,v_*)=D_G(C)$ and $n_{\mathrm{bit}}\ge b$. With additive costs,

$$
\begin{aligned}
W_{\mathrm{repair}}
&\ge\epsilon_{\mathrm{hop}}n_{\mathrm{hop}}+k_BT_{\mathrm{bath}}\log(2)n_{\mathrm{bit}}\\
&\ge\epsilon_{\mathrm{hop}}D_G(C)+b k_BT_{\mathrm{bath}}\log 2.
\end{aligned}
$$

Retaining a rollback record can preserve information about the active changes (**Edge Deletion Task** <Ref id="1.5.3" label="§1.5.3" />), so the premise on erased bits depends on the repair protocol.

---

### 2.7.13 Calculation: Verification of the Bounded Reverse-Path Guard {#2.7.13}

:::note[**Verification of Candidate Rejection by an Increasing Reverse Witness**]
:::

Verification of the witness conditions (**Loop Erasure of Reverse Witnesses** <Ref id="2.7.7.1" label="§2.7.7.1" />) for the frozen-snapshot guard (**Acyclic Effective Causality** <Ref id="2.7.1" label="§2.7.1" />) is based on the following protocols:

1.  **Equal Heights:** Test the return chord with a two-edge reverse path of equal heights.
2.  **Increasing Heights:** Raise the second path height and the candidate height, then repeat the check.
3.  **Acceptance Metric:** Compare the guard decision across both fixtures to verify rejection only when an increasing reverse witness exists.

```python
from math import log2

import networkx as nx


def pre_check_aec(graph, source, target, candidate_height):
    """Check a bounded reverse witness for an absent return chord."""
    cutoff = int(log2(len(graph))) + 3 if len(graph) > 1 else 1
    for path in nx.all_simple_paths(graph, target, source, cutoff=cutoff):
        heights = [graph[a][b]["H"] for a, b in zip(path, path[1:])]
        if (len(heights) >= 2 and heights[-1] < candidate_height
                and all(a < b for a, b in zip(heights, heights[1:]))):
            return False
    return True


snapshot = nx.DiGraph()
snapshot.add_weighted_edges_from([(0, 1, 0), (1, 2, 0)], weight="H")
assert pre_check_aec(snapshot, 2, 0, 1)
snapshot[1][2]["H"] = 1
assert not pre_check_aec(snapshot, 2, 0, 2)
print("Equal-height path admitted; strictly increasing reverse witness rejected.")
```

**Simulation Results:**

```text
Equal-height path admitted; strictly increasing reverse witness rejected.
```

**Conclusion:**

The guard admits the equal-height case and rejects the case with an increasing reverse witness below the candidate height. The numerical results validate the derivation in the Proof.

---

### 2.7.14 Calculation: Target Closure Verification {#2.7.14}

:::note[**Target Diagonals before and after Deletion via Exact Evaluation of Mediated Closure for an Explicit Batch**]
:::

Verification of the target-diagonal test on the explicit batch (**Batch Causal Preservation under Dominance** <Ref id="2.7.8.1" label="§2.7.8.1" />) (**Effective Influence** <Ref id="2.6.2" label="§2.6.2" />) is based on the following protocols:

1.  **Input:** Construct the timestamped five-vertex graph and its two dominant chords.
2.  **Closure:** Compute simple increasing witnesses and take their full transitive closure.
3.  **Deletion:** Remove the specified old edge and recompute the target diagonals.

```python
import networkx as nx


def mediated_relation(graph):
    relation = nx.DiGraph()
    relation.add_nodes_from(graph)
    for start in graph:
        for end in graph:
            if start == end:
                continue
            for path in nx.all_simple_paths(graph, start, end):
                heights = [graph[a][b]["height"] for a, b in zip(path, path[1:])]
                if len(heights) >= 2 and all(a < b for a, b in zip(heights, heights[1:])):
                    relation.add_edge(start, end)
                    break
    return relation


def timestamped(edges):
    graph = nx.DiGraph()
    graph.add_weighted_edges_from(edges, weight="height")
    return graph


old = timestamped([("v", "w", 0), ("w", "u", 0), ("u", "x", 0),
                   ("v", "z", 0), ("z", "x", 1)])
chords = [("u", "v", 1), ("x", "w", 2)]
assert nx.is_directed_acyclic_graph(mediated_relation(old))
for _, target, height in chords:
    assert all(height >= data["height"] for _, _, data in old.out_edges(target, data=True))
merged = old.copy()
merged.add_weighted_edges_from(chords, weight="height")
final = merged.copy()
final.remove_edge("z", "x")
for name, graph, expected in [("merge", merged, ["v", "w"]), ("final", final, [])]:
    closure = nx.transitive_closure(mediated_relation(graph))
    diagonal = [target for target in ("v", "w") if closure.has_edge(target, target)]
    assert diagonal == expected
    assert nx.is_directed_acyclic_graph(mediated_relation(graph)) == (not diagonal)
    print(f"{name} target diagonals: {diagonal}")
```

**Simulation Results:**

```text
merge target diagonals: ['v', 'w']
final target diagonals: []
```

**Conclusion:**

The merged example has two target diagonals and the specified deletion removes both. This confirms the pre-deletion and final-state distinction in the fixture.

---

### 2.7.15 Calculation: First-Tick Grading Verification {#2.7.15}

:::note[**Graded Inputs and Uniform-Height Cycle via Finite Grading Check and Six-Cycle Counterexample**]
:::

Verification of grading decrease and the six-cycle counterexample (**First-Tick Causality on Graded Graphs** <Ref id="2.7.9.1" label="§2.7.9.1" />) (**Effective Influence** <Ref id="2.6.2" label="§2.6.2" />) is based on the following protocols:

1.  **Graded Input:** Construct the outward tree and enumerate every retained subset of its closing chords.
2.  **Mediated Pairs:** Check that every mediated pair lowers the fixed grading by one.
3.  **Ungraded Input:** Compute the relation after all six closing chords on a uniform-height cycle.

```python
import networkx as nx


def mediated_relation(graph):
    relation = nx.DiGraph()
    relation.add_nodes_from(graph)
    for start in graph:
        for end in graph:
            if start == end:
                continue
            for path in nx.all_simple_paths(graph, start, end):
                heights = [graph[a][b]["height"] for a, b in zip(path, path[1:])]
                if len(heights) >= 2 and all(a < b for a, b in zip(heights, heights[1:])):
                    relation.add_edge(start, end)
                    break
    return relation


def timestamped(edges):
    graph = nx.DiGraph()
    graph.add_weighted_edges_from(edges, weight="height")
    return graph


from itertools import combinations


old = timestamped([(0, 1, 0), (0, 2, 0), (1, 3, 0), (1, 4, 0),
                   (2, 5, 0), (2, 6, 0), (3, 7, 0)])
depth = nx.single_source_shortest_path_length(old, 0)
chords = [(u, v, 1) for v in old for w in old[v] for u in old[w]]
count = 0
for size in range(len(chords) + 1):
    for batch in combinations(chords, size):
        graph = old.copy()
        graph.add_weighted_edges_from(batch, weight="height")
        relation = mediated_relation(graph)
        assert all(depth[b] == depth[a] - 1 for a, b in relation.edges)
        assert nx.is_directed_acyclic_graph(relation)
        count += 1
print(f"Outward-tree batches checked: {count}")

cycle = timestamped((i, (i + 1) % 6, 0) for i in range(6))
cycle.add_weighted_edges_from((((i + 2) % 6, i, 1) for i in range(6)), weight="height")
relation = mediated_relation(cycle)
assert set(relation.edges) == {(i, (i - 1) % 6) for i in range(6)}
assert not nx.is_directed_acyclic_graph(relation)
print(f"Six-cycle mediated pairs: {sorted(relation.edges)}")
```

**Simulation Results:**

```text
Outward-tree batches checked: 32
Six-cycle mediated pairs: [(0, 5), (1, 0), (2, 1), (3, 2), (4, 3), (5, 4)]
```

**Conclusion:**

All tested graded batches satisfy the one-step decrease, and the six-cycle gives a cyclic relation. The outputs confirm the grading distinction on these finite inputs.

---

### 2.7.Z Implications and Synthesis {#2.7.Z}

:::note[**Causal Admission**]
:::

The bounded reverse-path guard checks a frozen proposal (**Acyclic Effective Causality** <Ref id="2.7.1" label="§2.7.1" />). Its witness estimate uses a conditional extension law (**Bounded Reverse-Witness Misses** <Ref id="2.7.4" label="§2.7.4" />).

Full batch closure has a separate target-diagonal test under dominance (**Batch Causal Preservation under Dominance** <Ref id="2.7.8" label="§2.7.8" />). On uniform-height graded inputs, depth decrease gives first-tick acyclicity (**First-Tick Causality on Graded Graphs** <Ref id="2.7.9" label="§2.7.9" />).

Any approximate acyclicity behavior in the operational simulator therefore arises purely from two classical algorithmic approximations. First, reverse-witness searches truncate at $L_{\mathrm{cut}} = \lfloor \log_2 N \rfloor + 3$, whose missed-witness estimate assumes fixed degree $\le 3$ and uniform conditional comparison probability $p < 1/4$ (**Bounded Reverse-Witness Misses** <Ref id="2.7.4" label="§2.7.4" />). Second, single-edge frozen snapshot checking omits post-merge target-diagonal closure (**Batch Causal Preservation under Dominance** <Ref id="2.7.8" label="§2.7.8" />). These simulator truncations do not reflect an omitted quantum error-correcting code (diagonal occupancy checks in Chapter 3 are classical constraint readouts, distinct from Chapter 10 QECC recovery), and immutable occurrence dependencies ($D^+$, **Exact Poset Invariance** <Ref id="2.7.5" label="§2.7.5" />) remain unconditionally acyclic.

The rollback example uses the stated ambient coordination and erasure premises. The constructor can implement candidate checks locally, while a global batch requirement depends on the scope of the evolution rule.

---

## 2.8 Formal Synthesis {#2.8}

:::note[**End of Chapter 2**]
:::

The three axioms forge the substrate's unyielding frame, erecting a rigid skeleton upon which the fabric of reality can be braided. The **Causal Primitive** acts as a ratchet, directing influence without reversal and sharpening the arrow of time. **Geometric Constructibility** mandates the tiling of the vacuum with $3$-cycle quanta, ensuring space is woven from fundamental areas. Finally, **Acyclic Effective Causality** projects these local rules into a global order, preventing the universe from trapping itself in the paradox of closed loops.

This triad delimits the boundaries of the possible. The countermodels prove that each axiom serves as a unique load-bearing pillar of the theory, independent and necessary. Furthermore, the mechanism of **Decomposition** ensures that complex tangles dissolve into simplices, enforcing an inexorable drive toward geometric simplicity. Physically, the graph now accretes as a directed lattice, where every cycle resolves to a quantum of area and every edge preserves the integrity of history.

But a set of rules is not a universe: laws require a jurisdiction. Possessing the constraints but lacking the initial state, the investigation must now determine the specific configuration of the graph at $t_L=0$ that satisfies these strictures while maximizing potential. This leads us to **Chapter 3**, where the unique topology of the vacuum is derived.

---

### Table of Symbols

| Symbol | Description | Context / First Used |
| :--- | :--- | :--- |
| $(u, v)$ | The Directed Causal Link (Atomic relation $u \to v$) | [§2.1.1](/monograph/rules/axioms/2.1/#2.1.1) |
| $\implies$ | Logical implication | [§2.2.1](/monograph/rules/axioms/2.2/#2.2.1) |
| $\forall$ | Universal quantifier ("for all") | [§2.2.1](/monograph/rules/axioms/2.2/#2.2.1) |
| $\Omega(G)$ | Cardinality of the set of Simple Paths | [§2.2.3](/monograph/rules/axioms/2.2/#2.2.3) |
| $S(G)$ | Logarithmic path entropy $k_B \log \Omega(G)$ | [§2.2.3.1](/monograph/rules/axioms/2.2/#2.2.3.1) |
| $k_B$ | Boltzmann Constant | [§2.2.3.1](/monograph/rules/axioms/2.2/#2.2.3.1) |
| $\operatorname{PUC}(G; v, w, u)$ | Candidate-relative Principle of Unique Causality predicate | [§2.3.1](/monograph/rules/axioms/2.3/#2.3.1) |
| $\gamma$ | Geometric Quantum (Directed 3-Cycle) | [§2.3.3](/monograph/rules/axioms/2.3/#2.3.3) |
| $L_{min}$ | Minimum length of a simple directed cycle ($=3$) | [§2.3.3.1](/monograph/rules/axioms/2.3/#2.3.3.1) |
| $\Pi_{\ell \le 2}(v, u)$ | Set of Simple Directed Paths from $v$ to $u$ with length $\le 2$ | [§2.3.4](/monograph/rules/axioms/2.3/#2.3.4) |
| $\Phi(G)$ | Lexicographic Potential $(L_{\max}, N_{L_{\max}})$ | [§2.3.5](/monograph/rules/axioms/2.3/#2.3.5) |
| $L_{\max}$ | Length of the longest simple cycle in $G$ | [§2.3.5](/monograph/rules/axioms/2.3/#2.3.5) |
| $N_{L_{\max}}$ | Count of distinct cycles of length $L_{\max}$ | [§2.3.5](/monograph/rules/axioms/2.3/#2.3.5) |
| $C, C_k$ | A Simple Directed Cycle (of length $k$) | [§2.4.1](/monograph/rules/axioms/2.4/#2.4.1) |
| $uRv$ | Mediated influence from $u$ to $v$ via a strictly increasing simple directed path | [§2.6.2](/monograph/rules/axioms/2.6/#2.6.2) |
| $R_\le$ | Mediated influence under nondecreasing path timestamps | [§2.6.3](/monograph/rules/axioms/2.6/#2.6.3) |
| $G_{\mathrm{space}}, G_{\mathrm{event}}$ | Oriented spatial state graph and chronological event order graph | [§2.6.6](/monograph/rules/axioms/2.6/#2.6.6) |
| $\prec$ | Strict event-precedence relation on $G_{\mathrm{event}}$ | [§2.6.6](/monograph/rules/axioms/2.6/#2.6.6) |
| $\neg$ | Logical negation | [§2.7.1](/monograph/rules/axioms/2.7/#2.7.1) |
| $R^+$ | Strict partial order transitive closure of $R$ | [§2.7.1](/monograph/rules/axioms/2.7/#2.7.1) |
| $D_G(C)$ | Ambient graph diameter of the perimeter's vertices | [§2.7.12](/monograph/rules/axioms/2.7/#2.7.12) |
| $W_{\mathrm{repair}}$ | Thermodynamic lower-bound work cost for distributed cycle repair | [§2.7.12](/monograph/rules/axioms/2.7/#2.7.12) |
| $\epsilon_{\mathrm{hop}}$ | Minimum energy cost per coordination hop | [§2.7.12](/monograph/rules/axioms/2.7/#2.7.12) |
| $b$ | Minimum number of irreversibly erased bits in cycle repair | [§2.7.12](/monograph/rules/axioms/2.7/#2.7.12) |
| $T_{\mathrm{bath}}$ | Landauer thermal bath temperature | [§2.7.12](/monograph/rules/axioms/2.7/#2.7.12) |
| $r_{\mathrm{obs}}$ | Local observation radius of rooted graph neighborhoods | [§2.7.3](/monograph/rules/axioms/2.7/#2.7.3) |
| $B_C(0, r_{\mathrm{obs}})$ | Rooted ball of radius $r_{\mathrm{obs}}$ around vertex $0$ in $C$ | [§2.7.3.1](/monograph/rules/axioms/2.7/#2.7.3.1) |
| $L_{\mathrm{cut}}$ | Logarithmic cutoff depth for bounded reverse-witness search | [§2.7.4](/monograph/rules/axioms/2.7/#2.7.4) |
| $p$ | Conditional edge timestamp-comparison bound ($0 < p < 1/4$) | [§2.7.4](/monograph/rules/axioms/2.7/#2.7.4) |
| $q$ | Conditional reverse-path branching factor ($q = 2p$) | [§2.7.4.1](/monograph/rules/axioms/2.7/#2.7.4.1) |
| $\Omega_{\mathrm{occ}}$ | Set of immutable edge creation occurrences | [§2.7.5](/monograph/rules/axioms/2.7/#2.7.5) |

\newpage
# References

### 7. **Ambjørn, J., Jurkiewicz, J., & Loll, R. (2005).** {#A.7}
**"Reconstructing the Universe"**
    * **Link:** [https://arxiv.org/abs/hep-th/0505154](https://arxiv.org/abs/hep-th/0505154)


**Overview:**
Ambjorn, Jurkiewicz, and Loll demonstrate that a non-trivial four-dimensional classical spacetime can emerge from a non-perturbative path integral of causal triangulations. This approach, known as Causal Dynamical Triangulations (CDT), shows that imposing a strict distinction between space-like and time-like steps solves the historical problem of spatial collapse and ensures causality in the continuum limit.

**Relevance to QBD:**
This seminal work in discrete quantum gravity provides vital conceptual backing for the geometrogenesis proofs in QBD. In Chapter 11, we leverage Loll's insights to show how discrete causal structures avoid cosmological dimensional collapse. CDT's results set a precedent for how discrete, causally ordered structures can successfully yield continuous, high-dimensional geometries when the continuum limit is taken.

---

### 20. **Bennett, C. H. (1982).** {#A.20}
**"The thermodynamics of computation: a review"**
    * **Link:** [https://link.springer.com/article/10.1007/BF02084158](https://link.springer.com/article/10.1007/BF02084158)


**Overview:**
Bennett reviews the thermodynamics of computation, focusing on the relation between logical reversibility and physical dissipation. He clarifies Landauer's principle, proving that while logical operations themselves do not necessarily require energy dissipation, the erasure of information or the resetting of memory registers is always accompanied by a physical entropy increase.

**Relevance to QBD:**
Bennett's insights are foundational for the dynamical rewrite rules formulated in Chapter 4. The update engine behaves as a computational constructor that deletes and instantiates edges. The physical cost of these updates is governed by Bennett's thermodynamic limits, ensuring that information erasure at the graph level generates localized heat. This couples the computational activity of the universe directly to thermodynamic energy.

---

### 22. **Bollobás, B. (2001).** {#A.22}
**"Random Graphs (2nd ed.)"**
    * **Link:** [https://doi.org/10.1017/CBO9780511814068](https://doi.org/10.1017/CBO9780511814068)


**Overview:**
Bollobas presents a classic and detailed monograph on the theory of random graphs, focusing on the probabilistic methods used to study the properties of graphs generated by random processes. He covers connectivity, path lengths, chromatic numbers, and the threshold functions that govern the appearance of specific subgraphs.

**Relevance to QBD:**
This reference is integral to the random graph audits conducted in Chapter 5. To prove that the vacuum graph remains sparse and does not undergo runaway densification, we must analyze the threshold behavior of its local connections. Bollobas's probabilistic bounds provide the disciplined apparatus required to analyze the stability of the vacuum against runaway graph growth.

---

### 23. **Bombelli, L., Lee, J., Meyer, D., & Sorkin, R. D. (1987).** {#A.23}
**"Space-time as a causal set"**
    * **Link:** [https://journals.aps.org/prl/abstract/10.1103/PhysRevLett.59.521](https://journals.aps.org/prl/abstract/10.1103/PhysRevLett.59.521)


**Overview:**
Bombelli and his collaborators introduce the causal set approach to quantum gravity, postulating that spacetime is a discrete partially ordered set (poset) where the partial order represents causal relations. They show that discrete causal structure is sufficient to recover both the causal structure and the local volume of a smooth spacetime manifold.

**Relevance to QBD:**
This classic paper is the conceptual precursor to the Causal Graph substrate defined in Chapter 1. We adopt Sorkin's insight that causality is fundamental and volume is discrete. However, we expand this setting by adding relational graph connectivity, which allows the modeling of quantum state vector updates. This citation places QBD within the historical and physical lineage of discrete causality as the chief organizer of spacetime.

---

### 41. **Ehrig, H., Ehrig, K., Prange, U., & Taentzer, G. (2006).** {#A.41}
**"Fundamentals of Algebraic Graph Transformation"**
- *Monographs in Theoretical Computer Science. An EATCS Series, Springer*
    * **Link:** [https://doi.org/10.1007/3-540-31188-2](https://doi.org/10.1007/3-540-31188-2)


**Overview:**
Ehrig et al. formulate the foundational theory of algebraic graph transformation using category theory (adhesive and quasi-adhesive categories, double-pushout approach). They prove critical pair confluence and local Church-Rosser theorems for graph rewriting systems.

**Relevance to QBD:**
The double-pushout framework and graph confluence theorems are used in Chapter 2 to establish the confluence, causality, and causal consistency of local rewrite rules operating on the relational substrate.

---

### 44. **Erdős, P., & Rényi, A. (1960).** {#A.44}
**"On the evolution of random graphs"**
    * **Link:** [https://users.renyi.hu/~p_erdos/1960-10.pdf](https://users.renyi.hu/~p_erdos/1960-10.pdf)


**Overview:**
Erdos and Renyi present the foundational paper on the evolution of random graphs, introducing the classical probabilistic model where edges are added stochastically. They prove the existence of sharp phase transitions, specifically the sudden appearance of a unique giant component as the average vertex degree exceeds one.

**Relevance to QBD:**
This seminal work is the foundation for the geometrogenesis proofs in Chapter 11. We model the emergence of physical space as a phase transition in a random causal network. Erdos and Renyi's results supply the basis for this phase transition, showing that the vacuum graph stochastically transitions from a disjointed state to a unified, highly connected spacetime manifold.

---

### 57. **Gottesman, D. (1997).** {#A.57}
**"Stabilizer Codes and Quantum Error Correction"**
    * **Link:** [https://arxiv.org/abs/quant-ph/9705052](https://arxiv.org/abs/quant-ph/9705052)


**Overview:**
Gottesman introduces the stabilizer formalism, a powerful algebraic structure that simplifies the design and analysis of quantum error-correcting codes. By representing quantum codes in terms of their stabilizer groups, he provides the essential tools used to construct fault-tolerant quantum gates and correct arbitrary errors.

**Relevance to QBD:**
The stabilizer formalism is the leading tool used to protect the topological graph structures in QBD. In Chapter 10, we utilize Gottesman's formalism to define stabilizer operators on the vertices and edges of our tripartite braid configurations. This ensures that the logical information remains protected from local vacuum fluctuations, demonstrating that topological qubits are stable.

---

### 80. **Landauer, R. (1961).** {#A.80}
**"Irreversibility and heat generation in the computing process"**
- *IBM Journal of Research and Development, 5(3), 183–191.*
    * **Link:** [https://doi.org/10.1147/rd.53.0183](https://doi.org/10.1147/rd.53.0183)


**Overview:**
Landauer analyzes how logically irreversible operations in a computing device relate to entropy and heat generation.

**Relevance to QBD:**
Chapter 2 uses the reset bound for unbiased bits in a conditional rollback-cost example with cyclic isothermal reset and absent retained side information.

---

### 86. **Linial, N. (1992).** {#A.86}
**"Locality in distributed graph algorithms"**
- *SIAM Journal on Computing, 21(1), 193–201.*
    * **Link:** [https://doi.org/10.1137/0221015](https://doi.org/10.1137/0221015)


**Overview:**
Linial studies distributed graph algorithms in which a processor's accessible information after a fixed number of rounds comes from a bounded-radius neighborhood.

**Relevance to QBD:**
This provides context for the fixed-radius observation model in Chapter 2. The open-perimeter and closed-perimeter pair is the chapter's own construction for mediated acyclicity.

---

### 125. **Sorkin, R. D. (2005).** {#A.125}
**"Causal sets: Discrete gravity"**
- *In Lectures on Quantum Gravity (pp. 305-327). Springer*
    * **Link:** [https://arxiv.org/abs/gr-qc/0309009](https://arxiv.org/abs/gr-qc/0309009)


**Overview:**
Sorkin presents a comprehensive review of the causal set approach to quantum gravity, postulating that spacetime is fundamentally discrete and represented by a partially ordered set (poset) of events. He demonstrates that discrete causal relations are sufficient to recover the causal structure, topology, and volume of a continuous Lorentzian spacetime manifold.

**Relevance to QBD:**
Sorkin's causal set model is a core physical pillar for the discrete causal substrate defined in Chapter 1. We adopt his insight that causality is fundamental and volume is discrete. However, we expand his poset setting by adding relational graph connectivity, which is necessary to support quantum states. Sorkin's work underpins the physical basis for our discrete spacetime model.

---

### 143. **Wilson, K. G. (1974).** {#A.143}
**"Confinement of quarks"**
- *Physical Review D, 10(8), 2445–2459.*
    * **Link:** [https://doi.org/10.1103/PhysRevD.10.2445](https://doi.org/10.1103/PhysRevD.10.2445)


**Overview:**
Wilson formulates gauge theory on a lattice and uses observables formed from gauge transport around closed paths to study confinement.

**Relevance to QBD:**
Chapter 2 draws an analogy between a closed graph perimeter and the closed path underlying a Wilson loop. The gauge transport is additional structure.

---

### 149. **Wootters, W. K., & Zurek, W. H. (1982).** {#A.149}
**"A single quantum cannot be cloned"**
- *Nature, 299, 802–803.*
    * **Link:** [https://doi.org/10.1038/299802a0](https://doi.org/10.1038/299802a0)


**Overview:**
Wootters and Zurek show that linear quantum evolution precludes universal copying of arbitrary unknown quantum states.

**Relevance to QBD:**
Chapter 2 uses no-cloning as an analogy for the Principle of Unique Causality, which checks whether a proposed return chord has a unique supporting path in the frozen graph.