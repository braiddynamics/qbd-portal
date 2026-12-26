---
title: "Appendix B: Master List of Definitions & Theorems - Chapter 1"
sidebar_class_name: "theme-doc-sidebar-item-hidden"
---

This appendix serves as a centralized, rigorous catalog of the foundational mathematical postulates, definitions, axioms, lemmas, and theorems introduced in Chapter 1 of the Quantum Braid Dynamics (QBD) monograph.

---

### 1.1.6 Principle: Constrained Axiomatic Pluralism {#1.1.6}

:::info[**Constrained Axiomatic Pluralism ($\mathrm{CAP}$) and the Criteria of Methodological Warrant**]
:::

The coherentism defended here is primarily an account of **Tier 2 warrant** (*methodological justification*) rather than a general theory of mathematical truth. It does not claim that systemic coherence alone establishes the metaphysical truth of axioms under a single interpretation. Rather, coherence supplies comparative, defeasible warrant for adopting formal frameworks and may contribute to Tier 3 epistemic justification when supplemented by domain-appropriate constraints (such as empirical adequacy in physics).

**Criteria, Desiderata, and Domain Constraints**

Within $\mathfrak{D} = (\mathcal{L}, \mathcal{A}_{\mathrm{ax}}, \mathcal{I})$, comparative evaluation of a candidate axiomatic basis $\mathcal{A}_{\mathrm{ax}}$ is structured by three primary methodological criteria, two supporting considerations, and an independent external constraint for empirical domains:

1. **Rational Evidence of Consistency or Non-Triviality (Primary Threshold Criterion):** For classical deductive systems, consistency ($\mathcal{A}_{\mathrm{ax}} \nvdash \bot$) is an indispensable threshold condition, since an inconsistent classical theory proves every formula and collapses into triviality. Because Gödel's Second Incompleteness Theorem rules out internal consistency proofs for sufficiently strong effectively axiomatized theories, this threshold must be formulated epistemically as *rational confidence in consistency*, supported meta-systemically by relative consistency proofs, model constructions, proof-theoretic reductions, and sustained contradiction-free use. Extending the framework to non-classical and paraconsistent logics (where inconsistency need not entail explosion) naturally generalizes this threshold to *non-triviality* ($\exists \phi \in \mathrm{WFF}(\mathcal{L}),\, \mathcal{A}_{\mathrm{ax}} \nvdash \phi$) and appropriate inferential discipline.
2. **Conceptual Parsimony (Primary Comparative Criterion):** Simplicity cannot be measured by counting axioms, since logically equivalent bases such as $\{P, Q, R\}$ and $\{P \land Q \land R\}$ differ in cardinality without differing in deductive content. Parsimony instead tracks *conceptual economy*: minimizing primitive notions, ontological commitments, and structural complexity relative to explanatory and unifying scope.
3. **Deductive Fertility (Primary Comparative Criterion):** Fertility must be sharply distinguished from mere *deductive strength*. Adding axioms to a classical theory cannot diminish its deductive closure ($\operatorname{Cn}(T) \subseteq \operatorname{Cn}(T \cup \{a\})$), and adding any previously non-derivable axiom strictly enlarges it, yet increased deductive strength need not constitute increased mathematical fertility. Deductive fertility specifically tracks *significant* consequences: unifying disparate mathematical structures, generalizing established theorems cleanly, resolving independently formulated open problems, and opening productive lines of investigation (as illustrated by $\mathrm{AC}$).
4. **Architectural Independence (Methodological Desideratum):** An axiomatic basis is logically independent when $\mathcal{A}_{\mathrm{ax}} \setminus \{a\} \nvdash a$ for every $a \in \mathcal{A}_{\mathrm{ax}}$. Because $\{P, Q\}$ and $\{P, Q, P \land Q\}$ generate identical theories, and standard presentations of $\mathrm{ZFC}$ routinely list Pairing and Empty Set despite their derivability from other axioms, independence is a property of an axiomatic presentation rather than a necessary condition of theoretical legitimacy. It serves as a desirable architectural virtue aligned with clarity and parsimony.
5. **Intrinsic Conceptual Plausibility (Defeasible Coherence Constraint):** Candidate axioms are often evaluated by their fit with antecedently grasped mathematical concepts, such as the iterative conception of sets. Within methodological coherentism, intrinsic plausibility is neither dismissed nor treated as an independent foundational source of non-inferential warrant; rather, it functions *within* the holistic web as a defeasible coherence check measuring alignment with an evolving conceptual network, open to revision when overarching systemic considerations outweigh intuitive comfort.
6. **Empirical Adequacy (Independent Domain-Specific Constraint):** When an axiomatic framework is proposed as a physical theory, internal coherence and deductive fertility are insufficient. Empirical science imposes an independent external constraint encompassing observational fit, experimental testability, and predictive success. Separating empirical adequacy from deductive fertility acknowledges that a theory can be mathematically fertile while empirically inadequate, or empirically accurate without generating an expansive pure-mathematical research program.

:::tip[**Definition: Constrained Axiomatic Pluralism ($\mathrm{CAP}$)**]

Let $W(T \mid D, G, E)$ denote the proposition that a candidate axiomatic theory $T$ possesses positive, defeasible *methodological warrant* for adoption relative to a domain of inquiry $D$, a set of methodological objectives $G$, and available justificatory evidence $E$ (covering evidence of consistency or non-triviality, comparative virtues, and domain-specific constraints). **Constrained axiomatic pluralism** is the normative thesis that:

1. $W(T \mid D, G, E)$ holds only if $T$ satisfies the relevant mandatory domain threshold constraints (rational evidence of consistency or non-triviality, plus empirical adequacy when $D$ is an empirical science) together with a sufficiently favorable overall balance of comparative methodological virtues (conceptual parsimony, deductive fertility, and conceptual coherence) relative to $G$, where no individual comparative virtue need be maximized and deficiencies in one virtue may be outweighed by substantive advantages in another; and
2. There exist domains $D$, shared overarching objectives $G$, and evidence states $E$ admitting two or more axiomatic frameworks $T_1, T_2$ such that both $W(T_1 \mid D, G, E)$ and $W(T_2 \mid D, G, E)$ hold even when, formulated in a shared language and relative to a shared classical calculus $\mathcal{I}$,

$$
T_1 \cup T_2 \vdash \bot.
$$

(Across non-classical or paraconsistent settings where $\bot$ need not trivialize a theory, incompatibility is generalized semantically as $\operatorname{Mod}_{\mathcal{S}}(T_1) \cap \operatorname{Mod}_{\mathcal{S}}(T_2) = \emptyset$ over admissible non-trivial models relative to a shared semantics $\mathcal{S}$.)

Such simultaneous methodological warrant neither entails that $T_1$ and $T_2$ are jointly true under a single interpretation nor implies that all formally legitimate (Tier 1) theories possess equal methodological standing.

:::

**In Plain English:**  
Section 1.1.6 formalizes the properties of the QBD principle regarding constrained axiomatic pluralism.

---

### 1.2.1 Definition: Directed Acyclic Graph (DAG) {#1.2.1}

:::tip[**Directed Acyclic Graph (DAG) as the Relational Foundation of Causal Order**]
:::

A **Directed Acyclic Graph (DAG)** is a directed graph $G = (V, E)$ containing no directed cycles. Formally, there exists no sequence of vertices $(v_0, v_1, \dots, v_k)$ in $V$ of length $k \ge 1$ such that $v_0 = v_k$ and $(v_i, v_{i+1}) \in E$ for all $0 \le i < k$.

**Lean 4 (`QBD.Core.Graph`):**

```lean
/-- No nonempty directed walk returns to its start. -/
def DiGraph.DAG {V : Type u} (G : DiGraph V) : Prop :=
  ∀ v, ¬ Reachable G.Adj v v
```

**In Plain English:**  
A directed acyclic graph contains no directed cycles. Its nonempty reachability relation is a strict partial order.

---

### 1.2.2 Definition: Bipartite Graph {#1.2.2}

:::tip[**Bipartite Graph as the Partitioned Architecture of State Transitions**]
:::

A **Bipartite Graph** is a directed graph $G = (V, E)$ whose vertex set $V$ can be partitioned into two disjoint sets, $V_A$ and $V_B$ (where $V_A \cup V_B = V$ and $V_A \cap V_B = \emptyset$), such that every directed edge connects a vertex in $V_A$ to a vertex in $V_B$ or vice versa. Formally, the edge set satisfies $E \subseteq (V_A \times V_B) \cup (V_B \times V_A)$.

**Lean 4 (`QBD.Core.Graph`):**

```lean
def DiGraph.Bipartite {V : Type u} (G : DiGraph V) : Prop :=
  ∃ side : V → Bool, ∀ ⦃u v⦄, G.Adj u v → side u ≠ side v
```

**In Plain English:**  
Section 1.2.2 formalizes the properties of the QBD definition regarding bipartite graph.

---

### 1.2.3 Definition: Directed Path {#1.2.3}

:::tip[**Directed Path as the Sequence of Relational Causality**]
:::

A **Directed Path** in a directed graph $G = (V, E)$ is a sequence of vertices $(v_0, v_1, \dots, v_n)$ of length $n \ge 0$ such that for all $0 \le i < n$, the directed edge $(v_i, v_{i+1}) \in E$.

**Lean 4 (`QBD.Ch01.Defs`):**

```lean
/-- §1.2.3 Directed path, including paths of length zero. -/
abbrev DirectedPath {V : Type u} (G : DiGraph V) (a b : V) := Walk G a b
```

**In Plain English:**  
Consecutive directed edges form a walk that may repeat vertices.

---

### 1.2.4 Definition: Simple Path {#1.2.4}

:::tip[**Simple Path as the Acyclic Trajectory of Influence**]
:::

A **Simple Path** is a Directed Path $(v_0, v_1, \dots, v_n)$ containing no repeated vertices. Formally, $v_i \neq v_j$ for all $0 \le i < j \le n$.

**Lean 4 (`QBD.Core.Walk`):**

```lean
def IsSimple (path : Walk G u v) : Prop := path.vertices.Nodup
```

**In Plain English:**  
Section 1.2.4 formalizes the properties of the QBD definition regarding simple path.

---

### 1.2.5 Definition: 2-Path {#1.2.5}

:::tip[**2-Path as the Minimal Unit of Transitive Mediation**]
:::

A **2-Path** is a simple Directed Path of length exactly $2$. Formally, it is denoted as an ordered triplet of distinct vertices $(v, w, u)$ such that $(v, w) \in E$ and $(w, u) \in E$.

**Lean 4 (`QBD.Ch01.Defs`):**

```lean
/-- §1.2.5 Simple directed two-path. -/
abbrev TwoPath {V : Type u} (G : DiGraph V) (a b c : V) := G.TwoPath a b c
```

**In Plain English:**  
A 2-path follows two directed edges through three distinct vertices.

---

### 1.2.6 Definition: Cycle {#1.2.6}

:::tip[**Cycle as the General Topological Expression of Causal Closure**]
:::

A **Cycle** (or directed cycle) is a non-trivial Directed Path $(v_0, v_1, \dots, v_k)$ of length $k \ge 1$ such that $v_0 = v_k$. The vertices $v_0,\ldots,v_{k-1}$ are pairwise distinct.

**Lean 4 (`QBD.Ch01.Defs`):**

```lean
/-- §1.2.6 Positive-length closed path, simple before returning to its start. -/
abbrev Cycle {V : Type u} {G : DiGraph V} {a : V} (path : DirectedPath G a a) := path.IsCycle
```

**In Plain English:**  
A cycle is a nonempty closed directed path with no repetition apart from its first and last vertex.

---

### 1.2.7 Definition: 2-Cycle {#1.2.7}

:::tip[**2-Cycle as the Minimal Unit of Reciprocal Causality**]
:::

A **2-Cycle** is a Cycle of length exactly $k=2$. Formally, it consists of a pair of distinct vertices $\{u, v\}$ such that $(u, v) \in E$ and $(v, u) \in E$.

**Lean 4 (`QBD.Ch01.Defs`):**

```lean
/-- §1.2.7 Directed two-cycle. -/
abbrev TwoCycle {V : Type u} (G : DiGraph V) (a b : V) := G.TwoCycle a b
```

**In Plain English:**  
A 2-cycle consists of the two directed edges on the same unordered pair.

---

### 1.2.8 Definition: 3-Cycle {#1.2.8}

:::tip[**3-Cycle as the Minimal Closed Loop Enclosing a Topological Area**]
:::

A **3-Cycle** is a Cycle of length exactly $k=3$. Formally, it consists of a triplet of distinct vertices $(A, B, C)$ such that $(A, B) \in E$, $(B, C) \in E$, and $(C, A) \in E$.

**Lean 4 (`QBD.Ch01.Defs`):**

```lean
/-- §1.2.8 Directed three-cycle. -/
abbrev ThreeCycle {V : Type u} (G : DiGraph V) (a b c : V) := G.ThreeCycle a b c
```

**In Plain English:**  
A 3-cycle uses three distinct vertices and is shortest when self-edges and reciprocal pairs are excluded.

---

### 1.3.1 Postulate: Dual Time Architecture {#1.3.1}

:::warning[**Separation of Temporal Evolution through a Dual Time Architecture**]
:::

The temporal structure of the physical theory constitutes a **Dual Time Architecture** given by the pair $(t_{phys}, t_L)$, separating emergent Physical Time ($t_{phys}$) from fundamental Global Logical Time ($t_L$).

**In Plain English:**  
A sequence index supplies order. Measuring duration requires a separate clock assignment.

---

### 1.3.2 Definition: Emergent Physical Time {#1.3.2}

:::tip[**Mathematical Characterization as Relational Physical Duration**]
:::

Let $G = (V, E, H)$ be a causal graph. For any directed causal path $\pi_{\mathrm{path}} = (v_0, v_1, \dots, v_k)$ in $G$ with ordered edges $e_i = (v_{i-1}, v_i)$ ($1 \le i \le k$) representing an observer's trajectory, the **Emergent Physical Time** interval $\Delta t_{phys}$ along the path is defined as:

$$
\Delta t_{phys} = \tau(\pi_{\mathrm{path}}) = f\bigl(k, (H(e_1), \dots, H(e_k))\bigr)
$$

where $k$ is the topological path length and $f$ is a scaling function mapping the path length and ordered sequence of edge creation timestamps to proper time, emerging as continuous physical time in the macroscopic limit.

**Lean 4 (`QBD.Ch01.Defs`):**

```lean
/-- §1.3.2 Proper duration from the path length and its edge heights in path order. -/
def emergentPhysicalTime {V : Type u} {Duration : Type v} {a b : V}
    (G : TimestampedGraph V) (f : Nat → List Nat → Duration)
    (path : DirectedPath G.toDiGraph a b) : Duration :=
  f path.length (path.edges.map G.H)
```

**In Plain English:**  
Assigned durations add along consecutive segments of a chain. Interpreting the sum as a physical clock reading requires calibration.

---

### 1.3.3 Definition: Global Logical Time {#1.3.3}

:::tip[**Global Sequencer ($t_L$) as the Fundamental Iterator of State Evolution**]
:::

Let $U_0$ be the specified valid initial configuration of a forward trajectory generated by tick-indexed transitions $\mathcal U_t$ of the Universal Evolution Operator $\mathcal U$, where each step either applies an admitted elementary update or holds the configuration idle. **Global Logical Time** $t_L\in\mathbb N_0$ indexes that trajectory by labeling the input zero and incrementing the index by one at every step:

$$
U_0 \xrightarrow{\mathcal U_0} U_1 \xrightarrow{\mathcal U_1} U_2
\xrightarrow{\mathcal U_2}\cdots\xrightarrow{\mathcal U_{t_L-1}}U_{t_L}.
$$

The indices have their usual strict total order, including when an idle step or recurrence produces distinct ticks with the same active configuration.

**Lean 4 (`QBD.Ch01.Defs`):**

```lean
/-- §1.3.3 Global logical time counts forward updates from zero. -/
abbrev LogicalTime := Nat
```

**In Plain English:**  
Logical time is the index of an entry in a specified sequence of configurations, including repetitions.

---

### 1.3.4 Theorem: Temporal Finitude {#1.3.4}

:::info[**Temporal Finitude via Finite Capacity of Distinguishable Histories**]
:::

Let the histories distinguished at observation admit an injective encoding into $M_{\mathrm{st}}<\infty$ possible present states. Their cardinality is at most $M_{\mathrm{st}}$, and the comb with distinct retained terminal alternatives and the full continuing binary prefix tree give, respectively,

$$
K\le M_{\mathrm{st}}-1,\qquad K\le\lfloor\log_2 M_{\mathrm{st}}\rfloor.
$$

**In Plain English:**  
Finite present-state capacity bounds distinguishable histories. Under the stated graph-edit and homogeneous Markov hypotheses, a finite complete creation ledger and a nonempty active past coexist with probability zero.

---

### 1.3.5 Lemma: Finite Information Substrate {#1.3.5}

:::info[**Finite Information Substrate via Entropy of Finite Update Choices**]
:::

Let $A_t$ and $C_t$ count the trials in a frozen snapshot, with one binary addition trial per distinct candidate return chord of a simple two-path, at most one deletion trial per old triangle with at most four outcomes, and the successor determined by the snapshot and realized trial list. The conditional realization entropy is at most $A_t+2C_t$ bits, and under fixed initialization, uniform degree, one trial per candidate edge and at most linear vertex growth, both the accumulated conditional choice entropy and induced graph trajectory entropy are $O(T^2)$ through $T$ ticks.

**In Plain English:**  
The number of possible trial outcomes bounds their entropy. Under the degree and growth hypotheses, both trial and graph histories have at most quadratic entropy growth.

---

### 1.3.5.1 Proof: Finite Information Substrate {#1.3.5.1}

:::tip[**Finite Information Substrate via Support Counting and the Entropy Chain Rule**]
:::

**I. Counting Realizations in a Frozen Snapshot**

Fix the input $G_t=g$ and index the $A_t(g)$ addition trials and $C_t(g)$ old-triangle trials. If $D_j(g)$ is the outcome set of the $j$-th deletion trial, the realized list $\Xi_t$ takes values in the product

$$
S_g=\{0,1\}^{A_t(g)}\times\prod_{j=1}^{C_t(g)}D_j(g),
\qquad
|S_g|=2^{A_t(g)}\prod_{j=1}^{C_t(g)}|D_j(g)|
\le 2^{A_t(g)+2C_t(g)}.
$$

Write $q_\xi=\Pr(\Xi_t=\xi\mid G_t=g)$ and $n_g=|\{\xi:q_\xi>0\}|$. Concavity of $\log_2$ gives

$$
\begin{aligned}
H_S(\Xi_t\mid G_t=g)
&=\sum_{q_\xi>0}q_\xi\log_2\frac1{q_\xi}\\
&\le \log_2\left(\sum_{q_\xi>0}q_\xi\frac1{q_\xi}\right)
=\log_2 n_g
\le A_t(g)+2C_t(g).
\end{aligned}
$$

**II. Counting Supporting Paths**

For a middle vertex $w$ the ordered pair of incident directed edges $(v,w),(w,u)$ ranges over at most $d_{\mathrm{in}}(w)d_{\mathrm{out}}(w)$ possibilities. Requiring three distinct vertices can only reduce this count (**2-Path** <Ref id="1.2.5" label="§1.2.5" />). Every admissible addition has a supporting two-path, and one path determines only the return chord $(u,v)$. Every directed triangle also contains a two-path, and a given path belongs to at most one directed triangle, since its third edge must be $(u,v)$. Consequently, for maximum degree $\Delta$,

$$
\begin{aligned}
P_2(G_t)&\le\sum_{w\in V_t}d_{\mathrm{in}}(w)d_{\mathrm{out}}(w)
\le N_t\Delta^2,\\
A_t(G_t)&\le P_2(G_t),\qquad C_t(G_t)\le P_2(G_t),\\
A_t(G_t)+2C_t(G_t)&\le 3\Delta^2N_t
\le3\Delta^2(a+bt).
\end{aligned}
$$

**III. Entropy of the Choice Sequence**

With $G_0$ fixed, each list $\xi_{<t}$ determines $G_t$. Applying the fixed-snapshot bound on each positive-probability prefix and averaging gives

$$
\begin{aligned}
H_S(\Xi_t\mid\Xi_{<t})
&=\sum_{\xi_{<t}}\Pr(\Xi_{<t}=\xi_{<t})
  H_S(\Xi_t\mid\Xi_{<t}=\xi_{<t})\\
&\le\sum_{\xi_{<t}}\Pr(\Xi_{<t}=\xi_{<t})\,3\Delta^2(a+bt)
=3\Delta^2(a+bt).
\end{aligned}
$$

The chain rule and the arithmetic sum yield

$$
\begin{aligned}
H_S(\Xi_0,\ldots,\Xi_{T-1})
&=\sum_{t=0}^{T-1}H_S(\Xi_t\mid\Xi_{<t})\\
&\le3\Delta^2\left(aT+b\sum_{t=0}^{T-1}t\right)
=3\Delta^2\left(aT+\frac{bT(T-1)}2\right).
\end{aligned}
$$

**IV. Projection to the Graph Trajectory**

Write $X=(\Xi_0,\ldots,\Xi_{T-1})$ and $Y=(G_1,\ldots,G_T)$. As $Y$ is determined by $X$, $H_S(Y\mid X)=0$, so

$$
H_S(X)=H_S(X,Y)=H_S(Y)+H_S(X\mid Y)\ge H_S(Y).
$$

Thus both entropies satisfy the displayed quadratic bound (**Finite Information Substrate** <Ref id="1.3.5" label="§1.3.5" />).

Q.E.D.

**In Plain English:**  
Section 1.3.5.1 formalizes the properties of the QBD proof regarding finite information substrate.

---

### 1.3.5.2 Type-Theoretic Validation via Lean 4 Core {#1.3.5.2}

:::note[**Lean 4 Encoding of Finite Information Substrate via Support Products and Horizon Summation**]
:::

Type-theoretic certification of the discrete counting and quadratic horizon bounds established in **Finite Information Substrate** <Ref id="1.3.5" label="§1.3.5" /> proceeds via the following verification strategy:

1.  **Model:** Finite directed Boolean graphs with bounded incoming and outgoing degrees, per-tick trial counts for binary additions and at-most-four-outcome triangle deletions, and cumulative horizon sums represent the discrete update support across ticks.
2.  **Certified Claims:** The module certifies the frozen-snapshot support product bound, the per-tick linear-growth trial exponent bound, and the quadratic horizon sum bound both for abstract bounded trial counts and for concrete candidate-chord and directed-triangle counts in **Finite Information Substrate** <Ref id="1.3.5.1" label="§1.3.5.1" />.
3.  **Scope Boundary:** Uniform degree bounds and at-most-linear vertex growth are supplied as discrete hypotheses. Real-valued Shannon entropy bounds and the entropy chain rule are certified separately in **Type-Theoretic Validation via Lean 4 and Mathlib** <Ref id="1.3.5.3" label="§1.3.5.3" />.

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

**Verification Summary:**

The machine-checked proofs establish the frozen-snapshot support product bound and the quadratic horizon bound on accumulated trial exponents under uniform degree limits and linear vertex growth, including the concrete bound derived directly from candidate chords and directed triangles. Real-valued Shannon entropy inequalities and the entropy chain rule are established in the companion Mathlib validation. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the finitary counting claims of **Finite Information Substrate** <Ref id="1.3.5" label="§1.3.5" />.

**In Plain English:**  
Section 1.3.5.2 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---

### 1.3.5.3 Type-Theoretic Validation via Lean 4 and Mathlib {#1.3.5.3}

:::note[**Lean 4 Encoding of Finite Information Substrate via Real Shannon Entropy and Chain Rule**]
:::

Type-theoretic certification of the real-valued Shannon entropy bounds and chain rule established in **Finite Information Substrate** <Ref id="1.3.5" label="§1.3.5" /> proceeds via the following verification strategy:

1.  **Model:** Finite real probability distributions, binary-logarithm Shannon entropy functionals, deterministic pushforward laws, and kernel-generated finite-horizon trajectory laws represent finite-support information content across discrete ticks.
2.  **Certified Claims:** The module certifies nonnegativity and the support-size upper bound for real Shannon entropy in bits, bijection invariance, the exact chain rule with zero-mass fiber vanishing, subadditivity, deterministic projection monotonicity ($H_S(f(X)) \le H_S(X)$), the multi-step $T$-horizon chain-rule bound, and the unified Core-to-Mathlib quadratic $O(T^2)$ bound directly from Core graph trial counts (`shannon_bits_substrate_trajectory_bound`) in **Finite Information Substrate** <Ref id="1.3.5.1" label="§1.3.5.1" />.
3.  **Scope Boundary:** Finite probability weights, per-tick transition kernels, and the per-step conditional entropy bounds are supplied as discrete real inputs. Differential entropy on continuous state spaces remains outside this finite-support certificate.

