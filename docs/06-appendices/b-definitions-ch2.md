---
title: "Appendix B: Master List of Definitions & Theorems - Chapter 2"
sidebar_class_name: "theme-doc-sidebar-item-hidden"
---

This appendix serves as a centralized, rigorous catalog of the foundational mathematical postulates, definitions, axioms, lemmas, and theorems introduced in Chapter 2 of the Quantum Braid Dynamics (QBD) monograph.

---

### 2.1.1 Definition: Axiom 1 Directed Causal Link {#2.1.1}

:::tip[**Establishment of the Directed Causal Link as the Fundamental Relational Unit by Irreflexivity and Asymmetry**]
:::

It is herein established that the fundamental unit of relation within the **Causal Graph Substrate** <Ref id="1.4.1" label="§1.4.1" /> shall be the **Directed Causal Link**, denoted as the ordered pair $(u, v)$, acting upon the set of Abstract Events $V$. The validity of the edge set $E \subset V \times V$ is strictly conditioned upon the absolute satisfaction of the following two invariant properties for all elements within the domain:

1.  **Strict Irreflexivity:** The relation shall not, under any circumstance, connect a vertex to itself. For every vertex $u$ contained within the set $V$, the edge $(u, u)$ is categorically excluded from the set $E$. This prohibition enforces the requirement that no event may serve as its own causal antecedent.
2.  **Strict Asymmetry:** The relation shall not permit immediate reciprocity. For every distinct pair of vertices $u$ and $v$ contained within $V$, the existence of the direct edge $(u, v)$ within $E$ necessitates the absolute absence of the inverse edge $(v, u)$ from $E$. This prohibition enforces the local directionality of causal influence.

The existence of an edge $e = (u, v)$ constitutes the physical encoding of the proposition that event $u$ acts as the necessary causal antecedent of event $v$ within the local reference frame.

**In Plain English:**  
A directed causal link represents the primitive cause-and-effect relation, acting as a one-way temporal ratchet that drives cosmic updates.

---

### 2.2.1 Theorem: Insufficiency of Antisymmetry {#2.2.1}

:::info[**Non-Equivalence between Antisymmetry and Irreflexivity through the Permissibility of Self-Loops**]
:::

Let the condition of **Antisymmetry** be defined conventionally by the proposition $\forall u, v \in V : ((u, v) \in E \land (v, u) \in E) \implies u = v$. This condition is formally insufficient to satisfy the requirements of the **Directed Causal Link** <Ref id="2.1.1" label="§2.1.1" />, as it is satisfied vacuously by the reflexive relation $(u, u)$ whereas the Causal Primitive mandates Strict Irreflexivity. Consequently, a causal structure governed solely by Antisymmetry physically permits Directed Cycles of length $k=1$, which are prohibited otherwise.

**In Plain English:**  
Section 2.2.1 formalizes the properties of the QBD theorem regarding insufficiency of antisymmetry.

---

### 2.2.2 Lemma: Pathology of Self-Loops {#2.2.2}

:::info[**Classification of Reflexive Edges as Directed Cycles of Length One**]
:::

Let a self-loop incident to a vertex $u$ be denoted by $e = (u, u)$, which constitutes a directed cycle of length $k=1$ representing a **Cycle** <Ref id="1.2.6" label="§1.2.6" />. Consequently, this configuration is excluded under **Directed Acyclic Graph (DAG)** <Ref id="1.2.1" label="§1.2.1" />.

**In Plain English:**  
Section 2.2.2 formalizes the properties of the QBD lemma regarding pathology of self-loops.

---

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

**In Plain English:**  
Section 2.2.2.1 formalizes the properties of the QBD proof regarding pathology of self-loops.

---

### 2.2.3 Lemma: Thermodynamic Nullity {#2.2.3}

:::info[**Thermodynamic Nullity via Invariance of Simple-Path Counts under a Self-Loop**]
:::

Let $\Omega(G)$ count a family of simple directed paths specified by their vertex and edge sequences. This family is unchanged by adding a self-loop, so its logarithmic path entropy is unchanged on the domain $\Omega(G)>0$.

**In Plain English:**  
Section 2.2.3 formalizes the properties of the QBD lemma regarding thermodynamic nullity.

---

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

**In Plain English:**  
Section 2.2.3.1 formalizes the properties of the QBD proof regarding thermodynamic nullity.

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

**In Plain English:**  
Section 2.2.4 formalizes the properties of the QBD proof regarding insufficiency of antisymmetry.

---

### 2.2.4.1 Type-Theoretic Validation via Lean 4 Core {#2.2.4.1}

:::note[**Lean 4 Encoding of Antisymmetry Insufficiency via Counter-Model Construction**]
:::

Type-theoretic certification of the logical gap established in **Insufficiency of Antisymmetry** <Ref id="2.2.4" label="§2.2.4" /> proceeds via the following verification strategy:

1.  **Model:** Abstract directed edge relations over an arbitrary vertex type together with the universal relational predicates for antisymmetry and irreflexivity represent the candidate causal constraints.
2.  **Certified Claims:** The module certifies the existential counter-model of **Insufficiency of Antisymmetry** <Ref id="2.2.4" label="§2.2.4" />, demonstrating that an antisymmetric binary relation need not be irreflexive.
3.  **Scope Boundary:** The proof exhibits a two-element equality counter-model to separate the two abstract relational axioms. Physical selection of irreflexivity and dynamical consequences of self-loops remain outside this pure counter-model check.

```lean
-- Define a Causal Relation as a binary predicate mapping pairs to a Proposition
def CausalRelation (V : Type) := V → V → Prop

-- Define standard mathematical Antisymmetry
def IsAntisymmetric (V : Type) (R : CausalRelation V) : Prop :=
  ∀ u v : V, R u v → R v u → u = v

-- Define Strict Irreflexivity
def IsIrreflexive (V : Type) (R : CausalRelation V) : Prop :=
  ∀ v : V, ¬ R v v

-- Typeclass enforcing the strict legislative properties of a valid QBD Causal Primitive
class AdmissibleCausalGraph (V : Type) (R : CausalRelation V) where
  irreflexive : IsIrreflexive V R
  asymmetric  : ∀ u v : V, R u v → ¬ R v u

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

#print axioms antisymmetry_insufficient
```

**Verification Summary:**

The machine-checked proof exhibits a concrete two-element counter-model under equality that satisfies antisymmetry while violating irreflexivity, confirming that antisymmetry alone cannot forbid self-loops. This check addresses only the logical independence of the two abstract relational predicates and does not formalize dynamical or thermodynamic self-loop exclusion. The Lean 4 kernel accepts the closed proof term using only standard axioms, certifying the logical gap in **Insufficiency of Antisymmetry** <Ref id="2.2.4" label="§2.2.4" />.

**In Plain English:**  
Section 2.2.4.1 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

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

**In Plain English:**  
Section 2.3.1 formalizes the properties of the QBD definition regarding axiom 2 geometric constructibility.

---

### 2.3.2 Theorem: Geometric Constructibility {#2.3.2}

:::info[**Convergence of Constructible Graph States to Acyclic Unions via Geometric Quanta**]
:::

Let a sequence of reduction states have strictly decreasing natural-number cycle potential at every step. Then the sequence is finite; candidate-relative PUC and elementary triangle closure specify the local addition rule, while strict descent of a particular scheduler is an additional hypothesis (**Axiom 2 Geometric Constructibility** <Ref id="2.3.1" label="§2.3.1" />).

**In Plain English:**  
A 3-cycle represents the minimal closed loop of causality, constituting the fundamental 'geometric quantum' or atom of physical space.

---

### 2.3.3 Lemma: Geometric Quantum {#2.3.3}

:::info[**Minimal Closed Cycle Compatible by the Causal Primitive**]
:::

Let the Geometric Quantum $\gamma$ denote the subgraph induced by the ordered triplet of vertices $(u, v, w)$ such that the edge set contains exactly $\{(u, v), (v, w), (w, u)\}$. Then this structure constitutes the minimal closed cycle compatible with the **Directed Causal Link** <Ref id="2.1.1" label="§2.1.1" />, excluding cycles of length 1 and 2, and the set of all $\gamma \subset G$ constitutes the basis for emergent spatial area.

**In Plain English:**  
Section 2.3.3 formalizes the properties of the QBD lemma regarding geometric quantum.

---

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

**In Plain English:**  
Section 2.3.3.1 formalizes the properties of the QBD proof regarding geometric quantum.

---

### 2.3.4 Lemma: Principle of Unique Causality (PUC) {#2.3.4}

:::info[**Prohibition of Causal Redundancy via Path Set Sparsity**]
:::

Let $v\to w\to u$ be a simple directed two-path and let $\Pi_{\ell\le2}(v,u)$ contain all simple directed paths of length one or two from $v$ to $u$. Then the candidate passes PUC if and only if $|\Pi_{\ell\le2}(v,u)|=1$, with the sole path $v\to w\to u$ (**Axiom 2 Geometric Constructibility** <Ref id="2.3.1" label="§2.3.1" />).

**In Plain English:**  
Section 2.3.4 formalizes the properties of the QBD lemma regarding principle of unique causality (puc).

---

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

**In Plain English:**  
Section 2.3.4.1 formalizes the properties of the QBD proof regarding principle of unique causality (puc).

---

### 2.3.5 Lemma: Lexicographic Potential {#2.3.5}

:::info[**Quantification of Topological Complexity via Cycle Ordering**]
:::

Let the **Lexicographic Potential** $\Phi(G)$ be the ordered pair $(L_{\max}, N_{L_{\max}})$ mapping a finite graph $G$ to the state space $\mathcal{P} = \mathbb{N} \times \mathbb{N}$ ordered lexicographically. The relation $<$ on $\mathcal{P}$ constitutes a strict order satisfying irreflexivity, asymmetry, and transitivity.

**In Plain English:**  
Section 2.3.5 formalizes the properties of the QBD lemma regarding lexicographic potential.

---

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

**In Plain English:**  
Section 2.3.5.1 formalizes the properties of the QBD proof regarding lexicographic potential.

---

### 2.3.6 Lemma: Well-Foundedness {#2.3.6}

:::info[**Termination via Strictly Decreasing Topological Processes**]
:::

Let $\Phi(G)$ denote the **Lexicographic Potential** <Ref id="2.3.5" label="§2.3.5" /> of a finite graph $G$. Then the codomain of $\Phi$ is well-ordered, and any trajectory $G_0, G_1, \dots$ satisfying the descent condition $\Phi(G_{t+1}) < \Phi(G_t)$ constitutes a finite sequence.

**In Plain English:**  
Section 2.3.6 formalizes the properties of the QBD lemma regarding well-foundedness.

---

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

**In Plain English:**  
Section 2.3.6.1 formalizes the properties of the QBD proof regarding well-foundedness.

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

**In Plain English:**  
Section 2.3.7 formalizes the properties of the QBD proof regarding geometric constructibility.

---

### 2.3.7.1 Type-Theoretic Validation via Lean 4 Core {#2.3.7.1}

:::note[**Lean 4 Encoding of Geometric Quantum and Unique Causality via Simple Cycle Bounds**]
:::

Type-theoretic certification of the minimal cycle length and short-path uniqueness established in **Geometric Quantum** <Ref id="2.3.3" label="§2.3.3" /> and **Principle of Unique Causality (PUC)** <Ref id="2.3.4" label="§2.3.4" /> proceeds via the following verification strategy:

1.  **Model:** Finite directed graphs on an irreflexive, asymmetric causal relation together with simple directed cycle lists and two-step causal mediation sets model elementary closed geometries and short-path channels.
2.  **Certified Claims:** The module certifies that every simple directed cycle has length at least three, that a directed 3-cycle attains this minimum for **Geometric Quantum** <Ref id="2.3.3" label="§2.3.3" />, and that unique mediation is equivalent to singleton short-path cardinality for **Principle of Unique Causality (PUC)** <Ref id="2.3.4" label="§2.3.4" />.
3.  **Scope Boundary:** Irreflexivity and asymmetry of the underlying directed edge relation are taken as explicit premises. Dynamical selection of 3-cycles and physical no-cloning interpretations remain outside this discrete graph-theoretic certificate.

```lean
namespace GeometricQuantumPUC

universe u
variable {V : Type u} {n : Nat}

-- Axiom 1 combines strict irreflexivity and asymmetry.
structure AdmissibleCausalGraph (E : V → V → Prop) : Prop where
  irreflexive : ∀ v, ¬ E v v
  asymmetric : ∀ v u, E v u → ¬ E u v

-- Form the successive ordered edges of a vertex sequence.
def edgesFrom (start : V) : List V → List (V × V)
  | [] => []
  | next :: rest => (start, next) :: edgesFrom next rest

-- Close a nonempty sequence with an edge back to its starting vertex.
def cycleEdges : List V → List (V × V)
  | [] => []
  | start :: rest => edgesFrom start (rest ++ [start])

-- A simple cycle records its distinct vertices before the closing edge.
def IsSimpleCycle (E : V → V → Prop) (vertices : List V) : Prop :=
  vertices ≠ [] ∧ vertices.Nodup ∧ ∀ e ∈ cycleEdges vertices, E e.1 e.2

-- The geometric quantum on three vertices has exactly the cyclic orientations.
def triangleEdges (v w : Fin 3) : Prop :=
  (v = 0 ∧ w = 1) ∨ (v = 1 ∧ w = 2) ∨ (v = 2 ∧ w = 0)

-- The three vertices of a candidate simple two-path are distinct.
def ThreeDistinct (v w u : V) : Prop := v ≠ w ∧ v ≠ u ∧ w ≠ u

-- PUC requires the specified support, no direct bypass, and a unique intermediate vertex.
def IsCompliant2Path (E : V → V → Prop) (v w u : V) : Prop :=
  E v w ∧ E w u ∧ ¬ E v u ∧ (∀ x, E v x ∧ E x u → x = w)

-- Filter the finite vertex set to the intermediate vertices of simple two-edge paths.
def middleVertices (E : Fin n → Fin n → Prop) [DecidableRel E] (v u : Fin n) : List (Fin n) :=
  (List.finRange n).filter (fun x => decide (x ≠ v ∧ x ≠ u ∧ E v x ∧ E x u))

-- List the direct path first when present, followed by one path per intermediate vertex.
def shortPaths (E : Fin n → Fin n → Prop) [DecidableRel E] (v u : Fin n) : List (List (Fin n)) :=
  if v = u then [] else
    (if E v u then [[v, u]] else []) ++ (middleVertices E v u).map (fun x => [v, x, u])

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
theorem no_simple_cycle_length_one {E : V → V → Prop} (axiom1 : AdmissibleCausalGraph E)
    {vertices : List V} (cycle : IsSimpleCycle E vertices) : vertices.length ≠ 1 := by
  intro length
  rcases vertices with _ | ⟨v, _ | ⟨w, rest⟩⟩
  · simp at length
  · exact axiom1.irreflexive v (cycle.2.2 (v, v) (by simp [cycleEdges, edgesFrom]))
  · simp at length

-- Exclusion of a two-edge simple cycle.
/-- Traversing the two edges would give an edge and its reverse, forbidden by asymmetry. -/
theorem no_simple_cycle_length_two {E : V → V → Prop} (axiom1 : AdmissibleCausalGraph E)
    {vertices : List V} (cycle : IsSimpleCycle E vertices) : vertices.length ≠ 2 := by
  intro length
  rcases vertices with _ | ⟨v, _ | ⟨w, _ | ⟨x, rest⟩⟩⟩
  · simp at length
  · simp at length
  · exact axiom1.asymmetric v w
      (cycle.2.2 (v, w) (by simp [cycleEdges, edgesFrom]))
      (cycle.2.2 (w, v) (by simp [cycleEdges, edgesFrom]))
  · simp at length

-- Universal lower bound on compatible simple-cycle length.
/-- Positive cycle length and the two local exclusions force at least three edges. -/
theorem simple_cycle_length_ge_three {E : V → V → Prop} (axiom1 : AdmissibleCausalGraph E)
    {vertices : List V} (cycle : IsSimpleCycle E vertices) : 3 ≤ vertices.length := by
  have positive := List.length_pos_iff.mpr cycle.1
  have notOne := no_simple_cycle_length_one axiom1 cycle
  have notTwo := no_simple_cycle_length_two axiom1 cycle
  omega

-- The lower bound is attained by the geometric quantum.
/-- The three cyclic orientations obey Axiom 1 and close the simple cycle 0, 1, 2. -/
theorem geometric_quantum_attains_minimum :
    AdmissibleCausalGraph triangleEdges ∧ IsSimpleCycle triangleEdges [0, 1, 2] ∧
      (cycleEdges ([0, 1, 2] : List (Fin 3))).length = 3 := by
  have directed (v w : Fin 3) : triangleEdges v w → v ≠ w ∧ ¬ triangleEdges w v := by
    rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> (unfold triangleEdges; decide)
  refine ⟨⟨fun v edge => (directed v v edge).1 rfl, fun v w edge => (directed v w edge).2⟩,
    ⟨by decide, by decide, ?_⟩, rfl⟩
  intro e member
  have listed : e = (0, 1) ∨ e = (1, 2) ∨ e = (2, 0) := by
    simpa [cycleEdges, edgesFrom] using member
  rcases listed with rfl | rfl | rfl <;> (unfold triangleEdges; decide)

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

#print axioms simple_cycle_length_ge_three
#print axioms geometric_quantum_attains_minimum
#print axioms puc_iff_short_paths_singleton

end GeometricQuantumPUC
```

**Verification Summary:**

The machine-checked proofs establish that no simple directed cycle of length one or two exists under irreflexive asymmetric adjacency, that a directed 3-cycle realizes the exact minimum length three, and that unique causal mediation is equivalent to singleton short-path cardinality. Dynamical transition rates and physical no-cloning interpretations remain outside this discrete combinatorial formalization. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the logical claims of **Geometric Quantum** <Ref id="2.3.3" label="§2.3.3" /> and **Principle of Unique Causality (PUC)** <Ref id="2.3.4" label="§2.3.4" />.

**In Plain English:**  
Section 2.3.7.1 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---

### 2.4.1 Theorem: General Cycle Decomposition {#2.4.1}

:::info[**Finite Decomposition of General Cycles via the Alternating Application of Chordal Addition and Entropic Deletion**]
:::

Let the kinematic reduction benchmark start from an isolated directed cycle $C_k$, $k\ge4$, insert the frozen perimeter two-path chords once, and then delete an edge from a cycle longer than three until none remains. Then it terminates with $L_{\max}\le3$ after at most $3\cdot k$ edge mutations; for $k\ge5$ the output is asymmetric, while the unguarded four-cycle benchmark need not be.

**In Plain English:**  
Section 2.4.1 formalizes the properties of the QBD theorem regarding general cycle decomposition.

---

### 2.4.2 Lemma: Confluence of the Constructor {#2.4.2}

:::info[**Local Confluence via Edge-Overlapping Rewrite Operations**]
:::

Let legal proposals and their new heights be fixed from one input snapshot. Then merging the resulting directed edge-height pairs is independent of their accumulation order, with any reciprocal rejection evaluated on the same complete proposal set.

**In Plain English:**  
Section 2.4.2 formalizes the properties of the QBD lemma regarding confluence of the constructor.

---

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

**In Plain English:**  
Section 2.4.2.1 formalizes the properties of the QBD proof regarding confluence of the constructor.

---

### 2.4.3 Lemma: Chordlessness of Maximal Cycles {#2.4.3}

:::info[**Topological Chordlessness via Maximal Cycles**]
:::

Let the input be exactly the isolated directed cycle $C_k$ with edges $i\to i+1\pmod k$, $k\ge4$. Then this initial maximal cycle is chordless and each of its $k$ perimeter two-paths passes candidate-relative PUC (**Principle of Unique Causality (PUC)** <Ref id="2.3.4" label="§2.3.4" />).

**In Plain English:**  
Section 2.4.3 formalizes the properties of the QBD lemma regarding chordlessness of maximal cycles.

---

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

**In Plain English:**  
Section 2.4.3.1 formalizes the properties of the QBD proof regarding chordlessness of maximal cycles.

---

### 2.4.4 Lemma: Reduction via Deletion {#2.4.4}

:::info[**Strict Descent of the Lexicographic Potential via Edge Deletion**]
:::

