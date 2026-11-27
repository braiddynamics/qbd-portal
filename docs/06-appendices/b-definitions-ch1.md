---
title: "Appendix B: Master List of Definitions & Theorems - Chapter 1"
sidebar_class_name: "theme-doc-sidebar-item-hidden"
---

This appendix serves as a centralized, rigorous catalog of the foundational mathematical postulates, definitions, axioms, lemmas, and theorems introduced in Chapter 1 of the Quantum Braid Dynamics (QBD) monograph.

---

### 1.1.5 Axiom of Choice {#1.1.5}

:::info[**Acceptance of Non-Constructive Principles based on Systemic Fertility**]
:::

If the debate over the parallel postulate marked the birth of a new view on axioms, the controversy surrounding the Axiom of Choice represents its full maturation. Here, the justification for adopting a foundational principle is almost entirely divorced from physical intuition or self-evidence, resting instead on the internal coherence and sheer utility of the mathematical system it enables.

**Introducing the Axiom of Choice**

First formulated by Ernst Zermelo in 1904, the Axiom of Choice states that for any collection of non-empty sets, there exists a function (a "choice function") that selects exactly one element from each set. For a finite collection, this is provable from more basic axioms. The power and controversy of AC arise when dealing with infinite collections. Bertrand Russell's famous analogy clarifies its nature:

  * Given an infinite collection of pairs of shoes, one can define a choice function ("for each pair, choose the left shoe").
  * But for an infinite collection of pairs of socks, where the two members of a pair are indistinguishable, no such defining rule exists.

AC asserts that a choice function nevertheless exists, even if it cannot be constructed or explicitly defined.

**Controversy and Counterintuitive Consequences**

This non-constructive character is the primary source of objection to AC, particularly from mathematicians of the constructivist and intuitionist schools, for whom "to exist" means "to be constructible". The axiom's acceptance leads to a number of deeply counterintuitive results that challenge physical understanding. The most famous of these is the Banach-Tarski paradox, which demonstrates that a solid sphere can be decomposed into a finite number of non-overlapping pieces, which can then be reassembled by rigid motions to form two solid spheres, each identical in size to the original. This result appears to violate the conservation of volume, but the paradox is resolved by noting that the "pieces" involved are so complex that they are non-measurable, as they cannot be assigned a well-defined volume.

**Justification through Systemic Utility and Equivalence**