```lean
module

public import QBD.Ch01.L1_3_5_FiniteInformationSubstrate
public import QBDMathlib.Core.Entropy
public import Mathlib.Algebra.BigOperators.Field

@[expose] public section

namespace QBDMathlib.Ch01

noncomputable section

variable {X Y : Type*} [Fintype X] [Fintype Y]

/-- Shannon entropy in bits, using the convention that a zero mass contributes zero. -/
def shannonBits (p : X → ℝ) : ℝ := shannonEntropy p / Real.log 2

theorem shannonBits_eq_logb (p : X → ℝ) :
    shannonBits p = ∑ x, -(p x * Real.logb 2 (p x)) := by
  unfold shannonBits shannonEntropy
  rw [Finset.sum_div]
  exact Finset.sum_congr rfl fun i _ => by unfold Real.logb; ring

private theorem log_two_positive : 0 < Real.log (2 : ℝ) := Real.log_pos (by norm_num)

theorem shannon_bits_nonnegative (p : FiniteLaw X) : 0 ≤ shannonBits p.weight := by
  apply div_nonneg _ log_two_positive.le
  apply Finset.sum_nonneg
  intro x _
  have leOne : p.weight x ≤ 1 := by
    rw [← p.total]
    exact Finset.single_le_sum (fun y _ => p.nonneg y) (Finset.mem_univ x)
  exact neg_nonneg.mpr (mul_nonpos_of_nonneg_of_nonpos (p.nonneg x)
    (Real.log_nonpos (p.nonneg x) leOne))

/-- Comparison with a uniform reference on the positive support gives the entropy bound. -/
theorem shannon_bits_support_bound (p : FiniteLaw X) [DecidablePred (fun i => 0 < p.weight i)] :
    shannonBits p.weight ≤ Real.logb 2
      ((Finset.univ.filter (fun i => 0 < p.weight i)).card : ℝ) := by
  let S := Finset.univ.filter (fun i => 0 < p.weight i)
  let q : X → ℝ := fun i => if 0 < p.weight i then 1 else 0
  have qmass : mass q = (S.card : ℝ) := by
    unfold mass q S
    rw [← Finset.sum_filter]
    simp
  have cardPos : (0 : ℝ) < S.card := by
    by_contra! no
    have empty : S = ∅ := Finset.card_eq_zero.mp (by exact_mod_cast le_antisymm no (Nat.cast_nonneg _))
    have allZero : ∀ i, p.weight i = 0 := by
      intro i
      apply le_antisymm _ (p.nonneg i)
      by_contra! h
      have mem : i ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_univ i, h⟩
      simp [empty] at mem
    simpa [allZero] using p.total
  have reference : finiteKL p.weight q = -shannonEntropy p.weight := by
    unfold finiteKL shannonEntropy
    rw [← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro i _
    by_cases pos : 0 < p.weight i
    · simp [q, pos]
    · have zero := le_antisymm (le_of_not_gt pos) (p.nonneg i)
      simp [zero]
  have gibbs := finite_log_sum p.weight q p.nonneg
    (fun i => by dsimp [q]; split <;> norm_num)
    (fun i hi => by simp [q, hi])
  rw [show mass p.weight = 1 from p.total, qmass, reference, one_mul, one_div, Real.log_inv] at gibbs
  exact div_le_div_of_nonneg_right (by linarith) log_two_positive.le

theorem shannon_bits_bijection (e : X ≃ Y) (p : Y → ℝ) :
    shannonBits (p ∘ e) = shannonBits p := by
  unfold shannonBits shannonEntropy
  congr 1
  exact Equiv.sum_comp e (fun y => -(p y * Real.log (p y)))

def marginalLeft (p : FiniteLaw (X × Y)) : FiniteLaw X :=
  ⟨fun x => ∑ y, p.weight (x, y), fun x => Finset.sum_nonneg fun y _ => p.nonneg (x, y),
    (Fintype.sum_prod_type p.weight).symm.trans p.total⟩

def marginalRight (p : FiniteLaw (X × Y)) : FiniteLaw Y :=
  ⟨fun y => ∑ x, p.weight (x, y), fun y => Finset.sum_nonneg fun x _ => p.nonneg (x, y),
    Finset.sum_comm.trans (marginalLeft p).total⟩

/-- Conditional entropy on a zero-mass fiber contributes zero. -/
def conditionalShannonBits (p : FiniteLaw (X × Y)) : ℝ :=
  ∑ x, (marginalLeft p).weight x *
    shannonBits (fun y => p.weight (x, y) / (marginalLeft p).weight x)

private theorem marginal_left_comparison (p : FiniteLaw (X × Y)) (x : X) (y : Y) :
    p.weight (x, y) ≤ (marginalLeft p).weight x :=
  Finset.single_le_sum (fun z _ => p.nonneg (x, z)) (Finset.mem_univ y)

private theorem marginal_right_comparison (p : FiniteLaw (X × Y)) (x : X) (y : Y) :
    p.weight (x, y) ≤ (marginalRight p).weight y :=
  Finset.single_le_sum (fun z _ => p.nonneg (z, y)) (Finset.mem_univ x)

theorem shannon_bits_chain_rule (p : FiniteLaw (X × Y)) :
    shannonBits p.weight = shannonBits (marginalLeft p).weight + conditionalShannonBits p := by
  classical
  let a := marginalLeft p
  have someY : Nonempty Y := by
    by_contra! empty
    have := p.total
    rw [Fintype.sum_prod_type] at this
    simp at this
  let : Nonempty Y := someY
  let K (x : X) : FiniteLaw Y :=
    if hx : a.weight x = 0 then
      ⟨fun _ => (Fintype.card Y : ℝ)⁻¹, fun _ => by positivity,
        by simp [Fintype.card_ne_zero]⟩
    else ⟨fun y => p.weight (x, y) / a.weight x, fun y => div_nonneg (p.nonneg _) (a.nonneg _),
      by rw [← Finset.sum_div]; exact div_self hx⟩
  have joint : (fun xy : X × Y => a.weight xy.1 * (K xy.1).weight xy.2) = p.weight := by
    funext ⟨x,y⟩
    by_cases zero : a.weight x = 0
    · have px := marginal_left_comparison p x y
      change p.weight (x,y) ≤ a.weight x at px
      have alsoZero := le_antisymm (px.trans_eq zero) (p.nonneg _)
      simp [zero, alsoZero]
    · simp only [K, dite_eq_right zero]
      rw [mul_div_left_comm, div_self zero, mul_one]
  have chain := trajectory_entropy_chain_rule a K
  rw [joint] at chain
  unfold shannonBits conditionalShannonBits
  rw [chain, add_div, Finset.sum_div]
  congr 1
  apply Finset.sum_congr rfl
  intro x _
  change a.weight x * shannonEntropy (K x).weight / Real.log 2 =
    a.weight x * shannonBits (fun y => p.weight (x, y) / a.weight x)
  by_cases zero : a.weight x = 0
  · simp [zero]
  · simp [K, zero, shannonBits, mul_div_assoc]

theorem shannon_bits_subadditive (p : FiniteLaw (X × Y)) :
    shannonBits p.weight ≤ shannonBits (marginalLeft p).weight + shannonBits (marginalRight p).weight := by
  let a := marginalLeft p
  let b := marginalRight p
  let q := fun xy : X × Y => a.weight xy.1 * b.weight xy.2
  have massQ : mass q = 1 := by
    unfold mass q
    rw [Fintype.sum_prod_type]
    simp_rw [← Finset.mul_sum, b.total, mul_one, a.total]
  have q₀ (xy : X × Y) : 0 ≤ q xy := mul_nonneg (a.nonneg _) (b.nonneg _)
  have support (xy : X × Y) (pos : 0 < p.weight xy) :
      0 < a.weight xy.1 ∧ 0 < b.weight xy.2 := by
    rcases xy with ⟨x,y⟩
    exact ⟨pos.trans_le (marginal_left_comparison p x y),
      pos.trans_le (marginal_right_comparison p x y)⟩
  have kl := finite_log_sum p.weight q p.nonneg q₀ fun xy h =>
    mul_pos (support xy h).1 (support xy h).2
  rw [show mass p.weight = 1 from p.total, massQ, div_one, Real.log_one, mul_zero] at kl
  have split (xy : X × Y) :
      p.weight xy * Real.log (p.weight xy / q xy) =
      p.weight xy * Real.log (p.weight xy) -
        (p.weight xy * Real.log (a.weight xy.1) + p.weight xy * Real.log (b.weight xy.2)) := by
    rcases (p.nonneg xy).eq_or_lt with zero | pos
    · simp [← zero]
    · have h := support xy pos
      rw [Real.log_div pos.ne' (mul_pos h.1 h.2).ne', Real.log_mul h.1.ne' h.2.ne']
      ring
  have left : (∑ xy : X × Y, p.weight xy * Real.log (a.weight xy.1)) =
      ∑ x, a.weight x * Real.log (a.weight x) := by
    rw [Fintype.sum_prod_type]
    simp_rw [← Finset.sum_mul]
    rfl
  have right : (∑ xy : X × Y, p.weight xy * Real.log (b.weight xy.2)) =
      ∑ y, b.weight y * Real.log (b.weight y) := by
    rw [Fintype.sum_prod_type, Finset.sum_comm]
    simp_rw [← Finset.sum_mul]
    rfl
  simp_rw [finiteKL, split, Finset.sum_sub_distrib, Finset.sum_add_distrib, left, right] at kl
  unfold shannonBits shannonEntropy
  rw [← add_div]
  apply div_le_div_of_nonneg_right _ log_two_positive.le
  simp_rw [Finset.sum_neg_distrib] at *
  exact (by linarith : -(∑ x, p.weight x * Real.log (p.weight x)) ≤
    -(∑ x, a.weight x * Real.log (a.weight x)) + -(∑ x, b.weight x * Real.log (b.weight x)))

theorem conditional_shannon_bits_nonnegative (p : FiniteLaw (X × Y)) :
    0 ≤ conditionalShannonBits p := by
  classical
  unfold conditionalShannonBits
  apply Finset.sum_nonneg
  intro x _
  by_cases zero : (marginalLeft p).weight x = 0
  · simp [zero]
  · have pos : 0 < (marginalLeft p).weight x :=
      lt_of_le_of_ne ((marginalLeft p).nonneg x) (Ne.symm zero)
    let fiber : FiniteLaw Y :=
      ⟨fun y => p.weight (x, y) / (marginalLeft p).weight x,
        fun y => div_nonneg (p.nonneg _) pos.le,
        by rw [← Finset.sum_div]; exact div_self zero⟩
    exact mul_nonneg pos.le (shannon_bits_nonnegative fiber)

/-- Pushforward of a finite probability law along a deterministic function. -/
def pushforwardLaw [DecidableEq Y] (p : FiniteLaw X) (f : X → Y) : FiniteLaw Y where
  weight y := ∑ x ∈ Finset.univ.filter (fun x => f x = y), p.weight x
  nonneg y := Finset.sum_nonneg fun x _ => p.nonneg x
  total := by
    rw [Finset.sum_fiberwise_of_maps_to (fun x _ => Finset.mem_univ (f x))]
    exact p.total

/-- Deterministic projection cannot increase Shannon entropy: `H_S(f(X)) ≤ H_S(X)`. -/
theorem shannon_bits_pushforward_le [DecidableEq Y] (p : FiniteLaw X) (f : X → Y) :
    shannonBits (pushforwardLaw p f).weight ≤ shannonBits p.weight := by
  classical
  let joint : FiniteLaw (X × Y) :=
    ⟨fun xy => if f xy.1 = xy.2 then p.weight xy.1 else 0,
      fun xy => by split <;> [exact p.nonneg _; exact le_rfl],
      by
        rw [Fintype.sum_prod_type]
        simp [p.total]⟩
  have leftEq : (marginalLeft joint).weight = p.weight := by
    funext x
    change (∑ y : Y, if f x = y then p.weight x else 0) = p.weight x
    simp
  have condZero : conditionalShannonBits joint = 0 := by
    unfold conditionalShannonBits
    apply Finset.sum_eq_zero
    intro x _
    rw [leftEq]
    by_cases zero : p.weight x = 0
    · simp [zero]
    · have inner : shannonBits (fun y => joint.weight (x, y) / p.weight x) = 0 := by
        unfold shannonBits shannonEntropy
        apply div_eq_zero_iff.mpr
        left
        apply Finset.sum_eq_zero
        intro y _
        by_cases hy : f x = y
        · simp [joint, hy, div_self zero]
        · simp [joint, hy]
      rw [inner, mul_zero]
  have jointEq : shannonBits joint.weight = shannonBits p.weight := by
    rw [shannon_bits_chain_rule joint, leftEq, condZero, add_zero]
  let swapped : FiniteLaw (Y × X) :=
    ⟨joint.weight ∘ Equiv.prodComm Y X,
      fun yx => joint.nonneg _,
      (Equiv.sum_comp (Equiv.prodComm Y X) joint.weight).trans joint.total⟩
  have swapLeft : (marginalLeft swapped).weight = (pushforwardLaw p f).weight := by
    funext y
    change (∑ x : X, if f x = y then p.weight x else 0) =
      ∑ x ∈ Finset.univ.filter (fun x => f x = y), p.weight x
    rw [Finset.sum_filter]
  have swapEq : shannonBits swapped.weight = shannonBits p.weight := by
    rw [← jointEq]
    exact shannon_bits_bijection (Equiv.prodComm Y X) joint.weight
  have chain := shannon_bits_chain_rule swapped
  rw [swapEq, swapLeft] at chain
  linarith [conditional_shannon_bits_nonnegative swapped]

/-- Split a `(T + 1)`-step history into its `T`-step prefix and final step. -/
def splitLastEquiv (Step : Type*) (T : ℕ) : (Fin (T + 1) → Step) ≃ (Fin T → Step) × Step where
  toFun h := (Fin.init h, h (Fin.last T))
  invFun p := Fin.snoc p.1 p.2
  left_inv h := Fin.snoc_init_self h
  right_inv p := by
    rcases p with ⟨h, x⟩
    simp [Fin.init_snoc, Fin.snoc_last]

/-- Joint law of a `T`-step stochastic choice sequence generated by history-dependent kernels. -/
def trajectoryLaw {Step : Type*} [Fintype Step]
    (kernel : (t : ℕ) → (Fin t → Step) → FiniteLaw Step) :
    (T : ℕ) → FiniteLaw (Fin T → Step)
  | 0 =>
    ⟨fun _ => 1, fun _ => by norm_num, by simp [Finset.sum_const]⟩
  | T + 1 =>
    let prev := trajectoryLaw kernel T
    let pairWeight : (Fin T → Step) × Step → ℝ :=
      fun p => prev.weight p.1 * (kernel T p.1).weight p.2
    { weight := fun h => pairWeight (splitLastEquiv Step T h)
      nonneg := fun h => mul_nonneg (prev.nonneg _) ((kernel T _).nonneg _)
      total := by
        rw [Equiv.sum_comp (splitLastEquiv Step T) pairWeight, Fintype.sum_prod_type]
        simp_rw [pairWeight, ← Finset.mul_sum, (kernel T _).total, mul_one]
        exact prev.total }

/-- One-step chain rule for a kernel-generated stochastic trajectory. -/
theorem shannon_bits_trajectory_step {Step : Type*} [Fintype Step]
    (kernel : (t : ℕ) → (Fin t → Step) → FiniteLaw Step) (T : ℕ) :
    shannonBits (trajectoryLaw kernel (T + 1)).weight =
      shannonBits (trajectoryLaw kernel T).weight +
        ∑ hist, (trajectoryLaw kernel T).weight hist * shannonBits (kernel T hist).weight := by
  let prev := trajectoryLaw kernel T
  let pairWeight : (Fin T → Step) × Step → ℝ :=
    fun p => prev.weight p.1 * (kernel T p.1).weight p.2
  have bij : shannonBits (trajectoryLaw kernel (T + 1)).weight = shannonBits pairWeight :=
    shannon_bits_bijection (splitLastEquiv Step T) pairWeight
  rw [bij]
  unfold shannonBits
  rw [trajectory_entropy_chain_rule prev (kernel T), add_div, Finset.sum_div]
  congr 1
  apply Finset.sum_congr rfl
  intro hist _
  rw [mul_div_assoc]

/-- Multi-step `T`-horizon chain rule bounding total choice entropy by per-tick bounds. -/
theorem shannon_bits_horizon_bound {Step : Type*} [Fintype Step]
    (kernel : (t : ℕ) → (Fin t → Step) → FiniteLaw Step) (B : ℕ → ℝ) (T : ℕ)
    (stepBound : ∀ t, t < T → ∀ hist, shannonBits (kernel t hist).weight ≤ B t) :
    shannonBits (trajectoryLaw kernel T).weight ≤ ∑ t ∈ Finset.range T, B t := by
  induction T with
  | zero =>
    unfold shannonBits shannonEntropy trajectoryLaw
    simp
  | succ T ih =>
    rw [shannon_bits_trajectory_step, Finset.sum_range_succ]
    have prevBound := ih (fun t ht => stepBound t (Nat.lt_succ_of_lt ht))
    have stepSum :
        ∑ hist, (trajectoryLaw kernel T).weight hist * shannonBits (kernel T hist).weight ≤
          B T := by
      calc
        _ ≤ ∑ hist, (trajectoryLaw kernel T).weight hist * B T :=
          Finset.sum_le_sum fun hist _ =>
            mul_le_mul_of_nonneg_left (stepBound T (Nat.lt_succ_self T) hist)
              ((trajectoryLaw kernel T).nonneg hist)
        _ = (∑ hist, (trajectoryLaw kernel T).weight hist) * B T := (Finset.sum_mul ..).symm
        _ = B T := by rw [(trajectoryLaw kernel T).total, one_mul]
    linarith

/-- Quadratic horizon entropy bound for both choice sequences and deterministic graph trajectories. -/
theorem shannon_bits_quadratic_trajectory_bound {Step Traj : Type*}
    [Fintype Step] [Fintype Traj] [DecidableEq Traj]
    (kernel : (t : ℕ) → (Fin t → Step) → FiniteLaw Step)
    (proj : (Fin T → Step) → Traj) (Δ a b : ℕ)
    (stepBound : ∀ t, t < T → ∀ hist,
      shannonBits (kernel t hist).weight ≤ 3 * (Δ : ℝ) ^ 2 * ((a : ℝ) + (b : ℝ) * t)) :
    shannonBits (trajectoryLaw kernel T).weight ≤
        3 * (Δ : ℝ) ^ 2 * ((a : ℝ) * T + (b : ℝ) * T * ((T : ℝ) - 1) / 2) ∧
      shannonBits (pushforwardLaw (trajectoryLaw kernel T) proj).weight ≤
        3 * (Δ : ℝ) ^ 2 * ((a : ℝ) * T + (b : ℝ) * T * ((T : ℝ) - 1) / 2) := by
  have arithSum : ∀ n : ℕ,
      (∑ t ∈ Finset.range n, (3 * (Δ : ℝ) ^ 2 * ((a : ℝ) + (b : ℝ) * t))) =
        3 * (Δ : ℝ) ^ 2 * ((a : ℝ) * n + (b : ℝ) * n * ((n : ℝ) - 1) / 2) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Finset.sum_range_succ, ih]
      push_cast
      ring
  have choiceBound :
      shannonBits (trajectoryLaw kernel T).weight ≤
        3 * (Δ : ℝ) ^ 2 * ((a : ℝ) * T + (b : ℝ) * T * ((T : ℝ) - 1) / 2) :=
    (shannon_bits_horizon_bound kernel
      (fun t => 3 * (Δ : ℝ) ^ 2 * ((a : ℝ) + (b : ℝ) * t)) T stepBound).trans_eq (arithSum T)
  exact ⟨choiceBound, (shannon_bits_pushforward_le (trajectoryLaw kernel T) proj).trans choiceBound⟩

/-- Unified Core-to-Mathlib quadratic entropy bound connecting concrete graph trial counts
    directly to real-valued Shannon entropy for choice sequences and projected trajectories. -/
theorem shannon_bits_substrate_trajectory_bound {Step Traj : Type*}
    [Fintype Step] [Fintype Traj] [DecidableEq Traj]
    (N : ℕ → ℕ) (graphAt : (t : ℕ) → (Fin t → Step) → QBD.FinDiGraph (N t))
    (kernel : (t : ℕ) → (Fin t → Step) → FiniteLaw Step)
    (proj : (Fin T → Step) → Traj) (Δ a b : ℕ)
    (degreeBound : ∀ t, t < T → ∀ hist w,
      QBD.d_in (graphAt t hist) w ≤ Δ ∧ QBD.d_out (graphAt t hist) w ≤ Δ)
    (growth : ∀ t, t < T → N t ≤ a + b * t)
    (supportCard : ∀ t, t < T → ∀ hist,
      (Finset.univ.filter (fun s => 0 < (kernel t hist).weight s)).card ≤
        2 ^ (QBD.Ch01.candidateChordCount (graphAt t hist) +
          2 * QBD.Ch01.directedTriangleCount (graphAt t hist))) :
    shannonBits (trajectoryLaw kernel T).weight ≤
        3 * (Δ : ℝ) ^ 2 * ((a : ℝ) * T + (b : ℝ) * T * ((T : ℝ) - 1) / 2) ∧
      shannonBits (pushforwardLaw (trajectoryLaw kernel T) proj).weight ≤
        3 * (Δ : ℝ) ^ 2 * ((a : ℝ) * T + (b : ℝ) * T * ((T : ℝ) - 1) / 2) := by
  classical
  refine shannon_bits_quadratic_trajectory_bound kernel proj Δ a b fun t ht hist => ?_
  let G := graphAt t hist
  let exp := QBD.Ch01.candidateChordCount G + 2 * QBD.Ch01.directedTriangleCount G
  have coreExp : exp ≤ 3 * Δ ^ 2 * (a + b * t) :=
    Nat.le_trans (QBD.Ch01.graph_trial_exponent_bound G Δ (degreeBound t ht hist))
      (Nat.mul_le_mul_left _ (growth t ht))
  have cardPos :
      (0 : ℝ) < ((Finset.univ.filter (fun s => 0 < (kernel t hist).weight s)).card : ℝ) := by
    by_contra! no
    have empty : Finset.univ.filter (fun s => 0 < (kernel t hist).weight s) = ∅ :=
      Finset.card_eq_zero.mp (by exact_mod_cast le_antisymm no (Nat.cast_nonneg _))
    have allZero : ∀ s, (kernel t hist).weight s = 0 := by
      intro s
      apply le_antisymm _ ((kernel t hist).nonneg s)
      by_contra! h
      have mem : s ∈ Finset.univ.filter (fun s => 0 < (kernel t hist).weight s) :=
        Finset.mem_filter.mpr ⟨Finset.mem_univ s, h⟩
      simp [empty] at mem
    simpa [allZero] using (kernel t hist).total
  have logBound :
      Real.logb 2 ((Finset.univ.filter (fun s => 0 < (kernel t hist).weight s)).card : ℝ) ≤
        (exp : ℝ) := by
    have hcard :
        ((Finset.univ.filter (fun s => 0 < (kernel t hist).weight s)).card : ℝ) ≤
          (2 : ℝ) ^ exp := by
      exact_mod_cast supportCard t ht hist
    calc
      Real.logb 2 _ ≤ Real.logb 2 ((2 : ℝ) ^ exp) :=
        Real.logb_le_logb_of_le (by norm_num) cardPos hcard
      _ = (exp : ℝ) := by rw [Real.logb_pow, Real.logb_self_eq_one (by norm_num), mul_one]
  have realExp : (exp : ℝ) ≤ 3 * (Δ : ℝ) ^ 2 * ((a : ℝ) + (b : ℝ) * t) := by
    exact_mod_cast coreExp
  exact (shannon_bits_support_bound (kernel t hist)).trans (logBound.trans realExp)

end

end QBDMathlib.Ch01

#print axioms QBDMathlib.Ch01.shannon_bits_nonnegative
#print axioms QBDMathlib.Ch01.shannon_bits_support_bound
#print axioms QBDMathlib.Ch01.shannon_bits_chain_rule
#print axioms QBDMathlib.Ch01.shannon_bits_subadditive
#print axioms QBDMathlib.Ch01.shannon_bits_pushforward_le
#print axioms QBDMathlib.Ch01.shannon_bits_horizon_bound
#print axioms QBDMathlib.Ch01.shannon_bits_quadratic_trajectory_bound
#print axioms QBDMathlib.Ch01.shannon_bits_substrate_trajectory_bound
```

**Verification Summary:**

The machine-checked proofs establish nonnegativity, the binary-logarithm support bound, bijection invariance, the exact chain rule, subadditivity, deterministic pushforward monotonicity, and the multi-step $T$-horizon quadratic bound for both choice sequences and projected graph trajectories in bits. Continuous differential entropy and infinite-alphabet coding limits remain outside this finite-distribution formalization. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the information-theoretic claims of **Finite Information Substrate** <Ref id="1.3.5" label="§1.3.5" />.

**In Plain English:**  
Section 1.3.5.3 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 and mathlib.

---

### 1.3.6 Lemma: Backward Accumulation {#1.3.6}

:::info[**Backward Accumulation via Occurrence Accumulation and Conditional Entropy**]
:::

Let $\mathcal E_t$ be the cumulative occurrence set through tick $t$, initially finite. Across $K$ ticks each with a new record its cardinality increases by at least $K$, and if the trajectory's finite conditional entropy at each counted tick is at least $\epsilon>0$, its joint trajectory entropy increases by at least $\epsilon K$ bits.

**In Plain English:**  
An append-only ledger counts insertions. Edge balance then bounds the number of ticks with edits.

---

### 1.3.6.1 Proof: Backward Accumulation {#1.3.6.1}

:::tip[**Backward Accumulation via Disjoint Increments and Conditional Entropy**]
:::

**I. Domain and Objects**

Creation occurrences are retained in the historical record (**Backward Accumulation** <Ref id="1.3.6" label="§1.3.6" />) (**Monotonicity of History** <Ref id="1.4.5" label="§1.4.5" />).

**II. Occurrence Counting**

Put $B_t=\mathcal E_{t+1}\setminus\mathcal E_t$. For $s<t$, $B_s\subseteq\mathcal E_t$ and $B_t\cap\mathcal E_t=\varnothing$. Thus for an interval $[a,b]$,

$$
\mathcal E_b=\mathcal E_a\sqcup\bigsqcup_{t=a}^{b-1}B_t,\qquad
|\mathcal E_b|-|\mathcal E_a|=\sum_{t=a}^{b-1}|B_t|\ge K.
$$

For a fixed-vertex edit history, let $A_t^{\mathrm{ret}}$ and $D_t$ denote the numbers of insertions and deletions from tick $t$ to tick $t+1$. Suppose deletions remove only preexisting pairs, insertions add only previously absent pairs, and $B_t$ consists of exactly one fresh record per insertion. These hypotheses yield

$$
\begin{aligned}
A^{\mathrm{ret}}&=\sum_{t=a}^{b-1}A_t^{\mathrm{ret}}=\sum_{t=a}^{b-1}|B_t|=|\mathcal E_b\setminus\mathcal E_a|,\\
|E_b|-|E_a|
&=\sum_{t=a}^{b-1}(|E_{t+1}|-|E_t|)
=\sum_{t=a}^{b-1}(A_t^{\mathrm{ret}}-D_t)=A^{\mathrm{ret}}-D ,
\end{aligned}
$$

where $D=\sum_{t=a}^{b-1}D_t$. The active tick count $M_{\mathrm{act}}$ counts a tick with both operations once. Since $\mathbf1_{\{A_t^{\mathrm{ret}}+D_t>0\}}\le A_t^{\mathrm{ret}}+D_t$, it obeys

$$
\begin{aligned}
M_{\mathrm{act}}
&=\sum_{t=a}^{b-1}\mathbf1_{\{A_t^{\mathrm{ret}}+D_t>0\}}
\le A^{\mathrm{ret}}+D\\
&=|E_a|+2A^{\mathrm{ret}}-|E_b|
\le |E_a|+2|\mathcal E_b\setminus\mathcal E_a|.
\end{aligned}
$$

**III. Entropy Summation**

For trajectory variables $X_a,\ldots,X_b$ and the specified set $J$ of $K$ ticks, nonnegativity of conditional entropy gives

$$
\begin{aligned}
H_S(X_a,\ldots,X_b)-H_S(X_a)
&=\sum_{t=a}^{b-1}H_S(X_{t+1}\mid X_a,\ldots,X_t)\\
&\ge \sum_{t\in J}H_S(X_{t+1}\mid X_a,\ldots,X_t)\ge \epsilon K.
\end{aligned}
$$

Q.E.D.

**In Plain English:**  
Section 1.3.6.1 formalizes the properties of the QBD proof regarding backward accumulation.

---

### 1.3.6.2 Type-Theoretic Validation via Lean 4 Core {#1.3.6.2}

:::note[**Lean 4 Encoding of Backward Accumulation via Append-Only Ledgers and Edit-History Balance**]
:::

Type-theoretic certification of the occurrence accumulation and edge-count balance bounds established in **Backward Accumulation** <Ref id="1.3.6" label="§1.3.6" /> proceeds via the following verification strategy:

1.  **Model:** Duplicate-free append-only occurrence ledgers, fixed-vertex asymmetric loop-free edit histories, and half-open window sums represent cumulative historical accumulation and edge balance.
2.  **Certified Claims:** The module certifies pairwise disjointness of per-tick increments, monotonic ledger inclusion, occurrence growth lower bounds, edge-count telescoping, and the uniform observation-ledger bound on active ticks in **Backward Accumulation** <Ref id="1.3.6.1" label="§1.3.6.1" />.
3.  **Scope Boundary:** The active-tick bound is certified for arbitrary fixed-vertex asymmetric edit histories. Concrete lifting of legal causal-graph substrate trajectories is certified in **Substrate Trajectory Realization** <Ref id="1.5.8" label="§1.5.8" />, and real-valued conditional Shannon entropy summation remains outside this combinatorial Core certificate.

```lean
module

public import QBD.Ch01.Defs

@[expose] public section

namespace QBD.Ch01

universe u

-- A cumulative ledger extends by appending the fresh records at each tick.
structure OccurrenceLedger (Ω : Type u) where
  occurrences : Nat → List Ω
  increments : Nat → List Ω
  nodup : ∀ t, (occurrences t).Nodup
  append_tick : ∀ t, occurrences (t + 1) = occurrences t ++ increments t

-- A fixed-vertex edit history with one retained record per insertion.
structure TemporalEditHistory (Ω : Type u) (N : Nat) where
  ledger : OccurrenceLedger Ω
  adjacency : Nat → LoopFreeAdjacency N
  asymmetric : ∀ t, AsymmetricAdjacency (adjacency t)
  insertions : Nat → Nat
  deletions : Nat → Nat
  records_per_insertion : ∀ t, insertions t = (ledger.increments t).length
  balance : ∀ t, edgeCount (adjacency (t + 1)) + deletions t = edgeCount (adjacency t) + insertions t

-- Sum a tick quantity over a finite window given its start and length.
def tickWindowSumFrom (f : Nat → Nat) (a : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => tickWindowSumFrom f a n + f (a + n)

-- Sum a tick quantity over the half-open interval `[a, b)`.
def tickWindowSum (f : Nat → Nat) (a b : Nat) : Nat := tickWindowSumFrom f a (b - a)

-- A natural indicator for a tick with at least one event of the specified kind.
def positiveTick (n : Nat) : Nat := if 0 < n then 1 else 0

-- Count ticks with an insertion or a deletion, counting a tick with both once.
def activeTickCount {Ω : Type u} {N : Nat} (history : TemporalEditHistory Ω N) (a b : Nat) : Nat :=
  tickWindowSum (fun t => positiveTick (history.insertions t + history.deletions t)) a b

-- Appending inserts precisely the disjoint increment at each step.
/-- The appended ledger is duplicate-free, so no occurrence in the new increment is already present. -/
theorem ledger_increment_fresh {Ω : Type u} (ledger : OccurrenceLedger Ω) (t : Nat) :
    (ledger.increments t).Nodup ∧
    ∀ ω, ω ∈ ledger.increments t → ω ∉ ledger.occurrences t := by
  have distinct := ledger.nodup (t + 1)
  rw [ledger.append_tick] at distinct
  obtain ⟨_, incrementDistinct, disjoint⟩ := List.nodup_append.1 distinct
  exact ⟨incrementDistinct, fun ω fresh old => disjoint ω old ω fresh rfl⟩

-- Every earlier ledger is included in every later ledger.
/-- Induction across ticks preserves each member of the earlier ledger through the append steps. -/
theorem ledger_monotone {Ω : Type u} (ledger : OccurrenceLedger Ω) {a b : Nat} (ordered : a ≤ b)
    {ω : Ω} (member : ω ∈ ledger.occurrences a) : ω ∈ ledger.occurrences b := by
  have retain : ∀ n, ω ∈ ledger.occurrences (a + n) := by
    intro n
    induction n with
    | zero => exact member
    | succ n ih =>
      change ω ∈ ledger.occurrences (a + n + 1)
      rw [ledger.append_tick]
      exact List.mem_append_left _ ih
  rw [← Nat.add_sub_of_le ordered]
  exact retain (b - a)

-- Increments at different ticks are disjoint.
/-- An occurrence added earlier is already present when the later fresh increment is appended. -/
theorem ledger_increments_disjoint {Ω : Type u} (ledger : OccurrenceLedger Ω) {s t : Nat}
    (ordered : s < t) {ω : Ω} (member : ω ∈ ledger.increments s) : ω ∉ ledger.increments t := by
  have recorded : ω ∈ ledger.occurrences (s + 1) := by
    rw [ledger.append_tick]
    exact List.mem_append_right _ member
  exact fun later => (ledger_increment_fresh ledger t).2 ω later (ledger_monotone ledger ordered recorded)

-- Pointwise comparison of tick quantities gives comparison of their interval totals.
/-- At each induction step, add the inequality for the newly included tick. -/
private theorem tickWindowSum_mono {f g : Nat → Nat} (pointwise : ∀ t, f t ≤ g t) (a b : Nat) :
    tickWindowSum f a b ≤ tickWindowSum g a b := by
  unfold tickWindowSum
  induction b - a with
  | zero => exact Nat.le_refl _
  | succ n ih => exact Nat.add_le_add ih (pointwise (a + n))

-- A tick sum distributes over addition of tick quantities.
/-- The sum of total insertions and total deletions counts the two edit kinds across the window. -/
private theorem tickWindowSum_add (f g : Nat → Nat) (a b : Nat) :
    tickWindowSum (fun t => f t + g t) a b = tickWindowSum f a b + tickWindowSum g a b := by
  unfold tickWindowSum
  induction b - a with
  | zero => rfl
  | succ n ih =>
    simp only [tickWindowSumFrom, ih]
    omega

-- The indicator for an active tick is bounded by its number of events.
/-- A positive natural is at least one, and the indicator is zero otherwise. -/
private theorem positiveTick_le (n : Nat) : positiveTick n ≤ n := by
  unfold positiveTick
  split <;> omega

-- The ledger size grows by the sum of the sizes of the increments.
/-- Induction sums the lengths of the disjoint appends over any ordered finite window. -/
theorem occurrence_growth {Ω : Type u} (ledger : OccurrenceLedger Ω) {a b : Nat} (ordered : a ≤ b) :
    (ledger.occurrences b).length = (ledger.occurrences a).length +
      tickWindowSum (fun t => (ledger.increments t).length) a b := by
  have growth : ∀ n, (ledger.occurrences (a + n)).length = (ledger.occurrences a).length +
      tickWindowSumFrom (fun t => (ledger.increments t).length) a n := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      change (ledger.occurrences (a + n + 1)).length = _
      rw [ledger.append_tick, List.length_append, ih, tickWindowSumFrom, Nat.add_assoc]
  calc
    (ledger.occurrences b).length = (ledger.occurrences (a + (b - a))).length := by
      rw [Nat.add_sub_of_le ordered]
    _ = _ := growth (b - a)

-- At least one new record at each counted tick gives at least that much growth.
/-- The sum of the positive-increment indicators is bounded by the total size of the increments. -/
theorem occurrence_growth_lower_bound {Ω : Type u} (ledger : OccurrenceLedger Ω) {a b K : Nat}
    (ordered : a ≤ b)
    (counted : K ≤ tickWindowSum (fun t => positiveTick (ledger.increments t).length) a b) :
    K ≤ (ledger.occurrences b).length - (ledger.occurrences a).length := by
  rw [occurrence_growth ledger ordered, Nat.add_sub_cancel_left]
  exact Nat.le_trans counted (tickWindowSum_mono (fun t => positiveTick_le (ledger.increments t).length) a b)

-- Total insertions equal the increase in the cumulative ledger size.
/-- One recorded occurrence per insertion identifies the insertion sum with occurrence growth. -/
theorem insertion_total_eq_growth {Ω : Type u} {N : Nat} (history : TemporalEditHistory Ω N)
    {a b : Nat} (ordered : a ≤ b) :
    tickWindowSum history.insertions a b =
      (history.ledger.occurrences b).length - (history.ledger.occurrences a).length := by
  rw [occurrence_growth history.ledger ordered, Nat.add_sub_cancel_left]
  have counts : history.insertions = fun t => (history.ledger.increments t).length :=
    funext history.records_per_insertion
  rw [counts]

-- The per-tick edge-count balance telescopes over the window.
/-- Add the next edit balance to the induction hypothesis and cancel the intermediate edge count. -/
theorem edge_count_telescopes {Ω : Type u} {N : Nat} (history : TemporalEditHistory Ω N)
    {a b : Nat} (ordered : a ≤ b) :
    edgeCount (history.adjacency b) + tickWindowSum history.deletions a b =
      edgeCount (history.adjacency a) + tickWindowSum history.insertions a b := by
  have telescope : ∀ n,
      edgeCount (history.adjacency (a + n)) + tickWindowSumFrom history.deletions a n =
      edgeCount (history.adjacency a) + tickWindowSumFrom history.insertions a n := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      have step := history.balance (a + n)
      change edgeCount (history.adjacency (a + n + 1)) + tickWindowSumFrom history.deletions a (n + 1) = _
      simp only [tickWindowSumFrom]
      omega
  have total := telescope (b - a)
  rwa [Nat.add_sub_of_le ordered] at total

-- Active ticks are bounded by the total number of edits.
/-- Counting at most one per tick is bounded by counting all insertions and deletions. -/
theorem active_ticks_le_edits {Ω : Type u} {N : Nat} (history : TemporalEditHistory Ω N) (a b : Nat) :
    activeTickCount history a b ≤ tickWindowSum history.insertions a b + tickWindowSum history.deletions a b := by
  rw [← tickWindowSum_add]
  exact tickWindowSum_mono (fun t => positiveTick_le (history.insertions t + history.deletions t)) a b

-- The active-tick bound retains the final edge count before weakening to ledger growth.
/-- Balance removes total deletions, leaving the start count and twice the number of insertions. -/
theorem active_tick_bound {Ω : Type u} {N : Nat} (history : TemporalEditHistory Ω N)
    {a b : Nat} (ordered : a ≤ b) :
    (activeTickCount history a b + edgeCount (history.adjacency b) ≤
      edgeCount (history.adjacency a) + 2 * tickWindowSum history.insertions a b) ∧
    (activeTickCount history a b ≤ edgeCount (history.adjacency a) +
      2 * ((history.ledger.occurrences b).length - (history.ledger.occurrences a).length)) := by
  have edits := active_ticks_le_edits history a b
  have balance := edge_count_telescopes history ordered
  have growth := insertion_total_eq_growth history ordered
  constructor <;> omega

-- The observation ledger gives a uniform bound on every finite preceding window.
/-- The initial adjacency occupies at most one direction per pair, and growth is at most
    the size `B` of the complete observation ledger. -/
theorem observation_active_tick_bound {Ω : Type u} {N : Nat} (history : TemporalEditHistory Ω N)
    {a b B : Nat} (ordered : a ≤ b) (observationSize : (history.ledger.occurrences b).length = B) :
    activeTickCount history a b ≤ N * (N - 1) / 2 + 2 * B := by
  have active := (active_tick_bound history ordered).2
  have edges := (asymmetric_adjacency_edge_bound _ (history.asymmetric a)).2
  omega

end QBD.Ch01

#print axioms QBD.Ch01.ledger_increment_fresh
#print axioms QBD.Ch01.ledger_monotone
#print axioms QBD.Ch01.active_tick_bound
#print axioms QBD.Ch01.observation_active_tick_bound
```