Let $e$ denote an edge belonging to a simple cycle $C$ of maximal length within a graph $G$ characterized by the state valuation $\Phi(G)$ (**Lexicographic Potential** <Ref id="2.3.5" label="§2.3.5" />). Then the deletion of $e$ yields a graph $G'$ satisfying the strict descent condition $\Phi(G') < \Phi(G)$.

**In Plain English:**  
Section 2.4.4 formalizes the properties of the QBD lemma regarding reduction via deletion.

---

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

**In Plain English:**  
Section 2.4.4.1 formalizes the properties of the QBD proof regarding reduction via deletion.

---

### 2.4.5 Lemma: Decrease in Parallel Updates {#2.4.5}

:::info[**Net Reduction of Topological Complexity via Parallel Rewriting**]
:::

Let the isolated-cycle benchmark perform its single chord-addition phase followed by deletion-only pruning of cycles longer than three. Then it uses at most $k$ additions and $2\cdot k$ deletions, and its final cycle potential is smaller than that of its initial $C_k$ (**Chordlessness of Maximal Cycles** <Ref id="2.4.3" label="§2.4.3" />).

**In Plain English:**  
Section 2.4.5 formalizes the properties of the QBD lemma regarding decrease in parallel updates.

---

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

**In Plain English:**  
Section 2.4.5.1 formalizes the properties of the QBD proof regarding decrease in parallel updates.

---

### 2.4.6 Lemma: Sequential Constructor Diamond {#2.4.6}

:::info[**Sequential Constructor Diamond via Order Independence of Two Overlapping Sequential Additions**]
:::

Let the four endpoints $v,w,u,x$ be distinct with $(v,x)\notin E$, both paths $v\to w\to u$ and $w\to u\to x$ pass PUC and the bounded reverse-witness guard, and the chord heights dominate old outgoing heights at their respective targets. Then both candidate admissions are preserved in either sequential order and the final active timestamped graph is the same.

**In Plain English:**  
Section 2.4.6 formalizes the properties of the QBD lemma regarding sequential constructor diamond.

---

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

**In Plain English:**  
Section 2.4.6.1 formalizes the properties of the QBD proof regarding sequential constructor diamond.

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

**In Plain English:**  
Section 2.4.7 formalizes the properties of the QBD proof regarding general cycle decomposition.

---

### 2.4.7.1 Type-Theoretic Validation via Lean 4 Core {#2.4.7.1}

:::note[**Lean 4 Encoding of Lexicographic Well-Foundedness via Well-Order Instantiation**]
:::

Type-theoretic certification of the descent guarantee established in **Well-Foundedness** <Ref id="2.3.6" label="§2.3.6" /> proceeds via the following verification strategy:

1.  **Model:** Abstract directed causal relations, directed 3-cycle predicates, unique-causality two-path constraints, and the lexicographic order on pairs of natural numbers represent the cycle-length and multiplicity potential.
2.  **Certified Claims:** The module certifies well-foundedness of the lexicographic product order on natural-number pairs, strict descent under either maximum-cycle-length reduction or multiplicity reduction, and uniqueness of the intermediate vertex along compliant two-paths for **Well-Foundedness** <Ref id="2.3.6" label="§2.3.6" />.
3.  **Scope Boundary:** The certificate assumes that a graph transition strictly reduces either the maximum cycle length or its multiplicity as an input hypothesis. Proving that concrete cycle-deletion updates achieve that reduction on arbitrary finite graphs lies outside this order-theoretic module.

```lean
-- Establish the implicit event universe variable
variable {V : Type}

-- Define a Causal Relation as a binary predicate mapping pairs to a Proposition
def CausalRelation (V : Type) := V → V → Prop

-- Directed 3-cycle template (IsGeometricQuantum)
def IsGeometricQuantum (R : CausalRelation V) (u v w : V) : Prop :=
  R u v ∧ R v w ∧ R w u

-- Principle of Unique Causality (PUC) (IsCompliant2Path)
def IsCompliant2Path (R : CausalRelation V) (u w v : V) : Prop :=
  R u w ∧ R w v ∧ ¬ R u v ∧ (∀ z : V, R u z ∧ R z v → z = w)

/--
THEOREM 1: Lexicographic Potential Relation is Well-Founded
Formally establishes that Prod.Lex on Nat × Nat is well-founded,
guaranteeing the existence of no infinite descending chains in the state space.
-/
theorem lexicographic_relation_wf :
    WellFounded (Prod.Lex (fun (a b : Nat) => a < b) (fun (a b : Nat) => a < b)) :=
  (inferInstance : WellFoundedRelation (Nat × Nat)).wf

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

/--
THEOREM 3: PUC Precludes Alternative Intermediate Nodes
Proves that under the Principle of Unique Causality, no alternative intermediate node z ≠ w
can form a 2-path from u to v, certifying that 2-path routing channels are unique.
-/
theorem puc_precludes_alternative_intermediate :
    ∀ (R : CausalRelation V) (u w v : V),
    IsCompliant2Path R u w v →
    ∀ z : V, R u z → R z v → z = w := by
  intro R u w v h_puc z h_uz h_zv
  exact h_puc.2.2.2 z ⟨h_uz, h_zv⟩

#print axioms lexicographic_relation_wf
#print axioms lexicographic_descent_admissible
#print axioms puc_precludes_alternative_intermediate
```

**Verification Summary:**

The machine-checked proofs confirm that the lexicographic product order on natural-number pairs admits no infinite descending chains, that reducing either maximum cycle length or multiplicity yields a strict descending step, and that compliant two-paths admit a unique intermediate vertex. Demonstrating that concrete graph rewrite steps realize this lexicographic decrease remains outside this abstract order certificate. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the descent guarantee of **Well-Foundedness** <Ref id="2.3.6" label="§2.3.6" />.

**In Plain English:**  
Section 2.4.7.1 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---

### 2.4.7.2 Type-Theoretic Validation via Lean 4 Core {#2.4.7.2}

:::note[**Lean 4 Encoding of Constructor Confluence and Maximal Chordlessness via Frozen Snapshot Evaluation**]
:::

Type-theoretic certification of frozen constructor confluence and maximal-cycle chordlessness in **Confluence of the Constructor** <Ref id="2.4.2" label="§2.4.2" /> and **Chordlessness of Maximal Cycles** <Ref id="2.4.3" label="§2.4.3" /> proceeds via the following verification strategy:

1.  **Model:** Frozen snapshot adjacencies, unique-mediation chord proposals, source-maximum creation heights, reciprocal-pair cancellation rules, and finite simple directed cycles of length $k \ge 4$ model single-tick constructor evaluation.
2.  **Certified Claims:** The module certifies order-independent frozen snapshot confluence, creation-height uniqueness, reciprocal-pair cancellation, and the five-vertex shared-mediator example for **Confluence of the Constructor** <Ref id="2.4.2" label="§2.4.2" />. It also certifies isolated-cycle chordlessness for **Chordlessness of Maximal Cycles** <Ref id="2.4.3" label="§2.4.3" /> and the $k = 4$ versus $k \ge 5$ reciprocal-chord threshold of **General Cycle Decomposition** <Ref id="2.4.7" label="§2.4.7" />.
3.  **Scope Boundary:** Snapshot freezing and non-reciprocal chord admission are supplied as explicit structural rules of the discrete update. Multi-tick pruning termination and probabilistic proposal sampling remain outside this single-tick confluence module.

```lean
namespace ConstructorConfluence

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

-- The active snapshot assigns a natural-number height to each active edge.
structure TimestampedGraph (V : Type) where
  edges : EdgeSet V
  height : (e : V × V) → edges e → Nat

-- Creation height is one plus the maximum incoming height at the source, including zero.
def IsCreationHeight (G : TimestampedGraph V) (source : V) (height : Nat) : Prop :=
  ∃ maximum : Nat, height = 1 + maximum ∧
    (∀ (x : V) (hx : G.edges (x, source)), G.height (x, source) hx ≤ maximum) ∧
    (maximum = 0 ∨ ∃ (x : V) (hx : G.edges (x, source)), G.height (x, source) hx = maximum)

-- Both proposal sets consist of absent edges and share heights computed in the active snapshot.
structure FrozenBatch (G : TimestampedGraph V) (B₁ B₂ : EdgeSet V) where
  absent : ∀ e, edgeUnion B₁ B₂ e → ¬ G.edges e
  height : (e : V × V) → edgeUnion B₁ B₂ e → Nat
  creationHeight : ∀ e he, IsCreationHeight G e.1 (height e he)

-- The merge keeps an active edge's height and uses the frozen height for a retained proposal.
noncomputable def mergedHeight (G : TimestampedGraph V) (B : EdgeSet V)
    (h : (e : V × V) → B e → Nat) (e : V × V)
    (he : edgeUnion G.edges (reciprocalFilter B) e) : Nat := by
  classical
  exact if old : G.edges e then G.height e old else
    h e (he.elim (fun active => False.elim (old active)) And.left)

-- Candidate-relative PUC as in the geometric decomposition baseline.
def IsCompliant2Path (R : V → V → Prop) (u w v : V) : Prop :=
  R u w ∧ R w v ∧ ¬ R u v ∧ (∀ z : V, R u z ∧ R z v → z = w)

-- The five-vertex snapshot from §2.4.2.1 Part IV.
def sharingEdges : EdgeSet (Fin 5) :=
  fun e => e ∈ ([(0, 1), (1, 2), (2, 3), (3, 4), (0, 4)] : List (Fin 5 × Fin 5))

-- The two return-edge proposals obtained in the five-vertex snapshot.
def sharingBatch : EdgeSet (Fin 5) :=
  edgeUnion (fun e => e = (2, 0)) (fun e => e = (4, 2))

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

-- Uniqueness of a snapshot creation height.
/-- Independent computations at the same source agree, including on overlapping proposals. -/
theorem creationHeight_unique {G : TimestampedGraph V} {u : V} {h₁ h₂ : Nat}
    (first : IsCreationHeight G u h₁) (second : IsCreationHeight G u h₂) : h₁ = h₂ := by
  obtain ⟨m₁, rfl, upper₁, attained₁⟩ := first
  obtain ⟨m₂, rfl, upper₂, attained₂⟩ := second
  have le₁₂ : m₁ ≤ m₂ := attained₁.elim (fun eq => eq.symm ▸ Nat.zero_le m₂)
    (fun ⟨x, hx, eq⟩ => eq ▸ upper₂ x hx)
  have le₂₁ : m₂ ≤ m₁ := attained₂.elim (fun eq => eq.symm ▸ Nat.zero_le m₁)
    (fun ⟨x, hx, eq⟩ => eq ▸ upper₁ x hx)
  rw [Nat.le_antisymm le₁₂ le₂₁]

-- Frozen constructor confluence.
/-- Swapping the two proposals preserves the filtered set, merged edges, and each merged height. -/
theorem frozen_constructor_confluence (G : TimestampedGraph V) (B₁ B₂ : EdgeSet V)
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

-- Arithmetic of perimeter displacements.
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

#print axioms frozen_constructor_confluence
#print axioms isolated_cycle_two_path
#print axioms reciprocal_chord_threshold
#print axioms chorded_cycle_asymmetric_irreflexive

end ConstructorConfluence
```

**Verification Summary:**

The machine-checked proofs confirm that frozen constructor evaluation is order-independent with unique creation heights, that reciprocal chord proposals cancel cleanly, that maximal cycles of length at least four carry no interior chords, and that reciprocal chords occur at $k = 4$ but not for $k \ge 5$. Multi-tick deletion schedules and stochastic transition weights remain outside this frozen-snapshot formalization. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the logical claims of **Confluence of the Constructor** <Ref id="2.4.2" label="§2.4.2" /> and **Chordlessness of Maximal Cycles** <Ref id="2.4.3" label="§2.4.3" />.

**In Plain English:**  
Section 2.4.7.2 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---

### 2.4.7.3 Type-Theoretic Validation via Lean 4 Core {#2.4.7.3}

:::note[**Lean 4 Encoding of Deletion Descent and Sequential Diamond via Finite Cycle Catalogs**]
:::

Type-theoretic certification of deletion descent, parallel pruning termination, and sequential commutation in **Reduction via Deletion** <Ref id="2.4.4" label="§2.4.4" /> and **Decrease in Parallel Updates** <Ref id="2.4.5" label="§2.4.5" /> proceeds via the following verification strategy:

1.  **Model:** Finite simple-cycle catalogs, exact edge-deletion filtering, lexicographic maximum-length and multiplicity potentials, bounded $3k$-mutation parallel benchmarks, and sequential two-step constructor updates model cycle reduction dynamics.
2.  **Certified Claims:** The module certifies exact cycle filtering and strict lexicographic descent for **Reduction via Deletion** <Ref id="2.4.4" label="§2.4.4" /> together with the $3k$ mutation budget and pruning termination to $L_{\max} \le 3$ for **Decrease in Parallel Updates** <Ref id="2.4.5" label="§2.4.5" />. It also certifies two-step commutation under four-endpoint height dominance for **Sequential Constructor Diamond** <Ref id="2.4.6" label="§2.4.6" />.
3.  **Scope Boundary:** Finite ambient vertex cardinality, maximal-cycle edge selection, and four-endpoint height dominance are taken as explicit discrete hypotheses. Thermodynamic deletion rates and global stochastic convergence remain outside this deterministic combinatorial check.

