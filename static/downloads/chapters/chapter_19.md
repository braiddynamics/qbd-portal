# Chapter 19: Big Kindling (Inflation)

**Abstract**

Chapter 19 derives the thermalization, baryogenesis, and primordial element formation of the early universe from the topological kinetics of Quantum Braid Dynamics. As the primordial de Sitter expansion phase decelerates, kinetic graph update energy is released as topological thermal heat during reheating. The matter-antimatter asymmetry of the cosmos is derived directly from the chirality bias of trivalent braid swap transitions during geometrogenesis, resolving the mystery of baryogenesis without ad hoc CP-violating parameters. Tripartite braid generations produce exact hadron mass splittings from topological complexity differences. Finally, primordial light element abundances (Hydrogen, Deuterium, Helium-3, Helium-4, and Lithium-7) are calculated from discrete graph fusion kinetics, matching observational astrophysical constraints strictly from first principles.

---

---

# Chapter 19: Big Kindling (Inflation)

We confront the immediate problem of igniting physical geometry and spatial volume from a completely frozen, pre-geometric tree vacuum whose directed links already record causal ancestry yet enclose no spatial area. Stripping away smooth coordinate grids, background metric tensors, and external temporal flows leaves a raw relational graph where causal antecedence exists prior to any closed loop, measurable distance, or dynamical clock. Our inquiry demands a concrete microscopic transition capable of breaking this acyclic stasis without smuggling a pre-existing continuum spacetime into the initial state.

The usual description of inflation starts with a spatial metric and asks how its scale factor changes. Here the first question comes earlier. What can supply the reference volume against which we measure expansion? Assigning volume in proportion to directed **3-cycles** gives a zero denominator on the outward tree. Once a loop closes, further returns can both increase the volume and shorten the routes between distant branches. These effects enter the same measurement of physical separation.

We separate the parity-breaking tunneling event that creates the first directed **3-cycle** from the parallel rewrite that acts on the seeded graph. The first event supplies a positive reference volume. The second tests how rapidly a region can expand under local changes of connectivity. We follow the same pairs of vertices across the transition and compare successive gains using registered clock durations. This distinction between volume, separation and acceleration guides the subsequent analysis of regional uniformity, spectral tilt, curvature and reheating.

:::tip[Preconditions and Goals]
* Separate pre-geometric causal ancestry from the strictly increasing mediated order on directed tree vacua.
* Prove that a single parity-breaking return closes one directed loop while preserving effective causality.
* Determine the triangle bounds after a root seed and calculate causal survival by seed location.
* Link combinatorial loop growth to emergent spatial separations, metric scaling, and calibrated proper time.
* Establish the dynamical conditions governing continuum expansion, spectral tilt, flatness, and reheating.
:::

---

## 19.1 Primordial Ignition {#19.1}

The outward Bethe tree carries a causal history before it encloses any triangular area. Two descendants can share an ancestor even though neither belongs to a single directed loop. Every step away from the root alternates depth parity. A path of odd length therefore ends in the opposite parity class from its starting point. How can the first directed **3-cycle** appear on a substrate whose links forbid it?

Tunneling supplies a return between vertices of equal parity. Its orientation matters. A new link from grandparent to grandchild shortens an outward route, while the reverse link closes that route into a circuit. The circuit brings directed reachability back to the starting vertex. Whether it also carries effective influence back to that vertex depends on the order of the edge heights along its paths. This distinction lets us test the proposed ignition event directly.

The first ordinary rewrite poses a different problem. Many precursors can close during one tick, and the resulting paths can combine edges that pass their individual tests into a forbidden circuit. We first count opportunities for ignition and determine how often independent alignment marks select a single site. We then fix the location of the seed, enumerate the triangles that survive every deletion choice and calculate how the position of the seed affects the probability of passing the collective causal test.

---

### 19.1.1 Definition: Pre-Geometric Vacuum and Causal Ancestry {#19.1.1}

:::tip[**Pre-Geometric Vacuum ($G_{\mathrm{vac}}$) as the Causal Substrate of Primordial Ignition**]
:::

The **Pre-Geometric Vacuum and Causal Ancestry** consist of a finite rooted outward tree $G_{\mathrm{vac}}=(V,E_0,H_0)$ and the ancestry relation recorded by its directed paths (**Vacuum Topology** <Ref id="3.1.2" label="§3.1.2" />). The breadth-first fragment contains the first $N\ge5$ vertices of the trivalent tree, with labels starting at zero, root coordination $k=3$ and internal branching factor $b=2$. The root has children $1,2,3$. Vertex $i\ge1$ has children $2i+2,2i+3$ whenever their labels are less than $N$. A complete fragment includes every level through its terminal depth.

For depth $d(v)$, initial height $H_0$ and parity operator $\mathcal P$ on vertex basis vectors $e_v$, the conventions are

$$
d(0)=0,\qquad d(v)=d(u)+1\quad(u\to v\in E_0),\qquad
H_0(u,v)=0,\qquad \mathcal P e_v=(-1)^{d(v)}e_v.
$$

Each link records causal antecedence (**Axiom 1 Directed Causal Link** <Ref id="2.1.1" label="§2.1.1" />). The relation $xRy$ requires a simple path of at least **2** directed edges with strictly increasing heights (**Effective Influence** <Ref id="2.6.2" label="§2.6.2" />). Acyclic effective causality (AEC) means that $R^+$ is irreflexive. Equal initial heights exclude every witness for $R$ while preserving the ancestry recorded by the arrows.

Write $\mathcal C_3(G)$ for directed triangles modulo cyclic rotation, $C(G)=|\mathcal C_3(G)|$ and $\rho_3(G)=C(G)/N$. Every outward step raises depth by **1**, so a closed walk of length $m$ requires $d(v_0)=d(v_m)=d(v_0)+m$. Thus $m=0$ and

$$
\mathcal C_3(G_{\mathrm{vac}})=\varnothing,\qquad
C(G_{\mathrm{vac}})=0,\qquad \rho_3(G_{\mathrm{vac}})=0/N=0.
$$

The tree has a one-dimensional realization by line segments joined at vertices. No triangular area element exists in this realization. A curvature measurement requiring a closed triangular transport path has no such path on the tree. A metric transport observable defined on edges can still be meaningful. The dimension of an edge realization, a finite-scale diffusion estimate and the Hausdorff dimension of a scaling limit refer to different measurements.

A single tunneling return across an outward **2-path** supplies the input to the first ordinary rewrite. With $\xi$ denoting the frozen-input trial outcomes (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />), the order is

$$
G_{\mathrm{vac}}\xrightarrow{\text{tunneling}}G_{\mathrm{nuc}}
\xrightarrow{\mathcal U(\,\cdot\,,\xi)}G_1,\qquad
C(G_{\mathrm{nuc}})=1.
$$

### 19.1.1.1 Commentary: Ancestral Paths before Ignition {#19.1.1.1}

:::info[**Ancestral Order through Directed Tree Links**]
:::

The outward path from the root through vertex **1** to vertex **4** already records a causal order. Each link identifies a necessary antecedent of its target (**Axiom 1 Directed Causal Link** <Ref id="2.1.1" label="§2.1.1" />). The two links carry the same initial height. Their sequence therefore contributes no strictly increasing path to the mediated relation $R$ (**Effective Influence** <Ref id="2.6.2" label="§2.6.2" />). The common height records how the substrate is initialized without erasing the history carried by its arrows.

Keeping ancestral orientation distinct from mediated influence prevents a deep conceptual error when the first geometric loop closes. Realizing the edges as line segments gives a **1D** complex with no triangular area elements. A finite-scale diffusion estimate near **1** on a tree probes a separate property. Inserting a return edge from vertex **4** back to the root forms a closed spatial route while leaving both original outward links intact; ordinary directed reachability now circles back onto the root, whereas effective causality evaluates only simple paths with strictly ascending heights.

This dual architecture transforms the pre-geometric vacuum from a featureless mathematical void into a structured reservoir of latent relational order. Distant branches already descend from a common root and share the same interior branching rule before ignition begins, eliminating any need for a pre-existing coordinate manifold to organize the initial state. Once a symmetry-breaking return shatters the acyclic stasis, this same ancestral skeleton supplies both the precursor geometry for loop closure and the height baseline against which subsequent rewrite admissibility stands audited.

---

### 19.1.2 Theorem: Primordial Loop Nucleation and First Rewrite {#19.1.2}

:::info[**Triangle Population Bounds from a Single Admissible Seed**]
:::

Let $G_{\mathrm{vac}}$ admit a tunneling return of positive probability across an outward two-path. Then that return creates exactly one directed triangle and preserves AEC. In particular, for the height-one return $4\to0$ on a breadth-first fragment with $N\ge26$, every first rewrite of positive probability satisfies $N-18\le C(G_1)\le N-2$, and the AEC pass event has positive probability and imposes $C(G_1)\le N-4$ under the independent trials with $\mu>0$ and $\lambda\ge0$.

### 19.1.2.1 Commentary: Argument Outline {#19.1.2.1}

:::tip[**Structure of the Primordial Loop Nucleation and First Rewrite Argument via Parity, Packing and Causal Paths**]
:::

The proof proceeds by construction, separating single-return admissibility, the auxiliary alignment experiment and the frozen rewrite of a specified seed.

```text
• 19.1.2 Theorem Primordial Loop Nucleation and First Rewrite  [by construction]
│
├── 19.1.3 Lemma: Depth Parity and the Tunneling Operator
│   ├── 19.1.3.1 Proof: Depth Parity and the Tunneling Operator
│   └── 19.1.3.2 Commentary: Parity and the Choice of Endpoints
│
├── 19.1.4 Lemma: Causal Admissibility of a Single Closure
│   ├── 19.1.4.1 Proof: Causal Admissibility of a Single Closure
│   └── 19.1.4.2 Commentary: Spatial Circuits and Effective Order
│
├── 19.1.5 Lemma: Edge-Disjoint Precursor Packing
│   ├── 19.1.5.1 Proof: Edge-Disjoint Precursor Packing
│   └── 19.1.5.2 Commentary: Shared Edges and Shared Vertices
│
├── 19.1.6 Lemma: Onset under Independent Alignment Trials
│   ├── 19.1.6.1 Proof: Onset under Independent Alignment Trials
│   ├── 19.1.6.2 Calculation: Single and Multiple Closures at Onset
│   └── 19.1.6.3 Commentary: Site Selection at First Onset
│
├── 19.1.7 Lemma: First-Rewrite Triangle Count after a Root Seed
│   ├── 19.1.7.1 Proof: First-Rewrite Triangle Count after a Root Seed
│   └── 19.1.7.2 Commentary: Triangle Counts and Surface Incidence
│
├── 19.1.8 Lemma: First-Rewrite Acyclicity by Seed Location
│   ├── 19.1.8.1 Proof: First-Rewrite Acyclicity by Seed Location
│   ├── 19.1.8.2 Example: Root, Interior and Leaf Returns
│   └── 19.1.8.3 Commentary: Selection by the Batch Test
│
└── 19.1.9 Proof: Primordial Loop Nucleation and First Rewrite
    ├── 19.1.9.1 Example: First Rewrite on Twenty-Six Vertices
    ├── 19.1.9.2 Calculation: Loop Nucleation Current
    ├── 19.1.9.3 Calculation: Bipartite Parity Phase Transition
    └── 19.1.9.4 Diagram: Triad Alignment and Parity Breaking
```

---

### 19.1.3 Lemma: Depth Parity and the Tunneling Operator {#19.1.3}

:::info[**Parity Defect from a Single Return**]
:::

Let $A_{ij}=\mathbf 1_{\{i\to j\in E_0\}}$ and $T=e_u e_g^{\mathsf T}$ for a tree path $g\to b\to u$. Then the parity and trace identities are $\mathcal P A\mathcal P=-A$, $\mathcal P T\mathcal P=T$ and $\operatorname{tr}((A+tT)^3)=3t$ for every real $t$.

### 19.1.3.1 Proof: Depth Parity and the Tunneling Operator {#19.1.3.1}

:::tip[**Trace Evaluation via Parity Conjugation and Closed Walks**]
:::

**I. Depth Classes**

The two endpoints of a tree edge have depths $j,j+1$ for some $j$ (**Pre-Geometric Vacuum and Causal Ancestry** <Ref id="19.1.1" label="§19.1.1" />). The endpoints of the return have depths $j+2,j$.

**II. Signs of the Matrix Entries**

Write $p_x=(-1)^{d(x)}$ and $\mathcal P_{xz}=p_x\delta_{xz}$. For an arbitrary matrix $B$ the two Kronecker factors select a single summand.

$$
\begin{aligned}
(\mathcal P B\mathcal P)_{xy}
&=\sum_{z,w}\mathcal P_{xz}B_{zw}\mathcal P_{wy}\\
&=\sum_{z,w}p_x\delta_{xz}B_{zw}p_y\delta_{wy}
=p_xB_{xy}p_y=(-1)^{d(x)+d(y)}B_{xy}.
\end{aligned}
$$

Zero entries remain zero. On the two supports the signs are

$$
\begin{aligned}
A_{xy}=1&\implies d(y)=d(x)+1
\implies(-1)^{2d(x)+1}=-1
\implies \mathcal P A\mathcal P=-A,\\
T_{ug}=1&\implies d(u)=d(g)+2
\implies(-1)^{2d(g)+2}=1
\implies \mathcal P T\mathcal P=T.
\end{aligned}
$$

For $B=A+tT$ the parity defect is therefore

$$
\mathcal P B\mathcal P+B
=\mathcal P A\mathcal P+t\mathcal P T\mathcal P+A+tT
=-A+tT+A+tT=2tT.
$$

**III. Closed Walks of Length Three**

The tunneling operator inserts the return $u\to g$ (**Topological Tunneling** <Ref id="3.4.2" label="§3.4.2" />). Keeping the factors in their original order gives

$$
\begin{aligned}
B^3&=(A^2+t A T+t T A+t^2T^2)(A+tT)\\
&=A^3+t(A^2T+A T A+TA^2)+t^2(AT^2+T A T+T^2A)+t^3T^3.
\end{aligned}
$$

A nonzero diagonal term of $A^3$ would require $d(i)=d(i)+3$. Also $g\ne u$ and no tree edge connects levels two apart. Thus

$$
\begin{aligned}
\operatorname{tr}(A^3)&=\sum_i(A^3)_{ii}=\sum_i0=0,\\
T^2&=e_u(e_g^{\mathsf T}e_u)e_g^{\mathsf T}=\delta_{gu}T=0,\\
AT^2&=T^2A=T^3=0,\\
T A T&=e_u(e_g^{\mathsf T}Ae_u)e_g^{\mathsf T}=A_{gu}T=0.
\end{aligned}
$$

**IV. Trace and Multiplicity**

Since $\operatorname{tr}(XY)=\sum_{i,j}X_{ij}Y_{ji}=\operatorname{tr}(YX)$, all three linear terms have the same trace. The unique parent of $u$ is $b$, so

$$
\begin{aligned}
\operatorname{tr}(A T A)&=\operatorname{tr}(TA^2)=\operatorname{tr}(A^2T)
=\sum_{i,j}(A^2)_{ij}\delta_{ju}\delta_{ig}\\
&=(A^2)_{gu}=\sum_z A_{gz}A_{zu}=A_{gb}A_{bu}=1,\\
\operatorname{tr}(B^3)&=0+t(1+1+1)+t^2(0+0+0)+t^3\cdot0=3t.
\end{aligned}
$$

At $t=1$ its three contributions are rotations of one triangle. At $t=0$ the parity defect and the triangle count both vanish.

Q.E.D.

### 19.1.3.2 Commentary: Parity and the Choice of Endpoints {#19.1.3.2}

:::info[**Triangle Formation through the Choice of Endpoints**]
:::

Bipartite depth parity functions as a rigid topological selection rule across the unignited tree vacuum. Because every original link joins vertices in opposite parity classes, the outward adjacency matrix $A$ anticommutes with the parity operator $\mathcal{P}$, restricting all closed walks on the bare substrate to even lengths (**Depth Parity and the Tunneling Operator** <Ref id="19.1.3" label="§19.1.3" />). Introducing a same-partition perturbation $tT$ commutes with $\mathcal{P}$ and fractures this discrete symmetry, injecting a parity defect whose magnitude scales linearly with the tunneling weight $t$.

Parity violation alone does not guarantee the birth of spatial area; edge orientation determines whether a same-partition link generates a physical loop or merely accelerates outward flow. On the depth-**2** fragment, the root and vertex **4** both occupy the even parity class, so an outward chord from the root directly to vertex **4** produces the exact same parity defect while still driving every directed walk strictly deeper into the tree. Reversing that chord into a return from vertex **4** back to the root closes the unique outward **2-path** (**Topological Tunneling** <Ref id="3.4.2" label="§3.4.2" />), yielding three cyclic walk rotations in the cubic trace $\operatorname{tr}((A+tT)^3) = 3t$ that divide by **3** to register one geometric quantum.

The trace supplies a physical distinction between the two changes of connectivity. A shortcut can alter the distance between a pair of labels while leaving the assigned volume at zero. The return changes the volume as well. In the weighted calculation the trace records the strength of the new link, while in the unweighted graph the same calculation counts a single geometric quantum irrespective of which corner serves as the starting point.

---

### 19.1.4 Lemma: Causal Admissibility of a Single Closure {#19.1.4}

:::info[**Effective Acyclicity under Tunneling via a Single Return**]
:::

Let $G_{\mathrm{nuc}}$ consist of an outward tree and a single return $u\to g$ across $g\to b\to u$ with arbitrary edge heights. Then $R^+$ is irreflexive.

### 19.1.4.1 Proof: Causal Admissibility of a Single Closure {#19.1.4.1}

:::tip[**Exclusion of a Mediated Circuit via Three Height Inequalities**]
:::

**I. Witnesses of a Circuit**

If $vR^+v$, a finite chain of $R$-arrows begins and ends at $v$. Concatenating their witnessing paths gives a directed closed walk in the active graph (**Axiom 3 Acyclic Effective Causality** <Ref id="2.7.1" label="§2.7.1" />).

$$
vR^+v\implies v=v_0\,R\,v_1\,R\,\cdots\,R\,v_m=v
\implies x_0\to x_1\to\cdots\to x_L=x_0,\qquad L\ge2m>0.
$$

**II. Confinement to the Triangle**

Fix $e=(p,c)$ outside the two original triangle sides. Let $U$ consist of $c$ and all its descendants, $W=V\setminus U$. The unique tree path joining $g,b,u$ (**Pre-Geometric Vacuum and Causal Ancestry** <Ref id="19.1.1" label="§19.1.1" />) avoids $e$, so either all three belong to $U$ or all three belong to $W$. Only $c$ has a parent outside $U$ among its vertices. No outward child of a vertex in $U$ lies outside it. Adding $u\to g$ leaves both cut sets unchanged.

$$
E_{\mathrm{nuc}}\cap(W\times U)=\{e\},\qquad
E_{\mathrm{nuc}}\cap(U\times W)=\varnothing.
$$

For the concatenated walk, each entrance into $U$ increases its indicator by one and each exit decreases it by one. Writing $n_{WU},n_{UW}$ for the crossing counts,

$$
n_{WU}-n_{UW}=\sum_{j=0}^{L-1}
[\mathbf1_U(x_{j+1})-\mathbf1_U(x_j)]
=\mathbf1_U(x_L)-\mathbf1_U(x_0)=0.
$$

The empty exit set forces $n_{UW}=0$, hence $n_{WU}=0$. This excludes every exterior edge.

**III. Exhaustion of Mediated Paths**

A simple path on three vertices uses at most two edges, and mediation requires at least two. Write $x=H(g,b)$, $y=H(b,u)$ and $z=H(u,g)$. The three possible starting points give

$$
g\to b\to u:\ g\,R\,u\iff x<y,\qquad
b\to u\to g:\ b\,R\,g\iff y<z,\qquad
u\to g\to b:\ u\,R\,b\iff z<x.
$$

On the triangle $\Delta=\{g,b,u\}$ the possible arrows form a subset of $F$. The diagonal and the reversed pairs are excluded individually.

$$
\begin{aligned}
R\cap(\Delta\times\Delta)&\subseteq F=\{(g,u),(b,g),(u,b)\},\\
F\cap\{(g,g),(b,b),(u,u)\}&=\varnothing,\\
F\cap F^{-1}&=F\cap\{(u,g),(g,b),(b,u)\}=\varnothing.
\end{aligned}
$$

A shortest nonempty closed chain has no repeated interior vertex, since the portion between repetitions would be a shorter closed chain. Its length is at most three. The two empty intersections eliminate lengths one and two.

Each starting point has just one possible mediated successor. A return to any starting point requires all three arrows, hence $x<y<z<x$.

$$
g\,R\,u\,R\,b\,R\,g\implies (x<y)\land(z<x)\land(y<z)
\implies x<y<z<x.
$$

**IV. Exclusion of a Mediated Circuit**

Strict order excludes $x<x$. The active triangle preserves AEC for every height assignment, including $(0,0,1)$ where only $b\,R\,g$ holds inside the triangle.

Q.E.D.

### 19.1.4.2 Commentary: Spatial Circuits and Effective Order {#19.1.4.2}

:::info[**Effective Order from the Heights of Spatial Links**]
:::

A closed spatial route raises a precise causal question. Can effective influence travel back to its origin along the newly available paths? The active graph contains the directed **3-cycle** $g\to b\to u\to g$, but an effective arrow needs a simple path of at least **2** edges with strictly ascending heights (**Axiom 3 Acyclic Effective Causality** <Ref id="2.7.1" label="§2.7.1" />). A circuit confined to the triangle requires all three cyclic height comparisons to hold at once (**Causal Admissibility of a Single Closure** <Ref id="19.1.4" label="§19.1.4" />).

With canonical zero heights on the initial tree links and height **1** on the tunneling return, only the path from the middle vertex through the descendant to the grandparent rises monotonically, leaving the other two cyclic starts causally inert. Crucially, this causal shield depends on the cut structure of the surrounding tree: every external branch attaches through a single one-way bridge edge that a directed walk can cross outward but never traverse in reverse. Any hypothetical mediated circuit remains trapped inside the isolated triangle itself, guaranteeing admissibility across every conceivable assignment of pre-existing edge heights, including strictly ascending ancestral timestamps.

This height-independent protection marks the exact physical boundary between singular tunneling and collective rewriting. An isolated nucleation event never triggers a causal paradox on a tree vacuum, securing primordial ignition as an intrinsically self-consistent transition. Once a second return chord opens an alternate bridge across branch boundaries during subsequent parallel updates, this single-triangle confinement breaks down, and causal consistency shifts from an automatic topological invariant to an active dynamical constraint policing the evolving graph.

---

### 19.1.5 Lemma: Edge-Disjoint Precursor Packing {#19.1.5}

:::info[**Packing Bounds from Edge-Disjoint Precursor Families**]
:::

Let $M=N_{\text{active-precursors}}$ be the size of any inclusion-maximal edge-disjoint family of outward two-paths in the breadth-first fragment with $N\ge5$. Then there are $N-4$ two-paths and $\lceil(N-4)/5\rceil\le M\le\lfloor(N-1)/2\rfloor$.

### 19.1.5.1 Proof: Edge-Disjoint Precursor Packing {#19.1.5.1}

:::tip[**Path Counting via Grandchildren and Shared Edges**]
:::

**I. Terminal Vertices**

The root and its three children have no grandparent (**Pre-Geometric Vacuum and Causal Ancestry** <Ref id="19.1.1" label="§19.1.1" />). Each of the remaining $N-1-3=N-4$ vertices has one parent and that parent has one parent. Writing $p(v)$ for the parent, reading the two edges outward identifies one path per terminal vertex.

$$
\begin{aligned}
v&\longleftrightarrow (p(p(v)),p(v),v),\qquad d(v)\ge2,\\
|\mathcal P_2|&=|\{v\in V:d(v)\ge2\}|=N-|\{0,1,2,3\}|=N-4.
\end{aligned}
$$

**II. Edge Budget**

Each nonroot vertex has one incoming tree edge (**Path Uniqueness and Sparsity** <Ref id="3.1.8" label="§3.1.8" />). The family uses $2\cdot M$ distinct edges among $N-1$, so $M\le\lfloor(N-1)/2\rfloor$.

$$
\begin{aligned}
|E_0|&=\sum_{v\ne0}1=N-1,\\
2M&=\sum_{i=1}^M|E(P_i)|=\left|\bigsqcup_{i=1}^M E(P_i)\right|
\le |E_0|=N-1,\\
M&\le (N-1)/2\implies M\le\lfloor(N-1)/2\rfloor.
\end{aligned}
$$

**III. Coverage by a Maximal Family**

For $P=(g,b,u)$ let $e_1(P)=(g,b)$ and $e_2(P)=(b,u)$. Write $\mathrm{Ch}(v)$ for the children of $v$. Let $\mathcal N_{ij}$ contain the paths $Q$ whose edge $i$ equals edge $j$ of $P$. A shared edge has exactly these possible placements.

$$
\begin{aligned}
\mathcal N_{11}&=\{(g,b,x):x\in\mathrm{Ch}(b)\},&|\mathcal N_{11}|&\le2,\\
\mathcal N_{21}&=\{(x,g,b):x\to g\in E_0\},&|\mathcal N_{21}|&\le1,\\
\mathcal N_{12}&=\{(b,u,x):x\in\mathrm{Ch}(u)\},&|\mathcal N_{12}|&\le2,\\
\mathcal N_{22}&=\{(x,b,u):x\to b\in E_0\}=\{P\}& &\subseteq\mathcal N_{11}.
\end{aligned}
$$

The first three classes have first vertices $g$, the parent of $g$ if present, and $b$, respectively. Their distinct depths separate the classes. The fourth contributes no additional member.

$$
\begin{aligned}
\mathcal N(P)&=\{Q\in\mathcal P_2:E(Q)\cap E(P)\ne\varnothing\}
=\mathcal N_{11}\sqcup\mathcal N_{21}\sqcup\mathcal N_{12},\\
|\mathcal N(P)|&\le2+1+2=5.
\end{aligned}
$$

A path outside every neighborhood could be added to the packing. Maximality rules this out. Each path in the union contributes at least one unit to the sum of neighborhood sizes, including paths counted in several neighborhoods.

$$
N-4=|\mathcal P_2|
=\left|\bigcup_{i=1}^M\mathcal N(P_i)\right|
\le\sum_{i=1}^M|\mathcal N(P_i)|
\le\sum_{i=1}^M5=5M.
$$

**IV. Integral Bounds**

Division by five and rounding upward give $M\ge\lceil(N-4)/5\rceil$. The edge budget supplies the upper bound.

$$
M\in\mathbb Z,\qquad (N-4)/5\le M\le(N-1)/2
\implies\boxed{\left\lceil\frac{N-4}{5}\right\rceil\le M\le
\left\lfloor\frac{N-1}{2}\right\rfloor.}
$$

Q.E.D.

### 19.1.5.2 Commentary: Shared Edges and Shared Vertices {#19.1.5.2}

:::info[**Resource Constraints from Overlapping Precursor Paths**]
:::

Counting available nucleation channels on a finite Bethe fragment exposes a sharp distinction between naive local degree multiplication and true conflict-free packing. Every non-root vertex beyond the first shell terminates a unique outward **2-path**, giving $N - 4$ total precursors rather than an idealized bulk multiple that overlooks the extensive leaf boundary (**Edge-Disjoint Precursor Packing** <Ref id="19.1.5" label="§19.1.5" />). Enforcing edge-disjointness so simultaneous proposals never compete for the same underlying tree link traps every inclusion-maximal packing cleanly between $\lceil(N-4)/5\rceil$ and $\lfloor(N-1)/2\rfloor$, confirming that usable ignition capacity scales linearly with total vertex volume $N$.

The depth-**2** fragment illustrates how local tree branching tightens the abstract edge budget. Although **9** tree edges can accommodate up to **4** disjoint edge pairs in principle, the **6** grandchildren arrive in three sibling pairs that each share their root-to-child spoke; any maximal packing selects exactly **1** path from each branch, fixing the packing size at **3**. Moreover, edge-disjointness does not eliminate vertex overlap: all **3** selected precursors still pass through the common root, allowing a vertex-centered fluctuation to correlate their outcomes even when no edge is shared.

Distinguishing edge-disjoint geometry from statistical independence prevents unstated assumptions from entering the primordial nucleation current. Under a path-localized random marking law, the linear scaling of maximal packings ensures that ignition sites populate the vacuum extensively in proportion to the number of available paths at fixed marking probability. Simultaneously, tracking shared-vertex incidence pinpoints exactly where independence hypotheses enter before packing counts convert into a stochastic nucleation rate.

---

### 19.1.6 Lemma: Onset under Independent Alignment Trials {#19.1.6}

:::info[**Onset and Multiplicity from Independent Precursor Marks**]
:::

Let $M\ge1$ packed sites receive independent Bernoulli marks of probability $0<p=P_{\text{alignment}}<1$ across sites and rounds, with $K$ successes in one round and $Z=1-(1-p)^M$. Then the probability of onset within $m\ge1$ rounds is $1-(1-p)^{Mm}$ and the probability of a single success in the first nonempty round is $Mp(1-p)^{M-1}/Z$.

### 19.1.6.1 Proof: Onset under Independent Alignment Trials {#19.1.6.1}

:::tip[**Conditioning via the First Occupied Round**]
:::

**I. Auxiliary Alignment Space**

A packing supplies distinct sites (**Edge-Disjoint Precursor Packing** <Ref id="19.1.5" label="§19.1.5" />). Independence is an additional hypothesis. In the six-decision experiment (**Vacuum Permittivity ($\Lambda$)** <Ref id="5.2.3" label="§5.2.3" />), each of six fair bits must equal its prescribed value. The sample space has $2^6=64$ words and one match, so $p=(1/2)^6=1/64$. Prescribing only three bits leaves $2^{6-3}=8$ words, with probability $8/64=1/8$. The six-bit experiment specifies the remaining three decisions as well.

$$
\begin{aligned}
\Omega_6&=\{0,1\}^6,\quad |\Omega_6|=\prod_{j=1}^6 2=64,\\
\Pr(X=x)&=\prod_{j=1}^6\Pr(X_j=x_j)=(1/2)^6=1/64,\\
|\{X:X_1=x_1,X_2=x_2,X_3=x_3\}|&=1^3\,2^{6-3}=8,\quad 8/64=1/8.
\end{aligned}
$$

**II. Empty and Singleton Rounds**

Let $I_{ri}$ be the mark at site $i$ in round $r$, $K_r=\sum_{i=1}^M I_{ri}$ and $\tau=\min\{r\ge1:K_r>0\}$, with $\tau=\infty$ if the set is empty. Independence first across sites, then across rounds, gives

$$
\begin{aligned}
\Pr(K_r=0)&=\Pr\left(\bigcap_{i=1}^M\{I_{ri}=0\}\right)
=\prod_{i=1}^M(1-p)=(1-p)^M=1-Z,\\
\Pr(\tau\le m)&=1-\Pr\left(\bigcap_{r=1}^m\{K_r=0\}\right)
=1-\prod_{r=1}^m(1-p)^M=1-(1-p)^{Mm}.
\end{aligned}
$$

Distinct sole winners cannot occur together. Each winner fixes one mark and all other failures.

$$
\begin{aligned}
\{K_r=1\}&=\bigsqcup_{i=1}^M\left(\{I_{ri}=1\}\cap
\bigcap_{j\ne i}\{I_{rj}=0\}\right),\\
\Pr(K_r=1)&=\sum_{i=1}^M p\prod_{j\ne i}(1-p)
=\sum_{i=1}^M p(1-p)^{M-1}=Mp(1-p)^{M-1}.
\end{aligned}
$$

**III. First Nonempty Round**

Put $r=1-Z\in(0,1)$ and $S_m=\sum_{j=0}^{m-1}r^j$. The offset of one power leaves two boundary terms.

$$
\begin{aligned}
S_m-rS_m&=(1+r+\cdots+r^{m-1})-(r+\cdots+r^m)=1-r^m,\\
S_m&=\frac{1-r^m}{1-r}\longrightarrow\frac1Z,\qquad
\Pr(\tau>m)=r^m\longrightarrow0.
\end{aligned}
$$

Partitioning by the number of preceding empty rounds now gives

$$
\begin{aligned}
\Pr(K_\tau=1)&=\sum_{j=0}^{\infty}\Pr(\tau>j,\ K_{j+1}=1)\\
&=\sum_{j=0}^{\infty}(1-Z)^j M p(1-p)^{M-1}\\
&=Mp(1-p)^{M-1}\lim_{m\to\infty}S_m
=\frac{Mp(1-p)^{M-1}}{Z}.
\end{aligned}
$$

**IV. Current and Conditional Multiplicity**

For a generic round $K$, linearity and the empty versus occupied partition give

$$
\begin{aligned}
J_{\text{in}}&=\mathbb E K=\sum_{i=1}^M[0(1-p)+1p]=Mp,\\
\mathbb E K&=(1-Z)\mathbb E[K\mid K=0]+Z\mathbb E[K\mid K>0]\\
&=(1-Z)\cdot0+Z\mathbb E[K\mid K>0].
\end{aligned}
$$

For each $k\ge1$ the same first-round partition gives $\Pr(K_\tau=k)=\Pr(K=k)\sum_{j\ge0}r^j=\Pr(K=k)/Z$. Thus

$$
\mathbb E K_\tau=\mathbb E[K\mid K>0]=\frac{Mp}{Z},\qquad
\Pr(K_\tau\ge2)=1-\frac{Mp(1-p)^{M-1}}Z.
$$

Q.E.D.

### 19.1.6.2 Calculation: Single and Multiple Closures at Onset {#19.1.6.2}

:::note[**Enumeration of Occupied Rounds via Exact Binomial Weights**]
:::

Verification of the conditional multiplicities (**Onset under Independent Alignment Trials** <Ref id="19.1.6.1" label="§19.1.6.1" />) is based on the following protocols:

1.  **Weights:** The calculation assigns each count its binomial mass at $p=1/64$ (**Vacuum Permittivity ($\Lambda$)** <Ref id="5.2.3" label="§5.2.3" />).
2.  **Conditioning:** The sum over positive counts supplies the normalization.
3.  **Checks:** Exact rational arithmetic compares the onset probability and mean with the product formulas.

```python
# §19.1.6.2  -  First nonempty batch
from fractions import Fraction
from math import comb

p = Fraction(1, 64)
print("M  onset       single|onset  multiple|onset  mean|onset")
for m in (3, 6, 126):
    mass = [comb(m, k) * p**k * (1-p)**(m-k) for k in range(m+1)]
    onset = sum(mass[1:])
    mean = sum(k * w for k, w in enumerate(mass))
    assert onset == 1-(1-p)**m and mean == m*p
    conditional = [onset, mass[1]/onset, sum(mass[2:])/onset, mean/onset]
    print(m, *(f"{float(x):.9f}" for x in conditional))
```

**Simulation Results:**

```text
M  onset       single|onset  multiple|onset  mean|onset
3 0.046146393 0.984293627 0.015706373 1.015789039
6 0.090163296 0.961046439 0.038953561 1.039780089
126 0.862522220 0.318780841 0.681219159 2.282549891
```

**Conclusion:**
For $M=3$, the singleton numerator is $3\cdot63^2=11907$ and the onset numerator is $64^3-63^3=12097$ over the common denominator $64^3$. Their ratio $11907/12097$ agrees with the first row and verifies the conditional count calculation.

### 19.1.6.3 Commentary: Site Selection at First Onset {#19.1.6.3}

:::info[**Selection of the First Seed by Conditioning on Occupancy**]
:::

The probability of ignition in a round and the number of marks at onset answer different questions. The auxiliary six-decision experiment assigns $p=1/64$ to a specified pattern (**Vacuum Permittivity ($\Lambda$)** <Ref id="5.2.3" label="§5.2.3" />). Across $M$ independent sites, the chance of seeing a mark within $m$ rounds approaches unity as $Mm$ grows (**Onset under Independent Alignment Trials** <Ref id="19.1.6" label="§19.1.6" />). Conditioning on the first occupied round removes every empty outcome. The same factor $1/Z$ consequently raises both the probability of a mark at a given site and the expected total number of marks.

On small fragments such as the **10-vertex** tree ($M = 3$), the first occupied round is overwhelmingly a single nucleation event with a **98.4%** conditional singleton probability, making an isolated seed a natural portrait of onset. As the packing volume grows to macroscopic sizes, however, the singleton fraction $Mp(1-p)^{M-1}/Z$ collapses exponentially toward zero while simultaneous multi-site closures dominate the first occupied round. Even when a sole mark occurs, symmetry gives each packed site the same chance of winning, so the depth distribution still depends on the chosen packing.

Recognizing this divergence between global onset probability and single-seed selection keeps the architecture of primordial ignition mathematically transparent. The auxiliary alignment experiment demonstrates that a finite-permittivity vacuum cannot remain frozen indefinitely, without falsely asserting that distributed independent marking singles out one unique root seed at large volume. Conditioning the subsequent rewrite calculation on the canonical root return $4 \to 0$ therefore defines an explicit, reproducible microscopic benchmark rather than an unstated average over multi-seed onset ensembles.

---

### 19.1.7 Lemma: First-Rewrite Triangle Count after a Root Seed {#19.1.7}

:::info[**First-Rewrite Bounds from the Frozen Triangle Inventory**]
:::

Let $N\ge26$ and let $G_{\mathrm{nuc}}$ add only $4\to0$ at height one to the breadth-first fragment with initial heights zero. Then every positive-probability outcome of the first ordinary rewrite before batch conditioning satisfies $N-18\le C(G_1)\le N-2$.

### 19.1.7.1 Proof: First-Rewrite Triangle Count after a Root Seed {#19.1.7.1}

:::tip[**Enumeration of Protected Triangles by Path Stress**]
:::

**I. Frozen Incidences**

The initial triangle is $0\to1\to4\to0$ (**First Geometric Quantum** <Ref id="3.4.4" label="§3.4.4" />). The incidence $s(v)$ equals one on $\{0,1,4\}$ and zero elsewhere. A proposed addition across a path with vertex incidence sum $S$ has probability $e^{-\mu S}$. Only the initial triangle can select an edge for deletion (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />).

**II. Exhaustion of Addition Sites**

Write $p$ for the parent map. Each outward **2-path** ends at a unique label $4\le v<N$ and has the form $p^2(v)\to p(v)\to v$ (**Edge-Disjoint Precursor Packing** <Ref id="19.1.5" label="§19.1.5" />). Its endpoints differ by **2** levels, so there is no direct outward edge. Only $v=4$ already has a closing edge.

A path using the seed last must be $1\to4\to0$, already closed by $0\to1$. A path using it first is $4\to0\to i$ with $i\in\{1,2,3\}$. Only $1\to4$ exists. The other children of **4** lead deeper into the tree and cannot reach **2** or **3** in one step. Thus **0** is the unique intermediate vertex for the remaining two closures. The proposal sets are

$$
\begin{aligned}
A_{\mathrm{ord}}&=\{(v,p^2(v)):5\le v<N\}, &\Delta d&=-2,\\
A_{\mathrm{extra}}&=\{(2,4),(3,4)\}, &\Delta d&=2-1=1.
\end{aligned}
$$

For every old or proposed edge $x\to y$, the depth increment is **1** or $-2$. Hence

$$
d(y)-d(x)\equiv1\pmod3
\Longrightarrow d(x)-d(y)\equiv-1\equiv2\not\equiv1\pmod3.
$$

No reverse edge competes with a proposal. Only **0** has a positive incoming height, so every proposed edge has height $1+0=1$. Tested alone, an ordinary addition yields $p(v)\,R\,p^2(v)$ alongside $1\,R\,0$, both upward. Either extra addition yields the chain $1\,R\,0\,R\,4$ with no successor at **4**. All candidates therefore pass the individual tests.

**III. Stress Classes and Surviving Supports**

The root has children $\{1,2,3\}$. For $i>0$ the child set is $\operatorname{Ch}(i)=\{2i+2,2i+3\}\cap V$. Through label **25** this gives

$$
\begin{array}{c|cc cc cc c}
i&1&2&3&4&5&10&11\\ \hline
\operatorname{Ch}(i)&\{4,5\}&\{6,7\}&\{8,9\}&\{10,11\}&\{12,13\}&\{22,23\}&\{24,25\}
\end{array}
$$

Classify an outward path by its first seed vertex. Starting at **0** gives endpoints **4–9**, of which **4** already closes. Starting at **1** gives **10–13**, and starting at **4** gives **22–25**. A path entering **1** or **4** from above already appears in an earlier class. For instance $0\to1\to5$ has stress $1+1+0=2$, whereas $0\to2\to6$ has stress $1+0+0=1$. Including the paths that use the return itself gives the following inventory.

| Proposed edges | Count | $S$ | Seed edge needed for closure |
| --- | ---: | ---: | --- |
| $(5,0)$ | **1** | **2** | $0\to1$ |
| $(j,0)$ for $6\le j\le9$ | **4** | **1** | None |
| $(10,1),(11,1)$ | **2** | **2** | $1\to4$ |
| $(12,1),(13,1)$ | **2** | **1** | None |
| $(j,4)$ for $22\le j\le25$ | **4** | **1** | None |
| $(2,4),(3,4)$ | **2** | **2** | $4\to0$ |

Let $n_j$ count proposals of stress $j$. The last row adds **2** extra proposals. Removing only the stressed ordinary rows from the missing outward inventory gives

$$
\begin{aligned}
n_1&=4+2+4=10,\qquad n_2=1+2+2=5,\\
n_0&=(N-4)-1-(1+4+2+2+4)=N-18.
\end{aligned}
$$

Each zero-stress path closes with probability $e^0=1$. Its two old edges miss the seed and its new edge lies outside the deletion pool. Distinct terminal vertices therefore supply $N-18$ surviving triangles.

**IV. Upper Bound Including Mixed Paths**

Let $k_+$ and $k_-$ count steps of depth $+1$ and $-2$. Length and closure require

$$
k_++k_-=3,\quad k_+-2k_-=0
\ \Longrightarrow\ 3k_-=3
\ \Longrightarrow\ (k_+,k_-)=(2,1).
$$

Rotating the decreasing edge to the end leaves two consecutive forward steps. Two extra edges would require their common target **4** to belong to their source set $\{2,3\}$. With exactly one extra edge the possible closures are

$$
\begin{aligned}
0\to i\to4 &: \quad 4\to0,\quad i\in\{2,3\},\\
i\to4\to j &: \quad p^2(j)=p(4)=1\notin\{2,3\},\quad j\in\{10,11\}.
\end{aligned}
$$

The first row contributes at most two cycles. The second contributes none. Two ordinary forward steps determine a unique path for each terminal grandchild, hence at most $N-4$ further cycles including the seed.

$$
\boxed{N-18\le C(G_1)\le (N-4)+2=N-2.}
$$

Q.E.D.

### 19.1.7.2 Commentary: Triangle Counts and Surface Incidence {#19.1.7.2}

:::info[**Shared Triangle Supports in the First Rewrite**]
:::

A single root seed changes the stress of paths that meet its three vertices. Elsewhere the first ordinary rewrite acts on paths with no prior triangle incidence. Of the missing ordinary returns, only **13** have positive stress (**First-Rewrite Triangle Count after a Root Seed** <Ref id="19.1.7" label="§19.1.7" />). Every other outward **2-path** closes with certainty, and the deletion trial cannot touch its supporting edges. The jump from **1** directed triangle to at least $N-18$ in a single tick therefore needs no signal propagating outward from the root.

This rapid proliferation exposes a crucial structural distinction between the combinatorial cycle population governing rewrite stress and the stricter face-incidence limits of a discrete **2D** surface mesh. Already on fragments of **36 vertices** or more, the protected edge from vertex **7** to vertex **16** lies simultaneously inside **3** distinct compulsory triangles with cyclic orders $(2,7,16)$, $(7,16,34)$ and $(7,16,35)$, exceeding the two-face-per-edge ceiling of a manifold sheet (**Full Triangle Incidence Check** <Ref id="3.2.15" label="§3.2.15" />). Every active triangle nonetheless contributes to vertex stress at the next tick, establishing that the dynamical cycle population and a filtered manifold face count represent distinct physical observables.

A holographic interpretation consequently needs a rule for choosing a boundary. The same edge can participate in all three stress contributions even when a surface through it uses only two of the faces. How many vertices belong to that surface depends on the selection and on the region it encloses. A boundary fraction measured on a small fragment cannot determine the first-rewrite volume on larger fragments without this additional construction.

---

### 19.1.8 Lemma: First-Rewrite Acyclicity by Seed Location {#19.1.8}

:::info[**Causal Failure Probability by Seed Location**]
:::

Let $u\to g$ of height one close $g\to b\to u$ on a complete fragment with initial heights zero, $a$ other children of $g$ besides $b$, $c$ children of $u$, $\mu>0$, $\lambda\ge0$, $t=e^{-2\mu}$ and $q=\min\{1,(1+2\lambda)t/2\}$. Then the probability of AEC failure in the first independent rewrite is

$$
P_{\text{fail}}=[1-(1-t)^a][1-(1-t)^c]\left[1-\frac{2q}{3}(1-t)\right].
$$

### 19.1.8.1 Proof: First-Rewrite Acyclicity by Seed Location {#19.1.8.1}

:::tip[**Circuit Classification via Independent Witness Groups**]
:::

**I. Local Proposals**

The seed alone passes AEC (**Causal Admissibility of a Single Closure** <Ref id="19.1.4" label="§19.1.4" />). Write $s$ for a child of $g$ other than $b$, $v$ for a child of $u$ and $w$ for the sibling of $u$. The vertex $b$ is a nonroot parent and has two children. A path ending with the seed must be $b\to u\to g$ and already has its closing edge. A path starting with the seed is $u\to g\to b$ or $u\to g\to s$. Only the latter lacks its closing edge. All remaining paths are outward tree paths.

The paths $u\to g\to s$, $b\to u\to v$ and $g\to b\to w$ support the respective proposals $s\to u$, $v\to b$ and $w\to g$. Each has a unique middle vertex, since the tree parents are unique and only the seed leaves $u$ toward a shallower level. None has a direct bypass or an existing return. The depth residues exclude reciprocal conflicts (**First-Rewrite Triangle Count after a Root Seed** <Ref id="19.1.7" label="§19.1.7" />). Each triple contains exactly two of $g,b,u$, giving addition probability $e^{-\mu(1+1+0)}=t$. The sole deletion trial has stress $1+1+1-1=2$, giving $q$ (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />).

**II. All Possible Directions of Effective Influence**

The only positive incoming height on the frozen graph belongs to $g$ (**Creation Timestamp** <Ref id="1.4.4" label="§1.4.4" />). An addition starting there has height $1+1=2$ and must end at $h=p^2(g)$ if that ancestor exists. Every other addition has height $1+0=1$. Write $p$ for the parent map and $x$ for any grandchild returning to $g$, including $u$.

The alphabet of heights is contained in $\{0,1,2\}$. Choosing at least two different entries in increasing order leaves $\binom32+\binom33=3+1$ words. The corresponding paths have the following displacements.

$$
\begin{array}{c|l|r}
\text{heights}&\text{path type}&\Delta d\\ \hline
(0,1)&\text{tree, ordinary return (including seed)}&1-2=-1\\
(0,1)&g\to s\to u&1+1=2\\
(0,2)&p(g)\to g\to h&1-2=-1\\
(1,2)&x\to g\to h&-2-2=-4\\
(0,1,2)&p(x)\to x\to g\to h&1-2-2=-3
\end{array}
$$

Without $h$ the last three rows disappear. The table exhausts the possible predecessors of $g\to h$ because the only ways into $g$ are its tree edge and grandparent returns. Testing any one ordinary addition against the seed gives only upward arrows. Testing $s\to u$ gives $g\,R\,u$ but no arrow out of $u$. All local proposals thus pass individually.

**III. Necessary and Sufficient Circuit**

A shortest mediated circuit has no repeated interior vertex, since the segment between repetitions would be a shorter circuit. To have zero net displacement it must use the only downward arrow $g\,R\,u$ exactly once. If $n_j$ counts upward steps of size $j$, depth balance requires

$$
2=n_1+3n_3+4n_4,\qquad
3n_3\le2,\quad4n_4\le2
\ \Longrightarrow\ n_3=n_4=0,\quad n_1=2.
$$

A unit ascent goes to the immediate parent. The required path is therefore $u\,R\,p(u)=b$ followed by $b\,R\,p(b)=g$. Conversely these two arrows together with $g\,R\,u$ close a circuit.

**IV. Product of the Three Witness Probabilities**

Write $X_{ij}$ for acceptance of $i\to j$ and $F$ for the deleted edge or the empty choice. For $g\,R\,u$ the paths $g\to s\to u$ start outside the seed. The same holds for $u\to v\to b$ witnessing $u\,R\,b$. Each family fails precisely when all its proposals fail, so

$$
\begin{aligned}
E_1&=\{g\,R\,u\}=\bigcup_s X_{su},&
\Pr(E_1)&=1-\prod_s(1-t)=1-(1-t)^a,\\
E_2&=\{u\,R\,b\}=\bigcup_v X_{vb},&
\Pr(E_2)&=1-\prod_v(1-t)=1-(1-t)^c.
\end{aligned}
$$

The two children of $b$ give the paths $b\to u\to g$ and $b\to w\to g$. The first is lost if either of its sides is cut. The second survives precisely when $w\to g$ is accepted. Since the cut and that proposal are independent,

$$
\begin{aligned}
E_3&=\{b\,R\,g\}=\{F\notin\{(b,u),(u,g)\}\}\cup X_{wg},\\
\Pr(E_3)&=1-\Pr(F\in\{(b,u),(u,g)\})\Pr(X_{wg}^c)\\
&=1-(q/3+q/3)(1-t)=1-\frac{2q}{3}(1-t).
\end{aligned}
$$

The first two groups use disjoint proposal variables. The third uses only the deletion choice and the sibling return. Independence on the frozen graph therefore gives

$$
\Pr(g\,R\,u,\ u\,R\,b,\ b\,R\,g)
=\bigl[1-(1-t)^a\bigr]\bigl[1-(1-t)^c\bigr]
\bigl[1-(2q/3)(1-t)\bigr].
$$

This is the probability of failure before any selection on the final graph.

Q.E.D.

### 19.1.8.2 Example: Root, Interior and Leaf Returns {#19.1.8.2}

:::tip[**Evaluation of the Three Witness Factors by Seed Location**]
:::

**I. Common Trial Parameters**

On the complete tree the two local trial probabilities (**First-Rewrite Acyclicity by Seed Location** <Ref id="19.1.8" label="§19.1.8" />) depend on $\mu$ and $\lambda$. Retaining full precision until the final rounding gives

$$
\begin{aligned}
\sqrt{2\pi}&\approx\sqrt{6.28318531}\approx2.50662827,\\
\mu&=1/\sqrt{2\pi}\approx0.39894228,\qquad 2\mu\approx0.79788456,\\
\lambda&=e-1\approx1.71828183,\qquad 1+2\lambda=2e-1\approx4.43656366,\\
t&=e^{-2\mu}\approx e^{-0.79788456}\approx0.45028050,\\
q&=\min\{1,(1+2\lambda)t/2\}
\approx\min\{1,2.21828183(0.45028050)\}\approx0.99884905.
\end{aligned}
$$

**II. Two Nonleaf Returns**

On a tree of depth **4**, the seed $4\to0$ has alternative children $\{2,3\}$ at the root and children $\{10,11\}$ at **4**, so $(a,c)=(2,2)$. For $10\to1$, the path $1\to4\to10$ leaves only **5** as an alternative at **1**, while **10** has children $\{22,23\}$. Now $(a,c)=(1,2)$.

Both cases use the probability $B$ that at least one of **2** proposals succeeds and the probability $D$ that a parent witness survives. Thus

$$
\begin{aligned}
1-t&\approx0.54971950,\qquad 2q/3\approx2(0.99884905)/3\approx0.66589936,\\
B&=1-(1-t)^2\approx1-0.54971950^2\approx0.69780847,\\
D&=1-(2q/3)(1-t)\approx1-0.66589936(0.54971950)\approx0.63394213.
\end{aligned}
$$

The single alternative contributes $1-(1-t)=t$. The respective failure probabilities are

$$
\begin{aligned}
P_{4\to0}&=B^2D\approx0.69780847^2(0.63394213)\approx0.308690,\\
P_{10\to1}&=t B D\approx0.45028050(0.69780847)(0.63394213)\approx0.199191.
\end{aligned}
$$

**III. Leaf Boundary**

On the depth-**2** tree the return $4\to0$ still has alternatives $2,3$, but vertex **4** has no children. The second factor is $1-(1-t)^0=1-1=0$. Without a witness for $4\,R\,1$, the batch failure probability is zero.

### 19.1.8.3 Commentary: Selection by the Batch Test {#19.1.8.3}

:::info[**Dependence between Proposals through the Batch Test**]
:::

Comparing individual proposal legality against post-merge batch admissibility illuminates one of the most subtle constraints in discrete causal dynamics. On the frozen seeded snapshot, the three witness families governing the downward arrow $g\,R\,u$, the upward return $u\,R\,b$, and the parent link $b\,R\,g$ draw from strictly disjoint stochastic trials (**First-Rewrite Acyclicity by Seed Location** <Ref id="19.1.8" label="§19.1.8" />). Yet because a parallel merge overlays independently accepted chords onto the same active graph, locally legal moves still interlock into a forbidden mediated circuit whenever all three witness channels fire simultaneously.

The exact failure formula reveals how strongly global causal admissibility depends on local topological environment. At the parameters of the worked example, a root seed faces **2** alternative branch spokes and **2** descendant children, producing a **30.9%** first-rewrite failure probability; a deeper interior seed loses **1** sibling spoke and drops to **19.9%**; a leaf-boundary seed lacks any descendant children to carry the $u\,R\,b$ witness and passes batch causality with certainty. Moreover, restricting observation to causally admissible realizations induces non-trivial statistical dependence among previously independent proposals: whenever both upward witnesses survive, passing graphs systematically exclude the downward cross-branch chords, tightening the root-seeded triangle ceiling from $N - 2$ to $N - 4$.

Treating batch-causality failure as an explicit probability mass rather than silently patching failed graphs preserves the mathematical integrity of the microscopic kernel. Discarding an inadmissible history, resampling an entire tick, and selectively pruning conflicting edges define genuinely distinct stochastic processes with different observables and transition statistics. Isolating the exact pass probability while proving that the deterministic count bounds hold across every admissible realization cleanly separates the raw combinatorial output of parallel rewriting from any subsequent causal selection or repair rule.

---

### 19.1.9 Proof: Primordial Loop Nucleation and First Rewrite {#19.1.9}

:::tip[**First-Rewrite Bounds via a Single Seed and Its Witnesses**]
:::

**I. Available Tunneling Sites**

Each maximal packing has size at least $\lceil(N-4)/5\rceil\ge1$ (**Edge-Disjoint Precursor Packing** <Ref id="19.1.5" label="§19.1.5" />). A return across the selected path contributes three rotations to the cubic trace (**Depth Parity and the Tunneling Operator** <Ref id="19.1.3" label="§19.1.3" />). Division by three gives $C(G_{\mathrm{nuc}})=3/3=1$. The return preserves effective acyclicity (**Causal Admissibility of a Single Closure** <Ref id="19.1.4" label="§19.1.4" />). A positive transition weight on that return therefore gives a positive probability of admissible nucleation.

**II. Probability of Selecting a Seed**

Under independent marking (**Onset under Independent Alignment Trials** <Ref id="19.1.6" label="§19.1.6" />), a specified site alone succeeds with probability $p(1-p)^{M-1}>0$. For a specified root path, a packing containing that path exists. Starting with the path, each addition of a disjoint path consumes two unused edges. After at most $\lfloor(N-1)/2\rfloor-1$ additions the process terminates with a maximal family. An outcome with several marks requires a separate selection rule to identify one seed. The following count conditions on the single return $4\to0$.

Write $U_k$ for the union of edges after $k$ choices. The prescribed path gives $|U_1|=2$. If $|U_k|=2k$ and a further path $P$ is available, then

$$
|U_{k+1}|=|U_k|+|E(P)|-|U_k\cap E(P)|=2k+2-0=2(k+1)\le N-1.
$$

Thus every stage uses twice as many edges as paths. Once no disjoint path remains, maximality holds by definition.

**III. Count and Batch Test**

For $N\ge26$ the protected triangles and the maximum inventory give $N-18\le C(G_1)\le N-2$ (**First-Rewrite Triangle Count after a Root Seed** <Ref id="19.1.7" label="§19.1.7" />). The local families for this seed are $\{2,3\}$, $\{10,11\}$ and the sibling $\{5\}$. On a partial final level, omitted deeper vertices supply only ordinary upward arrows. The three witness sets (**First-Rewrite Acyclicity by Seed Location** <Ref id="19.1.8" label="§19.1.8" />) are unchanged since all labels through **11** are present. Hence the failure formula applies with $a=c=2$.

**IV. Positive Probability of a Passing Rewrite**

If neither special proposal succeeds, no downward arrow remains and every mediated arrow goes upward. The two trials are independent on the frozen graph, so

$$
X_{24}^c\cap X_{34}^c\subseteq\{\mathrm{AEC}\},\qquad
\Pr(\mathrm{AEC}\mid G_{\mathrm{nuc}})\ge(1-t)(1-t)=(1-e^{-2\mu})^2>0.
$$

Here $\mu>0$ ensures $t<1$. Conditioning on this positive-probability event preserves both deterministic bounds.

**V. Upper Bound under Effective Acyclicity**

A passing graph lacks at least one of the arrows $0\,R\,4$, $4\,R\,1$ and $1\,R\,0$. In each case two distinct triangles from the full inventory are absent.

| Missing arrow | Absent witnesses | Excluded triangles in cyclic order |
| --- | --- | --- |
| $0\,R\,4$ | $0\to2\to4$ and $0\to3\to4$ | $(0,2,4)$ and $(0,3,4)$ |
| $4\,R\,1$ | $4\to10\to1$ and $4\to11\to1$ | $(1,4,10)$ and $(1,4,11)$ |
| $1\,R\,0$ | $1\to4\to0$ and $1\to5\to0$ | $(0,1,4)$ and $(0,1,5)$ |

Each listed witness has heights $(0,1)$ whenever its edges are present. Its absence removes at least one edge of the corresponding triangle. Even if several arrows are absent, one row suffices to subtract two triangles from the upper inventory. Thus $(N-2)-2=N-4$.

**VI. First Population**

Tunneling produces one triangle. The first ordinary rewrite of the specified root seed has a nonempty admissible set of outcomes, each at the same ambient population $N$ and satisfying

$$
\boxed{N-18\le C(G_1)\le N-4\quad\text{on the AEC pass event}.}
$$

Q.E.D.

### 19.1.9.1 Example: First Rewrite on Twenty-Six Vertices {#19.1.9.1}

:::tip[**Enumeration of the Smallest Fragment with All Stressed Paths**]
:::

**I. Breadth-First Inventory**

For $N=26$, levels zero through four have $1,3,6,12,4$ vertices, since the last level contains $22,23,24,25$. The vertices at depths two through four terminate $6+12+4=22$ paths. The seed $4\to0$ leaves $22-1=21$ missing ordinary returns (**First-Rewrite Triangle Count after a Root Seed** <Ref id="19.1.7" label="§19.1.7" />).

**II. A Passing Lower Endpoint**

The thirteen stressed ordinary returns start at $5,\ldots,13$ and $22,\ldots,25$, giving $9+4=13$. The eight remaining sources $14,\ldots,21$ form four sibling pairs. Their parents are $6,7,8,9$, with respective grandparents $2,2,3,3$. The forced returns are

$$
14,15,16,17\ \to 2,\qquad 18,19,20,21\ \to 3.
$$

If all fifteen positive-stress proposals fail and the cut removes $4\to0$, only these eight triangles survive. Each resulting mediated arrow goes upward. With ten stress-one and five stress-two trials, the probability of this outcome is $(1-e^{-\mu})^{10}(1-e^{-2\mu})^5 q/3>0$.

**III. The Upper Endpoint and the Batch Test**

With every proposal accepted and no cut, the **22** ordinary triangles and two extra triangles give $22+2=24$. This realization has positive probability when $q<1$. The paths $0\to2\to4$, $4\to10\to1$ and $1\to4\to0$ have heights $(0,1)$, giving $0\,R\,4\,R\,1\,R\,0$. This graph attains the raw upper endpoint and fails the admissibility check (**First-Rewrite Acyclicity by Seed Location** <Ref id="19.1.8" label="§19.1.8" />).

**IV. Largest Passing Count**

The passing bound gives $26-4=22$ (**Primordial Loop Nucleation and First Rewrite** <Ref id="19.1.9" label="§19.1.9" />). For $q<1$, the event retaining the seed, accepting every ordinary return and rejecting both special edges has probability

$$
(1-q)(e^{-\mu})^{10}(e^{-2\mu})^3(1-e^{-2\mu})^2>0.
$$

The three stress-two ordinary returns are $5\to0$, $10\to1$ and $11\to1$. The two rejected edges are $2\to4$ and $3\to4$. Every mediated arrow points toward the root. The count is $24-2=22$, attaining the passing bound.

At $\mu=1/\sqrt{2\pi}$ and $\lambda=e-1$ the single-stress acceptance is $z=\exp(-0.39894228\ldots)\approx0.6710294318$, $t=z^2\approx0.4502804983$ and $1-q\approx1-0.99884904714=0.00115095286$. The probabilities of the three specified realizations, before conditioning on the batch test, are

$$
\begin{aligned}
P_{\mathrm{low}}&=(1-z)^{10}(1-t)^5q/3
\simeq 0.3289705682^{10}\cdot 0.5497195017^5\cdot 0.3329496824\simeq 2.4812\times10^{-7},\\
P_{\mathrm{full}}&=z^{10}t^5(1-q)
\simeq 0.6710294318^{10}\cdot 0.4502804983^5\cdot 0.00115095286\simeq 3.9436\times10^{-7},\\
P_{\mathrm{pass,max}}&=z^{10}t^3(1-t)^2(1-q)
\simeq (0.6710294318)^{10}(0.4502804983)^3(0.5497195017)^2(0.00115095286)\simeq 5.8777\times10^{-7}.
\end{aligned}
$$

### 19.1.9.2 Calculation: Loop Nucleation Current {#19.1.9.2}

:::note[**Measurement of Loop Nucleation Current via Independent Marks**]
:::

Numerical verification of the packed alignment current (**Primordial Loop Nucleation and First Rewrite** <Ref id="19.1.9" label="§19.1.9" />) is based on the following protocols:

1.  **Packing:** The algorithm enumerates outward two-paths and greedily retains paths with unused edges (**Edge-Disjoint Precursor Packing** <Ref id="19.1.5" label="§19.1.5" />).
2.  **Sampling:** The first model restricts edges to tree neighbors. The second samples the number of independent marks with probability $1/64$ per packed path.
3.  **Comparison:** The table compares the sample mean over 2000 marked rounds with the expected count $M/64$.

```python
# §19.1.9.2  -  Spontaneous Loop Nucleation

import random
import numpy as np
import pandas as pd
import networkx as nx

# --- Standalone Graph Setup & Invariant Generators ---

def build_directed_bethe_fragment(depth, k=3):
    """
    Constructs a directed regular Bethe lattice fragment.
    Edges point from root (layer 0) to leaves (future).
    Enforces a strict bipartite partitioning based on layer parity.
    """
    G = nx.DiGraph()
    root = 0
    G.add_node(root, layer=0, partition="A")

    current_layer = [root]
    next_node_id = 1

    for d in range(depth):
        next_layer = []
        partition_name = "B" if (d + 1) % 2 == 1 else "A"

        for parent in current_layer:
            # Root splits into k, others split into k-1 (one parent, k-1 children)
            num_children = k if parent == root else k - 1

            for _ in range(num_children):
                child = next_node_id
                G.add_node(child, layer=d+1, partition=partition_name)
                G.add_edge(parent, child)

                next_layer.append(child)
                next_node_id += 1
        current_layer = next_layer

    return G

def find_all_2_paths(G):
    """Finds all unique directed 2-paths u -> v -> w in the DiGraph."""
    paths = []
    for u in G.nodes():
        for v in list(G.successors(u)):
            for w in list(G.successors(v)):
                if w != u:  # Avoid trivial 2-cycles
                    paths.append((u, v, w))
    return paths

def greedy_edge_disjoint_paths(paths):
    """Finds a maximal set of edge-disjoint 2-paths to audit packing constraints."""
    independent_set = []
    used_edges = set()
    for u, v, w in paths:
        e1 = (u, v)
        e2 = (v, w)
        if e1 not in used_edges and e2 not in used_edges:
            independent_set.append((u, v, w))
            used_edges.add(e1)
            used_edges.add(e2)
    return independent_set

def count_directed_3_cycles_fast(G):
    """Optimized O(N) directed 3-cycle counter for low out-degree graphs."""
    count = 0
    for u in G.nodes():
        for v in G.successors(u):
            if v == u: continue
            for w in G.successors(v):
                if w == v or w == u: continue
                if G.has_edge(w, u):
                    count += 1
    return count // 3

# --- Stochastic Alignment Simulations ---

def simulate_bipartite_stasis(G, trials=100):
    """
    Model 1: Bipartite Stasis.
    Out-degree slots are re-assigned strictly within opposite-partition neighbors.
    Enforces horizon leaf damping to preserve bipartite metrics.
    """
    nodes = list(G.nodes())
    undirected_G = G.to_undirected()

    cycles_closed = []
    for _ in range(trials):
        G_trial = nx.DiGraph()
        G_trial.add_nodes_from(nodes)
        for u in nodes:
            candidates = list(undirected_G.neighbors(u))
            if len(candidates) >= 2:
                targets = random.sample(candidates, 2)
            else:
                # Horizon Leaf Damping: boundary nodes do not introduce non-local edges
                targets = candidates
            for v in targets:
                G_trial.add_edge(u, v)
        cycles_closed.append(count_directed_3_cycles_fast(G_trial))
    return np.mean(cycles_closed), np.std(cycles_closed)

def simulate_symmetry_breaking(G, edge_disj, p_align=2**-6, trials=2000):
    """Sample independent marks on a packing, without selecting a seed location."""
    n_precursors = len(edge_disj)
    cycles_closed = np.random.binomial(n_precursors, p_align, size=trials)
    return float(np.mean(cycles_closed)), float(np.std(cycles_closed))

def run_ignition():
    random.seed(42)
    np.random.seed(42)
    # Sweep depths 2 to 7 to verify scaling parameters
    depths = [2, 3, 4, 5, 6, 7]
    p_align = 2.0 ** -6

    print("-" * 72)
    print("§19.1.9.2 Spontaneous Loop Nucleation")
    print("Pre-Geometric Bipartite Stasis vs. Symmetry-Breaking Tunneling")
    print("-" * 72)

    results = []
    for d in depths:
        # Generate self-contained directed Bethe lattice fragment
        G_vacuum = build_directed_bethe_fragment(depth=d, k=3)
        N = G_vacuum.number_of_nodes()

        # Verify 3-cycles is exactly 0 in the pre-ignition vacuum
        initial_cycles = count_directed_3_cycles_fast(G_vacuum)
        assert initial_cycles == 0, f"Error: ZPI vacuum contains {initial_cycles} initial cycles!"

        paths = find_all_2_paths(G_vacuum)
        edge_disj = greedy_edge_disjoint_paths(paths)
        n_active = len(edge_disj)

        assert len(paths) == N - 4 and 5*n_active >= len(paths)
        assert 2*n_active <= N - 1
        m1_mean, m1_std = simulate_bipartite_stasis(G_vacuum, trials=100)
        m2_mean, m2_std = simulate_symmetry_breaking(G_vacuum, edge_disj, p_align=p_align, trials=2000)

        theoretical_current = n_active * p_align

        results.append({
            "Depth": d,
            "N": N,
            "Total 2-Paths": len(paths),
            "Active Precursors": n_active,
            "Model 1 (Stasis)": f"{m1_mean:.4f} +/- {m1_std:.3f}",
            "Model 2 (Tunnel)": f"{m2_mean:.4f} +/- {m2_std:.3f}",
            "Theory (N_act/64)": f"{theoretical_current:.4f}"
        })

    df = pd.DataFrame(results)
    print(df.to_markdown(index=False, tablefmt="github"))
    print("-" * 72)

if __name__ == "__main__":
    run_ignition()
```

**Simulation Results:**

```text
------------------------------------------------------------------------
§19.1.9.2 Spontaneous Loop Nucleation
Pre-Geometric Bipartite Stasis vs. Symmetry-Breaking Tunneling
------------------------------------------------------------------------
|   Depth |   N |   Total 2-Paths |   Active Precursors | Model 1 (Stasis)   | Model 2 (Tunnel)   |   Theory (N_act/64) |
|---------|-----|-----------------|---------------------|--------------------|--------------------|---------------------|
|       2 |  10 |               6 |                   3 | 0.0000 +/- 0.000   | 0.0495 +/- 0.221   |              0.0469 |
|       3 |  22 |              18 |                   6 | 0.0000 +/- 0.000   | 0.0855 +/- 0.290   |              0.0938 |
|       4 |  46 |              42 |                  15 | 0.0000 +/- 0.000   | 0.2300 +/- 0.474   |              0.2344 |
|       5 |  94 |              90 |                  30 | 0.0000 +/- 0.000   | 0.4370 +/- 0.665   |              0.4688 |
|       6 | 190 |             186 |                  63 | 0.0000 +/- 0.000   | 0.9520 +/- 0.943   |              0.9844 |
|       7 | 382 |             378 |                 126 | 0.0000 +/- 0.000   | 1.9980 +/- 1.402   |              1.9688 |
------------------------------------------------------------------------
```

**Conclusion:**
At depth **7** the packing contains **126** sites. The mean of **1.9980** marks per round differs from $126/64=1.96875$ by **0.02925**. The neighbor-only count remains zero at every depth. The comparison confirms the expected current under the specified marking law.

### 19.1.9.3 Calculation: Bipartite Parity Phase Transition {#19.1.9.3}

:::note[**Evaluation of the Parity Defect via a Weighted Edge**]
:::

Numerical verification of the parity defect (**Depth Parity and the Tunneling Operator** <Ref id="19.1.3.1" label="§19.1.3.1" />) is based on the following protocols:

1.  **Substrate:** The depth-five fragment (**Pre-Geometric Vacuum and Causal Ancestry** <Ref id="19.1.1" label="§19.1.1" />) has $1+3(1+2+4+8+16)=94$ vertices. Removing the root and its children leaves $94-4=90$ possible grandparent closures, represented by $T$.
2.  **Weighted trace:** For $w=k/10$, integer arithmetic uses $B=10A+kT$. Each closure preserves parity and contributes $2\cdot k$ to the entrywise defect. Each closed triple needs one closure and two outward steps, with three starting points. Thus $\operatorname{tr}(B^3)=90\cdot3\cdot10^2 k$.
3.  **Opening trials:** At each weight the same 2,000 samples of 90 independent uniform digits mark a closure when its digit is below $k$. Each marked edge closes one cycle. This experiment tests parity without imposing a packing or batch filter.

```python
# §19.1.9.3  -  Exact weighted trace and independent opening trials
import numpy as np

n = 1 + 3 * (2**5 - 1)
A = np.zeros((n, n), dtype=np.int64)
T = np.zeros_like(A)
sign = np.ones(n, dtype=np.int64)
parent = [0] * n
for v in range(1, n):
    u = parent[v] = max(0, (v - 2) // 2)
    A[u, v] = 1
    sign[v] = -sign[u]
    if v >= 4:
        T[v, parent[u]] = 1

rng = np.random.default_rng(190193)
draws = rng.integers(10, size=(2000, n - 4))
print("weight  defect  trace  cycles  sample mean  empty trials")
for k in range(11):
    B = 10 * A + k * T
    defect = np.abs(sign[:, None] * B * sign + B).sum()
    trace = np.trace(B @ B @ B)
    counts = (draws < k).sum(axis=1)
    assert defect == 2 * k * (n - 4)
    assert trace == 300 * k * (n - 4)
    print(f"{k/10:6.1f} {defect/10:7.1f} {trace/1000:6.1f} {trace/3000:7.1f}"
          f" {counts.mean():12.4f} {(counts == 0).sum():13d}")
```

**Simulation Results:**

```text
weight  defect  trace  cycles  sample mean  empty trials
   0.0     0.0    0.0     0.0       0.0000          2000
   0.1    18.0   27.0     9.0       8.9750             0
   0.2    36.0   54.0    18.0      18.0365             0
   0.3    54.0   81.0    27.0      27.0295             0
   0.4    72.0  108.0    36.0      36.0190             0
   0.5    90.0  135.0    45.0      45.0240             0
   0.6   108.0  162.0    54.0      53.9985             0
   0.7   126.0  189.0    63.0      63.0480             0
   0.8   144.0  216.0    72.0      72.0545             0
   0.9   162.0  243.0    81.0      80.9660             0
   1.0   180.0  270.0    90.0      90.0000             0
```

**Conclusion:**
The expected count is $90\cdot w$ and the probability of no opening is $(1-w)^{90}$. At $w=0.1$ the mean is $90(0.1)=9$, while the expected number of empty samples is $2000(0.9)^{90}\simeq2000(0.00007618)=0.15236$. The exact symmetry changes at the first opening. The mean count varies continuously, so the finite experiment establishes no thermodynamic singularity.

### 19.1.9.4 Diagram: Triad Alignment and Parity Breaking {#19.1.9.4}

:::note[**Change in Depth Parity through a Height-One Return**]
:::

```text
Tree path                      Tunneling output
even        odd        even    even        odd        even
  0 --0----> 1 --0----> 4        0 --0----> 1 --0----> 4
                                 ^                     |
                                 +---------1-----------+

                     Vacuum                 Seed
Edges (01,14,40)     110                    111
Z_i = (-1)^x_i       (-1,-1,+1)             (-1,-1,-1)
Z1 Z2, Z2 Z3, Z3 Z1  (+1,-1,-1)             (+1,+1,+1)
Z1 Z2 Z3             +1                     -1
Directed cycles      0                      1
Vertex incidences    (0,0,0)                (1,1,1)
Increasing pairs     none                   (0,1) along 1 -> 4 -> 0
Mediated arrows      none                   1 R 0
Deletion stress      no trial               1 + 1 + 1 - 1 = 2 at next rewrite
```

---

### 19.1.Z Implications and Synthesis {#19.1.Z}

:::note[**Primordial Ignition**]
:::

The outward Bethe tree records causal ancestry while its depth parity excludes odd circuits. A single return across an ancestral **2-path** contributes **3** cyclic rotations to the trace (**Depth Parity and the Tunneling Operator** <Ref id="19.1.3" label="§19.1.3" />). The resulting triangle preserves effective causality for every assignment of heights (**Causal Admissibility of a Single Closure** <Ref id="19.1.4" label="§19.1.4" />). Independent marks on packed paths explain how the probability of onset can approach unity even as the probability of a single winner at onset falls toward zero.

For the height-one root return, the first ordinary rewrite takes the count from **1** to between $N-18$ and $N-4$ on every passing realization with $N\ge26$ (**Primordial Loop Nucleation and First Rewrite** <Ref id="19.1.2" label="§19.1.2" />). The lower bound comes from closures that miss the seed entirely. The upper bound reflects the exclusion of a joint circuit. At the trial parameters of the worked example, moving the seed from the root to the interior lowers the failure probability from **30.9%** to **19.9%**. At the leaf boundary one witness family disappears (**First-Rewrite Acyclicity by Seed Location** <Ref id="19.1.8" label="§19.1.8" />).

The same update that fills distant branches with triangles also introduces shortcuts. Every new chord connects endpoints that already lie within **2** hops of each other, and a long route can use many chords in succession. How much of the growth in geometric volume survives as physical separation when the shortest path between two regions contracts?

---

## 19.2 Scaling Relation {#19.2}

Establishing primordial ignition from a single symmetry-breaking tunneling event supplies the first positive triangle count, yet connecting discrete graph rewrites to cosmological observables requires a quantitative scaling relation. In standard Friedmann-Lemaître-Robertson-Walker (FLRW) cosmology, the cosmic scale factor $a(t)$ enters as an independent continuum metric component governed by phenomenological field equations. Within Quantum Braid Dynamics, spatial volume and linear separation emerge directly from the combinatorial structure of the causal graph, creating two distinct measurements across the first rewrite: comparing total active **3-cycle** populations against tracking shortest paths between fixed vertex labels across consecutive slices.

When a chord closes a directed **2-path**, it also offers a shorter route through the undirected spatial graph. A pair joined by a surviving edge remains adjacent. A grandparent and grandchild can become neighbors for the first time. Across distant branches many such shortcuts can act together. Whether the endpoints move apart in physical units depends on how much the length assigned to an edge grows while the number of edges along a shortest route falls.

We formulate the volume-complexity link and derive the consequences of a uniform local ruler on a fixed population of vertices. The depth coloring limits the available cycle count, while the supports of the new chords limit the compression of paths. Combining these bounds gives a separation test for every pair. We then compare this discrete measurement with comoving geodesic scaling and identify the proper-time data needed to decide whether the expansion speed increases.

---

### 19.2.1 Postulate: Volume-Complexity Link {#19.2.1}

:::warning[**Spatial Volume from the Directed Triangle Population**]
:::

In the relational ontology of Quantum Braid Dynamics, physical space possesses no independent background container; the active causal graph *is* the spatial substrate. The **Volume-Complexity Link** assigns a macroscopic spatial volume $V(t)$ to a specified region in direct proportion to its active directed triangle count $C(t) = N_3(t)$, with each directed **3-cycle** counted once up to cyclic rotation. For a constant dimensionless geometric packing factor $\gamma > 0$, fundamental length scale $\ell_0 > 0$, and positive reference volume $V_0 > 0$, the emergent volume and dimensionless cosmic scale factor $a(t) \ge 0$ obey

$$
b = \gamma^{1/3}\ell_0, \qquad V(t) = b^3 C(t) = V_0 a(t)^3, \qquad a(t) = \left(\frac{b^3}{V_0}\right)^{1/3} C(t)^{1/3}.
$$

Here $b$ denotes the elementary packing length of a single geometric quantum. The cycle population $C(t)$ employs the exact incidence convention governing rewrite stress (**First-Rewrite Triangle Count after a Root Seed** <Ref id="19.1.7" label="§19.1.7" />), so every active directed triangle contributes **1** quantum of volume even when adjacent triangles share a supporting edge. Filtering active triangles into manifold surface faces imposes stricter edge-incidence constraints outside this volumetric count (**Full Triangle Incidence Check** <Ref id="3.2.15" label="§3.2.15" />).

This scaling law anchors cosmic expansion directly to the accumulation of relational geometric information rather than an abstract coordinate parameter. Converting total spatial volume into a physical distance per graph edge requires an additional local packing ruler. At zero triangle count the assigned volume vanishes identically, so any logarithmic expansion ratio begins at the positive reference quantum supplied by parity-breaking tunneling (**Primordial Loop Nucleation and First Rewrite** <Ref id="19.1.2" label="§19.1.2" />), where choosing $V_0 = b^3$ normalizes the initial post-tunneling scale factor to **1**.

---

### 19.2.2 Theorem: Discrete Friedmann Scaling and Separation {#19.2.2}

:::info[**Expansion and Pair Separation from Triangle Counts and Path Bounds**]
:::

Let a fixed region obey the volume postulate, with $C_i,C_j>0$ at two readings and $H(t)=\dot a(t)/a(t)$ for a positive differentiable coarse-grained history in proper time. Then $a_j/a_i=(C_j/C_i)^{1/3}$ and $3H=\dot C/C$ on that history. In particular, for the height-one root seed $4\to0$ on the breadth-first fragment with $N\ge26$ under the independent ignition trials with $\mu>0$ and $\lambda\ge0$, every passing first rewrite of positive probability and every distinct pair of labels under the common uniform ruler $L=b(C/N)^{1/3}D$ with undirected hop distance $D$ satisfy

$$
(N-18)^{1/3}\le \frac{a_1}{a_0}\le(N-4)^{1/3},
\qquad
\frac{L_1}{L_0}\ge\frac{(N-18)^{1/3}}2 .
$$

At fixed $N$, two densities in $[0.015,0.030]$ imply $\log(a_j/a_i)\le(\log 2)/3$, and for three increasing counts the sign of the change in mean expansion speed is the sign of $h_0(C_2^{1/3}-C_1^{1/3})-h_1(C_1^{1/3}-C_0^{1/3})$, where $h_i$ are the positive proper durations.

### 19.2.2.1 Commentary: Argument Outline {#19.2.2.1}

:::tip[**Structure of the Discrete Friedmann Scaling and Separation Argument via Population, Distance and Clock Comparisons**]
:::

The proof proceeds by construction, deriving the volume identity and the path bound separately before comparing the speeds of successive proper-time intervals.

```text
• 19.2.2 Theorem Discrete Friedmann Scaling and Separation  [by construction]
│
├── 19.2.3 Lemma: Conservation of the Ambient Vertex Population
│   ├── 19.2.3.1 Proof: Conservation of the Ambient Vertex Population
│   └── 19.2.3.2 Commentary: Ambient and Incident Populations
│
├── 19.2.4 Lemma: Cycle Capacity under Depth Coloring
│   ├── 19.2.4.1 Proof: Cycle Capacity under Depth Coloring
│   └── 19.2.4.2 Commentary: Capacity and Accessible States
│
├── 19.2.5 Lemma: Spatial Distance under a Uniform Edge Ruler
│   ├── 19.2.5.1 Proof: Spatial Distance under a Uniform Edge Ruler
│   └── 19.2.5.2 Commentary: Volume and Directional Lengths
│
├── 19.2.6 Lemma: First-Rewrite Bounds on Hop Distance
│   ├── 19.2.6.1 Proof: First-Rewrite Bounds on Hop Distance
│   └── 19.2.6.2 Commentary: Long Paths and Local Neighbors
│
├── 19.2.7 Lemma: Geodesic Scaling on a Comoving Slice
│   ├── 19.2.7.1 Proof: Geodesic Scaling on a Comoving Slice
│   └── 19.2.7.2 Commentary: Comoving Labels and Available Paths
│
├── 19.2.8 Lemma: Proper-Time Test for Accelerated Expansion
│   ├── 19.2.8.1 Proof: Proper-Time Test for Accelerated Expansion
│   └── 19.2.8.2 Commentary: Duration and the Sign of Acceleration
│
└── 19.2.9 Proof: Discrete Friedmann Scaling and Separation
    ├── 19.2.9.1 Example: Cubic Grid Doubling and Corner Separation
    ├── 19.2.9.2 Calculation: Scale Factor and Pair Separation
    └── 19.2.9.3 Diagram: Volume-Complexity Projection
```

---

### 19.2.3 Lemma: Conservation of the Ambient Vertex Population {#19.2.3}

:::info[**Invariance of the Vertex Set through Ordinary Rewrites**]
:::

Let the ordinary evolution operator act for finitely many ticks on a graph with fixed ambient label set $\mathcal V$ of size $N$. Then the label set is invariant and every output has the same denominator $N$ in $\rho=C/N$, including isolated vertices.

### 19.2.3.1 Proof: Conservation of the Ambient Vertex Population {#19.2.3.1}

:::tip[**Conservation by Inspection of the Update Domains**]
:::

**I. Input State**

Write $\mathcal V_j$ for the labels at tick $j$. At tick zero the active pairs form a subset $E_0\subseteq \mathcal V\times \mathcal V$. A vertex can carry a label without supporting an active pair (**Pre-Geometric Vacuum and Causal Ancestry** <Ref id="19.1.1" label="§19.1.1" />).

$$
P(j):\quad \mathcal V_j=\mathcal V,\quad E_j\subseteq \mathcal V\times \mathcal V.
\qquad P(0):\quad \mathcal V_0=\mathcal V,\quad E_0\subseteq \mathcal V\times \mathcal V.
$$

**II. Inductive Step**

Assume $P(j)$. Let $A_j$ be the candidate set before filtering, $B_j\subseteq A_j$ the additions surviving all tests and $F_j\subseteq E_j$ the sides selected for deletion (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />).

Under $P(j)$ each candidate in the set $A_j$ has a witness

$$
(z,x)\in A_j\Longrightarrow \exists y:\ (x,y),(y,z)\in E_j
\Longrightarrow x,y,z\in \mathcal V\Longrightarrow(z,x)\in \mathcal V^2.
$$

For accepted additions $B_j$ and deletions $F_j$ the update therefore satisfies

$$
\mathcal V_{j+1}=\mathcal V_j=\mathcal V,\qquad E_{j+1}=(E_j\setminus F_j)\cup B_j
\subseteq E_j\cup A_j\subseteq \mathcal V^2.
$$

This proves $P(j+1)$. A rejected batch retaining the input also preserves $P(j)$.

**III. Output Domain**

Write $\operatorname{ends}(E)$ for the union of the two endpoint sets of $E$. Each candidate uses two endpoints of old edges. A label can lose its last edge, while a label with no incident edge has no two-path through which to acquire one. Consequently

$$
\operatorname{ends}(E_{j+1})\subseteq
\operatorname{ends}(E_j)\cup\operatorname{ends}(A_j)
=\operatorname{ends}(E_j)\subseteq \mathcal V.
$$

**IV. Density Denominator**

For every finite tick $j$, $|\mathcal V_j|=|\mathcal V|=N$ and $C_j=N\rho_j$.

Q.E.D.

### 19.2.3.2 Commentary: Ambient and Incident Populations {#19.2.3.2}

:::info[**Vertex Accounting through Changes of Incidence**]
:::

The distinction between a change in connectivity and the creation of a substrate vertex is visible at the edge of a fragment. Each proposed return closes a **2-path** on existing labels (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />). If deletions remove the last incident edge of a vertex, the vertex disappears from the active network but remains in the ambient set (**Conservation of the Ambient Vertex Population** <Ref id="19.2.3" label="§19.2.3" />). The next frozen graph contains no supporting path with that isolated label at either end.

Confusing the shrinking incident vertex count with the invariant ambient population introduces systematic distortion into intensive cosmological densities. Because an isolated vertex carries zero active degree and can never re-enter the network through two-path closure alone, dividing the triangle population $C$ by the incident vertex count inflates the apparent density whenever peripheral edges erode. Holding the denominator fixed at the ambient size $N = |\mathcal V|$ keeps the intensive variable $\rho = C/N$ strictly proportional to total geometric volume, cleanly isolating genuine cycle creation from boundary attrition.

This conservation law also sharpens the operational boundary between global substrate dynamics and regional cosmological sampling. An observer tracking a dynamically expanding window inside a larger background graph can register a growing vertex count as additional existing sites cross the observation boundary, even though the microscopic scheduler creates zero new vertices. Distinguishing a fixed-carrier evolution from an open-boundary comoving region prevents unverified vertex-creation assumptions from slipping silently into the discrete Hubble rate.

---

### 19.2.4 Lemma: Cycle Capacity under Depth Coloring {#19.2.4}

:::info[**Finite Triangle Capacity from Three Depth Classes**]
:::

Let $n_r$ count the vertices of initial depth congruent to $r$ modulo three in the seeded tree, for $r=0,1,2$. Then after any finite number of ordinary rewrites the triangle count satisfies $C\le n_0n_1n_2\le N^3/27$.

### 19.2.4.1 Proof: Cycle Capacity under Depth Coloring {#19.2.4.1}

:::tip[**Preservation of Cyclic Edge Colors by Two-Path Closure**]
:::

**I. Initial Colors**

Assign each original label $x$ the color $\chi(x)=d(x)\bmod3$. The classes $W_r=\chi^{-1}(r)$ have fixed sizes $n_r$ (**Conservation of the Ambient Vertex Population** <Ref id="19.2.3" label="§19.2.3" />). Using the initial depth convention (**Pre-Geometric Vacuum and Causal Ancestry** <Ref id="19.1.1" label="§19.1.1" />), the two kinds of edges give

$$
\chi(y)-\chi(x)\equiv
\begin{cases}d(x)+1-d(x)=1&\text{tree},\\0-2=-2\equiv1&\text{seed}.\end{cases}
$$

**II. Preservation**

Suppose all edges of $E_j$ advance the color by **1** modulo **3**. For a proposed closure $z\to x$ the supporting path satisfies

$$
(x,y),(y,z)\in E_j
\Longrightarrow\chi(z)\equiv\chi(y)+1\equiv\chi(x)+2
\Longrightarrow\chi(x)-\chi(z)\equiv-2\equiv1\pmod3.
$$

Every surviving edge of $E_{j+1}$ is either an old edge or one such closure. Filtering and deletion only take subsets. This proves the step from $j$ to $j+1$ and hence preservation for all finite ticks.

**III. Enumeration**

A directed triangle visits successive colors modulo **3**. Its possible color words $(0,1,2),(1,2,0),(2,0,1)$ contain exactly one rotation starting at color **0**. The map

$$
\mathcal C_3\longrightarrow W_0\times W_1\times W_2,\qquad
[v_0,v_1,v_2]\longmapsto(v_0,v_1,v_2),\quad \chi(v_i)=i
$$

is injective because the ordered image reconstructs all three directed edges. The reverse order would require a forbidden $0\to2$ color step.

**IV. Capacity**

The injection bounds the count by the size of the product. Applying the arithmetic-geometric mean inequality to the three class sizes, whose sum is $N$, gives

$$
C\le |W_0||W_1||W_2|=n_0n_1n_2
\le\left(\frac{n_0+n_1+n_2}{3}\right)^3=\frac{N^3}{27}.
$$

Q.E.D.

### 19.2.4.2 Commentary: Capacity and Accessible States {#19.2.4.2}

:::info[**Limits on Expansion from a Fixed Color Inventory**]
:::

Assigning each vertex its initial tree depth modulo **3** uncovers a persistent global invariant that survives arbitrarily deep topological scrambling. Even after parallel rewrites insert dense layers of shortcuts that collapse original tree distances and erase the initial radial hierarchy, every legal return chord advances the color class by **1** modulo **3** in exact lockstep with the original outward tree links (**Cycle Capacity under Depth Coloring** <Ref id="19.2.4" label="§19.2.4" />). This cyclic grading automatically forbids reciprocal proposals between any pair of vertices and locks every directed **3-cycle** onto a unique oriented triple spanning all **3** color classes.

Because the color-class cardinalities $n_0, n_1, n_2$ remain invariant alongside the ambient vertex population (**Conservation of the Ambient Vertex Population** <Ref id="19.2.3" label="§19.2.3" />), the product $n_0 n_1 n_2 \le N^3/27$ imposes an absolute combinatorial ceiling on active spatial volume before any stochastic transition probabilities or causal filters apply. Attaining that ceiling requires much more than preserving the coloring. Realizing every colored triple simultaneously demands complete tripartite connectivity while satisfying both unique **2-path** support and global effective acyclicity at every intermediate tick.

This ceiling places a clock-independent restriction on early expansion. Increasing the number of vertices raises the absolute volume available to the region, but it cannot increase the ratio of endpoint densities if both lie in the same narrow interval. A large expansion from a single loop exploits the exceptionally small initial density $1/N$. The same volume gain cannot be inferred for a later interval that begins near the operating density.

---

### 19.2.5 Lemma: Spatial Distance under a Uniform Edge Ruler {#19.2.5}

:::info[**Graph Distance from Uniform Isotropic Packing**]
:::

Let a connected undirected projection with $N$ vertices and $C>0$ triangles assign every edge the side length of a cube of volume $V/N$. Then its shortest length is $L(u,v)=b(C/N)^{1/3}D(u,v)$ and $L(u,v)/a=V_0^{1/3}D(u,v)/N^{1/3}$.

### 19.2.5.1 Proof: Spatial Distance under a Uniform Edge Ruler {#19.2.5.1}

:::tip[**Metric Reconstruction by Minimization over Hop Counts**]
:::

**I. Volume per Label**

The postulated volume (**Volume-Complexity Link** <Ref id="19.2.1" label="§19.2.1" />) and the ambient population (**Conservation of the Ambient Vertex Population** <Ref id="19.2.3" label="§19.2.3" />) give $V/N=b^3 C/N$. Under the cubic packing hypothesis the positive side length is $\ell=(b^3 C/N)^{1/3}=b(C/N)^{1/3}$.

**II. Path Lengths**

Connectivity supplies a shortest hop path. Since every edge has the same positive length, minimizing over simple paths gives

$$
L=\min_{P:u\leadsto v}\sum_{e\in P}(b^3 C/N)^{1/3}
=b(C/N)^{1/3}\min_P |E(P)|=b(C/N)^{1/3}D.
$$

**III. Scale Normalization**

Since $a=(b^3 C/V_0)^{1/3}=bC^{1/3}/V_0^{1/3}$,

$$
\frac{L(u,v)}a=
\frac{b C^{1/3}D(u,v)}{N^{1/3}}
\frac{V_0^{1/3}}{b C^{1/3}}
=V_0^{1/3}\frac{D(u,v)}{N^{1/3}}.
$$

**IV. Criterion for Fixed Comoving Separation**

For the same pair at two positive readings, $L/a$ is unchanged exactly when $D/N^{1/3}$ is unchanged.

$$
\frac{L_j/a_j}{L_i/a_i}
=\frac{V_0^{1/3}D_j N_j^{-1/3}}{V_0^{1/3}D_i N_i^{-1/3}}
=\frac{D_j}{D_i}\left(\frac{N_i}{N_j}\right)^{1/3}\quad(u\ne v).
$$

Q.E.D.

### 19.2.5.2 Commentary: Volume and Directional Lengths {#19.2.5.2}

:::info[**Directional Information from the Packing Hypothesis**]
:::

Assigning a total spatial volume to a graph region fixes the integrated measure without specifying how linear distances distribute across competing directions. In ordinary **3D** Euclidean geometry, an elongated rectangular cell with side lengths $2\ell$, $\ell$, and $\ell/2$ encloses the exact same volume $\ell^3$ as an isotropic cube of side $\ell$, yet traversing a chain of such cells along the stretched axis accumulates **4** times the physical distance of an equal number of hops along the compressed axis. Scalar volume and vertex count alone therefore remain blind to metric anisotropy.

Imposing the uniform edge ruler $\ell = b(C/N)^{1/3}$ resolves this directional ambiguity by attributing the side length of an isotropic cubic volume cell to every active link on the spatial slice (**Spatial Distance under a Uniform Edge Ruler** <Ref id="19.2.5" label="§19.2.5" />). Unlike inverse-density prescriptions that shrink edge lengths as cycle populations rise, this positive-exponent normalization ensures that physical edge length grows in lockstep with the volume allocated per vertex, restoring complete dimensional consistency with the volume assignment (**Volume-Complexity Link** <Ref id="19.2.1" label="§19.2.1" />).

Even with a uniform local edge unit established, reconstructed macroscopic geometry still depends critically on global path topology. Dividing the physical separation $L(u,v)$ by the cosmic scale factor $a$ cancels the cycle count $C$ completely, leaving the comoving separation proportional strictly to $D(u,v)/N^{1/3}$. Consequently, two regions sharing the same local ruler can still exhibit drastically different neighborhood volumes and macroscopic curvature whenever their topological hop structures diverge.

---

### 19.2.6 Lemma: First-Rewrite Bounds on Hop Distance {#19.2.6}

:::info[**Distance Bounds from Local Chords and Seed Detours**]
:::

Let $D_0,D_1$ be undirected hop distances before and after a positive-probability first rewrite of the height-one root seed on $N\ge26$ breadth-first vertices. Then the output is connected and $D_0/2\le D_1\le D_0/2+11/2$ for every pair.

### 19.2.6.1 Proof: First-Rewrite Bounds on Hop Distance {#19.2.6.1}

:::tip[**Comparison of Paths by Expansion and Compression of Chords**]
:::

**I. Surviving Connections**

The old graph is the tree plus the seed. At most one seed side disappears (**First-Rewrite Triangle Count after a Root Seed** <Ref id="19.1.7" label="§19.1.7" />). Its endpoints remain joined by the other two sides in the undirected projection. Every old path therefore has an output walk.

$$
01\mapsto 0,4,1,\qquad14\mapsto1,0,4,\qquad40\mapsto4,1,0.
$$

**II. Expanding an Output Path**

Of the $D_1$ edges of a shortest output path let $k$ be new. Every new edge $z\to x$ closes a frozen path $x\to y\to z$, so the old undirected walk $z,y,x$ witnesses the two-hop locality bound (**Strict Locality** <Ref id="5.5.2" label="§5.5.2" />). Reversing the support when necessary costs the same two hops.

$$
0\le k\le D_1,\quad D_0\le (D_1-k)\cdot1+k\cdot2
=D_1+k\le2D_1\Longrightarrow D_1\ge D_0/2.
$$

**III. Compressing the Tree Path**

A shortest input path uses the seed at most once. Replacing it, if present, by its **2** tree sides gives a tree walk of length at most $D_0+1$. The simple tree path has arms of lengths $m_1,m_2$ meeting at the lowest common ancestor of depth $l$, so $m_1+m_2=D_T\le D_0+1$.

On either arm, pair steps toward the ancestor as long as **2** steps remain and the starting depth $j$ is at least **5**. The seed occupies only depths $\{0,1,2\}$, whereas each pair satisfies

$$
(j-2,j-1,j)\ge(3,4,5)\Longrightarrow S=0+0+0=0
\Longrightarrow e^{-\mu S}=1.
$$

The resulting grandparent chord survives because neither supporting edge belongs to the seed. If $l\ge4$, the depth condition holds whenever two steps remain. For $l<4$, let $j_{\mathrm{stop}}$ denote the depth at which pairing stops. Either the depth cutoff applies, or at most one step remains and $j_{\mathrm{stop}}\le l+1\le4$. Thus an arm of length $m$ leaves

$$
r=\begin{cases}
m\bmod2\le1&l\ge4,\\
j_{\mathrm{stop}}-l\le4-l&l<4.
\end{cases}
$$

Each pair now costs one hop. The unpaired steps cost one each before any deletion detour, for a total of $(m-r)/2+r=m/2+r/2\le m/2+2$.

**IV. Two-Sided Comparison**

The original tree path is simple, so at most one unpaired edge requires the extra hop from Part I. Combining the arm costs with Part II gives

$$
\begin{aligned}
D_0/2\le D_1&\le(m_1/2+2)+(m_2/2+2)+1\\
&=D_T/2+5\le(D_0+1)/2+5=D_0/2+11/2.
\end{aligned}
$$

For distinct labels $D_0>0$, so division by $D_0$ bounds the distance ratio between $1/2$ and $1/2+11/(2D_0)$.

Q.E.D.

### 19.2.6.2 Commentary: Long Paths and Local Neighbors {#19.2.6.2}

:::info[**Separation of Distance Scales through Local Shortcuts**]
:::

Parallel loop nucleation subjects the causal graph to two opposing geometric forces during the very same update tick. Each new chord bridges an existing **2-path** to compress shortest-path hop counts across the network (**Strict Locality** <Ref id="5.5.2" label="§5.5.2" />). Establishing the exact two-sided hop bracket $D_0/2 \le D_1 \le D_0/2 + 11/2$ proves that local chord creation can never collapse topological distances by more than a factor of **2** (**First-Rewrite Bounds on Hop Distance** <Ref id="19.2.6" label="§19.2.6" />).

This bounded compression acts non-uniformly across separation scales, immediately separating local adjacency from long-range tree geometry. A pair of nearest neighbors linked by an intact tree edge remains exactly **1** hop apart, absorbing the full volumetric stretch of the edge ruler without any topological shortening. Conversely, a grandparent and grandchild bridged by a forced return contract from **2** hops to **1** hop, attaining the lower ratio of **1/2** directly, while across deep opposite branches the finite additive detour near the root seed becomes negligible and drives the long-pair hop ratio asymptotically to **1/2**.

Combining this bounded hop contraction with extensive first-rewrite cycle growth explains how every distinct pair of vertices separates simultaneously despite pervasive shortcut formation. Because volume-based ruler growth is at least $(N - 18)^{1/3}$ while path compression saturates at **1/2**, physical distance increases across every pair once $N > 26$. At the same time, the factor-of-**2** gap between nearest-neighbor stretching and long-range stretching demonstrates that the first discrete rewrite is not an exact microscopic homothety, reinforcing why continuum comoving coordinates emerge only after coarse-graining.

---

### 19.2.7 Lemma: Geodesic Scaling on a Comoving Slice {#19.2.7}

:::info[**Geodesic Scaling by a Spatially Constant Metric Factor**]
:::

Let a connected spatial manifold have metrics $g_t=a(t)^2\bar g$ with $a(t)>0$ constant across each slice and the same two comoving endpoints. Then their intrinsic distance $L(t)$ satisfies $L(t)=a(t)d_{\bar g}(u,v)$.

### 19.2.7.1 Proof: Geodesic Scaling on a Comoving Slice {#19.2.7.1}

:::tip[**Extraction of the Scale Factor from the Length Infimum**]
:::

**I. Common Curves**

The fixed comoving labels specify the same family of piecewise smooth curves on every slice. This is an extra identification beyond the volume prescription (**Volume-Complexity Link** <Ref id="19.2.1" label="§19.2.1" />) and the discrete distance test (**Spatial Distance under a Uniform Edge Ruler** <Ref id="19.2.5" label="§19.2.5" />).

**II. Curve Length**

For any such curve $c$ parametrized on $[0,1]$,

$$
L_t(c)=\int_0^1\sqrt{a(t)^2\bar g(c',c')}\,\mathrm ds
=a(t)\int_0^1\sqrt{\bar g(c',c')}\,\mathrm ds
=a(t)L_{\bar g}(c).
$$

Positivity removes the absolute value and spatial constancy permits extraction from the integral.

**III. Infimum**

Every reference length exceeds or equals $d_{\bar g}(u,v)$. For $\epsilon>0$ choose a reference curve $c_\epsilon$ within $\epsilon$ of that infimum. Since $a=a(t)>0$,

$$
a\,d_{\bar g}\le\inf_c aL_{\bar g}(c)
\le aL_{\bar g}(c_\epsilon)<a(d_{\bar g}+\epsilon),
\qquad L_{\bar g}(c_\epsilon)<d_{\bar g}+\epsilon.
$$

The last curve exists by the definition of infimum. The excess lies between zero and $a\epsilon$ for every $\epsilon>0$, hence vanishes.

**IV. Endpoint Ratio**

For distinct endpoints $d_{\bar g}(u,v)>0$ is independent of the slice. Hence

$$
\frac{L(t_1)}{L(t_0)}
=\frac{a(t_1)d_{\bar g}(u,v)}{a(t_0)d_{\bar g}(u,v)}
=\frac{a(t_1)}{a(t_0)}.
$$

Q.E.D.

### 19.2.7.2 Commentary: Comoving Labels and Available Paths {#19.2.7.2}

:::info[**Comparison of Spatial Slices through Common Curves**]
:::

In classical FLRW cosmology, comoving coordinates lock physical observers onto fixed spatial markers while the spatially homogeneous scale factor $a(t)$ stretches the background metric uniformly across every tangent direction. Under this conformal rescaling $g_t = a(t)^2 \bar{g}$, the length of every piecewise smooth curve joining two comoving markers scales by the exact same multiplier, guaranteeing that the shortest-path infimum scales strictly as $L(t) = a(t) d_{\bar{g}}(u,v)$ without altering which trajectories minimize distance (**Geodesic Scaling on a Comoving Slice** <Ref id="19.2.7" label="§19.2.7" />).

Discrete vertex labels on an evolving causal graph provide a strictly weaker correspondence than continuum comoving coordinates. Two vertices retain their combinatorial identities across a rewrite, yet the update actively modifies the set of admissible paths connecting them by inserting chords and excising triangle sides. When a newly added return renders a grandparent adjacent to its grandchild, the physical route realizing the shortest distance jumps to a topologically shorter walk, altering the normalized hop separation $D(u,v)/N^{1/3}$ even as the vertex names stay fixed.

Identifying continuum geodesic scaling with discrete vertex separations therefore requires controlling topological path drift alongside total cycle growth. Only in regimes where the coarse-grained normalized hop distance $D/N^{1/3}$ stabilizes across macroscopic scales does the uniform discrete ruler (**Spatial Distance under a Uniform Edge Ruler** <Ref id="19.2.5" label="§19.2.5" />) converge to the conformal FLRW geodesic law. Keeping this distinction explicit prevents conflating raw combinatorial volume ratios on an early tree with an already crystallized comoving coordinate grid.

---

### 19.2.8 Lemma: Proper-Time Test for Accelerated Expansion {#19.2.8}

:::info[**Expansion and Acceleration from Registered Proper Durations**]
:::

Let three positive counts $C_0<C_1<C_2$ refer to the same region at successive readings with registered proper durations $h_0,h_1>0$. Then the second mean expansion speed is greater than the first exactly when

$$
h_0(C_2^{1/3}-C_1^{1/3})>h_1(C_1^{1/3}-C_0^{1/3}).
$$

### 19.2.8.1 Proof: Proper-Time Test for Accelerated Expansion {#19.2.8.1}

:::tip[**Comparison of Secant Speeds through the Calibrated Lapse**]
:::

**I. Clock Readings**

On a specified common slicing write $h_j=\tau_{j+1}-\tau_j$. For coordinate duration $\Delta T_j>0$, the measured lapse ratio is $\bar N_j=h_j/\Delta T_j$ (**Lapse Function** <Ref id="14.1.1" label="§14.1.1" />). Multiplication recovers $h_j=\bar N_j\Delta T_j$. The tick index orders the readings. A height difference alone does not supply their durations.

**II. Mean Speeds**

Let $A=b/V_0^{1/3}>0$. The scale assignment (**Volume-Complexity Link** <Ref id="19.2.1" label="§19.2.1" />) gives $a_j=A C_j^{1/3}$. For the interval speeds $v_j=(a_{j+1}-a_j)/h_j$,

$$
\begin{aligned}
v_1-v_0
&=A\left(\frac{C_2^{1/3}-C_1^{1/3}}{h_1}
-\frac{C_1^{1/3}-C_0^{1/3}}{h_0}\right)\\
&=\frac{A}{h_0h_1}\left[h_0(C_2^{1/3}-C_1^{1/3})
-h_1(C_1^{1/3}-C_0^{1/3})\right].
\end{aligned}
$$

The quadratic interpolant in proper time can be written as $P(\tau)=a_0+v_0(\tau-\tau_0)+B(\tau-\tau_0)(\tau-\tau_1)$. The last term vanishes at the first two readings. At the third reading,

$$
\begin{aligned}
a_2-a_1&=v_0h_1+B(h_0+h_1)h_1=v_1h_1,\\
B&=\frac{v_1-v_0}{h_0+h_1},\qquad
P''(\tau)=2B=\frac{2(v_1-v_0)}{h_0+h_1}.
\end{aligned}
$$

The positive denominator makes its sign the sign of the speed difference.

**III. Threshold and Smooth Comparison**

Both increments are positive. Moving the second term to the right and dividing by $h_0(C_1^{1/3}-C_0^{1/3})$ gives the equivalent threshold

$$
\frac{h_1}{h_0}<\frac{C_2^{1/3}-C_1^{1/3}}{C_1^{1/3}-C_0^{1/3}}.
$$

For a twice differentiable history in proper time, let $H=\dot a/a>0$ and $\varepsilon_1=-\dot H/H^2$. Differentiating $\dot a=aH$ yields

$$
\frac{\ddot a}{a}=\frac1a\frac{\mathrm d}{\mathrm d\tau}(aH)
=\frac{\dot a H+a\dot H}{a}
=H^2+\dot H=H^2\left(1+\frac{\dot H}{H^2}\right)=H^2(1-\varepsilon_1).
$$

**IV. Scope of the Sign Test**

The displayed threshold is necessary and sufficient for a positive change of the two observed speeds. For a smooth expanding history the pointwise condition is $\varepsilon_1<1$.

Q.E.D.

### 19.2.8.2 Commentary: Duration and the Sign of Acceleration {#19.2.8.2}

:::info[**Clock Dependence of Expansion through Unequal Intervals**]
:::

Distinguishing rapid expansion from genuine cosmic acceleration requires calibrating the physical clock that separates consecutive graph slices. Consider a fixed region whose active triangle count rises cleanly through **1**, **8**, and **64**, yielding scale factors proportional to **1**, **2**, and **4** with successive scale increments in the ratio **1** to **2**. Under equal proper-time intervals, the mean expansion speed doubles; if the second proper duration stretches to twice the first, the two mean speeds agree; if the second duration triples, the mean speed drops to **2/3** of its initial value for the same three counts (**Proper-Time Test for Accelerated Expansion** <Ref id="19.2.8" label="§19.2.8" />).

This sensitivity reflects the operational role of the lapse (**Lapse Function** <Ref id="14.1.1" label="§14.1.1" />) in relating logical sequencer ticks to proper durations registered by physical clocks normal to the spatial foliation. Logical tick indices strictly order successive rewrite events, and edge height labels record causal generation depth, yet neither integer count fixes the proper physical elapsed time $h_j$ between slices without an explicit clock calibration and spatial averaging prescription.

The difference of the two speeds has a direct geometric meaning on a plot of scale against proper time. It fixes the concavity of the quadratic through the three readings. A smooth history can pass through those readings with different curvatures at intermediate times. The continuous criterion $\varepsilon_1<1$ on an expanding branch therefore concerns the chosen history, whereas the finite comparison concerns exactly the intervals for which the clock supplies durations.

---

### 19.2.9 Proof: Discrete Friedmann Scaling and Separation {#19.2.9}

:::tip[**Scale and Distance Bounds through the Seeded Rewrite and Clock Calibration**]
:::

**I. Volume Ratios and Rates**

The volume postulate (**Volume-Complexity Link** <Ref id="19.2.1" label="§19.2.1" />) uses the same $b,V_0$ at both readings. Since the counts are positive,

$$
\left(\frac{a_j}{a_i}\right)^3
=\frac{V_0a_j^3}{V_0a_i^3}=\frac{b^3 C_j}{b^3 C_i}
=\frac{C_j}{C_i}
\Longrightarrow \frac{a_j}{a_i}=(C_j/C_i)^{1/3}.
$$

Over a registered proper duration $h_i$ (**Proper-Time Test for Accelerated Expansion** <Ref id="19.2.8" label="§19.2.8" />), the mean logarithmic rate is therefore

$$
\frac{\log a_{i+1}-\log a_i}{h_i}
=\frac{1}{3h_i}\log\frac{C_{i+1}}{C_i}
=\frac{1}{3h_i}\log\left(1+\frac{C_{i+1}-C_i}{C_i}\right).
$$

For a positive differentiable history the same identity in proper time gives

$$
\begin{aligned}
V_0 a^3=b^3C&\Longrightarrow 3V_0a^2\dot a=b^3\dot C,\\
3H=\frac{3V_0a^2\dot a}{V_0a^3}
&=\frac{b^3\dot C}{b^3 C}=\frac{\dot C}{C}
\Longrightarrow H=\frac{\dot C}{3C}.
\end{aligned}
$$

This kinematic identity leaves the dependence of $H^2$ on energy density to the dynamics.

**II. Population and Capacity**

The conserved label count (**Conservation of the Ambient Vertex Population** <Ref id="19.2.3" label="§19.2.3" />) cancels from the ratio. For both endpoint densities in $[0.015,0.030]$,

$$
\begin{aligned}
\frac{C_j}{C_i}&=\frac{N\rho_j}{N\rho_i}
\le\frac{30/1000}{15/1000}=2,\\
\log(a_j/a_i)&=\tfrac13\log(C_j/C_i)\le\frac{\log2}{3}
=\frac{0.69314718056\ldots}{3}\approx0.23104906.
\end{aligned}
$$

Starting instead at $C_0=1$, the depth coloring (**Cycle Capacity under Depth Coloring** <Ref id="19.2.4" label="§19.2.4" />) supplies a bound independent of the density window.

$$
\frac{a_j}{a_0}=(C_j/1)^{1/3}\le(n_0n_1n_2)^{1/3}
\le(N^3/27)^{1/3}=N/3.
$$

**III. Seeded Separation**

Here index zero denotes the post-tunneling graph. For the specified root seed the passing inventory established at ignition is $N-18\le C_1\le N-4$. Taking positive cube roots bounds $a_1/a_0$. In the uniform metric (**Spatial Distance under a Uniform Edge Ruler** <Ref id="19.2.5" label="§19.2.5" />) the factor $bN^{-1/3}$ cancels. The hop comparison (**First-Rewrite Bounds on Hop Distance** <Ref id="19.2.6" label="§19.2.6" />) then gives

$$
\boxed{\frac{L_1}{L_0}
=\frac{b(C_1/N)^{1/3}D_1}{b(1/N)^{1/3}D_0}
=C_1^{1/3}\frac{D_1}{D_0}
\ge\frac{(N-18)^{1/3}}2.}
$$

This exceeds one for $N-18>2^3$, equivalently $N>26$. At $N=26$ the lower bound is one. Equality of every pair ratio with the scale ratio would require the fixed comoving comparison (**Geodesic Scaling on a Comoving Slice** <Ref id="19.2.7" label="§19.2.7" />).

**IV. Large Fragments and the Clock**

For a complete tree of depth $d$ the root has three children and each nonleaf below it has two. Define $S_d=\sum_{j=1}^d2^{j-1}$.

In symbols the level counts $m_j$ and partial sum $S_d$ satisfy

$$
\begin{aligned}
m_1&=3=3\cdot2^0,\quad m_j=3\cdot2^{j-1}\Longrightarrow m_{j+1}=2m_j=3\cdot2^j,\\
2S_d-S_d&=(2+\cdots+2^d)-(1+\cdots+2^{d-1})=2^d-1,\\
N&=1+3S_d=1+3(2^d-1)=3\cdot2^d-2.
\end{aligned}
$$

Leaves in root branches two and three have $D_0=2d$, since the seed joins vertices within branch one and the root. The hop bound implies $D_1\ge D_0/2=d$. Since $C_0=1$,

$$
\begin{aligned}
L_1-L_0&=bN^{-1/3}(C_1^{1/3}D_1-C_0^{1/3}D_0)\\
&\ge bN^{-1/3}\bigl[d(N-18)^{1/3}-2d\bigr]
=\frac{bd}{N^{1/3}}[(N-18)^{1/3}-2].
\end{aligned}
$$

For registered duration $h$ and physical light speed $c$ the sufficient condition is

$$
\frac{ch}{b}<\frac{d}{N^{1/3}}[(N-18)^{1/3}-2]
\iff ch<\frac{bd}{N^{1/3}}[(N-18)^{1/3}-2]
\implies ch<L_1-L_0.
$$

The last implication uses a lower bound and need not reverse. It compares slice lengths over one interval without assigning a propagation speed to a rewrite.

For two intervals, writing $\Delta_i=C_{i+1}^{1/3}-C_i^{1/3}$, the comparison (**Proper-Time Test for Accelerated Expansion** <Ref id="19.2.8" label="§19.2.8" />) gives

$$
\operatorname{sgn}(v_1-v_0)
=\operatorname{sgn}\left(\frac{b(h_0\Delta_1-h_1\Delta_0)}{V_0^{1/3}h_0h_1}\right)
=\operatorname{sgn}(h_0\Delta_1-h_1\Delta_0).
$$

Q.E.D.

### 19.2.9.1 Example: Cubic Grid Doubling and Corner Separation {#19.2.9.1}

:::tip[**Directed Triangle Counting through Oriented Face Diagonals**]
:::

**I. Two Grid Sizes**

On $\{0,\ldots,n-1\}^3$, orient each unit edge toward increasing coordinate. At each lower corner $x\in\{0,\ldots,n-2\}^3$, add $x+e_i+e_j\to x$ for the three choices $i<j$. Set $b=1$ and $V_0=48$ (**Volume-Complexity Link** <Ref id="19.2.1" label="§19.2.1" />). These two grids are comparison samples with different vertex counts.

**II. Triangle Inventory**

A unit edge increases the coordinate sum by **1** and a diagonal reduces it by **2**. A closed triple with $r$ diagonals requires $(3-r)-2r=0$, hence $r=1$. Each lower corner admits the axis pairs $(1,2),(1,3),(2,3)$. For a fixed diagonal, the two positive unit steps must supply exactly $e_i+e_j$, in either order.

$$
\begin{aligned}
x&\to x+e_i\to x+e_i+e_j\to x,\\
x&\to x+e_j\to x+e_j+e_i\to x.
\end{aligned}
$$

The unique diagonal distinguishes the corner and pair even after cyclic rotation. Counting orders, pairs and corners gives $C_n=2\cdot3(n-1)^3$. Thus

$$
C_3=6\cdot2^3=48,\qquad C_5=6\cdot4^3=384,\qquad
a_3=(48/48)^{1/3}=1,\quad a_5=(384/48)^{1/3}=2.
$$

**III. Shortest Corner Paths**

A diagonal leaves one coordinate at its lower-corner value, at most $n-2$. Thus the last hop into the far corner is axial. Each previous hop increases the coordinate sum by at most **2**, so

$$
2(D-1)+1\ge3(n-1)
\Longrightarrow D\ge\left\lceil\frac{3(n-1)+1}{2}\right\rceil,
\quad D_3\ge\lceil7/2\rceil=4,\quad D_5\ge\lceil13/2\rceil=7.
$$

The following undirected paths attain the bounds. Each digit denotes one coordinate.

```text
000 -> 110 -> 211 -> 221 -> 222
000 -> 110 -> 211 -> 222 -> 332 -> 433 -> 443 -> 444
```

**IV. Change of the Normalized Distance**

The ruler (**Spatial Distance under a Uniform Edge Ruler** <Ref id="19.2.5" label="§19.2.5" />) gives the corner ratio

$$
\frac{L_5}{L_3}=\frac74\left(\frac{384\cdot27}{125\cdot48}\right)^{1/3}
=\frac74\left(\frac{216}{125}\right)^{1/3}
=\frac74\frac65=\frac{21}{10}.
$$

The corner separation grows by a factor of **2.1** while the volume-based scale doubles.

### 19.2.9.2 Calculation: Scale Factor and Pair Separation {#19.2.9.2}

:::note[**Evaluation of Volume and Distance Ratios via Directed Grids**]
:::

Numerical verification of the endpoint bounds (**Discrete Friedmann Scaling and Separation** <Ref id="19.2.9" label="§19.2.9" />) is based on the following protocols:

1.  **Orientation:** The grid assigns positive unit steps and negative face diagonals. The cycle count divides the number of closed directed triples by three.
2.  **Distances:** Breadth-first search on the undirected projection measures the corner hop count for the uniform ruler (**Spatial Distance under a Uniform Edge Ruler** <Ref id="19.2.5" label="§19.2.5" />).
3.  **Depth:** The tree calculation brackets the logarithmic gain between $\log(3\cdot2^d-20)/3$ and $\log(3\cdot2^d-6)/3$.

```python
# §19.2.9.2  -  Directed cycles, undirected distances and seeded bounds
from collections import deque
from itertools import combinations, product
from math import log


def grid(n):
    vertices = list(product(range(n), repeat=3))
    out = {v: set() for v in vertices}
    adj = {v: set() for v in vertices}
    for x in vertices:
        for size in (1, 2):
            if size == 2 and max(x) == n-1:
                continue
            for axes in combinations(range(3), size):
                y = tuple(a + (j in axes) for j, a in enumerate(x))
                if max(y) >= n:
                    continue
                u, v = (x, y) if size == 1 else (y, x)
                out[u].add(v)
                adj[u].add(v)
                adj[v].add(u)
    cycles = sum(x in out[z] for x in vertices for y in out[x] for z in out[y])
    assert cycles == 3*6*(n-1)**3
    distance = {vertices[0]: 0}
    queue = deque(distance)
    while queue:
        x = queue.popleft()
        for y in adj[x]:
            if y not in distance:
                distance[y] = distance[x]+1
                queue.append(y)
    count = cycles//3
    hops = distance[vertices[-1]]
    return count, hops, (count/48)**(1/3), hops*(count/n**3)**(1/3)


print("side count hops scale length")
for n in (3, 5):
    count, hops, scale, length = grid(n)
    print(n, count, hops, f"{scale:.6f}", f"{length:.6f}")

print("depth  min log scale  max log scale  min pair factor")
for d in (5, 6, 258, 259):
    n = 3*2**d-2
    print(d, f"{log(n-18)/3:.12f}", f"{log(n-4)/3:.12f}", f"{(n-18)**(1/3)/2:.7g}")
assert log(3*2**258-6) < 180 < log(3*2**259-20)
```

**Simulation Results:**

```text
side count hops scale length
3 48 4 1.000000 4.845655
5 384 7 2.000000 10.175875
depth  min log scale  max log scale  min pair factor
5 1.443577780095 1.499936556777 2.117912
6 1.715831492271 1.741915557904 2.780649
258 59.976861624378 59.976861624378 5.579433e+25
259 60.207910684565 60.207910684565 7.029645e+25
```

**Conclusion:**
The grid lengths give $10.175875/4.845655\approx2.100000$. At depth **258** the upper logarithmic gain rounds to **59.976862** and at depth **259** the lower gain rounds to **60.207911**. Equal printed endpoints at each large depth reflect rounding. The computation confirms the depth threshold for sixty volume-based e-folds under the stated seed and volume assumptions.

### 19.2.9.3 Diagram: Volume-Complexity Projection {#19.2.9.3}

:::note[**Comparison of Scale and Pair Separation through Hop Distance**]
:::

```text
    active triangles C                     ambient labels N
            |                                      |
       volume b^3 C --------------------> volume per label b^3 C/N
            |                                      |
       divide by V_0                        uniform cubic packing
            |                                      |
         cube root                              edge ruler
            |                                      |
       scale factor a                    multiply by hop count D
                                                   |
                                            pair separation L
```

---

### 19.2.Z Implications and Synthesis {#19.2.Z}

:::note[**Scaling Relation**]
:::

The volume assignment (**Volume-Complexity Link** <Ref id="19.2.1" label="§19.2.1" />) gives one volume quantum to each active directed **3-cycle**. On a positive differentiable history this gives $3H=\dot C/C$. The fixed ambient population makes the endpoint volume ratio equal to the ratio of cycle densities (**Conservation of the Ambient Vertex Population** <Ref id="19.2.3" label="§19.2.3" />). Within the sparse interval $[0.015,0.030]$ the largest possible density ratio is **2**, limiting the gain to $(\ln 2)/3$ e-folds. A single seed starts at density $1/N$ and can lie far below this interval.

The first rewrite also tests what a pair of observers can infer from the volume gain. Each new shortcut replaces at most **2** old hops (**First-Rewrite Bounds on Hop Distance** <Ref id="19.2.6" label="§19.2.6" />). Under the uniform ruler the separation of every distinct pair therefore grows for $N>26$ on a passing root-seeded rewrite. Neighboring and distant pairs can still register different factors. A second interval with its own proper duration is necessary to compare expansion speeds (**Proper-Time Test for Accelerated Expansion** <Ref id="19.2.8" label="§19.2.8" />).

The ruler assigns equal lengths to edges without specifying how many vertices lie within a given physical radius. A branching network can place much of its population inside a small number of hops. Which measurements of ball growth and diffusion justify the interpretation of an expanding network as a **4D** spacetime?

---

## 19.3 Dimensional Emergence {#19.3}

Establishing volume-complexity scaling and all-pair separation bounds demonstrates that discrete loop creation drives substantial metric expansion, yet an expanding combinatorial network does not automatically crystallize into a smooth **4D** spacetime manifold. In continuum General Relativity, spacetime dimensionality is inserted by hand as a fixed topological axiom of the background differentiable manifold. Within Quantum Braid Dynamics, macroscopic dimension must emerge dynamically as a measurable scaling invariant of both geodesic ball volumes and random-walk diffusion spectra across the evolving causal graph.

On a fixed finite connected graph the heat trace approaches the vertex count at short diffusion times. At long times only the constant mode survives. Both limits can hide the spatial scaling visible at intermediate times. The first rewritten tree presents an independent problem for the volume measurement. It can pack exponentially many vertices within a radius that grows only linearly with tree depth, even as the length assigned to every edge increases.

We first count how many temporal layers contribute to each spatial shell and derive the corresponding bounds on spacetime balls. We then compare the discrete Laplacian with a reference operator and identify the order of limits that lets diffusion probe the same geometry. Finally, we test the spatial hypothesis on the first rewritten Bethe slice. The result distinguishes the rapid activation of geometric volume from the conditions needed for a **4D** continuum limit.

---

### 19.3.1 Theorem: Conditions for Four-Dimensional Emergence {#19.3.1}

:::info[**Dimensional Identification through Independent Volume and Heat Comparisons**]
:::

Let nonempty finite connected graphs have integer hop distances scaled by $\alpha_n\downarrow0$, mass $\alpha_n^4$ per vertex, uniformly bounded diameter and total mass, and spatial shells $ck^2\le S(k)\le Kk^2$ with the integer time-layer decomposition in the sum metric at every center through $\lfloor r_0/\alpha_n\rfloor$ for fixed $r_0>0$ and $0<c\le K$. Then each measured Gromov-Hausdorff subsequential limit has $d_H=4$, with $d_S=4$ for the same sequence under bidirectional min-max comparison with vanishing errors at each fixed index, uniform heat tails at each positive time and $0<A\le s^2Z(s)\le B$ near zero. The complete height-one root-seeded first rewrites fail the uniform spatial upper bound across their full diameters.

### 19.3.1.1 Commentary: Argument Outline {#19.3.1.1}

:::tip[**Structure of the Conditions for Four-Dimensional Emergence Argument via Shell Counts and Heat Traces**]
:::

The proof proceeds by construction, comparing spatial layers and diffusion separately before testing the spatial hypothesis on the first rewrite.

```text
• 19.3.1 Theorem Conditions for Four-Dimensional Emergence  [by construction]
│
├── 19.3.2 Lemma: Spatial Shell Bounds and Spacetime Ball Growth
│   ├── 19.3.2.1 Proof: Spatial Shell Bounds and Spacetime Ball Growth
│   └── 19.3.2.2 Commentary: Time Layers and Spatial Shells
│
├── 19.3.3 Lemma: Laplacian Comparison on Reconstructed Slices
│   ├── 19.3.3.1 Proof: Laplacian Comparison on Reconstructed Slices
│   └── 19.3.3.2 Commentary: Energy and Mesh Size
│
├── 19.3.4 Lemma: Spectral Dimension under Heat-Trace Convergence
│   ├── 19.3.4.1 Proof: Spectral Dimension under Heat-Trace Convergence
│   ├── 19.3.4.2 Calculation: Heat Kernel Spectral Walks
│   └── 19.3.4.3 Commentary: Diffusion Time and Graph Size
│
├── 19.3.5 Lemma: First-Slice Ball-Growth Obstruction
│   ├── 19.3.5.1 Proof: First-Slice Ball-Growth Obstruction
│   └── 19.3.5.2 Commentary: Branching and Continuum Crystallization
│
└── 19.3.6 Proof: Conditions for Four-Dimensional Emergence
    ├── 19.3.6.1 Example: Four-Axis Ball from Spatial Shells
    ├── 19.3.6.2 Calculation: Hausdorff Dimension Flow
    └── 19.3.6.3 Diagram: Dimensional Crystallization
```

---

### 19.3.2 Lemma: Spatial Shell Bounds and Spacetime Ball Growth {#19.3.2}

:::info[**Fourth-Power Ball Bounds from Spatial Shells and Time Layers**]
:::

Let the spatial shell counts at every center satisfy $c k^2\le S(k)\le K k^2$ for $1\le k\le R_{\max}$ with $0<c\le K$, and let the comparison graph be the product with integer time layers in the sum metric. Then for integer $1\le R\le R_{\max}$ the spacetime ball satisfies

$$
\frac{c}{12}R^4\le |B_4(v,R)|\le(3+2K)R^4.
$$

### 19.3.2.1 Proof: Spatial Shell Bounds and Spacetime Ball Growth {#19.3.2.1}

:::tip[**Ball Counting by Summation over Integer Time Offsets**]
:::

**I. Spatial and Temporal Costs**

For a spatial distance $k$ the admissible offsets $j$ satisfy $k+|j|\le R$. This product rule is an additional assumption on the comparison space. A spatial volume assignment (**Volume-Complexity Link** <Ref id="19.2.1" label="§19.2.1" />) supplies no time layers. The offset set runs from $-(R-k)$ to $R-k$, giving $2(R-k)+1$ choices.

$$
d_3(x,y)=k,\quad k+|j|=r\quad\Longrightarrow\quad
j\in\begin{cases}\{-(r-k),r-k\}&0\le k<r,\\
\{0\}&k=r,\\\varnothing&k>r.\end{cases}
$$

**II. Exact Radial Count**

Each endpoint determines its spatial radius and signed offset uniquely. With $S(0)=1$, summing the disjoint layers for $r\ge1$ gives

$$
T(r)=2+2\sum_{k=1}^{r-1}S(k)+S(r).
$$

To sum the quadratic shell estimates, pair the integers from **1** to $r$ in opposite orders and telescope the cubic differences.

$$
\begin{aligned}
2\sum_{k=1}^r k&=\sum_{k=1}^r(k+r+1-k)=r(r+1),\\
(r+1)^3-1&=\sum_{k=1}^r((k+1)^3-k^3)
=3\sum_{k=1}^r k^2+3\sum_{k=1}^r k+r.
\end{aligned}
$$

Solving the second equality for the square sum using the first gives

$$
\sum_{k=1}^r k^2
=\frac{(r+1)^3-1-3r(r+1)/2-r}{3}
=\frac{2r^3+3r^2+r}{6}\ge r^3/3.
$$

**III. Summing Shell Bounds**

Every positive spatial radius through $r$ occurs at least once. For the upper bound, the $r-1$ interior radii occur twice and the outer radius once. Therefore

$$
\begin{aligned}
T(r)&\ge\sum_{k=1}^r S(k)\ge c\sum_{k=1}^r k^2\ge cr^3/3,\\
T(r)&\le2+[2(r-1)+1]Kr^2\le2+2Kr^3\le(2+2K)r^3.
\end{aligned}
$$

To add these bounds over radii, put $U_r=r(r+1)/2$. Then

$$
\begin{aligned}
U_r^2-U_{r-1}^2&=\tfrac14r^2[(r+1)^2-(r-1)^2]=\tfrac14r^2(4r)=r^3,\\
\sum_{r=1}^R r^3&=\sum_{r=1}^R(U_r^2-U_{r-1}^2)=U_R^2-U_0^2
=\frac{R^2(R+1)^2}{4}.
\end{aligned}
$$

**IV. Ball Bounds**

Including the center gives $|B_4(v,R)|=1+\sum_{r=1}^R T(r)$. Since $R\le R+1\le2R$, the resulting integer-radius bounds for rescaling (**Conditional Ball Growth** <Ref id="5.5.9" label="§5.5.9" />) are

$$
\frac{cR^4}{12}\le\frac c3 U_R^2\le |B_4(v,R)|
\le1+(2+2K)U_R^2\le R^4+(2+2K)R^4=(3+2K)R^4.
$$

Q.E.D.

### 19.3.2.2 Commentary: Time Layers and Spatial Shells {#19.3.2.2}

:::info[**Spacetime Counting through a Specified Product Metric**]
:::

Lifting **3D** spatial volume growth into a **4D** spacetime regularity bound requires summing spatial shells coherently across discrete temporal layers. Within a product comparison graph equipped with the sum metric $d_{\mathrm{sp}}(v,w) + |j|$, a spatial sphere of radius $k$ enters a spacetime ball of radius $R$ across $2(R - k) + 1$ temporal slices: near the outer spatial rim only a single zero-offset layer fits inside the distance budget, whereas at the spatial center the full radius accommodates purely temporal steps (**Spatial Shell Bounds and Spacetime Ball Growth** <Ref id="19.3.2" label="§19.3.2" />). Integrating quadratic spatial shell counts $S(k) \asymp k^2$ over these temporal offsets generates the exact quartic scaling $|B_4(v,R)| \asymp R^4$ used in the metric rescaling (**Conditional Ball Growth** <Ref id="5.5.9" label="§5.5.9" />).

Maintaining rigor demands treating this product construction as a comparison geometry rather than an automatic identity of every dynamic rewrite history. On an actively rewriting graph whose adjacency changes from tick to tick, shortest paths can stretch or contract across temporal offsets, altering the effective multiplicity of spatial shells unless distance distortion between consecutive slices stays uniformly bounded.

Moreover, the sum metric assigns identical positive costs to forward and backward temporal offsets to construct a symmetric metric-measure space suitable for Gromov-Hausdorff precompactness. Recovering the physical causal cone and Lorentzian signature $(-,+,+,+)$ remains the separate responsibility of the causal foliation and lapse construction in Chapter 14. Separating Euclidean metric-measure ball growth from Lorentzian causal structure keeps dimensional analysis clean and prevents metric-signature circularity.

---

### 19.3.3 Lemma: Laplacian Comparison on Reconstructed Slices {#19.3.3}

:::info[**Operator Comparison through Weighted Edge Energies**]
:::

Let connected finite graphs $G_n$ with symmetric nonnegative weights, positive degrees and mesh $\ell_n$ carry the Chapter 12 operator $\Delta_{G_n}=2(d+2)(I-P_n)/\ell_n^2$, and suppose for a fixed index $k$ the graph and reference min-max families of $k$-dimensional test spaces admit comparisons in both directions with each target maximal Rayleigh quotient at most the source maximum plus $\delta_n\to0$. Then the corresponding min-max values satisfy $|\lambda_{n,k}-\lambda_k|\le\delta_n$.

### 19.3.3.1 Proof: Laplacian Comparison on Reconstructed Slices {#19.3.3.1}

:::tip[**Two-Sided Min-Max Bounds via the Stationary Dirichlet Form**]
:::

**I. Weight and Sign**

For one graph set $d_u=\sum_v A_{uv}$, $W=\sum_u d_u$, $\pi_u=d_u/W$, $P_{uv}=A_{uv}/d_u$ and $\kappa=2(d+2)/\ell_n^2$ (**Consistently Weighted Laplacian** <Ref id="12.1.1" label="§12.1.1" />). Symmetry of the weights gives detailed balance and stationarity.

$$
\pi_uP_{uv}=\frac{d_u}{W}\frac{A_{uv}}{d_u}
=\frac{A_{vu}}W=\frac{d_v}W\frac{A_{vu}}{d_v}=\pi_vP_{vu},\quad
\sum_u\pi_u P_{uv}=\pi_v\sum_uP_{vu}=\pi_v.
$$

**II. Quadratic Form**

For real $f$, interchanging $u,v$ in $\sum_{u,v}A_{uv}f_u^2$ gives $\sum_{u,v}A_{uv}f_v^2$ by symmetry. Averaging these equal sums in the diagonal term gives

$$
\begin{aligned}
\langle f,\Delta_{G_n} f\rangle_\pi
&=\kappa\sum_u\frac{d_u}{W}f_u\left(f_u-\sum_v\frac{A_{uv}}{d_u}f_v\right)\\
&=\frac{\kappa}{W}\sum_{u,v}A_{uv}(f_u^2-f_uf_v)\\
&=\frac{\kappa}{2W}\sum_{u,v}A_{uv}(f_u^2-2f_uf_v+f_v^2)\\
&=\frac{\kappa}{2W}\sum_{u,v}A_{uv}(f_u-f_v)^2\ge0.
\end{aligned}
$$

The Rayleigh quotient divides this expression by $\sum_u\pi_u f_u^2$ for $f\ne0$. The reference quotient uses the nonnegative Laplacian and its own measure (**Spectral Convergence** <Ref id="12.1.3" label="§12.1.3" />).

**III. Transfer of Test Spaces**

Write $Q_n(E)$ and $Q(F)$ for the suprema of the two Rayleigh quotients on nonzero vectors of the indicated spaces. Given a reference space $F$ of dimension $k$, choose its graph comparison $E$ of equal dimension. Then

$$
\begin{aligned}
\lambda_{n,k}&=\inf_{\dim E'=k}Q_n(E')\le Q_n(E)\le Q(F)+\delta_n,\\
\lambda_{n,k}&\le\inf_{\dim F=k}(Q(F)+\delta_n)=\lambda_k+\delta_n.
\end{aligned}
$$

Conversely, start with an arbitrary graph space $E$ of dimension $k$. Its reference comparison $F$ gives

$$
\begin{aligned}
\lambda_k&=\inf_{\dim F'=k}Q(F')\le Q(F)\le Q_n(E)+\delta_n,\\
\lambda_k&\le\inf_{\dim E=k}(Q_n(E)+\delta_n)=\lambda_{n,k}+\delta_n.
\end{aligned}
$$

**IV. Fixed-Index Limit**

Subtracting $\lambda_k$ gives $-\delta_n\le\lambda_{n,k}-\lambda_k\le\delta_n$. The absolute error tends to zero for the specified index.

Q.E.D.

### 19.3.3.2 Commentary: Energy and Mesh Size {#19.3.3.2}

:::info[**Diffusion Calibration through the Mesh Factor**]
:::

How can a difference between neighboring samples measure a finite gradient as the mesh shrinks? For a function with Lipschitz constant $L$ and endpoints one mesh length apart, $(f_u-f_v)^2\le L^2\ell_n^2$. The weighted Laplacian introduces a factor $2(d+2)/\ell_n^2$ (**Consistently Weighted Laplacian** <Ref id="12.1.1" label="§12.1.1" />). Multiplication cancels the mesh power in the bound, leaving $2(d+2)L^2$ before averaging over edges (**Laplacian Comparison on Reconstructed Slices** <Ref id="19.3.3" label="§19.3.3" />). Constant functions still have zero energy at every resolution.

Mesh scaling by itself cannot guarantee isotropic continuum diffusion, because edge weights also encode directional sampling across the network. A graph whose weight concentrates heavily along **1** preferred axis assigns artificially low Dirichlet energy to modes oscillating along orthogonal directions, distorting the continuum Laplace-Beltrami operator even when the average edge length matches the target mesh.

The two directions of the Rayleigh comparison play different roles (**Spectral Convergence** <Ref id="12.1.3" label="§12.1.3" />). Transferring reference test spaces to the graph bounds the cost of representing low-energy modes. The reverse transfer tests for additional cheap modes on the graph, for instance on a large branch attached by a narrow connection. Agreement of the resulting min-max values controls eigenvalues at each fixed index. Identifying individual eigenfunctions requires further information about their test spaces and multiplicities.

---

### 19.3.4 Lemma: Spectral Dimension under Heat-Trace Convergence {#19.3.4}

:::info[**Spectral Dimension from a Controlled Heat Trace**]
:::

Let nonnegative graph eigenvalues converge at every fixed index to a reference spectrum, with heat-trace tails uniformly vanishing at each fixed diffusion time $s>0$ and a limiting trace $Z(s)$ satisfying $0<A\le s^2 Z(s)\le B$ for all sufficiently small $s>0$. Then the iterated spectral exponent $d_S=\lim_{s\downarrow0}\lim_{n\to\infty}[-2\log Z_n(s)/\log s]$ is four.

### 19.3.4.1 Proof: Spectral Dimension under Heat-Trace Convergence {#19.3.4.1}

:::tip[**Heat Exponent by Truncation and Logarithmic Squeeze**]
:::

**I. Order of Limits**

In fixed dimensionless diffusion units let $Z_n(s)=\sum_k e^{-s\lambda_{n,k}}$ and $Z(s)=\sum_k e^{-s\lambda_k}$. The graph sizes tend to infinity. The fixed-index comparison (**Laplacian Comparison on Reconstructed Slices** <Ref id="19.3.3" label="§19.3.3" />) applies for each $k$, with errors allowed to depend on $k$. The uniform tail condition means $\sup_n\sum_{k>m}e^{-s\lambda_{n,k}}\to0$ as $m\to\infty$.

**II. Trace Convergence**

For $x,y\ge0$ the fundamental theorem of calculus bounds each summand by

$$
|e^{-sx}-e^{-sy}|=\left|\int_y^x -s e^{-su}\,du\right|
\le\int_{\min(x,y)}^{\max(x,y)}s\,du=s|x-y|.
$$

With $R_{n,m}$ and $R_m$ denoting the two tails beyond $m$, the difference is

$$
Z_n-Z=\sum_{k=1}^m(e^{-s\lambda_{n,k}}-e^{-s\lambda_k})+R_{n,m}-R_m,\qquad
|R_{n,m}-R_m|\le R_{n,m}+R_m.
$$

The triangle inequality separates the errors before any choice of cutoff.

$$
|Z_n-Z|\le\sum_{k=1}^m|e^{-s\lambda_{n,k}}-e^{-s\lambda_k}|
+\sum_{k>m}e^{-s\lambda_{n,k}}+\sum_{k>m}e^{-s\lambda_k}.
$$

For fixed $s>0$ and $\epsilon>0$, choose $m$ making each graph tail and the convergent reference tail smaller than $\epsilon/3$. For each $1\le k\le m$ choose $N_k$ such that $|\lambda_{n,k}-\lambda_k|<\epsilon/(3ms)$ whenever $n\ge N_k$. For $n\ge\max_{k\le m}N_k$ the integral estimate applies to all retained terms simultaneously.

$$
|Z_n(s)-Z(s)|\le \epsilon/3+\sum_{k=1}^m s|\lambda_{n,k}-\lambda_k|+\epsilon/3
<2\epsilon/3+ms\frac{\epsilon}{3ms}=\epsilon.
$$

**III. Short-Time Exponent**

The short-time heat bound (**Heat Kernel Asymptotics** <Ref id="12.1.4" label="§12.1.4" />) controls $F(s)=s^2Z(s)$. Monotonicity of the logarithm gives

$$
0<A\le F(s)\le B
\Longrightarrow\log A\le\log F(s)\le\log B
\Longrightarrow |\log F(s)|\le M:=\max(|\log A|,|\log B|).
$$

For $0<s<1$ sufficiently small, $Z(s)=s^{-2}F(s)$ therefore satisfies

$$
\begin{aligned}
-\frac{2\log Z(s)}{\log s}
&=-2\frac{-2\log s+\log F(s)}{\log s}
=4-\frac{2\log F(s)}{\log s},\\
0\le\left|-\frac{2\log Z(s)}{\log s}-4\right|
&=\frac{2|\log F(s)|}{|\log s|}
\le\frac{2M}{|\log s|}\longrightarrow0.
\end{aligned}
$$

**IV. Spectral Exponent**

Continuity of the logarithm at $Z(s)>0$ permits the inner limit. The outer limit gives $d_S=4$.

$$
d_S=\lim_{s\downarrow0}\left(4-\frac{2\log F(s)}{\log s}\right)=4-0=4.
$$

Q.E.D.

### 19.3.4.2 Calculation: Heat Kernel Spectral Walks {#19.3.4.2}

:::note[**Evaluation of Spectral Scaling via Periodic Heat Traces**]
:::

Verification of the order of limits (**Spectral Dimension under Heat-Trace Convergence** <Ref id="19.3.4.1" label="§19.3.4.1" />) is based on the following protocols:

1.  **Spectrum:** The periodic four-axis grid uses the normalized nearest-neighbor transition matrix (**Laplacian Comparison on Reconstructed Slices** <Ref id="19.3.3.1" label="§19.3.3.1" />). Its eight signed steps give the average of four cosines.
2.  **Trace:** At mesh $\ell^2=3/(2n^2)$ the calculation sums $\exp[-4sn^2\sin^2(\pi k/n)]$ for $0\le k<n$ and raises the result to the fourth power.
3.  **Slope:** The calculation compares two diffusion times differing by a factor of four. The measured exponent is $2\log[Z(s)/Z(4s)]/\log4$.

For a periodic Fourier mode with $\theta_j=2\pi k_j/n$, the opposite steps contribute $e^{i\theta_j}+e^{-i\theta_j}=2\cos\theta_j$. With $d=4$ the factor $2(d+2)/\ell^2=12(2n^2/3)=8n^2$ gives

$$
\begin{aligned}
\lambda(k)&=8n^2\left(1-\tfrac14\sum_{j=1}^4\cos\theta_j\right)
=\sum_{j=1}^4 4n^2\sin^2(\theta_j/2),\\
Z_n(s)&=\sum_{k_1,\ldots,k_4}\prod_{j=1}^4 e^{-4sn^2\sin^2(\pi k_j/n)}
=\left(\sum_{k=0}^{n-1} e^{-4sn^2\sin^2(\pi k/n)}\right)^4.
\end{aligned}
$$

```python
# §19.3.4.2  -  Continuous-time spectral walks on a periodic grid
from math import exp, fsum, log, pi, sin


def trace(n, s):
    axis = fsum(exp(-4*s*n*n*sin(pi*k/n)**2) for k in range(n))
    return axis**4


print("side    time       trace       scaled trace   exponent")
for n in (16, 64, 256, 1024):
    for s in (0.001, 0.00025):
        z = trace(n, s)
        slope = 2*log(z/trace(n, 4*s))/log(4)
        print(f"{n:4} {s:.5f} {z:13.4f} {s*s*z:14.8f} {slope:10.6f}")
```

**Simulation Results:**

```text
side    time       trace       scaled trace   exponent
  16 0.00100    10941.5740     0.01094157   4.286646
  16 0.00025    39923.5695     0.00249522   1.867420
  64 0.00100     6760.2931     0.00676029   4.071933
  64 0.00025   143519.4700     0.00896997   4.408017
 256 0.00100     6356.8702     0.00635687   4.004147
 256 0.00025   102903.8343     0.00643149   4.016836
1024 0.00100     6334.0843     0.00633408   4.000258
1024 0.00025   101417.9496     0.00633862   4.001033
```

**Conclusion:**
At $s=0.00025$ the measured exponent changes from **1.867420** at side **16** to **4.001033** at side **1024**. The two scaled traces on the finest grid differ by $0.00633862-0.00633408=0.00000454$. This comparison confirms the sensitivity of the short-time estimate to mesh refinement on the periodic benchmark.

### 19.3.4.3 Commentary: Diffusion Time and Graph Size {#19.3.4.3}

:::info[**Spectral Limits through the Order of Refinement**]
:::

Extracting an effective continuum dimension from random-walk return probabilities hinges strictly on the order in which graph refinement and diffusion time limits are evaluated. Any fixed finite graph supports only a finite discrete spectrum: as diffusion time $s \to 0$, every exponential weight $e^{-s\lambda_k}$ approaches **1**, forcing the heat trace to saturate at the vertex count $N$ and driving the logarithmic spectral slope to **0**; conversely, as $s \to \infty$, all positive modes decay exponentially while the lone constant mode survives, again collapsing the slope to **0**. Neither asymptotic limit on a single fixed finite graph can diagnose a continuum manifold dimension (**Spectral Dimension under Heat-Trace Convergence** <Ref id="19.3.4" label="§19.3.4" />).

Taking the refinement limit $n \to \infty$ first at each fixed positive diffusion time $s > 0$ populates the spectrum with an unbounded hierarchy of modes matching the continuum operator (**Laplacian Comparison on Reconstructed Slices** <Ref id="19.3.3" label="§19.3.3" />), while uniform high-mode tail decay prevents the diverging number of discrete eigenvalues from spoiling trace convergence. Only after the continuum heat trace $Z(s)$ is secured does sending $s \downarrow 0$ isolate the exact scaling exponent $d_S = 4$ under the short-time heat bounds (**Heat Kernel Asymptotics** <Ref id="12.1.4" label="§12.1.4" />).

The periodic four-axis lattice calculation demonstrates this sensitivity concretely: at fixed short diffusion time $s = 0.00025$, a coarse grid of side **16** severely underestimates the slope at **1.867**, whereas refining the side to **1024** brings the measured exponent to **4.001** in lockstep with the asymptotic theory. That benchmark validates the numerical diagnostic on a known regular lattice while emphasizing that applying the same dimensional verdict to an evolving cosmological graph requires proving the corresponding spectral and tail estimates on the rewritten sequence itself.

---

### 19.3.5 Lemma: First-Slice Ball-Growth Obstruction {#19.3.5}

:::info[**Failure of Uniform Quadratic Shell Bounds from Exponential Branching**]
:::

Let the input range over complete rooted fragments of increasing depth $d\ge4$ with the height-one root seed. Then there exists no depth-independent constant $K$ such that every first-rewrite spatial shell satisfies $S(k)\le Kk^2$ over the full undirected hop diameter of the positive-probability outputs.

### 19.3.5.1 Proof: First-Slice Ball-Growth Obstruction {#19.3.5.1}

:::tip[**Obstruction to Cubic Ball Growth via the Diameter Bound**]
:::

**I. Population inside a Short Radius**

The complete-level count (**Discrete Friedmann Scaling and Separation** <Ref id="19.2.9" label="§19.2.9" />) gives $N=3\cdot2^d-2$. For any pair, a walk through the root costs at most $d+d$. The first-rewrite bound (**First-Rewrite Bounds on Hop Distance** <Ref id="19.2.6" label="§19.2.6" />) therefore gives

$$
D_0\le 2d,\qquad D_1\le D_0/2+11/2\le d+11/2\le d+7=:R_d.
$$

**II. Consequence of a Common Shell Constant**

Shells beyond the diameter are empty. If the spatial shell bound $S(k)\le Kk^2$ (**Spatial Shell Bounds and Spacetime Ball Growth** <Ref id="19.3.2" label="§19.3.2" />) held through the diameter, summing disjoint shells at any center would give

$$
3\cdot2^d-2=1+\sum_{k=1}^{R_d}S(k)
\le1+K\sum_{k=1}^{R_d} k^2
\le1+K R_d R_d^2=1+K(d+7)^3.
$$

**III. Growth of the Quotient**

Put $f_d=2^d/(d+7)^3$. For $d\ge4$, $11(d+7)-10(d+8)=d-3>0$, so

$$
\frac{f_{d+1}}{f_d}
=\frac{2^{d+1}(d+7)^3}{2^d(d+8)^3}
\ge2(10/11)^3=\frac{2000}{1331}>\frac32
\quad(4000>3993).
$$

At $d=4$ the lower bound $f_4(3/2)^0=16/1331$ is exact. If $f_d\ge f_4(3/2)^{d-4}$, then

$$
f_{d+1}\ge(3/2) f_d\ge(3/2)f_4(3/2)^{d-4}=f_4(3/2)^{d+1-4}.
$$

**IV. Contradiction**

Adding two to the shell bound and dividing by $(d+7)^3$ yields

$$
3f_4(3/2)^{d-4}\le 3f_d\le K+\frac3{(d+7)^3}\le K+\frac3{1331}.
$$

The left side diverges while the right side is fixed. The contradiction concerns uniformity across depths and the full radius range. It leaves open estimates on shorter windows.

Q.E.D.

### 19.3.5.2 Commentary: Branching and Continuum Crystallization {#19.3.5.2}

:::info[**Scale Dependence of Geometry through Ball Growth**]
:::

Certifying the Hausdorff dimension by ball growth requires uniform control at every center over a common range of physical radii (**Geometric Well-Posedness** <Ref id="5.5.1" label="§5.5.1" />). There is a useful asymmetry in how this condition can be tested. If the proposed range includes the diameter, one ball containing the entire population can contradict a uniform upper bound. A successful count at that radius alone tells us little about how mass is distributed among smaller neighborhoods.

On the ignited Bethe substrate each additional level doubles the leaf population. The first rewrite packs $3\cdot2^d-2$ vertices into a hop diameter bounded by $d+7$ (**First-Slice Ball-Growth Obstruction** <Ref id="19.3.5" label="§19.3.5" />). At depth **259**, the radius **266** already covers the entire slice. Increasing the depth by one adds only **1** to this covering radius while nearly doubling the mass it encloses. The ratio estimate in the proof shows why no common cubic envelope can accommodate this sequence.

The obstruction concerns the range of distances used to test the first slice. It does not determine the growth law on every smaller neighborhood or force a particular curvature. A later claim of **4D** dimensional emergence must identify the sequence of slices and radii on which the spatial bounds become uniform. A change of ruler alone leaves the numbers of vertices in successive hop shells unchanged.

---

### 19.3.6 Proof: Conditions for Four-Dimensional Emergence {#19.3.6}

:::tip[**Passage from Integer Radii to Measured Limits via Uniform Bounds**]
:::

**I. Rescaled Balls**

Fix $\alpha_n\le r\le r_0$ and set $m=\lfloor r/\alpha_n\rfloor$. The hop distance takes integer values. The scaled ball and the mesh cutoff therefore satisfy the following relations (**Conditional Ball Growth** <Ref id="5.5.9" label="§5.5.9" />).

$$
\begin{aligned}
\overline B_r^{\,\alpha_n d_n}(v)
&=\{w:\alpha_n d_n(v,w)\le r\}
=\{w:d_n(v,w)\le\lfloor r/\alpha_n\rfloor\},\\
m\le r/\alpha_n<m+1&\le2m\Longrightarrow
\alpha_n m\le r<2\alpha_n m\Longrightarrow r/2<\alpha_n m\le r.
\end{aligned}
$$

**II. Constants Independent of Mesh**

Multiplication of the ball bounds (**Spatial Shell Bounds and Spacetime Ball Growth** <Ref id="19.3.2" label="§19.3.2" />) by $\alpha_n^4$ gives

$$
\frac{c}{192}r^4
=\frac{c}{12}(r/2)^4
\le\frac{c}{12}(\alpha_n m)^4
\le\mu_n(\overline B_r(v))
\le(3+2K)(\alpha_n m)^4
\le(3+2K)r^4.
$$

**III. Limit Space and Diffusion**

These constants are positive and uniform in the center and mesh. With the assumed diameter and mass bounds, the measured compactness theorem applies at exponent four (**Geometric Well-Posedness** <Ref id="5.5.1" label="§5.5.1" />). It gives precompactness and small-radius Ahlfors regularity of exponent four in each limit, with $d_H=4$. For the same sequence, fixed-index convergence plus the heat-tail and short-time bounds give $d_S=4$ (**Spectral Dimension under Heat-Trace Convergence** <Ref id="19.3.4" label="§19.3.4" />).

**IV. Extent of the Identification**

The operator comparison (**Laplacian Comparison on Reconstructed Slices** <Ref id="19.3.3" label="§19.3.3" />) supplies $|\lambda_{n,k}-\lambda_k|\le\delta_{n,k}\to0$ separately for every fixed $k$. The tail requirement is what allows those limits to control the sum. For the complete first rewrites (**First-Slice Ball-Growth Obstruction** <Ref id="19.3.5" label="§19.3.5" />) the necessary full-range shell constant would satisfy

$$
K\ge\frac{3\cdot2^d-3}{(d+7)^3}=3f_d-\frac3{(d+7)^3}\longrightarrow\infty.
$$

Thus the product construction cannot infer the **4D** limit from those full slices using a common quadratic shell bound.

The two dimensions agree under their joint hypotheses. Smooth identification additionally requires the manifold comparison, regularity and full-rank spectral coordinates in the reconstruction (**Smooth Manifold Limit** <Ref id="12.1.2" label="§12.1.2" />).

Q.E.D.

### 19.3.6.1 Example: Four-Axis Ball from Spatial Shells {#19.3.6.1}

:::tip[**Exact Lattice Counts via Signed Supports**]
:::

**I. Spatial Supports**

In the sum metric on $\mathbb Z^3$, a point at distance $k\ge1$ has $j$ nonzero coordinates. Choosing their positions gives $\binom3j$ choices and their signs give $2^j$. Splitting $k$ unit marks into $j$ positive groups requires $j-1$ cuts among $k-1$ gaps, hence

$$
S(k)=\sum_{j=1}^{\min(3,k)}\binom3j 2^j\binom{k-1}{j-1}
=6+12(k-1)+4(k-1)(k-2).
$$

**II. Shell Constants**

The terms for unavailable supports vanish at $k=1,2$. Expanding gives

$$
S(k)=6+12k-12+4k^2-12k+8=4k^2+2,\quad
4k^2\le S(k)\le6k^2.
$$

Thus the spatial hypothesis (**Spatial Shell Bounds and Spacetime Ball Growth** <Ref id="19.3.2" label="§19.3.2" />) holds with $c=4,K=6$.

**III. Signed Time Offsets**

At radius two the spatial contributions have radii zero, one and two, with respective time offsets $\{-2,2\}$, $\{-1,1\}$ and $\{0\}$. Since $S(1)=4+2=6$ and $S(2)=16+2=18$,

$$
T(1)=2+6=8,\qquad T(2)=2+2(6)+18=32,\qquad |B_4(2)|=1+8+32=41.
$$

**IV. Mesh Rescaling**

For mesh $\alpha=1/2$ and physical radius one, the integer cutoff is $\lfloor1/(1/2)\rfloor=2$. The mass prescription (**Conditions for Four-Dimensional Emergence** <Ref id="19.3.1" label="§19.3.1" />) gives

$$
\mu(\overline B_1)=\alpha^4 |B_4(2)|=(1/2)^4\cdot41=41/16.
$$

This local calculation also holds on a periodic grid with at least five sites per axis, since the residues of $-2,-1,0,1,2$ are then distinct. It checks the metric input and makes no assumption about spectral convergence.

### 19.3.6.2 Calculation: Hausdorff Dimension Flow {#19.3.6.2}

:::note[**Counting of Four-Axis Balls via Signed Coordinate Supports**]
:::

Verification of the ball-growth input (**Conditions for Four-Dimensional Emergence** <Ref id="19.3.6" label="§19.3.6" />) on the integer lattice with four axes (**Spatial Shell Bounds and Spacetime Ball Growth** <Ref id="19.3.2" label="§19.3.2" />) is based on the following protocols:

1.  **Support:** A point with $k$ nonzero coordinates has $\binom4k$ possible supports and $2^k$ sign choices.
2.  **Magnitudes:** Positive magnitudes with sum at most $R$ have strictly increasing partial sums in $\{1,\ldots,R\}$. Consecutive differences recover the magnitudes, giving $\binom Rk$ choices. The empty support contributes the origin.
3.  **Comparison:** The algorithm checks the sum against direct enumeration through radius **4**, then measures $\log[B(2R)/B(R)]/\log 2$.

```python
# §19.3.6.2  -  Exact ball counts on the four-axis lattice
from itertools import product
from math import comb, log


def ball(r):
    return sum(comb(4, k)*2**k*comb(r, k) for k in range(5))


for r in range(5):
    cube = product(range(-r, r+1), repeat=4)
    assert ball(r) == sum(sum(map(abs, x)) <= r for x in cube)

print("radius    vertices         count/R^4    doubling exponent")
for r in (1, 4, 16, 64, 256, 1024):
    slope = log(ball(2*r)/ball(r))/log(2)
    print(f"{r:6} {ball(r):16} {ball(r)/r**4:12.7f} {slope:15.7f}")
```

**Simulation Results:**

```text
radius    vertices         count/R^4    doubling exponent
     1                9    9.0000000       2.1876270
     4              321    1.2539062       3.5068559
    16            50049    0.7636871       3.8982285
    64         11548161    0.6883240       3.9766817
   256       2885900289    0.6719260       3.9943152
  1024     734442905601    0.6679719       3.9985880
```

**Conclusion:**
At radius **4** the count is $1+32+144+128+16=321$. The term with four nonzero coordinates has leading coefficient $16/24=2/3$, while the other terms have degree at most three. At radius **1024** the normalized count is **0.6679719** and the doubling exponent is **3.9985880**. The calculation confirms fourth-power growth on this reference lattice.

### 19.3.6.3 Diagram: Dimensional Crystallization {#19.3.6.3}

:::note[**Comparison of Dimension Tests through Volume and Diffusion**]
:::

```text
Spatial shells + time layers             Weighted operator + test spaces
              |                                         |
       uniform ball counts                     fixed-index convergence
              |                                         |
     mesh and mass scaling                     trace tails + heat bounds
              |                                         |
      Hausdorff dimension 4                    spectral exponent 4
              |                                         |
              +----- same sequence and scale range -----+
                                   |
                 separate smooth comparison and charts
```

---

### 19.3.Z Implications and Synthesis {#19.3.Z}

:::note[**Dimensional Emergence**]
:::

Quadratic spatial shells and integer time layers supply the fourth power in the spacetime ball count (**Spatial Shell Bounds and Spacetime Ball Growth** <Ref id="19.3.2" label="§19.3.2" />). Uniformity across centers and scales allows that exponent to survive the rescaling of distance and mass. In the diffusion experiment, bidirectional comparison of test spaces controls the low eigenvalues (**Laplacian Comparison on Reconstructed Slices** <Ref id="19.3.3" label="§19.3.3" />). The sum over the remaining modes requires its own estimate before the limit of short diffusion times can be taken.

When both sets of hypotheses hold on the same sequence, the Hausdorff and spectral dimensions agree at **4** (**Conditions for Four-Dimensional Emergence** <Ref id="19.3.1" label="§19.3.1" />). This agreement concerns volume and diffusion. Smooth spectral coordinates require additional regularity and rank conditions (**Smooth Manifold Limit** <Ref id="12.1.2" label="§12.1.2" />). The complete first rewrites already fail a more elementary test. Their population grows exponentially with depth while the radius needed to cover a slice grows only linearly.

The first burst of geometric volume thus leaves a dynamical question open. On the frozen tree most candidate paths carry no stress. On the next slice the very triangles responsible for the burst contribute to the incidences that govern further closures and deletions. How does this feedback change the population after ignition, and under what conditions can the resulting history sustain a constant fractional growth rate?

---

## 19.4 Evolution after Nucleation {#19.4}

The first rewrite supplies an extensive population of directed **3-cycles**. Does the mechanism that creates so many loops in one tick also sustain their growth? In a continuum model of slow-roll inflation, a scalar inflaton evolves on a potential whose shape helps determine how the expansion rate changes. In Quantum Braid Dynamics the next available transitions depend on the triangles that now occupy the graph. Each new circuit contributes to vertex stress, exposes its supporting edges to deletion and changes the paths along which effective influence can travel.

The interior and the boundary respond differently to this first burst. Descendants supply increasing paths back toward their ancestors, blocking proposed closures into deep interior vertices. A leaf has no descendants to complete that feedback. Since the final generation contains nearly half the vertices of a large complete Bethe tree, the boundary contributes a finite share of the volume change even in the large-system limit.

We follow the root-seeded tree through the second rewrite, then test how often the entire third batch can preserve causal order. The calculation separates the typical change in volume from the accelerating intervals that individual histories can realize. We then compare the microscopic results with a constant-rate de Sitter history and derive the balance between cycle production and substrate growth that would maintain a fixed density in proper time.

---

### 19.4.1 Theorem: Early Cycle Growth and the Constant-Rate Test {#19.4.1}

:::info[**Early Volume Evolution by Local Survival and Population Balance**]
:::

Let $C_j$ count directed triangles after $j$ frozen independent rewrites of the height-one root seed $4\to0$ on a complete tree of depth $d\ge15$, with $N=3\cdot2^d-2$, $\mu=1/\sqrt{2\pi}$, $\lambda=e-1$ and $A_j$ the event that all batches through $j$ pass acyclic effective causality (AEC). Then for the volume scale $a_j$ (**Volume-Complexity Link** <Ref id="19.2.1" label="§19.2.1" />) and depth-independent $0<\rho_2<1$, the conditional limits as $d\to\infty$ are

$$
\frac{C_2}{N}\xrightarrow{\Pr(\cdot\mid A_2)}\rho_2,\qquad
\frac{a_2}{a_1}\xrightarrow{\Pr(\cdot\mid A_2)}\rho_2^{1/3}.
$$

At each finite depth $d\ge15$ the survival probability satisfies the following bound with depth-independent $\eta,\zeta>0$,

$$
\Pr(A_3\mid A_1)\le \exp\left[-\frac{N+2}{48}\eta\zeta\right],
$$

while on a positive differentiable comparison history in proper time exact expanding de Sitter scaling is equivalent to constant positive $\dot C/C$, requiring $\dot N/N=\dot C/C$ if $C/N$ is constant.

### 19.4.1.1 Commentary: Argument Outline {#19.4.1.1}

:::tip[**Structure of the Early Cycle Growth and the Constant-Rate Test Argument via Boundary Counts and Causal Trials**]
:::

The proof proceeds by construction, enumerating the second-rewrite triangles, exhibiting a third-batch circuit and comparing the resulting scale history with constant-rate expansion.

```text
• 19.4.1 Theorem Early Cycle Growth and the Constant-Rate Test  [by construction]
│
├── 19.4.2 Lemma: Interior Blocking and Leaf Proposals
│   ├── 19.4.2.1 Proof: Interior Blocking and Leaf Proposals
│   └── 19.4.2.2 Commentary: Directional Blocking in the Early Bulk
│
├── 19.4.3 Lemma: Survival of Triangles with Shared Sides
│   ├── 19.4.3.1 Proof: Survival of Triangles with Shared Sides
│   └── 19.4.3.2 Commentary: Shared-Support Deletion Exposure
│
├── 19.4.4 Lemma: Expected Births at the Leaf Boundary
│   ├── 19.4.4.1 Proof: Expected Births at the Leaf Boundary
│   └── 19.4.4.2 Commentary: Boundary Asymmetry in Second-Tick Creation
│
├── 19.4.5 Lemma: Concentration of the Second-Rewrite Count
│   ├── 19.4.5.1 Proof: Concentration of the Second-Rewrite Count
│   └── 19.4.5.2 Commentary: Self-Averaging of the Second-Rewrite Retreat
│
├── 19.4.6 Lemma: Collision of Individually Admissible Additions
│   ├── 19.4.6.1 Proof: Collision of Individually Admissible Additions
│   └── 19.4.6.2 Commentary: Local Versus Simultaneous Causal Closure
│
├── 19.4.7 Lemma: Survival Bound from Disjoint Neighborhoods
│   ├── 19.4.7.1 Proof: Survival Bound from Disjoint Neighborhoods
│   └── 19.4.7.2 Commentary: Extensive Filtering and Local Observation
│
├── 19.4.8 Lemma: Frictionless Growth and Its Interval of Validity
│   ├── 19.4.8.1 Proof: Frictionless Growth and Its Interval of Validity
│   └── 19.4.8.2 Commentary: Idealized Autocatalysis and Pole Boundaries
│
├── 19.4.9 Lemma: Population Balance for Self-Similar Expansion
│   ├── 19.4.9.1 Proof: Population Balance for Self-Similar Expansion
│   └── 19.4.9.2 Commentary: Substrate Dilution and Vertex Growth
│
├── 19.4.10 Lemma: De Sitter Scaling at Constant Per-Capita Growth
│   ├── 19.4.10.1 Proof: De Sitter Scaling at Constant Per-Capita Growth
│   ├── 19.4.10.2 Calculation: De Sitter Scale Factor Growth
│   ├── 19.4.10.3 Diagram: De Sitter Expansion Phase Profile
│   └── 19.4.10.4 Commentary: Emergent de Sitter Kinematics
│
└── 19.4.11 Proof: Early Cycle Growth and the Constant-Rate Test
    ├── 19.4.11.1 Calculation: Bulk and Boundary Contributions
    └── 19.4.11.2 Example: A Finite Accelerating Trajectory
```

---

### 19.4.2 Lemma: Interior Blocking and Leaf Proposals {#19.4.2}

:::info[**Second-Rewrite Sites by Depth and Effective Influence**]
:::

Let a complete tree of depth $d\ge15$ have a passing first output as above. Then every vertex at depth at least **7** is the target of exactly **2** legal second-rewrite proposals if it is a leaf and none otherwise.

### 19.4.2.1 Proof: Interior Blocking and Leaf Proposals {#19.4.2.1}

:::tip[**Second-Rewrite Sites via Depth and Effective Influence**]
:::

**I. The Frozen Neighborhood**

Write $P$ for the parent map and $D$ for depth. The first inventory (**First-Rewrite Triangle Count after a Root Seed** <Ref id="19.1.7" label="§19.1.7" />) confines every missing grandparent return, missing tree side and extra edge to endpoints of depth at most **4**. Deeper vertices retain their tree edges at height **0** and returns at height **1**. There the only increasing word of length at least **2** is $(0,1)$. For every nonleaf $v$ in this region, a child $w$ supplies

$$
v\to w\to P^2(w)=P(v)\quad\Longrightarrow\quad v\,R\,P(v).
$$

**II. Possible Supports**

A proposal ending at $v$ closes a path starting at $v$. For $D(v)\ge7$, put $b=P(v)$ and $x=P^2(v)$. The first step can only reach a child $w$ or the grandparent $x$. Every possible source of either step lies outside the seed neighborhood, since

$$
D(w)=D(v)+1>D(v)>D(b)=D(v)-1>D(x)=D(v)-2\ge5>4.
$$

Thus every required grandparent return is present and no extra edge touches $v,b,x$ or $w$. At each step the only possibilities are an outward tree edge when a child exists and a return. Writing $z$ for a child of $w$ gives

$$
\begin{array}{c|l|l}
\Delta D&\text{support}&\text{closing edge}\\ \hline
(+1,+1)&v\to w\to z&z\to v\ \text{present}\\
(+1,-2)&v\to w\to b&b\to v\ \text{present}\\
(-2,+1)&v\to x\to u&u\to v\\
(-2,-2)&v\to x\to P^2(x)&P^2(x)\to v .
\end{array}
$$

In the third row $u=b$ already closes the path. The other child of $x$ and the ancestor $P^2(x)$ have different depths. Neither is a direct successor of $v$.

**III. Interior Exclusion**

Write $u$ for the child of $x$ other than $b$, $y=P^2(x)$ and $k=D(v)$. For the two new edges the respective witnessing paths have depth triples

$$
x\to u\to v:\ (k-2,k-1,k),\qquad
x\to y\to v:\ (k-2,k-4,k).
$$

Each triple has distinct entries. The creation height at a source is one plus its maximum incoming height on the frozen graph (**Creation Timestamp** <Ref id="1.4.4" label="§1.4.4" />). For an interior target $k\le d-1$, the grandchildren of $u$ lie at depth $k+1\le d$ and supply incoming returns. At $y$ the return $x\to y$ itself supplies height **1**. No first-output edge exceeds height **1**, so

$$
H(x,u)=0<1+1=H(u,v),\qquad H(x,y)=1<1+1=H(y,v).
$$

Either simple path therefore supplies $x\,R\,v$. The children of $v$ and $b$ supply the two parent arrows from Part I. Together they give

$$
x\,R\,v,\quad v\,R\,b,\quad b\,R\,x
\quad\Longrightarrow\quad x\,R^+\,x.
$$

The individual AEC test excludes both proposals before their acceptance trials.

**IV. Leaf Admissibility**

At $k=d$, the sole successor of $v$ is $x$, so each proposed closure has a unique middle vertex (**Nucleation of Compliant Sites** <Ref id="3.4.3" label="§3.4.3" />). A return into $u$ would start at depth $(d-1)+2=d+1$, beyond the tree. Thus only the tree edge $x\to u$ enters $u$. The fourth ancestor $y$ still receives $x\to y$, giving

$$
\begin{aligned}
H(x,u)&=0<1+0=H(u,v)=1,\\
H(x,y)&=1<1+1=H(y,v)=2.
\end{aligned}
$$

Neither incoming height is strictly below $H(v,x)=1$. An increasing path using either new edge must therefore end at $v$. A path starting there cannot continue past $x$, since all exits from $x$ have height at most **1** and $D(x)=d-2$ excludes both new source depths. Every leaf remains a mediated sink even when the additions merge. Depth coloring (**Cycle Capacity under Depth Coloring** <Ref id="19.2.4" label="§19.2.4" />) excludes reverse conflicts.

For any remaining target $v$ of depth at most **6**, the supporting path $v\to w\to z$ increases depth by at most **1** per step, even at the seed. Hence both endpoints of the proposal $z\to v$ are shallow.

$$
D(z)\le D(w)+1\le D(v)+2\le6+2=8.
$$

Q.E.D.

### 19.4.2.2 Commentary: Directional Blocking in the Early Bulk {#19.4.2.2}

:::info[**Ancestral Feedback and the Interior Growth Barrier**]
:::

Causal admissibility acts as a directional filter across the ignited graph rather than a uniform steric brake. Once the first ordinary rewrite closes grandparent returns across the tree, every nonleaf vertex at depth at least **7** acquires a strictly increasing **2-edge** witness running through its children back to its parent (**Interior Blocking and Leaf Proposals** <Ref id="19.4.2" label="§19.4.2" />). Attempting to close either missing chord into such an interior target immediately creates an opposing downward arrow from its grandparent, locking the three vertices into a forbidden mediated cycle and excluding these additions before a single acceptance probability is evaluated (**Axiom 3 Acyclic Effective Causality** <Ref id="2.7.1" label="§2.7.1" />).

At the terminal leaf shell, this causal feedback loses its upward return channel. A leaf carries an outgoing return to its grandparent at height **1**, yet possesses no descendants capable of mediating influence back to its parent. Both surviving candidate sources target the leaf cleanly from distinct structural tiers: the neighboring-branch source at depth $d - 1$ carries only zero-height incoming tree edges and proposes a height-**1** chord, whereas the fourth-ancestor source at depth $d - 4$ carries height-**1** returns and proposes a height-**2** chord (**Creation Timestamp** <Ref id="1.4.4" label="§1.4.4" />). Because the leaf's sole outgoing link has height **1**, neither chord can extend into an ascending outgoing witness, keeping every leaf a strict mediated sink even under full simultaneous merging.

This sharp bulk-versus-boundary split reframes how spatial locality operates during early graph evolution. Every deep addition terminates at a leaf, but one of its two possible sources lies **4** generations above it. The bounded neighborhood of the seed requires its own inventory. Any observational coarse-graining restricted solely to a thin outer shell misses those long-range ancestral proposals entirely, confirming that boundary creation couples directly to the interior causal skeleton established prior to ignition.

---

### 19.4.3 Lemma: Survival of Triangles with Shared Sides {#19.4.3}

:::info[**Joint Survival by Enumeration of Shared Sides**]
:::

Let $T_v=(P^2(v),P(v),v)$ be an old triangle with $D(v)\ge10$ and $j=d-D(v)$. Then with deletion probabilities $Q_0=q_{10}$, $Q_1=q_{16}$, $Q_j=q_{20}$ for $j\ge2$ and $u_j=1-Q_j/3$, its second-rewrite survival probability is

$$
S_0=(1-Q_0)u_0u_1,\qquad S_j=(1-Q_j)u_ju_{j+1}u_{j-1}^2\quad(j\ge1).
$$

### 19.4.3.1 Proof: Survival of Triangles with Shared Sides {#19.4.3.1}

:::tip[**Joint Survival via Enumeration of Shared Sides**]
:::

**I. Incidence by Generation**

Every old triangle here has two outward steps and one return (**First-Rewrite Triangle Count after a Root Seed** <Ref id="19.1.7" label="§19.1.7" />). A vertex occurs as deepest vertex once, as parent once per child and as grandparent once per grandchild. With $j$ measured upward from the leaves, its incidence is

$$
s_j=1+2\mathbf1_{j\ge1}+4\mathbf1_{j\ge2}
=\begin{cases}1&j=0,\\3&j=1,\\7&j\ge2.\end{cases}
$$

**II. Deletion Stress**

The frozen law (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />) assigns $p_s=e^{-\mu s}$ to additions and $q_s=\min\{1,(1+\lambda s)p_s/2\}$ to deletion at stress $s$. For $T_v$ the three incidences give

$$
s_j+s_{j+1}+s_{j+2}-1=
\begin{cases}
1+3+7-1=10&j=0,\\
3+7+7-1=16&j=1,\\
7+7+7-1=20&j\ge2.
\end{cases}
$$

**III. Exposure of Each Side**

Put $b=P(v)$ and $x=P(b)$. For a tree edge $y\to z$ to occur in an old triangle it must be the lower edge of $T_z$ or the upper edge of $T_w$ for a child $w$ of $z$. A return identifies its own deepest vertex uniquely. Removing $T_v$ itself leaves

| Side | Other triangles selecting that side | Avoidance probability |
| --- | --- | --- |
| $x\to b$ | $T_b$ and the triangle of the sibling of $v$ | $u_{j+1}u_j$ |
| $b\to v$ | $T_w$ for each child $w$ of $v$ | **1** at a leaf, otherwise $u_{j-1}^2$ |
| $v\to x$ | None | **1** |

**IV. Joint Event**

The listed trials have distinct deepest vertices. Each threatens one specified edge with probability $Q_i/3$. In contrast, every nonidle choice of $T_v$ removes a required side, so its avoidance probability is $1-3(Q_j/3)=1-Q_j$. No frozen addition can restore an edge present at the start of this tick. Independence now gives

$$
\Pr(T_v\text{ survives})=(1-Q_j)u_{j+1}u_j
\begin{cases}1&j=0,\\u_{j-1}u_{j-1}&j\ge1.\end{cases}
$$

Q.E.D.

### 19.4.3.2 Commentary: Shared-Support Deletion Exposure {#19.4.3.2}

:::info[**Correlated Volume Loss from a Shared Tree Edge**]
:::

Evaluating geometric persistence across the second rewrite exposes why discrete triangle survival cannot be modeled as an independent site-by-site decay process. Every active **3-cycle** has its own deletion trial (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />). When the trial triggers it selects **1** of its **3** sides uniformly. Removing a single shared tree edge simultaneously destroys every neighboring triangle resting on that link (**Survival of Triangles with Shared Sides** <Ref id="19.4.3" label="§19.4.3" />). An intact triangle whose own deletion trial remains completely idle can still vanish because an adjacent sibling or descendant triangle excises their shared supporting edge.

This shared-support vulnerability interacts non-trivially with the radial stress hierarchy generated during the first rewrite. Vertices deep in the interior participate in **7** active triangles, whereas leaf parents participate in **3** and terminal leaves participate in **1**, producing distinct deletion stresses of **10**, **16**, and **20** across successive shells. Because the exponential steric brake dampens deletion probabilities more strongly at higher stress, deeply embedded bulk triangles experience far lower individual trigger rates than lightly stressed boundary triangles, even though interior links face competition from up to **4** neighboring trials.

Replacing this layered survival profile with a single spatially averaged stress erases the dominant physical driver of early contraction. Terminal triangles account for half the limiting first-rewrite count while suffering the weakest steric protection, pulling the global survival fraction sharply downward relative to the protected bulk. Accurate continuum closures for early graph relaxation must therefore account for both radial stress gradients and correlated edge excision across overlapping **3-cycles**.

---

### 19.4.4 Lemma: Expected Births at the Leaf Boundary {#19.4.4}

:::info[**New Leaf Triangles by Support and Deletion Exposure**]
:::

For any passing first graph on the complete root-seeded fragment of depth $d\ge15$, the expected number of new triangles per leaf before the second batch test is $B=p_{11}u_0^3u_1+p_{15}u_0u_2$.

### 19.4.4.1 Proof: Expected Births at the Leaf Boundary {#19.4.4.1}

:::tip[**New Leaf Triangles via Support and Deletion Exposure**]
:::

**I. Classification of Births**

Let $v$ be a leaf, $x=P^2(v)$, $u$ the child of $x$ other than $P(v)$, and $y=P^2(x)$. Every new edge in this region ends at a leaf (**Interior Blocking and Leaf Proposals** <Ref id="19.4.2" label="§19.4.2" />). After an edge ending at $v$ the next step in a triangle must be $v\to x$. No new edge starts at $x$ because the sources have depths $d-1$ and $d-4$, whereas $D(x)=d-2$. The old successors of $x$ are exactly its two children and its grandparent.

$$
\operatorname{Out}_{G_1}(x)=\{P(v),u,y\}.
$$

The edge $P(v)\to v$ is already present, so the first choice gives only the old triangle $T_v$. The other two choices exhaust the new cycles, each with one new edge

$$
(u,v,x),\qquad(y,v,x).
$$

**II. Neighboring Branch**

The first path visits depths $d-1,d,d-2$. The incidence list (**Survival of Triangles with Shared Sides** <Ref id="19.4.3" label="§19.4.3" />) gives addition stress $3+1+7=11$. The return $v\to x$ is exposed only to $T_v$. The side $x\to u$ is exposed to $T_u$ and to the two triangles of the children of $u$. Since $u\ne P(v)$, the leaf $v$ lies in the other child subtree of $x$. The indices $u$ and its two distinct children all lie in the subtree rooted at $u$. Thus the **4** deepest-vertex indices are distinct and the trials are independent. The joint probability is

$$
\Pr((u,v,x)\text{ born})=p_{11}\underbrace{u_0}_{v\to x}
\underbrace{u_1u_0u_0}_{x\to u}=p_{11}u_0^3u_1.
$$

**III. Fourth Ancestor**

For the second path the depth list is $d-4,d,d-2$, so the stress is $7+1+7=15$. The two supports $v\to x$ and $x\to y$ are returns. Their respective trials are $T_v$ and $T_x$, with $d-D(x)=2$. Hence

$$
\Pr((y,v,x)\text{ born})=p_{15}(1-Q_0/3)(1-Q_2/3)=p_{15}u_0u_2.
$$

**IV. Sum of Indicators**

Write $I_u,I_y$ for the indicators of the two births. Both require $v\to x$. Linearity counts both births when the shared support survives and both proposals succeed.

$$
B=\mathbb E(I_u+I_y)=\Pr(I_u=1)+\Pr(I_y=1)
=p_{11}u_0^3u_1+p_{15}u_0u_2.
$$

Q.E.D.

### 19.4.4.2 Commentary: Boundary Asymmetry in Second-Tick Creation {#19.4.4.2}

:::info[**Creation Cost and Deletion Risk at the Leaf Boundary**]
:::

The **2** admissible birth channels terminating at each leaf illustrate a clean microscopic trade-off between steric creation suppression and concurrent deletion hazard (**Expected Births at the Leaf Boundary** <Ref id="19.4.4" label="§19.4.4" />). Closing a triangle from the neighboring branch visits depths $d - 1$, $d$, and $d - 2$ for a combined addition stress of **11**, enjoying a higher bare acceptance probability than the fourth-ancestor chord at stress **15**. That steric advantage is partially offset during the deletion stage: the neighboring branch's tree support $x \to u$ lies inside **3** active old triangles, exposing the nascent loop to **4** distinct deletion trials before the output slice is recorded.

By contrast, the fourth-ancestor channel pays a steeper exponential acceptance penalty yet rests exclusively on **2** dedicated grandparent returns that belong to no sibling triangles. Each supporting return faces only a single deletion trial, giving the deeper ancestral closure cleaner survival conditional on acceptance. At the reference parameters the ratio of the two contributions is $0.010362/0.002372\approx4.37$. Their sum gives about **0.0127** births per leaf.

Both candidate births also depend jointly on the survival of the leaf's own return edge $v \to x$. While linearity of expectation sums the two channel means cleanly regardless of this shared link, the common support introduces positive covariance between the two local birth indicators. Writing $m_u,m_y$ for the two means, the joint probability is $m_um_y/u_0$ because the common avoidance factor occurs only once. The covariance before batch conditioning is $m_um_y(1/u_0-1)>0$.

---

### 19.4.5 Lemma: Concentration of the Second-Rewrite Count {#19.4.5}

:::info[**Concentration by Bounded Trial Overlap**]
:::

Let $d\to\infty$ along the complete seeded trees, conditioning on $A_2$. Then the probability limit of $C_2/N$ is $\rho_2=(S_0+B)/2+S_1/4+(S_2+S_3)/8$, with probability $O(N^{-1})$ of exceeding any fixed positive absolute error.

### 19.4.5.1 Proof: Concentration of the Second-Rewrite Count {#19.4.5.1}

:::tip[**Concentration via Bounded Trial Overlap**]
:::

**I. Removing the Exceptional Region**

Fix any passing first graph. Count the surviving $T_v$ with $D(v)\ge10$ and all leaf births in $Y$. All other new edges (**Interior Blocking and Leaf Proposals** <Ref id="19.4.2" label="§19.4.2" />) have endpoints of depth at most **8**. Every endpoint of a leaf addition has depth at least $d-4\ge15-4=11>10$. Such an addition cannot meet a shallow new edge, whereas any two edges of a triangle share a vertex. A third vertex joined to a shallow endpoint by an old edge has depth at most $8+2=10$. All excluded old triangles also lie in this region. With $M=3\cdot2^{10}-2$ vertices through depth **10**, counting ordered triples gives

$$
0\le C_2-Y\le M^3.
$$

**II. Weights of the Generations**

Each nonterminal vertex below the root has **2** children. The complete-level count (**Discrete Friedmann Scaling and Separation** <Ref id="19.2.9" label="§19.2.9" />) gives $L_j=3\cdot2^{d-j-1}=(N+2)/2^{j+1}$ vertices at distance $j$ above the leaves. The remaining indexed vertices have count

$$
\sum_{k=10}^{d-3}3\cdot2^{k-1}
=3(2^{d-3}-2^9)=(N+2)/8-3\cdot2^9.
$$

For $j\ge3$ all three neighboring deletion rates equal $q_{20}$ (**Survival of Triangles with Shared Sides** <Ref id="19.4.3" label="§19.4.3" />). Combining the level counts with the mean births per leaf (**Expected Births at the Leaf Boundary** <Ref id="19.4.4" label="§19.4.4" />) gives

$$
\begin{aligned}
\mathbb E[Y\mid G_1]
&=L_0(S_0+B)+L_1S_1+L_2S_2+
[(N+2)/8-3\cdot2^9]S_3\\
&=(N+2)\rho_2-3\cdot2^9 S_3.
\end{aligned}
$$

**III. Uniform Fluctuation Estimate**

There are at most $N+2N=3N$ indicators. Each uses at most **5** trials. Associate each deletion trial with its deepest vertex and each addition with its leaf. For an old indicator these labels lie within tree distance **2** of its index by the side inventory. For a birth they are within **4** of its leaf, including the two children on the neighboring branch. Thus shared trials require index distance at most $4+4=8$. At distance **1** there are at most **3** neighbors, and each next shell has at most twice the previous size since one edge leads back. Hence a ball contains at most $H_8=1+3(1+2+\cdots+2^7)=1+3(2^8-1)$ labels.

There are at most **3** indicators per label. Disjoint trials are independent given $G_1$, and the absolute covariance of indicators is at most **1**. Summing only the possibly nonzero covariances gives

$$
\operatorname{Var}(Y\mid G_1)=\sum_{i,k}\operatorname{Cov}(I_i,I_k\mid G_1)
\le(3N)(3H_8)=9NH_8.
$$

Adding and subtracting $Y$ and its conditional mean, then applying Part II, gives

$$
\begin{aligned}
\left|\frac{C_2}{N}-\rho_2\right|
&\le\frac{|C_2-Y|}{N}+\frac{|Y-\mathbb E[Y\mid G_1]|}{N}
+\frac{|2\rho_2-3\cdot2^9 S_3|}{N}\\
&\le\frac{M^3+2\rho_2+3\cdot2^9S_3}{N}
+\frac{|Y-\mathbb E[Y\mid G_1]|}{N}.
\end{aligned}
$$

For fixed $\epsilon>0$, choose $N>2(M^3+2\rho_2+3\cdot2^9S_3)/\epsilon$. The first fraction is then below $\epsilon/2$. Chebyshev's inequality on the second term gives

$$
\begin{aligned}
\Pr(|C_2/N-\rho_2|>\epsilon\mid G_1)
&\le\Pr(|Y-\mathbb E[Y\mid G_1]|>\epsilon N/2\mid G_1)\\
&\le\frac{9NH_8}{(\epsilon N/2)^2}=\frac{36H_8}{N\epsilon^2}.
\end{aligned}
$$

**IV. Conditioning on Both Passes**

A specific first outcome retains the seed, accepts every ordinary return and rejects both extras (**Primordial Loop Nucleation and First Rewrite** <Ref id="19.1.9" label="§19.1.9" />). Its probability is independent of depth because all additional deep returns are compulsory. With $t=e^{-2\mu}$ this probability is

$$
\delta=(1-q_2)e^{-10\mu}t^3(1-t)^2>0.
$$

To verify the strict inequality in the seed deletion law (**First-Rewrite Acyclicity by Seed Location** <Ref id="19.1.8" label="§19.1.8" />), use $2\mu=\sqrt{2/\pi}>\sqrt{7/11}>0.7977$ since $\pi<22/7$ and $11(0.7977)^2=6.99957819<7$. For $x=0.7977$ each term after the first is its predecessor times $x/k$. Rounding the positive terms downward gives

$$
\begin{aligned}
e^{2\mu}&>\sum_{k=0}^6\frac{x^k}{k!}\\
&>1+0.7977+0.31816264+0.08459944\\
&\qquad+0.01687124+0.00269163+0.00035785\\
&=2.22038280>2.2203.
\end{aligned}
$$

In the series for $e$, successive terms after $1/6!$ have ratio at most $1/7$. Thus

$$
e\le\sum_{k=0}^5\frac1{k!}+\frac1{720}\sum_{j=0}^\infty7^{-j}
=\frac{326}{120}+\frac7{4320}=\frac{11743}{4320}<2.72.
$$

Consequently $e-1/2<2.22<e^{2\mu}$, so $q_2=(e-1/2)e^{-2\mu}<1$ and $\delta>0$.

On this full tree with all returns, every nonroot interior vertex points to its parent in $R$ via a child. The four support types now apply even near the root, omitting nonexistent ancestors. Any missing closure that starts its support at a nonleaf still creates the forbidden circuit, while leaf additions end at sinks. Deletions only remove witnesses. This first outcome therefore guarantees $A_2$. Averaging the uniform bound over passing first graphs and writing $E$ for the deviation event gives

$$
\Pr(E\mid A_2)=\frac{\Pr(E\cap A_2)}{\Pr(A_2)}
\le\frac{\Pr(E\cap A_1)}{\delta}
\le\frac{36H_8\Pr(A_1)}{\delta N\epsilon^2}
\le\frac{36H_8}{\delta N\epsilon^2}\to0.
$$

Q.E.D.

### 19.4.5.2 Commentary: Self-Averaging of the Second-Rewrite Retreat {#19.4.5.2}

:::info[**Boundary Weight in the Macroscopic Scale Retreat**]
:::

Aggregating survival and boundary creation across all generations establishes that the post-ignition volume retreat is a large-system limit in conditional probability (**Concentration of the Second-Rewrite Count** <Ref id="19.4.5" label="§19.4.5" />). Because each tree level doubles in population, the outer leaf generation carries **1/2** of the asymptotic vertex weight, the next two interior shells carry **1/4** and **1/8**, and the entire deep bulk carries only the remaining **1/8**. Weighting the exact generation survival factors and leaf births by these geometric fractions drives $C_2/N$ in probability to $\rho_2 \approx 0.85595$, corresponding to a modest **5.05%** contraction in volume-based scale ($a_2/a_1 \approx 0.94947$) relative to the first positive post-rewrite scale.

Even though shared-edge deletions couple adjacent triangles locally, the finite reach of the frozen trial law prevents long-range fluctuations from destabilizing the global average. Before batch selection, any two deep indicators sharing a deletion or addition trial must lie within tree distance **8**, restricting nonzero covariances to a uniformly bounded neighborhood $H_8$ around every label. The variance of the deep count is at most proportional to $N$. Dividing its standard deviation by $N$ gives a fluctuation scale of order at most $\sqrt N/N=N^{-1/2}$.

Crucially, this law of large numbers survives conditioning on global causal admissibility through both rewrites. Exhibiting a single depth-independent passing first outcome with positive probability $\delta > 0$ that guarantees universal second-batch passage ensures that conditioning on $A_2$ can amplify tail deviations by at most a constant factor $1/\delta$. The resulting concentration theorem separates genuine statistical typicality on large trees from rare finite-size fluctuations, while showing that even the contribution from all nonleaf triangles falls from **0.50** to **0.4602** cycles per total vertex.

---

### 19.4.6 Lemma: Collision of Individually Admissible Additions {#19.4.6}

:::info[**A Third-Batch Circuit by Joint Closure of Two Paths**]
:::

For any passing first graph on the complete seeded tree with $d\ge15$, there exists a positive-probability second-rewrite configuration in a depth-four descendant tree admitting two individually legal third-rewrite additions whose simultaneous acceptance with specified surviving sides violates AEC whenever the second batch passes.

### 19.4.6.1 Proof: Collision of Individually Admissible Additions {#19.4.6.1}

:::tip[**A Third-Batch Circuit via Joint Closure of Two Paths**]
:::

**I. A Local Configuration**

Let $p$ have depth $d-4$. Select a child $r$, with children $a_1,a_2$. Write $b_1,b_2$ for the children of $a_1$ and $b_3,b_4$ for those of $a_2$. The children of $b_i$ are $l_{2i-1},l_{2i}$. Reject the two proposed additions to each of these **8** leaves (**Interior Blocking and Leaf Proposals** <Ref id="19.4.2" label="§19.4.2" />). Impose the following deletion choices on the old triangle trials indexed by their deepest vertices (**Survival of Triangles with Shared Sides** <Ref id="19.4.3" label="§19.4.3" />).

| Trial indices | Required choice |
| --- | --- |
| $l_1,l_2$ | Delete their own returns to $a_1$ |
| $b_1,b_2$ | Remain idle |
| $a_1,a_2$ | Avoid $r\to a_1,r\to a_2$ respectively |
| $b_3,b_4$ | Avoid $r\to a_2$ |
| $l_5$ | Avoid $l_5\to a_2$ |
| $l_3,l_4$ | Avoid $a_1\to b_2$ |

The only threats to $r\to a_1$ are $T_{a_1},T_{b_1},T_{b_2}$. For $i=1,2$ the edge $a_1\to b_i$ is exposed to $T_{b_i}$ and its two leaf trials, and $b_i\to r$ only to $T_{b_i}$. Thus both $(r,a_1,b_i)$ survive. The edges $b_1\to l_1,b_1\to l_2$ survive while the leaves lose their only exits. The analogous three threats to $r\to a_2$ all avoid it.

**II. First Candidate**

The successors of $b_1$ are $r,l_1,l_2$. Only $r$ reaches $a_2$ in one step. Thus $b_1\to r\to a_2$ uniquely supports the missing edge $a_2\to b_1$. The protected return $l_5\to a_2$ has height **1** and no higher edge enters $a_2$, giving the new edge height $1+1=2$ (**Creation Timestamp** <Ref id="1.4.4" label="§1.4.4" />).

The leaves below $b_1$ have no exits. The only other route starts with $b_1\to r$ at height **1**. Since $D(r)=d-3\notin\{d-1,d-4\}$ and $d-3>8$, neither a leaf addition nor a shallow addition starts at $r$. Its remaining exits are old edges of height at most **1**, so no increasing pair starts at $b_1$. All new increasing paths end at $b_1$, so this addition alone cannot complete a mediated circuit. Only $T_{b_1}$ remains at $b_1$. Neither $r$ nor $a_2$ can gain a leaf triangle by the support list (**Expected Births at the Leaf Boundary** <Ref id="19.4.4" label="§19.4.4" />). The addition stress is at most $1+7+7=15$.

**III. Second Candidate**

The sole edge entering $l_1$ is $b_1\to l_1$ at height **0**. Hence $a_1\to b_1\to l_1$ uniquely supports the missing return $l_1\to a_1$ at height **1**. Since $D(a_1)=d-2\notin\{d-1,d-4\}$ and $d-2>8$, no second-rewrite addition starts at $a_1$. All its exits have height at most **1**. The new return therefore contributes only $b_1\,R\,a_1$.

In the deep region, an increasing witness confined to first-output edges moves to the parent. A witness using a leaf addition ends at a leaf sink. Finally, after a shallow addition of height at least **1**, any further step must have height **2** and must itself be new. A leaf addition cannot supply that step because its source depth satisfies

$$
D(\text{source})\ge d-4\ge11>8\ge D(\text{shallow endpoint}).
$$

Thus a mediated chain entering the shallow region cannot descend again to a deep nonleaf. No chain from $a_1$ reaches its child $b_1$.

Both leaf triangles under $b_1$ disappear. Consequently $s(a_1)\le7-2=5$, $s(b_1)=1$ and $s(l_1)=0$, giving stress at most $5+1+0=6$. Neither candidate has a direct bypass or an existing reverse. The depth coloring (**Cycle Capacity under Depth Coloring** <Ref id="19.2.4" label="§19.2.4" />) rules out simultaneous reverse proposals.

**IV. Joint Witness**

Accept both candidates, leave $T_{b_1}$ idle and protect $r\to a_2$ against every incident deletion. The side $b_1\to l_1$ belongs to no current triangle, and the other required sides at $b_1$ belong only to $T_{b_1}$. The surviving paths give

$$
\begin{array}{c|c|c}
\text{path}&\text{heights}&\text{arrow}\\ \hline
r\to a_2\to b_1&(0,2)&r\,R\,b_1\\
b_1\to l_1\to a_1&(0,1)&b_1\,R\,a_1\\
a_1\to b_1\to r&(0,1)&a_1\,R\,r
\end{array}
$$

Their composition gives $r\,R^+\,r$. Each required acceptance has positive probability, every rejected leaf addition has positive stress and all specified deletion choices have positive mass under the frozen product law (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />).

Q.E.D.

### 19.4.6.2 Commentary: Local Versus Simultaneous Causal Closure {#19.4.6.2}

:::info[**A Causal Circuit from Two Locally Safe Choices**]
:::

Constructing an explicit **16-vertex** collision block demonstrates why local per-candidate admissibility cannot guarantee global causal preservation under synchronous parallel updates (**Collision of Individually Admissible Additions** <Ref id="19.4.6" label="§19.4.6" />). After the second rewrite excises both leaf returns below $b_1$, that vertex temporarily becomes a mediated sink, allowing the cross-branch chord $a_2 \to b_1$ at height **2** to pass its individual causal test cleanly. Simultaneously, the bare leaf return $l_1 \to a_1$ at height **1** passes its own individual test because no existing mediated chain descends from $a_1$ to $b_1$.

When the parallel merge accepts both chords on the same frozen snapshot, each addition invalidates the safety condition relied upon by the other. The height-**2** chord injects $r\,R\,b_1$, the restored return injects $b_1\,R\,a_1$, and the surviving interior triangle supplies $a_1\,R\,r$, closing the mediated circuit $r\,R^+\,r$ without creating any reciprocal edge pair. The reciprocal filter detects opposite edges. A circuit of effective influence requires a separate test (**Axiom 3 Acyclic Effective Causality** <Ref id="2.7.1" label="§2.7.1" />).

Because every preparation trial and third-tick collision witness lies strictly inside a compact depth-**4** subtree isolated from the seed neighborhood, the collision depends on zero global coordination across the universe. Protecting the few supporting sides during the third rewrite makes the causal breakdown completely insensitive to arbitrary additions or deletions elsewhere on the graph, enabling the exact same failure mechanism to replicate independently across every disjoint branch of a deep tree.

---

### 19.4.7 Lemma: Survival Bound from Disjoint Neighborhoods {#19.4.7}

:::info[**Whole-Fragment Survival by Disjoint Descendant Trials**]
:::

For any first output satisfying $A_1$ at depth $d\ge15$, the probability of passing through rewrite **3** is at most $\exp[-(N+2)\eta\zeta/48]$, where $\eta=(q_{10}/3)^2(1-q_{16})^2(1-q_{10}/3)^7(1-p_{11})^{16}$ and $\zeta=p_{21}(1-q_4)(1-q_2/3)^3$.

### 19.4.7.1 Proof: Survival Bound from Disjoint Neighborhoods {#19.4.7.1}

:::tip[**Whole-Fragment Survival via Disjoint Descendant Trials**]
:::

**I. Independent Preparations**

Use only the two root branches outside the seed branch. Each doubles at every generation after depth **1**. At depth $d-4$ the number of possible block parents (**Collision of Individually Admissible Additions** <Ref id="19.4.6" label="§19.4.6" />) is

$$
K=2\cdot2^{d-4-1}=2^{d-4}=\frac{3\cdot2^d}{48}=\frac{N+2}{48}.
$$

Choose one $r$ per parent. Distinct parents have disjoint descendant sets. Even the fourth-ancestor source of a leaf proposal is its own block's $p$. The trial indices in the preparation table therefore belong to disjoint sets on the frozen graph (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />).

**II. Preparation Probability**

For $s\ge2$, let $f(z)=(z-1)/(2z-1)$ for $z>1$. The logarithmic derivative of the unclipped deletion probability satisfies

$$
\frac{\mathrm d}{\mathrm ds}\log[(1+\lambda s)e^{-\mu s}/2]
=\frac{\lambda}{1+\lambda s}-\mu
\le f(e)-\frac1{\sqrt{2\pi}}.
$$

The derivative $f'(z)=[(2z-1)-2(z-1)]/(2z-1)^2=1/(2z-1)^2$ is positive. The series bound $e<2.72$ and $\pi<22/7$ therefore give

$$
\begin{aligned}
f(e)&<f(2.72)=1.72/4.44<0.388
&&\text{since }0.388(4.44)=1.72272,\\
2\pi&<44/7<6.29<6.3001=2.51^2,\\
\mu&>1/2.51>0.398
&&\text{since }0.398(2.51)=0.99898.
\end{aligned}
$$

Thus the derivative is less than $0.388-0.398=-0.010$. Since $q_2<1$, clipping never intervenes for $s\ge2$.

The preparation uses **2** specified cuts, **2** idle choices, $2+2+1+2=7$ single-side protections and $8\cdot2=16$ rejections. The old deletion stresses are at least **10** and each rejected proposal has stress at least **11** (**Expected Births at the Leaf Boundary** <Ref id="19.4.4" label="§19.4.4" />). Thus for the preparation indicator $I_i$,

$$
\Pr(I_i=1\mid G_1)\ge
(q_{10}/3)^2(1-q_{16})^2(1-q_{10}/3)^7(1-p_{11})^{16}=\eta.
$$

**III. Conditional Collision Probability**

Fix a passing second graph with a prepared block. The two addition stresses sum to at most $15+6=21$. The surviving $T_{b_1},T_{b_2}$ give the deletion stress of $T_{b_1}$ a lower bound $2+2+1-1=4$. The side $r\to a_2$ joins depths $d-3$ and $d-2$. In a new leaf triangle the nonleaf depths are either $(d-2,d-1)$ or $(d-2,d-4)$, so no such triangle contains $r$. Shallow additions cannot reach the block. Among old triangles $r\to a_2$ can be the lower tree side only in $T_{a_2}$ and the upper side only in $T_{b_3}$ or $T_{b_4}$. This leaves at most **3** threats. Each active triangle has stress at least $1+1+1-1=2$. The disjoint trials therefore give

$$
\Pr(\text{specified collision}\mid G_2,I_i=1,A_2)
\ge e^{-\mu(15+6)}(1-q_4)(1-q_2/3)^3=\zeta>0.
$$

**IV. Survival across the Fragment**

Conditional on the whole second outcome, third-rewrite trial sets for prepared blocks are disjoint. Failure of the second batch already contributes zero to survival. Dropping its pass indicator before averaging avoids any independence assumption after selection. Using $1-x\le e^{-x}$,

$$
\begin{aligned}
\Pr(A_3\mid G_1)
&\le\mathbb E\left[\mathbf1_{A_2}\prod_{i=1}^K(1-\zeta I_i)\mid G_1\right]\\
&\le\prod_{i=1}^K\mathbb E[1-\zeta I_i\mid G_1]\\
&=\prod_{i=1}^K[1-\zeta\Pr(I_i=1\mid G_1)]\\
&\le(1-\eta\zeta)^K\le e^{-K\eta\zeta}.
\end{aligned}
$$

Q.E.D.

### 19.4.7.2 Commentary: Extensive Filtering and Local Observation {#19.4.7.2}

:::info[**Global Survival and the Experience of a Local Observer**]
:::

Although the lower bound $\eta\zeta \approx 2.26 \times 10^{-8}$ for triggering the specified third-rewrite collision inside any single **16-vertex** block is tiny, the exponential branching of a complete Bethe tree packs $(N+2)/48$ pairwise vertex-disjoint copies strictly outside the seed branch (**Survival Bound from Disjoint Neighborhoods** <Ref id="19.4.7" label="§19.4.7" />). Averaging the independent trial bounds over the preparations in all $K$ blocks bounds the whole-fragment third-batch pass probability $\Pr(A_3 \mid A_1)$ below $\exp[-(N+2)\eta\zeta/48]$, driving simultaneous global admissibility exponentially to zero as system size $N$ grows.

This extensive collapse highlights a decisive operational distinction between whole-fragment auditing and local physical observation. A causal collision occurring in a distant branch disqualifies the entire global snapshot under the strict whole-fragment test $A_3$, even when a bounded observation region elsewhere on the graph executes a completely valid local transition. Global survival bounds therefore diagnose a scaling property of un-repaired synchronous batch merging across extensive volumes rather than a physical termination of local geometric evolution.

Equally important, this obstruction clarifies why raw post-failure dynamics cannot be extrapolated silently into a physical exit or thermal reheating phase. Discarding failed global realizations, resampling failed batches, and applying local conflict resolution define distinct stochastic kernels with different long-time statistics. Isolating the exact exponential survival bound under the original frozen product law (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />) keeps these mathematical boundaries transparent without importing an unstated batch-repair postulate.

---

### 19.4.8 Lemma: Frictionless Growth and Its Interval of Validity {#19.4.8}

:::info[**Frictionless Drift by Reciprocal Density Integration**]
:::

Let $\rho(0)=\rho_0>0$ in the unpumped, frictionless scalar model with quadratic deletion suppressed. Then $\rho(t)=[18+(\rho_0^{-1}-18)e^{t/2}]^{-1}$ on its maximal forward interval, which is infinite for $\rho_0\le1/18$ and ends at $t_*=2\log[18\rho_0/(18\rho_0-1)]$ otherwise.

### 19.4.8.1 Proof: Frictionless Growth and Its Interval of Validity {#19.4.8.1}

:::tip[**Frictionless Drift via Reciprocal Density Integration**]
:::

**I. Removing the Three Terms**

The scalar flux (**Macroscopic Evolution** <Ref id="5.2.2" label="§5.2.2" />) includes a source, exponential damping and enhanced deletion (**Transcendental Balance** <Ref id="5.4.1" label="§5.4.1" />). Setting $\Lambda=\mu=\lambda=0$ in that comparison equation alone gives

$$
\dot\rho=(0+9\rho^2)e^0-\tfrac12\rho(1+0)
=\rho(9\rho-\tfrac12).
$$

For positive density the sign changes at $9\rho=1/2$, or $\rho=1/18$.

**II. Linearization**

While $\rho>0$ put $y=1/\rho$. Then

$$
\dot y=-\rho^{-2}\dot\rho=-9+\tfrac12\rho^{-1}=\tfrac12(y-18),
\quad
\frac{\mathrm d}{\mathrm dt}\big[e^{-t/2}(y-18)\big]
=e^{-t/2}[\dot y-(y-18)/2]=0.
$$

**III. Initial Value**

Evaluating the conserved expression at the initial reading, multiplying by $e^{t/2}$ and inverting gives

$$
\begin{aligned}
e^{-t/2}(y(t)-18)&=e^0(y(0)-18)=\rho_0^{-1}-18,\\
y(t)-18&=(\rho_0^{-1}-18)e^{t/2},\\
\rho(t)&=\frac1{y(t)}=\frac1{18+(\rho_0^{-1}-18)e^{t/2}}.
\end{aligned}
$$

For $\rho_0<1/18$ the denominator increases from a positive value. At equality it stays at **18**.

**IV. First Pole**

Above threshold the denominator decreases strictly. Its first zero satisfies

$$
(18-\rho_0^{-1})e^{t_*/2}=18
\Longrightarrow
t_*=2\log\frac{18}{18-\rho_0^{-1}}
=2\log\frac{18\rho_0}{18\rho_0-1}>0.
$$

The density diverges as $t\uparrow t_*$. No finite positive solution extends through this endpoint. On the growing branch $\mathrm d(\dot\rho/\rho)/\mathrm dt=9\dot\rho>0$, so the initial fractional rate changes immediately.

Q.E.D.

### 19.4.8.2 Commentary: Idealized Autocatalysis and Pole Boundaries {#19.4.8.2}

:::info[**Physical Limits of the Frictionless Density Pole**]
:::

Stripping away the vacuum source, exponential steric braking, and catalytic deletion stress from the continuum rate equation (**Macroscopic Evolution** <Ref id="5.2.2" label="§5.2.2" />) leaves a useful comparison model. It isolates the bare competition between quadratic autocatalysis $9\rho^2$ and linear decay $-\rho/2$ (**Frictionless Growth and Its Interval of Validity** <Ref id="19.4.8" label="§19.4.8" />). Below the unstable threshold $\rho_0 = 1/18 \approx 0.0556$, linear loss overwhelms sparse precursor pairing and drives the density smoothly to zero; above $\rho_0 = 1/18$, quadratic self-reinforcement dominates and accelerates the fractional growth rate $\dot{\rho}/\rho = 9\rho - 1/2$ monotonically along the trajectory.

Linearizing the reciprocal density $y = 1/\rho$ exposes both the analytical tractability and the strict physical limits of this frictionless approximation. Because the denominator $18 + (\rho_0^{-1} - 18)e^{t/2}$ vanishes at the finite pole time $t_* = 2\ln[18\rho_0/(18\rho_0 - 1)]$, the unconstrained supercritical trajectory diverges to infinite density in finite coordinate time. On any fixed finite graph carrier, however, depth coloring bounds the cycle population by $N^3/27$ (**Cycle Capacity under Depth Coloring** <Ref id="19.2.4" label="§19.2.4" />), so the comparison solution exceeds the accessible density before the pole.

Keeping this reduced toy drift distinct from the full equilibrium equation (**Transcendental Balance** <Ref id="5.4.1" label="§5.4.1" />) prevents two common misinterpretations. First, the unstable root $1/18$ neither governs microscopic tree ignition nor replaces the homeostatic attractor $\rho^* \approx 0.037061$ of the driven equation. Second, because $\dot{\rho}/\rho$ grows strictly along the supercritical branch, frictionless fixed-carrier autocatalysis does not by itself hold the expansion rate constant; stabilizing $r = 9\rho_0 - 1/2$ into pure de Sitter growth requires coupling cycle production to an explicit dilution mechanism.

---

### 19.4.9 Lemma: Population Balance for Self-Similar Expansion {#19.4.9}

:::info[**Constant Density by Production and Dilution Balance**]
:::

Let $C=N\rho$ be a positive differentiable population with $\dot C=NF(\rho)$, $N>0$ and locally Lipschitz flux $F$. Then $\rho(t)\equiv\rho_0$ from initial density $\rho_0>0$ if and only if $\dot N/N=F(\rho_0)/\rho_0$ throughout the interval.

### 19.4.9.1 Proof: Population Balance for Self-Similar Expansion {#19.4.9.1}

:::tip[**Constant Density via Production and Dilution Balance**]
:::

**I. Population Equation**

Here $F$ measures net cycle production per label per unit proper time. Differentiating the ratio used for the graph density (**Conservation of the Ambient Vertex Population** <Ref id="19.2.3" label="§19.2.3" />) gives

$$
\dot\rho=\frac{N\dot C-C\dot N}{N^2}
=\frac{\dot C}{N}-\frac CN\frac{\dot N}{N}
=F(\rho)-\rho\frac{\dot N}{N}.
$$

**II. Necessary Growth**

If $\rho=\rho_0$ is constant, then

$$
0=F(\rho_0)-\rho_0\dot N/N
\Longrightarrow \dot N/N=F(\rho_0)/\rho_0=:r.
$$

For the simplified production law (**Frictionless Growth and Its Interval of Validity** <Ref id="19.4.8" label="§19.4.8" />) this becomes $r=(9\rho_0^2-\rho_0/2)/\rho_0=9\rho_0-1/2$.

**III. Sufficiency**

Suppose $\dot N/N=r$. The constant function $\rho_0$ solves $\dot\rho=F(\rho)-r\rho$ because $F(\rho_0)-r\rho_0=0$. In a neighborhood with Lipschitz constant $L$,

$$
|(F(x)-rx)-(F(y)-ry)|\le |F(x)-F(y)|+|r||x-y|
\le(L+|r|)|x-y|.
$$

Local uniqueness for the scalar initial-value problem therefore identifies every solution through $\rho_0$ with the constant one on their common interval.

**IV. Total Count**

Integrating the population rate from the initial reading and using the constant density gives

$$
\begin{aligned}
\log\frac{N(t)}{N(0)}&=\int_0^t r\,\mathrm ds=rt
\quad\Longrightarrow\quad N(t)=N(0)e^{rt},\\
\frac{C(t)}{C(0)}&=\frac{N(t)\rho_0}{N(0)\rho_0}
=\frac{N(0)e^{rt}\rho_0}{N(0)\rho_0}=e^{rt}.
\end{aligned}
$$

For fixed labels the left side of the growth condition $\dot N/N=r$ vanishes, so a constant positive density requires zero net production.

Q.E.D.

### 19.4.9.2 Commentary: Substrate Dilution and Vertex Growth {#19.4.9.2}

:::info[**Dilution Required for a Constant Operating Density**]
:::

Differentiating the intensive density $\rho = C/N$ separates local cycle production from volumetric substrate expansion into the exact balance $\dot{\rho} = F(\rho) - \rho(\dot{N}/N)$ (**Population Balance for Self-Similar Expansion** <Ref id="19.4.9" label="§19.4.9" />). Maintaining a constant positive operating density $\rho(t) \equiv \rho_0$ while cycles proliferate at net per-label rate $F(\rho_0) > 0$ is mathematically equivalent to expanding the vertex denominator at the matching fractional rate $\dot{N}/N = F(\rho_0)/\rho_0 = r$. Without that matching dilution term, positive production inevitably pushes $\rho$ away from $\rho_0$ rather than sustaining a self-similar plateau.

This equivalence exposes the precise structural interface separating continuum self-similar inflation from the fixed-carrier microscopic kernel. The frozen kernel selects edges on the existing labels (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />). The ambient vertex set remains invariant across every finite tick (**Conservation of the Ambient Vertex Population** <Ref id="19.2.3" label="§19.2.3" />), forcing $\dot{N}/N = 0$ on the entire fragment and prohibiting any positive-production stationary state at fixed global carrier size. Even if an observer defines a dynamically enlarging measurement window that sweeps additional pre-existing labels across its boundary, the production balance must then incorporate the boundary flux of both vertices and active **3-cycles** entering the window.

Stating this population law as an exact necessary and sufficient condition converts an implicit continuum assumption into a sharp quantitative audit. Any microscopic mechanism proposed to realize self-similar constant-density expansion must supply an independent source of denominator growth matching $F(\rho_0)/\rho_0$ in the same proper clock, rather than inferring vertex creation retrospectively from an assumed exponential trajectory.

---

### 19.4.10 Lemma: De Sitter Scaling at Constant Per-Capita Growth {#19.4.10}

:::info[**De Sitter Expansion by Integration of the Fractional Rate**]
:::

Let a positive differentiable cycle history obey the volume postulate in proper time. Then $\dot C/C=r>0$ constant is equivalent to $a(t)=a(t_0)e^{r(t-t_0)/3}$, with $H=r/3$ and $\ddot a/a=r^2/9$.

### 19.4.10.1 Proof: De Sitter Scaling at Constant Per-Capita Growth {#19.4.10.1}

:::tip[**De Sitter Expansion via Integration of the Fractional Rate**]
:::

**I. Fractional Growth**

For $C>0$ the logarithm is differentiable. With $r$ constant,

$$
\log C(t)-\log C(t_0)=\int_{t_0}^t\frac{\dot C(s)}{C(s)}\,\mathrm ds
=r(t-t_0)
\Longrightarrow C(t)/C(t_0)=e^{r(t-t_0)}.
$$

**II. Volume Conversion**

The constants in the volume assignment (**Volume-Complexity Link** <Ref id="19.2.1" label="§19.2.1" />) cancel between readings. Taking the positive root gives

$$
\frac{a(t)}{a(t_0)}
=\left(\frac{b^3C(t)/V_0}{b^3C(t_0)/V_0}\right)^{1/3}
=(e^{r(t-t_0)})^{1/3}=e^{r(t-t_0)/3}.
$$

**III. Converse**

Starting from this scale history, differentiation and the kinematic identity (**Discrete Friedmann Scaling and Separation** <Ref id="19.2.2" label="§19.2.2" />) give

$$
\dot a=a(t_0)\frac r3 e^{r(t-t_0)/3}=\frac r3a(t),
\quad H=\frac{\dot a}a=\frac r3,\qquad \frac{\dot C}C=3H=r.
$$

**IV. Acceleration and Duration**

Differentiating once more and solving for the elapsed time of one e-fold give

$$
\frac{\ddot a}{a}=\frac r3\frac{\dot a}a=\frac{r^2}{9}>0,\qquad
1=\log(a(t)/a(t_0))=\frac r3(t-t_0)
\Longrightarrow t-t_0=3/r.
$$

Q.E.D.

### 19.4.10.2 Calculation: De Sitter Scale Factor Growth {#19.4.10.2}

:::note[**Exponential Scale Growth via Balanced Production**]
:::

Verification of the constant-rate law (**De Sitter Scaling at Constant Per-Capita Growth** <Ref id="19.4.10.1" label="§19.4.10.1" />) under population balance (**Population Balance for Self-Similar Expansion** <Ref id="19.4.9" label="§19.4.9" />) is based on the following protocols:

1.  **Parameters:** The comparison starts at $\rho_0=0.06$, so $r=9(0.06)-0.5=0.54-0.5=0.04$.
2.  **Population:** With $N(0)=100$ and $C(0)=6$, the population comparison uses $N(t)=100e^{rt}$ and $C(t)=6e^{rt}$. The net production per label is compared with the dilution rate at each reading.
3.  **Duration:** The interval $3/r=3/0.04=75$ sets the time unit for successive e-fold measurements.

```python
# §19.4.10.2  -  De Sitter Scale Factor Growth
from math import exp, log, isclose

rho = 0.06
r = 9 * rho - 0.5
print("time    N/N0       C/C0       density    a/a0      e-folds")
for k in range(5):
    t = 3 * k / r
    n = 100 * exp(r*t)
    c = 6 * exp(r*t)
    density = c/n
    production = 9*density**2 - density/2
    assert isclose(production, r*density)
    scale = (c/6)**(1/3)
    assert isclose(c/n, rho) and isclose(log(scale), k)
    print(f"{t:4.0f} {n/100:11.4f} {c/6:11.4f} {c/n:9.4f} {scale:9.4f} {log(scale):8.4f}")
```

**Simulation Results:**

```text
time    N/N0       C/C0       density    a/a0      e-folds
   0      1.0000      1.0000    0.0600    1.0000   0.0000
  75     20.0855     20.0855    0.0600    2.7183   1.0000
 150    403.4288    403.4288    0.0600    7.3891   2.0000
 225   8103.0839   8103.0839    0.0600   20.0855   3.0000
 300 162754.7914 162754.7914    0.0600   54.5982   4.0000
```

**Conclusion:**
At $t=75$ the count ratio is $e^{0.04(75)}=e^3$ and the scale ratio is $(e^3)^{1/3}=e$. The readings confirm the scale law under the prescribed growth of the comparison population.

### 19.4.10.3 Diagram: De Sitter Expansion Phase Profile {#19.4.10.3}

:::note[**Scale History from a Constant Fractional Production Rate**]
:::

```text
Balanced comparison in proper time      r = 0.04

elapsed time           0          75         150         225
                       |-----------|-----------|-----------|
log(C/C0)              0           3           6           9
log(N/N0)              0           3           6           9
                       |           |           |           |
rho = C/N            0.06        0.06        0.06        0.06
                       |           |           |           |
log(a/a0)              0           1           2           3
a/a0                   1           e          e^2         e^3
```

### 19.4.10.4 Commentary: Emergent de Sitter Kinematics {#19.4.10.4}

:::info[**Kinematic Consequences of Exponential Growth**]
:::

Integrating the kinematic identity $3H = \dot{C}/C$ establishes that a constant positive fractional cycle growth rate $r$ is mathematically equivalent to exact exponential scale evolution $a(t) = a(t_0)e^{r(t-t_0)/3}$ with constant Hubble parameter $H = r/3$ and strictly positive acceleration $\ddot{a}/a = r^2/9$ (**De Sitter Scaling at Constant Per-Capita Growth** <Ref id="19.4.10" label="§19.4.10" />). The factor of **1/3** reflects the **3D** volumetric geometry of the volume assignment (**Volume-Complexity Link** <Ref id="19.2.1" label="§19.2.1" />). Each single e-fold of linear scale expansion requires the active **3-cycle** population to grow by $e^3 \approx 20.0855$, fixing the proper duration of **1** e-fold at exactly $3/r$.

This kinematic equivalence accommodates two physically distinct realizations that produce identical scale-factor curves over an overlapping window. A fixed-carrier region can temporarily sustain constant $\dot{C}/C$ only by allowing its intensive density $\rho$ to climb exponentially toward the depth-colored capacity ceiling (**Cycle Capacity under Depth Coloring** <Ref id="19.2.4" label="§19.2.4" />). A self-similar region holds $\rho = \rho_0$ constant by matching $\dot{N}/N = r$ (**Population Balance for Self-Similar Expansion** <Ref id="19.4.9" label="§19.4.9" />). Scale readings $a(t)$ alone cannot distinguish these two mechanisms without independent measurements of vertex count and intensive density.

Finally, deriving an exponential scale factor $a(t) \propto e^{Ht}$ fixes only the homogeneous temporal expansion profile of a coarse-grained volume observable. Recovering a full physical de Sitter spacetime manifold still requires verifying the spatial metric regularity and spectral criteria (**Conditions for Four-Dimensional Emergence** <Ref id="19.3.1" label="§19.3.1" />) and the appropriate spacetime curvature. A calibrated clock (**Lapse Function** <Ref id="14.1.1" label="§14.1.1" />) relates this history to the proper durations registered by an observer.

---

### 19.4.11 Proof: Early Cycle Growth and the Constant-Rate Test {#19.4.11}

:::tip[**Early Population Test via Conditional Concentration and Rate Comparison**]
:::

**I. Contributions to the Second Count**

For any passing first graph the interior exclusion (**Interior Blocking and Leaf Proposals** <Ref id="19.4.2" label="§19.4.2" />) confines deep births to leaves. The survival factors (**Survival of Triangles with Shared Sides** <Ref id="19.4.3" label="§19.4.3" />) count the original triangles. The birth term (**Expected Births at the Leaf Boundary** <Ref id="19.4.4" label="§19.4.4" />) contributes only at the last generation.

Subtracting the resulting weighted mean (**Concentration of the Second-Rewrite Count** <Ref id="19.4.5" label="§19.4.5" />) from unity gives

$$
1-\rho_2=\frac{1-S_0-B}{2}+\frac{1-S_1}{4}
+\frac{(1-S_2)+(1-S_3)}8.
$$

All survival probabilities lie in $[0,1]$. At the adopted parameters $q_2<1$, and the deletion rate decreases for $s\ge2$ (**Survival Bound from Disjoint Neighborhoods** <Ref id="19.4.7" label="§19.4.7" />). Thus all survival factors are positive. Since $u_j\le1$, $S_0\le1-q_{10}$ and $B\le p_{11}+p_{15}<2p_{11}$. With $\lambda=e-1>1$,

$$
\frac{q_{10}}{p_{11}}=\frac{1+10\lambda}{2}e^\mu>\frac{11}2>2
\Longrightarrow 1-\rho_2\ge\frac{q_{10}-B}{2}>0.
$$

**II. Scale on the Same Histories**

On $A_2$ the root-seed inventory gives $1-18/N\le C_1/N\le1-4/N$. Before bounding the error, write the two count deviations over a common denominator.

$$
\frac{C_2}{C_1}-\rho_2
=\frac{C_2/N-\rho_2 C_1/N}{C_1/N}
=\frac{(C_2/N-\rho_2)+\rho_2(1-C_1/N)}{C_1/N}.
$$

For $N\ge36$, $C_1/N\ge1-18/36=1/2$. The triangle inequality gives

$$
\left|\frac{C_2}{C_1}-\rho_2\right|
\le\frac{|C_2/N-\rho_2|+\rho_2|1-C_1/N|}{C_1/N}
\le2|C_2/N-\rho_2|+36\rho_2/N.
$$

The right side tends to zero in conditional probability. For $x=C_2/C_1\ge0$ the volume assignment gives

$$
\left|\frac{a_2}{a_1}-\rho_2^{1/3}\right|
=\frac{|x-\rho_2|}{x^{2/3}+(x\rho_2)^{1/3}+\rho_2^{2/3}}
\le\frac{|x-\rho_2|}{\rho_2^{2/3}}.
$$

With error threshold $(1-\rho_2^{1/3})/2>0$, the event $a_2\ge a_1$ lies outside this neighborhood of the limit. Its probability therefore tends to zero, even though $a_1/a_0\ge(N-18)^{1/3}$ diverges.

**III. Extending the Causal Test**

The local collision (**Collision of Individually Admissible Additions** <Ref id="19.4.6" label="§19.4.6" />) can occur in any of the disjoint blocks. The bound from the disjoint blocks is uniform over passing first outputs. Summing over passing first graphs $g$ gives

$$
\begin{aligned}
\Pr(A_3\mid A_1)
&=\sum_g\Pr(A_3\mid G_1=g)\Pr(G_1=g\mid A_1)\\
&\le e^{-(N+2)\eta\zeta/48}\sum_g\Pr(G_1=g\mid A_1)
=e^{-(N+2)\eta\zeta/48}.
\end{aligned}
$$

Since $\eta\zeta>0$ is fixed and $N\to\infty$, the upper bound tends to zero. The positive lower bound used to condition the second-count estimate on $A_2$ therefore cannot extend to $A_3$.

**IV. Constant-Rate Test**

The positive toy drift above threshold changes with density (**Frictionless Growth and Its Interval of Validity** <Ref id="19.4.8" label="§19.4.8" />). For differentiable positive $C=N\rho$ the balance (**Population Balance for Self-Similar Expansion** <Ref id="19.4.9" label="§19.4.9" />) gives

$$
\frac{\dot C}{C}=\frac{\dot N\rho+N\dot\rho}{N\rho}
=\frac{\dot N}N+\frac{\dot\rho}\rho.
$$

At fixed density the second term vanishes. Exact expanding de Sitter scaling (**De Sitter Scaling at Constant Per-Capita Growth** <Ref id="19.4.10" label="§19.4.10" />) requires a constant $r>0$ for the sum. For any positive second proper interval $h_1$ this predicts $a_2/a_1=e^{rh_1/3}>1$. By Part II the probability of matching even this sign on the two passing rewrites tends to zero. The comparison leaves open other finite histories and later intervals.

Q.E.D.

### 19.4.11.1 Calculation: Bulk and Boundary Contributions {#19.4.11.1}

:::note[**Limiting Density via Weighted Survival and Boundary Births**]
:::

Verification of the density calculation (**Early Cycle Growth and the Constant-Rate Test** <Ref id="19.4.11" label="§19.4.11" />) and the disjoint-block estimate (**Survival Bound from Disjoint Neighborhoods** <Ref id="19.4.7.1" label="§19.4.7.1" />) is based on the following protocols:

1.  **Deletion:** The stresses **10**, **16** and **20** supply **3** rates and **1** avoidance factor per shared side.
2.  **Boundary:** The two birth contributions enter only the leaf term. The four population weights are $1/2,1/4,1/8,1/8$.
3.  **Survival:** The preparation and collision factors are evaluated separately before multiplication.

```python
# §19.4.11.1  -  Bulk and Boundary Contributions
from math import e, exp, pi, sqrt

mu = 1/sqrt(2*pi)
def p(s):
    return exp(-mu*s)

def q(s):
    return min(1, (1 + (e-1)*s)*p(s)/2)

a, b, c = [q(s) for s in (10, 16, 20)]
u, v, w = [1-x/3 for x in (a, b, c)]
S = [(1-a)*u*v, (1-b)*v*w*u**2, (1-c)*w**2*v**2, (1-c)*w**4]
near, far = p(11)*u**3*v, p(15)*u*w
bulk = S[1]/4 + (S[2]+S[3])/8
leaf = (S[0]+near+far)/2
rho = bulk + leaf
eta = (a/3)**2 * (1-b)**2 * u**7 * (1-p(11))**16
zeta = p(21)*(1-q(4))*(1-q(2)/3)**3
for label, values in [
    ("q", [a, b, c]), ("avoid", [u, v, w]), ("survive", S),
    ("births", [near, far, near+far]), ("bulk leaf total", [bulk, leaf, rho]),
    ("scale", [rho**(1/3)]), ("eta zeta product", [eta, zeta, eta*zeta])
]:
    print(label, *(f"{x:.10g}" for x in values))
assert 0 < rho < 1 and 0 < eta*zeta < 1
```

**Simulation Results:**

```text
q 0.1682855758 0.02407497289 0.006058747652
avoid 0.9439048081 0.991975009 0.9979804174
survive 0.7787591506 0.8607868081 0.9741059971 0.985936158
births 0.01036197608 0.002372322638 0.01273429871
bulk leaf total 0.4602019714 0.3957467247 0.8559486961
scale 0.9494729102
eta zeta product 0.001638064426 1.3774673e-05 2.256380182e-08
```

**Conclusion:**
The interior contributes $0.86078681/4+(0.97410600+0.98593616)/8\approx0.46020197$. The leaf contribution is $(0.77875915+0.01273430)/2\approx0.39574673$. Thus the limiting scale ratio is $(0.46020197+0.39574673)^{1/3}\approx0.94947291$. The two contributions confirm the predicted retreat. The collision product bounds the chance of the specified joint event per block from below.

### 19.4.11.2 Example: A Finite Accelerating Trajectory {#19.4.11.2}

:::tip[**Accelerating Scale Increments from a Ten-Vertex History**]
:::

**I. Initial State and Moves**

The root **0** has children **1–3** with respective leaf pairs $\{4,5\},\{6,7\},\{8,9\}$. Start with the return $4\to0$. Write $ij$ for $i\to j$. The root is the only vertex of color **0** (**Cycle Capacity under Depth Coloring** <Ref id="19.2.4" label="§19.2.4" />). Since the **3** root spokes remain present, every cycle is uniquely $(0,i,j)$ with a child edge $ij$ and a leaf return $j0$. Let $m_j$ count the incoming child edges of leaf $j$ when $j0$ is present, and zero otherwise.

| Tick | Added | Deleted | $(m_4,m_5,m_6,m_7,m_8,m_9)$ | Sum |
| --- | --- | --- | --- | --- |
| **0** | Seed $40$ | None | $(1,0,0,0,0,0)$ | **1** |
| **1** | $60$ | None | $(1,0,1,0,0,0)$ | $1+1=2$ |
| **2** | None | $40$ from $(0,1,4)$ | $(0,0,1,0,0,0)$ | **1** |
| **3** | $40$ | None | $(1,0,1,0,0,0)$ | **2** |
| **4** | $70,80$ | None | $(1,0,1,1,1,0)$ | $2+2=4$ |
| **5** | $50,90,24,16$ | None | $(2,1,2,1,1,1)$ | $4+2+2=8$ |
| **6** | $36,34,17,37,18,28,25$ | None | $(3,2,3,3,3,1)$ | $8+7=15$ |

**II. Support and Probability**

Each added $j0$ closes $0\to i\to j$ with exactly one incoming child edge at that reading. Each new $ij$ closes $j\to0\to i$ with $j0$ already present. At tick **5** the targets **4** and **6** already have returns. At tick **6** all leaves do. No missing spoke is required. All new sources have only height-zero incoming edges when selected. Since the only increasing height word is $(0,1)$, all possible mediated arrows have the forms

$$
i\to j\to0\ \Longrightarrow\ i\,R\,0,\qquad
0\to i\to j\ \Longrightarrow\ 0\,R\,j.
$$

Ordering children before the root and the root before leaves proves individual and batch admissibility.

Every support contains the root, whose incidence is positive, so each addition probability lies strictly between zero and one. Every deletion stress is at least **2**, giving $0<q_s\le q_2<1$ (**Survival Bound from Disjoint Neighborhoods** <Ref id="19.4.7" label="§19.4.7" />). For the chosen additions $U$ among sites $\mathcal A$, the probability of a row with no cuts is

$$
\prod_{e\in U}p_{s_e}\prod_{e\in\mathcal A\setminus U}(1-p_{s_e})
\prod_{T\in\mathcal C_3}(1-q_{s_T})>0.
$$

At tick **2** the indicated cut replaces the idle factor of $(0,1,4)$ by $q_{s_T}/3>0$. The product of all **6** row probabilities is positive. The example establishes reachability without estimating the frequency of acceleration among all histories.

**III. Increasing Speeds**

Starting at tick **2** the counts are **1**, **2**, **4**, **8** and **15**. For equal registered proper durations the comparison (**Proper-Time Test for Accelerated Expansion** <Ref id="19.2.8" label="§19.2.8" />) reduces to successive differences of cube roots. Put $z=\sqrt[3]2>1$. The first **3** gains in units of $a_2$ are

$$
z-1,\qquad z^2-z=z(z-1),\qquad 2-z^2=z^2(z-1).
$$

**IV. Final Interval**

Since $(31/20)^3=29791/8000<4$ and $(49/20)^3=117649/8000<15$,

$$
2-\sqrt[3]4<2-31/20=9/20=49/20-2<\sqrt[3]{15}-2.
$$

All **4** speeds increase under the stated clock condition. This history counts active triangles, including shared sides. Equal tick spacing alone supplies no measurement of the required proper durations.

---

### 19.4.Z Implications and Synthesis {#19.4.Z}

:::note[**Evolution after Nucleation**]
:::

After the first burst, descendant paths block new proposals into the deep interior (**Interior Blocking and Leaf Proposals** <Ref id="19.4.2" label="§19.4.2" />). At the leaf boundary the two remaining channels supply about **0.0127** births per leaf. Shared edges expose old triangles to several deletion trials. On deep complete trees that pass both batches the density approaches **0.85595** in probability (**Concentration of the Second-Rewrite Count** <Ref id="19.4.5" label="§19.4.5" />). The scale retains about **94.95%** of its first-rewrite value.

The third rewrite introduces a different constraint. Two individually admissible additions can close a mediated circuit together. Repeating the construction in disjoint branches drives the probability of whole-fragment survival toward zero (**Survival Bound from Disjoint Neighborhoods** <Ref id="19.4.7" label="§19.4.7" />). Individual histories can still exhibit finite acceleration, as the **10-vertex** trajectory demonstrates for equal proper durations. Maintaining exponential expansion at fixed cycle density would additionally require the vertex population to grow at the same fractional rate as the cycles (**Population Balance for Self-Similar Expansion** <Ref id="19.4.9" label="§19.4.9" />).

A global density does not measure how closely distant branches agree. They share a common ancestral root, while their local counts respond to overlapping trials within each branch. How much regional uniformity follows from that common ancestry and those correlations, and what information can actually travel between branches during the opening rewrites?

---

## 19.5 Causal History and Regional Uniformity {#19.5}

The cosmological horizon problem asks why the cosmic microwave background has nearly the same temperature in directions so widely separated that, in a decelerating hot universe extrapolated back to its initial singularity, their emitting regions had no time to exchange heat. In Quantum Braid Dynamics the question of a common past arises even before there is a metric with which to draw light cones. The outward links of the vacuum tree record a history in which the most distant branches already share a first antecedent. What physical agreement can that history explain once the first triangle nucleates?

A short path through the root looks promising as a route for exchange. Yet a single edge serves an entire branch, and a signal starting at a leaf would have to travel against the original direction of its links. There is another way for distant regions to agree. Where the same local geometry presents the same choices to the rewrite law, large samples may give nearly equal averages. The difficulty is that neighboring triangles can lose a shared side together, and rejecting a whole batch on causal grounds could couple even distant samples.

We trace the trials that decide causal admissibility through the second rewrite and calculate the remaining correlations within the boundary and the interior. Two comparisons on the same finite tree then ask how well its leaves could retain a random fluctuation at the root and how quickly a walker could leave a branch. These tests distinguish the agreement of regional counts from the later relaxation of cycle density and the thermalization of radiation in a charged plasma.

---

### 19.5.1 Theorem: Regional Count Concentration on a Causal Tree {#19.5.1}

:::info[**Regional Agreement by Conditional Covariance Bounds**]
:::

Let a complete tree of depth $d\ge15$ undergo two frozen rewrites with independent trials within each batch after the height-one seed $4\to0$, with $\mu=1/\sqrt{2\pi}$, $\lambda=e-1$ and $A_2$ denoting passage of both effective causality tests. For a fixed sample of $n>0$ original leaves in whole grandparent groups let $\bar Y$ average their final triangle incidences, and for a fixed sample of $n>0$ distinct vertices at depths **12** through $d-3$ let $\bar I$ average survival of their first-output grandparent triangles. Then, conditionally on $A_2$, the following bounds hold with finite depth-independent constants $K_L,K_B$ and means $m_L,m_B$ for every $\epsilon>0$.

$$
\Pr(|\bar Y-m_L|\ge\epsilon\mid A_2)\le\frac{K_L}{n\epsilon^2},
\qquad
\Pr(|\bar I-m_B|\ge\epsilon\mid A_2)\le\frac{K_B}{n\epsilon^2}.
$$

### 19.5.1.1 Commentary: Argument Outline {#19.5.1.1}

:::tip[**Structure of the Regional Count Concentration on a Causal Tree Argument via Shared Trials**]
:::

The proof proceeds by construction, identifying the common ancestral paths, factoring the regional trial laws and comparing their fluctuations with static response and transport on the same tree.

```text
• 19.5.1 Theorem Regional Count Concentration on a Causal Tree  [by construction]
│
├── 19.5.2 Lemma: Shared Ancestry and Tree Distance
│   ├── 19.5.2.1 Proof: Shared Ancestry and Tree Distance
│   └── 19.5.2.2 Commentary: Logarithmic Diameter and Common Origins
│
├── 19.5.3 Lemma: Independent Leaf Groups after Two Rewrites
│   ├── 19.5.3.1 Proof: Independent Leaf Groups after Two Rewrites
│   └── 19.5.3.2 Commentary: Statistical Uniformity without Signaling
│
├── 19.5.4 Lemma: Interior Survival Covariance
│   ├── 19.5.4.1 Proof: Interior Survival Covariance
│   └── 19.5.4.2 Commentary: Bulk Concentration and Boundary Contrast
│
├── 19.5.5 Lemma: Finite Bethe Resolvent
│   ├── 19.5.5.1 Proof: Finite Bethe Resolvent
│   ├── 19.5.5.2 Calculation: Propagator Covariance Decay
│   └── 19.5.5.3 Commentary: Attenuation of Root Fluctuations
│
├── 19.5.6 Lemma: Finite-Branch Transport Bound
│   ├── 19.5.6.1 Proof: Finite-Branch Transport Bound
│   └── 19.5.6.2 Commentary: Branch Bottlenecks versus Density Equilibration
│
└── 19.5.7 Proof: Regional Count Concentration on a Causal Tree
    ├── 19.5.7.1 Example: Opposite Branches and a Split Leaf Group
    └── 19.5.7.2 Diagram: Common Ancestry and Interbranch Transport
```

---

### 19.5.2 Lemma: Shared Ancestry and Tree Distance {#19.5.2}

:::info[**Common History by Unique Ancestral Paths**]
:::

Let distinct leaves $v,w$ of the complete outward Bethe tree of depth $d\ge1$ have deepest common ancestor $a$ at depth $k$. Then their histories share $k$ links and $k+1$ vertices, their undirected distance is $2(d-k)$ and the tree diameter is $2\log_2((N+2)/3)$ for $N$ vertices.

### 19.5.2.1 Proof: Shared Ancestry and Tree Distance {#19.5.2.1}

:::tip[**Common History via the Ancestral Path Decomposition**]
:::

**I. Shared Prefix**

The root reaches every vertex (**Vacuum Topology** <Ref id="3.1.2" label="§3.1.2" />). Each nonroot vertex has one parent (**Regular Bethe Fragment** <Ref id="3.2.1" label="§3.2.1" />). Following parents decreases depth by **1** each time, so reversing the resulting list gives the unique root path. A second path would require a different parent at the first disagreement in the reversed lists.

Write the paths as $v_0,\ldots,v_d$ and $w_0,\ldots,w_d$. Since $v_k=w_k=a$, applying the parent map $P$ successively gives

$$
v_i=P^{k-i}(a)=w_i\quad(0\le i\le k).
$$

Equality at any later index would contradict maximality of $k$. The common vertices have indices $0,\ldots,k$, and the common links end at indices $1,\ldots,k$. Each link records a necessary antecedent (**Axiom 1 Directed Causal Link** <Ref id="2.1.1" label="§2.1.1" />). At depth zero the history consists of the root alone. If the history through depth $j$ contains the ordered prefix through $v_j$, the link $v_j\to v_{j+1}$ appends its successor and increases the link count from $j$ to $j+1$. Thus the shared prefix is already present before tunneling.

**II. Distance and Size**

Deleting $a$ separates its two descendant branches because a connecting path would close a cycle with the two paths to $a$. The unique undirected route therefore climbs $d-k$ edges and descends $d-k$ edges. Any two vertices of depths $i,j$ can be joined via the root in $i+j\le2d$ steps, and leaves in distinct root branches attain the bound $i+j=2d$.

**III. Diameter in Terms of Population**

The first level contains **3** vertices. If level $j\ge1$ contains $3\cdot2^{j-1}$ vertices, their disjoint child pairs give $2(3\cdot2^{j-1})=3\cdot2^j$ at level $j+1$ for $j<d$. With $S=1+2+\cdots+2^{d-1}$, subtraction gives $2S-S=2^d-1$. Hence

$$
N=1+3S=1+3(2^d-1)=3\cdot2^d-2,\qquad
2d=2\log_2\left(\frac{N+2}{3}\right).
$$

Q.E.D.

### 19.5.2.2 Commentary: Logarithmic Diameter and Common Origins {#19.5.2.2}

:::info[**Causal Precedence and the Geometry of the Root**]
:::

A past light cone is a metric construction. The vacuum tree already answers a more elementary question about the history of two regions before a spatial distance can be assigned to them. Each directed link records the necessary precedence of its source over its target (**Axiom 1 Directed Causal Link** <Ref id="2.1.1" label="§2.1.1" />). Following two histories back to depth $k$ identifies the particular sequence of $k$ links and $k+1$ vertices that both regions inherit.

The limiting case is instructive. Two leaves on opposite root branches share the root and diverge at the very first link (**Shared Ancestry and Tree Distance** <Ref id="19.5.2" label="§19.5.2" />). Their common past is already recorded when the tree is initialized. At that instant every edge has height zero. No pair of consecutive edges can satisfy the strict increase required for mediated influence (**Effective Influence** <Ref id="2.6.2" label="§2.6.2" />). These two facts describe different properties of the same initial state.

The horizon problem adds a question about physical observables. To explain agreement by exchange after the branches have formed, a disturbance starting at one leaf would first have to travel toward the root, against the original link orientation. To explain agreement by inheritance, one would instead have to identify what survives along both descending paths. The logarithmic diameter measures the length of the undirected route. The following count calculation asks how much agreement follows even when the two regions draw their local outcomes independently.

---

### 19.5.3 Lemma: Independent Leaf Groups after Two Rewrites {#19.5.3}

:::info[**Leaf Incidence by Independent Grandparent Groups**]
:::

Assume the seeded law conditional on $A_2$ and let $Y_v$ count second-output triangles containing original leaf $v$. Then the four-leaf vectors under distinct grandparents are mutually independent with common component mean $m_L=S_0+B$ and covariance rows given in sibling order by permutations of $(V,S,F,F)$, where $V,S,F$ denote variance, sibling covariance and cousin covariance respectively.

### 19.5.3.1 Proof: Independent Leaf Groups after Two Rewrites {#19.5.3.1}

:::tip[**Leaf Incidence via the Joint Survival Law**]
:::

**I. The Causal Test**

Fix a passing first graph $G_1$. Its tree edges have height **0** and its other edges height **1** (**First-Rewrite Triangle Count after a Root Seed** <Ref id="19.1.7" label="§19.1.7" />). Second additions have height **1** or **2**. Apart from additions into leaves, both endpoints of every addition have depth at most **8** (**Interior Blocking and Leaf Proposals** <Ref id="19.4.2" label="§19.4.2" />).

An increasing witness of length at least **2** using only old edges has word $(0,1)$. Outside the seed exception it runs $x\to c\to P(x)$ through a child $c$, decreasing depth. An exceptional second edge has both ends at depth at most **4**, so its preceding tree step also starts in that range. A leaf addition cannot be followed by a higher edge because the leaf's only possible exit has height **1**. No witness starts at that leaf either, since its return ends at depth $d-2$, distinct from the leaf addition source depths $d-1,d-4$ and greater than **8**. Thus a leaf addition cannot participate in a circuit of mediated arrows.

For a witness using a shallow addition, any preceding edge must have height **0** or **1**. A return into depth **8** can start at depth **10**, so bounding the target depth alone would miss possible incoming witnesses. Any following edge must have height **2**, hence must be another shallow addition since $d-4\ge11$. Every such witness ends at a shallow addition target, of depth at most **6**.

Let $y$ have maximal depth on a mediated circuit and let $x$ precede it on that circuit. Then $D(x)\le D(y)$. An ordinary old witness into $y$ would instead require

$$
y=P(x),\qquad D(x)=D(y)+1>D(y).
$$

A leaf sink cannot lie on the circuit. The incoming arrow must therefore use either an exceptional old witness ending through depth **4** or a shallow addition ending through depth **6**. In both cases every circuit vertex $v$ satisfies $D(v)\le D(y)\le6\le8$. The bound **8** therefore covers both circuit vertices and shallow edge endpoints.

On such a circuit an old witness starting at depth at most **8** uses a child at depth at most **9**. A witness ending in a shallow addition can also have a two-edge prefix $(0,1)$, whose middle child again lies at depth at most **9**. In the one-edge prefix case both the start and the shallow source lie at depth at most **8**. These exhaust the prefixes since the only available heights are $0,1,2$. Consequently all old sides needed to decide a circuit have endpoints through depth **9**. An old tree side entering depth $j$ belongs only to the triangle indexed by its child endpoint and those indexed by that endpoint's children. A return belongs only to its own triangle. Near the seed the extra edges have endpoints through depth **4**, and their third vertices lie through depth $4+2=6$. Thus the pass test depends only on shallow additions and deletions indexed through depth $9+1=10$.

**II. Inventory of Local Trials**

Put $a=P^2(v)$, $b=P(v)$, $b'$ the other child of $a$ and $z=P^2(a)$. The only exit $v\to a$ requires a two-step path back to $v$. From $a$ the exits reach $b,b',z$, since $a$ is neither a shallow nor a leaf addition source. The three possibilities are

$$
\begin{array}{c|c|c}
\text{cycle}&\text{old sides required}&\text{new side required}\\ \hline
(a,b,v)&a\to b,\ b\to v,\ v\to a&\varnothing\\
(a,b',v)&a\to b',\ v\to a&b'\to v\\
(z,v,a)&a\to z,\ v\to a&z\to v
\end{array}
$$

For each of the four leaves $w$ below $a$, the twig $P(w)\to w$ and return $w\to a$ occur only in $T_w=(P^2(w),P(w),w)$. Each arm $a\to c$ for $c=b,b'$ occurs in $T_c$ and the two $T_w$ below $c$. Finally $a\to z$ occurs only in $T_a$. The union contains $4+2+1=7$ old trials and $4\cdot2=8$ distinct chord trials. Different grandparents partition the indices at each of depths $d,d-1,d-2$ and the chord targets at depth $d$. Thus the lists are disjoint even when two grandparents share $z$.

The smallest deletion index depth is $d-2\ge13>10$. Frozen stress makes the independent trial probabilities functions of $G_1$ alone (**Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />). The deep neighborhoods are identical for every passing $G_1$. For arbitrary prescribed group events $H_i$ with respective probabilities $r_i$, the disjoint trial lists therefore give

$$
\begin{aligned}
\Pr(A_2\cap\bigcap_i H_i)
&=\sum_{g\ \mathrm{passing}}\Pr(G_1=g)\Pr(A_2\mid G_1=g)\prod_i r_i\\
&=\Pr(A_2)\prod_i r_i .
\end{aligned}
$$

The full-return first outcome has positive probability and guarantees passage (**Concentration of the Second-Rewrite Count** <Ref id="19.4.5" label="§19.4.5" />). Division by $\Pr(A_2)>0$ proves conditional independence.

**III. Joint Probabilities**

Write $E_t$ for the sides of cycle $t$, $E_1$ for the old edges and $\mathcal T_v$ for the three listed cycles. For a required union $U$, every missing chord must be accepted. In old trial $c$ the idle outcome has mass $1-q_c$ and $3-|E_c\cap U|$ safe choices each have mass $q_c/3$. Their sum is $1-q_c+(3-|E_c\cap U|)q_c/3=1-q_c|E_c\cap U|/3$. Multiplication gives

$$
J(U)=\prod_{e\in U\setminus E_1}p_e
\prod_c\left(1-\frac{q_c}{3}|E_c\cap U|\right).
$$

Here $p_e$ and $q_c$ use the corresponding addition and deletion stresses. Write $u_j=1-Q_j/3$ with $(Q_0,Q_1,Q_2)=(q_{10},q_{16},q_{20})$. For the old cycle its own trial must be idle, while the sibling and parent each spare one arm. The neighboring chord needs the return spared by $T_v$ and the opposite arm spared by two leaves and their parent. The last chord needs both returns spared (**Expected Births at the Leaf Boundary** <Ref id="19.4.4" label="§19.4.4" />). Summing the three indicator means yields

$$
m_L=(1-Q_0)u_0u_1+p_{11}u_0^3u_1+p_{15}u_0u_2=S_0+B.
$$

Let $X_t$ be the indicator of cycle $t$. For distinct cycles the product $X_tX_s$ requires every side of $E_t\cup E_s$ once. On the diagonal the two possible indicator values satisfy $0^2=0$ and $1^2=1$, so

$$
X_t^2=X_t,\qquad E_t\cup E_t=E_t,\qquad
\mathbb E[X_t^2\mid A_2]=J(E_t)=J(E_t\cup E_t).
$$

Thus the same sum applies to identical and distinct leaves.

$$
\operatorname{Cov}(Y_v,Y_w\mid A_2)
=\mathbb E\left[\sum_{t\in\mathcal T_v}\sum_{s\in\mathcal T_w}X_tX_s\mid A_2\right]-m_L^2
=\sum_{t\in\mathcal T_v}\sum_{s\in\mathcal T_w}J(E_t\cup E_s)-m_L^2.
$$

For example, two old sibling cycles require both own trials idle but share the arm exposed to their parent. Its single avoidance gives joint mass $(1-Q_0)^2u_1$. The two old cousin cycles use distinct arms, so each has a separate sibling and parent avoidance. Their joint mass is $(1-Q_0)^2u_0^2u_1^2=S_0^2$. The new cycles also enter the covariance sum. In particular two fourth-ancestor cycles under the same grandparent require distinct chords and leaf returns but share $a\to z$. Their joint mass is $p_{15}^2u_0^2u_2$, with only one factor of $u_2$.

Exchanging siblings or swapping both parent branches preserves every factor of $J$. For fixed $v$ there is one identical index, one other leaf under $b$ and two under $b'$. Their respective entries are $V,S,F,F$.

Q.E.D.

### 19.5.3.2 Commentary: Statistical Uniformity without Signaling {#19.5.3.2}

:::info[**Regional Agreement from Repeated Local Trials**]
:::

Selecting only causally admissible histories could correlate distant observations even if the original trials were independent. Here the relevant trial lists separate by depth. The second test consults deletions through depth **10**, while the first deletion trial in a leaf group is indexed at depth $d-2\ge13$ (**Independent Leaf Groups after Two Rewrites** <Ref id="19.5.3" label="§19.5.3" />). The local probabilities also stay the same across all passing first graphs. Without that second property the unobserved first graph could still act as a common random cause.

Within a family, losing the arm from a grandparent to a parent removes support from both sibling triangles and from births on the opposite side. Ignoring those shared exposures would replace $K_L=V+S+2F$ by $V$. The fraction of the variance thereby lost is $(K_L-V)/K_L\approx(0.270014-0.186096)/0.270014=0.083918/0.270014\approx0.311$. Thus treating leaves as independent would miss about **31%** of the regional variance, even in a very large sample of complete families.

The same local law is repeated in opposite root branches. Increasing the number of families in each branch narrows the distribution of its mean around the same value, about **0.79149** triangles per leaf. This gives a mechanism for agreement in a geometric count without requiring the branches to exchange signals during the two rewrites. A common temperature would require a further physical relation between these local counts and the energy distribution of radiation.

---

### 19.5.4 Lemma: Interior Survival Covariance {#19.5.4}

:::info[**Interior Survival by Edge Adjacency**]
:::

For any fixed sample at depths **12** through $d-3$ under the seeded law let $I_v$ indicate survival of $T_v$, let $q=q_{20}$, $u=1-q/3$ and measure separation $r$ by the shortest chain of endpoint adjacencies between index edges $P(v)\to v$. Then conditional on $A_2$ the mean is $m_B=(1-q)u^4$ and the covariance at separation $r$ is

$$
\gamma_r=
\begin{cases}
m_B(1-m_B)&r=0,\\
(1-q)^2u^5-m_B^2&r=1,\\
-(1-q)^2u^6q^2/9&r=2,\\
0&r>2.
\end{cases}
$$

### 19.5.4.1 Proof: Interior Survival Covariance {#19.5.4.1}

:::tip[**Interior Survival via Shared Deletion Trials**]
:::

**I. The Dependency Set**

At an interior vertex $x$ the entering side occurs in $T_x$ and in $T_c$ for each of its two children $c$. These are exactly the three indices incident to $x$. Since returns are unique, two distinct triangles share a side precisely when their index edges meet. An edge has two endpoints, each contributing $3-1=2$ other trials, with no repetition because a distinct tree edge cannot have both endpoints in common.

For index depth $j$, the neighboring indices have depths $j-1,j,j+1,j+1$. Thus every required depth lies between $12-1=11$ and $(d-3)+1=d-2$. Each trial has stress **20** (**Survival of Triangles with Shared Sides** <Ref id="19.4.3" label="§19.4.3" />). The causal test uses deletions only through depth **10** (**Independent Leaf Groups after Two Rewrites** <Ref id="19.5.3" label="§19.5.3" />). For any event $H$ on these interior trials its common probability $r_H$ on passing first graphs therefore satisfies

$$
\Pr(H\mid A_2)=
\frac{\sum_{g\ \mathrm{passing}}\Pr(G_1=g)\Pr(A_2\mid G_1=g)r_H}{\Pr(A_2)}
=\frac{r_H\Pr(A_2)}{\Pr(A_2)}=r_H.
$$

**II. Coincident and Adjacent Indices**

Survival requires an idle own trial and four single-side avoidances, of mass $(1-q)u^2u^2=m_B$. Since $I_v^2=I_v$, its variance is $m_B-m_B^2$. Adjacent indices both require idle trials. At their shared endpoint the third edge indexes one trial sparing the same side for both. At each opposite endpoint two further trials spare a side. These four trials are distinct because a connection between the opposite endpoints would close a tree cycle. The joint mass and covariance are

$$
(1-q)^2u^{1+2+2}=(1-q)^2u^5,\qquad
\gamma_1=(1-q)^2u^5(1-u^3)\ge0.
$$

**III. Separated Indices**

At separation **2** the outer edges have disjoint endpoints. A middle edge must join one endpoint of each, and a second such connection would close a cycle in the tree. Orient the unique middle edge as $e_m=(a\to b)$ and write $b'$ for the other child of $a$. Its triangle is $T_b=(P(a),a,b)$. At $a$ the remaining indices are the incoming edge and the other outgoing edge. At $b$ both remaining indices lead to children $c$. The shared sides are therefore

$$
\begin{array}{c|c|c}
\text{outer index}&\text{outer triangle}&\text{side shared with }T_b\\ \hline
P(a)\to a &(P^2(a),P(a),a)&P(a)\to a\\
a\to b' &(P(a),a,b')&P(a)\to a\\
b\to c &(a,b,c)&a\to b
\end{array}
$$

Either choice at $a$ requires the first side, while either child at $b$ requires the second. Only the return $b\to P(a)$ is safe to delete. The middle trial thus contributes $(1-q)+q/3=1-2q/3$.

Of the four neighbors of each outer index, three remain after the middle trial is removed. They are disjoint by uniqueness of the middle edge. Thus

$$
\begin{aligned}
\gamma_2
&=(1-q)^2u^{3+3}(1-2q/3)-(1-q)^2u^8\\
&=(1-q)^2u^6[1-2q/3-(1-2q/3+q^2/9)]\\
&=-(1-q)^2u^6q^2/9 .
\end{aligned}
$$

A shared trial would provide a chain of at most two adjacencies. For $r>2$ the trial lists are therefore disjoint, giving joint mass $m_Bm_B$ and covariance zero.

Q.E.D.

### 19.5.4.2 Commentary: Bulk Concentration and Boundary Contrast {#19.5.4.2}

:::info[**Competition between Deletion Outcomes in the Interior**]
:::

The sign of the interior covariance depends on what the two observations ask of the same trial (**Interior Survival Covariance** <Ref id="19.5.4" label="§19.5.4" />). If both triangles need the same side, one deletion destroys both at once. If they need different sides of the intervening triangle, its deletion can destroy either neighbor but cannot destroy both. The second possibility reduces the variance of a regional mean even though each trial has the same stress.

The uniform stress of **20** applies to the whole list of trials needed for survival, including the neighbors of the sampled index (**Survival of Triangles with Shared Sides** <Ref id="19.4.3" label="§19.4.3" />). At the inner end of the sample, depth **12** leaves the nearest parent trial at depth **11**, just outside the causal test. At the outer end, depth $d-3$ leaves the child trials at $d-2$, just inside the region of uniform stress. Moving either cutoff changes what must be checked.

At equal sample sizes the upper bound on interior variance is less than a seventh of the whole-family leaf variance, since $7(0.03752)=0.26264<0.27001$. The interior reading asks whether a specific original triangle persists. The boundary reading includes births as well as survival. Increasing the sample size reduces the uncertainty in each estimate while leaving the distinction between the means, about **0.98594** and **0.79149**, intact. Combining the two populations would require their relative weights and the covariances across their interface.

---

### 19.5.5 Lemma: Finite Bethe Resolvent {#19.5.5}

:::info[**Static Response by Finite Tree Elimination**]
:::

Let $A$ be the undirected adjacency of the complete tree of depth $d\ge1$ and put $G=(4I-A)^{-1}$, $h_0=1/4$, $h_{m+1}=1/(4-2h_m)$, $R_d=1/(4-3h_{d-1})$ and $b_m=\prod_{i=0}^{m-1}h_i$. Then for root $o$ and distinct leaves $v,w$ with deepest shared ancestor $a$ at depth $k$, the inverse satisfies

$$
G_{oo}=R_d,\qquad G_{ov}=R_db_d,\qquad G_{vw}=G_{aa}b_{d-k}^2,\qquad
h_m\uparrow 1-1/\sqrt2 .
$$

For centered Gaussian coordinates of covariance $G$, the mutual information between the root and the full leaf vector is at most $r^d/(1-2r^d)$ nats with $r=3-2\sqrt2$.

### 19.5.5.1 Proof: Finite Bethe Resolvent {#19.5.5.1}

:::tip[**Static Response via Successive Square Completion**]
:::

**I. Positive Precision**

The undirected fragment has degree at most **3** (**Regular Bethe Fragment** <Ref id="3.2.1" label="§3.2.1" />). For a real vector $x$ each undirected edge occurs twice in $x^\top A x$. Counting each endpoint square once per incident edge gives

$$
\begin{aligned}
x^\top(4I-A)x
&=4\sum_i x_i^2-2\sum_{\{i,j\}}x_ix_j\\
&=\sum_{\{i,j\}}(x_i-x_j)^2+\sum_i(4-\deg i)x_i^2
\ge\sum_i x_i^2 .
\end{aligned}
$$

The matrix is invertible since a null vector must have squared norm zero. To compute the inverse, introduce auxiliary centered Gaussian coordinates of precision $4I-A$ (**Gaussian Mutual Information** <Ref id="5.1.4" label="§5.1.4" />). Indeed in an orthonormal eigenbasis the density factors into terms proportional to $\exp(-\lambda_i y_i^2/2)$ with $\lambda_i>0$. Scaling $z_i=\sqrt{\lambda_i}y_i$ gives independent unit normals, so the variances in that basis are $1/\lambda_i$, the eigenvalues of $G$ in the same basis.

**II. Elimination from the Leaves**

For a nonroot vertex $v$ with parent $p$ and remaining coefficient $c$, expansion verifies

$$
c(x_v-x_p/c)^2-x_p^2/c
=cx_v^2-2x_vx_p+x_p^2/c-x_p^2/c
=cx_v^2-2x_vx_p .
$$

At a leaf $c=4$, so the amount subtracted from its parent is $h_0=1/4$. If each subtree of height $m$ subtracts $h_m$, a nonroot parent retains $4-h_m-h_m=4-2h_m$ and subtracts $h_{m+1}=1/(4-2h_m)$. The bound $0<h_m\le1/2$ holds initially and implies $4-2h_m\ge3$, hence $0<h_{m+1}\le1/3<1/2$. At the root three subtrees leave $4-3h_{d-1}\ge4-3/2>0$.

In root-first order the change from $X$ to $X_o$ and $\eta_v=X_v-h_{d-j}X_{P(v)}$ at depth $j$ is triangular with unit diagonal. Its Jacobian is **1**. The completed form is

$$
X_o^2/R_d+\sum_{v\ne o}\eta_v^2/h_{d-D(v)} .
$$

The density thus factors into independent centered variables with variances $R_d$ and $h_{d-D(v)}$ respectively.

**III. Path Products**

At the ancestor the coefficient of $X_a$ is **1** and the residual is zero. If a descendant at depth $j$ has representation $c_jX_a+Z_j$ with residual using only innovations below $a$ on that path, its child has representation

$$
h_{d-j-1}c_jX_a+(h_{d-j-1}Z_j+\eta_{\mathrm{child}}).
$$

The residual retains the stated property. At the leaf the coefficient is $h_{d-k-1}\cdots h_0=b_{d-k}$. Denote the leaf residuals by $Z_v,Z_w$. The two residuals use disjoint innovations, independent also of $X_a$. Therefore

$$
\mathbb E[X_vX_w]=b_{d-k}^2G_{aa}
+b_{d-k}\mathbb E[X_a(Z_v+Z_w)]+\mathbb E[Z_vZ_w]
=b_{d-k}^2G_{aa}.
$$

Starting instead at the root gives $\mathbb E[X_oX_v]=b_dR_d+\mathbb E[X_oZ_v]=b_dR_d$.

**IV. Limiting Ratio**

For $f(x)=1/(4-2x)$ on $[0,1/2]$ and $x<y$,

$$
f(y)-f(x)=\frac{2(y-x)}{(4-2y)(4-2x)}>0.
$$

Since $h_1=1/(4-1/2)=2/7>1/4$, the implication $h_{m+1}>h_m\Rightarrow f(h_{m+1})>f(h_m)$ propagates strict increase.

The increasing sequence is bounded by $1/2$ and hence converges to some $L\le1/2$. The denominator is at least **3** throughout this interval. Continuity gives

$$
\begin{aligned}
L&=\frac1{4-2L}
\quad\Longrightarrow\quad 4L-2L^2=1
\quad\Longrightarrow\quad 2L^2-4L+1=0,\\
L^2-2L&=-\frac12
\quad\Longrightarrow\quad (L-1)^2=1-\frac12=\frac12
\quad\Longrightarrow\quad L=1\pm\frac1{\sqrt2}.
\end{aligned}
$$

Since $1<\sqrt2<2$, taking reciprocals gives $1/2<1/\sqrt2<1$. Thus $0<1-1/\sqrt2<1/2<1+1/\sqrt2$, leaving only $L=1-1/\sqrt2$.

**V. Information in the Entire Boundary**

Let $Y$ collect the $n=3\cdot2^{d-1}$ Gaussian leaf coordinates, with covariance $B$. For any real vector $w$, write $Y_v=h_0X_{P(v)}+\eta_v$. The final innovations are independent of the parent coordinates and one another. Hence

$$
w^\top B w
=h_0^2\operatorname{Var}\left(\sum_v w_v X_{P(v)}\right)
+h_0\sum_v w_v^2\ge\frac14\|w\|^2 .
$$

Every eigenvalue of $B$ is at least $1/4$, so those of $B^{-1}$ are at most **4**. The cross-covariance row is $C=R_db_d\mathbf1^\top$. Since the root is scalar, the normalized cross-covariance has only one singular value $s$. Squaring its row norm gives

$$
\begin{aligned}
s^2&=R_d^{-1}CB^{-1}C^\top
=R_db_d^2\mathbf1^\top B^{-1}\mathbf1\\
&\le4nR_db_d^2
\le\frac{6}{4-3L}(2L^2)^d .
\end{aligned}
$$

Indeed $R_d\le1/(4-3L)$, $b_d\le L^d$ and $4n=6\cdot2^d$. The bound $1/\sqrt2>2/3$ follows by squaring since $1/2>4/9$. Thus $L<1/3$, $4-3L>3$ and $6/(4-3L)<2$. With $r=2L^2=2(1-\sqrt2+1/2)=3-2\sqrt2$, the Gaussian information formula (**Gaussian Mutual Information** <Ref id="5.1.4" label="§5.1.4" />) gives

$$
I(X_o;Y)=-\tfrac12\log(1-s^2)
=\frac12\int_0^{s^2}\frac{dt}{1-t}
\le\frac{s^2}{2(1-s^2)}
\le\frac{r^d}{1-2r^d}.
$$

The last inequality uses $s^2\le2r^d$ in the numerator and $1-s^2\ge1-2r^d$ in the denominator. The final denominator is positive because $0<r=2L^2<2/9$ and $d\ge1$. This bound accounts for the shared innovations of sibling leaves without assuming independent leaf observations.

Q.E.D.

### 19.5.5.2 Calculation: Propagator Covariance Decay {#19.5.5.2}

:::note[**Covariance Decay via Finite Pivots and Trial Enumeration**]
:::

A numerical test of the inverse (**Finite Bethe Resolvent** <Ref id="19.5.5.1" label="§19.5.5.1" />) alongside a separate evaluation of the rewrite law (**Independent Leaf Groups after Two Rewrites** <Ref id="19.5.3" label="§19.5.3" />) is based on the following protocols:

1.  **Elimination:** At depth **4** the last two reciprocal pivots are $1/(4-4/7)=7/24$ and $1/(4-14/24)=12/41$. The root entry is $1/(4-36/41)=41/128$. Each level multiplies the preceding entry by its reciprocal pivot. The original root, interior and leaf equations test the entire column. For opposite branches, dividing the squared leaf entry by the root entry gives $(1/512)^2(128/41)=1/(2048\cdot41)=1/83968$.
2.  **Information bound:** Since $1.414213^2=1.999998409369<2$, the base satisfies $r<3-2(1.414213)=0.171574$. The code forms the rational upper bound $x=(171574/10^6)^{259}$ and checks $10^{198}x<1-2x$ by exact arithmetic. Dividing by $10^{198}(1-2x)>0$ gives $I(X_o;Y)\le x/(1-2x)<10^{-198}$ nats.
3.  **Rewrite comparison:** Separately, for $d\ge15$, indices **0**, **1** share one arm and **2**, **3** the other. The code evaluates all $3\cdot3=9$ unions per pair. The interior bound keeps the diagonal and at most **4** positive neighbors.

```python
# §19.5.5.2  -  Propagator Covariance Decay
from fractions import Fraction as F
from math import e, exp, pi, sqrt

# Bound information about the root from the full leaf vector.
x = F(171574, 10**6)**259
assert 10**198*x < 1 - 2*x
print(f"depth 259 information bound (nats): {float(x/(1-2*x)):.6e}")

# Root column of the finite inverse, verified by the original equations.
d = 4
h = [F(1, 4)]
for j in range(1, d):
    h.append(1 / (4 - 2*h[-1]))
g = [1 / (4 - 3*h[-1])]
for pivot in reversed(h):
    g.append(g[-1]*pivot)
assert 4*g[0] - 3*g[1] == 1
for j in range(1, d):
    assert 4*g[j] - g[j-1] - 2*g[j+1] == 0
assert 4*g[d] == g[d-1]
print("root column:", *g)
print("opposite leaves:", g[d]**2 / g[0])

# Compare with actual rewrite counts. Each symbol names one directed side.
mu = 1/sqrt(2*pi)
def p(s):
    return exp(-mu*s)

def q(s):
    return min(1, (1+(e-1)*s)*p(s)/2)

old = [({f"arm{i//2}", f"twig{i}", f"back{i}"}, 10) for i in range(4)]
old += [({"stem", f"arm{j}", f"up{j}"}, 16) for j in range(2)]
old += [({"trunk", "stem", "return"}, 20)]

def candidates(i):
    j = i//2
    return [{f"back{i}", f"arm{j}", f"twig{i}"},
            {f"back{i}", f"arm{1-j}", f"near{i}"},
            {f"back{i}", "return", f"far{i}"}]

def joint(edges):
    mass = 1.0
    for sides, stress in old:
        mass *= 1 - q(stress)*len(edges & sides)/3
    for i in range(4):
        if f"near{i}" in edges:
            mass *= p(11)
        if f"far{i}" in edges:
            mass *= p(15)
    return mass

m = sum(joint(t) for t in candidates(0))
row = [sum(joint(t | s) for t in candidates(0) for s in candidates(i)) - m*m
       for i in range(4)]
print(f"leaf mean: {m:.10f}")
print("row:", *(f"{x:.10f}" for x in row))
print(f"leaf coefficient: {sum(row):.10f}")
u = 1 - q(20)/3
b = (1-q(20))*u**4
adjacent = (1-q(20))**2*u**5 - b*b
print(f"interior mean: {b:.10f}")
print(f"interior bound coefficient: {b*(1-b)+4*adjacent:.10f}")
```

**Simulation Results:**

```text
depth 259 information bound (nats): 5.283630e-199
root column: 41/128 3/32 7/256 1/128 1/512
opposite leaves: 1/83968
leaf mean: 0.7914934493
row: 0.1860962643 0.0796758684 0.0021208635 0.0021208635
leaf coefficient: 0.2700138598
interior mean: 0.9859361580
interior bound coefficient: 0.0375196366
```

**Conclusion:**
The first step ratio is $(3/32)/(41/128)=12/41$, while the final ratio is $(1/512)/(1/128)=1/4$. The opposite leaves retain positive static covariance. Under the rewrite law, leaves in different grandparent groups instead have zero covariance. Within a group the row sum is $0.1860962643+0.0796758684+2(0.0021208635)=0.2700138597$ using the displayed entries, one unit in the last place below the sum rounded after accumulation. The column residuals confirm the finite inverse and the union sums confirm the sibling symmetry.

### 19.5.5.3 Commentary: Attenuation of Root Fluctuations {#19.5.5.3}

:::info[**Root Attenuation in the Static Comparison**]
:::

The response to a source at the root depends on how much of the tree remains below the observation point (**Finite Bethe Resolvent** <Ref id="19.5.5" label="§19.5.5" />). A leaf receives a contribution from its parent alone. An interior vertex also receives contributions back from its children. Eliminating the descendants accounts for those repeated visits, raising the response ratio above the final step's $1/4$ toward $1-1/\sqrt2$ deep inside a large branch.

Could the exponentially increasing number of leaves compensate for the loss along each path? Under the auxiliary Gaussian law each additional generation doubles the number of observations while multiplying the inherited variance along each path by at most $L^2$. Each final vertex also carries its own independent innovation. Even when the entire boundary is observed jointly, the resulting information bound decays with base $2L^2=3-2\sqrt2$. At depth **259** it is already below $10^{-198}$ nats.

The distinction matters for the interpretation of a common origin. In the Gaussian comparison, opposite leaves retain a strictly positive covariance $R_db_d^2$ from their shared root. In the actual two-rewrite count, leaves in different grandparent groups have exactly zero covariance. Both populations can have the same mean from branch to branch. Such agreement alone cannot tell an observer whether the leaves retain a measurable record of a random fluctuation at the root.

---

### 19.5.6 Lemma: Finite-Branch Transport Bound {#19.5.6}

:::info[**Branch Exchange by the Single Root Edge**]
:::

For any simple random walk on the undirected complete tree of depth $d\ge1$, let $\lambda_1$ be the smallest positive normalized Laplacian eigenvalue and $\tau$ the first exit time from one root branch started in stationarity conditioned on that branch. Then for integer $t\ge0$,

$$
\lambda_1\le\frac1{2^{d+1}-3},\qquad
\Pr(\tau\le t)\le\frac{t}{2^{d+1}-3}.
$$

### 19.5.6.1 Proof: Finite-Branch Transport Bound {#19.5.6.1}

:::tip[**Branch Exchange via the Rayleigh Quotient and Cut Crossings**]
:::

**I. The Branch Measure**

Each root branch has one vertex at the first level and twice as many at each successive level (**Shared Ancestry and Tree Distance** <Ref id="19.5.2" label="§19.5.2" />). Its size is $M=(N-1)/3=(3\cdot2^d-3)/3=2^d-1$. Within a branch (**Regular Bethe Fragment** <Ref id="3.2.1" label="§3.2.1" />), every vertex except the branch head has its parent inside the branch. The $M-1$ internal edges contribute twice to its degree sum and the root edge once, giving

$$
W=2(M-1)+1=2(2^d-1)-1=2^{d+1}-3 .
$$

For $E$ the undirected edge set, $\pi(x)=\deg(x)/(2|E|)$ sums to unity by endpoint counting. Each oriented edge carries mass $\pi(x)P(x,y)=\deg(x)/(2|E|\deg(x))=1/(2|E|)$ for walk matrix $P$. Summing over neighbors of $y$ returns $\deg(y)/(2|E|)=\pi(y)$.

**II. Spectral Test**

Write $A_{xy}$ for the undirected adjacency entries, so $\deg(x)P(x,y)=A_{xy}=A_{yx}$. For real functions define the degree-weighted inner product by

$$
\langle f,g\rangle_{\deg}=\sum_x\deg(x)f_xg_x .
$$

Interchanging the two indices gives

$$
\langle f,Pg\rangle_{\deg}
=\sum_{x,y}A_{xy}f_xg_y
=\sum_{y,x}\deg(y)P(y,x)f_xg_y
=\langle Pf,g\rangle_{\deg}.
$$

Hence $I-P$ is self-adjoint. Each vertex square occurs once per incident edge and each product occurs in both orientations. Pairing these terms gives

$$
\begin{aligned}
\langle f,(I-P)f\rangle_{\deg}
&=\sum_x\deg(x)f_x^2-\sum_{x,y}A_{xy}f_xf_y\\
&=\sum_{\{x,y\}\in E}(f_x^2-2f_xf_y+f_y^2)\\
&=\sum_{\{x,y\}\in E}(f_x-f_y)^2 .
\end{aligned}
$$

Zero energy forces equality along every edge and hence constancy by connectedness. For a nonzero function of weighted mean zero, expansion in the orthonormal eigenvectors outside the constant space gives

$$
\frac{\langle f,(I-P)f\rangle_{\deg}}{\langle f,f\rangle_{\deg}}
=\frac{\sum_{i\ge1}\lambda_i c_i^2}{\sum_{i\ge1}c_i^2}
\ge\frac{\lambda_1\sum_{i\ge1}c_i^2}{\sum_{i\ge1}c_i^2}=\lambda_1 .
$$

Assign $+1$ and $-1$ to two branches and zero elsewhere. Their weighted sum is $W-W=0$ and squared norm $W+W=2W$. Only their two root edges contribute, with energy $(1-0)^2+(-1-0)^2=2$. Hence $\lambda_1\le2/(2W)=1/W$.

**III. First Exit**

Let $B$ denote the chosen branch and $F_s$ an outward crossing of its root edge at step $s$. Every first exit uses this edge. Under stationarity $\Pr_\pi(F_s)=1/(2|E|)$ and $\pi(B)=W/(2|E|)$. Bounding the indicator of the union by the sum of the crossing indicators gives

$$
\begin{aligned}
\Pr_{\pi(\cdot\mid B)}(\tau\le t)
&=\frac{\Pr_\pi(X_0\in B,\ \tau\le t)}{\pi(B)}
\le\frac{\sum_{s=1}^t\Pr_\pi(F_s)}{\pi(B)}\\
&=\frac{t/(2|E|)}{W/(2|E|)}=\frac{t}{W}.
\end{aligned}
$$

For $t=0$ the sum is empty and the initial point lies inside $B$.

Q.E.D.

### 19.5.6.2 Commentary: Branch Bottlenecks versus Density Equilibration {#19.5.6.2}

:::info[**Branch Capacity and the Time Scale of Exchange**]
:::

Doubling the number of descendants in a branch leaves a single edge through which a walker can reach the root (**Finite-Branch Transport Bound** <Ref id="19.5.6" label="§19.5.6" />). A walker placed at the branch head can still cross in one step. For a walker sampled throughout the branch with degree weights, however, the fraction near that exit shrinks. Even the time needed to traverse a shortest route between opposite leaves becomes insufficient for most of this population to leave its starting branch.

A second route to regional agreement arises when two nonnegative cycle densities obey the same driven mean-field equation with common $\Lambda>0$, $\mu=1/\sqrt{2\pi}$ and $\lambda_{\mathrm{cat}}=e-1$. Both converge to the same equilibrium (**Global Stability** <Ref id="5.4.3" label="§5.4.3" />). Inserting that equilibrium between the two readings gives $|\rho_A-\rho_B|=|(\rho_A-\rho^*)+(\rho^*-\rho_B)|\le|\rho_A-\rho^*|+|\rho_B-\rho^*|\to0$. This argument allows the regions to start at different densities. Its force comes from their common evolution law and parameters.

Radiation brings a third question. After reheating, photons in a dense charged plasma undergo scattering and processes that change photon number (**Plasma Ergodic Mixing** <Ref id="22.1.2" label="§22.1.2" />). The comparison there is between the local collision rate and the expansion rate. Even when each region reaches a blackbody spectrum, the temperature of that spectrum depends on its energy density. Equality of temperatures across regions therefore requires information about their energy histories beyond the shape of the local equilibrium distribution.

---

### 19.5.7 Proof: Regional Count Concentration on a Causal Tree {#19.5.7}

:::tip[**Regional Agreement via Conditional Variance Sums**]
:::

**I. Leaf Regions**

Two samples may occupy opposite root branches, sharing only the root (**Shared Ancestry and Tree Distance** <Ref id="19.5.2" label="§19.5.2" />). Write $\mathbb E_2,\operatorname{Var}_2,\operatorname{Cov}_2$ for moments conditional on $A_2$. For a union $L$ of whole groups each row has one diagonal entry, one sibling entry, two cousin entries and $n-4$ zeros (**Independent Leaf Groups after Two Rewrites** <Ref id="19.5.3" label="§19.5.3" />). Hence

$$
\begin{aligned}
\mathbb E_2\bar Y&=n^{-1}\sum_{v\in L}m_L=m_L,\\
\operatorname{Var}_2(\bar Y)
&=\frac1{n^2}\sum_{v\in L}\sum_{w\in L}\operatorname{Cov}_2(Y_v,Y_w)
=\frac{n(V+S+2F)}{n^2}=\frac{K_L}{n},
\quad K_L=V+S+2F .
\end{aligned}
$$

For disjoint such regions $L,L'$ of equal size, independence and equal means yield

$$
\mathbb E_2[(\bar Y_L-\bar Y_{L'})^2]
=\frac{K_L}{n}+\frac{K_L}{n}-2\cdot0+(m_L-m_L)^2
=\frac{2K_L}{n}.
$$

**II. Interior Regions**

For a sample $B$ of $n$ indices, write $a_v,b_v$ for the numbers of other sampled edges at separations **1** and **2** from $v$. The adjacency counts and signs (**Interior Survival Covariance** <Ref id="19.5.4" label="§19.5.4" />) imply $a_v\le4$, $\gamma_1\ge0$ and $\gamma_2\le0$. Therefore

$$
\begin{aligned}
\mathbb E_2\bar I&=n^{-1}nm_B=m_B,\\
\operatorname{Var}_2(\bar I)
&=\frac1{n^2}\sum_{v\in B}(\gamma_0+a_v\gamma_1+b_v\gamma_2)
\le\frac{n(\gamma_0+4\gamma_1)}{n^2}
=\frac{K_B}{n},\quad K_B=\gamma_0+4\gamma_1 .
\end{aligned}
$$

Both constants involve only fixed local probabilities. They are finite since $0\le Y_v\le3$ and $0\le I_v\le1$.

**III. Concentration and Its Domain**

For either average $X$ with mean $m$ and coefficient $K$, the squared deviation is at least $\epsilon^2$ on the indicated event and nonnegative elsewhere. Consequently

$$
\epsilon^2\Pr(|X-m|\ge\epsilon\mid A_2)
=\mathbb E_2[\epsilon^2\mathbf1_{\{|X-m|\ge\epsilon\}}]
\le\mathbb E_2[(X-m)^2]=\operatorname{Var}_2(X)\le K/n .
$$

Division by $\epsilon^2>0$ gives the two bounds. The zero entries in the leaf sum distinguish this law from the **Finite Bethe Resolvent** <Ref id="19.5.5" label="§19.5.5" />, for which opposite branches give $R_db_d^2>0$. At the diameter time $t=2d$, the exit probability (**Finite-Branch Transport Bound** <Ref id="19.5.6" label="§19.5.6" />) is at most $2d/(2^{d+1}-3)$. For $d\ge3$, $2^d-3\ge8-3>0$. Every term of the binomial sum is nonnegative, so retaining the term with index **2** gives

$$
\begin{aligned}
2^{d+1}-3&=2^d+(2^d-3)\ge2^d=(1+1)^d\\
&=\sum_{j=0}^{d}\binom dj\ge\binom d2
=\frac{d(d-1)}{2},\\
\Pr(\tau\le2d)&\le\frac{2d}{2^{d+1}-3}
\le\frac{2d}{d(d-1)/2}=\frac{4d}{d(d-1)}
=\frac4{d-1}\longrightarrow0 .
\end{aligned}
$$

Thus the count bounds hold even where the comparison walk rarely leaves its branch in a diameter's worth of steps.

Q.E.D.

### 19.5.7.1 Example: Opposite Branches and a Split Leaf Group {#19.5.7.1}

:::tip[**Regional Error by Sampling Whole and Partial Families**]
:::

**I. Two Root Branches**

At depth **15** start with the height-one root seed, $\mu=1/\sqrt{2\pi}$ and $\lambda=e-1$, retaining both passing batches. In each of two different root branches the head has **14** generations of binary descendants. The leaf and grandparent counts per branch are

$$
n=2^{15-1}=2^{14}=16384,\qquad n/4=4096 .
$$

**II. Error of the Difference**

The branch averages have equal means and disjoint trial lists (**Regional Count Concentration on a Causal Tree** <Ref id="19.5.1" label="§19.5.1" />). Using the rounded coefficient $K_L\approx0.2700138598$, their mean squared difference is

$$
\frac{2K_L}{16384}=\frac{K_L}{8192}
\approx\frac{0.2700138598}{8192}\approx0.0000329607 .
$$

The root mean square difference lies between **0.0057** and **0.0058** at this precision, since $0.0057^2=0.00003249$ and $0.0058^2=0.00003364$.

**III. Splitting One Group**

If the two readings instead average sibling pairs from a single grandparent, each cross pair consists of cousins. The covariance of the pair averages is $(F+F+F+F)/4=F$. Each pair average has variance $(V+S+S+V)/4=(V+S)/2$. Their squared difference therefore has expectation

$$
2(V+S)/2-2F=V+S-2F
\approx0.1860962643+0.0796758684-0.0042417270
=0.2615304057 .
$$

The whole-group formula at $n=2$ would give $2K_L/2=K_L$. It fails here because the split puts correlated observations on opposite sides of the comparison. Neither sampling scheme measures a radiation temperature.

### 19.5.7.2 Diagram: Common Ancestry and Interbranch Transport {#19.5.7.2}

:::note[**Shared History and Exchange via a Single Root Edge**]
:::

```text
                 original directions                 comparison walk

                      root o                               o
                   /     |     \                           |
                  v      v      v                    one cut edge
                 A       B       C                         |
                / \     / \     / \                        A
               ...     ...     ...                       /   \
                a               a'                     ...   ...
              /   \           /   \                  branch weight
             b     c         b'    c'                2^(d+1) - 3
            / \   / \       / \   / \
           0   1 2   3     4   5 6   7
           |_________|     |_________|
             group L         group R

           shared vertex o, disjoint local trial lists
           distance between opposite leaves = 2d
```

---

### 19.5.Z Implications and Synthesis {#19.5.Z}

:::note[**Causal History and Regional Uniformity**]
:::

The horizon problem asks what distant regions could have shared and how that common past could become visible in their present radiation. Opposite branches of the vacuum tree inherit the same root before tunneling (**Shared Ancestry and Tree Distance** <Ref id="19.5.2" label="§19.5.2" />). The static Gaussian comparison shows how little of a random root fluctuation may remain accessible even to the entire leaf boundary. A walk in the reverse direction faces a different obstacle. All descendants of a branch share one exit to the root (**Finite-Branch Transport Bound** <Ref id="19.5.6" label="§19.5.6" />).

The two passing rewrites nevertheless give a quantitative form of regional agreement (**Regional Count Concentration on a Causal Tree** <Ref id="19.5.1" label="§19.5.1" />). Whole families of leaves have mean incidence about **0.79149** and regional variance about $0.27001/n$. At depth **15**, opposite branches of **16,384** leaves each have a root mean square difference below **0.0058**. Deep interior survival fractions concentrate around **0.98594** with variance at most $K_B/n$, where $K_B\approx0.03752$. The contrast between those two readings persists as the sampling errors shrink.

Beyond the opening rewrites, regions governed by the same driven density equation approach a common attractor (**Global Stability** <Ref id="5.4.3" label="§5.4.3" />). The later plasma calculation concerns equilibration of the photon distribution (**Plasma Ergodic Mixing** <Ref id="22.1.2" label="§22.1.2" />). Connecting the early count statistics to the sky also requires following the fluctuations that survive around the regional means. On the calibrated inflationary branch, how do the evolution of cycle density, steric suppression of noise and the timing of horizon exit determine the scale dependence of the curvature spectrum?

---

## 19.6 Overdense Bottleneck Inflation and Spectral Red Tilt {#19.6}

Sustained cosmic inflation poses a sharp dynamical hurdle for any discrete pre-geometric substrate: generating more than fifty e-folds of accelerated expansion, imprinting a nearly scale-invariant red-tilted spectrum ($n_s \approx 0.965$) with suppressed primordial tensor power ($r < 0.036$), and terminating acceleration cleanly in finite time so the universe can reheat. On a fixed vertex carrier, the Master Equation relaxes monotonically toward $\rho^* \approx 0.037061$ and cannot sustain prolonged expansion. Connecting the overdense post-ignition burst and second-rewrite dynamics to observable primordial spectra therefore requires coupling local cycle rewrites to active vertex creation.

Attempts to build slow-roll inflation on the sub-attractor branch below $\rho^*$ fail on both kinematic and structural grounds. Because every fresh-vertex nucleation adjoins one vertex together with one directed triangle ($\Delta N = +1, \Delta N_3 = +1$), it pushes the intensive density $\rho = N_3/N$ strictly upward alongside the positive fixed-$N$ drift $F(\rho) > 0$, capping sub-attractor expansion to a fraction of a single e-fold. Pasting a local exponential Hubble fit onto a sub-attractor window also forces the trajectory to cross the uniqueness barrier at $\rho^*$ to reach Chapter 20's overdense reheating regime, while leaving the spectral tilt and tensor amplitude tied to fitted window constants rather than substrate dynamics.

We resolve both obstructions by coupling the canonical Master Equation directly to excess-stress fresh-vertex nucleation on the overdense branch $\rho \in (\rho^*, 1)$ under the established triangle-volume law. On this branch, catalytic cycle deletion ($F(\rho) < 0$) and steric-damped vertex nucleation ($(1-\rho)\Gamma(\rho) > 0$) oppose one another, creating a parameter-free quasi-saddle bottleneck pinned solely by vacuum constants at $\rho_t \approx 0.154514$. Under a small positive bottleneck gap $\eta_0$, the trajectory traverses hundreds of e-folds of accelerated expansion, exits cleanly at $\varepsilon_1(\rho_{\mathrm{exit}}) = 1$ ($\rho_{\mathrm{exit}} \approx 0.140717 > \rho^*$), and delivers Starobinsky-class observables ($n_s \approx 0.965292$, $r \approx 5.387 \times 10^{-4}$ at $N = 55$, $\eta_0 = 10^{-7}$) with only the global drift clock anchored to the scalar amplitude $A_s$.

---

### 19.6.1 Theorem: Overdense Bottleneck Inflation {#19.6.1}

:::info[**Overdense Bottleneck Inflation by Coupled Currents**]
:::

Let $s$ be drift time, $c = 6/\sqrt{2\pi}$, $\lambda = e - 1$, $F(\rho) = (1/64 + 9\rho^2)e^{-c\rho} - \rho/2 - 3\lambda\rho^2$ be the canonical fixed-$N$ flux (**Thermodynamic Fluxes** <Ref id="5.2.1" label="§5.2.1" />) with unique positive equilibrium $\rho^* \approx 0.037061286260$, and adopt the four Chapter 19 continuum postulates: (i) additive currents $N' = N\Gamma(\rho)$, $N_3' = N[F(\rho) + \Gamma(\rho)]$, and $\rho' = F(\rho) + (1-\rho)\Gamma(\rho)$ under triangle volume $a \propto N_3^{1/3}$ with $H_s(\rho) = [F(\rho) + \Gamma(\rho)]/(3\rho)$; (ii) excess-stress quadratic activation $\Gamma(\rho) = \gamma_0(\rho - \rho^*)_+^2 e^{-c\rho}$ with $\gamma_0 = R_{2,\min}(1 - \eta_0)$ and $0 < \eta_0 < 1$, where $R_2(\rho) = -F(\rho)/[(1-\rho)(\rho-\rho^*)^2 e^{-c\rho}]$ attains its unique minimum $R_{2,\min}$ at $\rho_t$; (iii) constant lapse $N_L = \mathrm{d}t/\mathrm{d}s > 0$ giving $H = H_s/N_L$; and (iv) single-clock horizon-exit spectra $\mathcal{P}_{\mathcal{R}}(k) = H^2/(8\pi^2 M_P^2 \varepsilon_1)$ and $r = 16\varepsilon_1$ at $k = aH$. Then $\rho' < 0$ on $(\rho^*, 1)$, and for sufficiently small $\eta_0 > 0$ there is a finite-time acceleration window $(\rho_{\mathrm{exit}}, \rho_{\mathrm{up}}) \ni \rho_t$ with $0 < \varepsilon_1 < 1$, $\ddot a > 0$, $\dot H < 0$, unique graceful exit $\varepsilon_1(\rho_{\mathrm{exit}}) = 1$ with $H(\rho_{\mathrm{exit}}) > 0$, clock-invariant slow-roll functions, exact red tilt

$$
n_s - 1 = \frac{\mathrm{d}\ln\mathcal{P}_{\mathcal{R}}}{\mathrm{d}\ln k} = -\frac{2\varepsilon_1 + \varepsilon_2}{1 - \varepsilon_1} < 0, \qquad \varepsilon_2 = \frac{\mathrm{d}\ln\varepsilon_1}{\mathrm{d}\ln a},
$$

and a unique clock calibration $N_L$ fixing $\mathcal{P}_{\mathcal{R}}(k_*) = A_s = 2.10 \times 10^{-9}$ at $N = 55$.

### 19.6.1.1 Commentary: Argument Outline {#19.6.1.1}

:::tip[**Structure of the Overdense Bottleneck Inflation Argument via Quasi-Saddle Flow**]
:::

The proof proceeds by construction: first bounding sub-attractor expansion to locate inflation on the overdense branch, then proving uniqueness of the parameter-free bottleneck density, establishing clock invariance and the finite-time acceleration bracket, and finally differentiating the horizon-exit spectrum and anchoring the drift clock.

```text
• 19.6.1 Theorem Overdense Bottleneck Inflation  [by construction]
│
├── 19.6.2 Lemma: Sub-Attractor Expansion Ceiling
│   ├── 19.6.2.1 Proof: Sub-Attractor Expansion Ceiling
│   └── 19.6.2.2 Commentary: Sub-Attractor Expansion Ceiling
│
├── 19.6.3 Lemma: Parameter-Free Quasi-Saddle Bottleneck
│   ├── 19.6.3.1 Proof: Parameter-Free Quasi-Saddle Bottleneck
│   └── 19.6.3.2 Commentary: Parameter-Free Quasi-Saddle Bottleneck
│
├── 19.6.4 Lemma: Clock-Invariant Slow-Roll Window
│   ├── 19.6.4.1 Proof: Clock-Invariant Slow-Roll Window
│   └── 19.6.4.2 Commentary: Clock-Invariant Slow-Roll Window
│
├── 19.6.5 Lemma: Horizon-Exit Spectral Tilt
│   ├── 19.6.5.1 Proof: Horizon-Exit Spectral Tilt
│   └── 19.6.5.2 Commentary: Starobinsky-Class Spectral Tilt
│
└── 19.6.6 Proof: Overdense Bottleneck Inflation
    ├── 19.6.6.1 Example: Bottleneck Observables and Sensitivity
    ├── 19.6.6.2 Calculation: Overdense Bottleneck Nonlinear Integration
    └── 19.6.6.3 Diagram: Overdense Bottleneck Horizon Exit
```

---

### 19.6.2 Lemma: Sub-Attractor Expansion Ceiling {#19.6.2}

:::info[**Sub-Attractor Expansion Ceiling by Additive Currents**]
:::

Let $N' = N\Gamma(\rho)$ and $N_3' = N[F(\rho) + \Gamma(\rho)]$ with $\Gamma(\rho) \ge 0$ on a sub-attractor interval $0 < \rho_a < \rho_b < \rho^*$ where $F(\rho) > 0$. Then $\rho' > 0$ and the e-fold increments under triangle volume ($a_C \propto N_3^{1/3}$) and node volume ($a_N \propto N^{1/3}$) satisfy

$$
\Delta\ln a_C \le \frac{1}{3}\ln\!\left(\frac{\rho_b(1-\rho_a)}{\rho_a(1-\rho_b)}\right), \qquad \Delta\ln a_N \le \frac{1}{3}\ln\!\left(\frac{1-\rho_a}{1-\rho_b}\right).
$$

### 19.6.2.1 Proof: Sub-Attractor Expansion Ceiling {#19.6.2.1}

:::tip[**Sub-Attractor Ceiling via Drift Integration**]
:::

**I. Intensive Density Equation**

With $\rho = N_3/N$, differentiating the ratio using $N' = N\Gamma$ and $N_3' = N(F + \Gamma)$ yields

$$
\rho' = \frac{N_3'N - N_3N'}{N^2} = (F + \Gamma) - \rho\Gamma = F(\rho) + (1-\rho)\Gamma(\rho).
$$

On $(0, \rho^*)$, $F(\rho) > 0$ (**Global Stability** <Ref id="5.4.3" label="§5.4.3" />), $1 - \rho > 0$, and $\Gamma(\rho) \ge 0$. Hence $\rho' \ge F(\rho) > 0$, so $\rho$ is strictly increasing and invertible as an integration variable.

**II. Triangle-Volume Ceiling**

For $a_C \propto N_3^{1/3}$ (**Volume-Complexity Link** <Ref id="19.2.1" label="§19.2.1" />), the drift-time logarithmic derivative is $(\ln a_C)' = N_3'/(3N_3) = (F + \Gamma)/(3\rho)$. Dividing by $\rho' = F + (1-\rho)\Gamma > 0$ gives

$$
\frac{\mathrm{d}\ln a_C}{\mathrm{d}\rho} = \frac{F + \Gamma}{3\rho[F + (1-\rho)\Gamma]}.
$$

Since $0 < 1 - \rho < 1$ and $F > 0$, the denominator satisfies $F + (1-\rho)\Gamma > (1-\rho)(F + \Gamma)$. Dividing by this strictly smaller positive quantity yields

$$
\frac{\mathrm{d}\ln a_C}{\mathrm{d}\rho} \le \frac{1}{3\rho(1-\rho)} = \frac{1}{3}\left(\frac{1}{\rho} + \frac{1}{1-\rho}\right).
$$

Integrating from $\rho_a$ to $\rho_b$ gives $\Delta\ln a_C \le \frac{1}{3}\ln[\rho_b(1-\rho_a)/(\rho_a(1-\rho_b))]$.

**III. Node-Volume Ceiling**

For comparison, under $a_N \propto N^{1/3}$, $(\ln a_N)' = \Gamma/3$. Because $F > 0$ implies $(1-\rho)\Gamma < F + (1-\rho)\Gamma$,

$$
\frac{\mathrm{d}\ln a_N}{\mathrm{d}\rho} = \frac{\Gamma}{3[F + (1-\rho)\Gamma]} \le \frac{1}{3(1-\rho)}.
$$

Integrating from $\rho_a$ to $\rho_b$ gives $\Delta\ln a_N \le \frac{1}{3}\ln[(1-\rho_a)/(1-\rho_b)]$. On $[\rho_a, \rho_b] = [0.015, 0.030]$, the two exact bounds evaluate to $\frac{1}{3}\ln(197/97) \approx 0.236164$ and $\frac{1}{3}\ln(197/194) \approx 0.005115$ e-folds.

Q.E.D.

### 19.6.2.2 Commentary: Sub-Attractor Expansion Ceiling {#19.6.2.2}

:::info[**Kinematic Exclusion of Sub-Attractor Slow Roll Under Coupled Fresh-Vertex Nucleation**]
:::

Coupling fixed-$N$ Master Equation rewrites to fresh-vertex nucleation yields the exact intensive evolution $\rho' = F(\rho) + (1 - \rho)\Gamma(\rho)$ (**Sub-Attractor Expansion Ceiling** <Ref id="19.6.2" label="§19.6.2" />). Below the equilibrium attractor ($\rho < \rho^*$), both $F(\rho)$ and $(1 - \rho)\Gamma(\rho)$ are strictly positive, so vertex creation and edge closure pull the intensive density upward in the same direction instead of holding it in quasi-static balance.

Because no opposing flux slows the climb of $\rho$, total expansion across any sub-attractor interval is tightly bounded independently of how fast vertices nucleate. Across the historical benchmark window $[0.015, 0.030]$, triangle-volume scaling permits at most **0.236** e-folds and node-volume scaling permits at most **0.0051** e-folds. This ceiling eliminates sub-attractor slow roll within the additive current model and aligns macroscopic inflation directly with the microscopic ignition results (**Primordial Loop Nucleation and First Rewrite** <Ref id="19.1.2" label="§19.1.2" />), where the first ordinary rewrites immediately populate the overdense branch $\rho > \rho^*$.

---

### 19.6.3 Lemma: Parameter-Free Quasi-Saddle Bottleneck {#19.6.3}

:::info[**Quasi-Saddle Bottleneck by Series Convexity**]
:::

Let $R_2(\rho) = -F(\rho)/[(1-\rho)(\rho-\rho^*)^2 e^{-c\rho}]$ on $(\rho^*, 1)$ and $\Gamma(\rho) = \gamma_0(\rho - \rho^*)_+^2 e^{-c\rho}$ with $\gamma_0 = R_{2,\min}(1-\eta_0)$ and $0 < \eta_0 < 1$. Then $R_2(\rho)$ is strictly positive, diverges to $+\infty$ at both endpoints, and attains a unique, nondegenerate global minimum $R_{2,\min} \approx 5.099726475650$ at $\rho_t \approx 0.154513573919$ ($R_2''(\rho_t) \approx 588.257334$), while the coupled drift satisfies $\rho' < 0$ everywhere on $(\rho^*, 1)$ with $H_s(\rho_t) > 0$, $H_s'(\rho_t) > 0$, and $\dot H(\rho_t) < 0$ for small $\eta_0 > 0$.

### 19.6.3.1 Proof: Parameter-Free Quasi-Saddle Bottleneck {#19.6.3.1}

:::tip[**Bottleneck Uniqueness via Series Convexity**]
:::

**I. Positivity and Series Expansion**

On $(\rho^*, 1)$, $F(\rho) < 0$ (**Global Stability** <Ref id="5.4.3" label="§5.4.3" />), $(1-\rho) > 0$, and $(\rho-\rho^*)^2 e^{-c\rho} > 0$, so $R_2(\rho) > 0$. Write $u = \rho^*$, $z = \rho - u \in (0, d)$ with $d = 1 - u$, and define

$$
A(\rho) \equiv -e^{c\rho}F(\rho) = \left(\frac{\rho}{2} + 3\lambda\rho^2\right)e^{c\rho} - \frac{1}{64} - 9\rho^2.
$$

Expanding $A(u + z) = \sum_{j \ge 1} a_j z^j$ gives zero constant term because $F(u) = 0$ (**Transcendental Balance** <Ref id="5.4.1" label="§5.4.1" />). Differentiating at $u$ yields $a_1 = A'(u) = -e^{cu}F'(u) > 0$ since $F'(u) < 0$. For every order $j \ge 3$, the quadratic subtraction $-1/64 - 9\rho^2$ has zero $j$-th derivative, while $\frac{\rho}{2} + 3\lambda\rho^2$ and $e^{c\rho}$ have strictly positive Taylor coefficients around $u > 0$. By the Cauchy product of positive series, $a_j > 0$ for all $j \ge 3$ (while $a_2$ may have either sign).

**II. Uniqueness and Nondegeneracy**

Set $B(z) = A(u+z)/z^2 = a_1/z + a_2 + \sum_{j \ge 3} a_j z^{j-2}$ on $(0, d)$, so $R_2(u+z) = B(z)/(d-z)$. Differentiating twice gives

$$
B''(z) = \frac{2a_1}{z^3} + \sum_{j \ge 4} (j-2)(j-3)a_j z^{j-4} > 0
$$

for every $z \in (0, d)$ because $a_1 > 0$ and $a_j > 0$ for $j \ge 4$. The first derivative of $R_2$ is

$$
R_2'(u+z) = \frac{(d-z)B'(z) + B(z)}{(d-z)^2}.
$$

Its numerator $g(z) = (d-z)B'(z) + B(z)$ satisfies $g'(z) = (d-z)B''(z) > 0$ on $(0, d)$, so $g$ is strictly increasing. As $z \to 0^+$, $g(z) \sim -da_1/z^2 \to -\infty$; as $z \to d^-$, $g(z) \to B(d) = A(1)/d^2 > 0$. By the intermediate value theorem and strict monotonicity, $g$ has a unique root $z_t \in (0, d)$, giving a unique interior minimum $\rho_t = u + z_t$. Moreover, $R_2''(\rho_t) = g'(z_t)/(d - z_t)^2 = B''(z_t)/(d - z_t) > 0$, proving nondegeneracy. The boundary limits follow from $B(z) \sim a_1/z \to +\infty$ as $z \to 0^+$ and $(d-z)^{-1} \to +\infty$ as $z \to d^-$.

**III. Sign of Drift and Hubble Slope at the Bottleneck**

Factoring the intensive drift yields

$$
D(\rho) \equiv \rho' = F(\rho) + (1-\rho)\Gamma(\rho) = (1-\rho)(\rho-u)^2 e^{-c\rho}\big[\gamma_0 - R_2(\rho)\big].
$$

For $0 < \eta_0 < 1$, $\gamma_0 = (1-\eta_0)R_{2,\min} < R_{2,\min} \le R_2(\rho)$ on $(u, 1)$, so $D(\rho) < 0$ everywhere on $(u, 1)$. Under triangle volume, $H_s(\rho) = \Gamma(\rho)/3 + D(\rho)/(3\rho)$. At $\rho_t \approx 0.154514$, $D(\rho_t) = O(\eta_0)$ while $\Gamma(\rho_t)/3 \approx 0.016200 > 0$, and

$$
\left.\frac{\mathrm{d}}{\mathrm{d}\rho}\left(\frac{\Gamma(\rho)}{3}\right)\right|_{\rho_t} = \frac{\Gamma(\rho_t)}{3}\left(\frac{2}{\rho_t - u} - c\right) \approx 0.016200\,(17.0282 - 2.3937) \approx 0.23708 > 0.
$$

Because $D'(\rho_t) = O(\eta_0)$ and $D(\rho_t) = O(\eta_0)$, for small $\eta_0 > 0$ both $H_s(\rho_t) > 0$ and $H_s'(\rho_t) > 0$, hence $\dot H(\rho_t) = H_s'(\rho_t)D(\rho_t)/N_L^2 < 0$.

Q.E.D.

### 19.6.3.2 Commentary: Parameter-Free Quasi-Saddle Bottleneck {#19.6.3.2}

:::info[**Geometric Pinning of the Inflationary Plateau Exclusively by Vacuum Constants**]
:::

On the overdense branch $\rho \in (\rho^*, 1)$, catalytic deletion drives $F(\rho) < 0$ while excess-stress fresh-vertex nucleation $\Gamma(\rho) = \gamma_0(\rho - \rho^*)_+^2 e^{-c\rho}$ pushes $\rho$ upward with steric factor $e^{-c\rho}$ (**Frictional Suppression** <Ref id="5.2.5" label="§5.2.5" />). Factoring the net drift through the dimensionless ratio $R_2(\rho) = -F(\rho)/[(1-\rho)(\rho-\rho^*)^2 e^{-c\rho}]$ exposes an intrinsic bottleneck that separates catalytic collapse from steric arrest (**Parameter-Free Quasi-Saddle Bottleneck** <Ref id="19.6.3" label="§19.6.3" />).

Because $R_2(\rho)$ diverges both as $\rho \to (\rho^*)^+$ (where linear decay outruns quadratic nucleation) and as $\rho \to 1^-$ (where $(1-\rho)$ shuts off intensive enrichment), power-series convexity guarantees a unique, nondegenerate interior global minimum $R_{2,\min} \approx 5.099726$ at $\rho_t \approx 0.154514$. Crucially, the location of this inflationary plateau is fixed entirely by vacuum constants $(\Lambda, \mu, \lambda)$, so no cosmological scale is tuned to place $\rho_t$ near Chapter 20's reheating threshold. Moreover, because $H_s'(\rho_t) > 0$ while $\rho' < 0$, the expansion rate $H(\rho) = H_s(\rho)/N_L$ necessarily decreases across the plateau ($\dot{H} < 0$), automatically satisfying the null-energy monotonicity required for red-tilted perturbations.

---

### 19.6.4 Lemma: Clock-Invariant Slow-Roll Window {#19.6.4}

:::info[**Slow-Roll Window by Clock Cancellation**]
:::

Let $N_L = \mathrm{d}t/\mathrm{d}s > 0$ be constant along the overdense bottleneck flow. Then $\varepsilon_1(\rho) = -H_s'(\rho)D(\rho)/H_s(\rho)^2$, $\varepsilon_2(\rho) = \varepsilon_1'(\rho)D(\rho)/[\varepsilon_1(\rho)H_s(\rho)]$, and $N_e(\rho_1, \rho_2) = \int_{\rho_2}^{\rho_1} H_s(\rho)/[-D(\rho)]\,\mathrm{d}\rho$ are independent of $N_L$, with asymptotic scaling $\sqrt{\eta_0}\,N_{\mathrm{window}} \to \frac{\pi}{3(1-\rho_t)}\sqrt{2R_{2,\min}/R_2''(\rho_t)} \approx 0.163090$ as $\eta_0 \to 0^+$, and for sufficiently small $\eta_0 > 0$ the triangle-volume branch admits an upper $H_s$-maximum $\rho_{\mathrm{up}} \in (\rho_t, 1)$ and a unique graceful exit $\rho_{\mathrm{exit}} \in (\rho_0^-, \rho_t)$ satisfying $\varepsilon_1(\rho_{\mathrm{exit}}) = 1$ and $H(\rho_{\mathrm{exit}}) > 0$.

### 19.6.4.1 Proof: Clock-Invariant Slow-Roll Window {#19.6.4.1}

:::tip[**Acceleration Window via Intermediate-Value Bracketing**]
:::

**I. Clock Invariance**

Since $\mathrm{d}/\mathrm{d}t = N_L^{-1}\,\mathrm{d}/\mathrm{d}s$ (**Lapse Function** <Ref id="14.1.1" label="§14.1.1" />) and $H = H_s/N_L$,

$$
\varepsilon_1 = -\frac{\dot H}{H^2} = -\frac{N_L^{-2} H_s'(\rho)D(\rho)}{N_L^{-2} H_s(\rho)^2} = -\frac{H_s'(\rho)D(\rho)}{H_s(\rho)^2}.
$$

Likewise, $\mathrm{d}\ln a = H\,\mathrm{d}t = H_s\,\mathrm{d}s = H_s\,\mathrm{d}\rho/D(\rho)$, cancelling $N_L$ identically from both $N_e$ and $\varepsilon_2 = \mathrm{d}\ln\varepsilon_1/\mathrm{d}\ln a = \varepsilon_1'(\rho)D(\rho)/[\varepsilon_1(\rho)H_s(\rho)]$.

**II. Asymptotic Duration Scaling**

Write $H_s = H_N + D/(3\rho)$ with $H_N = \Gamma/3$. The triangle-volume e-fold integral differs from the node-volume integral by $\frac{1}{3}\ln(\rho_2/\rho_1)$, which is bounded independently of $\eta_0$. For the node-volume part,

$$
\frac{H_N(\rho)}{-D(\rho)} = \frac{\gamma_0}{3(1-\rho)[R_2(\rho) - \gamma_0]}.
$$

Near $\rho_t$, $R_2(\rho) - \gamma_0 = \eta_0 R_{2,\min} + \frac{1}{2}R_2''(\rho_t)(\rho - \rho_t)^2 + O((\rho-\rho_t)^3)$ (**Parameter-Free Quasi-Saddle Bottleneck** <Ref id="19.6.3" label="§19.6.3" />). Setting $\rho - \rho_t = \sqrt{\eta_0}\,v$ and $u_0 = \sqrt{2R_{2,\min}/R_2''(\rho_t)}$, the integrand is dominated by an integrable multiple of $(1 + (v/u_0)^2)^{-1}$ on a small neighborhood of $\rho_t$ while the outer complement remains $O(1)$. Dominated convergence gives

$$
\lim_{\eta_0 \to 0^+} \sqrt{\eta_0}\,N_{\mathrm{window}} = \frac{R_{2,\min}}{3(1-\rho_t)}\int_{-\infty}^{\infty} \frac{\mathrm{d}v}{R_{2,\min} + \frac{1}{2}R_2''(\rho_t)v^2} = \frac{\pi}{3(1-\rho_t)}\sqrt{\frac{2R_{2,\min}}{R_2''(\rho_t)}} \approx 0.163090.
$$

At $\eta_0 = 0$, $D(\rho_t) = D'(\rho_t) = 0$, trapping incoming trajectories from above at an eternal de Sitter fixed point; for $\eta_0 < 0$, the larger of the two simple roots of $D = 0$ attracts the high-density branch.

**III. Intermediate-Value Bracketing of the Acceleration Window**

At $\rho_t$, $-D(\rho_t) = O(\eta_0)$ while $H_s(\rho_t) > 0$ and $H_s'(\rho_t) > 0$, so $\varepsilon_1(\rho_t) = O(\eta_0) \ll 1$.

On the lower side below $\rho_t$, under triangle volume $H_s(\rho) = [F(\rho) + \Gamma(\rho)]/(3\rho)$ decreases monotonically to a simple zero at $\rho_0^- \approx 0.114472 > \rho^*$ (where $F + \Gamma = 0$ while $D = F + (1-\rho)\Gamma = -\rho\Gamma < 0$ and $H_s'(\rho_0^-) > 0$). Consequently $\varepsilon_1(\rho) = -H_s'(\rho)D(\rho)/H_s(\rho)^2 \to +\infty$ as $\rho \to (\rho_0^-)^+$. By the intermediate value theorem, there exists a graceful exit $\rho_{\mathrm{exit}} \in (\rho_0^-, \rho_t)$ with $\varepsilon_1(\rho_{\mathrm{exit}}) = 1$ and $H_s(\rho_{\mathrm{exit}}) > 0$. Uniqueness on $(\rho_0^-, \rho_t)$ follows from the strict monotonicity of $\varepsilon_1$ below $\rho_t$.

On the upper side above $\rho_t$, under triangle volume $H_s(\rho)$ vanishes at a second zero $\rho_0^+ \approx 0.244924$ and attains a smooth local maximum at $\rho_{\mathrm{up}} \approx 0.179978$ where $H_s'(\rho_{\mathrm{up}}) = 0$ and $\varepsilon_1$ crosses from negative to positive, bounding the positive-$\varepsilon_1$ accelerating plateau on $(\rho_{\mathrm{exit}}, \rho_{\mathrm{up}})$. On the node-volume comparison branch ($H_N = \Gamma/3$), $\varepsilon_1^{(N)}(\rho) = -3[2/(\rho-\rho^*) - c]D(\rho)/\Gamma(\rho)$ does not diverge to $+\infty$ as $\rho \to 1^-$; it limits instead to $\varepsilon_1^{(N)}(1) = -10.63289$ after a crossing near $0.85736$. The upper entry point $\rho_{\mathrm{enter}}^{(N)} \approx 0.181222$ is therefore bracketed directly by $\varepsilon_1^{(N)}(\rho_t) \ll 1$ and the verified interior point $\varepsilon_1^{(N)}(0.85) \approx 1.464 > 1$, while the unique lower exit $\rho_{\mathrm{exit}}^{(N)} \approx 0.136327$ is bracketed by the $+\infty$ divergence as $\rho \to (\rho^*)^+$ since both $2/(\rho-\rho^*) - c$ and $(1-\rho)(R_2/\gamma_0 - 1)$ are positive and strictly decreasing on $(\rho^*, \rho_t)$.

Q.E.D.

### 19.6.4.2 Commentary: Clock-Invariant Slow-Roll Window {#19.6.4.2}

:::info[**Finite-Time Acceleration Window, Graceful Exit, and Sensitivity to the Bottleneck Gap**]
:::

Under a constant drift-to-proper clock conversion $N_L = \mathrm{d}t/\mathrm{d}s > 0$, the lapse scale cancels identically out of the first slow-roll parameter $\varepsilon_1(\rho)$, the second slow-roll parameter $\varepsilon_2(\rho)$, and the e-fold integral $N_e$ (**Clock-Invariant Slow-Roll Window** <Ref id="19.6.4" label="§19.6.4" />). Every dimensionless inflationary trajectory is therefore controlled by a single positive parameter: the bottleneck gap $\eta_0 = 1 - \gamma_0/R_{2,\min}$.

This parameter cleanly separates three cosmological regimes. At $\eta_0 \le 0$, the drift vanishes at $\rho_t$ or splits into two real fixed points, trapping the overdense graph in eternal de Sitter expansion with no exit. For overly large $\eta_0$, the trajectory drops through $\rho_t$ too rapidly to accumulate fifty e-folds. Inside the small-gap regime $0 < \eta_0 \ll 1$ (for instance $\eta_0 = 10^{-7}$, giving **514.92** total e-folds under triangle volume and **515.12** under node volume), $\varepsilon_1(\rho)$ dips far below unity across the plateau before rising steeply on the lower wing to cross $\varepsilon_1(\rho_{\mathrm{exit}}) = 1$ in finite time at $\rho_{\mathrm{exit}} \approx 0.140717 > \rho^*$ with strictly positive Hubble rate $H(\rho_{\mathrm{exit}}) > 0$.

---

### 19.6.5 Lemma: Horizon-Exit Spectral Tilt {#19.6.5}

:::info[**Spectral Tilt by Horizon-Exit Differentiation**]
:::

Let $0 < \varepsilon_1 < 1$ on $(\rho_{\mathrm{exit}}, \rho_{\mathrm{up}})$ with horizon-crossing scale $k = aH$, scalar power $\mathcal{P}_{\mathcal{R}}(k) = H^2/(8\pi^2 M_P^2 \varepsilon_1)$, tensor-to-scalar ratio $r = 16\varepsilon_1$, and observed pivot amplitude $A_s$ at $\rho_{\mathrm{piv}}$. Then $\mathrm{d}\ln k/\mathrm{d}s = H_s(1 - \varepsilon_1) > 0$, the spectral index and running satisfy

$$
n_s - 1 = -\frac{2\varepsilon_1 + \varepsilon_2}{1 - \varepsilon_1}, \qquad \alpha_s = \frac{\mathrm{d}n_s}{\mathrm{d}\ln k} = \frac{n_s'(\rho)D(\rho)}{H_s(\rho)(1 - \varepsilon_1)},
$$

and the drift-to-proper lapse is uniquely fixed by $N_L M_P = H_s(\rho_{\mathrm{piv}})/\sqrt{8\pi^2\,\varepsilon_1(\rho_{\mathrm{piv}})\,A_s}$.

### 19.6.5.1 Proof: Horizon-Exit Spectral Tilt {#19.6.5.1}

:::tip[**Spectral Observables via Logarithmic Differentiation**]
:::

**I. Monotonicity of Horizon Crossing**

Differentiating $\ln k = \ln a + \ln H$ with respect to proper time gives

$$
\frac{\mathrm{d}\ln k}{\mathrm{d}t} = \frac{\dot a}{a} + \frac{\dot H}{H} = H(1 - \varepsilon_1).
$$

Converting to drift time via $\mathrm{d}t = N_L\,\mathrm{d}s$ (**Clock-Invariant Slow-Roll Window** <Ref id="19.6.4" label="§19.6.4" />) cancels $N_L$ and yields $\mathrm{d}\ln k/\mathrm{d}s = H_s(1 - \varepsilon_1) > 0$ whenever $H_s > 0$ and $\varepsilon_1 < 1$. Thus $k(s)$ is strictly increasing and invertible across the acceleration window.

**II. Exact Tilt and Running**

Taking the logarithm of $\mathcal{P}_{\mathcal{R}} = H^2/(8\pi^2 M_P^2 \varepsilon_1)$ and differentiating in proper time gives

$$
\frac{\mathrm{d}\ln\mathcal{P}_{\mathcal{R}}}{\mathrm{d}t} = 2\frac{\dot H}{H} - \frac{\dot\varepsilon_1}{\varepsilon_1} = -2H\varepsilon_1 - H\varepsilon_2 = -H(2\varepsilon_1 + \varepsilon_2).
$$

Dividing by $\mathrm{d}\ln k/\mathrm{d}t = H(1 - \varepsilon_1)$ cancels $H$ and yields $n_s - 1 = -(2\varepsilon_1 + \varepsilon_2)/(1 - \varepsilon_1)$. Applying the chain rule once more gives $\alpha_s = (\mathrm{d}n_s/\mathrm{d}s)/(\mathrm{d}\ln k/\mathrm{d}s) = n_s'(\rho)D(\rho)/[H_s(\rho)(1 - \varepsilon_1)]$. On the exit wing of the quadratic quasi-saddle (**Parameter-Free Quasi-Saddle Bottleneck** <Ref id="19.6.3" label="§19.6.3" />) where $N(\delta) \propto \delta^{-1}$ for $\delta = \rho_t - \rho \gg \sqrt{\eta_0}$, $\varepsilon_1 \propto \delta^2 \propto N^{-2}$ and $\varepsilon_2 = -\mathrm{d}\ln\varepsilon_1/\mathrm{d}N \sim 2/N$, producing the asymptotic Starobinsky scaling $1 - n_s \sim 2/N$ while keeping $r = 16\varepsilon_1 \propto N^{-2}$ strongly suppressed.

**III. Clock Amplitude Lock**

Substituting $H(\rho_{\mathrm{piv}}) = H_s(\rho_{\mathrm{piv}})/N_L$ into $\mathcal{P}_{\mathcal{R}}(\rho_{\mathrm{piv}}) = A_s$ yields

$$
A_s = \frac{H_s(\rho_{\mathrm{piv}})^2}{8\pi^2 (N_L M_P)^2 \varepsilon_1(\rho_{\mathrm{piv}})} \implies N_L M_P = \frac{H_s(\rho_{\mathrm{piv}})}{\sqrt{8\pi^2\,\varepsilon_1(\rho_{\mathrm{piv}})\,A_s}}.
$$

Since $H_s(\rho_{\mathrm{piv}})$, $\varepsilon_1(\rho_{\mathrm{piv}})$, and $A_s$ are strictly positive, this determines a unique positive drift-to-proper clock conversion $N_L$ in units of $M_P^{-1}$, fixing the physical Hubble scale $H(\rho) = H_s(\rho)/N_L$ everywhere along the trajectory.

Q.E.D.

### 19.6.5.2 Commentary: Starobinsky-Class Spectral Tilt {#19.6.5.2}

:::info[**Breaking the Exponential-Decay Spectral Wall via Algebraic Saddle Dynamics**]
:::

Exponential relaxation toward an equilibrium fixed point imposes a severe spectral barrier: linear exponential decay forces the second slow-roll parameter $\varepsilon_2$ too large to reconcile the observed red tilt $n_s \approx 0.965$ with the tensor ceiling $r < 0.036$ across $N = 55\text{--}60$ e-folds. Passing through the quadratic quasi-saddle $\rho' \approx -(A + B\delta^2)$ breaks that barrier completely (**Horizon-Exit Spectral Tilt** <Ref id="19.6.5" label="§19.6.5" />).

On the exit wing of the saddle, e-fold integration converts the algebraic bottleneck into the universal Starobinsky-class scaling $\varepsilon_2(N) \sim 2/N$ alongside strongly suppressed $\varepsilon_1(N) \propto N^{-2}$. Exact nonlinear integration under the triangle-volume law at $\eta_0 = 10^{-7}$ and $N = 55$ e-folds before exit yields $n_s \approx 0.965292$, $r \approx 5.387 \times 10^{-4}$, and running $\alpha_s \approx -6.773 \times 10^{-4}$, placing the prediction squarely inside the Planck 2018 tilt band and nearly two orders of magnitude below the BICEP/Keck tensor ceiling without introducing any window-fitted Hubble slope. Matching the single-clock curvature amplitude $\mathcal{P}_{\mathcal{R}} = H^2/(8\pi^2 M_P^2 \varepsilon_1)$ to $A_s = 2.10 \times 10^{-9}$ then locks the single global drift clock $N_L \approx 6844.86\,M_P^{-1}$, fixing $H_{\mathrm{exit}} \approx 1.765 \times 10^{-6}\,M_P$ at graceful exit.

---

### 19.6.6 Proof: Overdense Bottleneck Inflation {#19.6.6}

:::tip[**Overdense Bottleneck Inflation via Quasi-Saddle Flow**]
:::

**I. Exclusion of the Sub-Attractor Branch**

Any additive-current trajectory below $\rho^*$ satisfies $\rho' > 0$ and is bounded above by $\frac{1}{3}\ln[\rho_b(1-\rho_a)/(\rho_a(1-\rho_b))]$ e-folds under triangle volume ($\le 0.236$ e-folds on $[0.015, 0.030]$) (**Sub-Attractor Expansion Ceiling** <Ref id="19.6.2" label="§19.6.2" />). Sustained accelerated expansion therefore proceeds on the overdense branch $(\rho^*, 1)$.

**II. Bottleneck Flow and Finite-Time Acceleration**

The dimensionless ratio $R_2(\rho)$ possesses a unique, nondegenerate interior minimum $R_{2,\min}$ at $\rho_t \in (\rho^*, 1)$, forcing $\rho' < 0$ everywhere on $(\rho^*, 1)$ for $0 < \eta_0 < 1$, with $H_s(\rho_t) > 0$ and $H_s'(\rho_t) > 0$ (**Parameter-Free Quasi-Saddle Bottleneck** <Ref id="19.6.3" label="§19.6.3" />). Under constant lapse $N_L$, the clock cancels from $\varepsilon_1$, $\varepsilon_2$, and $N_e$, and for sufficiently small $\eta_0 > 0$ intermediate-value bracketing yields an acceleration window $(\rho_{\mathrm{exit}}, \rho_{\mathrm{up}}) \ni \rho_t$ with $0 < \varepsilon_1 < 1$, $\ddot a/a = H^2(1 - \varepsilon_1) > 0$, $\dot H = -\varepsilon_1 H^2 < 0$, and a unique graceful exit $\rho_{\mathrm{exit}} \in (\rho_0^-, \rho_t)$ satisfying $\varepsilon_1(\rho_{\mathrm{exit}}) = 1$ and $H(\rho_{\mathrm{exit}}) > 0$ (**Clock-Invariant Slow-Roll Window** <Ref id="19.6.4" label="§19.6.4" />).

**III. Spectral Observables and Clock Lock**

On $(\rho_{\mathrm{exit}}, \rho_{\mathrm{up}})$, horizon-crossing scale $k = aH$ increases strictly, yielding $n_s - 1 = -(2\varepsilon_1 + \varepsilon_2)/(1 - \varepsilon_1) < 0$ whenever $2\varepsilon_1 + \varepsilon_2 > 0$, tensor ratio $r = 16\varepsilon_1$, and the unique clock calibration $N_L M_P = H_s(\rho_{\mathrm{piv}})/\sqrt{8\pi^2 \varepsilon_1(\rho_{\mathrm{piv}}) A_s}$ (**Horizon-Exit Spectral Tilt** <Ref id="19.6.5" label="§19.6.5" />).

Q.E.D.

### 19.6.6.1 Example: Bottleneck Observables and Sensitivity {#19.6.6.1}

:::tip[**Primary Triangle-Volume Benchmark, Node-Volume Sensitivity, and Gap Regimes**]
:::

**I. Primary Triangle-Volume Benchmark ($\eta_0 = 10^{-7}$)**

Evaluating the exact bottleneck constants (**Parameter-Free Quasi-Saddle Bottleneck** <Ref id="19.6.3" label="§19.6.3" />) gives $\rho^* \approx 0.037061286260$, $\rho_t \approx 0.154513573919$, $R_{2,\min} \approx 5.099726475650$, and $R_2''(\rho_t) \approx 588.257334$. Under the primary triangle-volume law at $\eta_0 = 10^{-7}$, the positive-$\varepsilon_1$ plateau runs from the $H_s$-maximum $\rho_{\mathrm{up}} \approx 0.17997833$ to the graceful exit $\rho_{\mathrm{exit}} \approx 0.14071696$, accumulating $N_{\mathrm{tot}} \approx 514.91905$ e-folds. At $N = 55$ e-folds before exit ($\rho_{55} \approx 0.15439576$), exact nonlinear integration yields

$$
n_s \approx 0.96529177, \qquad r \approx 0.000538675, \qquad \alpha_s \approx -0.000677320.
$$

Anchoring $\mathcal{P}_{\mathcal{R}} = 2.10 \times 10^{-9}$ fixes $N_L \approx 6844.859\,M_P^{-1}$ and $H_{\mathrm{exit}} \approx 1.76465 \times 10^{-6}\,M_P$. At $N = 60$ e-folds before exit, $n_s \approx 0.96840838$, $r \approx 0.000456639$, and $\alpha_s \approx -0.000573844$.

**II. Node-Volume Sensitivity Check**

Replacing triangle volume ($a \propto N_3^{1/3}$) by node volume ($a \propto N^{1/3}$) at the same gap $\eta_0 = 10^{-7}$ shifts the acceleration window slightly to $(\rho_{\mathrm{exit}}^{(N)}, \rho_{\mathrm{enter}}^{(N)}) \approx (0.13632706, 0.18122152)$ with $N_{\mathrm{tot}} \approx 515.12098$ e-folds. At $N = 55$, the observables agree to four significant figures: $n_s \approx 0.96529902$, $r \approx 0.000538471$, $\alpha_s \approx -0.000677074$, and $N_L \approx 6846.162\,M_P^{-1}$. The inflationary observables are therefore insensitive to the choice between triangle and node volume across the plateau.

**III. Gap Regimes ($\eta_0 = 0$ versus $\eta_0 \in \{10^{-6}, 10^{-8}\}$)**

At $\eta_0 = 0$, $D(\rho_t) = D'(\rho_t) = 0$ creates a double root that traps trajectories arriving from above in eternal de Sitter expansion without exit. Raising the gap to $\eta_0 = 10^{-6}$ shortens the plateau to $N_{\mathrm{tot}} \approx 162.27355$ e-folds and shifts $N = 55$ to $n_s \approx 0.978813$, $r \approx 0.000772$. Lowering the gap to $\eta_0 = 10^{-8}$ lengthens the plateau to $N_{\mathrm{tot}} \approx 1630.0817$ e-folds and drives $N = 55$ toward the asymptotic saddle limit $n_s \approx 0.964045$, $r \approx 0.000520$.

### 19.6.6.2 Calculation: Overdense Bottleneck Nonlinear Integration {#19.6.6.2}

:::note[**Bottleneck Verification via Tangent Quadrature**]
:::

Verification of the overdense bottleneck trajectory and horizon-exit observables (**Overdense Bottleneck Inflation** <Ref id="19.6.6" label="§19.6.6" />) on the clock-invariant plateau (**Clock-Invariant Slow-Roll Window** <Ref id="19.6.4.1" label="§19.6.4.1" />) is based on the following protocols:

1.  **Initialization:** The script evaluates the canonical flux $F(\rho)$, locates $\rho^*$ and the unique bottleneck minimum $\rho_t$ of $R_2(\rho)$, and asserts $D(\rho_t) = D'(\rho_t) = 0$ at $\eta_0 = 0$ in arbitrary-precision arithmetic.
2.  **Execution:** Using the tangent substitution $\rho = \rho_t + u\tan\theta$ centered on $\rho_t$ to resolve the narrow bottleneck without uniform-mesh stiffness, the script integrates total e-folds, exit densities, spectral tilt $n_s$, tensor ratio $r$, running $\alpha_s$, clock scale $N_L$, and curvature suppression across $\eta_0 \in \{10^{-6}, 10^{-7}, 10^{-8}\}$ and $N \in \{50, 55, 60\}$ for triangle volume, alongside the node-volume sensitivity check at $\eta_0 = 10^{-7}$.
3.  **Metric:** Independent runs at **35** and **45** decimal digits must agree to better than $10^{-12}$ on $N_{\mathrm{tot}}$ and $n_s$, while confirming $\varepsilon_1^{(N)}(0.85) > 1$ and $\varepsilon_1^{(N)}(1) < 0$.

```python
# §19.6.6.2  -  Overdense Bottleneck Nonlinear Integration
import mpmath as mp

def run_bottleneck(dps):
    mp.mp.dps = dps
    c = 6 / mp.sqrt(2 * mp.pi)
    b_cat = 3 * (mp.e - 1)

    def F(r):
        return (mp.mpf(1) / 64 + 9 * r * r) * mp.exp(-c * r) - r / 2 - b_cat * r * r

    star = mp.findroot(F, "0.037")

    def R2(r):
        return -F(r) * mp.exp(c * r) / ((1 - r) * (r - star) ** 2)

    rt = mp.findroot(lambda r: mp.diff(R2, r), ("0.15", "0.16"))
    r2_min = R2(rt)
    r2_sec = mp.diff(R2, rt, 2)

    # Verify eta_0 = 0 eternal de Sitter fixed point (D(rt) = D'(rt) = 0)
    def D_zero(r):
        return F(r) + (1 - r) * r2_min * (r - star) ** 2 * mp.exp(-c * r)

    assert abs(D_zero(rt)) < mp.mpf("1e-25")
    assert abs(mp.diff(D_zero, rt)) < mp.mpf("1e-20")

    def eval_branch(eta_str, volume_law):
        eta = mp.mpf(eta_str)

        def G(r):
            return r2_min * (1 - eta) * (r - star) ** 2 * mp.exp(-c * r)

        def D(r):
            return F(r) + (1 - r) * G(r)

        def H_node(r):
            return G(r) / 3

        def H_tri(r):
            return (F(r) + G(r)) / (3 * r)

        h = H_tri if volume_law == "triangle" else H_node

        def eps1(r):
            return -mp.diff(h, r) * D(r) / h(r) ** 2

        end = mp.findroot(lambda r: eps1(r) - 1, ("0.134", "0.143"))
        if volume_law == "triangle":
            start = mp.findroot(lambda r: mp.diff(h, r), "0.18")
        else:
            start = mp.findroot(lambda r: eps1(r) - 1, ("0.17", "0.19"))

        u = mp.sqrt(2 * r2_min * eta / r2_sec)
        th_lo = mp.atan((end - rt) / u)
        th_hi = mp.atan((start - rt) / u)

        def efolds_th(th):
            def integrand(v):
                x = rt + u * mp.tan(v)
                return -h(x) / D(x) * u / mp.cos(v) ** 2

            return mp.quad(integrand, [th_lo, th])

        n_tot = efolds_th(th_hi)
        log10_curv_tot = 2 * (mp.log(h(start) / h(end)) - n_tot) / mp.log(10)

        def tilt(r):
            e1 = eps1(r)
            e2 = mp.diff(eps1, r) * D(r) / (e1 * h(r))
            return 1 - (2 * e1 + e2) / (1 - e1)

        pivots = {}
        for n_rem in (50, 55, 60):
            th_p = mp.findroot(lambda th: efolds_th(th) - n_rem, (th_lo, th_hi),
                               solver="anderson", tol=mp.mpf("1e-21"))
            r_p = rt + u * mp.tan(th_p)
            e1 = eps1(r_p)
            ns = tilt(r_p)
            r_t = 16 * e1
            alpha_s = mp.diff(tilt, r_p) * D(r_p) / (h(r_p) * (1 - e1))
            n_l = h(r_p) / mp.sqrt(8 * mp.pi ** 2 * e1 * mp.mpf("2.1e-9"))
            log10_c = 2 * (mp.log(h(r_p) / h(end)) - n_rem) / mp.log(10)
            pivots[n_rem] = (r_p, ns, r_t, alpha_s, n_l, h(end) / n_l, log10_c)

        inst_exit = -D(end) / ((end - star) * h(end))
        late_plat = -mp.diff(F, star) / h(rt)
        return {
            "start": start,
            "end": end,
            "n_tot": n_tot,
            "log10_curv_tot": log10_curv_tot,
            "pivots": pivots,
            "inst_exit": inst_exit,
            "late_plat": late_plat,
            "eps1_node_1": eps1(mp.mpf(1)) if volume_law == "node" else None,
            "eps1_node_085": eps1(mp.mpf("0.85")) if volume_law == "node" else None,
        }

    tri_7 = eval_branch("1e-7", "triangle")
    node_7 = eval_branch("1e-7", "node")
    tri_6 = eval_branch("1e-6", "triangle")
    tri_8 = eval_branch("1e-8", "triangle")
    sub_tri = mp.log(mp.mpf(197) / 97) / 3
    sub_node = mp.log(mp.mpf(197) / 194) / 3
    asymp_c = mp.pi * mp.sqrt(2 * r2_min / r2_sec) / (3 * (1 - rt))
    return {
        "star": star,
        "rt": rt,
        "r2_min": r2_min,
        "r2_sec": r2_sec,
        "sub_tri": sub_tri,
        "sub_node": sub_node,
        "asymp_c": asymp_c,
        "tri_7": tri_7,
        "node_7": node_7,
        "tri_6": tri_6,
        "tri_8": tri_8,
    }

res35 = run_bottleneck(35)
res45 = run_bottleneck(45)

# Cross-precision agreement check (< 1e-12)
assert abs(res35["tri_7"]["n_tot"] - res45["tri_7"]["n_tot"]) < mp.mpf("1e-12")
assert abs(res35["tri_7"]["pivots"][55][1] - res45["tri_7"]["pivots"][55][1]) < mp.mpf("1e-12")
assert abs(res35["node_7"]["n_tot"] - res45["node_7"]["n_tot"]) < mp.mpf("1e-12")

print(f"rho*   = {mp.nstr(res35['star'], 12)}   rho_t  = {mp.nstr(res35['rt'], 12)}")
print(f"R2_min = {mp.nstr(res35['r2_min'], 12)}   R2''   = {mp.nstr(res35['r2_sec'], 12)}")
print(f"sub-attractor [0.015,0.030] caps: triangle={mp.nstr(res35['sub_tri'], 8)}  node={mp.nstr(res35['sub_node'], 8)}")
print(f"asymptotic sqrt(eta0)*N_tot coeff: {mp.nstr(res35['asymp_c'], 10)}")
print(f"node eps1(0.85)={mp.nstr(res35['node_7']['eps1_node_085'], 8)}  eps1(1)={mp.nstr(res35['node_7']['eps1_node_1'], 8)}")
print("\nPrimary Triangle Volume (a^3 ~ N_3) sweep:")
print("eta0   N_tot      rho_exit   N   n_s        r           alpha_s     N_L        log10_curv")
for eta_s, data in [("1e-6", res35["tri_6"]), ("1e-7", res35["tri_7"]), ("1e-8", res35["tri_8"])]:
    for n_rem in (50, 55, 60):
        r_p, ns, r_t, al, nl, hexit, lc = data["pivots"][n_rem]
        print(
            f"{eta_s:4s} {mp.nstr(data['n_tot'], 8):>9s}  {mp.nstr(data['end'], 8):>8s}  "
            f"{n_rem:2d}  {mp.nstr(ns, 8):>9s}  {mp.nstr(r_t, 6):>10s}  "
            f"{mp.nstr(al, 6):>10s}  {mp.nstr(nl, 7):>9s}  {mp.nstr(lc, 7):>9s}"
        )

print("\nVolume-Law Sensitivity at eta0 = 1e-7, N = 55:")
for label, d in [("triangle", res35["tri_7"]), ("node    ", res35["node_7"])]:
    r_p, ns, r_t, al, nl, hexit, lc = d["pivots"][55]
    print(
        f"{label}: N_tot={mp.nstr(d['n_tot'], 8)}  rho_up={mp.nstr(d['start'], 8)}  "
        f"rho_exit={mp.nstr(d['end'], 8)}  n_s={mp.nstr(ns, 8)}  r={mp.nstr(r_t, 7)}  "
        f"curv_tot={mp.nstr(d['log10_curv_tot'], 7)}  exit_decay={mp.nstr(d['inst_exit'], 6)}"
    )
```

**Simulation Results:**

```text
rho*   = 0.0370612862597   rho_t  = 0.154513573919
R2_min = 5.09972647565   R2''   = 588.257334132
sub-attractor [0.015,0.030] caps: triangle=0.23616425  node=0.0051151899
asymptotic sqrt(eta0)*N_tot coeff: 0.1630897784
node eps1(0.85)=1.4642819  eps1(1)=-10.63289

Primary Triangle Volume (a^3 ~ N_3) sweep:
eta0   N_tot      rho_exit   N   n_s        r           alpha_s     N_L        log10_curv
1e-6 162.27355  0.14071735  50  0.97368445  0.000868341  -0.00109022    5393.44  -43.17559
1e-6 162.27355  0.14071735  55  0.97881269  0.000771702  -0.000967992   5722.649  -47.51831
1e-6 162.27355  0.14071735  60  0.9834217  0.000702629  -0.000880618   5998.718  -51.86106
1e-7 514.91905  0.14071696  50  0.9615817  0.000646305  -0.000813201   6247.831  -43.17611
1e-7 514.91905  0.14071696  55  0.96529177  0.000538675  -0.00067732   6844.859   -47.5189
1e-7 514.91905  0.14071696  60  0.96840838  0.000456639  -0.000573844   7435.476  -51.86171
1e-8 1630.0817  0.14071692  50  0.96044871  0.000628091  -0.000790444   6337.413  -43.17616
1e-8 1630.0817  0.14071692  55  0.96404477  0.000520383  -0.000654466   6963.686  -47.51895
1e-8 1630.0817  0.14071692  60  0.96704685  0.000438261  -0.000550882    7589.26  -51.86176

Volume-Law Sensitivity at eta0 = 1e-7, N = 55:
triangle: N_tot=514.91905  rho_up=0.17997833  rho_exit=0.14071696  n_s=0.96529177  r=0.000538675  curv_tot=-446.8489  exit_decay=0.324613
node    : N_tot=515.12098  rho_up=0.18122152  rho_exit=0.13632706  n_s=0.96529902  r=0.0005384705  curv_tot=-446.8736  exit_decay=0.567411
```

**Conclusion:**
The 35-digit and 45-digit computations agree to better than $10^{-12}$ on every benchmark observable, confirming $\rho_t \approx 0.154514$, $R_{2,\min} \approx 5.099726$, the exact double root at $\eta_0 = 0$, and the asymptotic $\eta_0^{-1/2}$ duration scaling ($N_{\mathrm{tot}} = 162.27, 514.92, 1630.08$ for $\eta_0 = 10^{-6}, 10^{-7}, 10^{-8}$). At $\eta_0 = 10^{-7}$ and $N = 55$, the primary triangle-volume trajectory produces $n_s = 0.965292$, $r = 0.0005387$, $\alpha_s = -0.0006773$, and $N_L = 6844.86\,M_P^{-1}$, matching the node-volume comparison ($n_s = 0.965299$, $r = 0.0005385$) to four significant figures while verifying $\varepsilon_1^{(N)}(0.85) = 1.464 > 1$ and $\varepsilon_1^{(N)}(1) = -10.633 < 0$. These high-precision evaluations validate the bottleneck structure, exit bracket, and spectral derivation.

### 19.6.6.3 Diagram: Overdense Bottleneck Horizon Exit {#19.6.6.3}

:::note[**Overdense Density Flow Through the Parameter-Free Quasi-Saddle Bottleneck**]
:::

```text
Increasing drift time s  (rho' < 0 on (rho*, 1))  ----------------->

rho          0.1800        0.1545        0.1544        0.1407        0.0371
             rho_up        rho_t         rho_55        rho_exit      rho*
               |             |             |             |             |
regime      H_s max      bottleneck     N = 55       graceful     attractor
            (eps1=0)     (R2 = R2min)    pivot       exit(eps1=1)  (F = 0)
               |             |             |             |             |
N_rem       514.92        ~257.5         55.00          0.00      post-exit
observables              eps1 << 1    n_s = 0.9653   H_exit > 0   (see 19.7)
                                      r   = 0.00054
```

---

### 19.6.Z Implications and Synthesis {#19.6.Z}

:::note[**Overdense Bottleneck Inflation and Spectral Red Tilt**]
:::

Coupling fixed-$N$ Master Equation rewrites to fresh-vertex nucleation on the overdense branch $\rho \in (\rho^*, 1)$ under the triangle-volume law unifies inflationary expansion, graceful exit, and primordial perturbation tilt inside a single dynamical system (**Overdense Bottleneck Inflation** <Ref id="19.6.1" label="§19.6.1" />). The sub-attractor ceiling rules out sustained inflation below $\rho^*$ ($\le 0.236$ e-folds on $[0.015, 0.030]$), confirming that accelerated expansion proceeds from the overdense post-ignition state (**Sub-Attractor Expansion Ceiling** <Ref id="19.6.2" label="§19.6.2" />). Along that branch, catalytic deletion and steric-damped vertex nucleation balance at a unique, nondegenerate quasi-saddle density $\rho_t \approx 0.154514$ fixed solely by vacuum constants $(\Lambda, \mu, \lambda)$ (**Parameter-Free Quasi-Saddle Bottleneck** <Ref id="19.6.3" label="§19.6.3" />).

Across this bottleneck, the constant clock conversion $N_L$ cancels out of every dimensionless slow-roll observable, isolating the small positive bottleneck gap $\eta_0$ as the sole parameter governing total duration (**Clock-Invariant Slow-Roll Window** <Ref id="19.6.4" label="§19.6.4" />). Nonlinear integration confirms a finite acceleration window ending cleanly at $\varepsilon_1(\rho_{\mathrm{exit}}) = 1$ ($\rho_{\mathrm{exit}} \approx 0.140717 > \rho^*$, $H_{\mathrm{exit}} > 0$), delivering Starobinsky-class observables ($n_s \approx 0.965292$, $r \approx 5.387 \times 10^{-4}$ at $N = 55$, $\eta_0 = 10^{-7}$) while anchoring the drift clock $N_L \approx 6844.86\,M_P^{-1}$ directly to the observed scalar amplitude $A_s = 2.10 \times 10^{-9}$ (**Horizon-Exit Spectral Tilt** <Ref id="19.6.5" label="§19.6.5" />). Node-volume sensitivity reproduces the same observables to four significant figures, confirming robustness across the plateau.

Securing accelerated expansion and a finite-time exit at $\rho_{\mathrm{exit}} \approx 0.140717$ directly poses the two closing questions of cosmic inflation: how strongly macroscopic spatial curvature is diluted over the bottleneck, and how the decelerating post-exit graph joins smoothly onto radiation-dominated expansion and hands its excess cycle density off to Chapter 20 without ever crossing $\rho^*$. Both mechanisms are established next.

---

## 19.7 Flatness, Post-Exit Relaxation, and Radiation-Era Handoff {#19.7}

The cosmological flatness problem and the graceful-exit problem test opposite ends of an inflationary epoch. During decelerating radiation or matter expansion, the comoving Hubble radius $(aH)^{-1}$ grows faster than the scale factor, amplifying any initial departure from spatial flatness $\Omega_k = -K/(aH)^2$ across cosmic history. Conversely, an accelerating mechanism that flattens space must still turn off cleanly in finite time, shift into decelerated expansion ($\ddot{a} < 0$), and join smoothly onto a radiation-dominated plasma rather than stalling in eternal de Sitter space.

Treating inflation on a sub-attractor window fit broke both ends of this handoff. Extrapolating a local exponential Hubble curve toward $\rho^*$ kept $\varepsilon_1$ permanently below unity, blocking graceful exit, while the uniqueness barrier at $\rho^*$ prevented any sub-attractor trajectory from reaching Chapter 20's overdense reheating regime. Equally, conflating global FLRW curvature dilution during inflation with linearized Master Equation relaxation near $\rho^*$ mixed two distinct scales that operate in complementary physical regimes.

We close Chapter 19 by evaluating macroscopic curvature dilution, local attractor stability, post-exit deceleration, and the smooth radiation-era continuation directly on the overdense bottleneck solution. Across the finite acceleration window ending at $\rho_{\mathrm{exit}} \approx 0.140717$, growing $aH$ suppresses $|\Omega_k|$ by **47.52 decades** over the final **55** e-folds, **51.86 decades** over the final **60** e-folds, and **446.85 decades** across the full **514.92**-efold plateau. Immediately below $\rho_{\mathrm{exit}}$, $\varepsilon_1$ rises past unity to reach the exact radiation join $\varepsilon_1 = 2$ at $\rho_m \approx 0.137404$ ($T_{\mathrm{RH}} \approx 1.657 \times 10^{15}\,\mathrm{GeV}$ under full thermalization), identifying the exact radiation-era insertion rate $\Gamma_{\mathrm{req}}(s) = 3\rho h(s) - F(\rho)$ that carries the overdense substrate smoothly toward $\rho^*$ without ever crossing equilibrium.

---

### 19.7.1 Theorem: Flatness and Radiation-Era Handoff {#19.7.1}

:::info[**Curvature Dilution and Continuation by Exact Join**]
:::

Let $a(t) > 0$ be the FLRW scale factor along the overdense bottleneck trajectory (**Overdense Bottleneck Inflation** <Ref id="19.6.1" label="§19.6.1" />) with constant spatial curvature parameter $K$, relative curvature $\Omega_k(t) = -K/(aH)^2$, and flat vacuum-radiation decomposition $E = 3M_P^2 H^2 = E_v + E_r$. Then for $K \neq 0$ and $t_1 > t_0$ in $(\rho_{\mathrm{exit}}, \rho_{\mathrm{up}})$, $|\Omega_k(t_1)|/|\Omega_k(t_0)| = [a(t_0)H(t_0)/(a(t_1)H(t_1))]^2 < 1$ (suppressing $|\Omega_k|$ by **47.52**, **51.86**, and **446.85** decades across the final **55**, **60**, and full **514.92** e-folds at $\eta_0 = 10^{-7}$), the equilibrium Jacobian $J = F'(\rho^*) \approx -0.33292210 < 0$ preserves $\rho > \rho^*$ at all finite times, and after crossing $\varepsilon_1 = 2$ at $\rho_m \approx 0.137404$ ($0.07662$ e-folds past exit), sustaining radiation expansion $h(s) = h_m/(1 + 2h_m s)$ under triangle volume uniquely fixes the continuous positive insertion rate

$$
\Gamma_{\mathrm{req}}(s) = 3\rho h(s) - F(\rho), \qquad \rho(s) \to (\rho^*)^+, \qquad \frac{N_3(s)}{N_3(0)} = (1 + 2h_m s)^{3/2}.
$$

### 19.7.1.1 Commentary: Argument Outline {#19.7.1.1}

:::tip[**Structure of the Flatness and Radiation-Era Handoff Argument via Exact Join**]
:::

The proof proceeds by construction: deriving FLRW curvature suppression across the nonlinear bottleneck, verifying the equilibrium Jacobian independently, constructing the exact radiation join and required post-exit insertion rate, and proving finite-time noncrossing of the driven equilibrium.

```text
• 19.7.1 Theorem Flatness and Radiation-Era Handoff  [by construction]
│
├── 19.7.2 Lemma: Curvature Evolution on an Expanding Slice
│   ├── 19.7.2.1 Proof: Curvature Evolution on an Expanding Slice
│   └── 19.7.2.2 Commentary: Macroscopic Curvature Dilution
│
├── 19.7.3 Lemma: Net Flux Jacobian and Local Relaxation
│   ├── 19.7.3.1 Proof: Net Flux Jacobian and Local Relaxation
│   ├── 19.7.3.2 Calculation: Jacobian Eigenvalue Verification
│   └── 19.7.3.3 Commentary: Local Attractor Stability
│
├── 19.7.4 Lemma: Radiation Join and Required Insertion
│   ├── 19.7.4.1 Proof: Radiation Join and Required Insertion
│   ├── 19.7.4.2 Calculation: Radiation-Era Continuation Verification
│   └── 19.7.4.3 Commentary: Radiation-Era Continuation
│
├── 19.7.5 Lemma: Noncrossing of the Driven Equilibrium
│   ├── 19.7.5.1 Proof: Noncrossing of the Driven Equilibrium
│   └── 19.7.5.2 Commentary: Post-Exit Deceleration
│
└── 19.7.6 Proof: Flatness and Radiation-Era Handoff
    ├── 19.7.6.1 Example: Curvature Dilution and Radiation Join
    └── 19.7.6.2 Diagram: Flatness and Radiation Continuation
```

---

### 19.7.2 Lemma: Curvature Evolution on an Expanding Slice {#19.7.2}

:::info[**Relative Curvature Evolution by Proper-Time Differentiation**]
:::

Let $a > 0$ be twice continuously differentiable, $H = \dot a/a > 0$, $\varepsilon_1 = -\dot H/H^2$, and $\Omega_k = -K/(aH)^2$ with $K$ constant. Then $\dot\Omega_k = -2H(1 - \varepsilon_1)\Omega_k$ and, for $K \neq 0$,

$$
\frac{\mathrm{d}\ln|\Omega_k|}{\mathrm{d}\ln a} = -2(1 - \varepsilon_1) = -\frac{2\ddot a}{aH^2}.
$$

### 19.7.2.1 Proof: Curvature Evolution on an Expanding Slice {#19.7.2.1}

:::tip[**Relative Curvature Evolution via Hubble Radius**]
:::

**I. The Two Lengths**

On a comoving slice with metric $a^2\bar g$, lengths scale by $a$ (**Geodesic Scaling on a Comoving Slice** <Ref id="19.2.7" label="§19.2.7" />). For nonzero reference sectional curvature $K$, the physical curvature radius $L_K = a/\sqrt{|K|}$ and Hubble radius $L_H = 1/H$ satisfy

$$
\left(\frac{L_H}{L_K}\right)^2 = \left(\frac{\sqrt{|K|}}{aH}\right)^2 = \frac{|K|}{a^2H^2} = |\Omega_k|.
$$

For $K = 0$ the defining expression directly gives $\Omega_k \equiv 0$ at every reading.

**II. Change in Proper Time**

Write $v = aH = \dot a > 0$. The product rule and $\dot H = -\varepsilon_1 H^2$ give

$$
\dot v = \dot a H + a\dot H = aH^2(1 - \varepsilon_1) = \ddot a,
$$

matching the continuous form of the acceleration test (**Proper-Time Test for Accelerated Expansion** <Ref id="19.2.8" label="§19.2.8" />). Differentiating $\Omega_k = -Kv^{-2}$ yields

$$
\dot\Omega_k = 2Kv^{-3}\dot v = -2\Omega_k\frac{\dot v}{v} = -2H(1 - \varepsilon_1)\Omega_k.
$$

**III. Change per E-Fold**

For $K \neq 0$ the sign of $\Omega_k$ is constant, so $\mathrm{d}\ln|\Omega_k|/\mathrm{d}t = \dot\Omega_k/\Omega_k$. Dividing by $\mathrm{d}\ln a/\mathrm{d}t = H > 0$ gives

$$
\frac{\mathrm{d}\ln|\Omega_k|}{\mathrm{d}\ln a} = -2(1 - \varepsilon_1) = -\frac{2\ddot a}{aH^2}.
$$

Q.E.D.

### 19.7.2.2 Commentary: Macroscopic Curvature Dilution {#19.7.2.2}

:::info[**Geometric Suppression of Spatial Curvature by Growing Comoving Expansion Speed**]
:::

In any FLRW geometry with constant curvature parameter $K \neq 0$, the fractional curvature contribution obeys $|\Omega_k(t)| = |K|/(aH)^2$, measuring the squared ratio of the Hubble radius to the physical curvature radius (**Curvature Evolution on an Expanding Slice** <Ref id="19.7.2" label="§19.7.2" />). Whenever acceleration holds ($\varepsilon_1 < 1$), the comoving expansion speed $aH$ grows strictly and $|\Omega_k|$ contracts exponentially in e-folds while preserving the sign of spatial curvature.

Integrating this exact identity along the nonlinear overdense bottleneck trajectory (**Overdense Bottleneck Inflation** <Ref id="19.6.1" label="§19.6.1" />) eliminates any reliance on a hand-picked density cutoff or constant-$H$ approximation. Across the final **55** e-folds preceding the graceful exit at $\rho_{\mathrm{exit}} \approx 0.140717$, $|\Omega_k|$ falls by **47.52 decades** ($\log_{10}(|\Omega_k|_{\mathrm{exit}}/|\Omega_k|_{55}) \approx -47.52$). Across the final **60** e-folds it falls by **51.86 decades**, and across the full **514.92**-efold bottleneck at $\eta_0 = 10^{-7}$ it falls by **446.85 decades** (over **440** orders of magnitude), leaving spatial flatness securely established before deceleration begins.

---

### 19.7.3 Lemma: Net Flux Jacobian and Local Relaxation {#19.7.3}

:::info[**Local Density Relaxation by Flux Differentiation**]
:::

Let $s$ be drift time, $\mathrm{d}\rho/\mathrm{d}s = F(\rho) = (1/64 + 9\rho^2)e^{-c\rho} - \rho/2 - 3\lambda\rho^2$, $c = 6/\sqrt{2\pi}$, $\lambda = e - 1$, and $\rho^*$ the unique positive equilibrium. Then $J = F'(\rho^*) \approx -0.33292210 < 0$ and the linearized displacement satisfies $\delta\rho(s) = \delta\rho(s_0)e^{J(s - s_0)}$.

### 19.7.3.1 Proof: Net Flux Jacobian and Local Relaxation {#19.7.3.1}

:::tip[**Local Density Relaxation via Linearized Flux**]
:::

**I. Location of the Equilibrium**

The creation and deletion closures (**Macroscopic Evolution** <Ref id="5.2.2" label="§5.2.2" />) give $F = Bp - D_0$ with $B(r) = 1/64 + 9r^2$, $p(r) = e^{-cr}$, and $D_0(r) = r/2 + 3\lambda r^2$. Using $2.3936 < c < 2.3937$ and $1.71828 < \lambda < 1.71829$ together with the alternating Taylor bounds $S_5(2.3937r) < p(r) < S_6(2.3936r)$ on $(0, 0.04)$ (**Transcendental Balance** <Ref id="5.4.1" label="§5.4.1" />),

$$
\begin{aligned}
F(0.037) &> 0.027946(0.91524) - 0.0185 - 3(1.71829)(0.001369) > 0.000020,\\
F(0.038) &< 0.028621(0.91306) - 0.0190 - 3(1.71828)(0.001444) < -0.000310.
\end{aligned}
$$

Continuity places a root in $(0.037, 0.038)$, and uniqueness follows from **Global Stability** <Ref id="5.4.3" label="§5.4.3" />.

**II. Derivative and Sign**

Differentiating $F = Bp - D_0$ yields

$$
F'(r) = [18r - c(1/64 + 9r^2)]e^{-cr} - 1/2 - 6\lambda r.
$$

On $(0.037, 0.038)$, $cpB > 0$ and $0 < p < 1$, so $J < 18(0.038) - 0.5 - 6(1.71828)(0.037) < -0.197 < 0$. Bisecting $(0.037, 0.038)$ for **36** steps locates $\rho^* \approx 0.037061286260$ within $10^{-3}/2^{37}$, where $B_* \approx 0.027986850453$, $p_* \approx 0.915109192894$, and

$$
J = (18\rho^* - cB_*)p_* - (1/2 + 6\lambda\rho^*) \approx 0.549168305403 - 0.882090408316 = -0.332922102913.
$$

**III. Linear Response**

Expanding $F(\rho^* + x) = Jx + \frac{1}{2}F''(\rho^* + \theta x)x^2$ and retaining the linear part $\mathrm{d}\delta\rho/\mathrm{d}s = J\delta\rho$ gives $\frac{\mathrm{d}}{\mathrm{d}s}(e^{-J(s - s_0)}\delta\rho) = 0$, hence $\delta\rho(s) = \delta\rho(s_0)e^{J(s - s_0)}$ with microscopic relaxation timescale $|J|^{-1} \approx 3.0037$ ticks.

Q.E.D.

### 19.7.3.2 Calculation: Jacobian Eigenvalue Verification {#19.7.3.2}

:::note[**Jacobian Verification via Bisection and Differences**]
:::

Verification of the linear relaxation rate (**Net Flux Jacobian and Local Relaxation** <Ref id="19.7.3.1" label="§19.7.3.1" />) at the unique equilibrium (**Global Stability** <Ref id="5.4.3" label="§5.4.3" />) is based on the following protocols:

1.  **Initialization:** The script verifies opposite signs of $F(r)$ at $0.037$ and $0.038$ and runs **36** bisection steps to bracket the unique equilibrium $\rho^*$.
2.  **Execution:** At the bisected root, the script evaluates the analytic derivative $J = F'(\rho^*)$, its relaxation timescale $|J|^{-1}$, centered finite-difference slopes at steps $h \in \{10^{-4}, 10^{-5}, 10^{-6}\}$, and linear relaxation modes $\pm 10^{-3}e^{Js}$ for $s \in \{0, 3, 6, 9, 12\}$.
3.  **Metric:** The centered-difference slope at $h = 10^{-6}$ must match the analytic Jacobian to better than $10^{-9}$ with $J < 0$.

```python
# §19.7.3.2  -  Jacobian Eigenvalue Verification
from math import e, exp, pi, sqrt

c = 6 / sqrt(2 * pi)
lam = e - 1

def flux(r):
    return (1 / 64 + 9 * r * r) * exp(-c * r) - r / 2 - 3 * lam * r * r

lo, hi = 0.037, 0.038
print(f"initial fluxes: {flux(lo):+.10e} {flux(hi):+.10e}")
assert flux(lo) > 0 > flux(hi)
for _ in range(36):
    mid = (lo + hi) / 2
    if flux(mid) > 0:
        lo = mid
    else:
        hi = mid
assert flux(lo) >= 0 >= flux(hi)
r = (lo + hi) / 2
b = 1 / 64 + 9 * r * r
p = exp(-c * r)
gain = (18 * r - c * b) * p
loss = 0.5 + 6 * lam * r
jac = gain - loss
print(f"root: {r:.12f}   width: {hi - lo:.3e}")
print(f"B: {b:.12f}   p: {p:.12f}")
print(f"gain slope: {gain:.12f}   loss slope: {loss:.12f}")
print(f"J: {jac:.12f}   relaxation timescale |J|^-1: {-1 / jac:.12f}")
for h in (1e-4, 1e-5, 1e-6):
    slope = (flux(r + h) - flux(r - h)) / (2 * h)
    print(f"h={h:.0e}   slope={slope:.12f}   error={abs(slope - jac):.3e}")
assert abs(slope - jac) < 1e-9 and jac < 0
print("drift time    negative mode    positive mode")
for s in (0, 3, 6, 9, 12):
    y = 0.001 * exp(jac * s)
    print(f"{s:10d}    {-y:13.9f}    {y:13.9f}")
```

**Simulation Results:**

```text
initial fluxes: +2.0409914466e-05 -3.1104138160e-04
root: 0.037061286260   width: 1.455e-14
B: 0.027986850453   p: 0.915109192894
gain slope: 0.549168305403   loss slope: 0.882090408316
J: -0.332922102913   relaxation timescale |J|^-1: 3.003705645403
h=1e-04   slope=-0.332922283151   error=1.802e-07
h=1e-05   slope=-0.332922104716   error=1.802e-09
h=1e-06   slope=-0.332922102931   error=1.815e-11
drift time    negative mode    positive mode
         0     -0.001000000      0.001000000
         3     -0.000368334      0.000368334
         6     -0.000135670      0.000135670
         9     -0.000049972      0.000049972
        12     -0.000018406      0.000018406
```

**Conclusion:**
The 36-step bisection brackets $\rho^* = 0.037061286260$ to width $1.455 \times 10^{-14}$, yielding $J = -0.332922102913$ and relaxation timescale $|J|^{-1} = 3.003705645403$ ticks. Centered finite differences converge quadratically with step size $h$, reducing the discrepancy from $1.802 \times 10^{-7}$ at $h = 10^{-4}$ to $1.815 \times 10^{-11}$ at $h = 10^{-6}$, while both signed linear modes decay by a factor of $e^{-1}$ every $3.004$ ticks. These numerical checks validate the equilibrium location and Jacobian derivation.

### 19.7.3.3 Commentary: Local Attractor Stability {#19.7.3.3}

:::info[**Separation Between Global Horizon Dilution and Microscopic Homeostatic Damping**]
:::

Near the equilibrium fixed point $\rho^* \approx 0.037061$, the Master Equation supplies a second, purely local restoring force quantified by the strictly negative Jacobian $J = F'(\rho^*) \approx -0.332922$ (**Net Flux Jacobian and Local Relaxation** <Ref id="19.7.3" label="§19.7.3" />). Any small local intensive density perturbation $\delta\rho = \rho - \rho^*$ decays exponentially in drift time on the microscopic timescale $|J|^{-1} \approx 3.004$ ticks, restoring uniform cycle occupancy across local neighborhoods.

Keeping global FLRW horizon dilution separate from local attractor damping prevents a category error across cosmic epochs. Macroscopic dilution suppresses background spatial curvature $|\Omega_k|$ across cosmological horizons during the accelerated bottleneck far from $\rho^*$, whereas negative-Jacobian damping maintains microscopic vacuum uniformity and protects local equilibrium once the post-exit universe cools toward $\rho^*$. Both mechanisms reinforce cosmic flatness on their respective scales without competing or requiring an artificial identification of their rates.

---

### 19.7.4 Lemma: Radiation Join and Required Insertion {#19.7.4}

:::info[**Radiation Continuation by Exact Insertion Balance**]
:::

Let $E = 3M_P^2 H^2 = E_v + E_r$ be a flat Friedmann vacuum-radiation partition obeying $\dot E = -4HE_r$ and $\dot H = -\varepsilon_1 H^2$ along the triangle-volume bottleneck at $\eta_0 = 10^{-7}$. Then $E_r/E = \varepsilon_1/2$, $E_v/E = 1 - \varepsilon_1/2$, and $Q_r/(HE) = \frac{1}{2}\mathrm{d}\varepsilon_1/\mathrm{d}\ln a + \varepsilon_1(2 - \varepsilon_1)$, reaching $E_v = 0$ ($\varepsilon_1 = 2$) at $\rho_m \approx 0.137404208590$ ($0.07662$ e-folds after exit, $h_m \approx 0.010843427100$, full-thermalization $T_{\mathrm{RH}} \approx 1.657 \times 10^{15}\,\mathrm{GeV}$), and sustaining radiation expansion $h(s) = h_m/(1 + 2h_m s)$ for $s \ge 0$ uniquely determines the continuous positive insertion rate

$$
\Gamma_{\mathrm{req}}(s) = 3\rho h(s) - F(\rho), \qquad \rho' = \rho\big[F(\rho) + 3(1-\rho)h(s)\big],
$$

which keeps $\rho(s) \in (\rho^*, 1)$, drives $\rho(s) \to \rho^*$, and gives $N_3(s)/N_3(0) = (1 + 2h_m s)^{3/2}$.

### 19.7.4.1 Proof: Radiation Join and Required Insertion {#19.7.4.1}

:::tip[**Radiation Continuation via Friedmann Partition**]
:::

**I. Vacuum-Radiation Partition**

Differentiating $E = 3M_P^2 H^2$ gives $\dot E = 6M_P^2 H\dot H = -6M_P^2 \varepsilon_1 H^3 = -2\varepsilon_1 H E$. Equating this with total conservation $\dot E = -4H E_r$ cancels $H$ and gives $E_r/E = \varepsilon_1/2$ and $E_v/E = 1 - \varepsilon_1/2$. Differentiating $E_r = \frac{1}{2}\varepsilon_1 E$ and adding $4H E_r$ yields the transfer source $Q_r = \dot E_r + 4H E_r$:

$$
\frac{Q_r}{HE} = \frac{1}{2H}\dot\varepsilon_1 + \frac{\varepsilon_1}{2}\frac{\dot E}{HE} + 2\varepsilon_1 = \frac{1}{2}\frac{\mathrm{d}\varepsilon_1}{\mathrm{d}\ln a} + \varepsilon_1(2 - \varepsilon_1).
$$

Nonnegative vacuum density ($E_v \ge 0$) requires $\varepsilon_1 \le 2$, isolating the unique crossing $\varepsilon_1(\rho_m) = 2$ on $(\rho_0^-, \rho_{\mathrm{exit}})$ as the smooth join where $E_r = E$ and $E_v = 0$. Setting $Q_r = 0$ for $s > 0$ matches both $H$ and $\dot H = -2H^2$ continuously across the join, while full thermalization $E_r = (\pi^2/30)g_* T_{\mathrm{RH}}^4 = 3M_P^2 H_m^2$ with the $N = 55$ clock calibration (**Horizon-Exit Spectral Tilt** <Ref id="19.6.5" label="§19.6.5" />) gives $T_{\mathrm{RH}} = [90/(\pi^2 g_*)]^{1/4}\sqrt{M_P H_m} \approx 1.65689 \times 10^{15}\,\mathrm{GeV}$.

**II. Unique Radiation-Era Insertion Rate**

In drift time with constant lapse $N_L$, $\dot H = -2H^2$ reads $h' = -2h^2$, whose unique solution with $h(0) = h_m$ is $h(s) = h_m/(1 + 2h_m s) > 0$. Under the triangle-volume law $3\rho h = F(\rho) + \Gamma$, solving algebraically for the insertion rate yields $\Gamma_{\mathrm{req}}(s) = 3\rho h(s) - F(\rho)$. At $s = 0$, $3\rho_m h_m - F(\rho_m) = \Gamma_{\mathrm{quad}}(\rho_m)$ by definition of $h_m$, so $\Gamma_{\mathrm{req}}$ joins continuously to the inflationary rate. Substituting $\Gamma_{\mathrm{req}}$ into $\rho' = F + (1-\rho)\Gamma$ gives

$$
\rho' = F(\rho) + (1-\rho)\big[3\rho h(s) - F(\rho)\big] = \rho\big[F(\rho) + 3(1-\rho)h(s)\big].
$$

**III. Invariance, Positivity, and Convergence**

At $\rho = \rho^*$, $F(\rho^*) = 0$ so $\rho' = 3\rho^*(1-\rho^*)h(s) > 0$; at $\rho = 1$, $\rho' = F(1) < 0$. Hence $(\rho^*, 1)$ is positively invariant for all $s \ge 0$, and on $(\rho^*, 1)$ both $3\rho h > 0$ and $-F(\rho) > 0$, ensuring $\Gamma_{\mathrm{req}}(s) > 0$ everywhere. For any fixed $\delta \in (0, 1 - \rho^*)$, $F$ is strictly negative on $[\rho^* + \delta, 1]$ with maximum $M_\delta = F(\rho^* + \delta) < 0$ (**Global Stability** <Ref id="5.4.3" label="§5.4.3" />). Since $h(s) \to 0$, there exists $s_\delta$ such that $3(1-\rho)h(s) \le |M_\delta|/2$ for all $s \ge s_\delta$, forcing $\rho' \le \rho^* M_\delta/2 < 0$ whenever $\rho \ge \rho^* + \delta$. Thus $\rho(s)$ enters and remains inside $(\rho^*, \rho^* + \delta)$ in finite drift time, proving $\rho(s) \to \rho^*$. Finally, $N_3'/N_3 = 3h(s) = 3h_m/(1 + 2h_m s)$ integrates directly to $N_3(s)/N_3(0) = (1 + 2h_m s)^{3/2}$, reproducing $a(s)/a(0) = (1 + 2h_m s)^{1/2}$.

Q.E.D.

### 19.7.4.2 Calculation: Radiation-Era Continuation Verification {#19.7.4.2}

:::note[**Radiation Continuation via Stiff Integration**]
:::

Verification of the radiation join and required post-exit insertion law (**Radiation Join and Required Insertion** <Ref id="19.7.4.1" label="§19.7.4.1" />) from the overdense bottleneck exit (**Overdense Bottleneck Inflation** <Ref id="19.6.6" label="§19.6.6" />) is based on the following protocols:

1.  **Initialization:** The script sets the $\varepsilon_1 = 2$ join density $\rho_m = 0.137404208590165$ and computes $h_m = [F(\rho_m) + \Gamma_{\mathrm{quad}}(\rho_m)]/(3\rho_m)$ together with the full-thermalization temperature $T_{\mathrm{RH}}$ using $g_* = 106.75$ and the $N = 55$ pivot clock $N_L = 6844.85935168729\,M_P^{-1}$.
2.  **Execution:** The stiff Radau integrator advances $(\rho, \ln(N/N_m))$ from $s = 0$ to $s = 10^6$ at relative tolerances $10^{-9}$ and $10^{-11}$, sampling $\rho$, $\Gamma_{\mathrm{req}}$, and the dying inflationary law $\Gamma_{\mathrm{quad}}$ across six decades of drift time.
3.  **Metric:** Reconstructed e-folds $\frac{1}{3}[\ln(N/N_m) + \ln(\rho/\rho_m)]$ must match exact radiation scaling $\frac{1}{2}\ln(1 + 2h_m s)$ to better than $10^{-7}$, with $\rho(s) > \rho^*$ and $\Gamma_{\mathrm{req}}(s) > 0$ at every grid point.

```python
# §19.7.4.2  -  Radiation-Era Continuation Verification
import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import brentq

c = 6 / np.sqrt(2 * np.pi)
lam = np.e - 1

def F(x):
    return (1 / 64 + 9 * x * x) * np.exp(-c * x) - x / 2 - 3 * lam * x * x

root = brentq(F, 0.01, 0.1, xtol=1e-15)
r2_min = 5.09972647565036
eta0 = 1e-7

def G_quad(x):
    return r2_min * (1 - eta0) * (x - root) ** 2 * np.exp(-c * x)

rho_m = 0.137404208590165
h_m = (F(rho_m) + G_quad(rho_m)) / (3 * rho_m)

# Thermalization scale at pivot N = 55 (N_L = 6844.85935168729 in M_P^-1)
n_l_55 = 6844.85935168729
m_pl_red = 2.435e18
g_star = 106.75
t_rh = (90 / (np.pi ** 2 * g_star)) ** 0.25 * np.sqrt(h_m / n_l_55) * m_pl_red
print(f"join: rho_m={rho_m:.12f}  h_m={h_m:.12f}  T_RH={t_rh:.6e} GeV")

def h_rad(s):
    return h_m / (1 + 2 * h_m * s)

def rhs(s, y):
    r, log_n = y
    hs = h_rad(s)
    return [r * (F(r) + 3 * (1 - r) * hs), 3 * r * hs - F(r)]

t_grid = np.r_[0.0, np.geomspace(1e-3, 1e6, 1201)]
for tol in (1e-9, 1e-11):
    sol = solve_ivp(rhs, (0.0, t_grid[-1]), [rho_m, 0.0], method="Radau",
                    rtol=tol, atol=tol * 1e-3, t_eval=t_grid)
    assert sol.success
    r_arr, l_arr = sol.y
    net_n = (l_arr + np.log(r_arr / rho_m)) / 3
    exact_n = 0.5 * np.log1p(2 * h_m * t_grid)
    max_err = float(np.max(np.abs(net_n - exact_n)))
    assert max_err < 1e-7 and np.all(r_arr > root) and np.all(3 * r_arr * h_rad(t_grid) - F(r_arr) > 0)
    print(f"tol={tol:.0e}  max_efold_err={max_err:.3e}  net_efolds={net_n[-1]:.9f}")
    if tol == 1e-11:
        print("s            rho             Gamma_req       Gamma_quad      ratio")
        for idx in (0, 801, -1):
            sv, rv = t_grid[idx], r_arr[idx]
            g_req = 3 * rv * h_rad(sv) - F(rv)
            g_old = G_quad(rv)
            print(f"{sv:10.1f}   {rv:.12f}  {g_req:.6e}   {g_old:.6e}   {g_req / g_old:.4e}")
```

**Simulation Results:**

```text
join: rho_m=0.137404208590  h_m=0.010843427100  T_RH=1.656890e+15 GeV
tol=1e-09  max_efold_err=8.651e-10  net_efolds=4.992253834
tol=1e-11  max_efold_err=5.485e-11  net_efolds=4.992253834
s            rho             Gamma_req       Gamma_quad      ratio
       0.0   0.137404208590  3.695572e-02   3.695572e-02   1.0000e+00
    1000.0   0.041638495277  1.549802e-03   9.670813e-05   1.6026e+01
 1000000.0   0.037065625064  1.500048e-06   8.785276e-11   1.7075e+04
```

**Conclusion:**
At $\rho_m = 0.137404208590$, the radiation join fixes $h_m = 0.010843427100$ and $T_{\mathrm{RH}} = 1.656890 \times 10^{15}\,\mathrm{GeV}$. Across $4.992253834$ e-folds up to $s = 10^6$, the stiff integration reproduces exact radiation scaling to $8.651 \times 10^{-10}$ at tolerance $10^{-9}$ and $5.485 \times 10^{-11}$ at tolerance $10^{-11}$, while $\rho(s)$ relaxes smoothly to $0.037065625064 > \rho^*$ with strictly positive $\Gamma_{\mathrm{req}}$. At $s = 10^6$, the required insertion rate $\Gamma_{\mathrm{req}} = 1.500048 \times 10^{-6}$ exceeds the dying inflationary quadratic law $\Gamma_{\mathrm{quad}} = 8.785276 \times 10^{-11}$ by a factor of $1.7075 \times 10^4$, validating the continuity, positivity, and rate divergence.

### 19.7.4.3 Commentary: Radiation-Era Continuation {#19.7.4.3}

:::info[**Distinguishing Instantaneous Exit Decay from Asymptotic Relaxation and Specifying the Post-Exit Target**]
:::

Comparing relaxation rates at different densities requires care. Dividing the equilibrium linear slope $|F'(\rho^*)| \approx 0.332922$ by the plateau Hubble rate $H_s(\rho_t) \approx 0.016200$ yields a large dimensionless number ($\approx 20.55$), but that ratio mixes a derivative evaluated at $\rho^*$ with an expansion rate evaluated at $\rho_t$. At the actual graceful exit $\rho_{\mathrm{exit}} \approx 0.140717$, the instantaneous fractional excess decay rate per Hubble time is $-D(\rho_{\mathrm{exit}})/[(\rho_{\mathrm{exit}} - \rho^*)H_s(\rho_{\mathrm{exit}})] \approx \mathbf{0.325}$ under triangle volume (and **0.567** under node volume).

The exact $\varepsilon_1 = 2$ join (**Radiation Join and Required Insertion** <Ref id="19.7.4" label="§19.7.4" />) converts that observation into a sharp dynamical target for Chapter 20. Only $0.07662$ e-folds after exit, the vacuum fraction vanishes at $\rho_m \approx 0.137404$, setting a full-thermalization scale $T_{\mathrm{RH}} \approx 1.657 \times 10^{15}\,\mathrm{GeV}$. Beyond that join, the inflationary quadratic law $\Gamma_{\mathrm{quad}} \propto (\rho - \rho^*)^2$ shuts off far too rapidly to maintain radiation-dominated expansion: by $s = 10^6$, sustaining $a \propto t^{1/2}$ requires $\Gamma_{\mathrm{req}} \approx 1.500 \times 10^{-6}$ whereas $\Gamma_{\mathrm{quad}}$ has collapsed to $8.785 \times 10^{-11}$. Identifying $\Gamma_{\mathrm{req}}(s) = 3\rho h(s) - F(\rho)$ cleanly separates the inflationary bottleneck engine from the radiation-driven post-exit dynamics that feed the thermal Standard Model bath in Chapter 20.

---

### 19.7.5 Lemma: Noncrossing of the Driven Equilibrium {#19.7.5}

:::info[**Branch Preservation by Lipschitz Uniqueness**]
:::

Let $\rho$ solve either the autonomous Master Equation $\dot\rho = \beta F(\rho)$ with constant $\beta > 0$ and $\rho(t_0) \neq \rho^*$, or the coupled post-exit flow on $(\rho_0^-, \rho_{\mathrm{exit}})$ continued by $\Gamma_{\mathrm{req}}(s) = 3\rho h(s) - F(\rho)$ from $\rho_m > \rho^*$. Then $\rho - \rho^*$ never vanishes at any finite time, while $\varepsilon_1 > 1$ enforces decelerated expansion ($\ddot a < 0$) below $\rho_{\mathrm{exit}}$.

### 19.7.5.1 Proof: Noncrossing of the Driven Equilibrium {#19.7.5.1}

:::tip[**Branch Preservation via Uniqueness and Invariance**]
:::

**I. Autonomous Noncrossing**

Because $F(\rho) = (1/64 + 9\rho^2)e^{-c\rho} - \rho/2 - 3\lambda\rho^2$ is smooth on $[0, \infty)$ (**Thermodynamic Fluxes** <Ref id="5.2.1" label="§5.2.1" />), $\beta F(\rho)$ is locally Lipschitz. The constant trajectory $\rho_{\mathrm{eq}}(t) \equiv \rho^*$ solves $\dot\rho = \beta F(\rho)$ with $\rho_{\mathrm{eq}}(t_1) = \rho^*$. If a solution $\rho(t)$ starting at $\rho(t_0) \neq \rho^*$ reached $\rho^*$ at some finite time $t_1$, Picard-Lindelöf uniqueness at $t_1$ would force $\rho(t) \equiv \rho^*$ for all $t$, contradicting $\rho(t_0) \neq \rho^*$. Hence $\rho(t) - \rho^*$ keeps its initial sign for all finite $t$.

**II. Post-Exit Deceleration**

Immediately below the graceful exit on $(\rho_0^-, \rho_{\mathrm{exit}})$, $\varepsilon_1(\rho) > 1$ and $H(\rho) > 0$, so $\ddot a/a = H^2(1 - \varepsilon_1) < 0$ enforces genuine decelerated expansion throughout the transition to the $\varepsilon_1 = 2$ join at $\rho_m \approx 0.137404 > \rho^*$.

**III. Overdense Radiation Invariance**

Beyond the join, the radiation continuation satisfies $\rho' = \rho[F(\rho) + 3(1-\rho)h(s)]$, which is strictly positive at $\rho = \rho^*$ because $F(\rho^*) = 0$ and $h(s) > 0$ (**Radiation Join and Required Insertion** <Ref id="19.7.4" label="§19.7.4" />). Therefore no trajectory starting above $\rho^*$ can reach or cross $\rho^*$ in finite drift time.

Q.E.D.

### 19.7.5.2 Commentary: Post-Exit Deceleration {#19.7.5.2}

:::info[**Decelerated Expansion Without Crossing the Equilibrium Barrier**]
:::

Crossing $\varepsilon_1(\rho_{\mathrm{exit}}) = 1$ at $\rho_{\mathrm{exit}} \approx 0.140717$ terminates accelerated expansion cleanly without introducing any discontinuity or sign reversal in the Hubble rate (**Noncrossing of the Driven Equilibrium** <Ref id="19.7.5" label="§19.7.5" />). Immediately below $\rho_{\mathrm{exit}}$, $\varepsilon_1 > 1$ enforces genuine decelerated expansion ($\ddot a < 0$) while $H(\rho) > 0$, guiding the substrate smoothly across $0.07662$ e-folds into the exact radiation join at $\rho_m \approx 0.137404$.

Because primordial ignition (**Primordial Loop Nucleation and First Rewrite** <Ref id="19.1.2" label="§19.1.2" />), bottleneck inflation, graceful exit, the radiation join, and post-exit cooling all remain strictly inside $(\rho^*, 1)$, the entire primordial history unfolds on one continuous overdense branch without any topological or dynamical discontinuity. The trajectory therefore avoids the finite-time noncrossing barrier at $\rho^*$ that blocked every sub-attractor continuation, preserving strict positivity of $\rho - \rho^*$ at all finite drift times and delivering an unbroken overdense initial state directly into the reheating kinetics of Chapter 20.

---

### 19.7.6 Proof: Flatness and Radiation-Era Handoff {#19.7.6}

:::tip[**Flatness and Continuation via Bottleneck Flow**]
:::

**I. Macroscopic Curvature Suppression**

For $K = 0$, $\Omega_k \equiv 0$. For $K \neq 0$, $\mathrm{d}\ln|\Omega_k|/\mathrm{d}\ln a = -2(1 - \varepsilon_1) < 0$ everywhere on $(\rho_{\mathrm{exit}}, \rho_{\mathrm{up}})$ (**Curvature Evolution on an Expanding Slice** <Ref id="19.7.2" label="§19.7.2" />), so $aH$ increases strictly and $|\Omega_k(t_1)|/|\Omega_k(t_0)| = [a(t_0)H(t_0)/(a(t_1)H(t_1))]^2 < 1$. Integrating along the $\eta_0 = 10^{-7}$ triangle-volume trajectory (**Overdense Bottleneck Nonlinear Integration** <Ref id="19.6.6.2" label="§19.6.6.2" />) yields $\log_{10}(|\Omega_k|_{\mathrm{exit}}/|\Omega_k|_{55}) = -47.51890$, $\log_{10}(|\Omega_k|_{\mathrm{exit}}/|\Omega_k|_{60}) = -51.86171$, and $\log_{10}(|\Omega_k|_{\mathrm{exit}}/|\Omega_k|_{\mathrm{up}}) = -446.84894$.

**II. Local Stability and Noncrossing**

At the equilibrium fixed point, the canonical Master Equation has $J = F'(\rho^*) \approx -0.33292210 < 0$ (**Net Flux Jacobian and Local Relaxation** <Ref id="19.7.3" label="§19.7.3" />). Both autonomous relaxation and the coupled post-exit trajectory preserve $\rho > \rho^*$ for all finite times while decelerating ($\ddot a < 0$) below $\rho_{\mathrm{exit}}$ (**Noncrossing of the Driven Equilibrium** <Ref id="19.7.5" label="§19.7.5" />).

**III. Radiation Join and Post-Exit Population Law**

Under the flat vacuum-radiation decomposition, the trajectory reaches $E_r = E$ ($\varepsilon_1 = 2$) at $\rho_m \approx 0.137404$ ($0.07662$ e-folds after exit, $T_{\mathrm{RH}} \approx 1.657 \times 10^{15}\,\mathrm{GeV}$ under full thermalization), where $\Gamma_{\mathrm{req}}(s) = 3\rho h(s) - F(\rho) > 0$ joins continuously to $\Gamma_{\mathrm{quad}}(\rho_m)$, drives $\rho(s) \to (\rho^*)^+$, and reproduces exact radiation scaling $N_3(s)/N_3(0) = (1 + 2h_m s)^{3/2}$ (**Radiation Join and Required Insertion** <Ref id="19.7.4" label="§19.7.4" />).

Q.E.D.

### 19.7.6.1 Example: Curvature Dilution and Radiation Join {#19.7.6.1}

:::tip[**Quantitative Summary of Flatness Suppression, Exit Decay, and Post-Exit Continuation**]
:::

**I. Curvature Dilution Across the Bottleneck**

On the primary triangle-volume trajectory at $\eta_0 = 10^{-7}$ (**Overdense Bottleneck Nonlinear Integration** <Ref id="19.6.6.2" label="§19.6.6.2" />), the base-10 logarithmic curvature suppression $\log_{10}(|\Omega_k|_{\mathrm{exit}}/|\Omega_k|_i) = 2[\ln(H_i/H_{\mathrm{exit}}) - N_i]/\ln 10$ combines the e-fold count with the modest Hubble drop from the pivot to exit ($\ln(H_{55}/H_{\mathrm{exit}}) \approx 0.2932$, $\ln(H_{60}/H_{\mathrm{exit}}) \approx 0.2939$):

$$
\begin{aligned}
N = 55:\quad &\log_{10}\frac{|\Omega_k|_{\mathrm{exit}}}{|\Omega_k|_{55}} \approx -47.51890 \quad (\text{47.52 decades}),\\
N = 60:\quad &\log_{10}\frac{|\Omega_k|_{\mathrm{exit}}}{|\Omega_k|_{60}} \approx -51.86171 \quad (\text{51.86 decades}),\\
N_{\mathrm{tot}} = 514.92:\quad &\log_{10}\frac{|\Omega_k|_{\mathrm{exit}}}{|\Omega_k|_{\mathrm{up}}} \approx -446.84894 \quad (> 440\text{ decades}).
\end{aligned}
$$

Thus the final **55** e-folds alone compress an $O(1)$ initial curvature to $|\Omega_k|_{\mathrm{exit}} \approx 3.03 \times 10^{-48}$, while **60** e-folds compress it to $1.38 \times 10^{-52}$.

**II. Instantaneous Exit Decay Versus Equilibrium Linear Rate**

At $\rho_{\mathrm{exit}} \approx 0.140717$, the instantaneous fractional excess decay rate per Hubble time is $-D(\rho_{\mathrm{exit}})/[(\rho_{\mathrm{exit}} - \rho^*)H_s(\rho_{\mathrm{exit}})] \approx 0.32461$ under triangle volume (and $0.56741$ under node volume). By contrast, evaluating the equilibrium linear slope at $\rho^*$ against the plateau expansion rate gives $|F'(\rho^*)|/H_s(\rho_t) \approx 20.5503$, confirming that the asymptotic near-equilibrium rate does not represent the instantaneous decay rate at exit.

**III. Smooth $\varepsilon_1 = 2$ Join and Rate Divergence**

Continuing $0.07662$ e-folds past $\rho_{\mathrm{exit}}$ reaches $\varepsilon_1 = 2$ at $\rho_m \approx 0.137404$ with $h_m \approx 0.010843$ ($H_m/H_{\mathrm{exit}} \approx 0.89772$). At $s = 0$, $\Gamma_{\mathrm{req}}(0) = \Gamma_{\mathrm{quad}}(\rho_m) \approx 3.6956 \times 10^{-2}$. By $s = 10^6$ ($4.992$ e-folds of radiation expansion), $\rho$ has relaxed to $0.0370656$, where maintaining $a \propto t^{1/2}$ requires $\Gamma_{\mathrm{req}} \approx 1.5000 \times 10^{-6}$ while $\Gamma_{\mathrm{quad}}$ has fallen to $8.7853 \times 10^{-11}$, a factor of $1.7075 \times 10^4$ smaller.

### 19.7.6.2 Diagram: Flatness and Radiation Continuation {#19.7.6.2}

:::note[**Unbroken Overdense Flow from Bottleneck Flatness to Radiation Domination**]
:::

```text
  Accelerated Bottleneck             Post-Exit Deceleration        Radiation Continuation
  (rho_up -> rho_exit)               (rho_exit -> rho_m)           (s >= 0, rho_m -> rho*)
  ----------------------             ----------------------        ------------------------
  0 < eps1 < 1, a'' > 0              1 < eps1 <= 2, a'' < 0        eps1 = 2, h = hm/(1+2hms)
  |Omega_k| drops:                   exit decay = 0.325/H          Gamma_req = 3*rho*h - F
    47.52 dec (N = 55)               Delta N = 0.0766 e-folds      Gamma_req >> Gamma_quad
    51.86 dec (N = 60)               E_v -> 0 at rho_m = 0.1374    rho -> (rho*)+, J < 0
   446.85 dec (full plateau)         T_RH ~ 1.657e15 GeV           N_3 ~ (1 + 2*hm*s)^(3/2)
```

---

### 19.7.Z Implications and Synthesis {#19.7.Z}

:::note[**Flatness Dilution, Graceful Exit, and Radiation-Era Continuation**]
:::

Evaluating curvature dilution and post-exit continuation directly along the overdense bottleneck closes the dynamical arc of primordial inflation (**Flatness and Radiation-Era Handoff** <Ref id="19.7.1" label="§19.7.1" />). Across the finite acceleration window ending at $\rho_{\mathrm{exit}} \approx 0.140717$, growing comoving expansion speed $(aH)$ suppresses macroscopic FLRW curvature $|\Omega_k|$ by **47.52 decades** over the final **55** e-folds, **51.86 decades** over the final **60** e-folds, and **446.85 decades** across the full **514.92**-efold bottleneck (**Curvature Evolution on an Expanding Slice** <Ref id="19.7.2" label="§19.7.2" />). Meanwhile, the strictly negative Master Equation Jacobian $J = F'(\rho^*) \approx -0.332922$ independently governs exponential local stability around the equilibrium vacuum (**Net Flux Jacobian and Local Relaxation** <Ref id="19.7.3" label="§19.7.3" />).

Below $\rho_{\mathrm{exit}}$, $\varepsilon_1$ rises past unity to trigger genuine decelerated expansion ($\ddot a < 0$, $H > 0$) without ever crossing $\rho^*$ (**Noncrossing of the Driven Equilibrium** <Ref id="19.7.5" label="§19.7.5" />). Separating the instantaneous exit excess decay rate (**0.325** per Hubble time under triangle volume) from the asymptotic equilibrium linear ratio ($|F'(\rho^*)|/H_s(\rho_t) \approx 20.55$) leads directly to the exact $\varepsilon_1 = 2$ radiation join at $\rho_m \approx 0.137404$, setting $T_{\mathrm{RH}} \approx 1.657 \times 10^{15}\,\mathrm{GeV}$ under full thermalization and proving that sustaining radiation expansion requires the post-exit insertion rate $\Gamma_{\mathrm{req}}(s) = 3\rho h(s) - F(\rho)$ rather than the dying inflationary quadratic law (**Radiation Join and Required Insertion** <Ref id="19.7.4" label="§19.7.4" />).

With primordial ignition, triangle-volume metric scaling, discrete uniformity, overdense bottleneck inflation, Starobinsky-class red tilt, macroscopic flatness, and the exact $\varepsilon_1 = 2$ radiation-era handoff established on one unbroken branch above $\rho^*$, the closing synthesis consolidates Chapter 19's formal architecture and symbol ledger before transitioning directly to reheating and nucleosynthesis in Chapter 20.

---

## 19.8 Formal Synthesis {#19.8}

:::note[**End of Chapter 19**]
:::

The pre-geometric ignition of spacetime and the emergence of macroscopic cosmic expansion stand secured on a unified discrete-to-continuum foundation. On a bipartite regular Bethe tree vacuum with zero initial spatial volume, breaking depth parity through a single causally admissible return chord nucleates the first directed **3-cycle** and triggers an extensive first-rewrite cascade proportional to tree size (**Primordial Loop Nucleation and First Rewrite** <Ref id="19.1.2" label="§19.1.2" />). Assigning spatial volume through the triangle-volume law pairs hop-distance compression bounds with depth-mod-**3** cycle capacity, while second-rewrite survival analysis establishes both exact fixed-carrier population bounds and the requirement of active vertex growth for sustained de Sitter scaling. Across the causal tree, shared root ancestry and disjoint local trial neighborhoods concentrate regional cycle observables around sharply defined means (**Regional Count Concentration on a Causal Tree** <Ref id="19.5.1" label="§19.5.1" />), landing the post-ignition universe squarely on the overdense branch $\rho > \rho^*$.

Coupling fixed-$N$ Master Equation rewrites to fresh-vertex nucleation ($\Delta N = +1, \Delta N_3 = +1$) under the triangle-volume law converts this overdense initial state into a complete inflationary engine (**Overdense Bottleneck Inflation** <Ref id="19.6.1" label="§19.6.1" />). Below $\rho^*$, additive currents cap expansion to at most **0.236** e-folds on $[0.015, 0.030]$, whereas above $\rho^*$ catalytic deletion and steric-damped excess-stress nucleation $\Gamma(\rho) = \gamma_0(\rho - \rho^*)_+^2 e^{-c\rho}$ pin a unique, nondegenerate quasi-saddle bottleneck at $\rho_t \approx 0.154514$ exclusively from vacuum constants $(\Lambda, \mu, \lambda)$. With the constant drift clock $N_L$ cancelling out of every dimensionless slow-roll function, a small bottleneck gap $\eta_0 = 10^{-7}$ yields **514.92** e-folds ending cleanly at $\varepsilon_1(\rho_{\mathrm{exit}}) = 1$ ($\rho_{\mathrm{exit}} \approx 0.140717 > \rho^*$), generating Starobinsky-class observables ($n_s \approx 0.965292$, $r \approx 5.387 \times 10^{-4}$ at $N = 55$) with $N_L \approx 6844.86\,M_P^{-1}$ anchored to $A_s = 2.10 \times 10^{-9}$. Along this same trajectory, growing comoving expansion speed dilutes macroscopic spatial curvature $|\Omega_k|$ by **47.52 decades** over the final **55** e-folds, **51.86 decades** over the final **60** e-folds, and **446.85 decades** across the full plateau, while local equilibrium stability ($J \approx -0.332922$) damps microscopic fluctuations (**Flatness and Radiation-Era Handoff** <Ref id="19.7.1" label="§19.7.1" />).

Taken together, these derivations replace ad hoc scalar inflaton potentials and disconnected sub-attractor window fits with one continuous overdense cosmic history governed by the relational substrate's own creation-deletion balance, keeping its four continuum postulates explicitly stated and testable. Exiting accelerated expansion at $\rho_{\mathrm{exit}} \approx 0.140717$ with instantaneous excess decay rate **0.325** per Hubble time, the trajectory reaches the exact $\varepsilon_1 = 2$ radiation join at $\rho_m \approx 0.137404$ ($T_{\mathrm{RH}} \approx 1.657 \times 10^{15}\,\mathrm{GeV}$ under full thermalization) and identifies the required post-exit radiation insertion rate $\Gamma_{\mathrm{req}}(s) = 3\rho h(s) - F(\rho)$ (**Radiation Join and Required Insertion** <Ref id="19.7.4" label="§19.7.4" />), handing a calibrated exit Hubble scale and overdense initial state directly to Chapter 20 for reheating, leptogenesis, and primordial nucleosynthesis.

---

### Table of Symbols

| Symbol | Description | Context / First Used |
| :--- | :--- | :--- |
| $G_{\mathrm{vac}}, G_{\mathrm{nuc}}, G_1$ | Pre-geometric tree vacuum, post-tunneling seeded graph, and first-rewrite output | [§19.1.1](/monograph/output/inflation/19.1/#19.1.1) |
| $k, b$ | Root coordination number ($k=3$) and internal branching factor ($b=2$) | [§19.1.1](/monograph/output/inflation/19.1/#19.1.1) |
| $C(G), \rho_3$ | Active directed 3-cycle count modulo cyclic rotation and intensive density $C(G)/N$ | [§19.1.1](/monograph/output/inflation/19.1/#19.1.1) |
| $\mathcal{P}$ | Depth parity operator with eigenvalues $(-1)^{d(v)} \in \{+1, -1\}$ | [§19.1.3](/monograph/output/inflation/19.1/#19.1.3) |
| $N_{\text{active-precursors}}, M$ | Size of an inclusion-maximal edge-disjoint family of outward 2-path precursors | [§19.1.5](/monograph/output/inflation/19.1/#19.1.5) |
| $P_{\text{alignment}}$ | Alignment probability for six independent fair decisions ($p=1/64$) | [§19.1.6](/monograph/output/inflation/19.1/#19.1.6) |
| $J_{\text{in}}$ | Expected marks per independent round ($Mp$) | [§19.1.6.1](/monograph/output/inflation/19.1/#19.1.6.1) |
| $N_3(t), a(t), V_0$ | Active 3-cycle count $C(t)$, emergent cosmic scale factor ($a \propto C^{1/3}$), and reference volume | [§19.2.1](/monograph/output/inflation/19.2/#19.2.1) |
| $b, \gamma$ | Packing length and dimensionless packing factor in the volume law $b=\gamma^{1/3}\ell_0$ | [§19.2.1](/monograph/output/inflation/19.2/#19.2.1) |
| $H(t)$ | Emergent Hubble expansion parameter ($H(t) \equiv \dot{a}(t)/a(t)$) | [§19.2.2](/monograph/output/inflation/19.2/#19.2.2) |
| $L(u,v), D(u,v)$ | Uniform-ruler physical distance $b(C/N)^{1/3}D(u,v)$ and undirected hop distance | [§19.2.5](/monograph/output/inflation/19.2/#19.2.5) |
| $L(t)$ | Intrinsic geodesic distance between fixed comoving endpoints ($L(t)=a(t)d_{\bar{g}}(u,v)$) | [§19.2.7](/monograph/output/inflation/19.2/#19.2.7) |
| $d_S, d_H$ | Spectral and Hausdorff dimensions under the joint continuum comparison hypotheses | [§19.3.1](/monograph/output/inflation/19.3/#19.3.1) |
| $B_4(v, R)$ | Spacetime ball of radius $R$ in the spatial-shell and time-layer product metric | [§19.3.2](/monograph/output/inflation/19.3/#19.3.2) |
| $\Delta_{G_n}$ | Consistently weighted nonnegative graph Laplacian at comparison mesh $\ell_n$ | [§19.3.3](/monograph/output/inflation/19.3/#19.3.3) |
| $A_j, \rho_2$ | Event that all rewrites through tick $j$ pass AEC and limiting second-rewrite density ($\approx 0.85595$) | [§19.4.1](/monograph/output/inflation/19.4/#19.4.1) |
| $\rho_0$ | Initial intensive density in the frictionless scalar comparison model (threshold $1/18$) | [§19.4.8](/monograph/output/inflation/19.4/#19.4.8) |
| $\rho(t)$ | Intensive 3-cycle density ($C(t)/N(t)$ for the selected region population) | [§19.4.9](/monograph/output/inflation/19.4/#19.4.9) |
| $K_L, K_B$ | Conditional variance coefficients for leaf-group ($\approx 0.27001$) and deep interior (upper bound coefficient $\approx 0.03752$) averages | [§19.5.1](/monograph/output/inflation/19.5/#19.5.1) |
| $G_{vw}$ | Entry of the finite undirected Bethe comparison resolvent $(4I-A)^{-1}$ | [§19.5.5](/monograph/output/inflation/19.5/#19.5.5) |
| $\lambda_1$ | Smallest positive normalized Laplacian eigenvalue on the finite Bethe tree | [§19.5.6](/monograph/output/inflation/19.5/#19.5.6) |
| $\Gamma(\rho), \gamma_0, \eta_0$ | Excess-stress fresh-vertex nucleation rate $\gamma_0(\rho-\rho^*)_+^2 e^{-c\rho}$, prefactor, and bottleneck gap | [§19.6.1](/monograph/output/inflation/19.6/#19.6.1) |
| $R_2(\rho), \rho_t, R_{2,\min}$ | Overdense balance ratio, unique bottleneck density ($\approx 0.154514$), and minimum value ($\approx 5.099726$) | [§19.6.1](/monograph/output/inflation/19.6/#19.6.1) |
| $H_s(\rho), N_L$ | Drift-time Hubble rate $[F(\rho)+\Gamma(\rho)]/(3\rho)$ and constant drift-to-proper lapse $\mathrm{d}t/\mathrm{d}s$ | [§19.6.1](/monograph/output/inflation/19.6/#19.6.1) |
| $\varepsilon_1, \varepsilon_2, n_s, r$ | First and second Hubble-flow parameters, scalar spectral index, and tensor-to-scalar ratio | [§19.6.1](/monograph/output/inflation/19.6/#19.6.1) |
| $\mathcal{P}_{\mathcal{R}}(k), A_s$ | Horizon-exit scalar curvature power spectrum and Planck pivot amplitude ($2.10 \times 10^{-9}$) | [§19.6.1](/monograph/output/inflation/19.6/#19.6.1) |
| $\rho_{\mathrm{up}}, \rho_{\mathrm{exit}}$ | Upper positive-$\varepsilon_1$ plateau boundary ($\approx 0.179978$) and graceful-exit density ($\approx 0.140717$) | [§19.6.4](/monograph/output/inflation/19.6/#19.6.4) |
| $\alpha_s$ | Scalar spectral running $\mathrm{d}n_s/\mathrm{d}\ln k$ at horizon exit | [§19.6.5](/monograph/output/inflation/19.6/#19.6.5) |
| $K, \Omega_k(t)$ | Constant FLRW spatial curvature parameter and relative curvature fraction $-K/(aH)^2$ | [§19.7.1](/monograph/output/inflation/19.7/#19.7.1) |
| $\rho^*, J, \delta\rho$ | Unique positive density attractor ($\approx 0.037061$), net-flux Jacobian $F'(\rho^*) \approx -0.332922$, and linear displacement | [§19.7.3](/monograph/output/inflation/19.7/#19.7.3) |
| $\rho_m, h_m, T_{\mathrm{RH}}$ | Smooth $\varepsilon_1 = 2$ radiation-join density ($\approx 0.137404$), join drift Hubble rate, and full-thermalization temperature | [§19.7.4](/monograph/output/inflation/19.7/#19.7.4) |
| $\Gamma_{\mathrm{req}}(s)$ | Required radiation-era vertex-insertion rate $3\rho h(s) - F(\rho)$ sustaining $a \propto t^{1/2}$ | [§19.7.4](/monograph/output/inflation/19.7/#19.7.4) |