**Verification Summary:**

The machine-checked proofs establish append-only ledger disjointness, linear occurrence growth, edge-count telescoping, and the uniform observation-ledger bound on active ticks for fixed-vertex asymmetric edit histories. Concrete instantiation on causal-graph substrate trajectories is certified in **Substrate Trajectory Realization** <Ref id="1.5.8" label="§1.5.8" />, and conditional Shannon entropy lower bounds on stochastic trajectories remain outside this combinatorial formalization. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the ledger and edit-balance claims of **Backward Accumulation** <Ref id="1.3.6" label="§1.3.6" />.

**In Plain English:**  
Section 1.3.6.2 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---

### 1.3.7 Lemma: Finite State Recurrence {#1.3.7}

:::info[**Finite State Recurrence via Recurrence of Asymmetric Directed Adjacency**]
:::

Let $V$ be a fixed finite vertex set of size $N$ and $E_t$ an irreflexive, asymmetric directed adjacency. Among $3^{\binom{N}{2}}+1$ observations there are two with equal adjacency, and their cumulative occurrence sets differ if a record is added between the two snapshots.

**In Plain English:**  
Section 1.3.7 formalizes the properties of the QBD lemma regarding finite state recurrence.

---

### 1.3.7.1 Proof: Finite State Recurrence {#1.3.7.1}

:::tip[**Finite State Recurrence via Pigeonhole Counting on the Asymmetric Adjacency Projection**]
:::

**I. Coordinates of the Asymmetric Adjacency Projection**

Fix a vertex set $V$ of size $N$ with a total ordering on its elements, and let $P_{\mathrm{un}}=\{(u,v)\in V^2:u<v\}$ denote the set of unordered distinct vertex pairs in canonical increasing order, so that $|P_{\mathrm{un}}|=\binom{N}{2}=N(N-1)/2$. Because an active adjacency is irreflexive and asymmetric (**Causal Graph Substrate** <Ref id="1.4.1" label="§1.4.1" />), each pair $(u,v)\in P_{\mathrm{un}}$ realizes exactly one of three mutually exclusive states in $E_t$: absent ($0$), forward $(u,v)\in E_t$ ($1$), or reverse $(v,u)\in E_t$ ($2$). Writing $\sigma_t(u,v)\in\{0,1,2\}$ for this ternary state gives

$$
|P_{\mathrm{un}}|=\binom{N}{2}=\frac{N(N-1)}{2},\qquad
E_t\longmapsto (\sigma_t(p))_{p\in P_{\mathrm{un}}}\in\{0,1,2\}^{P_{\mathrm{un}}}.
$$

Two different asymmetric edge sets differ on at least one unordered pair, so this map is injective. The cardinality of the target is

$$
|\{0,1,2\}^{P_{\mathrm{un}}}|=\prod_{p\in P_{\mathrm{un}}}3=3^{|P_{\mathrm{un}}|}=3^{\binom{N}{2}}.
$$

**II. Repeated Projection**

For $m=3^{\binom{N}{2}}+1$ observation ticks $t_1<\cdots<t_m$, suppose all adjacencies were distinct. Injectivity would give

$$
3^{\binom{N}{2}}+1
=m
=|\{E_{t_1},\ldots,E_{t_m}\}|
\le |\{0,1,2\}^{P_{\mathrm{un}}}|=3^{\binom{N}{2}},
$$

a contradiction. Hence $E_s=E_t$ for two distinct observation ticks $s<t$.

**III. Separation of the Occurrence Records**

For a creation occurrence $\omega$ recorded after $s$ and by $t$, the cumulative sets satisfy

$$
\omega\in\mathcal E_t\setminus\mathcal E_s,\qquad
\mathcal E_t=\mathcal E_s\sqcup(\mathcal E_t\setminus\mathcal E_s),
\qquad
(E_s,\mathcal E_s)\ne(E_t,\mathcal E_t).
$$

In the record-level example, $e=(a,b)$ has initial occurrence $\omega_0=(a,b,0,h_0)$. A deletion at tick one and fresh creation $\omega_2=(a,b,2,h_2)$ at tick two give

$$
\begin{aligned}
E_0&=\{e\}, &\mathcal E_0&=\{\omega_0\},\\
E_1&=E_0\setminus\{e\}=\varnothing,
&\mathcal E_1&=\mathcal E_0\cup\varnothing=\{\omega_0\},\\
E_2&=E_1\cup\{e\}=\{e\},
&\mathcal E_2&=\mathcal E_1\sqcup\{\omega_2\}=\{\omega_0,\omega_2\}.
\end{aligned}
$$

The birth coordinates distinguish $\omega_2$ from $\omega_0$. Thus

$$
E_0=E_2,\qquad
\mathcal E_0=\mathcal E_1\subsetneq\mathcal E_2,\qquad
(E_0,\mathcal E_0)\ne(E_2,\mathcal E_2).
$$

The example separates recurrence of the adjacency projection from recurrence of the record (**Finite State Recurrence** <Ref id="1.3.7" label="§1.3.7" />).

Q.E.D.

**In Plain English:**  
Section 1.3.7.1 formalizes the properties of the QBD proof regarding finite state recurrence.

---

### 1.3.7.2 Type-Theoretic Validation via Lean 4 Core {#1.3.7.2}

:::note[**Lean 4 Encoding of Finite State Recurrence via Pigeonhole Counting and Ledger Separation**]
:::

Type-theoretic certification of the adjacency recurrence and ledger separation claims established in **Finite State Recurrence** <Ref id="1.3.7" label="§1.3.7" /> proceeds via the following verification strategy:

1.  **Model:** Irreflexive, asymmetric Boolean adjacencies on a fixed finite vertex set, injective ternary encodings of unordered distinct pairs, snapshot-ledger pairs, and a concrete three-tick deletion-and-reinsertion sequence represent adjacency recurrence and occurrence identity.
2.  **Certified Claims:** The module certifies guaranteed adjacency repetition among $3^{\binom{N}{2}}+1$ asymmetric observations, separation of full snapshot-ledger pairs whenever an intervening record is appended, and the explicit three-tick example separating recurrent adjacency from ledger identity in **Finite State Recurrence** <Ref id="1.3.7.1" label="§1.3.7.1" />.
3.  **Scope Boundary:** The vertex set cardinality is held fixed and recurrence applies strictly to the asymmetric loop-free adjacency projection. Dynamical transition probabilities and variable-vertex state spaces remain outside this finite combinatorial certificate.

```lean
module

public import QBD.Ch01.L1_3_6_BackwardAccumulation

@[expose] public section

namespace QBD.Ch01

universe u

/-- More observations than asymmetric loop-free adjacencies force a recurrent adjacency. -/
theorem finite_state_recurrence (N : Nat)
    (observations : Fin (3 ^ (N * (N - 1) / 2) + 1) → LoopFreeAdjacency N)
    (asymmetric : ∀ k, AsymmetricAdjacency (observations k)) :
    ∃ i j, i < j ∧ observations i = observations j := by
  let encode : {adj : LoopFreeAdjacency N // AsymmetricAdjacency adj} → Fin (3 ^ (N * (N - 1) / 2)) :=
    fun adj => asymmetricAdjacencyCode N adj.1
  have encode_inj : ∀ ⦃a b : {adj : LoopFreeAdjacency N // AsymmetricAdjacency adj}⦄,
      encode a = encode b → a = b := by
    intro a b h
    exact Subtype.ext (asymmetricAdjacencyCode_injective a.2 b.2 h)
  obtain ⟨i, j, hij, hEq⟩ := finite_trajectory_recurrence _ encode encode_inj
    (fun k => ⟨observations k, asymmetric k⟩)
  exact ⟨i, j, hij, congrArg Subtype.val hEq⟩

-- A newly recorded occurrence distinguishes even snapshots with equal adjacency.
/-- Equality of the snapshot-ledger pairs would preserve membership in their second components. -/
theorem ledger_separates_recurrent_adjacency {Ω : Type u} {N : Nat} (earlier later : LoopFreeAdjacency N)
    (oldLedger newLedger : List Ω) (ω : Ω) (recorded : ω ∈ newLedger) (fresh : ω ∉ oldLedger) :
    (earlier, oldLedger) ≠ (later, newLedger) := by
  intro equal
  have sameLedger : oldLedger = newLedger := congrArg Prod.snd equal
  exact fresh (sameLedger.symm ▸ recorded)

/-- An insertion anywhere between two observations distinguishes their full snapshot-ledger pairs. -/
theorem intervening_record_separates_observations {Ω : Type u} {N : Nat}
    (history : TemporalEditHistory Ω N) {a t b : Nat} (started : a ≤ t) (finished : t < b)
    {ω : Ω} (fresh : ω ∈ history.ledger.increments t) :
    (history.adjacency a, history.ledger.occurrences a) ≠
      (history.adjacency b, history.ledger.occurrences b) := by
  have added : ω ∈ history.ledger.occurrences (t + 1) := by
    rw [history.ledger.append_tick]
    exact List.mem_append_right _ fresh
  exact ledger_separates_recurrent_adjacency _ _ _ _ ω (ledger_monotone _ finished added)
    (fun old => (ledger_increment_fresh _ t).2 ω fresh (ledger_monotone _ started old))

-- An occurrence in the two-vertex deletion and reinsertion example.
structure ThreeTickOccurrence where
  edge : OffDiagonal 2
  birth : Nat
  height : Nat

-- The ordered edge used for both occurrences in the example.
def threeTickEdge : OffDiagonal 2 := ⟨0, 1, by decide⟩

-- The initial occurrence, with its initial height zero.
def threeTickInitial : ThreeTickOccurrence := ⟨threeTickEdge, 0, 0⟩

-- The fresh occurrence born when the edge is reinserted at tick two.
def threeTickRecreated : ThreeTickOccurrence := ⟨threeTickEdge, 2, 1⟩

-- The active edge is absent at the middle tick and present at both endpoints.
def threeTickAdjacency (tick : Fin 3) : LoopFreeAdjacency 2 := fun edge =>
  if tick.val = 1 then false else decide (edge.source = threeTickEdge.source ∧ edge.target = threeTickEdge.target)

-- The deletion leaves the ledger intact, and the reinsertion appends its occurrence.
def threeTickLedger (tick : Fin 3) : List ThreeTickOccurrence :=
  if tick.val = 2 then [threeTickInitial, threeTickRecreated] else [threeTickInitial]

-- The three-tick example has recurrent adjacency and distinct cumulative ledgers.
/-- Reinsertion restores the active pair at tick two, while the birth tick distinguishes the
    new occurrence and its append distinguishes the endpoint snapshots with their ledgers. -/
theorem three_tick_ledger_example :
    (∀ edge, threeTickAdjacency 0 edge =
      decide (edge.source = threeTickEdge.source ∧ edge.target = threeTickEdge.target)) ∧
    (∀ edge, threeTickAdjacency 1 edge = false) ∧
    threeTickLedger 0 = [threeTickInitial] ∧ threeTickLedger 1 = [threeTickInitial] ∧
    threeTickLedger 2 = [threeTickInitial, threeTickRecreated] ∧ threeTickInitial ≠ threeTickRecreated ∧
    threeTickAdjacency 0 = threeTickAdjacency 2 ∧ threeTickLedger 0 ≠ threeTickLedger 2 ∧
    (threeTickAdjacency 0, threeTickLedger 0) ≠ (threeTickAdjacency 2, threeTickLedger 2) := by
  have different : threeTickInitial ≠ threeTickRecreated := by
    intro equal
    have birth := congrArg ThreeTickOccurrence.birth equal
    cases birth
  have fresh : threeTickRecreated ∉ threeTickLedger 0 := by
    simp [threeTickLedger, Ne.symm different]
  have recorded : threeTickRecreated ∈ threeTickLedger 2 := by simp [threeTickLedger]
  have differentLedger : threeTickLedger 0 ≠ threeTickLedger 2 := by
    intro equal
    exact fresh (equal.symm ▸ recorded)
  exact ⟨fun _ => rfl, fun _ => rfl, rfl, rfl, rfl, different, rfl, differentLedger,
    ledger_separates_recurrent_adjacency _ _ _ _ _ recorded fresh⟩

end QBD.Ch01

#print axioms QBD.Ch01.finite_state_recurrence
#print axioms QBD.Ch01.intervening_record_separates_observations
#print axioms QBD.Ch01.three_tick_ledger_example
```

**Verification Summary:**

The machine-checked proofs establish that more than $3^{\binom{N}{2}}$ asymmetric observations on a fixed finite vertex set force a repeated directed adjacency, while any intervening appended record distinguishes the corresponding snapshot-ledger pairs, as demonstrated explicitly by the three-tick deletion-and-reinsertion example. Recurrence applies solely to the fixed-vertex adjacency projection and does not constrain dynamical transition laws. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the logical claims of **Finite State Recurrence** <Ref id="1.3.7" label="§1.3.7" />.

**In Plain English:**  
Section 1.3.7.2 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---

### 1.3.8 Lemma: Supertask Impossibility {#1.3.8}

:::info[**Supertask Impossibility via Bound on Sequential Execution in Finite Duration**]
:::

Let sequential steps have nonoverlapping physical durations of at least $\tau_0>0$. The number of complete steps in a physical interval of length $T_{\mathrm{phys}}$ is bounded by $\lfloor T_{\mathrm{phys}}/\tau_0\rfloor$.

**In Plain English:**  
A uniform positive lower bound on step length limits the number of nonoverlapping steps in a finite interval.

---

### 1.3.8.1 Proof: Supertask Impossibility {#1.3.8.1}

:::tip[**Supertask Impossibility via Summation of Minimum Step Durations**]
:::

**I. Interval Order**

Let the physical observation interval be $[A,B]$ with $B-A=T_{\mathrm{phys}}$. The $m$ complete steps correspond to ordered intervals

$$
A\le a_1\le b_1\le a_2\le b_2\le\cdots\le a_m\le b_m\le B,
\qquad b_j-a_j\ge\tau_0>0.
$$

Logical indices count the steps, and the inequalities above concern the stipulated physical durations (**Global Logical Time** <Ref id="1.3.3" label="§1.3.3" />).

**II. Adding Step Durations and Gaps**

For $m\ge1$, write the full length as

$$
\begin{aligned}
B-A
&=(a_1-A)+\sum_{j=1}^{m}(b_j-a_j)
  +\sum_{j=1}^{m-1}(a_{j+1}-b_j)+(B-b_m)\\
&\ge \sum_{j=1}^{m}(b_j-a_j)
\ge \sum_{j=1}^{m}\tau_0=m\tau_0.
\end{aligned}
$$

For $m=0$ the same inequality holds since $T_{\mathrm{phys}}\ge0$.

**III. Integer Bound and Exclusion of an Infinite List**

Dividing by $\tau_0$ gives $m\le T_{\mathrm{phys}}/\tau_0$. Since $m$ is an integer,

$$
m\le\left\lfloor\frac{T_{\mathrm{phys}}}{\tau_0}\right\rfloor .
$$

An infinite family would contain $K=\lfloor T_{\mathrm{phys}}/\tau_0\rfloor+1$ distinct intervals. In increasing order of their left endpoints they still satisfy $A\le a_1$, $b_j\le a_{j+1}$ for $j<K$, and $b_K\le B$. The gaps in the duration sum are therefore nonnegative, and

$$
T_{\mathrm{phys}}=B-A\ge\sum_{j=1}^K(b_j-a_j)
\ge K\tau_0
=\left(\left\lfloor T_{\mathrm{phys}}/\tau_0\right\rfloor+1\right)\tau_0
>T_{\mathrm{phys}} .
$$

The strict inequality follows from the floor bound and $\tau_0>0$. The contradiction excludes an infinite list of steps (**Supertask Impossibility** <Ref id="1.3.8" label="§1.3.8" />).

Q.E.D.

**In Plain English:**  
Section 1.3.8.1 formalizes the properties of the QBD proof regarding supertask impossibility.

---

### 1.3.8.2 Type-Theoretic Validation via Lean 4 Core {#1.3.8.2}

:::note[**Lean 4 Encoding of Supertask Impossibility via Ordered Step-Interval Induction**]
:::

Type-theoretic certification of the sequential step bound and exclusion of unbounded step families established in **Supertask Impossibility** <Ref id="1.3.8" label="§1.3.8" /> proceeds via the following verification strategy:

1.  **Model:** Ordered, nonoverlapping natural-number step intervals bounded within a finite observation window and sharing a common positive minimum duration represent sequential physical execution.
2.  **Certified Claims:** The module certifies the accumulated duration inequality, the integer quotient upper bound on complete steps, and the impossibility of fitting one more step than that floor bound in **Supertask Impossibility** <Ref id="1.3.8.1" label="§1.3.8.1" />.
3.  **Scope Boundary:** Step endpoints and minimum durations are modeled in discrete natural-number duration units with a stipulated positive lower bound. Real-valued ordered step intervals and Archimedean infinite-supertask exclusion are certified separately in **Type-Theoretic Validation via Lean 4 and Mathlib** <Ref id="1.3.8.3" label="§1.3.8.3" />.

```lean
module

public import QBD.Ch01.Defs

@[expose] public section

namespace QBD.Ch01

-- Ordered, nonoverlapping intervals with a common minimum duration.
structure OrderedStepIntervals (A B τ m : Nat) where
  start : Fin m → Nat
  finish : Fin m → Nat
  first : ∀ j, j.val = 0 → A ≤ start j
  last : ∀ j, j.val + 1 = m → finish j ≤ B
  order : ∀ i j, i.val + 1 = j.val → finish i ≤ start j
  duration : ∀ j, start j + τ ≤ finish j

-- All step durations fit within the available physical duration.
/-- Each interval end is at least the observation start plus the accumulated duration floors.
    Applying the end bound at the last interval gives the result, with zero steps vacuous. -/
theorem supertask_duration_sum {A B τ m : Nat} (_observation : A ≤ B)
    (steps : OrderedStepIntervals A B τ m) : m * τ ≤ B - A := by
  have accumulated : ∀ (j : Nat) (inRange : j < m), A + (j + 1) * τ ≤ steps.finish ⟨j, inRange⟩ := by
    intro j
    induction j with
    | zero =>
      intro inRange
      have first := steps.first ⟨0, inRange⟩ rfl
      have duration := steps.duration ⟨0, inRange⟩
      rw [Nat.one_mul]
      omega
    | succ j ih =>
      intro inRange
      let previous : Fin m := ⟨j, Nat.lt_trans (Nat.lt_succ_self j) inRange⟩
      let current : Fin m := ⟨j + 1, inRange⟩
      have earlier := ih previous.isLt
      have gap := steps.order previous current rfl
      have duration := steps.duration current
      change A + (j + 1) * τ ≤ steps.finish previous at earlier
      change A + (j + 1 + 1) * τ ≤ steps.finish current
      rw [Nat.succ_mul]
      omega
  cases m with
  | zero => simp
  | succ m =>
    have finish := steps.last ⟨m, Nat.lt_succ_self m⟩ rfl
    have total := accumulated m (Nat.lt_succ_self m)
    omega

-- A positive minimum duration bounds the number of sequential steps.
/-- Natural division takes the floor of the available duration divided by the minimum. -/
theorem supertask_step_bound {A B τ m : Nat} (observation : A ≤ B) (positive : 0 < τ)
    (steps : OrderedStepIntervals A B τ m) : m ≤ (B - A) / τ :=
  (Nat.le_div_iff_mul_le positive).2 (supertask_duration_sum observation steps)

-- One more than the finite step bound cannot fit.
/-- A family with `floor ((B - A) / τ) + 1` steps would violate the duration bound. -/
theorem supertask_impossibility {A B τ : Nat} (observation : A ≤ B) (positive : 0 < τ) :
    OrderedStepIntervals A B τ ((B - A) / τ + 1) → False := by
  intro steps
  exact (Nat.not_succ_le_self _) (supertask_step_bound observation positive steps)

end QBD.Ch01

#print axioms QBD.Ch01.supertask_step_bound
#print axioms QBD.Ch01.supertask_impossibility
```

**Verification Summary:**

The machine-checked proofs confirm that sequential nonoverlapping intervals with a positive minimum duration fit at most the integer floor of the observation window divided by that minimum, excluding any family exceeding that bound. The formalization uses natural-number duration units and treats the positive duration floor as an explicit premise. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the discrete execution bounds of **Supertask Impossibility** <Ref id="1.3.8" label="§1.3.8" />.

**In Plain English:**  
Section 1.3.8.2 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---

### 1.3.8.3 Type-Theoretic Validation via Lean 4 and Mathlib {#1.3.8.3}

:::note[**Lean 4 Encoding of Supertask Impossibility via Real Intervals and Archimedean Exclusion**]
:::

Type-theoretic certification of the real-valued step-interval bound, Archimedean infinite-supertask exclusion, and emergent physical-time path bound established in **Supertask Impossibility** <Ref id="1.3.8" label="§1.3.8" /> proceeds via the following verification strategy:

1.  **Model:** Ordered nonoverlapping real step intervals inside a finite real observation window, positive real minimum step durations, the Archimedean property of the real numbers, and emergent physical-time path functionals represent continuous-duration execution.
2.  **Certified Claims:** The module certifies the real accumulated duration inequality, the floor upper bound on complete real step intervals, exclusion of any finite family exceeding that bound, impossibility of any infinite real supertask via the Archimedean property of the reals, and the step-count floor bound for directed paths under emergent physical time in **Supertask Impossibility** <Ref id="1.3.8.1" label="§1.3.8.1" />.
3.  **Scope Boundary:** The positive real duration floor per step is supplied as an explicit hypothesis. Relativistic coordinate transformations and continuous-field proper-time metrics remain outside this real-interval certificate.

```lean
module

public import QBD.Ch01.Defs
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Tactic.Linarith

@[expose] public section

namespace QBDMathlib.Ch01

open QBD QBD.Ch01

/-- Ordered, nonoverlapping real intervals with a common minimum duration. -/
structure RealOrderedStepIntervals (A B τ : ℝ) (m : Nat) where
  start : Fin m → ℝ
  finish : Fin m → ℝ
  first : ∀ j, j.val = 0 → A ≤ start j
  last : ∀ j, j.val + 1 = m → finish j ≤ B
  order : ∀ i j, i.val + 1 = j.val → finish i ≤ start j
  duration : ∀ j, start j + τ ≤ finish j

theorem real_supertask_duration_sum {A B τ : ℝ} {m : Nat} (observation : A ≤ B)
    (steps : RealOrderedStepIntervals A B τ m) : (m : ℝ) * τ ≤ B - A := by
  have accumulated (j : Nat) (within : j < m) :
      A + ((j + 1 : Nat) : ℝ) * τ ≤ steps.finish ⟨j, within⟩ := by
    induction j with
    | zero =>
      have first := steps.first ⟨0, within⟩ rfl
      have duration := steps.duration ⟨0, within⟩
      simpa only [Nat.zero_add, Nat.cast_one, one_mul] using (add_le_add_left first τ).trans duration
    | succ j ih =>
      let previous : Fin m := ⟨j, Nat.lt_trans (Nat.lt_succ_self j) within⟩
      let current : Fin m := ⟨j + 1, within⟩
      have earlier := ih previous.isLt
      have gap := steps.order previous current rfl
      have duration := steps.duration current
      change A + ((j + 1 : Nat) : ℝ) * τ ≤ steps.finish previous at earlier
      change A + ((j + 1 + 1 : Nat) : ℝ) * τ ≤ steps.finish current
      push_cast at earlier ⊢
      linarith
  cases m with
  | zero => simpa using sub_nonneg.mpr observation
  | succ m =>
    have finish := steps.last ⟨m, Nat.lt_succ_self m⟩ rfl
    have total := accumulated m (Nat.lt_succ_self m)
    linarith

theorem real_supertask_step_bound {A B τ : ℝ} {m : Nat} (observation : A ≤ B)
    (positive : 0 < τ) (steps : RealOrderedStepIntervals A B τ m) :
    m ≤ Nat.floor ((B - A) / τ) :=
  Nat.le_floor ((le_div_iff₀ positive).2 (real_supertask_duration_sum observation steps))

theorem real_supertask_impossibility {A B τ : ℝ} (observation : A ≤ B) (positive : 0 < τ) :
    RealOrderedStepIntervals A B τ (Nat.floor ((B - A) / τ) + 1) → False :=
  fun steps => Nat.not_succ_le_self _ (real_supertask_step_bound observation positive steps)

theorem no_infinite_real_supertask {A B τ : ℝ} (positive : 0 < τ) :
    ¬ ∃ start finish : Nat → ℝ, A ≤ start 0 ∧
      (∀ n, start n + τ ≤ finish n) ∧ (∀ n, finish n ≤ start (n + 1)) ∧
      (∀ n, finish n ≤ B) := by
  rintro ⟨start, finish, first, duration, order, last⟩
  have observation : A ≤ B := by linarith [duration 0, last 0]
  obtain ⟨m, tooMany⟩ := exists_nat_gt ((B - A) / τ)
  let finiteSteps : RealOrderedStepIntervals A B τ m :=
    { start := fun j => start j.val
      finish := fun j => finish j.val
      first := fun j zero => by simpa only [zero] using first
      last := fun j _ => last j.val
      order := fun i j adjacent => by simpa only [← adjacent] using order i.val
      duration := fun j => duration j.val }
  exact (not_lt_of_ge ((le_div_iff₀ positive).2
    (real_supertask_duration_sum observation finiteSteps))) tooMany

theorem emergent_time_path_step_bound {V : Type*} {a b : V} {A B τ : ℝ}
    (G : TimestampedGraph V) (f : Nat → List Nat → ℝ) (p : DirectedPath G.toDiGraph a b)
    (duration : ∀ (n : Nat) hs, (n : ℝ) * τ ≤ f n hs) (positive : 0 < τ)
    (within : emergentPhysicalTime G f p ≤ B - A) :
    p.length ≤ Nat.floor ((B - A) / τ) :=
  Nat.le_floor ((le_div_iff₀ positive).2 ((duration p.length (p.edges.map G.H)).trans within))

end QBDMathlib.Ch01

#print axioms QBDMathlib.Ch01.real_supertask_duration_sum
#print axioms QBDMathlib.Ch01.real_supertask_step_bound
#print axioms QBDMathlib.Ch01.real_supertask_impossibility
#print axioms QBDMathlib.Ch01.no_infinite_real_supertask
#print axioms QBDMathlib.Ch01.emergent_time_path_step_bound
```

**Verification Summary:**

The machine-checked proofs extend supertask exclusion to real-valued ordered step intervals, certify the exact real floor step bound, rule out infinite real supertasks via the Archimedean property, and bound directed path lengths under emergent physical time. Relativistic spacetime coordinate transformations remain outside this real-analysis module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the real-duration claims of **Supertask Impossibility** <Ref id="1.3.8" label="§1.3.8" />.

**In Plain English:**  
Section 1.3.8.3 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 and mathlib.

---

### 1.3.9 Lemma: Finite Capacity of History Encodings {#1.3.9}

:::info[**Finite Capacity of History Encodings via Injective Encoding of Occurrence Histories**]
:::

Let $f:\mathcal H_{\mathrm{hist}}\to S$ inject a family of distinguishable histories into a finite set of $M_{\mathrm{st}}$ states, so $|\mathcal H_{\mathrm{hist}}|\le M_{\mathrm{st}}$. For a comb with its $K$ terminating alternatives and final continuing history included in $\mathcal H_{\mathrm{hist}}$, and for a binary continuing-prefix tree with all depth-$K$ histories included in $\mathcal H_{\mathrm{hist}}$, the respective bounds are

$$
K+1\le M_{\mathrm{st}},\qquad 2^K\le M_{\mathrm{st}}.
$$

**In Plain English:**  
Section 1.3.9 formalizes the properties of the QBD lemma regarding finite capacity of history encodings.

---

### 1.3.9.1 Proof: Finite Capacity of History Encodings {#1.3.9.1}