```lean
namespace DeletionDescentDiamond

variable {V : Type} {n : Nat}

-- Directed edges are ordered vertex pairs.
abbrev Edge (V : Type) := V × V

section FiniteCycles

-- List all vertex sequences of length at most the given bound.
private def vertexLists (vertices : List V) : Nat → List (List V)
  | 0 => [[]]
  | bound + 1 => [] :: vertices.flatMap (fun v => (vertexLists vertices bound).map (v :: ·))

-- A simple cycle starts at its least vertex, so cyclic rotations are counted once.
def IsSimpleCycle (cycle : List (Fin n)) : Prop :=
  cycle.Nodup ∧ ∃ start rest, cycle = start :: rest ∧ ∀ v ∈ rest, start.val ≤ v.val

-- Check simplicity and the canonical starting vertex on the finite list.
private def simpleCycleCheck (cycle : List (Fin n)) : Bool :=
  decide cycle.Nodup && match cycle with
    | [] => false
    | start :: rest => rest.all (fun v => decide (start.val ≤ v.val))

-- Include the closing edge by taking successor indices modulo the cycle length.
def cycleEdges (cycle : List V) : List (Edge V) :=
  List.ofFn fun i : Fin cycle.length =>
    (cycle[i.val], cycle[(i.val + 1) % cycle.length]'(Nat.mod_lt _ (Nat.zero_lt_of_lt i.isLt)))

-- The finite catalog enumerates all canonical simple cycles on the fixed vertex set.
def cycleCatalog (n : Nat) : List (List (Fin n)) :=
  (vertexLists (List.finRange n) n).filter simpleCycleCheck

-- Detect whether a cycle uses a particular edge.
def usesEdge (e : Edge (Fin n)) (cycle : List (Fin n)) : Bool :=
  decide (e ∈ cycleEdges cycle)

-- A cycle is active exactly when all of its edges are present.
def activeCycles (edges : List (Edge (Fin n))) : List (List (Fin n)) :=
  (cycleCatalog n).filter (fun cycle => (cycleEdges cycle).all (fun e => decide (e ∈ edges)))

-- Restrict the active cycles to one length.
def cyclesAt (edges : List (Edge (Fin n))) (length : Nat) : List (List (Fin n)) :=
  (activeCycles edges).filter (fun cycle => decide (cycle.length = length))

-- The longest active simple-cycle length is zero on an empty cycle list.
def longestCycle (edges : List (Edge (Fin n))) : Nat :=
  ((activeCycles edges).map List.length).max?.getD 0

-- The potential records the longest length and the number of active cycles of that length.
def potential (edges : List (Edge (Fin n))) : Nat × Nat :=
  (longestCycle edges, (cyclesAt edges (longestCycle edges)).length)

-- Delete an ordered edge from the finite edge set.
def deleteEdge (edges : List (Edge (Fin n))) (e : Edge (Fin n)) : List (Edge (Fin n)) :=
  edges.filter (fun a => decide (a ≠ e))

-- One pruning step removes any edge of any active cycle longer than three.
inductive PruneStep {n : Nat} : List (Edge (Fin n)) → List (Edge (Fin n)) → Prop where
  | remove {edges : List (Edge (Fin n))} {cycle : List (Fin n)} {e : Edge (Fin n)}
      (active : cycle ∈ activeCycles edges) (long : 3 < cycle.length)
      (onCycle : e ∈ cycleEdges cycle) : PruneStep edges (deleteEdge edges e)

-- A counted run can follow any sequence of legal pruning choices.
inductive PruneRun {n : Nat} : Nat → List (Edge (Fin n)) → List (Edge (Fin n)) → Prop where
  | zero (edges : List (Edge (Fin n))) : PruneRun 0 edges edges
  | next {j : Nat} {start middle finish : List (Edge (Fin n))}
      (step : PruneStep start middle) (rest : PruneRun j middle finish) :
      PruneRun (j + 1) start finish

-- The perimeter of the isolated cycle is the increasing enumeration with a closing edge.
def perimeter (n : Nat) : List (Edge (Fin n)) := cycleEdges (List.finRange n)

-- Return chords are indexed by the target vertex.
def returnChord (i : Fin n) : Edge (Fin n) :=
  (⟨(i.val + 2) % n, Nat.mod_lt _ (Nat.zero_lt_of_lt i.isLt)⟩, i)

-- Phase one inserts the selected subset of the frozen return-chord candidates.
def chordedPerimeter (selected : List (Fin n)) : List (Edge (Fin n)) :=
  perimeter n ++ selected.map returnChord

-- Membership in the bounded enumeration.
/-- Every list of allowed vertices appears at each bound at least as large as its length. -/
private theorem mem_vertexLists {vertices : List V} {bound : Nat} {cycle : List V}
    (length : cycle.length ≤ bound) (allowed : cycle ⊆ vertices) :
    cycle ∈ vertexLists vertices bound := by
  induction bound generalizing cycle with
  | zero =>
    have empty : cycle = [] := List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero length)
    simp [empty, vertexLists]
  | succ bound ih =>
    cases cycle with
    | nil => simp [vertexLists]
    | cons v rest =>
      apply List.mem_cons_of_mem
      exact List.mem_flatMap.mpr ⟨v, allowed (by simp), List.mem_map.mpr
        ⟨rest, ih (by simpa using length) (fun _ h => allowed (List.mem_cons_of_mem _ h)), rfl⟩⟩

-- Uniqueness in the bounded enumeration.
/-- Different first vertices give disjoint blocks, with no duplicates in any block. -/
private theorem vertexLists_nodup {vertices : List V} (unique : vertices.Nodup) (bound : Nat) :
    (vertexLists vertices bound).Nodup := by
  induction bound with
  | zero => simp [vertexLists]
  | succ bound ih =>
    simp only [vertexLists, List.nodup_cons, List.mem_flatMap, List.mem_map, List.cons_ne_nil,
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
private theorem simpleCycle_length_le {cycle : List (Fin n)} (simple : IsSimpleCycle cycle) :
    cycle.length ≤ n := by
  simpa using simple.1.length_le_of_subset (fun a _ => List.mem_finRange a)

-- Exactness of the cycle catalog.
/-- The catalog lists precisely the canonical simple cycles and lists each once. -/
theorem cycle_catalog_exact (n : Nat) :
    (cycleCatalog n).Nodup ∧
    (∀ cycle, cycle ∈ cycleCatalog n ↔ IsSimpleCycle cycle) := by
  constructor
  · exact (vertexLists_nodup (List.nodup_finRange n) n).filter _
  · intro cycle
    have check : simpleCycleCheck cycle = true ↔ IsSimpleCycle cycle := by
      cases cycle with
      | nil => simp [simpleCycleCheck, IsSimpleCycle]
      | cons start rest =>
        simp only [simpleCycleCheck, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq,
          IsSimpleCycle]
        exact ⟨fun ⟨distinct, minimum⟩ => ⟨distinct, start, rest, rfl, minimum⟩,
          fun ⟨distinct, a, tail, eq, minimum⟩ => by cases eq; exact ⟨distinct, minimum⟩⟩
    simp only [cycleCatalog, List.mem_filter, check]
    exact ⟨And.right, fun simple =>
      ⟨mem_vertexLists (simpleCycle_length_le simple) (fun a _ => List.mem_finRange a), simple⟩⟩

-- Active cycle membership.
/-- An active cycle is simple, canonical, and uses only active edges. -/
private theorem mem_activeCycles {edges : List (Edge (Fin n))} {cycle : List (Fin n)} :
    cycle ∈ activeCycles edges ↔ IsSimpleCycle cycle ∧ ∀ e ∈ cycleEdges cycle, e ∈ edges := by
  simp [activeCycles, (cycle_catalog_exact n).2, List.all_eq_true]

-- Edge membership after deletion.
/-- Deletion keeps precisely the old edges other than the selected pair. -/
private theorem mem_deleteEdge {edges : List (Edge (Fin n))} {e a : Edge (Fin n)} :
    a ∈ deleteEdge edges e ↔ a ∈ edges ∧ a ≠ e := by
  simp [deleteEdge]

-- Exact cycle survival under edge deletion.
/-- A cycle remains active precisely when it was active and did not traverse the deleted edge. -/
theorem deletion_cycle_filter (edges : List (Edge (Fin n))) (e : Edge (Fin n))
    (cycle : List (Fin n)) :
    cycle ∈ activeCycles (deleteEdge edges e) ↔ cycle ∈ activeCycles edges ∧
      e ∉ cycleEdges cycle := by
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
private theorem longestCycle_le {edges : List (Edge (Fin n))} {bound : Nat}
    (upper : ∀ c ∈ activeCycles edges, c.length ≤ bound) : longestCycle edges ≤ bound := by
  unfold longestCycle
  cases h : ((activeCycles edges).map List.length).max? with
  | none => exact Nat.zero_le _
  | some m => exact (List.max?_le_iff h).mpr (by simpa using upper)

-- Every active cycle is bounded by the maximum.
/-- Membership supplies a lower bound on the longest active length. -/
private theorem length_le_longestCycle {edges : List (Edge (Fin n))} {c : List (Fin n)}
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
    (maximal : c.length = longestCycle edges) (hit : e ∈ cycleEdges c) :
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
    have nonempty : cycleEdges cycle ≠ [] := by
      apply List.length_pos_iff.mp
      simpa [cycleEdges] using (show 0 < cycle.length by omega)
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

-- The isolated perimeter has one distinct directed edge per vertex.
/-- Its edge list has length n and the source coordinate recovers the perimeter index. -/
private theorem perimeter_size (n : Nat) : (perimeter n).length = n ∧ (perimeter n).Nodup := by
  constructor
  · simp [perimeter, cycleEdges]
  · apply List.nodup_iff_eq_of_getElem_eq.mpr
    intro i j hi hj eq
    simpa [perimeter, cycleEdges] using congrArg (fun e : Edge (Fin n) => e.1.val) eq

-- The isolated perimeter itself witnesses the initial maximum.
/-- The full canonical cycle has length n, and simplicity bounds every other length by n. -/
theorem isolated_perimeter_longest (size : 4 ≤ n) : longestCycle (perimeter n) = n := by
  have simple : IsSimpleCycle (List.finRange n) := by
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
    returnChord i ∉ perimeter n := by
  intro member
  obtain ⟨j, eq⟩ := List.mem_ofFn.mp member
  have source := congrArg (fun e : Edge (Fin n) => e.1.val) eq
  have target := congrArg (fun e : Edge (Fin n) => e.2.val) eq
  simp [returnChord] at source target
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
  have chordsUnique : (selected.map returnChord).Nodup :=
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

end FiniteCycles

section SequentialConstructor

-- Active membership and a height map, read only on active edges.
structure TimestampedGraph (V : Type) where
  edges : Edge V → Prop
  height : Edge V → Nat

-- Insert one fresh chord at its computed height.
def insertChord [DecidableEq V] (G : TimestampedGraph V) (chord : Edge V)
    (h : Nat) : TimestampedGraph V where
  edges := fun e => G.edges e ∨ e = chord
  height := fun e => if e = chord then h else G.height e

-- The proposed height is one plus the greatest old incoming height, including zero.
def IsCreationHeight (G : TimestampedGraph V) (source : V) (height : Nat) : Prop :=
  ∃ maximum : Nat, height = 1 + maximum ∧
    (∀ x, G.edges (x, source) → G.height (x, source) ≤ maximum) ∧
    (maximum = 0 ∨ ∃ x, G.edges (x, source) ∧ G.height (x, source) = maximum)

-- The PUC condition from the geometric decomposition baseline.
def IsCompliant2Path (R : V → V → Prop) (start middle finish : V) : Prop :=
  R start middle ∧ R middle finish ∧ ¬ R start finish ∧
    (∀ z, R start z ∧ R z finish → z = middle)

-- An edge-list path, with endpoints and consecutive adjacency built into the recursion.
def DirectedEdgePath (E : Edge V → Prop) (start finish : V) : List (Edge V) → Prop
  | [] => start = finish
  | e :: rest => E e ∧ e.1 = start ∧ DirectedEdgePath E e.2 finish rest

-- Strictly increasing timestamps along successive edges, as in the asymmetry baseline.
def IsEdgePathMonotone (height : Edge V → Nat) : List (Edge V) → Prop
  | [] => True
  | [_] => True
  | e :: next :: rest => height e < height next ∧ IsEdgePathMonotone height (next :: rest)

-- The bounded constructor guard uses simple reverse paths ending below the proposed height.
def HasReverseWitness (G : TimestampedGraph V) (cutoff : Nat) (start finish : V)
    (height : Nat) : Prop :=
  ∃ (path : List (Edge V)) (last : Edge V),
    2 ≤ path.length ∧ path.length ≤ cutoff ∧
    DirectedEdgePath G.edges start finish path ∧ IsEdgePathMonotone G.height path ∧
    (start :: path.map Prod.snd).Nodup ∧ path.getLast? = some last ∧ G.height last < height

-- Admission includes an absent return chord, PUC, the snapshot height, and the reverse guard.
structure AdmissibleChord (G : TimestampedGraph V) (cutoff : Nat)
    (start middle finish : V) (height : Nat) : Prop where
  fresh : ¬ G.edges (finish, start)
  puc : IsCompliant2Path (fun a b => G.edges (a, b)) start middle finish
  creation : IsCreationHeight G finish height
  guard : ¬ HasReverseWitness G cutoff start finish height

-- The six inequalities for the four vertices of the overlapping support paths.
structure FourDistinct (v w u x : V) : Prop where
  vw : v ≠ w
  vu : v ≠ u
  vx : v ≠ x
  wu : w ≠ u
  wx : w ≠ x
  ux : u ≠ x

-- Membership and height of an ordered pair unaffected by an insertion.
/-- Every pair distinct from the inserted chord keeps its old membership and height. -/
private theorem insertChord_other [DecidableEq V] (G : TimestampedGraph V)
    {chord pair : Edge V} (h : Nat) (different : pair ≠ chord) :
    ((insertChord G chord h).edges pair ↔ G.edges pair) ∧
    (insertChord G chord h).height pair = G.height pair := by
  simp [insertChord, different]

-- Uniqueness of an incoming-maximum height.
/-- Any two heights certified against the same snapshot and source agree. -/
private theorem creationHeight_unique {G : TimestampedGraph V} {source : V} {h₁ h₂ : Nat}
    (first : IsCreationHeight G source h₁) (second : IsCreationHeight G source h₂) : h₁ = h₂ := by
  obtain ⟨m₁, rfl, upper₁, attained₁⟩ := first
  obtain ⟨m₂, rfl, upper₂, attained₂⟩ := second
  have le₁₂ : m₁ ≤ m₂ := attained₁.elim (fun eq => eq.symm ▸ Nat.zero_le m₂)
    (fun ⟨x, hx, eq⟩ => eq ▸ upper₂ x hx)
  have le₂₁ : m₂ ≤ m₁ := attained₂.elim (fun eq => eq.symm ▸ Nat.zero_le m₁)
    (fun ⟨x, hx, eq⟩ => eq ▸ upper₁ x hx)
  rw [Nat.le_antisymm le₁₂ le₂₁]

-- Dominance prevents a new increasing path to a different endpoint.
/-- Every strictly increasing path ending away from the new chord's target avoids that chord
and remains the same strictly increasing path in the old snapshot, at any path length. -/
theorem increasing_path_after_insert [DecidableEq V] (G : TimestampedGraph V)
    (chord : Edge V) (h : Nat) (finish : V) (different : chord.2 ≠ finish)
    (dominates : ∀ z, G.edges (chord.2, z) → G.height (chord.2, z) ≤ h)
    (path : List (Edge V)) (start : V)
    (directed : DirectedEdgePath (insertChord G chord h).edges start finish path)
    (monotone : IsEdgePathMonotone (insertChord G chord h).height path) :
    (∀ e ∈ path, e ≠ chord) ∧
    DirectedEdgePath G.edges start finish path ∧ IsEdgePathMonotone G.height path := by
  induction path generalizing start with
  | nil => exact ⟨by simp, directed, trivial⟩
  | cons e rest ih =>
    obtain ⟨active, linked, tailPath⟩ := directed
    have tailMonotone : IsEdgePathMonotone (insertChord G chord h).height rest := by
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
        have chordHeight : (insertChord G chord h).height chord = h := by simp [insertChord]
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
private theorem admission_after_insert [DecidableEq V] (G : TimestampedGraph V)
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
theorem sequential_constructor_diamond [DecidableEq V] (G : TimestampedGraph V)
    (v w u x : V) (distinct : FourDistinct v w u x) (_noCross : ¬ G.edges (v, x))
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
      simp [insertChord, different]
    · by_cases eq₂ : e = (x, w)
      · simp only [insertChord, ite_eq_right eq₁, ite_eq_left eq₂]
      · simp only [insertChord, ite_eq_right eq₁, ite_eq_right eq₂]

end SequentialConstructor

#print axioms maximal_cycle_deletion_descends
#print axioms parallel_benchmark_bounds
#print axioms parallel_benchmark_terminates
#print axioms sequential_constructor_diamond

end DeletionDescentDiamond
```

**Verification Summary:**

The machine-checked proofs establish that deleting an edge from a maximal cycle strictly lowers the lexicographic cycle potential, that parallel pruning under the $3k$ mutation bound terminates with maximum cycle length at most three, and that sequential constructor steps commute under four-endpoint height dominance. Stochastic deletion probabilities and continuum scaling behavior remain outside this finite combinatorial module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the reduction and diamond claims of **General Cycle Decomposition** <Ref id="2.4.7" label="§2.4.7" />.

**In Plain English:**  
Section 2.4.7.3 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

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
The tabulated data establishes a linear correlation between the initial cycle length $k$ and the addition count ($Ops_{add} = k$). The deletion count stabilizes at a constant value ($Ops_{del} = 3$) for all topologies with $k \ge 7$. This finite scaling confirms that the algorithmic reduction complexity is proportional to the defect size $O(k)$, validating the termination logic of the proof.

**In Plain English:**  
Section 2.4.11 formalizes the properties of the QBD calculation regarding simulation verification.

---

### 2.5.1 Theorem: Independence of Axioms 1 and 2 {#2.5.1}

:::info[**Independence of Axioms 1 and 2 via Mutual Non-Entailment on Raw Directed Graphs**]
:::

Let the raw universe consist of finite timestamped directed graphs permitting loops and reciprocal pairs. The static geometric diagnostic requires all simple cycles of length at least two to be triangles and each simple two-path to be unique among paths of length at most two, while the constructive predicate starts from a base with no such cycles and the same two-path uniqueness and accretes PUC return chords at constructor heights without creating simple cycles of length at least four. For each geometric predicate, it and Axiom 1 are logically independent even with Axiom 3 imposed.

**In Plain English:**  
Section 2.5.1 formalizes the properties of the QBD theorem regarding independence of axioms 1 and 2.

---

### 2.5.2 Lemma: Independence Case A {#2.5.2}

:::info[**Independence Case A via Independence Witness for Failure of Geometric Constructibility**]
:::

Let $G_A$ be a directed four-cycle with all heights zero. It satisfies Axioms 1 and 3 and fails the static diagnostic and constructive accretion predicates.

**In Plain English:**  
Section 2.5.2 formalizes the properties of the QBD lemma regarding independence case a.

---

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

**In Plain English:**  
Section 2.5.2.1 formalizes the properties of the QBD proof regarding independence case a.

---

### 2.5.3 Lemma: Independence Case B {#2.5.3}

:::info[**Independence Case B via Independence Witness for Failure of Directed Causality**]
:::

Let $G_B$ consist of a directed triangle with successive heights $0,0,1$ and a disjoint self-loop. It satisfies both geometric predicates and Axiom 3 and fails Axiom 1.

**In Plain English:**  
Section 2.5.3 formalizes the properties of the QBD lemma regarding independence case b.

---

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

**In Plain English:**  
Section 2.5.3.1 formalizes the properties of the QBD proof regarding independence case b.

---

### 2.5.4 Lemma: Raw Proposal Independence {#2.5.4}

:::info[**Raw Proposal Independence via Independence of Predicates on the Raw Proposal Space**]
:::

Let a raw proposal specify a graph, a triple $(v,w,u)$ and an absent chord $(u,v)$ at its source-maximum height, with a reverse-witness horizon of at least two. The output Axiom 1 test, geometric admission of the specified support and either causal test (bounded reverse witness or full output closure) are mutually independent in the sense that each can fail while the other two pass.

**In Plain English:**  
Section 2.5.4 formalizes the properties of the QBD lemma regarding raw proposal independence.

---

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

**In Plain English:**  
Section 2.5.4.1 formalizes the properties of the QBD proof regarding raw proposal independence.

---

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

**In Plain English:**  
Section 2.5.4.2 formalizes the properties of the QBD calculation regarding raw proposal predicate table.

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

**In Plain English:**  
Section 2.5.5 formalizes the properties of the QBD proof regarding independence of axioms 1 and 2.

---

### 2.5.5.1 Type-Theoretic Validation via Lean 4 Core {#2.5.5.1}

:::note[**Lean 4 Encoding of Axiom Independence via Explicit Countermodels and Truth-Table Witnesses**]
:::

Type-theoretic certification of the logical independence established in **Independence of Axioms 1 and 2** <Ref id="2.5.1" label="§2.5.1" /> proceeds via the following verification strategy:

1.  **Model:** Explicit finite witness graphs, zero-height initial trees, finite-horizon raw proposal predicates for every horizon $L \ge 2$, and finite cycle certificates model all truth-table combinations of Axioms 1 and 2.
2.  **Certified Claims:** The module certifies the separating countermodels of **Independence Case A** <Ref id="2.5.2" label="§2.5.2" /> and **Independence Case B** <Ref id="2.5.3" label="§2.5.3" />. It also certifies joint consistency on the zero-height initial tree and all three truth-table rows of **Raw Proposal Independence** <Ref id="2.5.4" label="§2.5.4" /> across arbitrary horizons $L \ge 2$.
3.  **Scope Boundary:** The witnesses certify logical independence and joint satisfiability of the discrete axiom predicates and raw proposal conditions. Physical selection of the axiomatic regime and dynamical stability of the witness configurations remain outside this model-theoretic check.