Despite these paradoxes, the Axiom of Choice is a standard and indispensable component of modern mathematics, forming the C in ZFC (Zermelo-Fraenkel set theory with Choice), the most common foundation for the field. Its justification is almost entirely pragmatic, stemming from its immense power and the elegance of the theories it facilitates. Within the context of the other ZF axioms, AC is logically equivalent to several other powerful and widely used principles, most notably:

  * Zorn's Lemma: This principle states that a partially ordered set in which every chain (totally ordered subset) has an upper bound must contain at least one maximal element.
  * The Well-Ordering Principle: This principle asserts that any set can be "well-ordered," meaning its elements can be arranged in an order such that every non-empty subset has a least element.
    These equivalent forms, particularly Zorn's Lemma, are essential tools in numerous branches of mathematics. Their use is critical in proving fundamental theorems such as:
  * Every vector space has a basis.
  * Every commutative ring with a unit element contains a maximal ideal (Krull's Theorem).
  * The product of any collection of compact topological spaces is compact (Tychonoff's Theorem).

The mathematical community has largely accepted AC because rejecting it would mean abandoning these and countless other foundational results, effectively crippling vast areas of modern algebra, analysis, and topology. The justification is not its intuitive plausibility, but its mathematical fertility. The matter was settled formally when Kurt Gödel (1938) and Paul Cohen (1963) proved that AC is independent of the other axioms of ZF set theory; it can be neither proved nor disproved from them. Its inclusion is a genuine choice, and that choice has been made in favor of systemic power over intuitive comfort.

**In Plain English:**  
Section 1.1.5 formalizes the properties of the QBD axiom regarding axiom of choice.

---

### 1.1.6 Principle: Coherentist Justification {#1.1.6}

:::info[**Justification of Unprovable Postulates by Coherentist Criteria**]
:::

The historical evolution of axiomatic justification, epitomized by the independence of Euclid's parallel postulate and the pragmatic acceptance of the Axiom of Choice, demonstrates that when foundational postulates cannot be syntactically derived or intuitively verified as "self-evident," their legitimacy rests upon **Coherentist Justification**. Rather than seeking validation from an impossible chain of antecedent proofs, the axiomatic basis $\mathcal{A}_{\mathrm{ax}}$ of a formal deductive system $\mathfrak{D} = (\mathcal{L}, \mathcal{A}_{\mathrm{ax}}, \mathcal{I})$ is justified holistically by the emergent properties of the global structure it generates.

The adoption of an Axiomatic Basis $\mathcal{A}_{\mathrm{ax}}$ is governed exclusively by the satisfaction of four **Coherence Criteria**:

1. **Consistency:** The absence of a derivation of contradiction from the axiomatic basis, expressed by $\mathcal{A}_{\mathrm{ax}} \nvdash \perp$.
2. **Independence:** The minimality of the basis, such that for every $a \in \mathcal{A}_{\mathrm{ax}}$, $\mathcal{A}_{\mathrm{ax}} \setminus \{a\} \nvdash a$, ensuring no redundant assumptions are codified as axioms.
3. **Parsimony:** The minimization of the cardinality $|\mathcal{A}_{\mathrm{ax}}|$ and structural complexity of postulates relative to the explanatory scope of the system (Occam's razor).
4. **Fertility (Systemic Utility):** The capacity of $(\mathcal{L}, \mathcal{A}_{\mathrm{ax}}, \mathcal{I})$ to generate a rich, non-trivial body of theorems ($\mathcal{A}_{\mathrm{ax}} \vdash \theta$) that unifies disparate structures, resolves foundational paradoxes, and, in the construction of a physical theory, maps isomorphically to observable phenomena.

**Holistic Support vs. Linear Circularity**

Coherentist justification replaces the classical foundationalist model, which envisions knowledge as a hierarchical tower resting upon "self-evident" bedrock, with a relational model (analogous to Otto Neurath's ship), wherein foundational postulates and derived theorems exist in a web of mutual support.

Crucially, this mode of justification does not commit the fallacy of circular reasoning (*petitio principii*). A circular argument operates linearly ($P \vdash P$), providing no new explanatory content. Coherentist validation operates non-linearly: the axiomatic basis $\mathcal{A}_{\mathrm{ax}}$ is not proved by its consequences, but rather justified by the global stability, parsimony, and mathematical and empirical fertility of the complete deductive edifice.

:::note[**Summary Table: Epistemological Approaches**]
:::

| Dimension | Foundationalist View (Classical) | Coherentist View (Formalist / Constructive) |
| :--- | :--- | :--- |
| **Nature of Axioms** | Self-evident truths; direct descriptions of an absolute, pre-existing reality. | Foundational assumptions; formal rules defining a generative system. |
| **Source of Justification** | Direct intuition, self-evidence, or linear antecedent derivation. | Systemic properties: consistency ($\nvdash \perp$), parsimony ($\lvert\mathcal{A}_{\mathrm{ax}}\rvert$), and generative fertility. |
| **Structure of Knowledge** | Hierarchical pyramid resting on basic, unshakeable beliefs. | Holistic web of mutual logical and structural coherence. |
| **Status of Alternatives** | Categorically false if non-corresponding to intuitive reality. | Valid alternative formal systems; selection is adjudicated pragmatically by systemic fertility and coherence. |

**In Plain English:**  
Section 1.1.6 formalizes the properties of the QBD principle regarding coherentist justification.

---

### 1.2.1 Definition: Directed Acyclic Graph (DAG) {#1.2.1}

:::tip[**Directed Acyclic Graph (DAG) as the Relational Foundation of Causal Order**]
:::

A **Directed Acyclic Graph (DAG)** is a directed graph $G = (V, E)$ containing no directed cycles. Formally, there exists no sequence of vertices $(v_0, v_1, \dots, v_k)$ in $V$ of length $k \ge 1$ such that $v_0 = v_k$ and $(v_i, v_{i+1}) \in E$ for all $0 \le i < k$.

**In Plain English:**  
A directed acyclic graph contains no directed cycles. Its nonempty reachability relation is a strict partial order.

---

### 1.2.2 Definition: Bipartite Graph {#1.2.2}

:::tip[**Bipartite Graph as the Partitioned Architecture of State Transitions**]
:::

A **Bipartite Graph** is a directed graph $G = (V, E)$ whose vertex set $V$ can be partitioned into two disjoint sets, $V_A$ and $V_B$ (where $V_A \cup V_B = V$ and $V_A \cap V_B = \emptyset$), such that every directed edge connects a vertex in $V_A$ to a vertex in $V_B$ or vice versa. Formally, the edge set satisfies $E \subseteq (V_A \times V_B) \cup (V_B \times V_A)$.

**In Plain English:**  
Section 1.2.2 formalizes the properties of the QBD definition regarding bipartite graph.

---

### 1.2.3 Definition: Directed Path {#1.2.3}

:::tip[**Directed Path as the Sequence of Relational Causality**]
:::

A **Directed Path** in a directed graph $G = (V, E)$ is a sequence of vertices $(v_0, v_1, \dots, v_n)$ of length $n \ge 0$ such that for all $0 \le i < n$, the directed edge $(v_i, v_{i+1}) \in E$.

**In Plain English:**  
Consecutive directed edges form a walk that may repeat vertices.

---

### 1.2.4 Definition: Simple Path {#1.2.4}

:::tip[**Simple Path as the Acyclic Trajectory of Influence**]
:::

A **Simple Path** is a Directed Path $(v_0, v_1, \dots, v_n)$ containing no repeated vertices. Formally, $v_i \neq v_j$ for all $0 \le i < j \le n$.

**In Plain English:**  
Section 1.2.4 formalizes the properties of the QBD definition regarding simple path.

---

### 1.2.5 Definition: 2-Path {#1.2.5}

:::tip[**2-Path as the Minimal Unit of Transitive Mediation**]
:::

A **2-Path** is a simple Directed Path of length exactly $2$. Formally, it is denoted as an ordered triplet of distinct vertices $(v, w, u)$ such that $(v, w) \in E$ and $(w, u) \in E$.

**In Plain English:**  
A 2-path follows two directed edges through three distinct vertices.

---

### 1.2.6 Definition: Cycle {#1.2.6}

:::tip[**Cycle as the General Topological Expression of Causal Closure**]
:::

A **Cycle** (or directed cycle) is a non-trivial Directed Path $(v_0, v_1, \dots, v_k)$ of length $k \ge 1$ such that $v_0 = v_k$. The vertices $v_0,\ldots,v_{k-1}$ are pairwise distinct.

**In Plain English:**  
A cycle is a nonempty closed directed path with no repetition apart from its first and last vertex.

---

### 1.2.7 Definition: 2-Cycle {#1.2.7}

:::tip[**2-Cycle as the Minimal Unit of Reciprocal Causality**]
:::

A **2-Cycle** is a Cycle of length exactly $k=2$. Formally, it consists of a pair of distinct vertices $\{u, v\}$ such that $(u, v) \in E$ and $(v, u) \in E$.

**In Plain English:**  
A 2-cycle consists of the two directed edges on the same unordered pair.

---

### 1.2.8 Definition: 3-Cycle {#1.2.8}

:::tip[**3-Cycle as the Minimal Closed Loop Enclosing a Topological Area**]
:::

A **3-Cycle** is a Cycle of length exactly $k=3$. Formally, it consists of a triplet of distinct vertices $(A, B, C)$ such that $(A, B) \in E$, $(B, C) \in E$, and $(C, A) \in E$.

**In Plain English:**  
A 3-cycle uses three distinct vertices and is shortest when self-edges and reciprocal pairs are excluded.

---

### 1.3.1 Definition: Dual Time Architecture {#1.3.1}

:::tip[**Mathematical Characterization of the Dual Temporal Scales as a Formal Architecture**]
:::

The temporal structure of the physical theory is defined as a **Dual Time Architecture** constituted by the pair $(t_{phys}, t_L)$, consisting of an emergent Physical Time ($t_{phys}$) and a fundamental Global Logical Time ($t_L$).

**In Plain English:**  
A sequence index supplies order. Measuring duration requires a separate clock assignment.

---

### 1.3.2 Definition: Emergent Physical Time {#1.3.2}

:::tip[**Mathematical Characterization as Relational Physical Duration**]
:::

Let $G = (V, E, H)$ be a causal graph. For any directed causal path $\pi_{\mathrm{path}} = (v_0, v_1, \dots, v_k)$ in $G$ representing an observer's trajectory, the **Emergent Physical Time** interval $\Delta t_{phys}$ along the path is defined as:

$$
\Delta t_{phys} = \tau(\pi_{\mathrm{path}}) = f\left(k, \{H(e) \mid e \in \pi_{\mathrm{path}}\}\right)
$$

where $k$ is the topological path length and $f$ is a scaling function mapping discrete edge creation timestamps to proper time, emerging as continuous physical time in the macroscopic limit.

**In Plain English:**  
Assigned durations add along consecutive segments of a chain. Interpreting the sum as a physical clock reading requires calibration.

---

### 1.3.3 Definition: Global Logical Time {#1.3.3}

:::tip[**Global Sequencer ($t_L$) as the Fundamental Iterator of State Evolution**]
:::

Let $U_0$ be the specified input of a forward trajectory of the Universal Evolution Operator $\mathcal U$. **Global Logical Time** $t_L\in\mathbb N_0$ indexes that trajectory by labeling the input zero and incrementing the index by one for every update.

$$
U_0 \xrightarrow{\mathcal U} U_1 \xrightarrow{\mathcal U} U_2
\xrightarrow{\mathcal U}\cdots\xrightarrow{\mathcal U}U_{t_L}.
$$

The indices have their usual strict total order, including when distinct ticks have the same active configuration.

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

### 1.3.7 Lemma: Finite State Recurrence {#1.3.7}

:::info[**Finite State Recurrence via Recurrence of Directed Adjacency**]
:::

Let $V$ be a fixed finite vertex set of size $N$ and $E_t$ the loop-free directed adjacency. Among $2^{N(N-1)}+1$ observations there are two with equal adjacency, and their cumulative occurrence sets differ if a record is added between the two snapshots.

**In Plain English:**  
Section 1.3.7 formalizes the properties of the QBD lemma regarding finite state recurrence.

---

### 1.3.7.1 Proof: Finite State Recurrence {#1.3.7.1}

:::tip[**Finite State Recurrence via Pigeonhole Counting on the Adjacency Projection**]
:::

**I. Coordinates of the Adjacency Projection**

Fix a vertex set $V$ of size $N$. For the directed pair domain $P=\{(u,v)\in V^2:u\ne v\}$, each of the $N$ source vertices admits $N-1$ target vertices. An active adjacency is determined by the vector of edge indicators (**Causal Graph Substrate** <Ref id="1.4.1" label="§1.4.1" />)

$$
|P|=\sum_{u\in V}(N-1)=N(N-1),\qquad
E_t\longmapsto (\mathbf 1_{\{e\in E_t\}})_{e\in P}\in\{0,1\}^{P}.
$$

Two different edge sets differ on at least one pair, so this map is injective. The cardinality of the target is

$$
|\{0,1\}^{P}|=\prod_{e\in P}2=2^{|P|}=2^{N(N-1)}.
$$

**II. Repeated Projection**

For $m=2^{N(N-1)}+1$ observation ticks $t_1<\cdots<t_m$, suppose all adjacencies were distinct. Injectivity would give

$$
2^{N(N-1)}+1
=m
=|\{E_{t_1},\ldots,E_{t_m}\}|
\le |\{0,1\}^{P}|=2^{N(N-1)},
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

### 1.3.11.3 Type-Theoretic Validation via Lean 4 Core {#1.3.11.3}

:::note[**Lean 4 Encoding of Temporal Finitude via Finite Capacity and Ledger Induction**]
:::

Type-theoretic certification of the finitary and combinatorial core of **Temporal Finitude** <Ref id="1.3.4" label="§1.3.4" /> proceeds via the following verification strategy:

1.  **Model:** Off-diagonal directed pairs, loop-free Boolean adjacencies, duplicate-free append-only occurrence ledgers, and fixed-vertex edit histories model **Backward Accumulation** <Ref id="1.3.6" label="§1.3.6" /> and **Finite State Recurrence** <Ref id="1.3.7" label="§1.3.7" />. Ordered physical step intervals, comb traces, binary continuing-prefix trees, and zero-indexed accumulating action schedules capture sequential execution and branching history depth.
2.  **Certified Claims:** The module certifies finite injective capacity, finite pigeonhole recurrence, the asymmetric edge bound, ledger monotonicity, telescoping active-tick bounds, and sequential step-duration bounds for **Supertask Impossibility** <Ref id="1.3.8" label="§1.3.8" />. It also certifies comb and binary bounds for **Finite Capacity of History Encodings** <Ref id="1.3.9" label="§1.3.9" /> and Grim Reaper unsatisfiability in **Temporal Finitude** <Ref id="1.3.11" label="§1.3.11" />.
3.  **Scope Boundary:** The discrete model takes fixed finite vertex counts, minimum positive step durations, and injective present-state encodings as explicit premises. Real-analytic entropy concavity and measure-theoretic Markov departure lemmas remain outside this discrete Core certificate.

```lean
-- Chapter 1, Task 1B: the finitary core of Temporal Finitude (§1.3).

universe u

-- Compress the indices of `Fin (n + 1)` after removing one index.
private def removeIndex {n : Nat} (hole x : Fin (n + 1)) (different : x ≠ hole) : Fin n :=
  if below : x.val < hole.val then ⟨x.val, Nat.lt_of_lt_of_le below (Nat.le_of_lt_succ hole.isLt)⟩
  else ⟨x.val - 1, by
    have ne : x.val ≠ hole.val := fun eq => different (Fin.ext eq)
    have bound := x.isLt
    omega⟩

-- Expand a compressed index, skipping the removed index.
private def insertIndex {n : Nat} (hole : Fin (n + 1)) (x : Fin n) : Fin (n + 1) :=
  if x.val < hole.val then ⟨x.val, by omega⟩ else ⟨x.val + 1, by omega⟩

-- The expanded index lies outside the hole.
/-- The retained index is below the hole or its successor is strictly above it. -/
private theorem insertIndex_ne {n : Nat} (hole : Fin (n + 1)) (x : Fin n) :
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
private def productIndex {m n : Nat} (row : Fin m) (column : Fin n) : Fin (m * n) :=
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

-- The ordered pairs of different vertices.
structure OffDiagonal (N : Nat) where
  source : Fin N
  target : Fin N
  different : target ≠ source

-- A loop-free directed adjacency stores one bit per off-diagonal ordered pair.
abbrev LoopFreeAdjacency (N : Nat) := OffDiagonal N → Bool

-- Reverse an off-diagonal ordered pair.
def OffDiagonal.reverse {N : Nat} (edge : OffDiagonal N) : OffDiagonal N :=
  ⟨edge.target, edge.source, Ne.symm edge.different⟩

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
private def offDiagonalIndex : {N : Nat} → OffDiagonal N → Fin (N * (N - 1))
  | 0, edge => Fin.elim0 edge.source
  | _n + 1, edge => productIndex edge.source (removeIndex edge.source edge.target edge.different)

-- Recover the source and the target from an off-diagonal coordinate.
private def offDiagonalAt : {N : Nat} → Fin (N * (N - 1)) → OffDiagonal N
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
private theorem offDiagonal_at_index {N : Nat} (edge : OffDiagonal N) :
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
private theorem offDiagonal_index_at {N : Nat} (i : Fin (N * (N - 1))) :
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
private def bitVectorCode : (n : Nat) → (Fin n → Bool) → Fin (2 ^ n)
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

-- More observations than possible adjacency vectors force recurrence.
/-- Encode the off-diagonal coordinates and apply finite pigeonhole counting to the codes. -/
theorem finite_state_recurrence (N : Nat)
    (observations : Fin (2 ^ (N * (N - 1)) + 1) → LoopFreeAdjacency N) :
    ∃ i j, i < j ∧ observations i = observations j := by
  obtain ⟨i, j, ordered, equal⟩ := finite_pigeonhole (2 ^ (N * (N - 1)))
    (fun t => bitVectorCode _ (fun e => observations t (offDiagonalAt e)))
  refine ⟨i, j, ordered, ?_⟩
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
def tickSumFrom (f : Nat → Nat) (a : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => tickSumFrom f a n + f (a + n)

-- Sum a tick quantity over the half-open interval `[a, b)`.
def tickSum (f : Nat → Nat) (a b : Nat) : Nat := tickSumFrom f a (b - a)

-- A natural indicator for a tick with at least one event of the specified kind.
def positiveTick (n : Nat) : Nat := if 0 < n then 1 else 0

-- Count ticks with an insertion or a deletion, counting a tick with both once.
def activeTickCount {Ω : Type u} {N : Nat} (history : TemporalEditHistory Ω N) (a b : Nat) : Nat :=
  tickSum (fun t => positiveTick (history.insertions t + history.deletions t)) a b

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
private theorem tickSum_mono {f g : Nat → Nat} (pointwise : ∀ t, f t ≤ g t) (a b : Nat) :
    tickSum f a b ≤ tickSum g a b := by
  unfold tickSum
  induction b - a with
  | zero => exact Nat.le_refl _
  | succ n ih => exact Nat.add_le_add ih (pointwise (a + n))

-- A tick sum distributes over addition of tick quantities.
/-- The sum of total insertions and total deletions counts the two edit kinds across the window. -/
private theorem tickSum_add (f g : Nat → Nat) (a b : Nat) :
    tickSum (fun t => f t + g t) a b = tickSum f a b + tickSum g a b := by
  unfold tickSum
  induction b - a with
  | zero => rfl
  | succ n ih =>
    simp only [tickSumFrom, ih]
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
      tickSum (fun t => (ledger.increments t).length) a b := by
  have growth : ∀ n, (ledger.occurrences (a + n)).length = (ledger.occurrences a).length +
      tickSumFrom (fun t => (ledger.increments t).length) a n := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      change (ledger.occurrences (a + n + 1)).length = _
      rw [ledger.append_tick, List.length_append, ih, tickSumFrom, Nat.add_assoc]
  calc
    (ledger.occurrences b).length = (ledger.occurrences (a + (b - a))).length := by
      rw [Nat.add_sub_of_le ordered]
    _ = _ := growth (b - a)

-- At least one new record at each counted tick gives at least that much growth.
/-- The sum of the positive-increment indicators is bounded by the total size of the increments. -/
theorem occurrence_growth_lower_bound {Ω : Type u} (ledger : OccurrenceLedger Ω) {a b K : Nat}
    (ordered : a ≤ b)
    (counted : K ≤ tickSum (fun t => positiveTick (ledger.increments t).length) a b) :
    K ≤ (ledger.occurrences b).length - (ledger.occurrences a).length := by
  rw [occurrence_growth ledger ordered, Nat.add_sub_cancel_left]
  exact Nat.le_trans counted (tickSum_mono (fun t => positiveTick_le (ledger.increments t).length) a b)

-- Total insertions equal the increase in the cumulative ledger size.
/-- One recorded occurrence per insertion identifies the insertion sum with occurrence growth. -/
theorem insertion_total_eq_growth {Ω : Type u} {N : Nat} (history : TemporalEditHistory Ω N)
    {a b : Nat} (ordered : a ≤ b) :
    tickSum history.insertions a b =
      (history.ledger.occurrences b).length - (history.ledger.occurrences a).length := by
  rw [occurrence_growth history.ledger ordered, Nat.add_sub_cancel_left]
  have counts : history.insertions = fun t => (history.ledger.increments t).length :=
    funext history.records_per_insertion
  rw [counts]

-- The per-tick edge-count balance telescopes over the window.
/-- Add the next edit balance to the induction hypothesis and cancel the intermediate edge count. -/
theorem edge_count_telescopes {Ω : Type u} {N : Nat} (history : TemporalEditHistory Ω N)
    {a b : Nat} (ordered : a ≤ b) :
    edgeCount (history.adjacency b) + tickSum history.deletions a b =
      edgeCount (history.adjacency a) + tickSum history.insertions a b := by
  have telescope : ∀ n,
      edgeCount (history.adjacency (a + n)) + tickSumFrom history.deletions a n =
      edgeCount (history.adjacency a) + tickSumFrom history.insertions a n := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      have step := history.balance (a + n)
      change edgeCount (history.adjacency (a + n + 1)) + tickSumFrom history.deletions a (n + 1) = _
      simp only [tickSumFrom]
      omega
  have total := telescope (b - a)
  rwa [Nat.add_sub_of_le ordered] at total

-- Active ticks are bounded by the total number of edits.
/-- Counting at most one per tick is bounded by counting all insertions and deletions. -/
theorem active_ticks_le_edits {Ω : Type u} {N : Nat} (history : TemporalEditHistory Ω N) (a b : Nat) :
    activeTickCount history a b ≤ tickSum history.insertions a b + tickSum history.deletions a b := by
  rw [← tickSum_add]
  exact tickSum_mono (fun t => positiveTick_le (history.insertions t + history.deletions t)) a b

-- The active-tick bound retains the final edge count before weakening to ledger growth.
/-- Balance removes total deletions, leaving the start count and twice the number of insertions. -/
theorem active_tick_bound {Ω : Type u} {N : Nat} (history : TemporalEditHistory Ω N)
    {a b : Nat} (ordered : a ≤ b) :
    (activeTickCount history a b + edgeCount (history.adjacency b) ≤
      edgeCount (history.adjacency a) + 2 * tickSum history.insertions a b) ∧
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

-- A newly recorded occurrence distinguishes even snapshots with equal adjacency.
/-- Equality of the snapshot-ledger pairs would preserve membership in their second components. -/
theorem ledger_separates_recurrent_adjacency {Ω : Type u} {N : Nat} (earlier later : LoopFreeAdjacency N)
    (oldLedger newLedger : List Ω) (ω : Ω) (recorded : ω ∈ newLedger) (fresh : ω ∉ oldLedger) :
    (earlier, oldLedger) ≠ (later, newLedger) := by
  intro equal
  have sameLedger : oldLedger = newLedger := congrArg Prod.snd equal
  exact fresh (sameLedger.symm ▸ recorded)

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

#print axioms temporal_finitude
#print axioms finite_state_recurrence
#print axioms observation_active_tick_bound
#print axioms supertask_impossibility
#print axioms grim_reaper_unsatisfiable
```

**Verification Summary:**

The machine-checked proofs establish finite injective history capacity, loop-free adjacency recurrence, append-only ledger growth and active-tick bounds, sequential step-duration limits, branching capacity inequalities, and Grim Reaper schedule unsatisfiability. Real-analytic entropy concavity and measure-theoretic Markov departure proofs remain outside this discrete Core formalization. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the finitary and combinatorial logical claims of **Temporal Finitude** <Ref id="1.3.4" label="§1.3.4" />.

**In Plain English:**  
Section 1.3.11.3 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---

### 1.4.1 Definition: Causal Graph Substrate {#1.4.1}

:::tip[**Mathematical Characterization of the Relational Configuration Space as a Formal Architecture**]
:::

Let the **Causal Graph Substrate** at logical tick $t$ be the active spatial configuration $G_t=(V,E_t,H_t)$, where $V$ is a fixed finite vertex set, $E_t\subseteq V\times V$ is irreflexive and asymmetric, and $H_t:E_t\to\mathbb N_0$ records immutable causal heights of the active edge occurrences. Directed spatial cycles are permitted; the chronological order belongs to the distinct creation-event structure.

A creation occurrence is a record $\omega=(u,v,b,h)$ with birth tick $b\in\mathbb N_0$ and causal height $h\in\mathbb N_0$. At most one occurrence of a given ordered pair is created per tick. The active-occurrence map $\alpha_t:E_t\to\mathcal E_t$ identifies the current record and satisfies $H_t(u,v)=h(\alpha_t(u,v))$. The creation ledger $\mathcal E_t$ retains past occurrences after active deletion (**Historical Category** <Ref id="4.1.2" label="§4.1.2" />).

**In Plain English:**  
The snapshot stores active directed pairs and heights. A separate ledger retains the creation occurrences.

---

### 1.4.2 Definition: Abstract Event {#1.4.2}

:::tip[**Formal Characterization of Event Vertices as Pre-Geometric Nodes**]
:::

Let $V = \{ v_1, v_2, \ldots, v_N \}$ be a finite set of vertices, where each element $v \in V$ is an **Abstract Event**. An abstract event is a structureless vertex that persists across snapshots and represents the intersection of causal influences. It possesses no intrinsic coordinates, spatial volume, or physical attributes independent of its incidence relations within the edge set $E$.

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

### 1.4.9.1 Type-Theoretic Validation via Lean 4 Core {#1.4.9.1}

:::note[**Lean 4 Encoding of History Monotonicity via Birth-Tick Induction and Height Measure**]
:::

Type-theoretic certification of the causal order and least-labeling claims of **Monotonicity of History** <Ref id="1.4.5" label="§1.4.5" /> proceeds via the following verification strategy:

1.  **Model:** Creation occurrences with birth ticks, attained incoming height maxima, post-insertion re-evaluation iterates, direct dependency chains, admissible integer labelings, and the nonempty transitive dependency closure represent the historical order structure.
2.  **Certified Claims:** The module certifies the self-loop fixed-point obstruction and re-evaluation divergence of **Irreflexivity of Timestamps** <Ref id="1.4.6" label="§1.4.6" /> together with the chain height lower and endpoint bounds of **Transitive Causal Monotonicity** <Ref id="1.4.7" label="§1.4.7" />. It further certifies admissibility, unique pointwise minimality for **Least Admissible Causal Height** <Ref id="1.4.8" label="§1.4.8" />, and strict well-foundedness of the transitive dependency order.
3.  **Scope Boundary:** Causal birth ordering and the source-maximum recurrence are supplied as explicit structural premises on an abstract occurrence type. Constructing those occurrence records from concrete graph snapshots and scheduling rules lies outside this order-theoretic certificate.

```lean
-- Chapter 1, Task 1A: Monotonicity of History (§§1.4.4–1.4.9).

universe u

variable {Ω : Type u}

-- An attained maximum among zero and the heights of the selected elements.
def AttainedHeightMaximum (selected : Ω → Prop) (h : Ω → Nat) (m : Nat) : Prop :=
  (∀ ω, selected ω → h ω ≤ m) ∧ (m = 0 ∨ ∃ ω, selected ω ∧ m = h ω)

-- Post-insertion re-evaluation with the pre-insertion maximum held fixed.
def Ψ (m₀ h : Nat) : Nat := 1 + max m₀ h

-- Repeated re-evaluation from the provisional height.
def reEvalHeight (m₀ : Nat) : Nat → Nat
  | 0 => m₀ + 1
  | j + 1 => Ψ m₀ (reEvalHeight m₀ j)

-- The local creation recurrence for consecutive occurrences in a finite chain.
def ChainCreationRecurrence {k : Nat} (D : Ω → Ω → Prop) (chain : Fin k → Ω)
    (h : Ω → Nat) : Prop :=
  ∀ (i : Nat) (next : i + 1 < k),
    let predecessor := chain ⟨i, Nat.lt_trans (Nat.lt_succ_self i) next⟩
    let successor := chain ⟨i + 1, next⟩
    D predecessor successor ∧
      ∃ m : Nat, AttainedHeightMaximum (fun ω => D ω successor) h m ∧ h successor = 1 + m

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

-- Consecutive occurrences are direct dependencies in their creation snapshots.
def DirectDependencyChain {k : Nat} (D : Ω → Ω → Prop) (chain : Fin k → Ω) : Prop :=
  ∀ (i : Nat) (next : i + 1 < k),
    D (chain ⟨i, Nat.lt_trans (Nat.lt_succ_self i) next⟩) (chain ⟨i + 1, next⟩)

-- The later-birth floor and direct dependency bounds on a natural labeling.
def AdmissibleLabeling (birth : Ω → Nat) (D : Ω → Ω → Prop) (c : Ω → Nat) : Prop :=
  (∀ η, 0 < birth η → 1 ≤ c η) ∧ (∀ ω η, D ω η → c ω + 1 ≤ c η)

-- An admissible labeling bounded above pointwise by every admissible labeling.
def PointwiseLeastAdmissible (birth : Ω → Nat) (D : Ω → Ω → Prop) (h : Ω → Nat) : Prop :=
  AdmissibleLabeling birth D h ∧ ∀ c, AdmissibleLabeling birth D c → ∀ η, h η ≤ c η

-- The nonempty transitive closure, built from one direct dependency by appending steps.
inductive DPlus (D : Ω → Ω → Prop) : Ω → Ω → Prop where
  | single {ω η : Ω} : D ω η → DPlus D ω η
  | tail {ω η ζ : Ω} : DPlus D ω η → D η ζ → DPlus D ω ζ

-- The order and least-labeling conclusions of Monotonicity of History.
structure HistoryMonotonicity (birth : Ω → Nat) (D : Ω → Ω → Prop) (h : Ω → Nat) : Prop where
  chain_height_increasing : ∀ {k : Nat} {chain : Fin k → Ω}, DirectDependencyChain D chain →
    ∀ {i j : Fin k}, i < j → h (chain i) + (j.val - i.val) ≤ h (chain j) ∧ h (chain i) < h (chain j)
  height_increasing : ∀ {ω η}, DPlus D ω η → h ω < h η
  irreflexive : ∀ ω, ¬ DPlus D ω ω
  asymmetric : ∀ {ω η}, DPlus D ω η → ¬ DPlus D η ω
  transitive : ∀ {ω η ζ}, DPlus D ω η → DPlus D η ζ → DPlus D ω ζ
  well_founded : WellFounded (DPlus D)
  least : PointwiseLeastAdmissible birth D h
  unique_least : ∀ c, PointwiseLeastAdmissible birth D c → ∀ η, h η = c η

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

-- Concatenation of nonempty dependency paths.
/-- Appending each step of the second path to the first proves transitivity of `DPlus D`. -/
theorem dplus_trans {D : Ω → Ω → Prop} {ω η ζ : Ω}
    (first : DPlus D ω η) (second : DPlus D η ζ) : DPlus D ω ζ := by
  induction second with
  | single step => exact DPlus.tail first step
  | tail _ step ih => exact DPlus.tail ih step

-- Every nonempty dependency path strictly increases the height.
/-- Each step contributes a strict increase, and induction composes the increases by transitivity. -/
theorem dplus_height_strict_increase {birth : Ω → Nat} {D : Ω → Ω → Prop} {h : Ω → Nat}
    (admissible : AdmissibleLabeling birth D h) {ω η : Ω} (path : DPlus D ω η) : h ω < h η := by
  induction path with
  | single step => exact admissible.2 _ _ step
  | tail _ step ih => exact Nat.lt_trans ih (admissible.2 _ _ step)

-- Theorem 1.4.5 and §1.4.9 on creation-occurrence dependencies.
/-- The closure is a well-founded strict order under the height measure, and the
    source-maximum recurrence supplies the unique pointwise least admissible height. -/
theorem monotonicity_of_history {birth : Ω → Nat} {D : Ω → Ω → Prop} {h : Ω → Nat}
    (birthRules : CausalBirthRules birth D) (source : SourceMaximumHeight birth D h) :
    HistoryMonotonicity birth D h := by
  have admissible := source_max_is_admissible birthRules source
  have increases : ∀ {ω η}, DPlus D ω η → h ω < h η := dplus_height_strict_increase admissible
  have least : PointwiseLeastAdmissible birth D h :=
    ⟨admissible, fun _ candidate => source_max_pointwise_least birthRules source candidate⟩
  refine ⟨?_, @increases, ?_, ?_, @dplus_trans Ω D, ?_, least, ?_⟩
  · intro k chain dependencies i j order
    exact chain_height_strict_mono (source_max_chain_creation birthRules source dependencies) order
  · intro ω path
    exact Nat.lt_irrefl (h ω) (increases path)
  · intro ω η forward backward
    exact Nat.lt_asymm (increases forward) (increases backward)
  · exact Subrelation.wf (fun path => increases path) (measure h).wf
  · intro c candidate η
    exact Nat.le_antisymm (least.2 c candidate.1 η) (candidate.2 h admissible η)

#print axioms no_post_insertion_solution
#print axioms chain_height_endpoint_bound
#print axioms monotonicity_of_history
```

**Verification Summary:**

The machine-checked proofs confirm that self-loops admit no stable timestamp fixed point, that sequential dependency chains strictly increase causal height, and that the source-maximum recurrence yields the unique pointwise least admissible height while rendering the transitive dependency relation a well-founded strict partial order. Concrete snapshot generation and scheduler mechanics remain outside this abstract order-theoretic module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the logical claims of **Monotonicity of History** <Ref id="1.4.5" label="§1.4.5" />.

**In Plain English:**  
Section 1.4.9.1 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---

### 1.5.1 Definition: Elementary Task Space {#1.5.1}

:::tip[**Mathematical Characterization of the Admissible Transformation Space as a Formal Architecture**]
:::

Let the **Elementary Task Space** $\mathfrak T(G)$ consist of elementary additions and deletions on a fixed spatial vertex set $V$. An addition inserts a directed pair between distinct vertices when both orientations are absent. It assigns the source-side causal height and records the new occurrence (**Creation Timestamp** <Ref id="1.4.4" label="§1.4.4" />). A deletion removes a present edge from the active graph and retains its historical occurrence.

Each primitive preserves $V$, changes exactly one active edge, and leaves all surviving occurrence heights unchanged.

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

### 1.5.6 Lemma: Reversibility of Primitives {#1.5.6}

:::info[**Reversibility of Primitives via Partial Inverses on Active Adjacency and Heights**]
:::

Let a snapshot have adjacency $E(x)\in\{0,1\}$ and height $H(x)\in\mathbb N$ at every directed pair $x$, with height zero when absent. Both fields are restored by adding an absent pair and then deleting it, or by deleting an active pair and then restoring it at its saved height.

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

Q.E.D.

**In Plain English:**  
Section 1.5.7 formalizes the properties of the QBD proof regarding vacuum repertoire.

---

### 1.5.7.1 Type-Theoretic Validation via Lean 4 Core {#1.5.7.1}

:::note[**Lean 4 Encoding of Recorded Edge Rollback via Pointwise Equality**]
:::

Type-theoretic certification of the active-field rollback identities in **Reversibility of Primitives** <Ref id="1.5.6" label="§1.5.6" /> proceeds via the following verification strategy:

1.  **Model:** A timestamped graph pairs a Boolean directed adjacency field with a natural-number height field on an arbitrary decidable vertex set, acted upon by single-pair addition and height-recording deletion operators.
2.  **Certified Claims:** The module certifies both pointwise rollback compositions established in **Reversibility of Primitives** <Ref id="1.5.6.1" label="§1.5.6.1" />, confirming that recorded addition inverts deletion of an active edge and deletion inverts addition on an absent zero-height pair.
3.  **Scope Boundary:** The certificate checks pointwise algebraic restoration of the active adjacency and height fields under explicit presence, absence, and zero-height premises. Archival ledger retention and dynamical transition probabilities remain outside this purely kinematic check.

```lean
structure TimestampedGraph (V : Type) [DecidableEq V] where
  E : V × V → Bool
  H : V × V → Nat

def T_add {V : Type} [DecidableEq V] (e : V × V) (h_rec : Nat) (G : TimestampedGraph V) :
    TimestampedGraph V :=
  { E := fun x => if x = e then true else G.E x
    H := fun x => if x = e then h_rec else G.H x }

def T_del {V : Type} [DecidableEq V] (e : V × V) (G : TimestampedGraph V) :
    TimestampedGraph V × Nat :=
  ( { E := fun x => if x = e then false else G.E x
      H := fun x => if x = e then 0 else G.H x },
    G.H e )

theorem del_then_recorded_add_pointwise {V : Type} [DecidableEq V]
    (G : TimestampedGraph V) (e x : V × V) (h_act : G.E e = true) :
    (T_add e (T_del e G).2 (T_del e G).1).E x = G.E x ∧
    (T_add e (T_del e G).2 (T_del e G).1).H x = G.H x := by
  dsimp [T_add, T_del]
  by_cases hx : x = e
  · subst hx
    constructor
    · rw [ite_eq_left rfl]
      exact h_act.symm
    · rw [ite_eq_left rfl]
  · constructor
    · rw [ite_eq_right hx, ite_eq_right hx]
    · rw [ite_eq_right hx, ite_eq_right hx]

theorem add_then_del_pointwise {V : Type} [DecidableEq V]
    (G : TimestampedGraph V) (e x : V × V) (h_rec : Nat)
    (h_abs : G.E e = false) (h_zero : G.H e = 0) :
    (T_del e (T_add e h_rec G)).1.E x = G.E x ∧
    (T_del e (T_add e h_rec G)).1.H x = G.H x := by
  dsimp [T_add, T_del]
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

#print axioms del_then_recorded_add_pointwise
#print axioms add_then_del_pointwise
```

**Verification Summary:**

The machine-checked proofs establish that recorded edge addition exactly restores both active adjacency and causal height after deletion of a present edge, and that deletion exactly restores both fields after addition on an absent zero-height pair. Historical ledger accumulation and dynamical selection rules remain outside this pointwise kinematic certificate. The Lean 4 kernel accepts both closed proof terms using only standard axioms, certifying the rollback identities of **Reversibility of Primitives** <Ref id="1.5.6" label="§1.5.6" />.

**In Plain English:**  
Section 1.5.7.1 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---

### 1.5.7.2 Type-Theoretic Validation via Lean 4 Core {#1.5.7.2}

:::note[**Lean 4 Encoding of Vertex Emergence and Substrate Counting via Degree Updates and Horizon Induction**]
:::

Type-theoretic certification of the incidence dynamics of **Relational Vertex Emergence** <Ref id="1.5.5" label="§1.5.5" /> and the discrete counting bounds of **Finite Information Substrate** <Ref id="1.3.5" label="§1.3.5" /> proceeds via the following verification strategy:

1.  **Model:** Finite directed Boolean graphs on a fixed ambient vertex set, incoming and outgoing neighbor lists, total incidence degrees, active-vertex predicates, simple two-paths, deduplicated candidate chords, canonical directed triangles, and legal primitive task traces model both substrate counting and vertex activation.
2.  **Certified Claims:** The module certifies the trial-support product bound, simple two-path, candidate-chord, and directed-triangle bounds, and the quadratic horizon exponent bound of **Finite Information Substrate** <Ref id="1.3.5" label="§1.3.5" />. It also certifies exact degree updates, active-vertex add and delete formulas, ambient vertex invariance, and causal adjacency preservation across legal task traces for **Relational Vertex Emergence** <Ref id="1.5.5" label="§1.5.5" />.
3.  **Scope Boundary:** Uniform degree bounds, linear vertex-count growth, and per-step task legality are supplied as explicit discrete hypotheses. Real-valued Shannon entropy inequalities and continuum information limits remain outside this combinatorial Core certificate.

```lean
-- Chapter 1, Task 1C: finite update support (§1.3.5) and vertex emergence (§1.5.5).

namespace VertexEmergenceSubstrate

-- The Boolean adjacency projection of a graph on the fixed ambient type `Fin N`.
abbrev Graph (N : Nat) := Fin N × Fin N → Bool

-- The incoming neighbors of a vertex in ambient vertex order.
def inNeighbors {N : Nat} (G : Graph N) (x : Fin N) : List (Fin N) :=
  (List.finRange N).filter (fun y => G (y, x))

-- The outgoing neighbors of a vertex in ambient vertex order.
def outNeighbors {N : Nat} (G : Graph N) (x : Fin N) : List (Fin N) :=
  (List.finRange N).filter (fun y => G (x, y))

-- Incoming degree counts the sources of present incoming edges.
def d_in {N : Nat} (G : Graph N) (x : Fin N) : Nat := (inNeighbors G x).length

-- Outgoing degree counts the targets of present outgoing edges.
def d_out {N : Nat} (G : Graph N) (x : Fin N) : Nat := (outNeighbors G x).length

-- Total incidence degree is the sum of the incoming and outgoing degrees.
def d_tot {N : Nat} (G : Graph N) (x : Fin N) : Nat := d_in G x + d_out G x

-- An active vertex has positive total incidence degree.
def V_act {N : Nat} (G : Graph N) (x : Fin N) : Prop := 0 < d_tot G x

-- Sum a natural quantity over the vertices or other indices of a finite type.
def finSum {n : Nat} (f : Fin n → Nat) : Nat := ((List.finRange n).map f).sum

-- Sum the quantities at ticks `0` through `T - 1`.
def tickSum (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | T + 1 => tickSum f T + f T

-- Ordered endpoint pairs of simple two-paths through a given middle vertex.
def simpleTwoPathsThrough {N : Nat} (G : Graph N) (w : Fin N) : List (Fin N × Fin N) :=
  ((inNeighbors G w).flatMap (fun v => (outNeighbors G w).map (fun u => (v, u)))).filter
    (fun (v, u) => decide (v ≠ w ∧ w ≠ u ∧ v ≠ u))

-- Count simple directed two-paths by their unique middle vertex.
def simpleTwoPathCount {N : Nat} (G : Graph N) : Nat :=
  finSum (fun w => (simpleTwoPathsThrough G w).length)

-- Project every simple two-path to its ordered return chord and deduplicate the result.
def candidateChords {N : Nat} (G : Graph N) : List (Fin N × Fin N) :=
  ((List.finRange N).flatMap (fun w => (simpleTwoPathsThrough G w).map Prod.swap)).eraseDups

-- Count the distinct ordered return chords supported by the graph's simple two-paths.
def candidateChordCount {N : Nat} (G : Graph N) : Nat := (candidateChords G).length

-- Keep exactly the simple two-paths that start at the least vertex and close into a directed cycle.
def canonicalTrianglesThrough {N : Nat} (G : Graph N) (w : Fin N) : List (Fin N × Fin N) :=
  (simpleTwoPathsThrough G w).filter (fun (v, u) => decide (v < w ∧ v < u) && G (u, v))

-- Count each directed triangle by the middle vertex of its least-start rotation.
def directedTriangleCount {N : Nat} (G : Graph N) : Nat :=
  finSum (fun w => (canonicalTrianglesThrough G w).length)

-- The product of all deletion-trial outcome counts.
def deletionOutcomeProduct {C : Nat} (d : Fin C → Nat) : Nat := (List.ofFn d).prod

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

-- The endpoint list contains exactly the simple two-paths through its middle vertex.
/-- Membership requires the two directed edges and all three pairwise distinctness conditions. -/
theorem simple_two_path_membership {N : Nat} (G : Graph N) (v w u : Fin N) :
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
theorem simple_two_path_nodup {N : Nat} (G : Graph N) (w : Fin N) :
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
theorem candidate_chords_spec {N : Nat} (G : Graph N) :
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
theorem candidate_chord_count_le_two_paths {N : Nat} (G : Graph N) :
    candidateChordCount G ≤ simpleTwoPathCount G := by
  unfold candidateChordCount candidateChords simpleTwoPathCount finSum
  refine Nat.le_trans (eraseDups_distinct_and_shorter _).2 ?_
  rw [List.length_flatMap]
  simp only [List.length_map]
  exact Nat.le_refl _

-- The triangle list at a middle vertex contains exactly the canonical directed cycles through it.
/-- Closing the path supplies the third edge. The strictly least start selects one rotation
    per cycle, and each selected path occurs once in its middle-vertex list. -/
theorem canonical_triangles_spec {N : Nat} (G : Graph N) (w : Fin N) :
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
theorem directed_triangle_count_le_two_paths {N : Nat} (G : Graph N) :
    directedTriangleCount G ≤ simpleTwoPathCount G :=
  sum_map_le (fun _ => List.length_filter_le _ _) _

-- Count the full neighbor-pair list for one middle vertex.
/-- Each incoming neighbor gives a row with exactly one pair per outgoing neighbor. -/
private theorem two_path_count_at_le_degree_product {N : Nat} (G : Graph N) (w : Fin N) :
    (simpleTwoPathsThrough G w).length ≤ d_in G w * d_out G w := by
  unfold simpleTwoPathsThrough
  refine Nat.le_trans (List.length_filter_le _ _) ?_
  rw [List.length_flatMap]
  simpa only [List.length_map, d_in, d_out, sum_map_const] using
    (Nat.le_refl ((inNeighbors G w).length * (outNeighbors G w).length))

-- Count simple two-paths by the degree product and the uniform degree bound.
/-- Each middle vertex contributes at most its incoming times outgoing degree, which is at most `Δ²`. -/
theorem two_path_count_bound {N : Nat} (G : Graph N) (Δ : Nat)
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
theorem trial_exponent_bound {N : Nat} (G : Graph N) (Δ A C : Nat)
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
theorem graph_trial_exponent_bound {N : Nat} (G : Graph N) (Δ : Nat)
    (degreeBound : ∀ w, d_in G w ≤ Δ ∧ d_out G w ≤ Δ) :
    candidateChordCount G + 2 * directedTriangleCount G ≤ 3 * Δ ^ 2 * N :=
  trial_exponent_bound G Δ (candidateChordCount G) (directedTriangleCount G) degreeBound
    (candidate_chord_count_le_two_paths G) (directed_triangle_count_le_two_paths G)

-- Linear vertex growth gives the time-dependent bound on the snapshot exponent.
/-- Substitute the bound `N ≤ a + b * t` into the snapshot counting inequality. -/
theorem trial_exponent_linear_growth {N : Nat} (G : Graph N) (Δ A C a b t : Nat)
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
theorem substrate_horizon_bound (N A C : Nat → Nat) (G : (t : Nat) → Graph (N t)) (Δ a b T : Nat)
    (degreeBound : ∀ t, t < T → ∀ w, d_in (G t) w ≤ Δ ∧ d_out (G t) w ≤ Δ)
    (additions : ∀ t, t < T → A t ≤ simpleTwoPathCount (G t))
    (deletions : ∀ t, t < T → C t ≤ simpleTwoPathCount (G t))
    (growth : ∀ t, t < T → N t ≤ a + b * t) :
    tickSum (fun t => A t + 2 * C t) T ≤ 3 * Δ ^ 2 * (a * T + b * T * (T - 1) / 2) :=
  trial_exponent_horizon_bound A C Δ a b T (fun t ht =>
    trial_exponent_linear_growth (G t) Δ (A t) (C t) a b t
      (degreeBound t ht) (additions t ht) (deletions t ht) (growth t ht))

-- Update a single coordinate of a Boolean function.
private def updateBit {α : Type} [DecidableEq α] (f : α → Bool) (key : α) (value : Bool) : α → Bool :=
  fun x => if x = key then value else f x

-- Set the adjacency bit of the inserted edge.
def T_add {N : Nat} (u v : Fin N) (G : Graph N) : Graph N := updateBit G (u, v) true

-- Clear the adjacency bit of the deleted edge.
def T_del {N : Nat} (u v : Fin N) (G : Graph N) : Graph N := updateBit G (u, v) false

-- The adjacency conditions of the causal graph substrate.
def CausalAdjacency {N : Nat} (G : Graph N) : Prop :=
  (∀ x, G (x, x) = false) ∧ (∀ u v, G (u, v) = true → G (v, u) = false)

-- A primitive vacuum task edits one ordered pair at the same ambient size.
inductive VacuumTask (N : Nat) where
  | add (u v : Fin N)
  | del (u v : Fin N)

-- The adjacency projection of a primitive task's output.
def VacuumTask.result {N : Nat} (task : VacuumTask N) (G : Graph N) : Graph N :=
  match task with
  | .add u v => T_add u v G
  | .del u v => T_del u v G

-- The snapshot admissibility conditions for primitive vacuum tasks in §§1.5.1–1.5.3.
def VacuumTask.Legal {N : Nat} (task : VacuumTask N) (G : Graph N) : Prop :=
  match task with
  | .add u v => u ≠ v ∧ G (u, v) = false ∧ G (v, u) = false
  | .del u v => u ≠ v ∧ G (u, v) = true

-- The ambient vertex set in its canonical order, including isolated vertices.
def ambientVertices {N : Nat} (_G : Graph N) : List (Fin N) := List.finRange N

-- All snapshots of a run, including the input and final snapshots.
def vacuumTrace {N : Nat} (G : Graph N) : List (VacuumTask N) → List (Graph N)
  | [] => [G]
  | task :: rest => G :: vacuumTrace (task.result G) rest

-- Every task in a sequence is checked against its own input snapshot.
def LegalVacuumSequence {N : Nat} (G : Graph N) : List (VacuumTask N) → Prop
  | [] => True
  | task :: rest => task.Legal G ∧ LegalVacuumSequence (task.result G) rest

-- Positive total degree is exactly edge incidence.
/-- A vertex is active precisely when it is the source or target of some present directed edge. -/
theorem active_vertex_iff_incident {N : Nat} (G : Graph N) (x : Fin N) :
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
private theorem countP_updateBit {α : Type} [DecidableEq α] (f : α → Bool) (key : α) (value : Bool)
    (xs : List α) (distinct : xs.Nodup) :
    xs.countP (updateBit f key value) + (if key ∈ xs then (f key).toNat else 0) =
      xs.countP f + (if key ∈ xs then value.toNat else 0) := by
  induction xs with
  | nil => simp
  | cons x tail ih =>
    obtain ⟨fresh, rest⟩ := List.nodup_cons.1 distinct
    by_cases here : x = key
    · subst x
      have unchanged : tail.countP (updateBit f key value) = tail.countP f := by
        apply List.countP_congr
        intro y member
        have different : y ≠ key := fun equal => fresh (equal ▸ member)
        simp [updateBit, different]
      rw [List.countP_cons, List.countP_cons, unchanged]
      simp only [List.mem_cons, true_or]
      cases f key <;> cases value <;> simp [updateBit, Bool.toNat, Nat.add_comm, Nat.add_left_comm]
    · have unchanged : updateBit f key value x = f x := by simp [updateBit, here]
      rw [List.countP_cons, List.countP_cons, unchanged]
      simp only [List.mem_cons, Ne.symm here, false_or]
      have counts := ih rest
      omega

-- Outgoing degree changes only in the row of the edited edge's source.
/-- Apply the one-coordinate count identity to the source row. All other rows are unchanged. -/
private theorem out_degree_update {N : Nat} (G : Graph N) (u v x : Fin N) (value : Bool) :
    d_out (updateBit G (u, v) value) x + (if x = u then (G (u, v)).toNat else 0) =
      d_out G x + (if x = u then value.toNat else 0) := by
  by_cases source : x = u
  · subst x
    have counts := countP_updateBit (fun y => G (u, y)) v value (List.finRange N) (List.nodup_finRange N)
    unfold updateBit at counts
    simpa [d_out, outNeighbors, ← List.countP_eq_length_filter, updateBit] using counts
  · simp [d_out, outNeighbors, updateBit, source]

-- Incoming degree changes only in the column of the edited edge's target.
/-- Apply the one-coordinate count identity to the target column. All other columns are unchanged. -/
private theorem in_degree_update {N : Nat} (G : Graph N) (u v x : Fin N) (value : Bool) :
    d_in (updateBit G (u, v) value) x + (if x = v then (G (u, v)).toNat else 0) =
      d_in G x + (if x = v then value.toNat else 0) := by
  by_cases target : x = v
  · subst x
    have counts := countP_updateBit (fun y => G (y, v)) u value (List.finRange N) (List.nodup_finRange N)
    unfold updateBit at counts
    simpa [d_in, inNeighbors, ← List.countP_eq_length_filter, updateBit] using counts
  · simp [d_in, inNeighbors, updateBit, target]

-- The outgoing degree change from inserting an absent pair.
/-- Only the source gains an outgoing edge. -/
theorem add_out_degree {N : Nat} (G : Graph N) (u v x : Fin N) (absent : G (u, v) = false) :
    d_out (T_add u v G) x = d_out G x + (if x = u then 1 else 0) := by
  simpa [T_add, absent, Bool.toNat] using out_degree_update G u v x true

-- The incoming degree change from inserting an absent pair.
/-- Only the target gains an incoming edge. -/
theorem add_in_degree {N : Nat} (G : Graph N) (u v x : Fin N) (absent : G (u, v) = false) :
    d_in (T_add u v G) x = d_in G x + (if x = v then 1 else 0) := by
  simpa [T_add, absent, Bool.toNat] using in_degree_update G u v x true

-- The total incidence change from inserting an absent pair.
/-- Sum the outgoing and incoming changes to add one contribution at each endpoint. -/
theorem add_total_degree {N : Nat} (G : Graph N) (u v x : Fin N) (absent : G (u, v) = false) :
    d_tot (T_add u v G) x = d_tot G x + (if x = u then 1 else 0) + (if x = v then 1 else 0) := by
  unfold d_tot
  rw [add_out_degree G u v x absent, add_in_degree G u v x absent]
  ac_rfl

-- Addition activates both endpoints and retains all previously active vertices.
/-- The degree increments make each endpoint active and leave all other degrees unchanged. -/
theorem add_active_vertices {N : Nat} (G : Graph N) (u v x : Fin N) (absent : G (u, v) = false) :
    V_act (T_add u v G) x ↔ V_act G x ∨ x = u ∨ x = v := by
  unfold V_act
  rw [add_total_degree G u v x absent]
  by_cases source : x = u <;> by_cases target : x = v <;> simp [source, target] <;> omega

-- The outgoing degree change from deleting a present pair.
/-- The source loses one outgoing incidence. The additive form avoids truncated subtraction. -/
theorem del_out_degree {N : Nat} (G : Graph N) (u v x : Fin N) (present : G (u, v) = true) :
    d_out (T_del u v G) x + (if x = u then 1 else 0) = d_out G x := by
  simpa [T_del, present, Bool.toNat] using out_degree_update G u v x false

-- The incoming degree change from deleting a present pair.
/-- The target loses one incoming incidence. The additive form records the exact loss. -/
theorem del_in_degree {N : Nat} (G : Graph N) (u v x : Fin N) (present : G (u, v) = true) :
    d_in (T_del u v G) x + (if x = v then 1 else 0) = d_in G x := by
  simpa [T_del, present, Bool.toNat] using in_degree_update G u v x false

-- The total incidence change from deleting a present pair.
/-- Add the incoming and outgoing losses to the new degree to recover the old degree. -/
theorem del_total_degree {N : Nat} (G : Graph N) (u v x : Fin N) (present : G (u, v) = true) :
    d_tot (T_del u v G) x + (if x = u then 1 else 0) + (if x = v then 1 else 0) = d_tot G x := by
  have output := del_out_degree G u v x present
  have input := del_in_degree G u v x present
  unfold d_tot
  omega

-- Deletion removes an endpoint from the active set exactly at old degree one.
/-- Distinct endpoints lose one incidence each, and every other total degree is unchanged. -/
theorem del_active_vertices {N : Nat} (G : Graph N) (u v x : Fin N)
    (distinct : u ≠ v) (present : G (u, v) = true) :
    V_act (T_del u v G) x ↔ V_act G x ∧ ¬ ((x = u ∨ x = v) ∧ d_tot G x = 1) := by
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
theorem vacuum_task_preserves_causality {N : Nat} (G : Graph N) (task : VacuumTask N)
    (causal : CausalAdjacency G) (legal : task.Legal G) : CausalAdjacency (task.result G) := by
  have diagonalUnchanged (u v x : Fin N) (different : u ≠ v) (value : Bool) :
      updateBit G (u, v) value (x, x) = false := by
    have other : (x, x) ≠ (u, v) := by
      intro equal
      obtain ⟨source, target⟩ := Prod.mk.injEq .. |>.mp equal
      exact different (source.symm.trans target)
    simp [updateBit, other, causal.1 x]
  cases task with
  | add u v =>
    obtain ⟨different, _, reverseAbsent⟩ := legal
    refine ⟨fun x => diagonalUnchanged u v x different true, ?_⟩
    intro x y present
    change updateBit G (u, v) true (x, y) = true at present
    change updateBit G (u, v) true (y, x) = false
    by_cases edited : (x, y) = (u, v)
    · obtain ⟨rfl, rfl⟩ := Prod.mk.injEq .. |>.mp edited
      simp [updateBit, Ne.symm different, reverseAbsent]
    · have wasPresent : G (x, y) = true := by simpa [updateBit, edited] using present
      have reverseUnedited : (y, x) ≠ (u, v) := by
        intro equal
        obtain ⟨rfl, rfl⟩ := Prod.mk.injEq .. |>.mp equal
        rw [reverseAbsent] at wasPresent
        contradiction
      simp [updateBit, reverseUnedited, causal.2 x y wasPresent]
  | del u v =>
    obtain ⟨different, _⟩ := legal
    refine ⟨fun x => diagonalUnchanged u v x different false, ?_⟩
    intro x y present
    change updateBit G (u, v) false (x, y) = true at present
    change updateBit G (u, v) false (y, x) = false
    have wasPresent : G (x, y) = true := by
      unfold updateBit at present
      split at present
      · contradiction
      · exact present
    unfold updateBit
    split
    · rfl
    · exact causal.2 x y wasPresent

-- Ambient vertices and incidence throughout any finite primitive sequence.
/-- Every snapshot stays on the same `Fin N`. Its ambient enumeration is unchanged,
    and its active vertices are precisely the endpoints of its present edges. -/
theorem ambient_vertex_set_invariant {N : Nat} (G : Graph N) (tasks : List (VacuumTask N)) :
    ∀ S ∈ vacuumTrace G tasks,
      ambientVertices S = ambientVertices G ∧ (ambientVertices S).length = N ∧
      (∀ x, V_act S x ↔ ∃ y, S (y, x) = true ∨ S (x, y) = true) := by
  intro S _
  exact ⟨rfl, List.length_finRange, active_vertex_iff_incident S⟩

-- Causal adjacency holds at every step of a finite legal sequence.
/-- Induction checks each legal edit against its input and propagates the causal adjacency conditions. -/
theorem vacuum_trace_preserves_causality {N : Nat} (G : Graph N) (tasks : List (VacuumTask N))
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

#print axioms support_product_bound
#print axioms graph_trial_exponent_bound
#print axioms substrate_horizon_bound
#print axioms ambient_vertex_set_invariant
#print axioms vacuum_trace_preserves_causality

end VertexEmergenceSubstrate
```

**Verification Summary:**

The machine-checked proofs confirm the discrete trial-support and quadratic horizon counting bounds alongside exact degree updates, active-vertex membership formulas, ambient vertex invariance, and preservation of irreflexive asymmetric adjacency across legal primitive task sequences. Real-valued Shannon entropy chain rules and continuum scaling assumptions remain outside this finite combinatorial module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the discrete claims of **Relational Vertex Emergence** <Ref id="1.5.5" label="§1.5.5" /> and **Finite Information Substrate** <Ref id="1.3.5" label="§1.3.5" />.

**In Plain English:**  
Section 1.5.7.2 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---