:::tip[**Finite Capacity of History Encodings via Pigeonhole Counting and Prefix Induction**]
:::

**I. Encoding**

The histories counted here are distinct records of occurrences (**Finite Capacity of History Encodings** <Ref id="1.3.9" label="§1.3.9" />) (**Backward Accumulation** <Ref id="1.3.6" label="§1.3.6" />).

The image is a subset of the state set, so $|\mathcal H_{\mathrm{hist}}|=|f(\mathcal H_{\mathrm{hist}})|\le |S|=M_{\mathrm{st}}$.

**II. Comb**

Two alternatives that terminate at different branch points differ at the earlier point, where one continues and the other terminates. The final continuing history also differs from every terminated alternative at its branch point. Hence $K+1\le|\mathcal H_{\mathrm{hist}}|\le M_{\mathrm{st}}$.

**III. Full Continuing Branches**

Let $P_j$ be the set of continuing prefixes of depth $j$, with $n_j=|P_j|$. The single root gives $n_0=1=2^0$. For $j<K$, every child has one parent. If $c(p)$ counts the continuing children of $p$, then

$$
n_{j+1}=\sum_{p\in P_j}c(p)\ge\sum_{p\in P_j}2=2n_j .
$$

The induction hypothesis $n_j\ge2^j$ gives $n_{j+1}\ge2\cdot2^j=2^{j+1}$. In particular, $2^K\le n_K$. The depth-$K$ histories are included in $\mathcal H_{\mathrm{hist}}$, so $2^K\le n_K\le|\mathcal H_{\mathrm{hist}}|\le M_{\mathrm{st}}$.

Q.E.D.

**In Plain English:**  
Section 1.3.9.1 formalizes the properties of the QBD proof regarding finite capacity of history encodings.

---

### 1.3.9.2 Type-Theoretic Validation via Lean 4 Core {#1.3.9.2}

:::note[**Lean 4 Encoding of Finite History Capacity via Comb Traces and Binary Prefix Trees**]
:::

Type-theoretic certification of the comb and binary-tree capacity bounds established in **Finite Capacity of History Encodings** <Ref id="1.3.9" label="§1.3.9" /> proceeds via the following verification strategy:

1.  **Model:** Boolean comb traces indexed by stop position, finite continuing-prefix trees with two distinct children per parent, and injective mappings into a finite state space represent distinguishable history families.
2.  **Certified Claims:** The module certifies pairwise distinctness of retained comb traces, exponential level growth of continuing binary prefix trees, and both the linear comb bound and logarithmic binary depth bound in **Finite Capacity of History Encodings** <Ref id="1.3.9.1" label="§1.3.9.1" />.
3.  **Scope Boundary:** Injectivity of the present-state encoding and retention of the specified comb or binary branch alternatives are supplied as explicit premises. Relating branch depth to elapsed logical ticks requires separate dynamical assumptions outside this combinatorial certificate.

```lean
module

public import QBD.Ch01.Defs

@[expose] public section

namespace QBD.Ch01

-- A comb trace continues at branch `j` exactly when `j` precedes its stop index.
def combTrace {K : Nat} (stop : Fin (K + 1)) : Fin K → Bool :=
  fun branch => decide (branch.val < stop.val)

-- A retained comb history is a trace of one of the possible stop indices.
def CombHistory (K : Nat) := {trace : Fin K → Bool // ∃ stop : Fin (K + 1), trace = combTrace stop}

-- The `K` stops and the final continuing trace are pairwise distinct.
/-- At the earlier of two distinct stop indices, that trace terminates and the other continues. -/
theorem comb_traces_distinct {K : Nat} {i j : Fin (K + 1)} (equal : combTrace i = combTrace j) : i = j := by
  have disagree {p q : Fin (K + 1)} (before : p.val < q.val) (same : combTrace p = combTrace q) : False := by
    let branch : Fin K := ⟨p.val, by have bound := q.isLt; omega⟩
    have atBranch := congrFun same branch
    change decide (p.val < p.val) = decide (p.val < q.val) at atBranch
    simp [before] at atBranch
  rcases Nat.lt_trichotomy i.val j.val with before | same | after
  · exact False.elim (disagree before equal)
  · exact Fin.ext same
  · exact False.elim (disagree after equal.symm)

-- Encoding every retained comb trace requires at least `K + 1` states.
/-- Compose the distinct stop traces with the encoding, then apply finite capacity. -/
theorem comb_history_capacity {K M : Nat} (encode : CombHistory K → Fin M)
    (injective : ∀ ⦃i j⦄, encode i = encode j → i = j) : K + 1 ≤ M ∧ K ≤ M - 1 := by
  let history (stop : Fin (K + 1)) : CombHistory K := ⟨combTrace stop, ⟨stop, rfl⟩⟩
  have states := injective_history_capacity (fun s => encode (history s)) (by
    intro i j equal
    exact comb_traces_distinct (congrArg Subtype.val (injective equal)))
  exact ⟨states, by omega⟩

-- Finite levels of a continuing-prefix tree with two selected children per parent.
structure BinaryPrefixTree (K : Nat) where
  levelSize : Nat → Nat
  root : levelSize 0 = 1
  parent : ∀ j, j < K → Fin (levelSize (j + 1)) → Fin (levelSize j)
  children : ∀ j, j < K → Fin (levelSize j) → Fin 2 → Fin (levelSize (j + 1))
  parent_of_child : ∀ j (within : j < K) p b, parent j within (children j within p b) = p
  distinct_children : ∀ j (within : j < K) p {a b},
    children j within p a = children j within p b → a = b

-- Distinct parents and branch choices contribute distinct children.
/-- The parent map recovers the parent index, and within that parent the two children differ. -/
theorem binary_prefix_level_doubles {K : Nat} (tree : BinaryPrefixTree K) {j : Nat} (within : j < K) :
    2 * tree.levelSize j ≤ tree.levelSize (j + 1) := by
  let parentIndex (i : Fin (2 * tree.levelSize j)) : Fin (tree.levelSize j) :=
    ⟨i.val / 2, by have bound := i.isLt; omega⟩
  let branch (i : Fin (2 * tree.levelSize j)) : Fin 2 := ⟨i.val % 2, by omega⟩
  refine injective_history_capacity (fun i => tree.children j within (parentIndex i) (branch i)) ?_
  intro i l equal
  have sameParent := congrArg (tree.parent j within) equal
  rw [tree.parent_of_child, tree.parent_of_child] at sameParent
  have sameBranch : branch i = branch l := by
    rw [sameParent] at equal
    exact tree.distinct_children j within (parentIndex l) equal
  have rows : i.val / 2 = l.val / 2 := congrArg Fin.val sameParent
  have columns : i.val % 2 = l.val % 2 := congrArg Fin.val sameBranch
  exact Fin.ext (by omega)

-- Every level up to the depth has at least the corresponding power of two prefixes.
/-- Start with one root and multiply the lower bound by two at each continuing level. -/
theorem binary_prefix_level_bound {K : Nat} (tree : BinaryPrefixTree K) {j : Nat} (within : j ≤ K) :
    2 ^ j ≤ tree.levelSize j := by
  induction j with
  | zero => rw [tree.root]; exact Nat.le_refl _
  | succ j ih =>
    rw [Nat.pow_succ, Nat.mul_comm (2 ^ j)]
    exact Nat.le_trans (Nat.mul_le_mul_left 2 (ih (Nat.le_of_succ_le within)))
      (binary_prefix_level_doubles tree (Nat.lt_of_succ_le within))

-- Encoding all depth-`K` prefixes requires at least `2 ^ K` states.
/-- Depth growth and injective capacity give the power bound, hence the floor-logarithm bound. -/
theorem binary_history_capacity {K M : Nat} (tree : BinaryPrefixTree K)
    (encode : Fin (tree.levelSize K) → Fin M)
    (injective : ∀ ⦃i j⦄, encode i = encode j → i = j) :
    2 ^ K ≤ M ∧ (1 ≤ M → K ≤ Nat.log2 M) := by
  have states := Nat.le_trans (binary_prefix_level_bound tree (Nat.le_refl K))
    (injective_history_capacity encode injective)
  exact ⟨states, fun positive => (Nat.le_log2 (Nat.ne_of_gt positive)).2 states⟩

end QBD.Ch01

#print axioms QBD.Ch01.comb_history_capacity
#print axioms QBD.Ch01.binary_history_capacity
```

**Verification Summary:**

The machine-checked proofs establish that encoding all retained comb traces requires at least $K + 1$ states and that encoding all depth-$K$ prefixes of a continuing binary tree requires at least $2^K$ states, yielding the corresponding linear and logarithmic depth bounds. Relating branch depth to logical time and verifying retention of termination records remain outside this finite counting module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the branching capacity claims of **Finite Capacity of History Encodings** <Ref id="1.3.9" label="§1.3.9" />.

**In Plain English:**  
Section 1.3.9.2 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---

### 1.3.10 Lemma: Departure After an Infinite Hold {#1.3.10}

:::info[**Exclusion of Positive Probability for Departure from an Infinite Hold**]
:::

Let $(X_t)_{t\in\mathbb Z}$ be a time-homogeneous Markov chain on a countable state space.
Then the probability of a departure from a state occupied at every preceding tick is zero.

**In Plain English:**  
A time-homogeneous Markov chain on a countable state space has zero probability of leaving a state it has occupied at every preceding tick.

---

### 1.3.10.1 Proof: Departure After an Infinite Hold {#1.3.10.1}

:::tip[**Exclusion of Departure via Geometric Holding Probabilities**]
:::

**I. Probability of a Finite Hold and Departure**

Let $S$ denote the countable state space and let $K$ denote the one-step transition kernel (**Departure After an Infinite Hold** <Ref id="1.3.10" label="§1.3.10" />). Let $x$ denote an arbitrary state in $S$, and let $s$ denote an arbitrary integer serving as the last holding tick. The next tick is $s+1$ under unit-step indexing (**Global Logical Time** <Ref id="1.3.3" label="§1.3.3" />). Let $p$ denote the probability $K(x,x)\in[0,1]$.

Let $m$ denote a positive integer. For $0\le j\le m+1$, define $B_{m,j}$ as the event that each listed state equals $x$.

$$
B_{m,j}=\bigcap_{i=0}^{j}\{X_{s-m+i}=x\},
\qquad 0\le j\le m+1.
$$

For $0\le j\le m$, let $t$ denote $s-m+j$. The intersection through index $j+1$ yields

$$
B_{m,j+1}=B_{m,j}\cap\{X_{t+1}=x\}.
$$

If $\Pr(B_{m,j})>0$, the inclusion $B_{m,j}\subseteq\{X_t=x\}$ implies $\Pr(X_t=x)>0$. Conditioning on $B_{m,j}$ specifies the successive states from $s-m$ through $t$. The reduction to conditioning on $X_t=x$ follows from the Markov property. Time homogeneity implies that the resulting conditional probability is $K(x,x)$. The successive equalities are

$$
\begin{aligned}
\Pr(B_{m,j+1})
&=\Pr(B_{m,j})\Pr(X_{t+1}=x\mid B_{m,j})\\
&=\Pr(B_{m,j})\Pr(X_{t+1}=x\mid X_t=x)\\
&=\Pr(B_{m,j})K(x,x)\\
&=p\Pr(B_{m,j}).
\end{aligned}
$$

If $\Pr(B_{m,j})=0$, the inclusion $B_{m,j+1}\subseteq B_{m,j}$ implies $\Pr(B_{m,j+1})=0=p\Pr(B_{m,j})$. The two cases establish the recurrence for every $0\le j\le m$.

At $j=0$, the one-term intersection $B_{m,0}=\{X_{s-m}=x\}$ and the convention $p^0=1$ yield $\Pr(B_{m,0})=\Pr(X_{s-m}=x)p^0$. For $0\le j\le m$, the recurrence and the induction hypothesis $\Pr(B_{m,j})=\Pr(X_{s-m}=x)p^j$ yield

$$
\Pr(B_{m,j+1})
=p\Pr(B_{m,j})
=p\Pr(X_{s-m}=x)p^j
=\Pr(X_{s-m}=x)p^{j+1}.
$$

In particular, $B_{m,m}$ records a hold through tick $s$, and $B_{m,m+1}=B_{m,m}\cap\{X_{s+1}=x\}$ records a hold through the next tick as well. Define $C_m$ as the event of a finite hold followed by departure, namely $B_{m,m}\setminus B_{m,m+1}$. The disjoint decomposition of $B_{m,m}$ into $C_m$ and $B_{m,m+1}$ and the two induction values yield

$$
\begin{aligned}
\Pr(C_m)
&=\Pr(B_{m,m})-\Pr(B_{m,m+1})\\
&=\Pr(X_{s-m}=x)p^m-\Pr(X_{s-m}=x)p^{m+1}\\
&=\Pr(X_{s-m}=x)p^m(1-p)\\
&\le p^m(1-p).
\end{aligned}
$$

**II. Probability of an Infinite Hold for a Fixed State and Tick**

Define $A_{x,s}$ as the event that the chain occupies $x$ through every tick up to $s$ and departs at $s+1$.

$$
A_{x,s}=\{X_{s+1}\ne x\}\cap\bigcap_{t\le s}\{X_t=x\}.
$$

The intersection is countable. For every $m\ge1$, the conditions defining $A_{x,s}$ include all $m+1$ holding conditions in $B_{m,m}$ and the departure condition at $s+1$. These conditions imply $A_{x,s}\subseteq C_m$. Consequently $\Pr(A_{x,s})$ is bounded by $\Pr(C_m)$ in the chain

$$
0\le\Pr(A_{x,s})\le\Pr(C_m)\le p^m(1-p).
$$

For $p=0$ and $m\ge1$, the factor $p^m$ is zero. For $p=1$, the factor $1-p$ is zero. The zero upper bound in each case implies $\Pr(A_{x,s})=0$.

For $0<p<1$, define $\delta$ as $(1-p)/p$. Then $\delta>0$ and $1+\delta=(p+1-p)/p=1/p$. The binomial expansion yields

$$
(1+\delta)^m
=1+m\delta+\sum_{k=2}^{m}\binom{m}{k}\delta^k
\ge 1+m\delta ,
$$

with the sum empty at $m=1$. Taking reciprocals of the positive lower bound yields

$$
0\le\Pr(A_{x,s})
\le (1-p)p^m
=\frac{1-p}{(1+\delta)^m}
\le\frac{1-p}{1+m\delta}.
$$

For any $\varepsilon>0$, the choice of an integer $m>(1-p)/(\varepsilon\delta)$ implies $1+m\delta>(1-p)/\varepsilon$. Dividing $1-p$ by this positive denominator yields a bound strictly less than $\varepsilon$. If $\Pr(A_{x,s})$ were positive, $\varepsilon=\Pr(A_{x,s})$ would imply $\Pr(A_{x,s})<\Pr(A_{x,s})$. This contradiction establishes $\Pr(A_{x,s})=0$ also for $0<p<1$.

**III. Exhaustion by Finite Sets of States and Ticks**

Let $i$ denote an injection from $S$ into $\mathbb N_0$. Its existence follows from countability of $S$. For $n\in\mathbb N_0$, define $F_n$ as the set of pairs satisfying both index bounds and define $U_n$ as the union of the corresponding events.

$$
F_n=\{(x,s)\in S\times\mathbb Z:i(x)\le n,\ |s|\le n\},
\qquad U_n=\bigcup_{(x,s)\in F_n}A_{x,s}.
$$

The index condition selects at most $n+1$ states, and the ticks are among $-n,-n+1,\ldots,n$, a list of $2n+1$ integers. The number of pairs in $F_n$ is bounded by the product $(n+1)(2n+1)$. Finite subadditivity and the fixed-pair result yield

$$
0\le\Pr(U_n)
\le\sum_{(x,s)\in F_n}\Pr(A_{x,s})
=\sum_{(x,s)\in F_n}0
=0.
$$

The sets $F_n$ are increasing. For any pair $(x,s)$, the integer $n=\max\{i(x),|s|\}$ satisfies both membership conditions, which implies $(x,s)\in F_n$. This establishes that every pair appears in the exhaustion.

**IV. Probability of Departure at an Arbitrary Tick**

Let $A$ denote the event of departure from a state held at every preceding tick. Every outcome in $A$ specifies a holding state $x$ and a last holding tick $s$, which implies membership in $A_{x,s}$ and in some $U_n$. Conversely, every outcome in a $U_n$ belongs to an $A_{x,s}$ and satisfies the defining conditions of $A$. The two inclusions establish $A=\bigcup_{n\ge0} U_n$.

Define $D_0$ as $U_0$ and, for $n\ge1$, define $D_n$ as $U_n\setminus U_{n-1}$. For $j<n$, the inclusion $D_j\subseteq U_j\subseteq U_{n-1}$ implies $D_j\cap D_n=\varnothing$. Every outcome in some $U_n$ belongs to $D_j$ at its least such index $j$, and every $D_n$ lies in $U_n$. These inclusions and the pairwise disjointness establish that $A$ is the disjoint union of the $D_n$. The inequalities $0\le\Pr(D_n)\le\Pr(U_n)=0$ imply $\Pr(D_n)=0$ for each $n$. Countable additivity yields

$$
\Pr(A)=\sum_{n=0}^{\infty}\Pr(D_n)=\sum_{n=0}^{\infty}0=0.
$$

Q.E.D.

**In Plain English:**  
Section 1.3.10.1 formalizes the properties of the QBD proof regarding departure after an infinite hold.

---

### 1.3.10.2 Type-Theoretic Validation via Lean 4 and Mathlib {#1.3.10.2}

:::note[**Lean 4 Encoding of Departure After an Infinite Hold via Measure-Theoretic Geometric Decay**]
:::

Type-theoretic certification of the zero-probability departure result established in **Departure After an Infinite Hold** <Ref id="1.3.10" label="§1.3.10" /> proceeds via the following verification strategy:

1.  **Model:** A probability space with a two-sided integer-indexed process on a countable state space, the past $\sigma$-algebra filtration $\mathcal{F}_{\le t} = \bigsqcup_{u \le t} \sigma(X_u)$, a time-homogeneous Markov transition law, holding-event intersections, and countable unions over states and ticks represent infinite holds and departures.
2.  **Certified Claims:** The module derives the geometric holding recurrence directly from the time-homogeneous Markov transition law on $\mathcal{F}_{\le t}$, certifies countable-union nullity of departure from any infinite hold, and unifies the finite-ledger active-tick bound with countable `SnapshotState N` Markov dynamics (`finite_ledger_nonempty_active_past_null`) in **Departure After an Infinite Hold** <Ref id="1.3.10.1" label="§1.3.10.1" />.
3.  **Scope Boundary:** The probability proof starts from the time-homogeneous Markov property on a countable state space. External schedule changes that violate time homogeneity remain outside this measure-theoretic certificate.

```lean
module

public import QBD.Ch01.L1_3_6_BackwardAccumulation
public import Mathlib.MeasureTheory.Measure.Typeclasses.Probability
public import Mathlib.MeasureTheory.Measure.Real
public import Mathlib.Analysis.SpecificLimits.Basic

@[expose] public section

open MeasureTheory Filter Set
open scoped ENNReal Topology

namespace QBDMathlib.Ch01

variable {Ω S : Type*}

/-- The first `j + 1` observations in the window starting at `s - m`. -/
def holdPrefix (X : ℤ → Ω → S) (x : S) (s : ℤ) (m j : ℕ) : Set Ω :=
  ⋂ i : Fin (j + 1), {ω | X (s - (m : ℤ) + (i.val : ℤ)) ω = x}

def finiteHoldDeparture (X : ℤ → Ω → S) (x : S) (s : ℤ) (m : ℕ) : Set Ω :=
  holdPrefix X x s m m \ holdPrefix X x s m (m + 1)

def infiniteHoldDeparture (X : ℤ → Ω → S) (x : S) (s : ℤ) : Set Ω :=
  {ω | (∀ t ≤ s, X t ω = x) ∧ X (s + 1) ω ≠ x}

def someInfiniteHoldDeparture (X : ℤ → Ω → S) : Set Ω :=
  {ω | ∃ x s, ω ∈ infiniteHoldDeparture X x s}

variable [MeasurableSpace Ω]

/-- The time-homogeneous Markov holding law on the finite prefixes, including null prefixes. -/
def HoldingRecurrence (μ : Measure Ω) (X : ℤ → Ω → S) (p : S → ℝ) : Prop :=
  ∀ x s m j, j ≤ m →
    μ (holdPrefix X x s m (j + 1)) = ENNReal.ofReal (p x) * μ (holdPrefix X x s m j)

theorem holdPrefix_measure (μ : Measure Ω) {X : ℤ → Ω → S} {p : S → ℝ}
    (law : HoldingRecurrence μ X p) (x : S) (s : ℤ) (m j : ℕ) (bound : j ≤ m + 1) :
    μ (holdPrefix X x s m j) = ENNReal.ofReal (p x) ^ j * μ (holdPrefix X x s m 0) := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [law x s m j (Nat.le_of_succ_le_succ bound), ih (Nat.le_of_succ_le bound), pow_succ']
    rw [mul_assoc]

omit [MeasurableSpace Ω] in
private theorem holdPrefix_succ_subset (X : ℤ → Ω → S) (x : S) (s : ℤ) (m j : ℕ) :
    holdPrefix X x s m (j + 1) ⊆ holdPrefix X x s m j := by
  intro ω member
  refine Set.mem_iInter.mpr fun i => ?_
  exact Set.mem_iInter.mp member i.castSucc

omit [MeasurableSpace Ω] in
private theorem infinite_subset_finite (X : ℤ → Ω → S) (x : S) (s : ℤ) (m : ℕ) :
    infiniteHoldDeparture X x s ⊆ finiteHoldDeparture X x s m := by
  rintro ω ⟨held, departed⟩
  constructor
  · refine Set.mem_iInter.mpr fun i => ?_
    change X (s - (m : ℤ) + (i.val : ℤ)) ω = x
    have hi := i.isLt
    exact held _ (by omega)
  · intro member
    have last := Set.mem_iInter.mp member (Fin.last (m + 1))
    change X (s - (m : ℤ) + ((m + 1 : ℕ) : ℤ)) ω = x at last
    have tick : s - (m : ℤ) + ((m + 1 : ℕ) : ℤ) = s + 1 := by omega
    exact departed (by simpa only [tick] using last)

variable [MeasurableSpace S] [MeasurableSingletonClass S]

theorem finite_hold_departure_measure_le (μ : Measure Ω) [IsProbabilityMeasure μ]
    {X : ℤ → Ω → S} (measurableX : ∀ t, Measurable (X t)) {p : S → ℝ}
    (law : HoldingRecurrence μ X p) (x : S) (s : ℤ) (m : ℕ) (p₀ : 0 ≤ p x) (p₁ : p x ≤ 1) :
    μ (finiteHoldDeparture X x s m) ≤ ENNReal.ofReal (p x ^ m * (1 - p x)) := by
  have prefixMeasurable (j : ℕ) : MeasurableSet (holdPrefix X x s m j) :=
    MeasurableSet.iInter fun i => (measurableSet_singleton x).preimage (measurableX _)
  have prefixReal (j : ℕ) (hj : j ≤ m + 1) :
      μ.real (holdPrefix X x s m j) = (p x) ^ j * μ.real (holdPrefix X x s m 0) := by
    simpa [measureReal_def, ENNReal.toReal_mul, ENNReal.toReal_pow, ENNReal.toReal_ofReal p₀] using
      congrArg ENNReal.toReal (holdPrefix_measure μ law x s m j hj)
  have nonneg : 0 ≤ p x ^ m * (1 - p x) := mul_nonneg (pow_nonneg p₀ _) (sub_nonneg.mpr p₁)
  apply (ENNReal.le_ofReal_iff_toReal_le (measure_ne_top μ _) nonneg).2
  change μ.real (finiteHoldDeparture X x s m) ≤ _
  rw [finiteHoldDeparture, measureReal_sdiff (holdPrefix_succ_subset X x s m m) (prefixMeasurable _),
    prefixReal m (Nat.le_succ _), prefixReal (m + 1) le_rfl]
  calc
    _ = (p x ^ m * (1 - p x)) * μ.real (holdPrefix X x s m 0) := by rw [pow_succ]; ring
    _ ≤ _ := mul_le_of_le_one_right nonneg measureReal_le_one

theorem infinite_hold_departure_at_null (μ : Measure Ω) [IsProbabilityMeasure μ]
    {X : ℤ → Ω → S} (measurableX : ∀ t, Measurable (X t)) {p : S → ℝ}
    (law : HoldingRecurrence μ X p) (x : S) (s : ℤ) (p₀ : 0 ≤ p x) (p₁ : p x ≤ 1) :
    μ (infiniteHoldDeparture X x s) = 0 := by
  have bounded (m : ℕ) :
      μ (infiniteHoldDeparture X x s) ≤ ENNReal.ofReal (p x ^ m * (1 - p x)) :=
    (measure_mono (infinite_subset_finite X x s m)).trans
      (finite_hold_departure_measure_le μ measurableX law x s m p₀ p₁)
  rcases eq_or_lt_of_le p₀ with zero | positive
  · exact nonpos_iff_eq_zero.mp (by simpa [← zero] using bounded 1)
  rcases eq_or_lt_of_le p₁ with one | subunit
  · exact nonpos_iff_eq_zero.mp (by simpa [one] using bounded 0)
  have decay : Tendsto (fun m : ℕ => p x ^ m * (1 - p x)) atTop (𝓝 0) := by
    simpa only [zero_mul] using (tendsto_pow_atTop_nhds_zero_of_lt_one positive.le subunit).mul_const (1 - p x)
  have decayMeasure : Tendsto (fun m : ℕ => ENNReal.ofReal (p x ^ m * (1 - p x))) atTop (𝓝 0) := by
    simpa only [Function.comp_def, ENNReal.ofReal_zero] using
      (ENNReal.continuous_ofReal.tendsto 0).comp decay
  exact nonpos_iff_eq_zero.mp (ge_of_tendsto decayMeasure (Eventually.of_forall bounded))

/-- A countable union over states and departure ticks exhausts the event. -/
theorem departure_after_infinite_hold [Countable S] (μ : Measure Ω) [IsProbabilityMeasure μ]
    {X : ℤ → Ω → S} (measurableX : ∀ t, Measurable (X t)) {p : S → ℝ}
    (law : HoldingRecurrence μ X p) (pBounds : ∀ x, 0 ≤ p x ∧ p x ≤ 1) :
    μ (someInfiniteHoldDeparture X) = 0 := by
  have exhaust : someInfiniteHoldDeparture X = ⋃ xs : S × ℤ, infiniteHoldDeparture X xs.1 xs.2 := by
    ext ω
    simp only [someInfiniteHoldDeparture, Set.mem_ofPred_eq, Set.mem_iUnion, Prod.exists]
  rw [exhaust]
  exact measure_iUnion_null fun ⟨x, s⟩ =>
    infinite_hold_departure_at_null μ measurableX law x s (pBounds x).1 (pBounds x).2

/-- The past σ-algebra generated by all observations `X u` with `u ≤ t`. -/
@[instance_reducible] def pastSigmaAlgebra (X : ℤ → Ω → S) (t : ℤ) : MeasurableSpace Ω :=
  ⨆ u : {u : ℤ // u ≤ t}, MeasurableSpace.comap (X u.1) ‹MeasurableSpace S›

/-- Two-sided time-homogeneous Markov transition law on the past σ-algebra filtration. -/
def IsTimeHomogeneousMarkov (μ : Measure Ω) (X : ℤ → Ω → S) (P : S → S → ℝ) : Prop :=
  (∀ x y, 0 ≤ P x y) ∧
  (∀ x y, P x y ≤ 1) ∧
  ∀ t x y A, MeasurableSet[pastSigmaAlgebra X t] A →
    μ ({ω | X (t + 1) ω = y} ∩ ({ω | X t ω = x} ∩ A)) =
      ENNReal.ofReal (P x y) * μ ({ω | X t ω = x} ∩ A)

/-- The geometric holding recurrence follows directly from the time-homogeneous Markov law. -/
theorem IsTimeHomogeneousMarkov.holdingRecurrence {μ : Measure Ω} {X : ℤ → Ω → S} {P : S → S → ℝ}
    (markov : IsTimeHomogeneousMarkov μ X P) :
    HoldingRecurrence μ X (fun x => P x x) := by
  intro x s m j _
  let t : ℤ := s - (m : ℤ) + (j : ℤ)
  have pastMeas : MeasurableSet[pastSigmaAlgebra X t] (holdPrefix X x s m j) := by
    refine MeasurableSet.iInter fun i => ?_
    have leT : s - (m : ℤ) + (i.val : ℤ) ≤ t := by
      have hi := i.isLt
      omega
    have comp : MeasurableSet[MeasurableSpace.comap (X (s - (m : ℤ) + (i.val : ℤ)))
        ‹MeasurableSpace S›] {ω | X (s - (m : ℤ) + (i.val : ℤ)) ω = x} :=
      ⟨{x}, measurableSet_singleton x, rfl⟩
    exact le_iSup (fun u : {u : ℤ // u ≤ t} =>
      MeasurableSpace.comap (X u.1) ‹MeasurableSpace S›) ⟨_, leT⟩ _ comp
  have prefixInter : {ω | X t ω = x} ∩ holdPrefix X x s m j = holdPrefix X x s m j := by
    ext ω
    constructor
    · exact fun h => h.2
    · intro h
      refine ⟨?_, h⟩
      simpa [t] using Set.mem_iInter.mp h (Fin.last j)
  have nextInter :
      {ω | X (t + 1) ω = x} ∩ ({ω | X t ω = x} ∩ holdPrefix X x s m j) =
        holdPrefix X x s m (j + 1) := by
    rw [prefixInter]
    ext ω
    constructor
    · rintro ⟨next, prev⟩
      refine Set.mem_iInter.mpr fun i => ?_
      refine Fin.lastCases ?_ ?_ i
      · have tick : s - (m : ℤ) + ((j : ℤ) + 1) = t + 1 := by omega
        simpa [tick] using next
      · intro k
        simpa using Set.mem_iInter.mp prev k
    · intro h
      refine ⟨?_, holdPrefix_succ_subset X x s m j h⟩
      have last := Set.mem_iInter.mp h (Fin.last (j + 1))
      have tick : s - (m : ℤ) + ((j : ℤ) + 1) = t + 1 := by omega
      simpa [tick] using last
  have step := markov.2.2 t x x (holdPrefix X x s m j) pastMeas
  rwa [nextInter, prefixInter] at step

/-- Departure after an infinite past hold has probability zero for any countable-state
    two-sided time-homogeneous Markov chain. -/
theorem markov_departure_after_infinite_hold [Countable S] (μ : Measure Ω)
    [IsProbabilityMeasure μ] {X : ℤ → Ω → S} (measurableX : ∀ t, Measurable (X t))
    {P : S → S → ℝ} (markov : IsTimeHomogeneousMarkov μ X P) :
    μ (someInfiniteHoldDeparture X) = 0 :=
  departure_after_infinite_hold μ measurableX markov.holdingRecurrence
    (fun x => ⟨markov.1 x x, markov.2.1 x x⟩)

/-- Fixed-vertex asymmetric snapshots paired with natural-number edge heights. -/
abbrev SnapshotState (N : ℕ) :=
  { adj : QBD.LoopFreeAdjacency N // QBD.AsymmetricAdjacency adj } ×
    (Fin N × Fin N → ℕ)

private instance finite_offDiagonal (N : ℕ) : Finite (QBD.OffDiagonal N) :=
  Finite.of_injective (fun e : QBD.OffDiagonal N => (e.source, e.target)) fun a b h => by
    cases a; cases b
    simp only [Prod.mk.injEq] at h
    obtain ⟨rfl, rfl⟩ := h
    rfl

/-- Sample paths with a nonempty past activity set bounded by at most `M` active ticks
    in every finite window ending at `sObs`. -/
def boundedNonemptyActivePast (X : ℤ → Ω → S) (sObs : ℤ) (M : ℕ) : Set Ω :=
  {ω | (∃ t < sObs, X (t + 1) ω ≠ X t ω) ∧
    ∀ a : ℤ, a ≤ sObs →
      ∃ T : Finset ℤ, T.card ≤ M ∧
        ∀ t : ℤ, a ≤ t → t < sObs → X (t + 1) ω ≠ X t ω → t ∈ T}

omit [MeasurableSpace Ω] [MeasurableSpace S] [MeasurableSingletonClass S] in
private theorem bounded_active_past_subset_departure (X : ℤ → Ω → S) (sObs : ℤ) (M : ℕ) :
    boundedNonemptyActivePast X sObs M ⊆ someInfiniteHoldDeparture X := by
  classical
  rintro ω ⟨⟨t0, ht0, hact0⟩, hbound⟩
  have hlower : ∃ a : ℤ, ∀ t < a, X (t + 1) ω = X t ω := by
    by_contra! hno
    have build : ∀ k : ℕ, ∃ f : Fin k → ℤ,
        StrictAnti f ∧ ∀ i, f i < sObs ∧ X (f i + 1) ω ≠ X (f i) ω := by
      intro k
      induction k with
      | zero => exact ⟨Fin.elim0, fun i => i.elim0, fun i => i.elim0⟩
      | succ k ih =>
        obtain ⟨f, hanti, hmem⟩ := ih
        let bnd : ℤ := match k with
          | 0 => sObs
          | k' + 1 => f (Fin.last k')
        obtain ⟨t, ht, hne⟩ := hno bnd
        have ht_obs : t < sObs := by
          cases k with
          | zero => exact ht
          | succ k' => exact lt_trans ht (hmem (Fin.last k')).1
        refine ⟨Fin.snoc f t, ?_, ?_⟩
        · intro i j hij
          revert hij
          refine Fin.lastCases ?_ ?_ j
          · refine Fin.lastCases (fun h => (lt_irrefl _ h).elim) ?_ i
            intro i' _
            simp only [Fin.snoc_castSucc, Fin.snoc_last]
            cases k with
            | zero => exact i'.elim0
            | succ k' =>
              have hle : f (Fin.last k') ≤ f i' := by
                rcases eq_or_lt_of_le (Fin.le_last i') with rfl | hlt
                · exact le_rfl
                · exact (hanti hlt).le
              exact lt_of_lt_of_le ht hle
          · intro j'
            refine Fin.lastCases (fun h => (not_lt_of_ge (Fin.le_last _) h).elim) ?_ i
            intro i' hij''
            simp only [Fin.snoc_castSucc]
            exact hanti (Fin.castSucc_lt_castSucc_iff.mp hij'')
        · intro i
          refine Fin.lastCases ?_ ?_ i
          · simpa only [Fin.snoc_last] using ⟨ht_obs, hne⟩
          · intro i'
            simpa only [Fin.snoc_castSucc] using hmem i'
    obtain ⟨f, hanti, hmem⟩ := build (M + 1)
    let a := f (Fin.last M)
    have ha : a ≤ sObs := (hmem (Fin.last M)).1.le
    obtain ⟨T, hTcard, hTmem⟩ := hbound a ha
    have hinj : Function.Injective f := hanti.injective
    have hsub : Finset.univ.image f ⊆ T := by
      intro x hx
      obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hx
      have hge : a ≤ f i := by
        rcases eq_or_lt_of_le (Fin.le_last i) with rfl | hlt
        · exact le_rfl
        · exact (hanti hlt).le
      exact hTmem (f i) hge (hmem i).1 (hmem i).2
    have hcard : M + 1 ≤ T.card := by
      calc
        M + 1 = (Finset.univ.image f).card := by
          rw [Finset.card_image_of_injective _ hinj, Finset.card_univ, Fintype.card_fin]
        _ ≤ T.card := Finset.card_le_card hsub
    omega
  obtain ⟨a, hbelow⟩ := hlower
  let S_act := (Finset.Ico a sObs).filter (fun t => X (t + 1) ω ≠ X t ω)
  have hne : S_act.Nonempty := by
    refine ⟨t0, Finset.mem_filter.mpr ⟨Finset.mem_Ico.mpr ⟨?_, ht0⟩, hact0⟩⟩
    by_contra! hlt
    exact hact0 (hbelow t0 hlt)
  let s := S_act.min' hne
  have hs_mem := Finset.mem_filter.mp (Finset.min'_mem S_act hne)
  have hs_act : X (s + 1) ω ≠ X s ω := hs_mem.2
  have hs_min : ∀ t < s, X (t + 1) ω = X t ω := by
    intro t ht
    by_contra hdiff
    have ht_ge : a ≤ t := by
      by_contra! hlt
      exact hdiff (hbelow t hlt)
    have ht_lt : t < sObs := lt_trans ht (Finset.mem_Ico.mp hs_mem.1).2
    have ht_in : t ∈ S_act := Finset.mem_filter.mpr ⟨Finset.mem_Ico.mpr ⟨ht_ge, ht_lt⟩, hdiff⟩
    exact not_le_of_gt ht (Finset.min'_le S_act t ht_in)
  have hhold : ∀ t ≤ s, X t ω = X s ω := by
    intro t ht
    have hsteps : ∀ n : ℕ, X (s - (n : ℤ)) ω = X s ω := by
      intro n
      induction n with
      | zero => simp
      | succ n ih =>
        have hlt : s - ((n + 1 : ℕ) : ℤ) < s := by omega
        have hstep := hs_min (s - ((n + 1 : ℕ) : ℤ)) hlt
        have hidx : s - ((n + 1 : ℕ) : ℤ) + 1 = s - (n : ℤ) := by omega
        rw [hidx] at hstep
        exact hstep.symm.trans ih
    have hsub : s - ((s - t).toNat : ℤ) = t := by omega
    have h := hsteps (s - t).toNat
    rwa [hsub] at h
  exact ⟨X s ω, s, hhold, hs_act⟩

/-- Unified §1.3.11 Part II bridge: for any two-sided time-homogeneous Markov chain of fixed-vertex
    asymmetric snapshots, a nonempty past activity set capped by the finite-ledger active-tick
    bound `N * (N - 1) / 2 + 2 * B` has probability zero. -/
theorem finite_ledger_nonempty_active_past_null (N : ℕ) (μ : Measure Ω) [IsProbabilityMeasure μ]
    [MeasurableSpace (SnapshotState N)] [MeasurableSingletonClass (SnapshotState N)]
    {X : ℤ → Ω → SnapshotState N} (measurableX : ∀ t, Measurable (X t))
    {P : SnapshotState N → SnapshotState N → ℝ} (markov : IsTimeHomogeneousMarkov μ X P)
    (sObs : ℤ) (B : ℕ) :
    μ (boundedNonemptyActivePast X sObs (N * (N - 1) / 2 + 2 * B)) = 0 :=
  measure_mono_null (bounded_active_past_subset_departure X sObs _)
    (markov_departure_after_infinite_hold μ measurableX markov)

end QBDMathlib.Ch01

#print axioms QBDMathlib.Ch01.holdPrefix_measure
#print axioms QBDMathlib.Ch01.finite_hold_departure_measure_le
#print axioms QBDMathlib.Ch01.infinite_hold_departure_at_null
#print axioms QBDMathlib.Ch01.departure_after_infinite_hold
#print axioms QBDMathlib.Ch01.IsTimeHomogeneousMarkov.holdingRecurrence
#print axioms QBDMathlib.Ch01.markov_departure_after_infinite_hold
#print axioms QBDMathlib.Ch01.finite_ledger_nonempty_active_past_null
```