```lean
namespace AxiomIndependence

variable {n : Nat} {V : Type}

-- Ordered pairs are permitted regardless of reciprocity or repeated endpoints.
abbrev Edge (V : Type) := V × V

-- Each pair of finite vertices is either absent or has a natural-number height.
structure TimestampedGraph (n : Nat) where
  heightAt : Edge (Fin n) → Option Nat

-- A present height marks an active directed edge.
def TimestampedGraph.edges (G : TimestampedGraph n) (e : Edge (Fin n)) : Prop :=
  (G.heightAt e).isSome = true

-- The total height map is read only on active edges.
def TimestampedGraph.height (G : TimestampedGraph n) (e : Edge (Fin n)) : Nat :=
  (G.heightAt e).getD 0

-- Edge membership in a raw snapshot is decidable.
instance (G : TimestampedGraph n) (e : Edge (Fin n)) : Decidable (G.edges e) :=
  inferInstanceAs (Decidable ((G.heightAt e).isSome = true))

-- The finite vertex listing decides universal vertex predicates.
local instance finForallDecidable (P : Fin n → Prop) [DecidablePred P] :
    Decidable (∀ v, P v) :=
  decidable_of_iff (∀ v ∈ List.finRange n, P v)
    ⟨fun all v => all v (List.mem_finRange v), fun all v _ => all v⟩

-- Evaluate explicit finite tables of directed edges with heights.
def graphFrom (edges : List (Edge (Fin n) × Nat)) : TimestampedGraph n where
  heightAt := fun e => (edges.find? (fun row => decide (row.1 = e))).map Prod.snd

-- Insert a proposed edge, keeping all other height entries unchanged.
def insertChord (G : TimestampedGraph n) (chord : Edge (Fin n)) (h : Nat) : TimestampedGraph n where
  heightAt := fun e => if e = chord then some h else G.heightAt e

-- Compute one plus the old incoming maximum at the chord source, including zero.
def creationHeight (G : TimestampedGraph n) (source : Fin n) : Nat :=
  1 + ((List.finRange n).filterMap (fun x => G.heightAt (x, source))).max?.getD 0

-- A directed edge list connects the specified start and finish.
def DirectedEdgePath (E : Edge V → Prop) (start finish : V) : List (Edge V) → Prop
  | [] => start = finish
  | e :: rest => E e ∧ e.1 = start ∧ DirectedEdgePath E e.2 finish rest

-- Directedness is decided by successive edge and endpoint tests.
private def directedPathDecidable [DecidableEq V] (E : Edge V → Prop) [DecidablePred E]
    (start finish : V) (path : List (Edge V)) : Decidable (DirectedEdgePath E start finish path) :=
  match path with
  | [] => inferInstanceAs (Decidable (start = finish))
  | e :: rest =>
    letI := directedPathDecidable E e.2 finish rest
    inferInstanceAs (Decidable (E e ∧ e.1 = start ∧ DirectedEdgePath E e.2 finish rest))

-- Use the recursive directedness decision when deciding finite path predicates.
local instance [DecidableEq V] (E : Edge V → Prop) [DecidablePred E]
    (a b : V) (path : List (Edge V)) : Decidable (DirectedEdgePath E a b path) :=
  directedPathDecidable E a b path

-- Strictly increasing heights are expressed pairwise on the edge list.
def IsEdgePathMonotone (H : Edge V → Nat) (path : List (Edge V)) : Prop :=
  path.Pairwise (fun e next => H e < H next)

-- The visited vertices of a simple edge path are distinct.
def IsSimple (start : V) (path : List (Edge V)) : Prop :=
  (start :: path.map Prod.snd).Nodup

-- Build an edge path from a start vertex and its successive destinations.
def edgesFrom (start : V) : List V → List (Edge V)
  | [] => []
  | next :: rest => (start, next) :: edgesFrom next rest

-- Close the vertex list back to its initial vertex.
def cycleEdges : List V → List (Edge V)
  | [] => []
  | start :: rest => edgesFrom start (rest ++ [start])

-- A cycle lists distinct vertices before the closing edge returns to its start.
def IsSimpleCycle (G : TimestampedGraph n) (vertices : List (Fin n)) : Prop :=
  vertices ≠ [] ∧ vertices.Nodup ∧ ∀ e ∈ cycleEdges vertices, G.edges e

-- Simplicity and edge presence are finite tests on an explicit cycle.
local instance (G : TimestampedGraph n) (vertices : List (Fin n)) :
    Decidable (IsSimpleCycle G vertices) := by
  unfold IsSimpleCycle
  infer_instance

-- The three vertices of a simple two-path are pairwise distinct.
def ThreeDistinct (v w u : V) : Prop := v ≠ w ∧ v ≠ u ∧ w ≠ u

-- Distinctness on a finite support is decidable.
local instance [DecidableEq V] (v w u : V) : Decidable (ThreeDistinct v w u) := by
  unfold ThreeDistinct
  infer_instance

-- PUC tests the specified path, rules out a direct bypass, and enforces a unique middle vertex.
def IsCompliant2Path (G : TimestampedGraph n) (v w u : Fin n) : Prop :=
  G.edges (v, w) ∧ G.edges (w, u) ∧ ¬ G.edges (v, u) ∧
    (∀ z, G.edges (v, z) ∧ G.edges (z, u) → z = w)

-- PUC on a finite snapshot checks all possible middle vertices.
local instance (G : TimestampedGraph n) (v w u : Fin n) :
    Decidable (IsCompliant2Path G v w u) := by
  unfold IsCompliant2Path
  infer_instance

-- Every simple two-path passes the same PUC test.
def AllSimple2PathsCompliant (G : TimestampedGraph n) : Prop :=
  ∀ v w u, ThreeDistinct v w u → G.edges (v, w) → G.edges (w, u) → IsCompliant2Path G v w u

-- Axiom 1 combines irreflexivity and asymmetry on active edges.
def SatisfiesAxiom1 (G : TimestampedGraph n) : Prop :=
  ∀ u v, G.edges (u, v) → u ≠ v ∧ ¬ G.edges (v, u)

-- The static diagnostic allows only triangles among cycles of length at least two.
def SatisfiesStaticAxiom2 (G : TimestampedGraph n) : Prop :=
  (∀ cycle, IsSimpleCycle G cycle → 2 ≤ cycle.length → cycle.length = 3) ∧
    AllSimple2PathsCompliant G

-- Constructive accretion starts without multivertex cycles and forbids newly created long cycles.
inductive SatisfiesConstructiveAxiom2 : TimestampedGraph n → Prop where
  | base {G} (noCycle : ∀ c, IsSimpleCycle G c → 2 ≤ c.length → False)
      (puc : AllSimple2PathsCompliant G) : SatisfiesConstructiveAxiom2 G
  | accrete {G} (old : SatisfiesConstructiveAxiom2 G) (v w u : Fin n)
      (distinct : ThreeDistinct v w u) (puc : IsCompliant2Path G v w u)
      (fresh : ¬ G.edges (u, v))
      (noNewLong : ∀ c, IsSimpleCycle (insertChord G (u, v) (creationHeight G u)) c →
        (u, v) ∈ cycleEdges c → 4 ≤ c.length → False) :
      SatisfiesConstructiveAxiom2 (insertChord G (u, v) (creationHeight G u))

-- A mediated witness is an increasing simple path of at least two edges.
def IsMediatedPath (G : TimestampedGraph n) (a b : Fin n) (path : List (Edge (Fin n))) : Prop :=
  2 ≤ path.length ∧ DirectedEdgePath G.edges a b path ∧
    IsEdgePathMonotone G.height path ∧ IsSimple a path

-- Mediation is existence of a qualifying path, independently of the finite enumeration.
def Mediated (G : TimestampedGraph n) (a b : Fin n) : Prop :=
  ∃ path, IsMediatedPath G a b path

-- Nonempty reachability closes a relation under composition.
inductive Closure (R : V → V → Prop) : V → V → Prop where
  | one {a b} : R a b → Closure R a b
  | cons {a b c} : R a b → Closure R b c → Closure R a c

-- Axiom 3 excludes diagonals in the nonempty mediated closure.
def SatisfiesAxiom3 (G : TimestampedGraph n) : Prop := ∀ x, ¬ Closure (Mediated G) x x

-- A raw proposal records a fresh chord at its constructor height and a valid search horizon.
structure RawProposal (n : Nat) where
  old : TimestampedGraph n
  v : Fin n
  w : Fin n
  u : Fin n
  h : Nat
  L : Nat
  fresh : ¬ old.edges (u, v)
  heightCorrect : h = creationHeight old u
  horizon : 2 ≤ L

-- The raw output inserts the chord without evaluating any admission predicate.
def RawProposal.output (p : RawProposal n) : TimestampedGraph n :=
  insertChord p.old (p.u, p.v) p.h

-- The output directed-link test.
def outputAxiom1 (p : RawProposal n) : Prop := SatisfiesAxiom1 p.output

-- The geometric test uses the specified middle vertex and an absent return edge.
def geometricAdmission (p : RawProposal n) : Prop :=
  ThreeDistinct p.v p.w p.u ∧ IsCompliant2Path p.old p.v p.w p.u ∧ ¬ p.old.edges (p.u, p.v)

-- The bounded guard excludes a simple increasing reverse witness below the chord height.
def boundedReverseOk (p : RawProposal n) : Prop :=
  ¬ ∃ path, IsMediatedPath p.old p.v p.u path ∧ path.length ≤ p.L ∧
    ∃ last, path.getLast? = some last ∧ p.old.height last < p.h

-- The output closure test examines the entire merged graph.
def outputClosureOk (p : RawProposal n) : Prop := SatisfiesAxiom3 p.output

-- Enumerate vertex lists up to a finite length bound.
private def vertexLists (n : Nat) : Nat → List (List (Fin n))
  | 0 => [[]]
  | bound + 1 => [] :: (List.finRange n).flatMap (fun v => (vertexLists n bound).map (v :: ·))

-- Closed data for the uniform-height directed square.
def G_A : TimestampedGraph 4 := graphFrom [((0, 1), 0), ((1, 2), 0), ((2, 3), 0), ((3, 0), 0)]

-- The two-edge base and the disjoint loop in Case B.
def G_B_base : TimestampedGraph 4 := graphFrom [((0, 1), 0), ((1, 2), 0), ((3, 3), 0)]

-- The Case B triangle is closed at height one.
def G_B : TimestampedGraph 4 := insertChord G_B_base (2, 0) 1

-- The initial tree also supplies the pre-state of the first raw proposal.
def initialTree : TimestampedGraph 4 := graphFrom [((0, 1), 0), ((1, 2), 0), ((2, 3), 0)]

-- Butterfly vertex labels in order A, Z, D, C, B.
def butterflyOld : TimestampedGraph 5 :=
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

-- Completeness of bounded vertex lists.
/-- Each finite vertex list occurs in the enumeration at every bound at least its length. -/
private theorem mem_vertexLists {bound : Nat} {path : List (Fin n)} (len : path.length ≤ bound) :
    path ∈ vertexLists n bound := by
  induction bound generalizing path with
  | zero =>
    have empty := List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero len)
    simp [empty, vertexLists]
  | succ bound ih =>
    cases path with
    | nil => simp [vertexLists]
    | cons v rest =>
      exact List.mem_cons_of_mem _ (List.mem_flatMap.mpr ⟨v, List.mem_finRange v,
        List.mem_map.mpr ⟨rest, ih (by simpa using len), rfl⟩⟩)

-- A distinct vertex list cannot exceed the vertex count.
/-- Every listed vertex belongs to the full enumeration of the finite support. -/
private theorem nodup_length_le {vertices : List (Fin n)} (simple : vertices.Nodup) :
    vertices.length ≤ n := by
  simpa using simple.length_le_of_subset (fun v _ => List.mem_finRange v)

-- Lift a finite check to all simple cycles.
/-- Every simple cycle is among the vertex lists of length at most the support size. -/
private theorem certify_cycles {G : TimestampedGraph n} {P : List (Fin n) → Prop}
    [DecidablePred P]
    (check : (vertexLists n n).all (fun c => decide (IsSimpleCycle G c → P c)) = true) :
    ∀ c, IsSimpleCycle G c → P c :=
  fun c simple => of_decide_eq_true
    (List.all_eq_true.mp check c (mem_vertexLists (nodup_length_le simple.2.1))) simple

-- A directed edge list can be recovered from its visited destinations.
/-- Every directed edge path is enumerated by its start and its list of targets. -/
private theorem edgesFrom_rebuild {E : Edge V → Prop} {a b : V} {path : List (Edge V)}
    (directed : DirectedEdgePath E a b path) : edgesFrom a (path.map Prod.snd) = path := by
  induction path generalizing a with
  | nil => rfl
  | cons e rest ih =>
    obtain ⟨_, source, tail⟩ := directed
    rw [← source]
    change (e.1, e.2) :: edgesFrom e.2 (rest.map Prod.snd) = e :: rest
    rw [ih tail]

-- The finite path witness test.
local instance (G : TimestampedGraph n) (a b : Fin n) (p : List (Edge (Fin n))) :
    Decidable (IsMediatedPath G a b p) := by
  unfold IsMediatedPath IsSimple IsEdgePathMonotone
  infer_instance

-- Exhaustive finite decision for the mediated relation.
local instance (G : TimestampedGraph n) (a b : Fin n) : Decidable (Mediated G a b) :=
  decidable_of_iff
    (∃ destinations ∈ vertexLists n (n - 1), IsMediatedPath G a b (edgesFrom a destinations))
    ⟨fun ⟨ds, _, witness⟩ => ⟨edgesFrom a ds, witness⟩, fun ⟨path, witness⟩ => by
      have bound := nodup_length_le (vertices := a :: path.map Prod.snd) witness.2.2.2
      have short : (path.map Prod.snd).length ≤ n - 1 := by
        simp only [List.length_cons] at bound
        omega
      exact ⟨path.map Prod.snd, mem_vertexLists short,
        (edgesFrom_rebuild witness.2.1).symm ▸ witness⟩⟩

-- The constructive long-cycle invariant.
/-- The base excludes all multivertex cycles. At a step, a long cycle would
either use the newly inserted chord or already be a long cycle in the previous graph. -/
theorem accretion_no_long_cycle {G : TimestampedGraph n} (built : SatisfiesConstructiveAxiom2 G) :
    ∀ c, IsSimpleCycle G c → 4 ≤ c.length → False := by
  induction built with
  | base noCycle _ =>
    exact fun c active length => noCycle c active (Nat.le_trans (by decide) length)
  | @accrete G old v w u distinct puc fresh noNewLong ih =>
    intro c active length
    by_cases throughChord : (u, v) ∈ cycleEdges c
    · exact noNewLong c active throughChord length
    · apply ih c ⟨active.1, active.2.1, ?_⟩ length
      intro e member
      have different : e ≠ (u, v) := fun eq => throughChord (eq ▸ member)
      have present := active.2.2 e member
      simpa [TimestampedGraph.edges, insertChord, different] using present

-- Uniform-height snapshots have no mediated arrows.
/-- A path with two or more edges cannot start with a strict comparison of equal heights. -/
private theorem uniform_no_mediated {G : TimestampedGraph n} {height : Nat}
    (uniform : ∀ a b, G.edges (a, b) → G.height (a, b) = height) :
    ∀ a b, ¬ Mediated G a b := by
  rintro a b ⟨path, length, directed, monotone, _⟩
  rcases path with _ | ⟨first, _ | ⟨second, rest⟩⟩
  · simp at length
  · simp at length
  · have compare := (List.pairwise_cons.mp monotone).1 second (by simp)
    rw [uniform first.1 first.2 directed.1, uniform second.1 second.2 directed.2.2.1] at compare
    exact Nat.lt_irrefl _ compare

-- A nonempty closure always starts with a relation step.
/-- Extract its first edge regardless of the length of the remaining chain. -/
private theorem closure_first {R : V → V → Prop} {a b : V} (path : Closure R a b) :
    ∃ z, R a z := by
  cases path with
  | one step => exact ⟨_, step⟩
  | cons step _ => exact ⟨_, step⟩

-- An empty mediated relation has no closure diagonals.
/-- A diagonal would in particular supply a first mediated arrow. -/
private theorem axiom3_of_empty {G : TimestampedGraph n} (empty : ∀ a b, ¬ Mediated G a b) :
    SatisfiesAxiom3 G := by
  intro a loop
  obtain ⟨z, arrow⟩ := closure_first loop
  exact empty a z arrow

-- A single nonreflexive arrow is acyclic.
/-- The one-edge case cannot be diagonal and a second edge cannot follow the first. -/
private theorem axiom3_of_single_arrow {G : TimestampedGraph n} {source target : Fin n}
    (distinct : source ≠ target)
    (only : ∀ a b, Mediated G a b → a = source ∧ b = target) : SatisfiesAxiom3 G := by
  intro a loop
  cases loop with
  | one step =>
    obtain ⟨start, finish⟩ := only _ _ step
    exact distinct (start.symm.trans finish)
  | cons first tail =>
    obtain ⟨_, finish⟩ := only _ _ first
    obtain ⟨z, next⟩ := closure_first tail
    exact distinct ((only _ z next).1.symm.trans finish)

-- The Case A cycle witness.
/-- The four distinct perimeter vertices close to the starting vertex. -/
private theorem square_cycle : IsSimpleCycle G_A [0, 1, 2, 3] := by decide

-- Case A has no mediated pairs.
/-- The square's uniform height prevents every increasing two-edge prefix. -/
theorem case_a_mediated_empty : ∀ a b, ¬ Mediated G_A a b :=
  uniform_no_mediated (height := 0) (by decide)

-- Independence Case A.
/-- The uniform-height square satisfies Axioms 1 and 3 but its four-cycle
violates both the static and constructive geometry predicates. -/
theorem independence_case_a :
    SatisfiesAxiom1 G_A ∧ SatisfiesAxiom3 G_A ∧
      ¬ SatisfiesStaticAxiom2 G_A ∧ ¬ SatisfiesConstructiveAxiom2 G_A := by
  refine ⟨?_, axiom3_of_empty case_a_mediated_empty, ?_, ?_⟩
  · unfold SatisfiesAxiom1
    decide
  · intro static
    exact (by decide : ([0, 1, 2, 3] : List (Fin 4)).length ≠ 3)
      (static.1 _ square_cycle (by decide))
  · intro built
    exact accretion_no_long_cycle built _ square_cycle (by decide)

-- Case B has exactly one mediated arrow.
/-- The only simple increasing edge list of length at least two runs from vertex 1 to vertex 0. -/
theorem case_b_mediated_relation : ∀ a b, Mediated G_B a b ↔ a = 1 ∧ b = 0 := by decide

section FiniteCycleCertificates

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
  change SatisfiesConstructiveAxiom2 (insertChord G_B_base (2, 0) (creationHeight G_B_base 2))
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
  have noCycle : ∀ c, IsSimpleCycle initialTree c → 2 ≤ c.length → False :=
    certify_cycles (by decide)
  have puc : AllSimple2PathsCompliant initialTree := by
    unfold AllSimple2PathsCompliant
    decide
  refine ⟨?_, ⟨fun c simple long => (noCycle c simple long).elim, puc⟩,
    .base noCycle puc, axiom3_of_empty (uniform_no_mediated (height := 0) (by decide))⟩
  unfold SatisfiesAxiom1
  decide

end FiniteCycleCertificates

-- Assembly of the graph-level independence witnesses.
/-- Both directions of non-entailment hold on the same four-vertex universe with Axiom 3 imposed. -/
theorem axioms_one_two_independent :
    (∃ G : TimestampedGraph 4, SatisfiesAxiom1 G ∧ SatisfiesAxiom3 G ∧
      ¬ SatisfiesStaticAxiom2 G ∧ ¬ SatisfiesConstructiveAxiom2 G) ∧
    (∃ G : TimestampedGraph 4, ¬ SatisfiesAxiom1 G ∧ SatisfiesStaticAxiom2 G ∧
      SatisfiesConstructiveAxiom2 G ∧ SatisfiesAxiom3 G) :=
  ⟨⟨G_A, independence_case_a⟩, ⟨G_B, independence_case_b⟩⟩

-- The first raw proposal's output relation.
/-- Adding the height-one return edge to the four-vertex path mediates only vertex 2 to vertex 0. -/
private theorem proposal1_mediated_relation :
    ∀ a b, Mediated (insertChord initialTree (3, 0) 1) a b ↔ a = 2 ∧ b = 0 := by decide

-- Raw proposal truth-table row one.
/-- The malformed support fails geometry. The directed-link test and both causal tests pass. -/
theorem raw_proposal_1 (L : Nat) (minimum : 2 ≤ L) :
    outputAxiom1 (proposal1 L minimum) ∧ ¬ geometricAdmission (proposal1 L minimum) ∧
      boundedReverseOk (proposal1 L minimum) ∧ outputClosureOk (proposal1 L minimum) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · change ∀ a b, (insertChord initialTree (3, 0) 1).edges (a, b) →
      a ≠ b ∧ ¬ (insertChord initialTree (3, 0) 1).edges (b, a)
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
  · change ThreeDistinct (0 : Fin 4) 1 2 ∧ IsCompliant2Path G_B_base 0 1 2 ∧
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
  · change ∀ a b, (insertChord butterflyOld (4, 0) 6).edges (a, b) →
      a ≠ b ∧ ¬ (insertChord butterflyOld (4, 0) 6).edges (b, a)
    decide
  · change ThreeDistinct (0 : Fin 5) 1 4 ∧ IsCompliant2Path butterflyOld 0 1 4 ∧
      ¬ butterflyOld.edges (4, 0)
    decide
  · intro guard
    apply guard
    have witness : IsMediatedPath butterflyOld 0 4 [(0, 1), (1, 4)] := by decide
    have below : butterflyOld.height (1, 4) < 6 := by decide
    exact ⟨[(0, 1), (1, 4)], witness, minimum, (1, 4), rfl, below⟩
  · intro acyclic
    let output := insertChord butterflyOld (4, 0) 6
    have forward : IsMediatedPath output 0 2 [(0, 1), (1, 2)] := by decide
    have backward : IsMediatedPath output 2 0 [(2, 3), (3, 1), (1, 4), (4, 0)] := by decide
    exact acyclic 0 (.cons ⟨_, forward⟩ (.one ⟨_, backward⟩))

#print axioms axioms_one_two_independent
#print axioms initial_tree_all_axioms
#print axioms raw_proposal_1
#print axioms raw_proposal_2
#print axioms raw_proposal_3

end AxiomIndependence
```

**Verification Summary:**

The machine-checked proofs exhibit finite separating countermodels establishing mutual independence of Axioms 1 and 2, confirm joint satisfiability on the zero-height initial tree, and certify all three truth-table rows of raw proposal independence for every horizon $L \ge 2$. Dynamical stability and physical realizability of the witness graphs remain outside this model-theoretic formalization. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the independence claims of **Independence of Axioms 1 and 2** <Ref id="2.5.1" label="§2.5.1" />.

**In Plain English:**  
Section 2.5.5.1 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---

### 2.6.1 Theorem: Inadequacy of Local Axioms {#2.6.1}

:::info[**Demonstration of Global Inconsistency under Local Axioms due to Transitive Reflexivity and Symmetry Failures**]
:::

Let a system be constrained exclusively by Axioms 1 and 2. The transitive causal precedence relation $R^+$ closing **Effective Influence** <Ref id="2.6.2" label="§2.6.2" /> is not guaranteed to constitute a strict partial order. Specifically, the transitive closure of locally valid structures permits violations of strict irreflexivity ($u R^+ u$) and asymmetry ($u R^+ v \land v R^+ u$), thereby failing to enforce global causal consistency.

**In Plain English:**  
Section 2.6.1 formalizes the properties of the QBD theorem regarding inadequacy of local axioms.

---

### 2.6.2 Lemma: Effective Influence {#2.6.2}

:::info[**Effective Influence via Strictly Increasing Simple Witnesses of Mediated Influence**]
:::

Let $uRv$ mean that there is a directed path from $u$ to $v$ of at least two edges, with pairwise distinct vertices and strictly increasing active heights. The relation $R$ is irreflexive and every witness admits a split at an interior vertex into two strictly increasing subpaths.

**In Plain English:**  
Section 2.6.2 formalizes the properties of the QBD lemma regarding effective influence.

---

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

**In Plain English:**  
Section 2.6.2.1 formalizes the properties of the QBD proof regarding effective influence.

---

### 2.6.3 Lemma: Strict Timestamps {#2.6.3}

:::info[**Strict Timestamps via Strict and Weak Height Filtering**]
:::

Let $R_{\le}$ use the same simple paths of length at least two as $R$, with nondecreasing heights in place of strictly increasing heights. Then $R\subseteq R_{\le}$, and the inclusion can be strict even when both relations have acyclic closure.

**In Plain English:**  
Section 2.6.3 formalizes the properties of the QBD lemma regarding strict timestamps.

---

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

**In Plain English:**  
Section 2.6.3.1 formalizes the properties of the QBD proof regarding strict timestamps.

---

### 2.6.4 Lemma: Failure of Reflexivity {#2.6.4}

:::info[**Violation of Irreflexivity through Closure of Four-Cycle Witnesses**]
:::

Let $R$ denote mediated simple-path influence on the timestamped directed four-cycle $A\xrightarrow1B\xrightarrow2C\xrightarrow3D\xrightarrow4A$. Then $AR^+A$ in the nonempty transitive closure, although the simple-path relation $R$ is itself irreflexive (**Axiom 3 Acyclic Effective Causality** <Ref id="2.7.1" label="§2.7.1" />).

**In Plain English:**  
Section 2.6.4 formalizes the properties of the QBD lemma regarding failure of reflexivity.

---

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

**In Plain English:**  
Section 2.6.4.1 formalizes the properties of the QBD proof regarding failure of reflexivity.

---

### 2.6.5 Lemma: Failure of Asymmetry {#2.6.5}

:::info[**Mutual Influence from Increasing Spatial Arcs**]
:::

Let $G$ be a directed cycle of length $L\ge4$. There is a height assignment under which two vertices $a,b$ satisfy $aRb$ and $bRa$ along simple spatial arcs with disjoint interiors.

**In Plain English:**  
Section 2.6.5 formalizes the properties of the QBD lemma regarding failure of asymmetry.

---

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

**In Plain English:**  
Section 2.6.5.1 formalizes the properties of the QBD proof regarding failure of asymmetry.

---

### 2.6.6 Lemma: Causal Acyclicity vs. Spatial Triangulation {#2.6.6}

:::info[**Independence of Spatial Area Closures from Causal Timeline Ordering**]
:::

Let $G_{\mathrm{space}} = (V, E)$ denote the instantaneous Spatial State Graph, and let $G_{\mathrm{event}} = (E, \prec)$ denote the Causal History Poset. Then the existence of directed 3-cycles representing discrete spatial area elements in $G_{\mathrm{space}}$ does not induce or construct directed causal cycles in $G_{\mathrm{event}}$, which remains a strict directed acyclic graph.

**In Plain English:**  
Section 2.6.6 formalizes the properties of the QBD lemma regarding causal acyclicity vs. spatial triangulation.

---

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

**In Plain English:**  
Section 2.6.6.1 formalizes the properties of the QBD proof regarding causal acyclicity vs. spatial triangulation.

---

### 2.6.7 Lemma: Least Constructive Countermodel {#2.6.7}

:::info[**Existence of a Minimum Four-Vertex Constructive Countermodel via Two Return Chords**]
:::

Let $\mathcal C$ denote the class of finite timestamped graphs satisfying Axiom 1 and the constructive geometric predicate. The least vertex count in $\mathcal C$ with $(u,u)\in R^+$ for some vertex $u$ is four.

**In Plain English:**  
Section 2.6.7 formalizes the properties of the QBD lemma regarding least constructive countermodel.

---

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

**In Plain English:**  
Section 2.6.7.1 formalizes the properties of the QBD proof regarding least constructive countermodel.

---

### 2.6.8 Lemma: Least Static Countermodel {#2.6.8}

:::info[**Existence of a Minimum Five-Vertex Static Countermodel via the Butterfly**]
:::

Let $\mathcal S$ denote the class of finite timestamped graphs satisfying Axiom 1 and the static geometric diagnostic. The least vertex count in $\mathcal S$ with $(u,u)\in R^+$ for some vertex $u$ is five.

**In Plain English:**  
Section 2.6.8 formalizes the properties of the QBD lemma regarding least static countermodel.

---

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

**In Plain English:**  
Section 2.6.8.1 formalizes the properties of the QBD proof regarding least static countermodel.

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

**In Plain English:**  
Section 2.6.9 formalizes the properties of the QBD proof regarding inadequacy of local axioms.

---

### 2.6.9.1 Corollary: Global Constraint {#2.6.9.1}

:::info[**Necessity of an Explicit Global Constraint via Causal Unidirectionality**]
:::

A physical theory requires a well-defined causal ordering (a "direction of time"). The proven failure of Axioms 1 and 2 to entail such an order necessitates a third axiom. This axiom must explicitly forbid states containing causal paradoxes, acting as a global topological constraint.

Q.E.D.

**In Plain English:**  
Section 2.6.9.1 formalizes the properties of the QBD corollary regarding global constraint.

---

### 2.6.9.3 Type-Theoretic Validation via Lean 4 Core {#2.6.9.3}

:::note[**Lean 4 Encoding of Local Inadequacy via Minimal Constructive and Static Countermodels**]
:::

Type-theoretic certification of the global-consistency gap established in **Inadequacy of Local Axioms** <Ref id="2.6.1" label="§2.6.1" /> proceeds via the following verification strategy:

1.  **Model:** Mediated causal closures, timestamped accretion histories, spatial triangles, and finite graph families on small vertex counts model **Effective Influence** <Ref id="2.6.2" label="§2.6.2" /> and **Strict Timestamps** <Ref id="2.6.3" label="§2.6.3" />.
2.  **Certified Claims:** The module certifies **Failure of Reflexivity** <Ref id="2.6.4" label="§2.6.4" /> and **Failure of Asymmetry** <Ref id="2.6.5" label="§2.6.5" /> for every length $L \ge 4$. It also certifies **Causal Acyclicity vs. Spatial Triangulation** <Ref id="2.6.6" label="§2.6.6" /> together with exact vertex minimality of the four-vertex constructive and five-vertex static butterfly countermodels.
3.  **Scope Boundary:** Exact minimality in **Least Constructive Countermodel** <Ref id="2.6.7" label="§2.6.7" /> and **Least Static Countermodel** <Ref id="2.6.8" label="§2.6.8" /> is proved over finite discrete graphs satisfying the local Axiom 1 and Axiom 2 predicates. Operational enforcement costs and distributed rollback protocols remain outside this countermodel certificate.