**Verification Summary:**

The machine-checked proofs derive the geometric holding recurrence from the two-sided time-homogeneous Markov law on the past $\sigma$-algebra filtration, prove that finite-hold departure probabilities vanish asymptotically for every state and tick, and apply countable subadditivity to certify measure zero for departure after any infinite hold. Time-inhomogeneous transition laws remain outside this formalization. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the measure-theoretic claims of **Departure After an Infinite Hold** <Ref id="1.3.10" label="§1.3.10" />.

**In Plain English:**  
Section 1.3.10.2 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 and mathlib.

---

### 1.3.11 Proof: Temporal Finitude {#1.3.11}

:::tip[**Temporal Finitude via Assembly of Conditional History Bounds**]
:::

**I. Identification of the Count**

Let $\mathcal H$ denote the histories distinguished at observation and $\mathcal S$ the possible present states. The injective encoding $f:\mathcal H\to\mathcal S$ implies

$$
|\mathcal H|=|f(\mathcal H)|\le|\mathcal S|=M_{\mathrm{st}}.
$$

For one-tick extensions of a fixed past, let $\mathcal H_1\subseteq\mathcal H$ denote the distinct extensions from the frozen snapshot $g$. Under the trial hypotheses of **Finite Information Substrate** <Ref id="1.3.5" label="§1.3.5" />, each trial list in $S_g$ determines one extension and $|S_g|\le 2^{A_t+2C_t}$. Thus

$$
|\mathcal H_1|\le \min\{M_{\mathrm{st}},\,2^{A_t+2C_t}\}.
$$

Under the hypotheses of **Finite State Recurrence** <Ref id="1.3.7" label="§1.3.7" />, let $i<j$ index a pair with $E_i=E_j$. If a record is added between these observations, then $\mathcal E_i\ne\mathcal E_j$. For histories distinguished by their occurrence sets, equality of their adjacency images therefore precludes an injective encoding by adjacency alone.

**II. Branch Depth**

The two counting cases give (**Finite Capacity of History Encodings** <Ref id="1.3.9" label="§1.3.9" />)

$$
K+1\le M_{\mathrm{st}}\ \Longrightarrow\ K\le M_{\mathrm{st}}-1,\qquad
2^K\le M_{\mathrm{st}}\ \Longrightarrow\ K\le\lfloor\log_2 M_{\mathrm{st}}\rfloor .
$$

If unbounded candidate past length forces unbounded $K$, the uniform bound on $K$ excludes unbounded candidate past length.

In the active-tick case, assume a two-sided time-homogeneous Markov chain of snapshots $G_t=(V,E_t,H_t)$ on fixed finite $V$ with irreflexive asymmetric adjacency, natural-number edge labels, insertions of absent pairs, deletions of present pairs, unchanged labels on surviving edges, and a complete append-only ledger recording exactly one fresh occurrence per insertion.

The active-tick case uses the occurrence bound in **Backward Accumulation** <Ref id="1.3.6" label="§1.3.6" />. On a fixed $N$-vertex set with an asymmetric irreflexive adjacency, each unordered pair carries at most one edge. On a realization with a finite complete observation ledger of size $B$, the ledger at the start of any preceding finite interval is a subset of the observation ledger. Thus every preceding finite interval ending at that observation satisfies

$$
M_{\mathrm{act}}
\le |E_{\mathrm{start}}|+2|\mathcal E_{\mathrm{end}}\setminus\mathcal E_{\mathrm{start}}|
\le \binom N2+2B .
$$

If the prior history contained more than $\binom N2+2B$ active ticks, a finite interval beginning at the earliest of any $\binom N2+2B+1$ of them and ending at observation would violate the bound. Thus the set of prior active ticks is finite. If it is nonempty, let $s$ denote its least tick.

For tick $t$, let $P_t$ denote the inserted pairs and $Q_t$ the deleted pairs. The edit hypotheses imply

$$
Q_t\subseteq E_t,\qquad P_t\cap E_t=\varnothing,\qquad
E_{t+1}=(E_t\setminus Q_t)\cup P_t.
$$

For every $t<s$, $P_t=Q_t=\varnothing$ implies $E_{t+1}=E_t$. The fixed vertex set and unchanged surviving labels establish $G_{t+1}=G_t$. Chaining the equalities from $t$ up to $s$ gives $G_t=G_s$ for every $t\le s$. On tick $s$, the update and disjointness conditions give

$$
E_s\setminus E_{s+1}=Q_s,\qquad E_{s+1}\setminus E_s=P_s.
$$

At least one of $P_s,Q_s$ is nonempty, so $E_{s+1}\ne E_s$ and hence $G_{s+1}\ne G_s$. There are finitely many possible edge sets on the fixed vertex set, and the height assignments for each edge set form a finite product of countable sets. The snapshot state space is therefore countable. The event of a finite complete ledger and a nonempty active past is contained in the event of departure after an infinite hold for this time-homogeneous chain. Its probability is zero (**Departure After an Infinite Hold** <Ref id="1.3.10" label="§1.3.10" />).

**III. Physical Execution**

For an execution of $L$ complete sequential steps in a finite physical interval the separate duration premise gives (**Supertask Impossibility** <Ref id="1.3.8" label="§1.3.8" />)

$$
L\tau_0\le T_{\mathrm{phys}}.
$$

Q.E.D.

**In Plain English:**  
Section 1.3.11 formalizes the properties of the QBD proof regarding temporal finitude.

---

### 1.3.11.2 Type-Theoretic Validation via Lean 4 Core {#1.3.11.2}

:::note[**Lean 4 Encoding of Temporal Finitude via Complete Modular Capacity Assembly and Schedule Contradiction**]
:::

Type-theoretic certification of the complete finitary assembly and schedule contradiction established in **Temporal Finitude** <Ref id="1.3.4" label="§1.3.4" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports the certified Chapter 1 finiteness, backward-accumulation, recurrence, supertask, and branching-capacity modules alongside a zero-indexed consistency structure for the accumulating Grim Reaper schedule.
2.  **Certified Claims:** The module assembles the finite-capacity history encoding bounds (arbitrary histories, comb depth, and binary prefix-tree depth) in **Temporal Finitude** <Ref id="1.3.4" label="§1.3.4" /> and certifies the logical unsatisfiability of the Grim Reaper schedule in **Temporal Finitude** <Ref id="1.3.11" label="§1.3.11" />.
3.  **Scope Boundary:** Present-state encoding injectivity and schedule consistency premises are supplied as discrete hypotheses. Concrete instantiation on legal causal-graph substrate trajectories is certified in **Substrate Trajectory Realization** <Ref id="1.5.8" label="§1.5.8" />, while real-valued Shannon entropy, real Archimedean supertask exclusion, and the two-sided Markov departure result are certified separately in their companion Mathlib validations.

```lean
module

public import QBD.Ch01.L1_3_5_FiniteInformationSubstrate
public import QBD.Ch01.L1_3_6_BackwardAccumulation
public import QBD.Ch01.L1_3_7_FiniteStateRecurrence
public import QBD.Ch01.L1_3_8_SupertaskImpossibility
public import QBD.Ch01.L1_3_9_FiniteHistoryCapacity

@[expose] public section

namespace QBD.Ch01

-- The finite-capacity conclusions of Theorem 1.3.4 at a fixed state count.
structure TemporalFinitude (M : Nat) : Prop where
  histories : ∀ {h : Nat} (encode : Fin h → Fin M),
    (∀ ⦃i j⦄, encode i = encode j → i = j) → h ≤ M
  comb : ∀ {K : Nat} (encode : CombHistory K → Fin M),
    (∀ ⦃i j⦄, encode i = encode j → i = j) → K + 1 ≤ M ∧ K ≤ M - 1
  binary : ∀ {K : Nat} (tree : BinaryPrefixTree K) (encode : Fin (tree.levelSize K) → Fin M),
    (∀ ⦃i j⦄, encode i = encode j → i = j) → 2 ^ K ≤ M ∧ (1 ≤ M → K ≤ Nat.log2 M)

-- Theorem 1.3.4, assembled from finite capacity and the two branch counts.
/-- An injective present-state encoding bounds arbitrary histories, the comb depth, and the
    full continuing binary depth by their respective capacity inequalities. -/
theorem temporal_finitude (M : Nat) : TemporalFinitude M :=
  ⟨injective_history_capacity, comb_history_capacity, binary_history_capacity⟩

-- The zero-indexed action rule for the accumulating Grim Reaper schedule.
structure GrimReaperConsistency (acts : Nat → Bool) : Prop where
  none_forces_first : (∀ n, acts n = false) → acts 0 = true
  action_rules : ∀ n, acts n = true →
    (∀ m, n < m → acts m = false) ∧ ((∀ m, n + 1 < m → acts m = false) → acts (n + 1) = true)

-- No schedule satisfies the two action consistency conditions.
/-- Any action both forbids and forces the next indexed action. This makes all actions false,
    which in turn forces the first action. -/
theorem grim_reaper_unsatisfiable : ¬ ∃ acts : Nat → Bool, GrimReaperConsistency acts := by
  intro ⟨acts, consistent⟩
  have none (n : Nat) : acts n = false := by
    cases action : acts n with
    | false => rfl
    | true =>
      obtain ⟨earlierNone, successorMustAct⟩ := consistent.action_rules n action
      have forbidden := earlierNone (n + 1) (Nat.lt_succ_self n)
      have forced := successorMustAct (fun m earlier => earlierNone m (Nat.lt_trans (Nat.lt_succ_self n) earlier))
      rw [forbidden] at forced
      contradiction
  have forced := consistent.none_forces_first none
  rw [none 0] at forced
  contradiction

end QBD.Ch01

#print axioms QBD.Ch01.temporal_finitude
#print axioms QBD.Ch01.grim_reaper_unsatisfiable
```

**Verification Summary:**

The machine-checked proofs assemble the finite-capacity history-encoding bounds and certify unsatisfiability of the Grim Reaper schedule. Concrete instantiation on legal causal-graph substrate trajectories is certified in **Substrate Trajectory Realization** <Ref id="1.5.8" label="§1.5.8" />, and real-analytic entropy, real-interval supertasks, and two-sided Markov departure are certified in their companion Mathlib modules. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the assembled finitary claims of **Temporal Finitude** <Ref id="1.3.11" label="§1.3.11" />.

**In Plain English:**  
Section 1.3.11.2 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---

### 1.4.1 Definition: Causal Graph Substrate {#1.4.1}

:::tip[**Mathematical Characterization of the Relational Configuration Space as a Formal Architecture**]
:::

Let the **Causal Graph Substrate** at logical tick $t$ be the active spatial configuration $G_t=(V,E_t,H_t)$, where $V$ is a fixed finite vertex set, $E_t\subseteq V\times V$ is irreflexive and asymmetric, and $H_t:E_t\to\mathbb N_0$ records immutable causal heights of the active edge occurrences. Directed spatial cycles are permitted; the chronological order belongs to the distinct creation-event structure.

A creation occurrence is a record $\omega=(u,v,b,h)$ with birth tick $b\in\mathbb N_0$ and causal height $h\in\mathbb N_0$. At most one occurrence of a given ordered pair is created per tick. The active-occurrence map $\alpha_t:E_t\to\mathcal E_t$ identifies the current record and satisfies $H_t(u,v)=h(\alpha_t(u,v))$. The creation ledger $\mathcal E_t$ retains past occurrences after active deletion (**Historical Category** <Ref id="4.1.2" label="§4.1.2" />).

**Lean 4 (`QBD.Ch01.Defs`):**

```lean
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
```

**In Plain English:**  
The snapshot stores active directed pairs and heights. A separate ledger retains the creation occurrences.

---

### 1.4.2 Definition: Abstract Event {#1.4.2}

:::tip[**Formal Characterization of Event Vertices as Pre-Geometric Nodes**]
:::

Let $V = \{ v_1, v_2, \ldots, v_N \}$ be a finite set of vertices, where each element $v \in V$ is an **Abstract Event**. An abstract event is a structureless vertex that persists across snapshots and represents the intersection of causal influences. It possesses no intrinsic coordinates, spatial volume, or physical attributes independent of its incidence relations within the edge set $E$.

**Lean 4 (`QBD.Ch01.Defs`):**

```lean
/-- §1.4.2 A persistent abstract event in a fixed ambient vertex type. -/
abbrev AbstractEvent (N : Nat) := Fin N
```

**In Plain English:**  
An abstract event is a vertex that identifies an incidence site across snapshots.

---

### 1.4.3 Definition: Causal Relation {#1.4.3}

:::tip[**Formal Characterization of Causal Links as Directed Edges in the Active Graph**]
:::

Let $E \subseteq V \times V$ be a set of directed edges, where each ordered pair $e = (u, v) \in E$ is a **Causal Relation**. An edge $e$ represents a direct active link from source vertex $u$ to target vertex $v$. The relation is strictly asymmetric, satisfying:

$$
(u, v) \in E \implies (v, u) \notin E.
$$

**Lean 4 (`QBD.Ch01.Defs`):**

```lean
/-- §1.4.3 A causal relation is an ordered pair present in the active graph. -/
abbrev CausalRelation {N : Nat} (G : CausalGraphSubstrate N) :=
  {e : Edge (AbstractEvent N) // G.snapshot.E e = true}
```

**In Plain English:**  
A causal relation is an oriented pair in the active graph. Historical precedence is defined on creation occurrences.

---

### 1.4.4 Definition: Creation Timestamp {#1.4.4}

:::tip[**Formal Characterization of the Historical Edge Timestamp Mapping as a Formal Architecture**]
:::

Let the **Creation Timestamp** $H_t(e)$ denote the causal height of the active occurrence of $e$, distinct from its scheduler birth tick $b(e)$. For a new edge $e=(u,v)$ inserted during the transition from tick $t$ to tick $t+1$, its height is

$$
h_{\mathrm{new}}(u,v)=1+\max\bigl(\{H_t(x,u):(x,u)\in E_t\}\cup\{0\}\bigr),
\qquad \omega=(u,v,t+1,h_{\mathrm{new}}(u,v)).
$$

Existing occurrences retain their assigned heights. The initial substrate has $H_0(e)=0$. A deleted pair recreated later receives a new occurrence identifier even if its newly computed height equals an earlier height. The birth tick and height are both immutable coordinates of an occurrence; neither is a replacement for the other.

**Lean 4 (`QBD.Ch01.Defs`):**

```lean
/-- §1.4.4 The height of the active occurrence of a causal relation. -/
def creationTimestamp {N : Nat} (G : CausalGraphSubstrate N) (e : CausalRelation G) : Nat :=
  G.snapshot.H e.val

/-- §1.4.4 Height assigned to a new edge from `source`, using the input snapshot. -/
def newCreationHeight {N : Nat} (G : TimestampedGraph (AbstractEvent N))
    (source : AbstractEvent N) : Nat :=
  1 + G.incomingMaximum source
```

**In Plain English:**  
The creation timestamp is a height assigned from the incoming edges in the creation snapshot. The birth tick is recorded separately.

---

### 1.4.5 Theorem: Monotonicity of History {#1.4.5}

:::info[**Strict Monotonicity via Well-Foundedness of Causal Timestamp Sequences**]
:::

Let creation heights satisfy the source-side recurrence and let $\omega\mathrel D\eta$ mean that the edge occurrence $\omega$ is an incoming edge of the source of $\eta$ in the snapshot used to create $\eta$. Then $D^+$ is an irreflexive transitive relation on creation occurrences and every $D$-chain has strictly increasing heights; active spatial walks need not have increasing heights (**Creation Timestamp** <Ref id="1.4.4" label="§1.4.4" />).

**In Plain English:**  
Creation dependencies form a well-founded strict partial order. The recurrence gives the smallest admissible causal height at each occurrence.

---

### 1.4.6 Lemma: Irreflexivity of Timestamps {#1.4.6}

:::info[**Unsatisfiability of Recursive Timestamp Assignment via Self-Loops**]
:::