```lean
namespace LocalInadequacy

variable {n : Nat} {V : Type}

-- Ordered pairs are permitted regardless of reciprocity or repeated endpoints.
abbrev Edge (V : Type) := V × V

-- Each pair of finite vertices is either absent or has a natural-number height.
structure TimestampedGraph (n : Nat) where
  heightAt : Edge (Fin n) → Option Nat

-- A present height marks an active directed edge.
def TimestampedGraph.edges (G : TimestampedGraph n) (e : Edge (Fin n)) : Prop :=
  (G.heightAt e).isSome = true

-- The total height map is read only on active edges.
def TimestampedGraph.height (G : TimestampedGraph n) (e : Edge (Fin n)) : Nat :=
  (G.heightAt e).getD 0

-- Edge membership in a raw snapshot is decidable.
instance (G : TimestampedGraph n) (e : Edge (Fin n)) : Decidable (G.edges e) :=
  inferInstanceAs (Decidable ((G.heightAt e).isSome = true))

-- The finite vertex listing decides universal vertex predicates.
local instance finForallDecidable (P : Fin n → Prop) [DecidablePred P] :
    Decidable (∀ v, P v) :=
  decidable_of_iff (∀ v ∈ List.finRange n, P v)
    ⟨fun all v => all v (List.mem_finRange v), fun all v _ => all v⟩

-- Evaluate explicit finite tables of directed edges with heights.
def graphFrom (edges : List (Edge (Fin n) × Nat)) : TimestampedGraph n where
  heightAt := fun e => (edges.find? (fun row => decide (row.1 = e))).map Prod.snd

-- Insert a proposed edge, keeping all other height entries unchanged.
def insertChord (G : TimestampedGraph n) (chord : Edge (Fin n)) (h : Nat) : TimestampedGraph n where
  heightAt := fun e => if e = chord then some h else G.heightAt e

-- Compute one plus the old incoming maximum at the chord source, including zero.
def creationHeight (G : TimestampedGraph n) (source : Fin n) : Nat :=
  1 + ((List.finRange n).filterMap (fun x => G.heightAt (x, source))).max?.getD 0

-- A directed edge list connects the specified start and finish.
def DirectedEdgePath (E : Edge V → Prop) (start finish : V) : List (Edge V) → Prop
  | [] => start = finish
  | e :: rest => E e ∧ e.1 = start ∧ DirectedEdgePath E e.2 finish rest

-- Directedness is decided by successive edge and endpoint tests.
private def directedPathDecidable [DecidableEq V] (E : Edge V → Prop) [DecidablePred E]
    (start finish : V) (path : List (Edge V)) : Decidable (DirectedEdgePath E start finish path) :=
  match path with
  | [] => inferInstanceAs (Decidable (start = finish))
  | e :: rest =>
    letI := directedPathDecidable E e.2 finish rest
    inferInstanceAs (Decidable (E e ∧ e.1 = start ∧ DirectedEdgePath E e.2 finish rest))

-- Use the recursive directedness decision when deciding finite path predicates.
local instance [DecidableEq V] (E : Edge V → Prop) [DecidablePred E]
    (a b : V) (path : List (Edge V)) : Decidable (DirectedEdgePath E a b path) :=
  directedPathDecidable E a b path

-- Strictly increasing heights are expressed pairwise on the edge list.
def IsEdgePathMonotone (H : Edge V → Nat) (path : List (Edge V)) : Prop :=
  path.Pairwise (fun e next => H e < H next)

-- The visited vertices of a simple edge path are distinct.
def IsSimple (start : V) (path : List (Edge V)) : Prop :=
  (start :: path.map Prod.snd).Nodup

-- Build an edge path from a start vertex and its successive destinations.
def edgesFrom (start : V) : List V → List (Edge V)
  | [] => []
  | next :: rest => (start, next) :: edgesFrom next rest

-- Close the vertex list back to its initial vertex.
def cycleEdges : List V → List (Edge V)
  | [] => []
  | start :: rest => edgesFrom start (rest ++ [start])

-- A cycle lists distinct vertices before the closing edge returns to its start.
def IsSimpleCycle (G : TimestampedGraph n) (vertices : List (Fin n)) : Prop :=
  vertices ≠ [] ∧ vertices.Nodup ∧ ∀ e ∈ cycleEdges vertices, G.edges e

-- Simplicity and edge presence are finite tests on an explicit cycle.
local instance (G : TimestampedGraph n) (vertices : List (Fin n)) :
    Decidable (IsSimpleCycle G vertices) := by
  unfold IsSimpleCycle
  infer_instance

-- The three vertices of a simple two-path are pairwise distinct.
def ThreeDistinct (v w u : V) : Prop := v ≠ w ∧ v ≠ u ∧ w ≠ u

-- Distinctness on a finite support is decidable.
local instance [DecidableEq V] (v w u : V) : Decidable (ThreeDistinct v w u) := by
  unfold ThreeDistinct
  infer_instance

-- PUC tests the specified path, rules out a direct bypass, and enforces a unique middle vertex.
def IsCompliant2Path (G : TimestampedGraph n) (v w u : Fin n) : Prop :=
  G.edges (v, w) ∧ G.edges (w, u) ∧ ¬ G.edges (v, u) ∧
    (∀ z, G.edges (v, z) ∧ G.edges (z, u) → z = w)

-- PUC on a finite snapshot checks all possible middle vertices.
local instance (G : TimestampedGraph n) (v w u : Fin n) :
    Decidable (IsCompliant2Path G v w u) := by
  unfold IsCompliant2Path
  infer_instance

-- Every simple two-path passes the same PUC test.
def AllSimple2PathsCompliant (G : TimestampedGraph n) : Prop :=
  ∀ v w u, ThreeDistinct v w u → G.edges (v, w) → G.edges (w, u) → IsCompliant2Path G v w u

-- Axiom 1 combines irreflexivity and asymmetry on active edges.
def SatisfiesAxiom1 (G : TimestampedGraph n) : Prop :=
  ∀ u v, G.edges (u, v) → u ≠ v ∧ ¬ G.edges (v, u)

-- The static diagnostic allows only triangles among cycles of length at least two.
def SatisfiesStaticAxiom2 (G : TimestampedGraph n) : Prop :=
  (∀ cycle, IsSimpleCycle G cycle → 2 ≤ cycle.length → cycle.length = 3) ∧
    AllSimple2PathsCompliant G

-- Constructive accretion starts without multivertex cycles and forbids newly created long cycles.
inductive SatisfiesConstructiveAxiom2 : TimestampedGraph n → Prop where
  | base {G} (noCycle : ∀ c, IsSimpleCycle G c → 2 ≤ c.length → False)
      (puc : AllSimple2PathsCompliant G) : SatisfiesConstructiveAxiom2 G
  | accrete {G} (old : SatisfiesConstructiveAxiom2 G) (v w u : Fin n)
      (distinct : ThreeDistinct v w u) (puc : IsCompliant2Path G v w u)
      (fresh : ¬ G.edges (u, v))
      (noNewLong : ∀ c, IsSimpleCycle (insertChord G (u, v) (creationHeight G u)) c →
        (u, v) ∈ cycleEdges c → 4 ≤ c.length → False) :
      SatisfiesConstructiveAxiom2 (insertChord G (u, v) (creationHeight G u))

-- A mediated witness is an increasing simple path of at least two edges.
def IsMediatedPath (G : TimestampedGraph n) (a b : Fin n) (path : List (Edge (Fin n))) : Prop :=
  2 ≤ path.length ∧ DirectedEdgePath G.edges a b path ∧
    IsEdgePathMonotone G.height path ∧ IsSimple a path

-- Mediation is existence of a qualifying path, independently of the finite enumeration.
def Mediated (G : TimestampedGraph n) (a b : Fin n) : Prop :=
  ∃ path, IsMediatedPath G a b path

-- A weak witness keeps the same endpoint, length, and simplicity conditions.
def IsWeakMediatedPath (G : TimestampedGraph n) (a b : Fin n) (path : List (Edge (Fin n))) : Prop :=
  2 ≤ path.length ∧ DirectedEdgePath G.edges a b path ∧
    path.Pairwise (fun e f => G.height e ≤ G.height f) ∧ IsSimple a path

-- Weak mediation uses nondecreasing heights.
def MediatedWeak (G : TimestampedGraph n) (a b : Fin n) : Prop :=
  ∃ path, IsWeakMediatedPath G a b path

-- Nonempty reachability closes a relation under composition.
inductive Closure (R : V → V → Prop) : V → V → Prop where
  | one {a b} : R a b → Closure R a b
  | cons {a b c} : R a b → Closure R b c → Closure R a c

-- Axiom 3 excludes diagonals in the nonempty mediated closure.
def SatisfiesAxiom3 (G : TimestampedGraph n) : Prop := ∀ x, ¬ Closure (Mediated G) x x

-- Enumerate distinct vertex lists up to a finite length bound.
private def vertexLists (n : Nat) : Nat → List (List (Fin n))
  | 0 => [[]]
  | bound + 1 => [] :: (List.finRange n).flatMap (fun v =>
      ((vertexLists n bound).filter (fun rest => decide (v ∉ rest))).map (v :: ·))

-- Completeness of bounded vertex lists.
/-- Each distinct vertex list occurs in the enumeration at every bound at least its length. -/
private theorem mem_vertexLists {bound : Nat} {path : List (Fin n)} (len : path.length ≤ bound)
    (distinct : path.Nodup) :
    path ∈ vertexLists n bound := by
  induction bound generalizing path with
  | zero =>
    have empty := List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero len)
    simp [empty, vertexLists]
  | succ bound ih =>
    cases path with
    | nil => simp [vertexLists]
    | cons v rest =>
      obtain ⟨fresh, tailDistinct⟩ := List.nodup_cons.mp distinct
      exact List.mem_cons_of_mem _ (List.mem_flatMap.mpr ⟨v, List.mem_finRange v,
        List.mem_map.mpr ⟨rest, List.mem_filter.mpr
          ⟨ih (by simpa using len) tailDistinct, decide_eq_true fresh⟩, rfl⟩⟩)

-- A distinct vertex list cannot exceed the vertex count.
/-- Every listed vertex belongs to the full enumeration of the finite support. -/
private theorem nodup_length_le {vertices : List (Fin n)} (simple : vertices.Nodup) :
    vertices.length ≤ n := by
  simpa using simple.length_le_of_subset (fun v _ => List.mem_finRange v)

-- Lift a finite check to all simple cycles.
/-- Every simple cycle is among the vertex lists of length at most the support size. -/
private theorem certify_cycles {G : TimestampedGraph n} {P : List (Fin n) → Prop}
    [DecidablePred P]
    (check : (vertexLists n n).all (fun c => decide (IsSimpleCycle G c → P c)) = true) :
    ∀ c, IsSimpleCycle G c → P c :=
  fun c simple => of_decide_eq_true
    (List.all_eq_true.mp check c (mem_vertexLists (nodup_length_le simple.2.1) simple.2.1)) simple

-- A directed edge list can be recovered from its visited destinations.
/-- Every directed edge path is enumerated by its start and its list of targets. -/
private theorem edgesFrom_rebuild {E : Edge V → Prop} {a b : V} {path : List (Edge V)}
    (directed : DirectedEdgePath E a b path) : edgesFrom a (path.map Prod.snd) = path := by
  induction path generalizing a with
  | nil => rfl
  | cons e rest ih =>
    obtain ⟨_, source, tail⟩ := directed
    rw [← source]
    change (e.1, e.2) :: edgesFrom e.2 (rest.map Prod.snd) = e :: rest
    rw [ih tail]

-- Directed concatenation preserves the shared endpoint.
/-- Concatenating two directed walks with matching endpoints gives a directed walk. -/
private theorem directed_append {E : Edge V → Prop} {a b c : V} {p q : List (Edge V)}
    (left : DirectedEdgePath E a b p) (right : DirectedEdgePath E b c q) :
    DirectedEdgePath E a c (p ++ q) := by
  induction p generalizing a with
  | nil => exact left.symm ▸ right
  | cons e rest ih => exact ⟨left.1, left.2.1, ih left.2.2⟩

-- Directed splitting recovers a shared endpoint.
/-- At each list boundary the prefix's endpoint is the suffix's starting vertex. -/
private theorem directed_split {E : Edge V → Prop} {a b : V} {p q : List (Edge V)}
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
theorem mediated_irreflexive (G : TimestampedGraph n) : ∀ u, ¬ Mediated G u u := by
  rintro u ⟨path, length, directed, _, simple⟩
  exact (List.nodup_cons.mp simple).1
    (finish_mem_targets directed (List.length_pos_iff.mp (by omega)))

-- Interior splits of mediated witnesses.
/-- Any decomposition into positive-length pieces yields simple increasing subpaths,
with a strictly increasing comparison between the terminal and initial edges at the join. -/
theorem mediated_interior_split {G : TimestampedGraph n} {a b : Fin n}
    {left right : List (Edge (Fin n))} (leftNonempty : left ≠ []) (rightNonempty : right ≠ [])
    (witness : IsMediatedPath G a b (left ++ right)) :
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
theorem mediated_split_at {G : TimestampedGraph n} {a b : Fin n} {p : List (Edge (Fin n))}
    (witness : IsMediatedPath G a b p) {j : Nat} (positive : 0 < j) (inside : j < p.length) :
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
  have splitWitness : IsMediatedPath G a b (p.take j ++ p.drop j) := by
    rw [List.take_append_drop]
    exact witness
  obtain ⟨mid, last, first, properties⟩ := mediated_interior_split left right splitWitness
  exact ⟨mid, last, first, left, right, properties⟩

-- Monotonicity bounds the height of every edge by its terminal height.
/-- Every earlier edge has smaller height and the final edge has equal height. -/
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
theorem mediated_strict_join {G : TimestampedGraph n} {a mid b : Fin n}
    {left right : List (Edge (Fin n))} {last first : Edge (Fin n)}
    (leftPath : DirectedEdgePath G.edges a mid left) (rightPath : DirectedEdgePath G.edges mid b right)
    (leftSimple : IsSimple a left) (rightSimple : IsSimple mid right)
    (leftMono : IsEdgePathMonotone G.height left) (rightMono : IsEdgePathMonotone G.height right)
    (common : ∀ z, z ∈ a :: left.map Prod.snd → z ∈ mid :: right.map Prod.snd → z = mid)
    (ending : left.getLast? = some last) (starting : right.head? = some first)
    (increases : G.height last < G.height first) :
    IsMediatedPath G a b (left ++ right) := by
  have leftLength := List.length_pos_iff.mpr (List.ne_nil_of_mem (List.mem_of_getLast? ending))
  have rightLength := List.length_pos_iff.mpr (List.ne_nil_of_mem (List.mem_of_head? starting))
  refine ⟨by simp only [List.length_append]; omega, directed_append leftPath rightPath, ?_, ?_⟩
  · exact List.pairwise_append.mpr ⟨leftMono, rightMono, fun e he f hf =>
      Nat.lt_of_le_of_lt (height_le_last leftMono ending e he)
        (Nat.lt_of_lt_of_le increases (first_height_le rightMono starting f hf))⟩
  · have combined : ((a :: left.map Prod.snd) ++ right.map Prod.snd).Nodup :=
      List.nodup_append.mpr ⟨leftSimple, (List.nodup_cons.mp rightSimple).2, fun z hz y hy eq => by
        subst y
        have join := common z hz (List.mem_cons_of_mem _ hy)
        exact (List.nodup_cons.mp rightSimple).1 (join ▸ hy)⟩
    simpa [IsSimple] using combined

-- Strict comparisons imply weak comparisons on the same witnesses.
/-- Every strictly increasing simple witness also witnesses nondecreasing mediation. -/
theorem mediated_implies_weak {G : TimestampedGraph n} {a b : Fin n}
    (arrow : Mediated G a b) : MediatedWeak G a b := by
  obtain ⟨p, length, directed, mono, simple⟩ := arrow
  exact ⟨p, length, directed, List.Pairwise.imp (fun lt => Nat.le_of_lt lt) mono, simple⟩

-- Closure preserves strictly increasing rankings.
/-- A nonempty chain strictly increases any ranking that increases at each step. -/
private theorem closure_rank {R : V → V → Prop} (rank : V → Nat)
    (ordered : ∀ {a b}, R a b → rank a < rank b) {a b : V}
    (chain : Closure R a b) : rank a < rank b := by
  induction chain with
  | one step => exact ordered step
  | cons step _ ih => exact Nat.lt_trans (ordered step) ih

-- The event graph of a strict history order is acyclic.
/-- Every nonempty dependency chain remains inside the transitive strict order. -/
theorem event_dependency_acyclic (prec D : V → V → Prop)
    (transitive : ∀ {a b c}, prec a b → prec b c → prec a c)
    (irreflexive : ∀ a, ¬ prec a a) (included : ∀ {a b}, D a b → prec a b) :
    ∀ a, ¬ Closure D a a := by
  have order {a b} (chain : Closure D a b) : prec a b := by
    induction chain with
    | one step => exact included step
    | cons step _ ih => exact transitive (included step) ih
  exact fun a chain => irreflexive a (order chain)

-- The three directed edges of one triangle.
def TriangleEdge (a b c : V) (e : Edge V) : Prop :=
  e = (a, b) ∨ e = (b, c) ∨ e = (c, a)

-- A directed triangle has all three cyclic edges active.
def Triangle (G : TimestampedGraph n) (a b c : Fin n) : Prop :=
  G.edges (a, b) ∧ G.edges (b, c) ∧ G.edges (c, a)

-- Mediation restricted to a specified set of edges keeps the original heights.
def MediatedOn (G : TimestampedGraph n) (allowed : Edge (Fin n) → Prop) (a b : Fin n) : Prop :=
  ∃ p, IsMediatedPath G a b p ∧ ∀ e ∈ p, allowed e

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
private theorem cycle_through_edge {G : TimestampedGraph n} (ax : SatisfiesAxiom1 G)
    {a : Fin n} {p : List (Edge (Fin n))} (walk : DirectedEdgePath G.edges a a p)
    {e : Edge (Fin n)} (member : e ∈ p) :
    ∃ c, IsSimpleCycle G c ∧ 2 ≤ c.length ∧ e ∈ cycleEdges c := by
  obtain ⟨pre, tail, rfl⟩ := List.append_of_mem member
  obtain ⟨mid, before, present, source, after⟩ := directed_split walk
  have returnWalk : DirectedEdgePath G.edges e.2 e.1 (tail ++ pre) :=
    directed_append after (source.symm ▸ before)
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
  have rebuild := edgesFrom_rebuild returns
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
private theorem cycle_length_ge_three {G : TimestampedGraph n} (ax : SatisfiesAxiom1 G)
    {c : List (Fin n)} (simple : IsSimpleCycle G c) (length : 2 ≤ c.length) :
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
private theorem triangle_of_cycle {G : TimestampedGraph n} {c : List (Fin n)}
    (simple : IsSimpleCycle G c) (length : c.length = 3) :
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
private theorem expand_chain {G : TimestampedGraph n} {a b : Fin n}
    (chain : Closure (Mediated G) a b) :
    ∃ p, p ≠ [] ∧ DirectedEdgePath G.edges a b p ∧
      ∀ allowed, (∀ e ∈ p, allowed e) → Closure (MediatedOn G allowed) a b := by
  induction chain with
  | one step =>
    obtain ⟨p, witness⟩ := step
    have length := witness.1
    exact ⟨p, List.length_pos_iff.mp (by omega), witness.2.1,
      fun allowed includeAll => .one ⟨p, witness, includeAll⟩⟩
  | cons first _ ih =>
    obtain ⟨p, witness⟩ := first
    obtain ⟨q, ne, directed, remaining⟩ := ih
    exact ⟨p ++ q, by simp [ne], directed_append witness.2.1 directed,
      fun allowed includeAll => .cons ⟨p, witness, fun e he => includeAll e (List.mem_append_left q he)⟩
        (remaining allowed (fun e he => includeAll e (List.mem_append_right p he)))⟩

-- Triangle vertices are distinct under Axiom 1.
/-- Distinctness follows from the presence of all three cyclic directed edges. -/
private theorem triangle_distinct {G : TimestampedGraph n} {a b c : Fin n}
    (ax : SatisfiesAxiom1 G) (triangle : Triangle G a b c) : ThreeDistinct a b c :=
  ⟨(ax _ _ triangle.1).1, (ax _ _ triangle.2.2).1.symm, (ax _ _ triangle.2.1).1⟩

-- The orientation on any pair of triangle vertices is forced.
/-- Axiom 1 rules out the reverse of every triangle edge as well as each loop. -/
private theorem edge_inside_triangle {G : TimestampedGraph n} {a b c x y : Fin n}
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
private theorem rotate_triangle {G : TimestampedGraph n} {a b c x y : Fin n}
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
private theorem shared_triangle_identical {G : TimestampedGraph n}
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
private theorem triangles_share_edge {G : TimestampedGraph n} (size : n ≤ 4)
    (ax : SatisfiesAxiom1 G) {a b c x y z : Fin n} (first : Triangle G a b c)
    (second : Triangle G x y z) :
    ∃ e, TriangleEdge a b c e ∧ TriangleEdge x y z e := by
  obtain ⟨ab, ac, bc⟩ := triangle_distinct ax first
  obtain ⟨xy, xz, yz⟩ := triangle_distinct ax second
  have oneOutside (s t : Fin n) (hs : s ∉ [a, b, c]) (ht : t ∉ [a, b, c])
      (ne : s ≠ t) : False := by
    have distinct : ([s, t, a, b, c] : List (Fin n)).Nodup := by
      simp [hs, ht, ne, ab, ac, bc]
    have bound := nodup_length_le distinct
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
private theorem triangle_mediated_cases {G : TimestampedGraph n} {a b c x y : Fin n}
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
    ∀ x, ¬ Closure R x x := by
  let rank (v : Fin n) : Nat := if v = s then 0 else if v = m then 1 else 2
  have up {a b} (edge : R a b) : rank a < rank b := by
    obtain ⟨sm, st, mt⟩ := distinct
    rcases included edge with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · simp [rank, sm.symm]
    · simp [rank, sm.symm, st.symm, mt.symm]
  exact fun x loop => Nat.lt_irrefl _ (closure_rank rank up loop)

-- A triangle's mediated closure is acyclic for all heights.
/-- The three possible comparisons cannot all hold around a triangle. The two
remaining arrows form at most a directed chain, which has acyclic closure. -/
theorem triangle_mediated_acyclic (G : TimestampedGraph n) (a b c : Fin n)
    (distinct : ThreeDistinct a b c) : ∀ x, ¬ Closure (MediatedOn G (TriangleEdge a b c)) x x := by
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
private theorem acyclic_of_unique_triangle {G : TimestampedGraph n} (ax : SatisfiesAxiom1 G)
    (onlyTriangles : ∀ c, IsSimpleCycle G c → 2 ≤ c.length → c.length = 3)
    (unique : ∀ {a b c x y z}, Triangle G a b c → Triangle G x y z →
      ∀ e, TriangleEdge x y z e → TriangleEdge a b c e) :
    ∀ u, ¬ Closure (Mediated G) u u := by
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
theorem three_vertex_axiom1_acyclic {G : TimestampedGraph n} (size : n ≤ 3)
    (ax : SatisfiesAxiom1 G) : SatisfiesAxiom3 G := by
  apply acyclic_of_unique_triangle ax
  · intro c active length
    have lower := cycle_length_ge_three ax active length
    have upper := nodup_length_le active.2.1
    omega
  · intro a b c x y z triangle other edge inside
    obtain ⟨ab, ac, bc⟩ := triangle_distinct ax triangle
    have covers (v : Fin n) : v ∈ [a, b, c] := by
      by_cases present : v ∈ [a, b, c]
      · exact present
      · have tooMany : ([v, a, b, c] : List (Fin n)).Nodup := by simp [present, ab, ac, bc]
        have bound := nodup_length_le tooMany
        simp at bound
        omega
    rcases inside with rfl | rfl | rfl
    · exact edge_inside_triangle ax triangle (covers x) (covers y) other.1
    · exact edge_inside_triangle ax triangle (covers y) (covers z) other.2.1
    · exact edge_inside_triangle ax triangle (covers z) (covers x) other.2.2

-- Lower bound for the static countermodel.
/-- On at most four vertices static PUC forces any two directed triangles
sharing an edge to coincide, leaving every closed mediated walk inside one triangle. -/
theorem four_vertex_static_acyclic {G : TimestampedGraph n} (size : n ≤ 4)
    (ax : SatisfiesAxiom1 G) (static : SatisfiesStaticAxiom2 G) : SatisfiesAxiom3 G := by
  apply acyclic_of_unique_triangle ax static.1
  intro a b c x y z first second
  obtain ⟨e, inFirst, inSecond⟩ := triangles_share_edge size ax first second
  exact shared_triangle_identical ax static.2 first second inFirst inSecond

-- The finite tests for explicit strict and weak path witnesses.
local instance (G : TimestampedGraph n) (a b : Fin n) (p : List (Edge (Fin n))) :
    Decidable (IsMediatedPath G a b p) := by
  unfold IsMediatedPath IsSimple IsEdgePathMonotone
  infer_instance

-- Nondecreasing heights are decided on an explicit path.
local instance (G : TimestampedGraph n) (a b : Fin n) (p : List (Edge (Fin n))) :
    Decidable (IsWeakMediatedPath G a b p) := by
  unfold IsWeakMediatedPath IsSimple
  infer_instance

-- Decide weak mediation using the complete enumeration of distinct destination lists.
local instance (G : TimestampedGraph n) (a b : Fin n) : Decidable (MediatedWeak G a b) :=
  decidable_of_iff
    (∃ ds ∈ vertexLists n (n - 1), IsWeakMediatedPath G a b (edgesFrom a ds))
    ⟨fun ⟨ds, _, witness⟩ => ⟨edgesFrom a ds, witness⟩, fun ⟨p, witness⟩ => by
      have bound := nodup_length_le (vertices := a :: p.map Prod.snd) witness.2.2.2
      have short : (p.map Prod.snd).length ≤ n - 1 := by simp only [List.length_cons] at bound; omega
      exact ⟨p.map Prod.snd, mem_vertexLists short (List.nodup_cons.mp witness.2.2.2).2,
        (edgesFrom_rebuild witness.2.1).symm ▸ witness⟩⟩

-- The outward equal-height two-path.
def equalHeightPath : TimestampedGraph 3 := graphFrom [((0, 1), 0), ((1, 2), 0)]

-- The increasing-height square from §2.6.4.
def reflexivitySquare : TimestampedGraph 4 :=
  graphFrom [((0, 1), 1), ((1, 2), 2), ((2, 3), 3), ((3, 0), 4)]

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
def spatialTriangle : TimestampedGraph 3 := graphFrom [((0, 1), 1), ((1, 2), 2), ((2, 0), 3)]

-- The four-vertex base uses labels A, B, C, D in that order.
def constructiveBase : TimestampedGraph 4 := graphFrom [((2, 0), 1), ((0, 1), 2), ((1, 3), 4)]

-- Add B to C at the constructor height three.
def constructiveFirst : TimestampedGraph 4 := insertChord constructiveBase (1, 2) 3

-- Add D to A at the constructor height five.
def constructiveCountermodel : TimestampedGraph 4 := insertChord constructiveFirst (3, 0) 5

-- The butterfly uses vertex order A, Z, D, C, B.
def butterflyBase : TimestampedGraph 5 :=
  graphFrom [((0, 1), 1), ((1, 2), 2), ((2, 3), 3), ((1, 4), 5)]

-- Add C to Z at the constructor height four.
def butterflyFirst : TimestampedGraph 5 := insertChord butterflyBase (3, 1) 4

-- Add B to A at the constructor height six to complete the butterfly.
def butterfly : TimestampedGraph 5 := insertChord butterflyFirst (4, 0) 6

-- Weak filtering is strictly weaker even when both closures are acyclic.
/-- The only weak arrow is 0 to 2, while equal heights exclude every strict arrow. -/
theorem strict_weak_timestamp_example :
    (∀ a b, ¬ Mediated equalHeightPath a b) ∧
    (∀ a b, MediatedWeak equalHeightPath a b ↔ a = 0 ∧ b = 2) ∧
    SatisfiesAxiom3 equalHeightPath ∧ (∀ a, ¬ Closure (MediatedWeak equalHeightPath) a a) ∧
    Mediated equalHeightPath ≠ MediatedWeak equalHeightPath := by
  have weak : ∀ a b, MediatedWeak equalHeightPath a b ↔ a = 0 ∧ b = 2 := by decide
  have uniform (a b : Fin 3) : equalHeightPath.height (a, b) = 0 := by
    have all : ∀ a b : Fin 3, equalHeightPath.height (a, b) = 0 := by decide
    exact all a b
  have empty (a b : Fin 3) : ¬ Mediated equalHeightPath a b := by
    rintro ⟨p, length, _, mono, _⟩
    rcases p with _ | ⟨first, _ | ⟨second, rest⟩⟩
    · simp at length
    · simp at length
    have comparison := (List.pairwise_cons.mp mono).1 second (by simp)
    rw [uniform first.1 first.2, uniform second.1 second.2] at comparison
    exact Nat.lt_irrefl _ comparison
  refine ⟨empty, weak, ?_, ?_, ?_⟩
  · intro a loop
    cases loop with
    | one step => exact empty _ _ step
    | cons first _ => exact empty _ _ first
  · have increases {a b} (arrow : MediatedWeak equalHeightPath a b) : a.val < b.val := by
      obtain ⟨rfl, rfl⟩ := (weak a b).mp arrow
      decide
    exact fun a loop => Nat.lt_irrefl _ (closure_rank Fin.val increases loop)
  · intro eq
    have arrow := (weak 0 2).mpr ⟨rfl, rfl⟩
    exact empty 0 2 (eq.symm ▸ arrow)

-- The timestamped square has a closure diagonal.
/-- The two perimeter halves witness mutual influence although direct mediated self-pairs are impossible. -/
theorem square_closure_reflexive :
    (∀ x, ¬ Mediated reflexivitySquare x x) ∧ Mediated reflexivitySquare 0 2 ∧
      Mediated reflexivitySquare 2 0 ∧ Closure (Mediated reflexivitySquare) 0 0 := by
  have forward : Mediated reflexivitySquare 0 2 := ⟨[(0, 1), (1, 2)], by decide⟩
  have back : Mediated reflexivitySquare 2 0 := ⟨[(2, 3), (3, 0)], by decide⟩
  exact ⟨mediated_irreflexive _, forward, back, .cons forward (.one back)⟩

-- The spatial triangle and a strict order on its creation events coexist.
/-- The three spatial edges form a simple cycle. Their distinct creation occurrences
have heights 1, 2, 3, with the two forward dependencies and no reverse precedence. -/
theorem spatial_triangle_event_acyclic :
    IsSimpleCycle spatialTriangle [0, 1, 2] ∧
    (∀ e, spatialTriangle.height (triangleSupport e) = triangleEventHeight e) ∧
    triangleEventOrder 0 1 ∧ triangleEventOrder 1 2 ∧ ¬ triangleEventOrder 2 0 ∧
    (∀ a, ¬ Closure triangleEventDependency a a) := by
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

section AccretionCertificates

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
    change SatisfiesConstructiveAxiom2 (insertChord constructiveBase (1, 2)
      (creationHeight constructiveBase 1))
    exact .accrete base 2 0 1 (by decide) (by decide) (by decide) (certify_cycles (by decide))
  change SatisfiesConstructiveAxiom2 (insertChord constructiveFirst (3, 0)
    (creationHeight constructiveFirst 3))
  exact .accrete afterFirst 0 1 3 (by decide) (by decide) (by decide) (certify_cycles (by decide))

-- Four-vertex constructive attainment.
/-- Three increasing two-edge witnesses give A to C, C to B, and B to A. -/
theorem constructive_four_countermodel :
    SatisfiesAxiom1 constructiveCountermodel ∧ SatisfiesConstructiveAxiom2 constructiveCountermodel ∧
    Mediated constructiveCountermodel 0 2 ∧ Mediated constructiveCountermodel 2 1 ∧
    Mediated constructiveCountermodel 1 0 ∧ Closure (Mediated constructiveCountermodel) 0 0 := by
  have ac : Mediated constructiveCountermodel 0 2 := ⟨[(0, 1), (1, 2)], by decide⟩
  have cb : Mediated constructiveCountermodel 2 1 := ⟨[(2, 0), (0, 1)], by decide⟩
  have ba : Mediated constructiveCountermodel 1 0 := ⟨[(1, 3), (3, 0)], by decide⟩
  refine ⟨?_, constructive_four_accretion, ac, cb, ba, .cons ac (.cons cb (.one ba))⟩
  unfold SatisfiesAxiom1
  decide

-- Exact two-step butterfly history on five vertices.
/-- Accrete C to Z across Z, D, C and then B to A across A, Z, B at their
respective constructor heights, with no new simple cycle of length at least four. -/
theorem butterfly_accretion : SatisfiesConstructiveAxiom2 butterfly := by
  have base : SatisfiesConstructiveAxiom2 butterflyBase := by
    refine .base (certify_cycles (by decide)) ?_
    unfold AllSimple2PathsCompliant
    decide
  have afterFirst : SatisfiesConstructiveAxiom2 butterflyFirst := by
    change SatisfiesConstructiveAxiom2 (insertChord butterflyBase (3, 1)
      (creationHeight butterflyBase 3))
    exact .accrete base 1 2 3 (by decide) (by decide) (by decide) (certify_cycles (by decide))
  change SatisfiesConstructiveAxiom2 (insertChord butterflyFirst (4, 0)
    (creationHeight butterflyFirst 4))
  exact .accrete afterFirst 0 1 4 (by decide) (by decide) (by decide) (certify_cycles (by decide))

-- Five-vertex static attainment and independence of Axiom 3.
/-- Both geometric predicates and Axiom 1 hold. The paths from A to D and D to A
are individually simple and strictly increasing, giving a closure diagonal at A. -/
theorem butterfly_countermodel :
    SatisfiesAxiom1 butterfly ∧ SatisfiesStaticAxiom2 butterfly ∧
    SatisfiesConstructiveAxiom2 butterfly ∧ Mediated butterfly 0 2 ∧ Mediated butterfly 2 0 ∧
    Closure (Mediated butterfly) 0 0 ∧ ¬ SatisfiesAxiom3 butterfly := by
  have ad : Mediated butterfly 0 2 := ⟨[(0, 1), (1, 2)], by decide⟩
  have da : Mediated butterfly 2 0 := ⟨[(2, 3), (3, 1), (1, 4), (4, 0)], by decide⟩
  have diagonal : Closure (Mediated butterfly) 0 0 := .cons ad (.one da)
  refine ⟨?_, ⟨certify_cycles (by decide), ?_⟩, butterfly_accretion, ad, da,
    diagonal, fun acyclic => acyclic 0 diagonal⟩
  · unfold SatisfiesAxiom1
    decide
  · unfold AllSimple2PathsCompliant
    decide

end AccretionCertificates

-- Wrap an integer index onto the finite perimeter.
def wrapVertex (L : Nat) (positive : 0 < L) (i : Nat) : Fin L :=
  ⟨i % L, Nat.mod_lt _ positive⟩

-- The perimeter carries heights 1,2 on its first arc and 1 through L-2 on its second.
def timestampedPerimeter (L : Nat) (positive : 0 < L) : TimestampedGraph L where
  heightAt := fun e =>
    if e.2 = wrapVertex L positive (e.1.val + 1) then
      some (if e.1.val < 2 then e.1.val + 1 else e.1.val - 1)
    else none

-- A contiguous segment of successor edges on the perimeter.
def perimeterArc (L : Nat) (positive : 0 < L) (start length : Nat) : List (Edge (Fin L)) :=
  (List.range' start length).map (fun i => (wrapVertex L positive i, wrapVertex L positive (i + 1)))

-- The perimeter edge set is exactly the successor edges.
/-- The height map is present exactly when the target is the source's cyclic successor. -/
private theorem perimeter_edge {L : Nat} (positive : 0 < L) (u v : Fin L) :
    (timestampedPerimeter L positive).edges (u, v) ↔ v = wrapVertex L positive (u.val + 1) := by
  simp [TimestampedGraph.edges, timestampedPerimeter]

-- Successor commutes with reduction modulo the perimeter length.
/-- A step after wrapping is identical to wrapping after the step. -/
private theorem wrap_successor {L : Nat} (positive : 0 < L) (i : Nat) :
    wrapVertex L positive (i + 1) = wrapVertex L positive ((wrapVertex L positive i).val + 1) :=
  Fin.ext (Nat.mod_add_mod i L 1).symm

-- A contiguous list of perimeter indices forms a directed path.
/-- It starts at the wrapped first index and finishes at the wrapped index after the last edge. -/
private theorem perimeter_arc_directed {L : Nat} (positive : 0 < L) (start length : Nat) :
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
private theorem perimeter_arc_vertices {L : Nat} (positive : 0 < L) (start length : Nat) :
    wrapVertex L positive start :: (perimeterArc L positive start length).map Prod.snd =
      (List.range' start (length + 1)).map (wrapVertex L positive) := by
  simp only [perimeterArc, List.map_map, List.range'_succ, List.map_cons]
  congr 1
  rw [List.range'_succ_left, List.map_map]
  rfl

-- Simplicity of a segment through at most one wrap.
/-- Two increasing indices in the segment remain distinct after wrapping when
the segment either stops short of the wrap or starts strictly after zero. -/
private theorem perimeter_arc_simple {L : Nat} (positive : 0 < L) {start length : Nat}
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
    IsMediatedPath G a b left ∧ IsMediatedPath G b a right := by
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
    a.val = 0 ∧ b.val = 2 ∧ Mediated G a b ∧ Mediated G b a ∧ Closure (Mediated G) a a := by
  obtain ⟨_, _, _, left, right⟩ := perimeter_increasing_arcs L size
  exact ⟨by simp [wrapVertex], Nat.mod_eq_of_lt (by omega),
    ⟨_, left⟩, ⟨_, right⟩, .cons ⟨_, left⟩ (.one ⟨_, right⟩)⟩

-- The constructive threshold is attained at four vertices.
/-- Axiom 1 alone rules out smaller examples, and the four-vertex accretion attains the bound. -/
theorem least_constructive_countermodel :
    (∀ {n} (G : TimestampedGraph n), n < 4 → SatisfiesAxiom1 G → SatisfiesAxiom3 G) ∧
    (∃ G : TimestampedGraph 4, SatisfiesAxiom1 G ∧ SatisfiesConstructiveAxiom2 G ∧
      ¬ SatisfiesAxiom3 G) := by
  refine ⟨fun G size ax => three_vertex_axiom1_acyclic (G := G) (by omega) ax, ?_⟩
  obtain ⟨ax, constructed, _, _, _, diagonal⟩ := constructive_four_countermodel
  exact ⟨constructiveCountermodel, ax, constructed, fun acyclic => acyclic 0 diagonal⟩

-- The static threshold is attained at five vertices.
/-- Smaller graphs satisfying both local static predicates are acyclic, while the butterfly is cyclic. -/
theorem least_static_countermodel :
    (∀ {n} (G : TimestampedGraph n), n < 5 → SatisfiesAxiom1 G →
      SatisfiesStaticAxiom2 G → SatisfiesAxiom3 G) ∧
    (∃ G : TimestampedGraph 5, SatisfiesAxiom1 G ∧ SatisfiesStaticAxiom2 G ∧
      SatisfiesConstructiveAxiom2 G ∧ ¬ SatisfiesAxiom3 G) := by
  refine ⟨fun G size ax static => four_vertex_static_acyclic (G := G) (by omega) ax static, ?_⟩
  obtain ⟨ax, static, constructed, _, _, _, cyclic⟩ := butterfly_countermodel
  exact ⟨butterfly, ax, static, constructed, cyclic⟩

#print axioms least_constructive_countermodel
#print axioms least_static_countermodel
#print axioms perimeter_mutual_mediation
#print axioms spatial_triangle_event_acyclic

end LocalInadequacy
```