Let $e_{self} = (u, u)$ be a self-loop incident to a vertex $u$ in a graph $G$. The recursive timestamp assignment $H(e_{self}) = 1 + \max \left( \{H(e') \mid e' \in \text{In}(u)\} \cup \{0\} \right)$ is inconsistent and admits no stable timestamp assignment.

**In Plain English:**  
A self-loop cannot satisfy a stable height equation in which its own height is an input to its assignment.

---

### 1.4.6.1 Proof: Irreflexivity of Timestamps {#1.4.6.1}

:::tip[**Formal Stability Analysis via Self-Loop Timestamps**]
:::

**I. Fixed-Point Equation for a Self-Loop**

Let $e_*=(u,u)$ and suppose a stable timestamp $h=H(e_*)\in\mathbb N_0$ satisfies the stated recurrence (**Irreflexivity of Timestamps** <Ref id="1.4.6" label="§1.4.6" />). Put

$$
A=\{H(e'):e'\in\operatorname{In}(u)\}\cup\{0\},\qquad
m=\max A,\qquad h=1+m
$$

with the timestamp rule fixed above (**Creation Timestamp** <Ref id="1.4.4" label="§1.4.4" />). The self-loop is incoming to $u$, because its target is $u$:

$$
e_*=(u,u)\in\operatorname{In}(u)\quad\Longrightarrow\quad h\in A.
$$

**II. Maximum Bound and Contradiction**

Membership in $A$ gives $h\le m$. Substituting $m=h-1$ from the recurrence gives

$$
h\le m=h-1\quad\Longrightarrow\quad 0\le-1,
$$

which is false. Equivalently,

$$
h=1+m\ge1+h\quad\Longrightarrow\quad h-h\ge1\quad\Longrightarrow\quad0\ge1.
$$

The contradiction applies to every candidate finite value $h$.

**III. Pre-Insertion Value and Re-Evaluation**

Let $m_0$ be the maximum on the incoming edges before insertion. A provisional assignment $h_0=m_0+1$ gives the new incoming maximum

$$
m_1=\max\{m_0,h_0\}=h_0,
$$

because $h_0>m_0$. Re-evaluation of the same recurrence then requires

$$
h_1=1+m_1=h_0+1\ne h_0.
$$

The post-insertion update map is $\Psi(h)=1+\max\{m_0,h\}$. Its increment satisfies

$$
\Psi(h)-h=
\begin{cases}
1+m_0-h\ge1,&h\le m_0,\\
1+h-h=1,&h>m_0.
\end{cases}
$$

The iteration formula $h_j=m_0+j+1$ holds at $j=0$. If it holds at $j$, then

$$
\max\{m_0,h_j\}=h_j,\qquad h_{j+1}=1+h_j=m_0+(j+1)+1.
$$

Thus no finite provisional value is a fixed point:

$$
\boxed{e_*\in\operatorname{In}(u)\ \Longrightarrow\
\nexists h\in\mathbb N_0:\ h=1+\max\bigl(\{H(e'):e'\in\operatorname{In}(u),\ e'\ne e_*\}\cup\{0,h\}\bigr).}
$$

Q.E.D.

**In Plain English:**  
Section 1.4.6.1 formalizes the properties of the QBD proof regarding irreflexivity of timestamps.

---

### 1.4.6.2 Type-Theoretic Validation via Lean 4 Core {#1.4.6.2}

:::note[**Lean 4 Encoding of Timestamp Irreflexivity via Fixed-Point Obstruction and Birth-Rule Exclusion**]
:::

Type-theoretic certification of the self-loop fixed-point obstruction, timestamped-graph stability exclusion, and birth-rule irreflexivity established in **Irreflexivity of Timestamps** <Ref id="1.4.6" label="§1.4.6" /> proceeds via the following verification strategy:

1.  **Model:** Timestamped directed graphs with attained incoming height maxima, post-insertion re-evaluation iterates, and causal birth-rule dependency relations represent self-loop timestamp instability.
2.  **Certified Claims:** The module certifies the absence of any stable incoming self-loop timestamp in a timestamped graph, nonexistence of any finite fixed point for the post-insertion equation, exact linear divergence of re-evaluation iterates, and direct irreflexivity of transitive dependency reachability under causal birth rules in **Irreflexivity of Timestamps** <Ref id="1.4.6.1" label="§1.4.6.1" />.
3.  **Scope Boundary:** Self-loop exclusion is certified both algebraically and directly for timestamped graphs obeying causal birth rules. Concrete constructor proposal filtering is verified separately in Chapter 2.

```lean
module

public import QBD.Ch01.Defs

@[expose] public section

namespace QBD.Ch01

universe u

variable {Ω : Type u}

-- Post-insertion re-evaluation with the pre-insertion maximum held fixed.
def Ψ (m₀ h : Nat) : Nat := 1 + max m₀ h

-- Repeated re-evaluation from the provisional height.
def reEvalHeight (m₀ : Nat) : Nat → Nat
  | 0 => m₀ + 1
  | j + 1 => Ψ m₀ (reEvalHeight m₀ j)

-- The fixed-point obstruction from the incoming-height bound.
/-- A self-loop's height is bounded by the incoming maximum and cannot equal its successor. -/
theorem no_stable_self_loop_timestamp (h m : Nat) : ¬ (h ≤ m ∧ h = 1 + m) := by
  intro ⟨bound, recurrence⟩
  rw [recurrence, Nat.add_comm 1 m] at bound
  exact Nat.not_lt_of_ge bound (Nat.lt_succ_self m)

-- A self-loop contributes its own timestamp to the incoming maximum.
/-- When the active pair `(v, v)` belongs to the snapshot, its recursive incoming-maximum
    timestamp equation has no solution at an attained maximum of that snapshot. -/
theorem no_stable_incoming_self_loop_timestamp {V : Type u}
    (active : V × V → Prop) (height : V × V → Nat) (v : V) (m : Nat)
    (loop : active (v, v))
    (maximum : AttainedHeightMaximum (fun e => active e ∧ e.2 = v) height m) :
    height (v, v) ≠ 1 + m := by
  intro recurrence
  exact no_stable_self_loop_timestamp (height (v, v)) m
    ⟨maximum.1 (v, v) ⟨loop, rfl⟩, recurrence⟩

-- At least one unit of increase on each re-evaluation.
/-- The post-insertion maximum includes the candidate height, so re-evaluation adds at least one. -/
theorem re_eval_strict_increase (m₀ h : Nat) : h + 1 ≤ Ψ m₀ h := by
  unfold Ψ
  rw [Nat.add_comm 1 (max m₀ h)]
  exact Nat.succ_le_succ (Nat.le_max_right m₀ h)

-- Re-evaluation grows by at least one even when expressed as a difference.
/-- Subtracting the current height from the new height leaves at least one unit of increase. -/
theorem re_eval_increment (m₀ h : Nat) : 1 ≤ Ψ m₀ h - h := by
  exact Nat.le_sub_of_add_le (by rw [Nat.add_comm]; exact re_eval_strict_increase m₀ h)

-- The post-insertion equation has no fixed point.
/-- For every pre-insertion maximum, no candidate satisfies `h = 1 + max m₀ h`. -/
theorem no_stable_post_insertion_timestamp (m₀ h : Nat) : Ψ m₀ h ≠ h := by
  exact Nat.ne_of_gt (re_eval_strict_increase m₀ h)

-- No finite timestamp solves the explicit post-insertion equation.
/-- For every pre-insertion maximum `m₀`, the equation `h = 1 + max m₀ h` has no solution. -/
theorem no_post_insertion_solution (m₀ : Nat) : ¬ ∃ h : Nat, h = 1 + max m₀ h := by
  intro ⟨h, equation⟩
  exact no_stable_post_insertion_timestamp m₀ h equation.symm

-- Exact re-evaluation height after any number of steps.
/-- Starting at `m₀ + 1`, the iterate stays above `m₀` and grows by exactly one per step. -/
theorem re_eval_iterate_formula (m₀ j : Nat) : reEvalHeight m₀ j = m₀ + j + 1 := by
  induction j with
  | zero => rfl
  | succ j ih =>
    have bound : m₀ ≤ m₀ + j + 1 := Nat.le_trans (Nat.le_add_right m₀ j) (Nat.le_succ _)
    rw [reEvalHeight, ih, Ψ, Nat.max_eq_right bound, Nat.add_comm 1]
    exact congrArg (· + 1) (Nat.add_assoc m₀ j 1)

/-- Strict heights obstruct a return to the same occurrence. -/
theorem dependency_irreflexive {D : Ω → Ω → Prop} {h : Ω → Nat}
    (strict : StrictCausalMonotonicity D h) (ω : Ω) : ¬ Reachable D ω ω :=
  strict.dag ω

/-- An active loop contributes its own height to the maximum used to re-create it. -/
theorem no_stable_self_loop_in_timestamped_graph {N : Nat}
    (G : TimestampedGraph (AbstractEvent N)) (v : AbstractEvent N)
    (present : G.E (v, v) = true) : G.H (v, v) ≠ newCreationHeight G v := by
  have bound : G.H (v, v) ≤ G.incomingMaximum v := (G.incomingMaximum_spec v).1 v present
  unfold newCreationHeight
  omega

theorem birth_rules_dependency_irreflexive {birth : Ω → Nat} {D : Ω → Ω → Prop}
    {h : Ω → Nat} (birthRules : CausalBirthRules birth D)
    (source : SourceMaximumHeight birth D h) : ∀ ω, ¬ Reachable D ω ω := by
  have admissible := source_max_is_admissible birthRules source
  exact dependency_irreflexive (fun _ _ dependency => admissible.2 _ _ dependency)

end QBD.Ch01

#print axioms QBD.Ch01.no_stable_incoming_self_loop_timestamp
#print axioms QBD.Ch01.no_post_insertion_solution
#print axioms QBD.Ch01.dependency_irreflexive
#print axioms QBD.Ch01.no_stable_self_loop_in_timestamped_graph
#print axioms QBD.Ch01.birth_rules_dependency_irreflexive
```

**Verification Summary:**

The machine-checked proofs establish that no timestamped graph supports a stable self-loop under the incoming-maximum equation, that re-evaluation iterates diverge linearly, and that causal birth rules force irreflexivity of transitive dependency reachability. Concrete constructor proposal filtering is certified separately in Chapter 2. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the logical claims of **Irreflexivity of Timestamps** <Ref id="1.4.6" label="§1.4.6" />.

**In Plain English:**  
Section 1.4.6.2 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---

### 1.4.7 Lemma: Transitive Causal Monotonicity {#1.4.7}

:::info[**Monotonic Timestamp Progression along Directed Causal Chains by Inductive Path Extension**]
:::

Let $e_1,\ldots,e_k$ be a sequentially instantiated causal chain whose occurrence of $e_i$ remains incoming to the source when $e_{i+1}$ is created, for each $i<k$. Then $H(e_1)<\cdots<H(e_k)$, and for $k\ge2$ the endpoint bound is $H(e_k)\ge H(e_1)+k-1$ (**Creation Timestamp** <Ref id="1.4.4" label="§1.4.4" />).

**In Plain English:**  
Heights increase along chains whose earlier occurrences are active predecessors at the creation of the next occurrence.

---

### 1.4.7.1 Proof: Transitive Causal Monotonicity {#1.4.7.1}

:::tip[**Inductive Demonstration via Strict Timestamp Increase**]
:::

**I. Predecessor Membership at Creation**

Let $\omega_i$ be the occurrence of $e_i$ and put $h_i=h(\omega_i)$. The sequential-chain hypothesis means that, when $e_{i+1}$ is created from a snapshot $G_{t_i}$, its source is the target of $e_i$ and $e_i$ is still present there. Consequently

$$
h_i\in\{H_{t_i}(x,s(e_{i+1})):(x,s(e_{i+1}))\in E_{t_i}\}.
$$

**II. Consecutive Inequality**

The source-side recurrence (**Creation Timestamp** <Ref id="1.4.4" label="§1.4.4" />) therefore gives

$$
\begin{aligned}
h_{i+1}
&=1+\max\bigl(\{H_{t_i}(x,s(e_{i+1}))\}\cup\{0\}\bigr)\\
&\ge1+h_i>h_i.
\end{aligned}
$$

Here the set in the maximum ranges over the incoming edges of that source in the creation snapshot. Both the membership and the maximum refer to that same snapshot.

**III. Induction on the Chain**

For $j=1$, $h_j=h_1=h_1+j-1$. If $h_j\ge h_1+j-1$, then

$$
h_{j+1}\ge h_j+1\ge h_1+j=h_1+(j+1)-1.
$$

Induction proves $h_j\ge h_1+j-1$ for all $j\le k$. For $1\le i<j\le k$, the consecutive increments telescope:

$$
h_j-h_i=\sum_{\ell=i}^{j-1}(h_{\ell+1}-h_\ell)\ge\sum_{\ell=i}^{j-1}1=j-i>0.
$$

Thus $h_i<h_j$ for every ordered pair of distinct positions. This establishes the sequential-chain claim (**Transitive Causal Monotonicity** <Ref id="1.4.7" label="§1.4.7" />).

**IV. Conclusion**

$$
\boxed{h_1<\cdots<h_k,\qquad h_k\ge h_1+k-1.}
$$

Q.E.D.

**In Plain English:**  
Section 1.4.7.1 formalizes the properties of the QBD proof regarding transitive causal monotonicity.

---

### 1.4.7.2 Type-Theoretic Validation via Lean 4 Core {#1.4.7.2}

:::note[**Lean 4 Encoding of Transitive Causal Monotonicity via Chain Height Induction**]
:::

Type-theoretic certification of the sequential chain bounds and transitive height increase established in **Transitive Causal Monotonicity** <Ref id="1.4.7" label="§1.4.7" /> proceeds via the following verification strategy:

1.  **Model:** Finite direct dependency chains, local creation-snapshot recurrence predicates, birth-ordered source-maximum heights, and admissible integer labelings over the nonempty transitive dependency closure represent chronological ordering along causal chains.
2.  **Certified Claims:** The module certifies the position-difference height lower bound, strict monotonicity between ordered chain positions, the end-to-end height increment bound for chains of length at least two, and strict height increase along nonempty transitive dependency paths in **Transitive Causal Monotonicity** <Ref id="1.4.7.1" label="§1.4.7.1" />.
3.  **Scope Boundary:** Direct predecessor membership in each creation snapshot and the source-maximum recurrence are supplied as structural premises. Spatial walks whose edges were created out of chronological sequence lie outside this dependency-order certificate.

```lean
module

public import QBD.Ch01.Defs

@[expose] public section

namespace QBD.Ch01

universe u

variable {Ω : Type u}

-- The local creation recurrence for consecutive occurrences in a finite chain.
def ChainCreationRecurrence {k : Nat} (D : Ω → Ω → Prop) (chain : Fin k → Ω)
    (h : Ω → Nat) : Prop :=
  ∀ (i : Nat) (next : i + 1 < k),
    let predecessor := chain ⟨i, Nat.lt_trans (Nat.lt_succ_self i) next⟩
    let successor := chain ⟨i + 1, next⟩
    D predecessor successor ∧
      ∃ m : Nat, AttainedHeightMaximum (fun ω => D ω successor) h m ∧ h successor = 1 + m

-- Consecutive occurrences are direct dependencies in their creation snapshots.
def DirectDependencyChain {k : Nat} (D : Ω → Ω → Prop) (chain : Fin k → Ω) : Prop :=
  ∀ (i : Nat) (next : i + 1 < k),
    D (chain ⟨i, Nat.lt_trans (Nat.lt_succ_self i) next⟩) (chain ⟨i + 1, next⟩)

-- A per-step increment accumulates between any two positions in a chain.
/-- Induction on the later index gives a lower bound equal to the distance between positions. -/
private theorem chain_height_distance_bound {k : Nat} {D : Ω → Ω → Prop}
    {chain : Fin k → Ω} {h : Ω → Nat}
    (creation : ChainCreationRecurrence D chain h) (i : Fin k) :
    ∀ (j : Nat) (inRange : j < k), i.val ≤ j →
      h (chain i) + (j - i.val) ≤ h (chain ⟨j, inRange⟩) := by
  intro j
  induction j with
  | zero =>
    intro inRange order
    have same : i = (⟨0, inRange⟩ : Fin k) := Fin.ext (Nat.eq_zero_of_le_zero order)
    subst i
    exact Nat.le_refl _
  | succ j ih =>
    intro inRange order
    by_cases same : i.val = j + 1
    · have sameIndex : i = (⟨j + 1, inRange⟩ : Fin k) := Fin.ext same
      rw [sameIndex, Nat.sub_self, Nat.add_zero]
      exact Nat.le_refl _
    · have before : i.val ≤ j := Nat.le_of_lt_succ (Nat.lt_of_le_of_ne order same)
      have earlier := ih (Nat.lt_trans (Nat.lt_succ_self j) inRange) before
      obtain ⟨predecessor, m, maximum, recurrence⟩ := creation j inRange
      have step : h (chain ⟨j, Nat.lt_trans (Nat.lt_succ_self j) inRange⟩) + 1 ≤
          h (chain ⟨j + 1, inRange⟩) := by
        rw [recurrence, Nat.add_comm 1 m]
        exact Nat.succ_le_succ (maximum.1 _ predecessor)
      rw [Nat.succ_sub before]
      change h (chain i) + ((j - i.val) + 1) ≤ h (chain ⟨j + 1, inRange⟩)
      rw [← Nat.add_assoc]
      exact Nat.le_trans (Nat.succ_le_succ earlier) step

-- The lower bound at every position relative to the first occurrence.
/-- The height at position `j` is at least the initial chain height plus `j`. -/
theorem chain_height_lower_bound {k : Nat} {D : Ω → Ω → Prop} {chain : Fin k → Ω} {h : Ω → Nat}
    (creation : ChainCreationRecurrence D chain h) (nonempty : 0 < k) (j : Fin k) :
    h (chain ⟨0, nonempty⟩) + j.val ≤ h (chain j) :=
  chain_height_distance_bound creation ⟨0, nonempty⟩ j.val j.isLt (Nat.zero_le _)

-- The distance bound and strict increase between distinct ordered positions.
/-- Positions `i < j` are separated by at least `j - i` height units. -/
theorem chain_height_strict_mono {k : Nat} {D : Ω → Ω → Prop} {chain : Fin k → Ω} {h : Ω → Nat}
    (creation : ChainCreationRecurrence D chain h) {i j : Fin k} (order : i < j) :
    h (chain i) + (j.val - i.val) ≤ h (chain j) ∧ h (chain i) < h (chain j) := by
  have distance := chain_height_distance_bound creation i j.val j.isLt (Nat.le_of_lt order)
  have positive : 0 < j.val - i.val := Nat.sub_pos_of_lt order
  exact ⟨distance, Nat.lt_of_lt_of_le (Nat.lt_add_of_pos_right positive) distance⟩

-- The endpoint bound for a chain of at least two occurrences.
/-- A chain of `k` occurrences increases its height by at least `k - 1` from end to end. -/
theorem chain_height_endpoint_bound {k : Nat} {D : Ω → Ω → Prop} {chain : Fin k → Ω} {h : Ω → Nat}
    (creation : ChainCreationRecurrence D chain h) (two : 2 ≤ k) :
    let first : Fin k := ⟨0, Nat.lt_of_lt_of_le (by decide : 0 < 2) two⟩
    let last : Fin k := ⟨k - 1, Nat.sub_lt (Nat.lt_of_lt_of_le (by decide : 0 < 2) two)
      (Nat.zero_lt_succ 0)⟩
    h (chain first) + k - 1 ≤ h (chain last) := by
  dsimp
  have positive := Nat.lt_of_lt_of_le (by decide : 0 < 2) two
  rw [Nat.add_sub_assoc (Nat.succ_le_of_lt positive)]
  exact chain_height_lower_bound creation positive
    ⟨k - 1, Nat.sub_lt positive (Nat.zero_lt_succ 0)⟩

-- The source-maximum specification supplies the recurrence along a direct dependency chain.
/-- Each successor with a direct predecessor is born at a positive tick, where the shifted
    specification yields the attained incoming maximum used by the chain bounds. -/
theorem source_max_chain_creation {k : Nat} {birth : Ω → Nat} {D : Ω → Ω → Prop}
    {chain : Fin k → Ω} {h : Ω → Nat} (birthRules : CausalBirthRules birth D)
    (source : SourceMaximumHeight birth D h) (dependencies : DirectDependencyChain D chain) :
    ChainCreationRecurrence D chain h := by
  intro i next
  have predecessor := dependencies i next
  have later := Nat.lt_of_le_of_lt (Nat.zero_le _) (birthRules.predecessor_earlier predecessor)
  exact ⟨predecessor, (source_max_shifted_iff D h _).2 (source.2 _ later)⟩

/-- Admissible heights increase along the nonempty transitive closure. -/
theorem dplus_height_strict_increase {birth : Ω → Nat} {D : Ω → Ω → Prop} {h : Ω → Nat}
    (admissible : AdmissibleLabeling birth D h) {ω η : Ω} (path : Reachable D ω η) : h ω < h η :=
  have strict : StrictCausalMonotonicity D h := fun _ _ step => admissible.2 _ _ step
  strict.onReachable path

end QBD.Ch01

#print axioms QBD.Ch01.chain_height_strict_mono
#print axioms QBD.Ch01.chain_height_endpoint_bound
#print axioms QBD.Ch01.dplus_height_strict_increase
```

**Verification Summary:**

The machine-checked proofs confirm that heights along any sequentially instantiated dependency chain increase by at least one unit per step, yielding both strict monotonicity and the end-to-end length bound, and that every admissible labeling strictly increases along the nonempty transitive closure of dependencies. Non-chronological spatial walks remain outside this dependency-chain module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the logical claims of **Transitive Causal Monotonicity** <Ref id="1.4.7" label="§1.4.7" />.

**In Plain English:**  
Section 1.4.7.2 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---

### 1.4.8 Lemma: Least Admissible Causal Height {#1.4.8}

:::info[**Existence of a Pointwise Least Admissible Labeling from the Source-Maximum Recurrence**]
:::

Let an integer labeling $c$ of the creation occurrences be admissible if its values are at least zero on initial occurrences and at least one on later occurrences, and $c(\eta)\ge c(\omega)+1$ whenever $\omega D\eta$.
Then the source-maximum height with zero initialization is the pointwise least admissible labeling (**Creation Timestamp** <Ref id="1.4.4" label="§1.4.4" />).

**In Plain English:**  
Every labeling that respects the birth-height bounds and increases by at least one across direct dependencies is at least as large as the source-maximum height at each occurrence.

---

### 1.4.8.1 Proof: Least Admissible Causal Height {#1.4.8.1}

:::tip[**Pointwise Comparison by Induction on Birth Tick**]
:::

**I. Direct Predecessors and the Source-Maximum Formula**

Let $P(\eta)$ denote the set $\{\omega:\omega D\eta\}$ of direct predecessors of an occurrence $\eta$. An initial occurrence has birth tick zero and height zero (**Creation Timestamp** <Ref id="1.4.4" label="§1.4.4" />). A direct predecessor must be present in the input snapshot of the transition creating its successor. The initial snapshot is stipulated, which implies that no transition creates its initial occurrences. The dependency definition then yields $P(\eta)=\varnothing$ when $b(\eta)=0$.

For a later occurrence $\eta=(u,v,n,h(\eta))$ with $n\ge1$, the transition creating it uses $G_{n-1}$. Let $I_\eta$ denote the set of incoming pairs of its source in that snapshot. By the definition of $D$, a predecessor of $\eta$ is precisely the active occurrence of one such pair. The active-occurrence map yields (**Causal Graph Substrate** <Ref id="1.4.1" label="§1.4.1" />)

$$
I_\eta=\{(x,u)\in E_{n-1}:x\in V\},
\qquad
P(\eta)=\{\alpha_{n-1}(x,u):(x,u)\in I_\eta\}.
$$

The common second coordinate $u$ implies that distinct pairs in $I_\eta$ have distinct first coordinates. Projection onto the first coordinate is injective into the finite set $V$. The image under $\alpha_{n-1}$ has at most one entry per pair in $I_\eta$, which implies $|P(\eta)|\le |I_\eta|\le |V|$. Activity of each $\omega\in P(\eta)$ at tick $n-1$ implies that it was born by that tick and yields

$$
b(\omega)\le n-1<n=b(\eta).
$$

For every $(x,u)\in I_\eta$, the equality $H_{n-1}(x,u)=h(\alpha_{n-1}(x,u))$ follows from the definition of the active height. Substitution into the source-maximum rule and use of the displayed description of $P(\eta)$ yield

$$
\begin{aligned}
h(\eta)
&=1+\max\bigl(\{0\}\cup\{H_{n-1}(x,u):(x,u)\in I_\eta\}\bigr)\\
&=1+\max\bigl(\{0\}\cup\{h(\alpha_{n-1}(x,u)):(x,u)\in I_\eta\}\bigr)\\
&=1+\max\bigl(\{0\}\cup\{h(\omega):\omega\in P(\eta)\}\bigr).
\end{aligned}
$$

Let $S_\eta$ denote $\{0\}\cup\{h(\omega):\omega\in P(\eta)\}$, and let $M_\eta$ denote $\max S_\eta$. Finiteness of $S_\eta$ and membership of zero imply that $M_\eta$ belongs to $S_\eta$. For every $a\in S_\eta$, $a\le M_\eta$ implies $a+1\le M_\eta+1$. Membership of $M_\eta$ in $S_\eta$ implies membership of $M_\eta+1$ in the shifted set $\{a+1:a\in S_\eta\}$. The attained upper bound yields

$$
\begin{aligned}
h(\eta)
&=1+M_\eta\\
&=\max\{a+1:a\in S_\eta\}\\
&=\max\bigl(\{1\}\cup\{h(\omega)+1:\omega\in P(\eta)\}\bigr).
\end{aligned}
$$

The last equality uses the shift of $0$ to $1$ and the shift of each predecessor height to $h(\omega)+1$.

**II. Verification of the Admissibility Conditions**

At birth tick zero, $h(\eta)=0$ and $0\ge0$ establish the initial floor $h(\eta)\ge0$. At every later tick, membership of $1$ in the set whose maximum equals $h(\eta)$ implies $h(\eta)\ge1$.

If $\omega D\eta$, then $\omega\in P(\eta)$, and $\eta$ is a later occurrence. Membership of $h(\omega)+1$ in the same set yields

$$
h(\eta)=\max\bigl(\{1\}\cup\{h(\xi)+1:\xi\in P(\eta)\}\bigr)
\ge h(\omega)+1.
$$

The initial floor, the later floor, and the direct-dependency inequality establish admissibility of $h$.

**III. Pointwise Comparison by Strong Induction**

Let $c$ denote an arbitrary admissible labeling. For each $n\in\mathbb N_0$, the induction assertion is

$$
\forall\eta\quad b(\eta)=n\ \Longrightarrow\ c(\eta)\ge h(\eta).
$$

At $n=0$, initialization implies $h(\eta)=0$ for every occurrence with $b(\eta)=0$. The initial floor for $c$ yields

$$
c(\eta)\ge0=h(\eta).
$$

Let $n$ denote a positive birth tick. Assume the assertion for every birth tick $j<n$. Let $\eta$ denote an arbitrary occurrence with $b(\eta)=n$. The later floor for $c$ implies $c(\eta)\ge1$. For any $\omega\in P(\eta)$, let $j$ denote $b(\omega)$. The comparison from Part I establishes $j<n$. The induction hypothesis at $j$ yields $c(\omega)\ge h(\omega)$. Adding one to both sides and using admissibility across $\omega D\eta$ yields

$$
c(\eta)\ge c(\omega)+1\ge h(\omega)+1 .
$$

Every member of $\{1\}\cup\{h(\omega)+1:\omega\in P(\eta)\}$ is bounded by $c(\eta)$ from above. Its maximum belongs to the set and equals $h(\eta)$. The bound on that member establishes $c(\eta)\ge h(\eta)$ at tick $n$. When there are no predecessors, the set is $\{1\}$ and the same bound yields $c(\eta)\ge1=h(\eta)$.

If the assertion failed at any tick, its failing ticks would form a nonempty subset of $\mathbb N_0$ with a least element. The base case excludes zero. At any positive least failing tick, the assertion holds at every smaller tick. The induction step then implies that the assertion holds at the supposed failing tick. This contradiction establishes the assertion at every birth tick.

**IV. Least Admissible Labeling**

Let $\mathcal C$ denote the set of admissible labelings. Membership $h\in\mathcal C$ follows from Part II. Part III applies to each $c\in\mathcal C$, and every occurrence has a birth tick in $\mathbb N_0$. These facts yield

$$
h\in\mathcal C
\qquad\text{and}\qquad
\forall c\in\mathcal C\ \forall\eta,\quad h(\eta)\le c(\eta).
$$

These are the membership and comparison conditions for $h$ to be the pointwise least element of $\mathcal C$.

Q.E.D.

**In Plain English:**  
Section 1.4.8.1 formalizes the properties of the QBD proof regarding least admissible causal height.

---

### 1.4.8.2 Type-Theoretic Validation via Lean 4 Core {#1.4.8.2}

:::note[**Lean 4 Encoding of Least Admissible Causal Height via Strong Birth-Tick Induction**]
:::

Type-theoretic certification of the pointwise minimality and uniqueness claims established in **Least Admissible Causal Height** <Ref id="1.4.8" label="§1.4.8" /> proceeds via the following verification strategy:

1.  **Model:** Birth-ordered causal dependency relations, zero-initialized source-maximum height labelings, admissible integer labelings, and the concrete incoming-maximum insertion height on finite timestamped graphs represent minimal causal height assignment.
2.  **Certified Claims:** The module certifies that the source-maximum recurrence yields a pointwise least admissible labeling, that this least admissible labeling is unique, and that the concrete insertion height is the least positive height exceeding all active incoming heights at the source in **Least Admissible Causal Height** <Ref id="1.4.8.1" label="§1.4.8.1" />.
3.  **Scope Boundary:** Strict birth-tick precedence across direct dependencies and the source-maximum recurrence are supplied as explicit premises. Rescheduling protocols that alter snapshot membership lie outside this order-theoretic certificate.

```lean
module

public import QBD.Ch01.Defs

@[expose] public section

namespace QBD.Ch01

universe u

variable {Ω : Type u}

-- The source-maximum height is bounded by every admissible labeling.
/-- Strong induction on birth tick compares the initialized height or its attaining
    predecessor with the corresponding admissible lower bound. -/
theorem source_max_pointwise_least {birth : Ω → Nat} {D : Ω → Ω → Prop} {h c : Ω → Nat}
    (birthRules : CausalBirthRules birth D) (source : SourceMaximumHeight birth D h)
    (admissible : AdmissibleLabeling birth D c) (η : Ω) : h η ≤ c η := by
  have compare : ∀ n, ∀ occurrence, birth occurrence = n → h occurrence ≤ c occurrence := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro occurrence tick
      rcases n with _ | n
      · rw [source.1 occurrence tick]
        exact Nat.zero_le _
      · have later : 0 < birth occurrence := tick.symm ▸ Nat.zero_lt_succ n
        rcases (source.2 occurrence later).2 with floor | ⟨ω, predecessor, attained⟩
        · rw [floor]
          exact admissible.1 occurrence later
        · have earlier := birthRules.predecessor_earlier predecessor
          rw [tick] at earlier
          have smaller := ih (birth ω) earlier ω rfl
          rw [attained]
          exact Nat.le_trans (Nat.succ_le_succ smaller) (admissible.2 ω occurrence predecessor)
  exact compare (birth η) η rfl

-- The recurrence determines a unique source-maximum height.
/-- Each of two source-maximum labelings is admissible and pointwise bounded by the other. -/
theorem source_max_unique_least {birth : Ω → Nat} {D : Ω → Ω → Prop} {h₁ h₂ : Ω → Nat}
    (birthRules : CausalBirthRules birth D) (first : SourceMaximumHeight birth D h₁)
    (second : SourceMaximumHeight birth D h₂) (η : Ω) : h₁ η = h₂ η :=
  Nat.le_antisymm
    (source_max_pointwise_least birthRules first (source_max_is_admissible birthRules second) η)
    (source_max_pointwise_least birthRules second (source_max_is_admissible birthRules first) η)

/-- The recurrence supplies the pointwise least admissible height. -/
theorem source_max_least_admissible {birth : Ω → Nat} {D : Ω → Ω → Prop} {h : Ω → Nat}
    (birthRules : CausalBirthRules birth D) (source : SourceMaximumHeight birth D h) :
    PointwiseLeastAdmissible birth D h :=
  ⟨source_max_is_admissible birthRules source, fun _ candidate =>
    source_max_pointwise_least birthRules source candidate⟩

/-- The concrete insertion height is the least height above zero and every incoming height. -/
theorem new_creation_height_least {N : Nat} (G : TimestampedGraph (AbstractEvent N))
    (source : AbstractEvent N) :
    (1 ≤ newCreationHeight G source ∧
      ∀ x, G.E (x, source) = true → G.H (x, source) < newCreationHeight G source) ∧
    ∀ c, 1 ≤ c → (∀ x, G.E (x, source) = true → G.H (x, source) < c) →
      newCreationHeight G source ≤ c := by
  obtain ⟨upper, attained⟩ := G.incomingMaximum_spec source
  simp only [newCreationHeight, Nat.add_comm 1]
  refine ⟨⟨Nat.succ_le_succ (Nat.zero_le _), fun x active => Nat.lt_succ_of_le (upper x active)⟩, ?_⟩
  intro c positive exceeds
  rcases attained with zero | ⟨x, active, height⟩
  · simpa only [zero] using positive
  · rw [height]
    exact Nat.succ_le_of_lt (exceeds x active)

end QBD.Ch01

#print axioms QBD.Ch01.source_max_least_admissible
#print axioms QBD.Ch01.source_max_unique_least
#print axioms QBD.Ch01.new_creation_height_least
```

**Verification Summary:**

The machine-checked proofs establish by strong induction on birth tick that the zero-initialized source-maximum height is the unique pointwise least admissible labeling, and that the concrete insertion rule selects the least positive height strictly above all incoming heights at the source vertex. Scheduler policies that change predecessor availability remain outside this formalization. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the logical claims of **Least Admissible Causal Height** <Ref id="1.4.8" label="§1.4.8" />.

**In Plain English:**  
Section 1.4.8.2 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---

### 1.4.9 Proof: Monotonicity of History {#1.4.9}

:::tip[**Synthesis of Irreflexivity via Transitivity to Establish Global Acyclicity**]
:::

**I. Direct Event Dependencies**

Let $\omega D\eta$ be a dependency with the stipulated creation-snapshot meaning (**Monotonicity of History** <Ref id="1.4.5" label="§1.4.5" />). The preceding incoming occurrence belongs to the creation snapshot of $\eta$. The source-side maximum therefore gives

$$
\omega D\eta\ \Longrightarrow\ h(\eta)\ge h(\omega)+1.
$$

Stable self-loop assignment also has the independent obstruction $h\ge h+1$ (**Irreflexivity of Timestamps** <Ref id="1.4.6" label="§1.4.6" />). Physical self-loops are excluded directly by the irreflexive edge constraint.

The source-maximum assignment is the pointwise least admissible labeling (**Least Admissible Causal Height** <Ref id="1.4.8" label="§1.4.8" />).

**II. Finite Dependency Paths**

A witness for $\omega D^+\eta$ is a chain $\omega=\omega_0D\omega_1D\cdots D\omega_m=\eta$ with $m\ge1$. The sequential inequality (**Transitive Causal Monotonicity** <Ref id="1.4.7" label="§1.4.7" />) gives

$$
h(\eta)\ge h(\omega)+m>h(\omega).
$$

**III. Irreflexivity and Transitivity**

If $\omega D^+\omega$, the endpoint inequality becomes $h(\omega)>h(\omega)$, a contradiction. If $\omega D^+\eta$ and $\eta D^+\zeta$, concatenation of the two finite dependency chains is a nonempty dependency chain from $\omega$ to $\zeta$. Thus

$$
\neg(\omega D^+\omega),\qquad
(\omega D^+\eta\land\eta D^+\zeta)\Longrightarrow\omega D^+\zeta.
$$

**IV. Well-Founded Height Descent**

A reversed dependency chain $\omega_{j+1}D^+\omega_j$ satisfies $h(\omega_{j+1})\le h(\omega_j)-1$. Induction gives $h(\omega_j)+j\le h(\omega_0)$. Taking $j=h(\omega_0)+1$ contradicts nonnegativity. Therefore no infinite descending dependency chain exists, and $D^+$ is a well-founded strict partial order on creation occurrences.

Q.E.D.

**In Plain English:**  
Section 1.4.9 formalizes the properties of the QBD proof regarding monotonicity of history.

---

### 1.4.9.2 Type-Theoretic Validation via Lean 4 Core {#1.4.9.2}

:::note[**Lean 4 Encoding of History Monotonicity via Order Assembly and Pointwise Least Height**]
:::

Type-theoretic certification of the causal order synthesis established in **Monotonicity of History** <Ref id="1.4.5" label="§1.4.5" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports the certified Chapter 1 timestamp-irreflexivity, transitive-monotonicity, and least-admissible-height modules on abstract occurrence posets with causal birth rules and source-maximum heights.
2.  **Certified Claims:** The module certifies strict monotonicity along dependency chains and transitive closures, irreflexivity, asymmetry, transitivity, well-foundedness of the transitive dependency relation, and unique pointwise minimality of the source-maximum height in **Monotonicity of History** <Ref id="1.4.9" label="§1.4.9" />.
3.  **Scope Boundary:** Abstract occurrence posets satisfying causal birth rules and source-maximum height are certified here. Concrete instantiation on legal causal-graph substrate ledgers is certified in **Substrate Trajectory Realization** <Ref id="1.5.8" label="§1.5.8" />, and spatial cycle dynamics under concurrent chord batches are formalized separately in Chapter 2.

```lean
module

public import QBD.Ch01.L1_4_6_TimestampIrreflexivity
public import QBD.Ch01.L1_4_7_TransitiveCausalMonotonicity
public import QBD.Ch01.L1_4_8_LeastAdmissibleHeight

@[expose] public section

namespace QBD.Ch01

universe u

variable {Ω : Type u}

-- The order and least-labeling conclusions of Monotonicity of History.
structure HistoryMonotonicity (birth : Ω → Nat) (D : Ω → Ω → Prop) (h : Ω → Nat) : Prop where
  chain_height_increasing : ∀ {k : Nat} {chain : Fin k → Ω}, DirectDependencyChain D chain →
    ∀ {i j : Fin k}, i < j → h (chain i) + (j.val - i.val) ≤ h (chain j) ∧ h (chain i) < h (chain j)
  height_increasing : ∀ {ω η}, Reachable D ω η → h ω < h η
  irreflexive : ∀ ω, ¬ Reachable D ω ω
  asymmetric : ∀ {ω η}, Reachable D ω η → ¬ Reachable D η ω
  transitive : ∀ {ω η ζ}, Reachable D ω η → Reachable D η ζ → Reachable D ω ζ
  well_founded : WellFounded (Reachable D)
  least : PointwiseLeastAdmissible birth D h
  unique_least : ∀ c, PointwiseLeastAdmissible birth D c → ∀ η, h η = c η

-- Theorem 1.4.5 and §1.4.9 on creation-occurrence dependencies.
/-- The closure is a well-founded strict order under the height measure, and the
    source-maximum recurrence supplies the unique pointwise least admissible height. -/
theorem monotonicity_of_history {birth : Ω → Nat} {D : Ω → Ω → Prop} {h : Ω → Nat}
    (birthRules : CausalBirthRules birth D) (source : SourceMaximumHeight birth D h) :
    HistoryMonotonicity birth D h := by
  have admissible := source_max_is_admissible birthRules source
  have increases : ∀ {ω η}, Reachable D ω η → h ω < h η := dplus_height_strict_increase admissible
  have least : PointwiseLeastAdmissible birth D h :=
    source_max_least_admissible birthRules source
  refine ⟨?_, @increases, ?_, ?_, @Reachable.trans Ω D, ?_, least, ?_⟩
  · intro k chain dependencies i j order
    exact chain_height_strict_mono (source_max_chain_creation birthRules source dependencies) order
  · have strict : StrictCausalMonotonicity D h := fun _ _ step => admissible.2 _ _ step
    exact dependency_irreflexive strict
  · intro ω η forward backward
    exact Nat.lt_asymm (increases forward) (increases backward)
  · exact Subrelation.wf (fun path => increases path) (measure h).wf
  · intro c candidate η
    exact Nat.le_antisymm (least.2 c candidate.1 η) (candidate.2 h admissible η)

end QBD.Ch01

#print axioms QBD.Ch01.monotonicity_of_history
```

**Verification Summary:**

The machine-checked proofs assemble the strict partial-order, well-foundedness, and unique pointwise least-height certificates for occurrence posets satisfying causal birth rules and source-maximum height. Concrete instantiation on legal causal-graph substrate ledgers is certified in **Substrate Trajectory Realization** <Ref id="1.5.8" label="§1.5.8" />, and concurrent spatial chord admission is verified separately in Chapter 2. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the logical synthesis of **Monotonicity of History** <Ref id="1.4.9" label="§1.4.9" />.

**In Plain English:**  
Section 1.4.9.2 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---

### 1.5.1 Definition: Elementary Task Space {#1.5.1}

:::tip[**Mathematical Characterization of the Admissible Transformation Space as a Formal Architecture**]
:::

Let the **Elementary Task Space** $\mathfrak T(G)$ consist of elementary additions and deletions on a fixed spatial vertex set $V$. An addition inserts a directed pair between distinct vertices when both orientations are absent. It assigns the source-side causal height and records the new occurrence (**Creation Timestamp** <Ref id="1.4.4" label="§1.4.4" />). A deletion removes a present edge from the active graph and retains its historical occurrence.

Each primitive preserves $V$, changes exactly one active edge, and leaves all surviving occurrence heights unchanged.

**Lean 4 (`QBD.Ch01.Defs`):**

```lean
/-- §1.5.1 Elementary tasks admissible at the input snapshot. -/
abbrev ElementaryTaskSpace {N : Nat} (G : CausalGraphSubstrate N) :=
  {task : VacuumTask N // task.Legal G.snapshot.E}
```

**In Plain English:**  
The elementary task space defines single-pair insertions and deletions on a fixed finite vertex set.

---

### 1.5.2 Definition: Edge Addition Task {#1.5.2}

:::tip[**Formal Specification of the Primitive Edge Insertion Operator via Edge Addition Task**]
:::

Let the **Edge Addition Task** $\mathfrak T_{add}(u,v)$ act on $G_t=(V,E_t,H_t)$ for an absent pair $(u,v)$ with $u\ne v$ and $(v,u)\notin E_t$. The output snapshot $G'=(V',E',H')$ has the following vertex set, active edge set, and causal-height map.

$$
V'=V,\qquad E'=E_t\cup\{(u,v)\},\qquad
H'|_{E_t}=H_t,\qquad
H'(u,v)=1+\max\bigl(\{H_t(x,u):(x,u)\in E_t\}\cup\{0\}\bigr).
$$

The creation ledger at tick $t+1$ is $\mathcal E_{t+1}=\mathcal E_t\cup\{(u,v,t+1,H'(u,v))\}$.

**Lean 4 (`QBD.Ch01.Defs`):**

```lean
/-- §1.5.2 Insert one edge with its source-side height and append its creation record. -/
def edgeAdditionTask {N : Nat} (G : CausalGraphSubstrate N) (u v : AbstractEvent N)
    (_legal : (VacuumTask.add u v).Legal G.snapshot.E) : CausalGraphSubstrate N :=
  let height := newCreationHeight G.snapshot u
  let birth := G.tick + 1
  { tick := birth
    snapshot := addRecordedEdge (u, v) height G.snapshot
    activeBirth := updateAt G.activeBirth (u, v) birth
    ledger := G.ledger ++ [⟨(u, v), birth, height⟩] }
```

**In Plain English:**  
Insertion records a new occurrence whose height comes from the input snapshot.

---

### 1.5.3 Definition: Edge Deletion Task {#1.5.3}

:::tip[**Formal Specification of the Primitive Edge Excision Operator via Edge Deletion Task**]
:::

Let the **Edge Deletion Task** $\mathfrak T_{del}(u,v)$ act on $G_t=(V,E_t,H_t)$ for $(u,v)\in E_t$. The output snapshot $G'=(V',E',H')$ has the following vertex set, active edge set, and causal-height map.

$$
V'=V,\qquad E'=E_t\setminus\{(u,v)\},\qquad H'=H_t|_{E'}.
$$

The creation ledger at tick $t+1$ is $\mathcal E_{t+1}=\mathcal E_t$.

**Lean 4 (`QBD.Ch01.Defs`):**

```lean
/-- §1.5.3 Delete an active edge while retaining its record in the ledger. -/
def edgeDeletionTask {N : Nat} (G : CausalGraphSubstrate N) (u v : AbstractEvent N)
    (_legal : (VacuumTask.del u v).Legal G.snapshot.E) : CausalGraphSubstrate N :=
  { tick := G.tick + 1
    snapshot := (deleteRecordedEdge (u, v) G.snapshot).1
    activeBirth := updateAt G.activeBirth (u, v) 0
    ledger := G.ledger }
```

**In Plain English:**  
Deletion removes an active edge and retains its creation record and the heights of all surviving edges.

---

### 1.5.4 Theorem: Vacuum Repertoire {#1.5.4}

:::info[**Vacuum Repertoire via Finite Composition and Recorded Rollback of Edge Tasks**]
:::

Let $\mathfrak T$ be the space of tasks witnessed by finite sequences of elementary edge additions and deletions on a fixed vertex set $V$. Each task is a finite composition of the primitives, with active incidence determined by the edge set and rollback of each active update specified by the edited pair and its previous height.

**In Plain English:**  
Finite sequences preserve the ambient vertex set and admit recorded rollback of the active fields.

---

### 1.5.5 Lemma: Relational Vertex Emergence {#1.5.5}

:::info[**Subordination via Vertex Existence to Edge Topology**]
:::

Let $G = (V, E, H)$ be a causal graph, and let $V_{act} = \{ v \in V \mid \exists u \in V \text{ such that } (u, v) \in E \lor (v, u) \in E \}$ be the active vertex set. The creation or destruction of a vertex is strictly subordinate to edge operations, with no primitive task in $\mathfrak{T}_{vac}$ directly mutating the vertex set $V$.

**In Plain English:**  
The Relational Vertex Emergence Lemma states that vertices cannot be directly created or destroyed by primitive tasks; they emerge and vanish solely as endpoints of active relations.

---

### 1.5.5.1 Proof: Relational Vertex Emergence {#1.5.5.1}

:::tip[**Verification of Vertex Subordination through Primitive Operations**]
:::

**I. Primitive State Components**

Let $G=(V,E,H)$ and $e=(u,v)$ with $u\ne v$. The two primitive definitions give

$$
\begin{array}{c|c|c}
\text{primitive}&V'&E'\\\hline
\mathfrak T_{add}(u,v)&V&E\cup\{e\}\\
\mathfrak T_{del}(u,v)&V&E\setminus\{e\}
\end{array}
$$

(**Edge Addition Task** <Ref id="1.5.2" label="§1.5.2" />), (**Edge Deletion Task** <Ref id="1.5.3" label="§1.5.3" />). Hence $V'=V$ in both cases.

**II. Incidence Change Under Addition**

Define $d_G(x)=d_{in,G}(x)+d_{\mathrm{out},G}(x)$ and $V_{act}(G)=\{x:d_G(x)>0\}$. For a legal addition, $e\notin E$, so

$$
\begin{aligned}
d_{\mathrm{out},G'}(x)&=d_{\mathrm{out},G}(x)+\mathbf1_{\{u\}}(x),\\
d_{in,G'}(x)&=d_{in,G}(x)+\mathbf1_{\{v\}}(x),\\
d_{G'}(x)&=d_G(x)+\mathbf1_{\{u\}}(x)+\mathbf1_{\{v\}}(x).
\end{aligned}
$$

Every previously positive degree remains positive. Each endpoint gains one, and every other degree is unchanged. Therefore

$$
V_{act}(G')=V_{act}(G)\cup\{u,v\}.
$$

The formula allows either endpoint already to be active; set union adds no duplicate element.

**III. Incidence Change Under Deletion**

For a legal deletion, $e\in E$, so both endpoints have degree at least one. The corresponding equations are

$$
\begin{aligned}
d_{\mathrm{out},G'}(x)&=d_{\mathrm{out},G}(x)-\mathbf1_{\{u\}}(x),\\
d_{in,G'}(x)&=d_{in,G}(x)-\mathbf1_{\{v\}}(x),\\
d_{G'}(x)&=d_G(x)-\mathbf1_{\{u\}}(x)-\mathbf1_{\{v\}}(x).
\end{aligned}
$$

Since $u\ne v$, each endpoint loses exactly one. An endpoint leaves the active set exactly when its old total degree was one:

$$
V_{act}(G')=V_{act}(G)\setminus
\{x\in\{u,v\}:d_G(x)=1\}.
$$

**IV. Finite Primitive Sequences**

For $G_{j+1}=T_j(G_j)$ with $T_j\in\mathfrak T_{vac}$, the base equality is $V(G_0)=V$. The single-step identity gives

$$
V(G_j)=V\quad\Longrightarrow\quad
V(G_{j+1})=V(G_j)=V.
$$

Induction establishes $V(G_m)=V$ for every finite $m$. The active set is recalculated from the displayed incidence equations at each step, which proves the stated subordination (**Relational Vertex Emergence** <Ref id="1.5.5" label="§1.5.5" />).

$$
\boxed{V(G_m)=V(G_0),\qquad
V_{act}(G_j)=\{x\in V:d_{G_j}(x)>0\}.}
$$

Q.E.D.

**In Plain English:**  
Section 1.5.5.1 formalizes the properties of the QBD proof regarding relational vertex emergence.

---

### 1.5.5.2 Type-Theoretic Validation via Lean 4 Core {#1.5.5.2}

:::note[**Lean 4 Encoding of Relational Vertex Emergence via Degree Updates and Carrier Preservation**]
:::

Type-theoretic certification of the incidence dynamics and dynamic-carrier preservation established in **Relational Vertex Emergence** <Ref id="1.5.5" label="§1.5.5" /> proceeds via the following verification strategy:

1.  **Model:** Finite directed Boolean graphs on fixed and dynamic vertex carriers, incoming and outgoing neighbor lists, total incidence degrees, active-vertex predicates, and legal primitive task traces represent vertex subordination and local incidence updates.
2.  **Certified Claims:** The module certifies exact degree update identities, active-vertex add and delete membership formulas, ambient vertex invariance, preservation of causal adjacency across legal primitive traces, and carrier preservation across both single dynamic edits and multi-step dynamic traces in **Relational Vertex Emergence** <Ref id="1.5.5.1" label="§1.5.5.1" />.
3.  **Scope Boundary:** Carrier preservation holds across legal elementary addition and deletion traces without standalone vertex creation. Dynamical transition weights remain outside this kinematic Core certificate.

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

**Verification Summary:**

The machine-checked proofs confirm exact unit degree updates, incidence-governed active-vertex membership, causal-adjacency invariance across legal traces, and carrier preservation across single dynamic edits and multi-step dynamic traces. Dynamical selection weights remain outside this kinematic module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the logical claims of **Relational Vertex Emergence** <Ref id="1.5.5" label="§1.5.5" />.

**In Plain English:**  
Section 1.5.5.2 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---

### 1.5.6 Lemma: Reversibility of Primitives {#1.5.6}

:::info[**Reversibility of Primitives via Partial Inverses on Active Adjacency and Heights**]
:::

Let a snapshot have adjacency $E(x)\in\{0,1\}$ and height $H(x)\in\mathbb N_0$ at every directed pair $x$, with height zero when absent. Both fields are restored by adding an absent pair and then deleting it, or by deleting an active pair and then restoring it at its saved height.

**In Plain English:**  
The two pointwise rollback operations restore adjacency and height under the stated premises.

---

### 1.5.6.1 Proof: Reversibility of Primitives {#1.5.6.1}

:::tip[**Reversibility of Primitives via Pointwise Inversion of Edge Updates**]
:::

**I. Update Maps on a Fixed Directed-Pair Domain**

Write $G=(E,H)$ in the active-field representation (**Creation Timestamp** <Ref id="1.4.4" label="§1.4.4" />), with $H(x)=0$ on absent pairs. Fix $e$. If $S_G(x)=(E_G(x),H_G(x))$, the addition and deletion maps are defined pointwise by

$$
S_{A_{e,h}(G)}(x)=
\begin{cases}(1,h),&x=e,\\S_G(x),&x\ne e,\end{cases}
\qquad
S_{D_e(G)}(x)=
\begin{cases}(0,0),&x=e,\\S_G(x),&x\ne e.\end{cases}
$$

**II. Addition Followed by Deletion**

Suppose $E_G(e)=0$. At the edited pair and away from it, respectively,

$$
\begin{aligned}
S_{D_e(A_{e,h}(G))}(e)&=(0,0)=S_G(e),\\
S_{D_e(A_{e,h}(G))}(x)&=S_{A_{e,h}(G)}(x)=S_G(x)
&& (x\ne e).
\end{aligned}
$$

Both coordinates agree at every pair.

**III. Deletion Followed by Recorded Restoration**

Suppose $E_G(e)=1$ and save $h_0=H_G(e)$. The two compositions at the edited pair and every other pair are

$$
\begin{aligned}
S_{A_{e,h_0}(D_e(G))}(e)&=(1,h_0)=(E_G(e),H_G(e)),\\
S_{A_{e,h_0}(D_e(G))}(x)&=S_{D_e(G)}(x)=S_G(x)
&& (x\ne e).
\end{aligned}
$$

Extensional equality of the two active fields gives the partial inverses (**Reversibility of Primitives** <Ref id="1.5.6" label="§1.5.6" />)

$$
\boxed{D_e(A_{e,h}(G))=G\quad(E_G(e)=0),\qquad
A_{e,H_G(e)}(D_e(G))=G\quad(E_G(e)=1).}
$$

Q.E.D.

**In Plain English:**  
Section 1.5.6.1 formalizes the properties of the QBD proof regarding reversibility of primitives.

---

### 1.5.6.2 Type-Theoretic Validation via Lean 4 Core {#1.5.6.2}

:::note[**Lean 4 Encoding of Primitive Reversibility via Active-Field Restoration and Ledger Irreversibility**]
:::

Type-theoretic certification of the active-field rollback identities and substrate ledger irreversibility established in **Reversibility of Primitives** <Ref id="1.5.6" label="§1.5.6" /> proceeds via the following verification strategy:

1.  **Model:** Timestamped graphs pairing Boolean directed adjacency with natural-number height fields, recorded single-pair rollback operators, unrecorded delete-then-add updates, and append-only substrate ledgers represent active-field inversion versus historical irreversibility.
2.  **Certified Claims:** The module certifies pointwise active-field restoration under recorded deletion-addition and addition-deletion, extensional snapshot recovery for legal elementary tasks, height alteration under unrecorded deletion followed by addition, and strict irreversibility of add-then-delete on append-only causal-graph substrates in **Reversibility of Primitives** <Ref id="1.5.6.1" label="§1.5.6.1" />.
3.  **Scope Boundary:** Active-field restoration requires saved rollback heights, whereas unrecorded re-insertion alters heights and full substrate add-then-delete strictly grows the ledger. Dynamical transition probabilities remain outside this kinematic Core check.

```lean
module

public import QBD.Ch01.Defs

@[expose] public section

namespace QBD.Ch01

universe u

theorem del_then_recorded_add_pointwise {V : Type u} [DecidableEq V]
    (G : TimestampedGraph V) (e x : V × V) (h_act : G.E e = true) :
    (addRecordedEdge e (deleteRecordedEdge e G).2 (deleteRecordedEdge e G).1).E x = G.E x ∧
    (addRecordedEdge e (deleteRecordedEdge e G).2 (deleteRecordedEdge e G).1).H x = G.H x := by
  dsimp [addRecordedEdge, deleteRecordedEdge, updateAt]
  by_cases hx : x = e
  · subst hx
    constructor
    · rw [ite_eq_left rfl]
      exact h_act.symm
    · rw [ite_eq_left rfl]
  · constructor
    · rw [ite_eq_right hx, ite_eq_right hx]
    · rw [ite_eq_right hx, ite_eq_right hx]

theorem add_then_del_pointwise {V : Type u} [DecidableEq V]
    (G : TimestampedGraph V) (e x : V × V) (h_rec : Nat)
    (h_abs : G.E e = false) (h_zero : G.H e = 0) :
    (deleteRecordedEdge e (addRecordedEdge e h_rec G)).1.E x = G.E x ∧
    (deleteRecordedEdge e (addRecordedEdge e h_rec G)).1.H x = G.H x := by
  dsimp [addRecordedEdge, deleteRecordedEdge, updateAt]
  by_cases hx : x = e
  · subst hx
    constructor
    · rw [ite_eq_left rfl]
      exact h_abs.symm
    · rw [ite_eq_left rfl]
      exact h_zero.symm
  · constructor
    · rw [ite_eq_right hx, ite_eq_right hx]
    · rw [ite_eq_right hx, ite_eq_right hx]

/-- A rollback record contains the edited pair and, for a deletion, its saved height. -/
inductive RecordedUndo (N : Nat) where
  | remove (edge : Edge (AbstractEvent N))
  | restore (edge : Edge (AbstractEvent N)) (height : Nat)

def RecordedUndo.apply {N : Nat} (undo : RecordedUndo N) (G : TimestampedGraph (AbstractEvent N)) :
    TimestampedGraph (AbstractEvent N) :=
  match undo with
  | .remove edge => (deleteRecordedEdge edge G).1
  | .restore edge height => addRecordedEdge edge height G

def ElementaryTaskSpace.recordUndo {N : Nat} {G : CausalGraphSubstrate N}
    (task : ElementaryTaskSpace G) : RecordedUndo N :=
  match task.val with
  | .add u v => .remove (u, v)
  | .del u v => .restore (u, v) (G.snapshot.H (u, v))

/-- The saved undo restores both active fields at every ordered pair. -/
theorem undo_elementary_task {N : Nat} {G : CausalGraphSubstrate N}
    (zeroAbsent : ∀ e, G.snapshot.E e = false → G.snapshot.H e = 0)
    (task : ElementaryTaskSpace G) : task.recordUndo.apply task.apply.snapshot = G.snapshot := by
  have pointwise (x : Edge (AbstractEvent N)) :
      (task.recordUndo.apply task.apply.snapshot).E x = G.snapshot.E x ∧
      (task.recordUndo.apply task.apply.snapshot).H x = G.snapshot.H x := by
    rcases task with ⟨task, legal⟩
    cases task with
    | add u v =>
      exact add_then_del_pointwise G.snapshot (u, v) x _ legal.2.1 (zeroAbsent _ legal.2.1)
    | del u v => exact del_then_recorded_add_pointwise G.snapshot (u, v) x legal.2
  exact TimestampedGraph.ext (funext fun x => (pointwise x).1) (funext fun x => (pointwise x).2)

/-- The state after inserting 0 → 1, inserting 1 → 2, and deleting 0 → 1. -/
private def deletionWitness : CausalGraphSubstrate 3 where
  tick := 3
  snapshot := addRecordedEdge (1, 2) 2 ⟨fun _ => false, fun _ => 0⟩
  activeBirth := updateAt (fun _ => 0) (1, 2) 2
  ledger := [⟨(0, 1), 1, 1⟩, ⟨(1, 2), 2, 2⟩]

private theorem deletionWitness_valid : deletionWitness.Valid := by
  refine ⟨⟨?_, ?_⟩, ?_, ?_, by decide, ?_, ?_⟩
  · intro x
    have distinct : (x, x) ≠ ((1, 2) : Edge (Fin 3)) := by
      intro equal
      have first := congrArg Prod.fst equal
      have second := congrArg Prod.snd equal
      exact (by decide : (1 : Fin 3) ≠ 2) (first.symm.trans second)
    simp [deletionWitness, addRecordedEdge, updateAt, distinct]
  · intro u v present
    have atEdge : (u, v) = ((1, 2) : Edge (Fin 3)) := by
      simpa [deletionWitness, addRecordedEdge, updateAt] using present
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj atEdge
    decide
  · intro e absent
    by_cases edited : e = ((1, 2) : Edge (Fin 3))
    · simp [deletionWitness, addRecordedEdge, updateAt, edited] at absent
    · simp [deletionWitness, addRecordedEdge, updateAt, edited]
  · intro ⟨e, present⟩
    have edited : e = ((1, 2) : Edge (Fin 3)) := by
      simpa [deletionWitness, addRecordedEdge, updateAt] using present
    simp [deletionWitness, CausalGraphSubstrate.activeOccurrence, creationTimestamp,
      addRecordedEdge, updateAt, edited]
  · intro ω member
    simp only [deletionWitness, List.mem_cons, List.not_mem_nil, or_false] at member
    rcases member with rfl | rfl <;> decide
  · intro ω member
    simp only [deletionWitness, List.mem_cons, List.not_mem_nil, or_false] at member
    rcases member with rfl | rfl <;> decide

/-- Removing an edge and re-creating it without its record can change its height. -/
theorem unrecorded_del_then_add_alters_height :
    ∃ (G : CausalGraphSubstrate 3) (u v : Fin 3), G.Valid ∧
      ∃ (remove : (VacuumTask.del u v).Legal G.snapshot.E)
        (restore : (VacuumTask.add u v).Legal (edgeDeletionTask G u v remove).snapshot.E),
        let G' := edgeAdditionTask (edgeDeletionTask G u v remove) u v restore
        G'.snapshot.H (u, v) ≠ G.snapshot.H (u, v) ∧ G'.snapshot ≠ G.snapshot := by
  have remove : (VacuumTask.del 1 2).Legal deletionWitness.snapshot.E := by unfold VacuumTask.Legal; decide
  have restore : (VacuumTask.add 1 2).Legal
      (edgeDeletionTask deletionWitness 1 2 remove).snapshot.E := by
    change (1 : Fin 3) ≠ 2 ∧ false = false ∧ false = false
    decide
  refine ⟨deletionWitness, 1, 2, deletionWitness_valid, remove, restore, ?_⟩
  have changed : (edgeAdditionTask (edgeDeletionTask deletionWitness 1 2 remove) 1 2 restore).snapshot.H
      (1, 2) ≠ deletionWitness.snapshot.H (1, 2) := by
    change (1 : Nat) ≠ 2
    decide
  exact ⟨changed, fun equal => changed (congrArg (fun S => S.H (1, 2)) equal)⟩

/-- An add/delete pair retains the creation record and advances the clock twice. -/
theorem substrate_add_del_irreversible {N : Nat} (G : CausalGraphSubstrate N) (u v : Fin N)
    (add : (VacuumTask.add u v).Legal G.snapshot.E)
    (remove : (VacuumTask.del u v).Legal (edgeAdditionTask G u v add).snapshot.E) :
    let G' := edgeDeletionTask (edgeAdditionTask G u v add) u v remove
    G'.tick = G.tick + 2 ∧ G'.ledger.length = G.ledger.length + 1 ∧ G' ≠ G ∧
      (G.snapshot.H (u, v) = 0 → G'.snapshot = G.snapshot) := by
  refine ⟨rfl, by simp [edgeDeletionTask, edgeAdditionTask], ?_, ?_⟩
  · intro equal
    exact Nat.ne_of_gt (Nat.lt_add_of_pos_right (by decide : 0 < 2))
      (congrArg CausalGraphSubstrate.tick equal)
  · intro zero
    have pointwise (x : Edge (Fin N)) := add_then_del_pointwise G.snapshot
      (u, v) x (newCreationHeight G.snapshot u) add.2.1 zero
    exact TimestampedGraph.ext (funext fun x => (pointwise x).1) (funext fun x => (pointwise x).2)

end QBD.Ch01

#print axioms QBD.Ch01.del_then_recorded_add_pointwise
#print axioms QBD.Ch01.add_then_del_pointwise
#print axioms QBD.Ch01.undo_elementary_task
#print axioms QBD.Ch01.unrecorded_del_then_add_alters_height
#print axioms QBD.Ch01.substrate_add_del_irreversible
```

**Verification Summary:**

The machine-checked proofs establish exact active-field rollback under recorded elementary operations while proving that unrecorded deletion-then-addition alters causal height and that add-then-delete is strictly irreversible on append-only substrates. Dynamical transition probabilities remain outside this kinematic certificate. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the reversibility and irreversibility claims of **Reversibility of Primitives** <Ref id="1.5.6" label="§1.5.6" />.

**In Plain English:**  
Section 1.5.6.2 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---

### 1.5.7 Proof: Vacuum Repertoire {#1.5.7}

:::tip[**Vacuum Repertoire via Composition of Pointwise Rollbacks**]
:::

**I. Domain and Objects**

A task in the space specifies an admissible trajectory of active snapshots (**Vacuum Repertoire** <Ref id="1.5.4" label="§1.5.4" />) (**Elementary Task Space** <Ref id="1.5.1" label="§1.5.1" />).

**II. Finite Task Composition**

An admissible task has a witness sequence $G_0\xrightarrow{T_1}G_1\to\cdots\xrightarrow{T_m}G_m$, with each $T_j$ an elementary edit defined on its input snapshot. Thus $G_m=(T_m\circ\cdots\circ T_1)(G_0)$.

For an insertion of $(u,v)$, the input conditions $u\ne v$ and $(u,v),(v,u)\notin E$ imply that the sole new edge is neither a self-loop nor the reverse of an existing edge (**Edge Addition Task** <Ref id="1.5.2" label="§1.5.2" />). Every other pair retains its incidence and height. The new record enters the ledger by union. For a deletion, $E'=E\setminus\{(u,v)\}\subseteq E$ implies that any self-loop or reciprocal pair in $E'$ already belongs to $E$. Restriction preserves the height at each surviving edge, and $\mathcal E'=\mathcal E$ (**Edge Deletion Task** <Ref id="1.5.3" label="§1.5.3" />).

Each step preserves the vertex set, leaves the active edge set irreflexive and asymmetric, and retains the causal heights of surviving edges. At index $j$ the active vertex set is $\{v\in V:\deg_{G_j}(v)>0\}$ (**Relational Vertex Emergence** <Ref id="1.5.5" label="§1.5.5" />).

**III. Recorded Rollback**

Let $R_j$ denote the active-field restoration determined by the edited pair and its previous height for step $j$. The ledger is append-only along the forward sequence. The pointwise identities give $R_j(G_j)=G_{j-1}$ (**Reversibility of Primitives** <Ref id="1.5.6" label="§1.5.6" />). Substitution from the last index to the first gives

$$
(R_1\circ\cdots\circ R_m)(G_m)=
(R_1\circ\cdots\circ R_{m-1})(G_{m-1})=\cdots=G_0 .
$$

**IV. Concrete Substrate Trajectory Realization**

By induction along any trajectory of idle steps and legal elementary tasks starting from a valid $N$-vertex substrate, every snapshot preserves validity, each addition increments the active edge count by one with one fresh ledger record, and each deletion decrements the active edge count by one with unchanged ledger. The trajectory therefore lifts directly to an asymmetric edit history satisfying **Temporal Finitude** <Ref id="1.3.4" label="§1.3.4" />, and whenever initialized at tick $0$ every observation ledger satisfies **Monotonicity of History** <Ref id="1.4.5" label="§1.4.5" />.

Q.E.D.

**In Plain English:**  
Section 1.5.7 formalizes the properties of the QBD proof regarding vacuum repertoire.

---

### 1.5.7.2 Type-Theoretic Validation via Lean 4 Core {#1.5.7.2}

:::note[**Lean 4 Encoding of Vacuum Repertoire via Typed Task Runs and Recorded Rollback**]
:::

Type-theoretic certification of the finite composition, ledger monotonicity, and recorded rollback claims established in **Vacuum Repertoire** <Ref id="1.5.4" label="§1.5.4" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports the certified relational-vertex-emergence and primitive-reversibility modules and defines typed finite runs of legal elementary tasks on valid causal graph substrates together with their recorded rollback logs.
2.  **Certified Claims:** The module certifies preservation of substrate validity across every elementary task, preservation of ambient vertex invariance, active incidence, and causal adjacency across every snapshot of a finite run, append-only extension of the historical creation ledger, and exact active-snapshot restoration by folding the recorded rollback log in **Vacuum Repertoire** <Ref id="1.5.7" label="§1.5.7" />.
3.  **Scope Boundary:** Initial substrate validity and per-step legality are supplied as discrete structural hypotheses on a fixed ambient vertex set. Thermodynamic selection weights and variable-vertex extensions remain outside this kinematic Core certificate.

```lean
module

public import QBD.Ch01.L1_5_5_RelationalVertexEmergence
public import QBD.Ch01.L1_5_6_ReversibilityOfPrimitives

@[expose] public section

namespace QBD.Ch01

/-- A finite composition of elementary tasks, each checked on its own input. -/
inductive VacuumRun {N : Nat} : CausalGraphSubstrate N → CausalGraphSubstrate N → Type where
  | nil (G : CausalGraphSubstrate N) : VacuumRun G G
  | step {G H : CausalGraphSubstrate N} (task : ElementaryTaskSpace G) :
      VacuumRun task.apply H → VacuumRun G H

def VacuumRun.tasks {N : Nat} : {G H : CausalGraphSubstrate N} → VacuumRun G H → List (VacuumTask N)
  | _, _, .nil _ => []
  | _, _, .step task rest => task.val :: rest.tasks

def VacuumRun.rollbackLog {N : Nat} :
    {G H : CausalGraphSubstrate N} → VacuumRun G H → List (RecordedUndo N)
  | _, _, .nil _ => []
  | _, _, .step task rest => task.recordUndo :: rest.rollbackLog

private theorem task_adjacency {N : Nat} {G : CausalGraphSubstrate N} (task : ElementaryTaskSpace G) :
    task.apply.snapshot.E = task.val.result G.snapshot.E := by
  rcases task with ⟨task, legal⟩
  cases task <;> rfl

theorem ElementaryTaskSpace.apply_valid {N : Nat} {G : CausalGraphSubstrate N}
    (task : ElementaryTaskSpace G) (valid : G.Valid) : task.apply.Valid := by
  obtain ⟨causal, normalized, active, unique, past, initial⟩ := valid
  have causal' : CausalAdjacency task.apply.snapshot.E :=
    task_adjacency task ▸ vacuum_task_preserves_causality G.snapshot.E task.val causal task.property
  refine ⟨causal', ?_, ?_, ?_, ?_, ?_⟩
  · rcases task with ⟨⟨u, v⟩ | ⟨u, v⟩, legal⟩ <;> intro e absent
    · simp only [ElementaryTaskSpace.apply, edgeAdditionTask, addRecordedEdge, updateAt] at absent ⊢
      split at absent
      · contradiction
      · rw [ite_eq_right ‹e ≠ (u, v)›]
        exact normalized e absent
    · simp only [ElementaryTaskSpace.apply, edgeDeletionTask, deleteRecordedEdge, updateAt] at absent ⊢
      split at absent <;> simp_all
  · rcases task with ⟨⟨u, v⟩ | ⟨u, v⟩, legal⟩ <;> intro ⟨e, present⟩
    · by_cases edited : e = (u, v)
      · simp [CausalGraphSubstrate.activeOccurrence, creationTimestamp, ElementaryTaskSpace.apply,
          edgeAdditionTask, addRecordedEdge, updateAt, edited]
      · have before : G.snapshot.E e = true := by
          simpa [ElementaryTaskSpace.apply, edgeAdditionTask, addRecordedEdge, updateAt, edited] using present
        simpa [CausalGraphSubstrate.activeOccurrence, creationTimestamp, ElementaryTaskSpace.apply,
          edgeAdditionTask, addRecordedEdge, updateAt, edited] using
          List.mem_append_left [⟨(u, v), G.tick + 1, newCreationHeight G.snapshot u⟩] (active ⟨e, before⟩)
    · have edited : e ≠ (u, v) := by
        intro equal
        simp [ElementaryTaskSpace.apply, edgeDeletionTask, deleteRecordedEdge, updateAt, equal] at present
      have before : G.snapshot.E e = true := by
        simpa [ElementaryTaskSpace.apply, edgeDeletionTask, deleteRecordedEdge, updateAt, edited] using present
      simpa [CausalGraphSubstrate.activeOccurrence, creationTimestamp, ElementaryTaskSpace.apply,
        edgeDeletionTask, deleteRecordedEdge, updateAt, edited] using active ⟨e, before⟩
  · rcases task with ⟨⟨u, v⟩ | ⟨u, v⟩, legal⟩
    · simp only [ElementaryTaskSpace.apply, edgeAdditionTask, List.map_append, List.map_cons, List.map_nil]
      refine List.nodup_append.2 ⟨unique, by simp, ?_⟩
      intro p member q new equal
      obtain ⟨ω, inLedger, rfl⟩ := List.mem_map.1 member
      obtain rfl := List.mem_singleton.1 new
      have sameBirth := congrArg Prod.snd equal
      have earlier := past ω inLedger
      change ω.birth = G.tick + 1 at sameBirth
      rw [sameBirth] at earlier
      exact Nat.not_succ_le_self _ earlier
    · exact unique
  · rcases task with ⟨⟨u, v⟩ | ⟨u, v⟩, legal⟩ <;> intro ω member
    · change ω ∈ G.ledger ++ [_] at member
      rcases List.mem_append.1 member with old | new
      · exact Nat.le_trans (past ω old) (Nat.le_succ _)
      · obtain rfl := List.mem_singleton.1 new
        exact Nat.le_refl _
    · exact Nat.le_trans (past ω member) (Nat.le_succ _)
  · rcases task with ⟨⟨u, v⟩ | ⟨u, v⟩, legal⟩ <;> intro ω member zero
    · change ω ∈ G.ledger ++ [_] at member
      rcases List.mem_append.1 member with old | new
      · exact initial ω old zero
      · obtain rfl := List.mem_singleton.1 new
        exact False.elim (Nat.succ_ne_zero _ zero)
    · exact initial ω member zero

theorem VacuumRun.legal_adjacency_trace {N : Nat} {G H : CausalGraphSubstrate N} (run : VacuumRun G H) :
    LegalVacuumSequence G.snapshot.E run.tasks := by
  induction run with
  | nil => trivial
  | step task rest ih =>
    exact ⟨task.property, task_adjacency task ▸ ih⟩

theorem VacuumRun.final_valid_and_ledger_extension {N : Nat} {G H : CausalGraphSubstrate N}
    (run : VacuumRun G H) (valid : G.Valid) : H.Valid ∧ ∃ added, H.ledger = G.ledger ++ added := by
  induction run with
  | nil => exact ⟨valid, [], (List.append_nil _).symm⟩
  | step task rest ih =>
    obtain ⟨finalValid, added, extension⟩ := ih (task.apply_valid valid)
    refine ⟨finalValid, ?_⟩
    rcases task with ⟨⟨u, v⟩ | ⟨u, v⟩, legal⟩
    · exact ⟨_ :: added, extension.trans (List.append_assoc _ _ _)⟩
    · exact ⟨added, extension⟩

/-- §1.5.4 Every legal finite composition preserves incidence and causal adjacency,
    retains its input ledger, and admits rollback of the active adjacency and heights. -/
theorem vacuum_repertoire {N : Nat} {G H : CausalGraphSubstrate N} (run : VacuumRun G H)
    (valid : G.Valid) :
    (∀ S ∈ vacuumTrace G.snapshot.E run.tasks,
      ambientVertices S = ambientVertices G.snapshot.E ∧ (ambientVertices S).length = N ∧
      (∀ x, V_act S x ↔ ∃ y, S (y, x) = true ∨ S (x, y) = true) ∧ CausalAdjacency S) ∧
    (H.Valid ∧ ∃ added, H.ledger = G.ledger ++ added) ∧
    run.rollbackLog.foldr RecordedUndo.apply H.snapshot = G.snapshot := by
  refine ⟨?_, run.final_valid_and_ledger_extension valid, ?_⟩
  · intro S member
    obtain ⟨same, count, incidence⟩ := ambient_vertex_set_invariant G.snapshot.E run.tasks S member
    exact ⟨same, count, incidence,
      vacuum_trace_preserves_causality G.snapshot.E run.tasks valid.1 run.legal_adjacency_trace S member⟩
  · induction run with
    | nil => rfl
    | step task rest ih =>
      change task.recordUndo.apply (rest.rollbackLog.foldr RecordedUndo.apply _) = _
      rw [ih (task.apply_valid valid)]
      exact undo_elementary_task valid.2.1 task

end QBD.Ch01

#print axioms QBD.Ch01.ElementaryTaskSpace.apply_valid
#print axioms QBD.Ch01.VacuumRun.final_valid_and_ledger_extension
#print axioms QBD.Ch01.vacuum_repertoire
```

**Verification Summary:**

The machine-checked proofs establish that every finite sequence of legal elementary edge additions and deletions preserves substrate validity, ambient vertex invariance, incidence-defined vertex activation, and causal adjacency at every step while extending the creation ledger append-only and admitting exact active-snapshot restoration via its recorded rollback log. Dynamical selection rules and variable-vertex constructions remain outside this kinematic assembly. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the assembled claims of **Vacuum Repertoire** <Ref id="1.5.7" label="§1.5.7" />.

**In Plain English:**  
Section 1.5.7.2 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---

### 1.5.7.3 Type-Theoretic Validation via Lean 4 Core {#1.5.7.3}

:::note[**Lean 4 Encoding of Substrate Trajectory Realization via Forward-Only Capstone Assembly**]
:::

Type-theoretic certification of the concrete substrate trajectory realization following from **Vacuum Repertoire** <Ref id="1.5.4" label="§1.5.4" /> proceeds via the following verification strategy:

1.  **Model:** The capstone module imports the certified modules for temporal finitude, history monotonicity, and vacuum repertoire, defining legal `SubstrateTrajectory` runs with optional idle steps and lifting them into `TemporalEditHistory`.
2.  **Certified Claims:** The module certifies per-step validity (`SubstrateTrajectory.state_valid`), exact unit edge-count updates under adjacency addition and deletion, the concrete observation-ledger active-tick bound (`substrate_observation_active_tick_bound`), the joint concrete finitude bundle (`temporal_finitude_complete`), and concrete ledger causal birth rules, source-maximum height, and history monotonicity (`substrate_history_monotonicity`) in **Vacuum Repertoire** <Ref id="1.5.7" label="§1.5.7" />.
3.  **Scope Boundary:** The capstone certifies all concrete Chapter 1 structural invariants on fixed-vertex causal-graph substrates under arbitrary legal task policies. Dynamical selection rules and probabilistic transition weights are introduced in Chapter 2 and Chapter 3.

```lean
module

public import QBD.Ch01.T1_3_4_TemporalFinitude
public import QBD.Ch01.T1_4_5_HistoryMonotonicity
public import QBD.Ch01.T1_5_4_VacuumRepertoire

@[expose] public section

namespace QBD.Ch01

/-- Read a Boolean adjacency at its off-diagonal coordinates. -/
def offDiagonalAdjacency {N : Nat} (G : FinDiGraph N) : LoopFreeAdjacency N :=
  fun e => G (e.source, e.target)

private theorem edgeCount_update {N : Nat} (G : FinDiGraph N) (u v : Fin N)
    (different : u ≠ v) (value : Bool) :
    edgeCount (offDiagonalAdjacency (updateAt G (u, v) value)) + (G (u, v)).toNat =
      edgeCount (offDiagonalAdjacency G) + value.toNat := by
  let coords := List.ofFn (fun i : Fin (N * (N - 1)) => offDiagonalAt i)
  let edited : OffDiagonal N := ⟨u, v, different.symm⟩
  have distinct : coords.Nodup := by
    apply List.nodup_iff_eq_of_getElem_eq.2
    intro i j hi hj eq
    simp only [coords, List.getElem_ofFn] at eq
    have indices := congrArg offDiagonalIndex eq
    rw [offDiagonal_index_at, offDiagonal_index_at] at indices
    exact congrArg Fin.val indices
  have member : edited ∈ coords :=
    List.mem_ofFn.2 ⟨offDiagonalIndex edited, offDiagonal_at_index edited⟩
  obtain ⟨before, after, split, _⟩ := List.eq_append_cons_of_mem member
  rw [split, List.nodup_append] at distinct
  have unchanged (x : OffDiagonal N) (other : x ≠ edited) :
      offDiagonalAdjacency (updateAt G (u, v) value) x = offDiagonalAdjacency G x := by
    have differentPair : (x.source, x.target) ≠ (u, v) := by
      intro same
      apply other
      cases x
      simp only [Prod.mk.injEq] at same
      obtain ⟨rfl, rfl⟩ := same
      rfl
    simp [offDiagonalAdjacency, updateAt, differentPair]
  have beforeCount : before.countP (offDiagonalAdjacency (updateAt G (u, v) value)) =
      before.countP (offDiagonalAdjacency G) :=
    List.countP_congr fun x hx => by
      rw [unchanged x (fun eq => distinct.2.2 x hx edited (by simp) eq)]
  have afterCount : after.countP (offDiagonalAdjacency (updateAt G (u, v) value)) =
      after.countP (offDiagonalAdjacency G) :=
    List.countP_congr fun x hx => by
      rw [unchanged x (fun eq => (List.nodup_cons.1 distinct.2.1).1 (eq ▸ hx))]
  have indicator (b : Bool) : (if b then (1 : Nat) else 0) = b.toNat := by
    cases b <;> rfl
  have countCons (p : OffDiagonal N → Bool) :
      (edited :: after).countP p = after.countP p + (p edited).toNat := by
    rw [List.countP_cons, indicator]
  have newValue : offDiagonalAdjacency (updateAt G (u, v) value) edited = value := by
    simp [offDiagonalAdjacency, edited, updateAt]
  change (coords.filter _).length + _ = (coords.filter _).length + _
  rw [← List.countP_eq_length_filter, ← List.countP_eq_length_filter, split,
    List.countP_append, List.countP_append, countCons, countCons, beforeCount, afterCount, newValue]
  change before.countP (offDiagonalAdjacency G) +
      (after.countP (offDiagonalAdjacency G) + value.toNat) + (G (u, v)).toNat =
    before.countP (offDiagonalAdjacency G) +
      (after.countP (offDiagonalAdjacency G) + (G (u, v)).toNat) + value.toNat
  omega

theorem edgeCount_addAdjacency {N : Nat} (G : FinDiGraph N) (u v : Fin N)
    (different : u ≠ v) (absent : G (u, v) = false) :
    edgeCount (offDiagonalAdjacency (addAdjacency u v G)) =
      edgeCount (offDiagonalAdjacency G) + 1 := by
  simpa [addAdjacency, absent] using edgeCount_update G u v different true

theorem edgeCount_delAdjacency {N : Nat} (G : FinDiGraph N) (u v : Fin N)
    (different : u ≠ v) (present : G (u, v) = true) :
    edgeCount (offDiagonalAdjacency (delAdjacency u v G)) + 1 =
      edgeCount (offDiagonalAdjacency G) := by
  simpa [delAdjacency, present] using edgeCount_update G u v different false

/-- An initial valid substrate and a policy choosing a legal edit or an idle observation. -/
structure SubstrateTrajectory (N : Nat) where
  initial : CausalGraphSubstrate N
  initial_valid : initial.Valid
  choose : (t : LogicalTime) → (G : CausalGraphSubstrate N) → Option (ElementaryTaskSpace G)

/-- An idle tick advances the global logical clock while leaving snapshot and ledger unchanged. -/
def idleStep {N : Nat} (G : CausalGraphSubstrate N) : CausalGraphSubstrate N :=
  { G with tick := G.tick + 1 }

theorem idleStep_valid {N : Nat} {G : CausalGraphSubstrate N} (valid : G.Valid) :
    (idleStep G).Valid := by
  obtain ⟨causal, normalized, active, unique, past, initial⟩ := valid
  exact ⟨causal, normalized, active, unique,
    fun ω member => Nat.le_trans (past ω member) (Nat.le_succ _), initial⟩

def applyOptionalEdit {N : Nat} {G : CausalGraphSubstrate N}
    (task : Option (ElementaryTaskSpace G)) : CausalGraphSubstrate N :=
  match task with
  | none => idleStep G
  | some edit => edit.apply

/-- The observation index advances on idle steps as well as edits. -/
def SubstrateTrajectory.state {N : Nat} (traj : SubstrateTrajectory N) :
    LogicalTime → CausalGraphSubstrate N
  | 0 => traj.initial
  | t + 1 => applyOptionalEdit (traj.choose t (traj.state t))

/-- Every trajectory step, whether an edit or an idle hold, advances `tick` by one. -/
theorem SubstrateTrajectory.state_tick {N : Nat} (traj : SubstrateTrajectory N) (t : Nat) :
    (traj.state t).tick = traj.initial.tick + t := by
  induction t with
  | zero => simp [SubstrateTrajectory.state]
  | succ t ih =>
    change (applyOptionalEdit (traj.choose t (traj.state t))).tick = _
    cases traj.choose t (traj.state t) with
    | none => simp [applyOptionalEdit, idleStep, ih, Nat.add_assoc]
    | some task =>
      rcases task with ⟨⟨u, v⟩ | ⟨u, v⟩, _⟩ <;>
        simp [applyOptionalEdit, ElementaryTaskSpace.apply, edgeAdditionTask, edgeDeletionTask,
          ih, Nat.add_assoc]

theorem SubstrateTrajectory.state_valid {N : Nat} (traj : SubstrateTrajectory N) (t : Nat) :
    (traj.state t).Valid := by
  induction t with
  | zero => exact traj.initial_valid
  | succ t ih =>
    change (applyOptionalEdit (traj.choose t (traj.state t))).Valid
    cases traj.choose t (traj.state t) with
    | none => exact idleStep_valid ih
    | some task => exact task.apply_valid ih

def editRecords {N : Nat} {G : CausalGraphSubstrate N} :
    Option (ElementaryTaskSpace G) → List (CreationOccurrence N)
  | some ⟨.add u v, _⟩ => [⟨(u, v), G.tick + 1, newCreationHeight G.snapshot u⟩]
  | _ => []

def editInsertions {N : Nat} {G : CausalGraphSubstrate N} :
    Option (ElementaryTaskSpace G) → Nat
  | some ⟨.add _ _, _⟩ => 1
  | _ => 0

def editDeletions {N : Nat} {G : CausalGraphSubstrate N} :
    Option (ElementaryTaskSpace G) → Nat
  | some ⟨.del _ _, _⟩ => 1
  | _ => 0

theorem nodup_of_key_nodup {α β : Type} (key : α → β) {xs : List α}
    (unique : (xs.map key).Nodup) : xs.Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨fresh, rest⟩ := List.nodup_cons.1 unique
    exact List.nodup_cons.2 ⟨fun member => fresh (List.mem_map_of_mem member), ih rest⟩

/-- Extract the active adjacency, edit counts and retained records from the legal run. -/
def SubstrateTrajectory.toTemporalEditHistory {N : Nat} (traj : SubstrateTrajectory N) :
    TemporalEditHistory (CreationOccurrence N) N where
  ledger :=
    { occurrences := fun t => (traj.state t).ledger
      increments := fun t => editRecords (traj.choose t (traj.state t))
      nodup := fun t => nodup_of_key_nodup _ (traj.state_valid t).2.2.2.1
      append_tick := by
        intro t
        change (applyOptionalEdit (traj.choose t (traj.state t))).ledger = _
        cases traj.choose t (traj.state t) with
        | none => simp [applyOptionalEdit, idleStep, editRecords]
        | some task =>
          rcases task with ⟨⟨u, v⟩ | ⟨u, v⟩, legal⟩
          · rfl
          · simp [applyOptionalEdit, ElementaryTaskSpace.apply, edgeDeletionTask, editRecords] }
  adjacency := fun t => offDiagonalAdjacency (traj.state t).snapshot.E
  asymmetric := fun t e => (traj.state_valid t).1.2 e.source e.target
  insertions := fun t => editInsertions (traj.choose t (traj.state t))
  deletions := fun t => editDeletions (traj.choose t (traj.state t))
  records_per_insertion := by
    intro t
    change editInsertions (traj.choose t (traj.state t)) =
      (editRecords (traj.choose t (traj.state t))).length
    cases traj.choose t (traj.state t) with
    | none => rfl
    | some task =>
      rcases task with ⟨⟨u, v⟩ | ⟨u, v⟩, legal⟩ <;> rfl
  balance := by
    intro t
    change edgeCount (offDiagonalAdjacency
      (applyOptionalEdit (traj.choose t (traj.state t))).snapshot.E) + _ = _
    cases traj.choose t (traj.state t) with
    | none => rfl
    | some task =>
      rcases task with ⟨⟨u, v⟩ | ⟨u, v⟩, legal⟩
      · exact edgeCount_addAdjacency _ u v legal.1 legal.2.1
      · exact edgeCount_delAdjacency _ u v legal.1 legal.2

/-- Every increment is the record of an actual insertion at this observation. -/
theorem SubstrateTrajectory.increment_spec {N : Nat} (traj : SubstrateTrajectory N)
    {t : Nat} {ω : CreationOccurrence N}
    (member : ω ∈ traj.toTemporalEditHistory.ledger.increments t) :
    ω.birth = (traj.state t).tick + 1 ∧
      ω.height = newCreationHeight (traj.state t).snapshot ω.edge.1 := by
  change ω ∈ editRecords (traj.choose t (traj.state t)) at member
  cases chosen : traj.choose t (traj.state t) with
  | none => simp [chosen, editRecords] at member
  | some task =>
    rcases task with ⟨⟨u, v⟩ | ⟨u, v⟩, legal⟩
    · obtain rfl := List.mem_singleton.1 (by simpa [chosen, editRecords] using member)
      exact ⟨rfl, rfl⟩
    · simp [chosen, editRecords] at member

theorem substrate_observation_active_tick_bound {N : Nat} (traj : SubstrateTrajectory N)
    {a b B : Nat} (ordered : a ≤ b) (observationSize : (traj.state b).ledger.length = B) :
    activeTickCount traj.toTemporalEditHistory a b ≤ N * (N - 1) / 2 + 2 * B :=
  observation_active_tick_bound traj.toTemporalEditHistory ordered observationSize

/-- Capacity, recurrence and duration bounds for a concrete legal substrate trajectory. -/
structure TemporalFinitudeComplete {N : Nat} (traj : SubstrateTrajectory N) (M : Nat) : Prop where
  substrate_capacity : ∀ Δ a b T : Nat,
    (∀ t, t < T → ∀ w, d_in (traj.state t).snapshot.E w ≤ Δ ∧
      d_out (traj.state t).snapshot.E w ≤ Δ) →
    (∀ t, t < T → N ≤ a + b * t) →
    tickSum (fun t => candidateChordCount (traj.state t).snapshot.E +
      2 * directedTriangleCount (traj.state t).snapshot.E) T ≤
      3 * Δ ^ 2 * (a * T + b * T * (T - 1) / 2)
  active_ticks : ∀ {a b B : Nat}, a ≤ b → (traj.state b).ledger.length = B →
    activeTickCount traj.toTemporalEditHistory a b ≤ N * (N - 1) / 2 + 2 * B
  recurrence : ∀ observe : Fin (3 ^ (N * (N - 1) / 2) + 1) → Nat,
    ∃ i j, i < j ∧ traj.toTemporalEditHistory.adjacency (observe i) =
      traj.toTemporalEditHistory.adjacency (observe j)
  supertask : ∀ {A B τ : Nat}, A ≤ B → 0 < τ →
    OrderedStepIntervals A B τ ((B - A) / τ + 1) → False
  histories : TemporalFinitude M

theorem temporal_finitude_complete {N : Nat} (traj : SubstrateTrajectory N) (M : Nat) :
    TemporalFinitudeComplete traj M where
  substrate_capacity := graph_trial_exponent_horizon_bound (fun _ => N)
    (fun t => (traj.state t).snapshot.E)
  active_ticks := substrate_observation_active_tick_bound traj
  recurrence := fun observe => finite_state_recurrence N
    (fun k => traj.toTemporalEditHistory.adjacency (observe k))
    (fun k => traj.toTemporalEditHistory.asymmetric (observe k))
  supertask := supertask_impossibility
  histories := temporal_finitude M

/-- The dependent was inserted before the observation, and the predecessor was active
    and incoming to its source immediately before that insertion. -/
def SubstrateDep {N : Nat} (traj : SubstrateTrajectory N) (observation : Nat)
    (ω η : CreationOccurrence N) : Prop :=
  ∃ t, t < observation ∧ η ∈ traj.toTemporalEditHistory.ledger.increments t ∧
    ∃ e : CausalRelation (traj.state t),
      e.val.2 = η.edge.1 ∧ (traj.state t).activeOccurrence e = ω

/-- Occurrences retained at a given observation, including deleted occurrences. -/
abbrev SubstrateTrajectory.LedgerAt {N : Nat} (traj : SubstrateTrajectory N) (observation : Nat) :=
  {ω : CreationOccurrence N // ω ∈ (traj.state observation).ledger}

theorem substrate_causal_birth_rules {N : Nat} (traj : SubstrateTrajectory N) (observation : Nat) :
    CausalBirthRules (fun ω : traj.LedgerAt observation => ω.val.birth)
      (fun ω η => SubstrateDep traj observation ω.val η.val) := by
  have earlier (ω η : traj.LedgerAt observation)
      (dependency : SubstrateDep traj observation ω.val η.val) : ω.val.birth < η.val.birth := by
    obtain ⟨t, _, created, e, _, rflEq⟩ := dependency
    have listed := (traj.state_valid t).2.2.1 e
    have past := (traj.state_valid t).2.2.2.2.1 _ listed
    rw [rflEq] at past
    rw [(traj.increment_spec created).1]
    exact Nat.lt_succ_of_le past
  exact ⟨fun η zero ω dependency => Nat.not_lt_zero _ (zero ▸ earlier ω η dependency),
    fun {_ _} dependency => earlier _ _ dependency⟩

private theorem positive_birth_has_increment {N : Nat} (traj : SubstrateTrajectory N)
    (fromZero : traj.initial.tick = 0) {ω : CreationOccurrence N} (positive : 0 < ω.birth)
    {observation : Nat} (member : ω ∈ (traj.state observation).ledger) :
    ∃ t, t < observation ∧ ω ∈ traj.toTemporalEditHistory.ledger.increments t := by
  let ledger := traj.toTemporalEditHistory.ledger
  change ω ∈ ledger.occurrences observation at member
  induction observation with
  | zero =>
    have past : ω.birth ≤ traj.initial.tick := traj.initial_valid.2.2.2.2.1 _ member
    rw [fromZero] at past
    exact False.elim (Nat.not_lt_zero _ (Nat.lt_of_lt_of_le positive past))
  | succ observation ih =>
    rw [ledger.append_tick] at member
    rcases List.mem_append.1 member with old | new
    · obtain ⟨t, earlier, increment⟩ := ih old
      exact ⟨t, Nat.lt_trans earlier (Nat.lt_succ_self _), increment⟩
    · exact ⟨observation, Nat.lt_succ_self _, new⟩

/-- A run initialized at tick zero assigns the shifted incoming maximum to each later birth. -/
theorem substrate_source_maximum_height {N : Nat} (traj : SubstrateTrajectory N)
    (fromZero : traj.initial.tick = 0) (observation : Nat) :
    SourceMaximumHeight (fun ω : traj.LedgerAt observation => ω.val.birth)
      (fun ω η => SubstrateDep traj observation ω.val η.val) (fun ω => ω.val.height) := by
  constructor
  · intro η zero
    exact (traj.state_valid observation).2.2.2.2.2 _ η.property zero
  · intro η positive
    obtain ⟨t, beforeObservation, created⟩ :=
      positive_birth_has_increment traj fromZero positive η.property
    let ledger := traj.toTemporalEditHistory.ledger
    let snapshot := (traj.state t).snapshot
    have maximumSpec := snapshot.incomingMaximum_spec η.val.edge.1
    apply (source_max_shifted_iff _ _ _).1
    refine ⟨snapshot.incomingMaximum η.val.edge.1, ⟨?_, ?_⟩, (traj.increment_spec created).2⟩
    · intro ω dependency
      obtain ⟨s, _, alsoCreated, e, incoming, active⟩ := dependency
      have same : s = t := by
        rcases Nat.lt_trichotomy s t with earlier | equal | later
        · exact False.elim (ledger_increments_disjoint ledger earlier alsoCreated created)
        · exact equal
        · exact False.elim (ledger_increments_disjoint ledger later created alsoCreated)
      subst s
      change ω.val.height ≤ snapshot.incomingMaximum η.val.edge.1
      rw [← active]
      obtain ⟨⟨u, v⟩, present⟩ := e
      change v = η.val.edge.1 at incoming
      change snapshot.H (u, v) ≤ snapshot.incomingMaximum η.val.edge.1
      rw [incoming] at present ⊢
      exact maximumSpec.1 u present
    · rcases maximumSpec.2 with zero | ⟨u, present, attained⟩
      · exact Or.inl zero
      · let e : CausalRelation (traj.state t) := ⟨(u, η.val.edge.1), present⟩
        have listed := (traj.state_valid t).2.2.1 e
        let ω : traj.LedgerAt observation :=
          ⟨(traj.state t).activeOccurrence e,
            ledger_monotone ledger (Nat.le_of_lt beforeObservation) listed⟩
        exact Or.inr ⟨ω, ⟨t, beforeObservation, created, e, rfl, rfl⟩, attained⟩

theorem substrate_history_monotonicity {N : Nat} (traj : SubstrateTrajectory N)
    (fromZero : traj.initial.tick = 0) (observation : Nat) :
    HistoryMonotonicity (fun ω : traj.LedgerAt observation => ω.val.birth)
      (fun ω η => SubstrateDep traj observation ω.val η.val) (fun ω => ω.val.height) :=
  monotonicity_of_history (substrate_causal_birth_rules traj observation)
    (substrate_source_maximum_height traj fromZero observation)

end QBD.Ch01

#print axioms QBD.Ch01.SubstrateTrajectory.state_tick
#print axioms QBD.Ch01.SubstrateTrajectory.state_valid
#print axioms QBD.Ch01.substrate_observation_active_tick_bound
#print axioms QBD.Ch01.temporal_finitude_complete
#print axioms QBD.Ch01.substrate_history_monotonicity
```

**Verification Summary:**

The machine-checked proofs unify the Chapter 1 theorems in strictly forward-only dependency order, certifying that every legal trajectory of elementary tasks and idle steps on a valid finite causal-graph substrate satisfies the concrete active-tick, temporal-finitude, and history-monotonicity invariants. Dynamical transition probabilities and variable-vertex extensions remain outside this kinematic Core certificate. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the assembled claims of **Substrate Trajectory Realization** <Ref id="1.5.8" label="§1.5.8" />.

**In Plain English:**  
Section 1.5.7.3 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---

### 1.5.8 Corollary: Substrate Trajectory Realization {#1.5.8}

:::info[**Substrate Trajectory Realization via Legal Elementary Task Runs**]
:::

Let $(G_{t_L})_{t_L \in \mathbb{N}_0}$ be a trajectory on a fixed $N$-vertex **Causal Graph Substrate** <Ref id="1.4.1" label="§1.4.1" /> starting from a valid initial state $G_0$, where each tick either holds idle or applies a legal operation in the elementary task space. Every snapshot remains valid, the trajectory lifts to an asymmetric edit history satisfying **Temporal Finitude** <Ref id="1.3.4" label="§1.3.4" />, and whenever $G_0$ starts at tick $0$ every observation ledger satisfies monotonicity of history.

**In Plain English:**  
Section 1.5.8 formalizes the properties of the QBD corollary regarding substrate trajectory realization.

---