**Verification Summary:**

The machine-checked proofs confirm that local Axioms 1 and 2 permit mediated asymmetry failure at every length $L \ge 4$, distinguish spatial triangles from event cycles, and establish exact vertex minimality for both minimal countermodels, certifying **Independence of Axiom 3** <Ref id="2.7.6" label="§2.7.6" />. Distributed enforcement costs and probabilistic horizon misses remain outside this finite countermodel formalization. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the logical claims of **Inadequacy of Local Axioms** <Ref id="2.6.1" label="§2.6.1" />.

**In Plain English:**  
Section 2.6.9.3 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---

### 2.7.1 Definition: Axiom 3 Acyclic Effective Causality {#2.7.1}

:::tip[**Imposition of Global Causal Consistency through the Enforcement of a Strict Partial Order**]
:::

Let $R$ be the **Effective Influence** relation of mediated simple spatial paths with strictly increasing causal heights (**Effective Influence** <Ref id="2.6.2" label="§2.6.2" />). **Acyclic Effective Causality** requires its nonempty transitive closure $R^+$ to be irreflexive:

$$
\forall v\in V,\ \neg(vR^+v).
$$

Concatenation of finite $R$-chains makes $R^+$ transitive. If $uR^+v$ and $vR^+u$, concatenation would give $uR^+u$, so $R^+$ is asymmetric as well. The strict partial order in this axiom is $R^+$; the original time-respecting simple-path relation need not be transitive. The occurrence dependency order is a separate chronological relation on creation records (**Monotonicity of History** <Ref id="1.4.5" label="§1.4.5" />).

**In Plain English:**  
Causality is strictly acyclic: an event can never be its own cause. This prevents grandfather paradoxes and closed timeline loops.

---

### 2.7.2 Theorem: Causal Admission of Chord Batches {#2.7.2}

:::info[**Validity of Causal Admission via Target Diagonals**]
:::

Let $R_0$ and $R_f$ denote the mediated relations before and after a chord batch, with $R_0^+$ irreflexive and each retained chord's height at least every old outgoing height at its target, and let $T$ denote the set of retained chord targets. Then $R_f^+$ is irreflexive if and only if $(t,t)\notin R_f^+$ for every $t\in T$, with irreflexivity in particular on a first tick with old edges of uniform height $h$ raising a vertex grading by one and elementary return chords of height $h+1$. Moreover, (i) occurrence-order acyclicity and the local geometric predicates are compatible with cyclic mediated closure, (ii) for every fixed radius $r\ge1$ there exists a pair of timestamped graphs with identical rooted radius-$r$ induced balls and opposite mediated acyclicity, and (iii) for elementary return-chord candidates between distinct vertices with no direct reverse edge on a fixed $N$-vertex support of maximum undirected degree three, the simple-path and walk reverse-witness tests are equivalent at a common cutoff, with the one-tick miss probability at $L_{\mathrm{cut}}=\lfloor\log_2 N\rfloor+3$ bounded by $18N(2p)^{L_{\mathrm{cut}}}/(1-2p)$ under a conditional height-comparison success bound $0<p<1/4$ given each exposed prefix.

**In Plain English:**  
Section 2.7.2 formalizes the properties of the QBD theorem regarding causal admission of chord batches.

---

### 2.7.3 Lemma: Finite-Radius Indistinguishability {#2.7.3}

:::info[**Cycle Diameter Growth via Finite-Radius Indistinguishability of Distant Causal Closure**]
:::

For any observation radius $r_{\mathrm{obs}}\ge1$, there are timestamped directed graphs whose rooted radius-$r_{\mathrm{obs}}$ induced balls coincide, with one graph having acyclic mediated closure and the other having a mediated cycle.

**In Plain English:**  
Section 2.7.3 formalizes the properties of the QBD lemma regarding finite-radius indistinguishability.

---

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

**In Plain English:**  
Section 2.7.3.1 formalizes the properties of the QBD proof regarding finite-radius indistinguishability.

---

### 2.7.4 Lemma: Bounded Reverse-Witness Misses {#2.7.4}

:::info[**Local PUC Approximation via Conditional Miss Probability for a Bounded Reverse Search**]
:::

Let the fixed candidate support have $N$ vertices of maximum undirected degree three, with each new height comparison on a fixed simple path having conditional success probability at most $0<p<1/4$ given its exposed prefix. At $L_{\mathrm{cut}}=\lfloor\log_2 N\rfloor+3$, the probability of any missed reverse witness in one tick is at most $18N(2p)^{L_{\mathrm{cut}}}/(1-2p)$, and uniform conditional control across ticks gives the sum of their respective one-tick bounds.

**In Plain English:**  
Section 2.7.4 formalizes the properties of the QBD lemma regarding bounded reverse-witness misses.

---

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

**In Plain English:**  
Section 2.7.4.1 formalizes the properties of the QBD proof regarding bounded reverse-witness misses.

---

### 2.7.5 Lemma: Exact Poset Invariance {#2.7.5}

:::info[**Strict Acyclicity of the Causal History Poset through Timestamp Monotonicity**]
:::

Let $\Omega_{\mathrm{occ}}$ be the set of immutable creation occurrences and let $\omega D\eta$ mean that $\omega$ is an incoming occurrence present at the source of $\eta$ in its creation snapshot. Under the source-maximum recurrence, the nonempty dependency closure $D^+$ is a strict partial order on $\Omega_{\mathrm{occ}}$, independently of the spatial search horizon (**Monotonicity of History** <Ref id="1.4.5" label="§1.4.5" />).

**In Plain English:**  
Section 2.7.5 formalizes the properties of the QBD lemma regarding exact poset invariance.

---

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

**In Plain English:**  
Section 2.7.5.1 formalizes the properties of the QBD proof regarding exact poset invariance.

---

### 2.7.6 Lemma: Independence of Axiom 3 {#2.7.6}

:::info[**Independence of Axiom 3 via A Five-Vertex Countermodel for Mediated Acyclicity**]
:::

Let $G$ have edges $A\to Z\to D\to C\to Z\to B\to A$ in the displayed order with heights $1,2,3,4,5,6$. It satisfies Axiom 1 and both specified geometric predicates, while $R^+$ has a diagonal.

**In Plain English:**  
Section 2.7.6 formalizes the properties of the QBD lemma regarding independence of axiom 3.

---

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

**In Plain English:**  
Section 2.7.6.1 formalizes the properties of the QBD proof regarding independence of axiom 3.

---

### 2.7.7 Lemma: Loop Erasure of Reverse Witnesses {#2.7.7}

:::info[**Loop Erasure of Reverse Witnesses via Equivalence of Simple and Walk Witnesses at a Common Cutoff**]
:::

Let $v\ne u$ with $(v,u)\notin E$. A directed walk from $v$ to $u$ of at least two and at most $L$ edges with strictly increasing heights and terminal height below $h$ exists if and only if a simple path with those properties exists.

**In Plain English:**  
Section 2.7.7 formalizes the properties of the QBD lemma regarding loop erasure of reverse witnesses.

---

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

**In Plain English:**  
Section 2.7.7.1 formalizes the properties of the QBD proof regarding loop erasure of reverse witnesses.

---

### 2.7.8 Lemma: Batch Causal Preservation under Dominance {#2.7.8}

:::info[**Batch Causal Preservation under Dominance via Exact Target-Diagonal Test for a Dominant Batch**]
:::

Let old $R$ be acyclic, with every retained new chord's height dominating the old outgoing heights at its target. The final $R$ is acyclic exactly when its full closure has no target diagonal, with the pre-deletion test sufficient and the two-chord sequential diamond also acyclic when both targets are old $R$-sinks.

**In Plain English:**  
Section 2.7.8 formalizes the properties of the QBD lemma regarding batch causal preservation under dominance.

---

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

**In Plain English:**  
Section 2.7.8.1 formalizes the properties of the QBD proof regarding batch causal preservation under dominance.

---

### 2.7.9 Lemma: First-Tick Causality on Graded Graphs {#2.7.9}

:::info[**First-Tick Causality on Graded Graphs via One-Tick Mediated Acyclicity on Uniform-Height Graded Inputs**]
:::

Let every old edge have height $h$ and raise a vertex grading by one, and let a batch of elementary return chords have height $h+1$. The mediated closure after the tick is acyclic.

**In Plain English:**  
Section 2.7.9 formalizes the properties of the QBD lemma regarding first-tick causality on graded graphs.

---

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

**In Plain English:**  
Section 2.7.9.1 formalizes the properties of the QBD proof regarding first-tick causality on graded graphs.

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

**In Plain English:**  
Section 2.7.10 formalizes the properties of the QBD proof regarding causal admission of chord batches.

---

### 2.7.10.1 Type-Theoretic Validation via Lean 4 Core {#2.7.10.1}

:::note[**Lean 4 Encoding of Asymmetry's Algebraic Closure through Biconditional Decomposition**]
:::

Type-theoretic certification of the relational closure united under **Acyclic Effective Causality** <Ref id="2.7.1" label="§2.7.1" /> proceeds via the following verification strategy:

1.  **Model:** Abstract directed binary relations over an arbitrary vertex type represent asymmetry, irreflexivity, and antisymmetry, while timestamped edge sequences model strictly monotone causal paths.
2.  **Certified Claims:** The module certifies that asymmetry implies irreflexivity and is logically equivalent to the conjunction of irreflexivity and antisymmetry, consistent with **Axiom 1 Directed Causal Link** <Ref id="2.1.1" label="§2.1.1" /> and **Independence of Axiom 3** <Ref id="2.7.6" label="§2.7.6" />. It also certifies transitivity of strict edge-timestamp monotonicity and exclusion of closed causal cycles for **Exact Poset Invariance** <Ref id="2.7.5" label="§2.7.5" />.
3.  **Scope Boundary:** Asymmetry is formulated as a universal predicate over all vertex pairs, and cycle exclusion takes strict timestamp increase along every consecutive step as an explicit premise. Multi-edge batch admission dynamics and spatial-cycle decomposition remain outside this relational module.

```lean
-- Define a Causal Relation as a binary predicate mapping pairs to a Proposition
def CausalRelation₂ (V : Type) := V → V → Prop

-- Define Strict Asymmetry (the algebraic expression of Axiom 3 Global Asymmetry)
def IsAsymmetric (V : Type) (R : CausalRelation₂ V) : Prop :=
  ∀ u v : V, R u v → ¬ R v u

-- Define Strict Irreflexivity
def IsIrreflexive₂ (V : Type) (R : CausalRelation₂ V) : Prop :=
  ∀ v : V, ¬ R v v

-- Define standard mathematical Antisymmetry
def IsAntisymmetric₂ (V : Type) (R : CausalRelation₂ V) : Prop :=
  ∀ u v : V, R u v → R v u → u = v

/--
THEOREM 1: Asymmetry Implies Irreflexivity
Certifies that the Global Asymmetry of Axiom 3 strictly subsumes irreflexivity:
if a relation is asymmetric, no event can act as its own causal antecedent.
-/
theorem asymmetry_implies_irreflexivity {V : Type} (R : CausalRelation₂ V)
    (h_asym : IsAsymmetric V R) : IsIrreflexive₂ V R := by
  intro v h_loop
  -- Self-application of asymmetry at (v, v) yields the contradiction directly
  exact h_asym v v h_loop h_loop

/--
THEOREM 2: Relational Completeness of the Causal Primitive
Formally seals the axiomatic chapter by proving that asymmetry is the exact
algebraic conjunction of irreflexivity and antisymmetry, unifying all three
causal constraints into a single structural equivalence.
-/
theorem asymmetry_equiv {V : Type} (R : CausalRelation₂ V) :
    IsAsymmetric V R ↔ (IsIrreflexive₂ V R ∧ IsAntisymmetric₂ V R) := by
  constructor
  · intro h_asym
    constructor
    · -- Forward: Asymmetry implies Irreflexivity via self-application
      intro v h_loop
      exact h_asym v v h_loop h_loop
    · -- Forward: Asymmetry implies Antisymmetry vacuously via False.elim
      intro u v h_fwd h_rev
      exact False.elim (h_asym u v h_fwd h_rev)
  · intro h_conj
    intro u v h_fwd h_rev
    -- Reverse: Antisymmetry forces u = v; irreflexivity annihilates the self-loop
    have h_eq : u = v := h_conj.right u v h_fwd h_rev
    rw [h_eq] at h_fwd
    exact h_conj.left v h_fwd

-- ----------------------------------------------------------------------------
-- PART 2: EDGE TIMESTAMPS & STRICT CAUSAL PATH MONOTONICITY (Axiom 3)
-- ----------------------------------------------------------------------------

def Edge (V : Type) := V × V
def GraphEdges (V : Type) := Edge V → Prop
def EdgeTimestampMap (V : Type) := Edge V → Nat

def DirectedEdgePath {V : Type} (E : GraphEdges V) : List (Edge V) → Prop
  | [] => True
  | [e] => E e
  | e1 :: e2 :: rest => E e1 ∧ e1.2 = e2.1 ∧ DirectedEdgePath E (e2 :: rest)

def IsEdgePathMonotone {V : Type} (H : EdgeTimestampMap V) : List (Edge V) → Prop
  | [] => True
  | [_] => True
  | e1 :: e2 :: rest => H e1 < H e2 ∧ IsEdgePathMonotone H (e2 :: rest)

/--
THEOREM 3: Edge Timestamp Path Monotonicity Transitivity
Proves that along any directed causal path with strictly increasing edge timestamps,
the initial edge timestamp is strictly less than the final edge timestamp: H(e_first) < H(e_last).
-/
theorem edge_path_monotonicity_transitive {V : Type}
    (H : EdgeTimestampMap V) :
    ∀ (e1 e2 : Edge V) (rest : List (Edge V)),
    IsEdgePathMonotone H (e1 :: rest ++ [e2]) →
    H e1 < H e2 := by
  intro e1 e2 rest
  revert e1
  induction rest with
  | nil =>
    intro e1 h_mono
    dsimp [IsEdgePathMonotone] at h_mono
    exact h_mono.1
  | cons e_mid rest_mid ih =>
    intro e1 h_mono
    dsimp [IsEdgePathMonotone] at h_mono
    have h1 := h_mono.1
    have h2 := ih e_mid h_mono.2
    exact Nat.lt_trans h1 h2

/--
THEOREM 4: Edge Timestamp Monotone Closed Loop Impossibility (Axiom 3)
Proves that a closed directed path whose edge timestamps strictly increase cannot form
a closed loop without incurring H(e_first) < H(e_first), precluding Closed Timelike Curves.
-/
theorem edge_monotone_no_causal_cycle {V : Type}
    (E : GraphEdges V) (H : EdgeTimestampMap V) :
    ∀ (e1 e_last : Edge V) (rest : List (Edge V)),
    DirectedEdgePath E (e1 :: rest ++ [e_last]) →
    IsEdgePathMonotone H (e1 :: rest ++ [e_last]) →
    H e_last < H e1 →
    False := by
  intro e1 e_last rest _ h_mono h_close
  have h_trans := edge_path_monotonicity_transitive H e1 e_last rest h_mono
  have h_contra := Nat.lt_trans h_trans h_close
  exact Nat.lt_irrefl (H e1) h_contra

#print axioms asymmetry_implies_irreflexivity
#print axioms asymmetry_equiv
#print axioms edge_path_monotonicity_transitive
#print axioms edge_monotone_no_causal_cycle
```

**Verification Summary:**

The machine-checked proofs establish that universal asymmetry is logically equivalent to the conjunction of irreflexivity and antisymmetry, and that strictly increasing edge timestamps along directed paths preclude closed causal cycles. The certificate operates at the level of abstract relations and monotone paths without formalizing batch scheduling or spatial triangle dynamics. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the relational closure and acyclicity claims of **Acyclic Effective Causality** <Ref id="2.7.1" label="§2.7.1" />.

**In Plain English:**  
Section 2.7.10.1 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---

### 2.7.10.2 Type-Theoretic Validation via Lean 4 Core {#2.7.10.2}

:::note[**Lean 4 Encoding of Batch Causal Admission via Loop Erasure and Dominance Grading**]
:::

Type-theoretic certification of multi-edge batch admission established in **Causal Admission of Chord Batches** <Ref id="2.7.10" label="§2.7.10" /> proceeds via the following verification strategy:

1.  **Model:** Transitive causal closures, finite reverse-witness walks at a common horizon, parallel chord batches with target-diagonal dominance conditions, pre-deletion edge filters, and graded first-tick graphs model global batch admission under **Exact Poset Invariance** <Ref id="2.7.5" label="§2.7.5" />.
2.  **Certified Claims:** The module certifies exact poset invariance and **Loop Erasure of Reverse Witnesses** <Ref id="2.7.7" label="§2.7.7" /> at a common horizon. It also certifies target-diagonal equivalence, pre-deletion sufficiency, and the two-old-sinks case of **Batch Causal Preservation under Dominance** <Ref id="2.7.8" label="§2.7.8" />, together with **First-Tick Causality on Graded Graphs** <Ref id="2.7.9" label="§2.7.9" />.
3.  **Scope Boundary:** Common-horizon reverse witnesses, dominance conditions, and initial graph grading are supplied as explicit structural premises. Distributed communication latency and probabilistic rollback complexity remain outside this deterministic admission check.

```lean
namespace BatchCausalAdmission

variable {V Ω : Type}

-- Positive-length chains with a recorded number of relation steps.
inductive Chain (R : V → V → Prop) : Nat → V → V → Prop where
  | one {a b} : R a b → Chain R 1 a b
  | cons {a b c m} : R a b → Chain R m b c → Chain R (m + 1) a c

-- The nonempty transitive closure forgets only the chain's length.
inductive Closure (R : V → V → Prop) : V → V → Prop where
  | ofChain {a b} (m : Nat) : Chain R m a b → Closure R a b

-- An occurrence's creation snapshot bounds all recorded predecessor heights.
def UsesSourceMaximum (D : Ω → Ω → Prop) (height : Ω → Nat) : Prop :=
  ∀ η, ∃ maximum : Nat, height η = maximum + 1 ∧
    (∀ ω, D ω η → height ω ≤ maximum) ∧
    (maximum = 0 ∨ ∃ ω, D ω η ∧ height ω = maximum)

-- Directed edges are ordered pairs.
abbrev Edge (V : Type) := V × V

-- Heights label active edges in a snapshot.
structure TimestampedGraph (V : Type) where
  edges : Edge V → Prop
  height : Edge V → Nat

-- Endpoint-indexed directed edge paths also represent walks with repeated vertices.
def DirectedEdgePath (E : Edge V → Prop) (start finish : V) : List (Edge V) → Prop
  | [] => start = finish
  | e :: rest => E e ∧ e.1 = start ∧ DirectedEdgePath E e.2 finish rest

-- Strict increase is stated pairwise, so all edge subsequences inherit it.
def IsEdgePathMonotone (height : Edge V → Nat) (path : List (Edge V)) : Prop :=
  path.Pairwise (fun e next => height e < height next)

-- The adjacent-edge monotonicity test from the asymmetry baseline.
def IsAdjacentHeightIncreasing (height : Edge V → Nat) : List (Edge V) → Prop
  | [] => True
  | [_] => True
  | e :: next :: rest => height e < height next ∧ IsAdjacentHeightIncreasing height (next :: rest)

-- The vertex sequence consists of the starting vertex and each successive target.
def IsSimple (start : V) (path : List (Edge V)) : Prop :=
  (start :: path.map Prod.snd).Nodup

-- A reverse walk has the same endpoint, length, and terminal-height tests as the guard.
def IsReverseWalk (G : TimestampedGraph V) (L h : Nat) (v u : V) (path : List (Edge V)) : Prop :=
  2 ≤ path.length ∧ path.length ≤ L ∧ DirectedEdgePath G.edges v u path ∧
    IsEdgePathMonotone G.height path ∧ ∃ last, path.getLast? = some last ∧ G.height last < h

-- A simple witness passes the walk tests and visits each vertex only once.
def IsReversePath (G : TimestampedGraph V) (L h : Nat) (v u : V) (path : List (Edge V)) : Prop :=
  IsReverseWalk G L h v u path ∧ IsSimple v path

-- Effective influence is witnessed by a simple increasing path with at least two edges.
def Mediated (G : TimestampedGraph V) (a b : V) : Prop :=
  ∃ path, 2 ≤ path.length ∧ DirectedEdgePath G.edges a b path ∧
    IsEdgePathMonotone G.height path ∧ IsSimple a path

-- Targets are the endpoints entered by retained chords.
def Target (B : Edge V → Prop) (v : V) : Prop := ∃ u, B (u, v)

-- A frozen merge adds only fresh chords and preserves all active old heights.
structure BatchMerge (old merged : TimestampedGraph V) (B : Edge V → Prop) : Prop where
  edges : ∀ e, merged.edges e ↔ old.edges e ∨ B e
  fresh : ∀ e, B e → ¬ old.edges e
  oldHeight : ∀ e, old.edges e → merged.height e = old.height e

-- Deletion leaves a subset of the edges with their heights unchanged.
structure RetainedSubgraph (merged final : TimestampedGraph V) : Prop where
  edges : ∀ e, final.edges e → merged.edges e
  height : ∀ e, final.edges e → final.height e = merged.height e

-- Dominance compares each chord's height with every old edge leaving its target.
def Dominates (old merged : TimestampedGraph V) (B : Edge V → Prop) : Prop :=
  ∀ u v, B (u, v) → ∀ z, old.edges (v, z) → old.height (v, z) ≤ merged.height (u, v)

-- The four endpoints of the overlapping sequential supports are pairwise distinct.
structure FourDistinct (v w u x : V) : Prop where
  vw : v ≠ w
  vu : v ≠ u
  vx : v ≠ x
  wu : w ≠ u
  wx : w ≠ x
  ux : u ≠ x

-- The two retained return chords of the sequential diamond.
def TwoChords (v w u x : V) (e : Edge V) : Prop := e = (u, v) ∨ e = (x, w)

-- Chain lengths are always positive.
/-- Every recorded chain contains at least one relation step. -/
private theorem chain_positive {R : V → V → Prop} {m : Nat} {a b : V}
    (chain : Chain R m a b) : 0 < m := by
  cases chain <;> omega

-- Transitivity of nonempty closure.
/-- Two nonempty chains concatenate at their shared endpoint. -/
theorem closure_trans {R : V → V → Prop} {a b c : V}
    (left : Closure R a b) (right : Closure R b c) : Closure R a c := by
  obtain ⟨m, chain⟩ := left
  induction chain with
  | one edge =>
    obtain ⟨n, tail⟩ := right
    exact ⟨n + 1, .cons edge tail⟩
  | cons edge _ ih =>
    obtain ⟨n, tail⟩ := ih right
    exact ⟨n + 1, .cons edge tail⟩

-- Monotonicity of nonempty closure.
/-- Inclusion of relations preserves every original chain in the larger relation. -/
private theorem closure_mono {R S : V → V → Prop} (includeStep : ∀ a b, R a b → S a b)
    {a b : V} (walk : Closure R a b) : Closure S a b := by
  obtain ⟨m, chain⟩ := walk
  exact ⟨m, by induction chain with
    | one edge => exact .one (includeStep _ _ edge)
    | cons edge _ ih => exact .cons (includeStep _ _ edge) ih⟩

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
    (chain : Chain D m ω η) : height ω + m ≤ height η := by
  induction chain with
  | one edge => have lt := strict _ _ edge; omega
  | cons edge _ ih => have lt := strict _ _ edge; omega

-- Exact poset invariance.
/-- Immutable heights make nonempty dependency closure strictly height-increasing,
transitive, irreflexive, and asymmetric, with no spatial horizon in the statement. -/
theorem exact_poset_invariance {D : Ω → Ω → Prop} {height : Ω → Nat}
    (strict : ∀ ω η, D ω η → height ω < height η) :
    (∀ ω η, Closure D ω η → height ω < height η) ∧
    (∀ ω η θ, Closure D ω η → Closure D η θ → Closure D ω θ) ∧
    (∀ ω, ¬ Closure D ω ω) ∧ (∀ ω η, Closure D ω η → ¬ Closure D η ω) := by
  have increases (ω η : Ω) (walk : Closure D ω η) : height ω < height η := by
    obtain ⟨m, chain⟩ := walk
    have positive := chain_positive chain
    have lower := dependency_chain_height strict chain
    omega
  exact ⟨increases, fun _ _ _ => closure_trans, fun ω loop => Nat.lt_irrefl _ (increases ω ω loop),
    fun ω η forward backward => Nat.not_lt_of_ge (Nat.le_of_lt (increases ω η forward))
      (increases η ω backward)⟩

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
private theorem path_length_at_least_two {E : Edge V → Prop} {v u : V} {path : List (Edge V)}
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
theorem loop_erasure_reverse_witness [DecidableEq V] (G : TimestampedGraph V)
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

-- Active membership along a directed path.
/-- Every edge in a directed path belongs to its graph. -/
private theorem path_edges {E : Edge V → Prop} {a b : V} {path : List (Edge V)}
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
private theorem path_transport {G G' : TimestampedGraph V} {a b : V} {path : List (Edge V)}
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
private theorem mediated_ne {G : TimestampedGraph V} {a b : V} (arrow : Mediated G a b) :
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
private theorem batch_path_split {old merged : TimestampedGraph V} {B : Edge V → Prop}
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
theorem new_mediated_witness_ends_at_target {old merged final : TimestampedGraph V}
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
theorem new_mediated_pair_target {old merged final : TimestampedGraph V} {B : Edge V → Prop}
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
    (walk : Closure R a b) :
    Closure S a b ∨ ∃ t, marked t ∧ Closure R a t ∧ (t = b ∨ Closure R t b) := by
  obtain ⟨m, chain⟩ := walk
  induction chain with
  | @one a b edge =>
    rcases classify a b edge with old | mark
    · exact Or.inl ⟨1, .one old⟩
    · exact Or.inr ⟨b, mark, ⟨1, .one edge⟩, Or.inl rfl⟩
  | @cons a b c m edge tail ih =>
    rcases classify a b edge with old | mark
    · rcases ih with oldTail | ⟨t, ht, initial, final⟩
      · exact Or.inl (closure_trans ⟨1, .one old⟩ oldTail)
      · exact Or.inr ⟨t, ht, closure_trans ⟨1, .one edge⟩ initial, final⟩
    · exact Or.inr ⟨b, mark, ⟨1, .one edge⟩, Or.inr ⟨m, tail⟩⟩

-- Exact target-diagonal test.
/-- Rotate a final closed influence walk at the endpoint of a step absent from the old
relation. Acyclicity is therefore equivalent to excluding diagonals at batch targets. -/
theorem target_diagonal_equivalence {old merged final : TimestampedGraph V} {B : Edge V → Prop}
    (merge : BatchMerge old merged B) (retained : RetainedSubgraph merged final)
    (dominance : Dominates old merged B) (oldAcyclic : ∀ x, ¬ Closure (Mediated old) x x) :
    (∀ x, ¬ Closure (Mediated final) x x) ↔
      (∀ t, Target B t → ¬ Closure (Mediated final) t t) := by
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
      · exact targets t target (closure_trans rest initial)

-- Deletion preserves inclusion in the merged mediated relation and its closure.
/-- Every surviving witness is the same witness in the merged graph, with identical edge heights. -/
theorem deletion_mediated_inclusion {merged final : TimestampedGraph V}
    (retained : RetainedSubgraph merged final) :
    (∀ a b, Mediated final a b → Mediated merged a b) ∧
    (∀ a b, Closure (Mediated final) a b → Closure (Mediated merged) a b) := by
  have inclusion (a b : V) (arrow : Mediated final a b) : Mediated merged a b := by
    obtain ⟨path, length, directed, mono, simple⟩ := arrow
    obtain ⟨connects, rises⟩ := path_transport directed mono (fun e he =>
      ⟨retained.edges e (path_edges directed e he), (retained.height e (path_edges directed e he)).symm⟩)
    exact ⟨path, length, connects, rises, simple⟩
  exact ⟨inclusion, fun _ _ => closure_mono inclusion⟩

-- The pre-deletion target test is sufficient.
/-- If the merged closure has no target diagonal, deletion cannot leave a closure cycle. -/
theorem pre_deletion_target_test {old merged final : TimestampedGraph V} {B : Edge V → Prop}
    (merge : BatchMerge old merged B) (retained : RetainedSubgraph merged final)
    (dominance : Dominates old merged B) (oldAcyclic : ∀ x, ¬ Closure (Mediated old) x x)
    (test : ∀ t, Target B t → ¬ Closure (Mediated merged) t t) :
    ∀ x, ¬ Closure (Mediated final) x x :=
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
private theorem two_chord_no_forward {old merged : TimestampedGraph V} {v w u x : V}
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
theorem two_old_sinks_acyclic {old merged final : TimestampedGraph V} {v w u x : V}
    (distinct : FourDistinct v w u x) (noBypass : ¬ old.edges (v, x))
    (merge : BatchMerge old merged (TwoChords v w u x))
    (retained : RetainedSubgraph merged final)
    (dominance : Dominates old merged (TwoChords v w u x))
    (oldAcyclic : ∀ a, ¬ Closure (Mediated old) a a)
    (sinks : ∀ z, ¬ Mediated old v z ∧ ¬ Mediated old w z) :
    ∀ a, ¬ Closure (Mediated final) a a := by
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
  have noFromV (z : V) (walk : Closure (Mediated merged) v z) : False := by
    obtain ⟨_, chain⟩ := walk
    cases chain with
    | one edge => exact sinkV _ edge
    | cons edge _ => exact sinkV _ edge
  apply pre_deletion_target_test merge retained dominance oldAcyclic
  intro t target walk
  rcases targets target with rfl | rfl
  · exact noFromV _ walk
  · obtain ⟨_, chain⟩ := walk
    cases chain with
    | one edge => exact distinct.vw (intoV _ edge).symm
    | cons edge tail =>
      have eq := intoV _ edge
      have suffix : Closure (Mediated merged) v _ := ⟨_, eq ▸ tail⟩
      exact noFromV _ suffix

-- The graded first-tick inputs.
structure GradedFirstTick (old merged : TimestampedGraph V) (B : Edge V → Prop)
    (grade : V → Nat) (h : Nat) : Prop where
  oldEdge : ∀ a b, old.edges (a, b) → old.height (a, b) = h ∧ grade b = grade a + 1
  chord : ∀ u v, B (u, v) →
    merged.height (u, v) = h + 1 ∧ ∃ w, old.edges (v, w) ∧ old.edges (w, u)

-- Exact grading drop for every mediated pair in the merged snapshot.
/-- The only possible increasing witness uses exactly one old edge followed by one
return chord, so the total grading change is one up and two down. -/
theorem first_tick_pair_drops_one {old merged : TimestampedGraph V} {B : Edge V → Prop}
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
    (chain : Chain R m a b) : grade b + m = grade a := by
  induction chain with
  | one edge => exact drops _ _ edge
  | cons edge _ ih => have drop := drops _ _ edge; omega

-- Graded first-tick acyclicity before and after arbitrary deletion.
/-- Both relations drop the grading by one per witnessed step. A positive-length
chain has a positive grading loss, which excludes both closure diagonals. -/
theorem graded_first_tick_acyclic {old merged final : TimestampedGraph V} {B : Edge V → Prop}
    {grade : V → Nat} {h : Nat} (merge : BatchMerge old merged B)
    (graded : GradedFirstTick old merged B grade h)
    (retained : RetainedSubgraph merged final) :
    (∀ a b, Mediated final a b → grade b + 1 = grade a) ∧
    (∀ m a b, Chain (Mediated merged) m a b → grade b + m = grade a) ∧
    (∀ m a b, Chain (Mediated final) m a b → grade b + m = grade a) ∧
    (∀ a, ¬ Closure (Mediated merged) a a) ∧ (∀ a, ¬ Closure (Mediated final) a a) := by
  have mergedDrop (a b : V) := @first_tick_pair_drops_one V old merged B grade h merge graded a b
  have finalDrop (a b : V) (arrow : Mediated final a b) : grade b + 1 = grade a :=
    mergedDrop a b ((deletion_mediated_inclusion retained).1 a b arrow)
  have acyclic {R : V → V → Prop} (drops : ∀ a b, R a b → grade b + 1 = grade a)
      (a : V) (loop : Closure R a a) : False := by
    obtain ⟨m, chain⟩ := loop
    have positive := chain_positive chain
    have drop := graded_chain_drop drops chain
    omega
  exact ⟨finalDrop, fun _ _ _ => graded_chain_drop mergedDrop, fun _ _ _ => graded_chain_drop finalDrop,
    acyclic mergedDrop, acyclic finalDrop⟩

-- The comparison of bounded misses used in the assembly proof.
/-- An unbounded qualifying walk missed at cutoff L exists exactly when an unbounded
qualifying simple path is missed at the same cutoff. Each unbounded witness has finite length. -/
theorem reverse_witness_miss_equivalence [DecidableEq V] (G : TimestampedGraph V)
    (v u : V) (distinct : v ≠ u) (noBypass : ¬ G.edges (v, u)) (L h : Nat) :
    ((∃ bound path, IsReverseWalk G bound h v u path) ∧ ¬ (∃ path, IsReverseWalk G L h v u path)) ↔
    ((∃ bound path, IsReversePath G bound h v u path) ∧ ¬ (∃ path, IsReversePath G L h v u path)) := by
  have comparison (bound : Nat) := loop_erasure_reverse_witness G v u distinct noBypass bound h
  exact and_congr
    ⟨fun ⟨bound, witness⟩ => ⟨bound, (comparison bound).mp witness⟩,
      fun ⟨bound, witness⟩ => ⟨bound, (comparison bound).mpr witness⟩⟩
    (not_congr (comparison L))

#print axioms exact_poset_invariance
#print axioms loop_erasure_reverse_witness
#print axioms target_diagonal_equivalence
#print axioms two_old_sinks_acyclic
#print axioms graded_first_tick_acyclic

end BatchCausalAdmission
```

**Verification Summary:**

The machine-checked proofs establish exact poset invariance, loop erasure of reverse witnesses at a common horizon, target-diagonal equivalence, pre-deletion sufficiency, two-old-sinks acyclicity, and first-tick causality on graded graphs. Communication overhead and stochastic rollback costs remain outside this deterministic admission formalization. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the batch admission claims of **Causal Admission of Chord Batches** <Ref id="2.7.10" label="§2.7.10" />.

**In Plain English:**  
Section 2.7.10.2 formalizes the properties of the QBD type-theoretic regarding validation via lean 4 core.

---

### 2.7.13 Calculation: Verification of the Bounded Reverse-Path Guard {#2.7.13}

:::note[**Verification of Candidate Rejection by an Increasing Reverse Witness**]
:::

Verification of the frozen-snapshot guard (**Acyclic Effective Causality** <Ref id="2.7.1" label="§2.7.1" />) and its witness conditions (**Loop Erasure of Reverse Witnesses** <Ref id="2.7.7" label="§2.7.7" />) is based on the following protocols:

1.  **Equal Heights:** Test the return chord with a two-edge reverse path of equal heights.
2.  **Increasing Heights:** Raise the second path height and the candidate height, then repeat the check.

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

The guard admits the equal-height case and rejects the case with an increasing reverse witness below the candidate height.

**In Plain English:**  
Section 2.7.13 formalizes the properties of the QBD calculation regarding verification of the bounded reverse-path guard.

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

**In Plain English:**  
Section 2.7.14 formalizes the properties of the QBD calculation regarding target closure verification.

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

**In Plain English:**  
Section 2.7.15 formalizes the properties of the QBD calculation regarding first-tick grading verification.

---
