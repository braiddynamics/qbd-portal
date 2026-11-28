---
title: "Appendix C: Nomenclature & Symbol Table"
sidebar_label: "C: Nomenclature & Symbol Table"
---

# Nomenclature & Symbol Table

This table defines the standard notation used throughout the Quantum Braid Dynamics (QBD) monograph.

| Symbol | Description | Context / First Used |
| :--- | :--- | :--- |
| $\mathfrak{S}$ | A finite formal system | [§1.1.1](/monograph/rules/ontology/1.1/#1.1.1) |
| $\mathcal{A}_{\mathrm{ax}}$ | The Axiomatic Basis (set of foundational postulates) | [§1.1.1](/monograph/rules/ontology/1.1/#1.1.1) |
| $\mathfrak{D}$ | A Formal Deductive System tuple $(\mathcal{L}, \mathcal{A}_{\mathrm{ax}}, \mathcal{I})$ | [§1.1.2](/monograph/rules/ontology/1.1/#1.1.2) |
| $\mathcal{L}$ | The Formal Language (alphabet and grammar) | [§1.1.2](/monograph/rules/ontology/1.1/#1.1.2) |
| $\mathcal{I}$ | The set of Rules of Inference | [§1.1.2](/monograph/rules/ontology/1.1/#1.1.2) |
| $\vdash$ | Syntactic derivability (provability) | [§1.1.2](/monograph/rules/ontology/1.1/#1.1.2) |
| $\models$ | Semantic entailment (truth) | [§1.1.2](/monograph/rules/ontology/1.1/#1.1.2) |
| $\Gamma$ | A set of premises | [§1.1.2](/monograph/rules/ontology/1.1/#1.1.2) |
| $\theta$ | A derived theorem | [§1.1.2](/monograph/rules/ontology/1.1/#1.1.2) |
| $\mathfrak{F}$ | A consistent, effectively axiomatized first-order theory extending Robinson arithmetic | [§1.1.3](/monograph/rules/ontology/1.1/#1.1.3) |
| $\mathcal{G}_{\mathrm{G\ddot{o}del}}$ | The Gödel sentence (true in the standard model of arithmetic, yet unprovable in $\mathfrak{F}$) | [§1.1.3](/monograph/rules/ontology/1.1/#1.1.3) |
| $Con(\mathfrak{F})$ | The consistency statement of system $\mathfrak{F}$ | [§1.1.3](/monograph/rules/ontology/1.1/#1.1.3) |
| $\perp$ | Logical contradiction | [§1.1.6](/monograph/rules/ontology/1.1/#1.1.6) |
| $\text{DAG}$ | Directed Acyclic Graph (relational foundation of causal order) | [§1.2.1](/monograph/rules/ontology/1.2/#1.2.1) |
| $V_A, V_B$ | Disjoint vertex partitions (Bipartite definition) | [§1.2.2](/monograph/rules/ontology/1.2/#1.2.2) |
| $(v_0, v_1, \dots, v_n)$ | Directed path vertex sequence in graph $G$ | [§1.2.3](/monograph/rules/ontology/1.2/#1.2.3) |
| $v_i \neq v_j$ | Vertex distinctness condition defining a simple path | [§1.2.4](/monograph/rules/ontology/1.2/#1.2.4) |
| $(v, w, u)$ | 2-Path vertex triple ($v \to w \to u$) | [§1.2.5](/monograph/rules/ontology/1.2/#1.2.5) |
| $v_0 = v_k$ | Cycle boundary closure condition for sequence length $k \ge 1$ | [§1.2.6](/monograph/rules/ontology/1.2/#1.2.6) |
| $(u,v),(v,u)$ | 2-Cycle (minimal unit of reciprocal causality and feedback) | [§1.2.7](/monograph/rules/ontology/1.2/#1.2.7) |
| $(A,B,C)$ | 3-Cycle (minimal closed loop enclosing elementary spatial area) | [§1.2.8](/monograph/rules/ontology/1.2/#1.2.8) |
| $(t_{phys}, t_L)$ | Dual Time Architecture (emergent duration and logical clock) | [§1.3.1](/monograph/rules/ontology/1.3/#1.3.1) |
| $t_{phys}$ | Physical Time (emergent metric time) | [§1.3.2](/monograph/rules/ontology/1.3/#1.3.2) |
| $\pi_{\mathrm{path}}$ | Directed causal path $(v_0, v_1, \dots, v_k)$ | [§1.3.2](/monograph/rules/ontology/1.3/#1.3.2) |
| $\tau(\pi_{\mathrm{path}})$ | Emergent physical proper duration functional along path $\pi_{\mathrm{path}}$ | [§1.3.2](/monograph/rules/ontology/1.3/#1.3.2) |
| $t_L$ | Global Logical Time (discrete iteration counter / coordinate clock) | [§1.3.3](/monograph/rules/ontology/1.3/#1.3.3) |
| $\mathbb{N}_0$ | Set of non-negative integers (Domain of $t_L$ and causal heights) | [§1.3.3](/monograph/rules/ontology/1.3/#1.3.3) |
| $U_0$ | Specified initial state indexed by $t_L = 0$ on a trajectory | [§1.3.3](/monograph/rules/ontology/1.3/#1.3.3) |
| $U_{t_L}$ | Global state of the universe at step $t_L$ | [§1.3.3](/monograph/rules/ontology/1.3/#1.3.3) |
| $\mathcal{U}$ | Universal Evolution Operator | [§1.3.3](/monograph/rules/ontology/1.3/#1.3.3) |
| $M_{\mathrm{st}}$ | Number of available present states in the history encoding | [§1.3.4](/monograph/rules/ontology/1.3/#1.3.4) |
| $A_t$ | Number of binary addition trials at tick $t$ | [§1.3.5](/monograph/rules/ontology/1.3/#1.3.5) |
| $C_t$ | Number of old triangles with deletion trials at tick $t$ | [§1.3.5](/monograph/rules/ontology/1.3/#1.3.5) |
| $T$ | Discrete tick horizon in asymptotic entropy bounds | [§1.3.5](/monograph/rules/ontology/1.3/#1.3.5) |
| $O(\cdot)$ | Big O notation (asymptotic growth) | [§1.3.5](/monograph/rules/ontology/1.3/#1.3.5) |
| $\Xi_t$ | Realized list of local update choices at tick $t$ | [§1.3.5.1](/monograph/rules/ontology/1.3/#1.3.5.1) |
| $H_S$ | Shannon entropy in bits | [§1.3.5.1](/monograph/rules/ontology/1.3/#1.3.5.1) |
| $P_2(G_t)$ | Count of supporting directed 2-paths in snapshot $G_t$ | [§1.3.5.1](/monograph/rules/ontology/1.3/#1.3.5.1) |
| $\Delta$ | Maximum vertex degree bound in snapshot entropy estimates | [§1.3.5.1](/monograph/rules/ontology/1.3/#1.3.5.1) |
| $\mathcal E_t$ | Cumulative set of creation occurrences through tick $t$ | [§1.3.6](/monograph/rules/ontology/1.3/#1.3.6) |
| $B_t$ | Fresh occurrence increment $\mathcal E_{t+1} \setminus \mathcal E_t$ on tick $t$ | [§1.3.6.1](/monograph/rules/ontology/1.3/#1.3.6.1) |
| $A_t^{\mathrm{ret}}, D_t$ | Retained additions and actual deletions on tick $t \to t+1$ | [§1.3.6.1](/monograph/rules/ontology/1.3/#1.3.6.1) |
| $M_{\mathrm{act}}$ | Number of active ticks with at least one update event | [§1.3.6.1](/monograph/rules/ontology/1.3/#1.3.6.1) |
| $N$ | Fixed number of vertices $\|V\|$ in finite recurrence bounds | [§1.3.7](/monograph/rules/ontology/1.3/#1.3.7) |
| $E_t$ | Directed edge set at logical tick $t$ | [§1.3.7](/monograph/rules/ontology/1.3/#1.3.7) |
| $\tau_0$ | Minimum step duration in the conditional sequential bound | [§1.3.8](/monograph/rules/ontology/1.3/#1.3.8) |
| $T_{\mathrm{phys}}$ | Finite physical time interval length | [§1.3.8](/monograph/rules/ontology/1.3/#1.3.8) |
| $\mathcal{H}_{\mathrm{hist}}$ | Family of distinguishable occurrence histories | [§1.3.9](/monograph/rules/ontology/1.3/#1.3.9) |
| $R_n$ | The $n$-th Grim Reaper entity | [§1.3.11.1](/monograph/rules/ontology/1.3/#1.3.11.1) |
| $G_t, G$ | Causal Graph snapshot $(V, E_t, H_t)$ and static form $(V, E, H)$ | [§1.4.1](/monograph/rules/ontology/1.4/#1.4.1) |
| $H_t$ | Snapshot History Function assigning causal height $E_t \to \mathbb{N}_0$ | [§1.4.1](/monograph/rules/ontology/1.4/#1.4.1) |
| $\omega=(u,v,b,h)$ | Historical creation occurrence record (endpoints, birth tick, height) | [§1.4.1](/monograph/rules/ontology/1.4/#1.4.1) |
| $V$ | Set of Vertices (Abstract Events) | [§1.4.2](/monograph/rules/ontology/1.4/#1.4.2) |
| $v, u, w$ | Individual vertices | [§1.4.2](/monograph/rules/ontology/1.4/#1.4.2) |
| $E$ | Set of Directed Edges (Causal Relations) | [§1.4.3](/monograph/rules/ontology/1.4/#1.4.3) |
| $e$ | Individual edge $(u, v)$ | [§1.4.3](/monograph/rules/ontology/1.4/#1.4.3) |
| $H$ | History Function (Causal height mapping $E \to \mathbb{N}_0$) | [§1.4.4](/monograph/rules/ontology/1.4/#1.4.4) |
| $b(e)$ | Scheduler birth tick assigned upon edge creation | [§1.4.4](/monograph/rules/ontology/1.4/#1.4.4) |
| $D, D^+$ | Direct causal dependence relation and transitive closure | [§1.4.5](/monograph/rules/ontology/1.4/#1.4.5) |
| $\text{In}(u)$ | Set of incoming edges to vertex $u$ | [§1.4.6](/monograph/rules/ontology/1.4/#1.4.6) |
| $\mathfrak{T}$ | Elementary Task Space | [§1.5.1](/monograph/rules/ontology/1.5/#1.5.1) |
| $\Delta F$ | Change in Free Energy | [§1.5.1.1](/monograph/rules/ontology/1.5/#1.5.1.1) |
| $\mathfrak{T}_{add}$ | Primitive Task: Edge Addition | [§1.5.2](/monograph/rules/ontology/1.5/#1.5.2) |
| $\mathfrak{T}_{del}$ | Primitive Task: Edge Deletion | [§1.5.3](/monograph/rules/ontology/1.5/#1.5.3) |
| $V_{act}$ | Active vertex set (vertices with non-zero incidence degree) | [§1.5.5](/monograph/rules/ontology/1.5/#1.5.5) |
| $\mathfrak{T}_{vac}$ | Vacuum Repertoire of admissible primitive operations | [§1.5.5](/monograph/rules/ontology/1.5/#1.5.5) |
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
| $r$ | The Root Vertex ($d_{\mathrm{in}}(r)=0$) | [§3.1.2](/monograph/rules/architecture/3.1/#3.1.2) |
| $d(v)$ | Logical Depth of vertex $v$ from root | [§3.1.2](/monograph/rules/architecture/3.1/#3.1.2) |
| $\pi(v)$ | Parity of vertex $v$ ($d(v) \pmod 2$) | [§3.1.2](/monograph/rules/architecture/3.1/#3.1.2) |
| $V_{even}, V_{odd}$ | Vertex partitions based on depth parity | [§3.1.2](/monograph/rules/architecture/3.1/#3.1.2) |
| $G_0$ | The Initial State (Vacuum) at $t_L=0$ | [§3.1.3](/monograph/rules/architecture/3.1/#3.1.3) |
| $V_0, E_0$ | Vertex and Edge sets of the Initial State | [§3.1.3](/monograph/rules/architecture/3.1/#3.1.3) |
| $\operatorname{Aut}(G)$ | Automorphism group of graph $G$ | [§3.1.8.2](/monograph/rules/architecture/3.1/#3.1.8.2) |
| $k_{\mathrm{deg}}$ | Internal coordination number (Regular Bethe Fragment) | [§3.2.1](/monograph/rules/architecture/3.2/#3.2.1) |
| $\mathcal{O}(G; \lambda)$ | Structural Optimality Score | [§3.2.10](/monograph/rules/architecture/3.2/#3.2.10) |
| $\lambda$ | Weighting parameter for optimality score | [§3.2.10](/monograph/rules/architecture/3.2/#3.2.10) |
| $H_S(G)$ | Shannon entropy of the orbit size distribution | [§3.2.10](/monograph/rules/architecture/3.2/#3.2.10) |
| $\mathcal{A}$ | Annotation structure $(a_V, a_E)$ | [§3.3.1](/monograph/rules/architecture/3.3/#3.3.1) |
| $\varphi$ | An automorphism mapping | [§3.3.1](/monograph/rules/architecture/3.3/#3.3.1) |
| $\mathcal{S}(G)$ | Set of eligible candidate rewrite sites | [§3.3.2](/monograph/rules/architecture/3.3/#3.3.2) |
| $\mathcal{S}_{\text{sites}}(G)$ | Equivariant candidate rewrite site set | [§3.3.4](/monograph/rules/architecture/3.3/#3.3.4) |
| $s_{\mathrm{add}}$ | Addition stress score of a candidate 2-path site | [§3.4.7.1](/monograph/rules/architecture/3.4/#3.4.7.1) |
| $\mathcal{H}$ | Configuration Hilbert Space $(\mathbb{C}^2)^{\otimes K}$ | [§3.5.1](/monograph/rules/architecture/3.5/#3.5.1) |
| $F$ | Fixed forbidden-pair locality mask | [§3.5.1](/monograph/rules/architecture/3.5/#3.5.1) |
| $\mathcal{C}_F$ | QECC codespace for forbidden-pair mask $F$ (abbreviated $\mathcal{C}$ when $F$ is fixed) | [§3.5.1](/monograph/rules/architecture/3.5/#3.5.1) |
| $\Pi_{\mathrm{cycle}}(u,v)$ | Hard Constraint Projector excluding reciprocal 2-cycles | [§3.5.1](/monograph/rules/architecture/3.5/#3.5.1) |
| $\Pi_{\mathrm{local}}(u,v)$ | Hard Constraint Projector enforcing locality mask $F$ | [§3.5.1](/monograph/rules/architecture/3.5/#3.5.1) |
| $Z_{uv}$ | Pauli-Z operator on edge qubit (Check) | [§3.5.1](/monograph/rules/architecture/3.5/#3.5.1) |
| $K_{uv}$ | Individual edge occupancy readout | [§3.5.1](/monograph/rules/architecture/3.5/#3.5.1) |
| $S_1, S_2, S_3$ | Triplet pair-product diagnostic checks | [§3.5.1](/monograph/rules/architecture/3.5/#3.5.1) |
| $V = Z_{uv}Z_{vw}Z_{wu}$ | Three-qubit triplet volume readout resolving pair-check degeneracy | [§3.5.1](/monograph/rules/architecture/3.5/#3.5.1) |
| $\Omega_F$ | Set of labeled adjacency configurations satisfying hard projections | [§3.5.2](/monograph/rules/architecture/3.5/#3.5.2) |
| $X_{uv}$ | Pauli-X operator on edge qubit (Action) | [§3.5.3.4](/monograph/rules/architecture/3.5/#3.5.3.4) |
| $\Pi_{\mathrm{order}}$ | Non-linear triad order projector annihilating closed 3-cycles | [§3.5.5.3](/monograph/rules/architecture/3.5/#3.5.5.3) |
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
| $\lambda_0$ | Catalytic Defect Relaxation Generator ($e-1 \approx 1.718282$) | [§4.4.6.1](/monograph/rules/dynamics/4.4/#4.4.6.1) |
| $\mu_0$ | Modular S-Duality Friction Coefficient ($1/\sqrt{2\pi} \approx 0.398942$) | [§4.4.7](/monograph/rules/dynamics/4.4/#4.4.7) |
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
| $\Omega_N$ | Cardinality of configuration space on $N$ vertices | [§5.1.1](/monograph/rules/equilibrium/5.1/#5.1.1) |
| $c$ | Limiting specific entropy per vertex | [§5.1.5](/monograph/rules/equilibrium/5.1/#5.1.5) |
| $\operatorname{TC}(P)$ | Total correlation of the block law | [§5.1.2](/monograph/rules/equilibrium/5.1/#5.1.2) |
| $I(X;Y)$ | Mutual information between disjoint blocks | [§5.1.4.1](/monograph/rules/equilibrium/5.1/#5.1.4.1) |
| $N_3$ | Population of 3-cycles (Geometric Quanta) | [§5.2.1](/monograph/rules/equilibrium/5.2/#5.2.1) |
| $\rho$ | Normalized 3-cycle density ($N_3/N$) | [§5.2.1](/monograph/rules/equilibrium/5.2/#5.2.1) |
| $C(\rho)$ | Mean-field 3-cycle creation rate | [§5.2.1](/monograph/rules/equilibrium/5.2/#5.2.1) |
| $D_0(\rho)$ | Undamped mean-field 3-cycle deletion rate | [§5.2.1](/monograph/rules/equilibrium/5.2/#5.2.1) |
| $\mu$ | Geometric friction coefficient ($1/\sqrt{2\pi}$) | [§5.2.5.1](/monograph/rules/equilibrium/5.2/#5.2.5.1) |
| $D(\rho)$ | Steric-damped mean-field 3-cycle deletion rate | [§5.2.6](/monograph/rules/equilibrium/5.2/#5.2.6) |
| $\lambda_{\text{cat}}$ | Effective catalytic parameter in the viability protocol | [§5.3.1](/monograph/rules/equilibrium/5.3/#5.3.1) |
| $p_{\mathrm{surv}}$ | Ensemble survival probability (to horizon $T$ or stopping rule $\tau_{\mathrm{homeo}}$) | [§5.3.1](/monograph/rules/equilibrium/5.3/#5.3.1) |
| $\tau_K$ | Generalized $K$-tick persistence stopping time ($\tau_1 \equiv \tau_{\mathrm{homeo}}$) | [§5.3.4.3](/monograph/rules/equilibrium/5.3/#5.3.4.3) |
| $F_{\mathrm{QSD}}$ | Normalized quasi-stationary flux imbalance | [§5.3.1](/monograph/rules/equilibrium/5.3/#5.3.1) |
| $\delta_\mu$ | Perturbation half-width in friction sweeps | [§5.3.2](/monograph/rules/equilibrium/5.3/#5.3.2) |
| $\rho_c$ | Critical viability threshold density | [§5.3.4](/monograph/rules/equilibrium/5.3/#5.3.4) |
| $\rho^*$ | Driven steady-state 3-cycle density ($\approx 0.037061$) | [§5.4.1](/monograph/rules/equilibrium/5.4/#5.4.1) |
| $F(\rho)$ | Net 3-cycle flux ($C(\rho) - D_0(\rho)$) | [§5.4.3.1](/monograph/rules/equilibrium/5.4/#5.4.3.1) |
| $J$ | Jacobian eigenvalue ($F'(\rho^*) < 0$) | [§5.4.3.1](/monograph/rules/equilibrium/5.4/#5.4.3.1) |
| $\bar{d}_{G_t}(u,v)$ | Undirected shortest-path metric | [§5.5.2](/monograph/rules/equilibrium/5.5/#5.5.2) |
| $M_v$ | Local vertex degree count | [§5.5.3](/monograph/rules/equilibrium/5.5/#5.5.3) |
| $C_1$ | Uniform Ollivier-Ricci curvature magnitude bound ($\lvert K(u,v)\rvert \le C_1$) | [§5.5.6](/monograph/rules/equilibrium/5.5/#5.5.6) |
| $W_1(\mu_u,\mu_v)$ | Wasserstein-1 distance between local neighborhoods | [§5.5.6.1](/monograph/rules/equilibrium/5.5/#5.5.6.1) |
| $A$ | Exponential covariance decay prefactor | [§5.5.7](/monograph/rules/equilibrium/5.5/#5.5.7) |
| $L$ | Minimum simple cycle length scale | [§5.5.8](/monograph/rules/equilibrium/5.5/#5.5.8) |
| $B_m(x)$ | Volume of geodesic ball of radius $m$ centered at $x$ | [§5.5.9](/monograph/rules/equilibrium/5.5/#5.5.9) |
| $d_c$ | Upper critical dimension ($d_c=4$) | [§5.5.9.3](/monograph/rules/equilibrium/5.5/#5.5.9.3) |
| $\xi$ | Localized excitation (subgraph of $G_t^*$) | [§6.1.1](/monograph/players/fermions/6.1/#6.1.1) |
| $\mathcal{S}_{\mathrm{rew}}$ | Sequence of rewrite operations | [§6.1.1](/monograph/players/fermions/6.1/#6.1.1) |
| $V_\xi(t)$ | Jones Polynomial of subgraph $\xi$ | [§6.1.1](/monograph/players/fermions/6.1/#6.1.1) |
| $G_t^*$ | Geometric vacuum at homeostatic fixed point | [§6.1.2](/monograph/players/fermions/6.1/#6.1.2) |
| $\rho(\xi)$ | Local 3-cycle density of excitation | [§6.1.2](/monograph/players/fermions/6.1/#6.1.2) |
| $\mathcal{C}$ | QECC Codespace (Protected subspace) | [§6.1.2](/monograph/players/fermions/6.1/#6.1.2) |
| $w(\xi)$ | Writhe of the configuration | [§6.1.2](/monograph/players/fermions/6.1/#6.1.2) |
| $L_{ij}$ | Pairwise Linking Number | [§6.1.2](/monograph/players/fermions/6.1/#6.1.2) |
| $\sigma$ | Syndrome value ($\pm 1$) | [§6.1.2](/monograph/players/fermions/6.1/#6.1.2) |
| $J_{in}, J_{out}$ | Topological Fluxes (Creation/Deletion) | [§6.1.4.1](/monograph/players/fermions/6.1/#6.1.4.1) |
| $\rho_{\mathrm{core}}$ | Knot core threshold density ($= 0.082000$) | [§6.1.4.2](/monograph/players/fermions/6.1/#6.1.4.2) |
| $\mathcal{I}_{\mathrm{top}}$ | Generic topological invariant | [§6.1.5](/monograph/players/fermions/6.1/#6.1.5) |
| $\beta_3$ | Tripartite braid on $3$ ribbons | [§6.2.1](/monograph/players/fermions/6.2/#6.2.1) |
| $B_3$ | Braid Group on $3$ strands | [§6.2.1](/monograph/players/fermions/6.2/#6.2.1) |
| $b_1, b_2$ | Braid group generators ($B_3$) | [§6.2.1](/monograph/players/fermions/6.2/#6.2.1) |
| $\mathfrak{su}(3)$ | Special Unitary Lie Algebra ($SU(3)$) | [§6.2.1](/monograph/players/fermions/6.2/#6.2.1) |
| $K_{\text{geom}}$ | Geometric stabilizer operator ($ZZZ$) | [§6.2.1](/monograph/players/fermions/6.2/#6.2.1) |
| $B_n$ | Artin braid group on $n$ strands | [§6.2.5.1](/monograph/players/fermions/6.2/#6.2.5.1) |
| $C[\beta]$ | Minimal Crossing Number | [§6.3.1](/monograph/players/fermions/6.3/#6.3.1) |
| $C_C$ | Crossing Complexity | [§6.3.1](/monograph/players/fermions/6.3/#6.3.1) |
| $C_T$ | Torsional Complexity | [§6.3.2](/monograph/players/fermions/6.3/#6.3.2) |
| $k_{writhe}$ | Mass-Writhe coupling constant | [§6.3.3](/monograph/players/fermions/6.3/#6.3.3) |
| $k_c$ | Crossing proportionality constant | [§6.3.4](/monograph/players/fermions/6.3/#6.3.4) |
| $k_t$ | Torsional proportionality constant | [§6.3.7](/monograph/players/fermions/6.3/#6.3.7) |
| $\mathcal{K}$ | Prime knot configuration | [§6.4.1](/monograph/players/fermions/6.4/#6.4.1) |
| $\Xi$ | Set of all localized excitations | [§6.4.5](/monograph/players/fermions/6.4/#6.4.5) |
| $L_S$ | Rung parity product (spin diagnostic) | [§7.1.1](/monograph/players/topology/7.1/#7.1.1) |
| $Z_{e_i}$ | Pauli-Z operator on rung edge $e_i$ | [§7.1.1](/monograph/players/topology/7.1/#7.1.1) |
| $\hat{P}_{12}$ | Particle Exchange Operator | [§7.1.2](/monograph/players/topology/7.1/#7.1.2) |
| $s$ | Spin quantum number ($1/2$) | [§7.1.2](/monograph/players/topology/7.1/#7.1.2) |
| $\phi$ | Topological phase factor ($-1$) | [§7.1.2](/monograph/players/topology/7.1/#7.1.2) |
| $\Pi_{joint}$ | Joint spin projector | [§7.1.2](/monograph/players/topology/7.1/#7.1.2) |
| $\hat{\mathcal{T}}$ | Unitary Twist Operator | [§7.1.3](/monograph/players/topology/7.1/#7.1.3) |
| $P_\lambda$ | Single-ribbon parity projector ($\lambda \in \{\pm 1\}$) | [§7.1.3.1](/monograph/players/topology/7.1/#7.1.3.1) |
| $P_{\lambda_1\lambda_2}$ | Two-particle joint parity projector | [§7.1.5](/monograph/players/topology/7.1/#7.1.5) |
| $\Pi_{\text{cycle}}$ | Hard Constraint Projector (2-Cycle) | [§7.2.1](/monograph/players/topology/7.2/#7.2.1) |
| $\lvert\psi_{\mathrm{violation}}\rangle$ | State of dual fermion occupancy (Forbidden) | [§7.2.4](/monograph/players/topology/7.2/#7.2.4) |
| $Q_{uv}, P_{uv}$ | Forbidden reciprocal-pair projector and orthogonal complement | [§7.2.4](/monograph/players/topology/7.2/#7.2.4) |
| $\Pi_{\mathcal C}$ | Orthogonal projector onto physical codespace $\mathcal C$ | [§7.2.4](/monograph/players/topology/7.2/#7.2.4) |
| $Q$ | Electric Charge Operator | [§7.3.1](/monograph/players/topology/7.3/#7.3.1) |
| $\boldsymbol w$ | Integer ribbon-writhe label vector in $\mathbb Z^3$ | [§7.3.1](/monograph/players/topology/7.3/#7.3.1) |
| $\widehat W_i$ | Signed integer writhe operator on ribbon $i$ | [§7.3.1](/monograph/players/topology/7.3/#7.3.1) |
| $P_i(\boldsymbol w)$ | Integer-label ribbon parity diagnostic | [§7.3.2](/monograph/players/topology/7.3/#7.3.2) |
| $W(\boldsymbol w)$ | Total integer writhe functional ($w_1+w_2+w_3$) | [§7.3.4.1](/monograph/players/topology/7.3/#7.3.4.1) |
| $Q(\boldsymbol w)$ | Normalized charge evaluation on writhe label $\boldsymbol w$ | [§7.3.6.1](/monograph/players/topology/7.3/#7.3.6.1) |
| $C(\boldsymbol{w})$ | Topological Complexity (Sum of absolute writhes) | [§7.3.8.1](/monograph/players/topology/7.3/#7.3.8.1) |
| $Q_d, Q_u$ | Charge of down quark ($-1/3$), up quark ($+2/3$) | [§7.3.9.1](/monograph/players/topology/7.3/#7.3.9.1) |
| $k$ | Charge normalization constant ($1/3$) | [§7.3.10](/monograph/players/topology/7.3/#7.3.10) |
| $Y$ | Hypercharge | [§7.3.10.2](/monograph/players/topology/7.3/#7.3.10.2) |
| $m$ | Topological Mass (Informational Inertia) | [§7.4.1](/monograph/players/topology/7.4/#7.4.1) |
| $\kappa_m$ | Modeled mass per quantum ($\approx 0.170$ MeV) | [§7.4.2](/monograph/players/topology/7.4/#7.4.2) |
| $U(\beta)$ | Internal Energy of fixed braid configuration $\beta$ | [§7.4.3.1](/monograph/players/topology/7.4/#7.4.3.1) |
| $S(\beta)$ | Configurational Entropy of restricted braid sector ($0$) | [§7.4.3.1](/monograph/players/topology/7.4/#7.4.3.1) |
| $\epsilon_{geo}$ | Geometric Self-Energy | [§7.4.3.1](/monograph/players/topology/7.4/#7.4.3.1) |
| $k_{\text{share}}$ | Geometric Sharing Integer ($1$) | [§7.4.5](/monograph/players/topology/7.4/#7.4.5) |
| $U(t)$ | Admitted one-parameter unitary evolution | [§8.1.1](/monograph/players/braids/8.1/#8.1.1) |
| $\mathcal{R}_i$ | Invertible encoded braid-exchange rewrite | [§8.1.2](/monograph/players/braids/8.1/#8.1.2) |
| $\sigma_i$ | Braid Group Generator (swap ribbons $i, i+1$) | [§8.1.2](/monograph/players/braids/8.1/#8.1.2) |
| $H_a$ | Hermitian generators of admitted unitary controls | [§8.1.5](/monograph/players/braids/8.1/#8.1.5) |
| $X_k, Z_k, F_{pq}, S_{pq}$ | Adjacent matrix generators and off-diagonal directions | [§8.2.1](/monograph/players/braids/8.2/#8.2.1) |
| $H_p$ | Normalized independent diagonal basis direction ($i(E_{pp}-E_{nn})$) | [§8.2.5.1](/monograph/players/braids/8.2/#8.2.5.1) |
| $X_1, X_2, Z_1, Z_2$ | Adjacent tripartite generator seed on three-state basis | [§8.3.1](/monograph/players/braids/8.3/#8.3.1) |
| $\mathcal{R}_W$ | Flavor-Changing Rewrite Process (Weak) | [§8.4.1](/monograph/players/braids/8.4/#8.4.1) |
| $\chi$ | Chiral Invariant (Sign of timestamp difference) | [§8.4.1](/monograph/players/braids/8.4/#8.4.1) |
| $P_L$ | Left-Handed Chiral Projector | [§8.4.6](/monograph/players/braids/8.4/#8.4.6) |
| $\gamma^5$ | Chirality Operator | [§8.4.6](/monograph/players/braids/8.4/#8.4.6) |
| $J_L^{\mu a}$ | Left-handed weak current | [§8.4.8](/monograph/players/braids/8.4/#8.4.8) |
| $\theta_W$ | Electroweak mixing angle (Weinberg angle) | [§8.5.1](/monograph/players/braids/8.5/#8.5.1) |
| $p_3, p_4$ | Probabilities of 3-cycle and 4-cycle rewrites | [§8.5.1](/monograph/players/braids/8.5/#8.5.1) |
| $\sin^2\theta_W^{(0)}$ | Isolated doublet rewrite baseline ($=0.25$) | [§8.5.5](/monograph/players/braids/8.5/#8.5.5) |
| $g$ | SU(2) Gauge Coupling Constant | [§8.6.1](/monograph/players/braids/8.6/#8.6.1) |
| $\alpha_{\text{topo}}$ | Assigned dimensionless channel weight ($\ln 2 / 4$) | [§8.6.1](/monograph/players/braids/8.6/#8.6.1) |
| $\lambda^a$ | Traceless Hermitian fundamental matrix basis ($\operatorname{Tr}(\lambda^a\lambda^b)=2\delta^{ab}$) | [§8.6.3](/monograph/players/braids/8.6/#8.6.3) |
| $M$ | Assigned channel count ($M=3$ or $7$) | [§8.6.6](/monograph/players/braids/8.6/#8.6.6) |
| $v$ | Higgs Vacuum Expectation Value (VEV) | [§8.7.1](/monograph/players/braids/8.7/#8.7.1) |
| $m_W, m_Z$ | Masses of W and Z Bosons | [§8.7.3](/monograph/players/braids/8.7/#8.7.3) |
| $y_f$ | Yukawa Coupling for fermion $f$ | [§8.7.5](/monograph/players/braids/8.7/#8.7.5) |
| $N_{\text{scale}}$ | Vacuum Characteristic Quantum Supply | [§8.7.5](/monograph/players/braids/8.7/#8.7.5) |
| $G_{GUT}$ | Candidate Grand Unified Theory group | [§9.1.2](/monograph/players/unification/9.1/#9.1.2) |
| $\operatorname{rank} G_{GUT}$ | Rank of the candidate unified Lie group | [§9.1.2.1](/monograph/players/unification/9.1/#9.1.2.1) |
| $\mathcal{A}(X)$ | Combined cubic anomaly trace on $\mathbf{\bar{5}}\oplus\mathbf{10}$ | [§9.1.5](/monograph/players/unification/9.1/#9.1.5) |
| $\mathbf{\bar{5}}, \mathbf{10}$ | SU(5) Representations | [§9.1.5](/monograph/players/unification/9.1/#9.1.5) |
| $\sin^2\theta_W$ | Grand Unified $SU(5)$ boundary value ($=3/8$) | [§9.1.5](/monograph/players/unification/9.1/#9.1.5) |
| $R_1, R_2, R_3, R_4, R_5$ | Five constituent ribbons of the Penta-Ribbon | [§9.2.1](/monograph/players/unification/9.2/#9.2.1) |
| $W, P_5$ | Candidate graph encoding and selected-sector projector | [§9.2.2](/monograph/players/unification/9.2/#9.2.2) |
| $\widehat X_k, \widehat Z_k$ | Admitted encoded exchange and imbalance controls | [§9.2.3](/monograph/players/unification/9.2/#9.2.3) |
| $V(C)$ | Topological complexity potential landscape | [§9.3.1](/monograph/players/unification/9.3/#9.3.1) |
| $\Delta C$ | Complexity gap (Barrier height) | [§9.3.4.1](/monograph/players/unification/9.3/#9.3.4.1) |
| $\mathcal{R}_{LQ}$ | Rewrite process for leptoquarks | [§9.4.1](/monograph/players/unification/9.4/#9.4.1) |
| $\lambda_{\mathrm{LQ}}$ | Leptoquark off-diagonal block generator | [§9.4.3.1](/monograph/players/unification/9.4/#9.4.3.1) |
| $\beta_5$ | Penta-ribbon braid (Unified State) | [§9.4.4.1](/monograph/players/unification/9.4/#9.4.4.1) |
| $C_{\text{total}}$ | Total topological complexity | [§9.4.4.1](/monograph/players/unification/9.4/#9.4.4.1) |
| $L_{CW}$ | Registered cross-sector ribbon pair count ($\binom{5}{2}-\binom{3}{2}-\binom{2}{2}=6$) | [§9.4.4.1](/monograph/players/unification/9.4/#9.4.4.1) |
| $\tau_p$ | Partial lifetime for the stated proton decay channel | [§9.5.2.2](/monograph/players/unification/9.5/#9.5.2.2) |
| $S_{inst}$ | Dimensionless instanton rate action | [§9.5.4](/monograph/players/unification/9.5/#9.5.4) |
| $\beta_+, \beta_-$ | Braid and anti-braid segments (Folded) | [§9.6.1](/monograph/players/unification/9.6/#9.6.1) |
| $m_D$ | Dirac mass term | [§9.6.2](/monograph/players/unification/9.6/#9.6.2) |
| $M_R$ | Heavy right-handed neutrino mass | [§9.6.2](/monograph/players/unification/9.6/#9.6.2) |
| $m_\nu$ | Light neutrino mass | [§9.6.2](/monograph/players/unification/9.6/#9.6.2) |
| $N_{3,\max}$ | Upper root of the dimensionless balance benchmark | [§9.6.7](/monograph/players/unification/9.6/#9.6.7) |
| $M_{\text{Pl}}$ | Planck mass | [§9.6.8](/monograph/players/unification/9.6/#9.6.8) |
| $\lvert 0_L\rangle,\lvert 1_L\rangle$ | Logical qubit basis states (Ground/Excited) | [§10.1.1](/monograph/players/computation/10.1/#10.1.1) |
| $\beta_e, \beta_{e*}$ | Selected symmetric and asymmetric logical braid labels | [§10.1.1](/monograph/players/computation/10.1/#10.1.1) |
| $\hat{T}_{ij}$ | Writhe Exchange Operator (Twist transfer) | [§10.1.5.1](/monograph/players/computation/10.1/#10.1.5.1) |
| $\hat{H}_X$ | Hamiltonian for the Logical X transition | [§10.1.5.1](/monograph/players/computation/10.1/#10.1.5.1) |
| $\hat{C}^2_{SU(3)}$ | Quadratic Casimir Operator (Color measurement) | [§10.1.6.1](/monograph/players/computation/10.1/#10.1.6.1) |
| $S_{\text{geom}}^{(\gamma)}$ | Geometric check operator (Z-type on cycles) | [§10.2.1](/monograph/players/computation/10.2/#10.2.1) |
| $S_{\text{ribbon}}^{(k,p)}$ | Ribbon integrity operator (Z-type on plaquettes) | [§10.2.1](/monograph/players/computation/10.2/#10.2.1) |
| $S_{\text{vert}}^{(v)}$ | Vertex stabilizer (X-type flow check) | [§10.2.1](/monograph/players/computation/10.2/#10.2.1) |
| $\mathcal{S}$ | The Stabilizer Group | [§10.2.2](/monograph/players/computation/10.2/#10.2.2) |
| $\mathcal{C}_L$ | Logical Codespace (Protected subspace) | [§10.3.1](/monograph/players/computation/10.3/#10.3.1) |
| $d$ | Pauli code distance | [§10.3.4](/monograph/players/computation/10.3/#10.3.4) |
| $\mathcal{R}_X$ | Logical X gate rewrite process (Writhe Shuffle) | [§10.4.1](/monograph/players/computation/10.4/#10.4.1) |
| $\mathcal{R}_Z$ | Logical Z gate rewrite process (coherent color holonomy) | [§10.5.1](/monograph/players/computation/10.5/#10.5.1) |
| $\mathcal{R}_H$ | Hadamard gate rewrite process (admitted coherent drive) | [§10.6.1](/monograph/players/computation/10.6/#10.6.1) |
| $T_{local}$ | Local temperature of a graph region | [§10.6.2.1](/monograph/players/computation/10.6/#10.6.2.1) |
| $\mathcal{R}_{CZ}$ | Controlled-Z gate rewrite process (matched projector interaction) | [§10.7.1](/monograph/players/computation/10.7/#10.7.1) |
| $\sigma_{eff}$ | Effective stress syndrome | [§10.7.2.2](/monograph/players/computation/10.7/#10.7.2.2) |
| $\mathcal{R}_T$ | T-gate rewrite process (Self-Braiding) | [§10.8.1](/monograph/players/computation/10.8/#10.8.1) |
| $\mathcal{C}_{QBD}$ | Ribbon category of collared framed tangles | [§10.8.3](/monograph/players/computation/10.8/#10.8.3) |
| $\theta_X$ | Ribbon twist isomorphism (positive full framing rotation) | [§10.8.7](/monograph/players/computation/10.8/#10.8.7) |
| $\mathcal{G}_{phys}$ | Candidate physical gate set with conditional logical universality | [§10.8.8](/monograph/players/computation/10.8/#10.8.8) |
| $\hat{D}_L, B_L$ | Encoded full-twist and half-twist logical operators ($B_L^2 = \hat{D}_L$) | [§10.8.9](/monograph/players/computation/10.8/#10.8.9) |
| $d_{GH}(X,Y)$ | Gromov-Hausdorff distance | [§11.1.1](/monograph/stage/discrete/11.1/#11.1.1) |
| $d_H(A,B)$ | Hausdorff distance | [§11.1.1](/monograph/stage/discrete/11.1/#11.1.1) |
| $W_1(\mu_X, \mu_Y)$ | Wasserstein-1 transport metric | [§11.1.1](/monograph/stage/discrete/11.1/#11.1.1) |
| $\pi$ | Transport coupling (joint measure) | [§11.1.1](/monograph/stage/discrete/11.1/#11.1.1) |
| $d_{GHW}$ | Gromov-Hausdorff-Wasserstein metric | [§11.1.1](/monograph/stage/discrete/11.1/#11.1.1) |
| $\bar{d}(u,v)$ | Undirected shortest-path metric | [§11.1.2](/monograph/stage/discrete/11.1/#11.1.2) |
| $N^+(u), N^-(u)$ | Future/Past causal neighborhoods | [§11.2.1](/monograph/stage/discrete/11.2/#11.2.1) |
| $\alpha$ | Laziness parameter (self-mass) | [§11.2.1](/monograph/stage/discrete/11.2/#11.2.1) |
| $\beta$ | Neighborhood mass parameter ($(1-\alpha)/2$) | [§11.2.1](/monograph/stage/discrete/11.2/#11.2.1) |
| $\mu_u$ | Lazy causal probability measure for vertex $u$ | [§11.2.1](/monograph/stage/discrete/11.2/#11.2.1) |
| $K(u,v)$ | Causal Ollivier-Ricci curvature | [§11.2.2](/monograph/stage/discrete/11.2/#11.2.2) |
| $\mathbb{I}[\cdot]$ | Indicator function | [§11.2.4.1](/monograph/stage/discrete/11.2/#11.2.4.1) |
| $H_{\text{temporal}}(\alpha, \beta)$ | Macroscopic three-sector temporal entropy | [§11.2.5.1](/monograph/stage/discrete/11.2/#11.2.5.1) |
| $h(\alpha)$ | Allocation entropy function | [§11.2.5.1](/monograph/stage/discrete/11.2/#11.2.5.1) |
| $d_{\text{dir}}$ | Directed distance function (shown insufficient) | [§11.2.6.1](/monograph/stage/discrete/11.2/#11.2.6.1) |
| $\mathcal{S}[G]$ | Discrete Einstein-Hilbert action | [§11.3.1](/monograph/stage/discrete/11.3/#11.3.1) |
| $K_0(u,v), K_1(u,v)$ | Pre- and post-nucleation causal curvatures | [§11.3.2](/monograph/stage/discrete/11.3/#11.3.2) |
| $m_w$ | Zero-cost shared mass at vertex $w$ | [§11.3.3.1](/monograph/stage/discrete/11.3/#11.3.3.1) |
| $\Delta \mathcal{S}$ | Variation in total action | [§11.3.6](/monograph/stage/discrete/11.3/#11.3.6) |
| $c_\pi$ | Mean action increment per 3-cycle | [§11.3.6](/monograph/stage/discrete/11.3/#11.3.6) |
| $\tilde{\mathcal{L}}_t$ | Consistently weighted graph Laplacian | [§12.1.1](/monograph/stage/reconstruction/12.1/#12.1.1) |
| $-\Delta_g$ | Laplace-Beltrami operator | [§12.1.3.1](/monograph/stage/reconstruction/12.1/#12.1.3.1) |
| $\widetilde{\lambda}_{t,k}$ | Eigenvalues of $\tilde{\mathcal{L}}_t$ | [§12.1.3.1](/monograph/stage/reconstruction/12.1/#12.1.3.1) |
| $\psi_{t,k}$ | Eigenfunctions of $\tilde{\mathcal{L}}_t$ | [§12.1.3.1](/monograph/stage/reconstruction/12.1/#12.1.3.1) |
| $f_k$ | Continuum eigenfunctions | [§12.1.3.1](/monograph/stage/reconstruction/12.1/#12.1.3.1) |
| $p_t(x,y)$ | Heat kernel on graph/manifold | [§12.1.4](/monograph/stage/reconstruction/12.1/#12.1.4) |
| $\rho_E(x)$ | Limiting spatial edge density | [§12.1.6](/monograph/stage/reconstruction/12.1/#12.1.6) |
| $\omega_h$ | Rescaled edge measure on unit tangent bundle | [§12.1.6.1](/monograph/stage/reconstruction/12.1/#12.1.6.1) |
| $\mathcal{A}_R$ | Tensorial averaging map on edge scalars | [§12.2.1](/monograph/stage/reconstruction/12.2/#12.2.1) |
| $\hat{n}_e$ | Unit direction vector of edge $e$ | [§12.2.1](/monograph/stage/reconstruction/12.2/#12.2.1) |
| $B(x,R)$ | Mesoscopic ball of radius $R$ | [§12.2.1](/monograph/stage/reconstruction/12.2/#12.2.1) |
| $\widetilde{\mathcal{G}}_{ij}^{(t)}$ | Coarse-grained (averaged) Einstein tensor | [§12.2.5.1](/monograph/stage/reconstruction/12.2/#12.2.5.1) |
| $\widetilde{\mathcal{T}}_{ij}^{(t)}$ | Coarse-grained (averaged) stress-energy tensor | [§12.2.5.1](/monograph/stage/reconstruction/12.2/#12.2.5.1) |
| $\nu_t$ | Embedded common comparison measure | [§12.2.5.1](/monograph/stage/reconstruction/12.2/#12.2.5.1) |
| $\mathcal{C}_x$ | Emergent causal light cone in tangent space $T_x M$ | [§12.3.1](/monograph/stage/reconstruction/12.3/#12.3.1) |
| $D^\mu$ | Non-vanishing causal drift vector field | [§12.3.3.2](/monograph/stage/reconstruction/12.3/#12.3.3.2) |
| $\Theta_c$ | Causal aperture half-angle ($\arctan K_{\max}$) | [§12.3.4](/monograph/stage/reconstruction/12.3/#12.3.4) |
| $P^{\mu\nu}$ | Second-moment causal propagator tensor | [§12.3.5](/monograph/stage/reconstruction/12.3/#12.3.5) |
| $T_{ab}$ | Discrete stress-energy tensor | [§13.1.1](/monograph/stage/dynamics/13.1/#13.1.1) |
| $P_{\text{add}}(a,b)$ | Probability of edge addition | [§13.1.1](/monograph/stage/dynamics/13.1/#13.1.1) |
| $P_{\text{del}}(a,b)$ | Probability of edge deletion | [§13.1.1](/monograph/stage/dynamics/13.1/#13.1.1) |
| $J_{ab}$ | Antisymmetric discrete skew current ($T_{ab}-T_{ba}$) | [§13.1.1](/monograph/stage/dynamics/13.1/#13.1.1) |
| $\mathbb{E}[\Delta \deg(a)]$ | Expected degree change | [§13.1.3.1](/monograph/stage/dynamics/13.1/#13.1.3.1) |
| $\ell_0$ | Microscopic discreteness / Planck area element | [§13.1.5.1](/monograph/stage/dynamics/13.1/#13.1.5.1) |
| $\mathcal{G}_{ab}$ | Discrete Einstein tensor quantifying local curvature response | [§13.2.1](/monograph/stage/dynamics/13.2/#13.2.1) |
| $R_{\text{disc}}$ | Discrete scalar curvature | [§13.2.1](/monograph/stage/dynamics/13.2/#13.2.1) |
| $\kappa$ | Discrete gravitational coupling | [§13.2.5](/monograph/stage/dynamics/13.2/#13.2.5) |
| $\nabla \cdot \mathcal{G}$ | Discrete Bianchi divergence operator | [§13.3.1](/monograph/stage/dynamics/13.3/#13.3.1) |
| $N(x)$ | Lapse function (coordinate update rate) | [§14.1.1](/monograph/stage/time/14.1/#14.1.1) |
| $g_{\mu\nu}$ | Lorentzian spacetime metric tensor | [§14.2.1](/monograph/stage/time/14.2/#14.2.1) |
| $g_{ij}$ | Spatial Riemannian metric on hypersurfaces | [§14.2.1](/monograph/stage/time/14.2/#14.2.1) |
| $\beta^i$ | Shift vector (coordinate spatial offset) | [§14.2.1](/monograph/stage/time/14.2/#14.2.1) |
| $\phi(x)$ | Quantum field operator (operator-valued distribution) | [§14.3.1](/monograph/stage/time/14.3/#14.3.1) |
| $U(\Lambda, a)$ | Unitary Poincaré group representation | [§14.3.1](/monograph/stage/time/14.3/#14.3.1) |
| $P^\mu$ | Energy-momentum 4-vector generator | [§14.3.1](/monograph/stage/time/14.3/#14.3.1) |
| $G_{\mu\nu}$ | Continuum Einstein tensor | [§14.4.1](/monograph/stage/time/14.4/#14.4.1) |
| $\Lambda$ | Cosmological constant | [§14.4.1](/monograph/stage/time/14.4/#14.4.1) |
| $T_{\mu\nu}$ | Continuous stress-energy tensor | [§14.4.1](/monograph/stage/time/14.4/#14.4.1) |
| $S_{\text{ent}}$ | Vacuum entanglement entropy | [§14.4.2](/monograph/stage/time/14.4/#14.4.2) |
| $\delta\langle K\rangle$ | Modular Hamiltonian expectation variation | [§14.4.2](/monograph/stage/time/14.4/#14.4.2) |
| $G$ | Emergent gravitational constant | [§14.4.3](/monograph/stage/time/14.4/#14.4.3) |
| $E_{bridge}$ | Entanglement shortcut edges (non-local) | [§15.1.1](/monograph/stage/epr/15.1/#15.1.1) |
| $d_{geo}$ | Emergent spatial distance on manifold | [§15.1.2](/monograph/stage/epr/15.1/#15.1.2) |
| $d_{topo}$ | Intrinsic topological distance on causal graph | [§15.1.2](/monograph/stage/epr/15.1/#15.1.2) |
| $E_{bulk}$ | Standard spatial edges (local) | [§15.1.5.1](/monograph/stage/epr/15.1/#15.1.5.1) |
| $S$ | Bell CHSH correlation metric | [§15.2.4](/monograph/stage/epr/15.2/#15.2.4) |
| $S(A)$ | Boundary entanglement entropy of region $A$ | [§15.3.3.1](/monograph/stage/epr/15.3/#15.3.3.1) |
| $W_1(\mu_A, \mu_B)$ | Wasserstein-1 transport metric | [§15.3.3.1](/monograph/stage/epr/15.3/#15.3.3.1) |
| $\vert\Psi_{AB}\rangle$ | Bipartite entangled quantum state | [§15.3.5](/monograph/stage/epr/15.3/#15.3.5) |
| $\mathcal{E}$ | Causal history path ensemble | [§15.4.1](/monograph/stage/epr/15.4/#15.4.1) |
| $\rho_A$ | Reduced density matrix of region $A$ | [§15.4.4.1](/monograph/stage/epr/15.4/#15.4.4.1) |
| $\lvert \Psi_{\text{bulk}} \rangle$ | Hierarchical bulk tensor network state | [§16.1.1](/monograph/stage/holography/16.1/#16.1.1) |
| $V_{\partial}$ | Boundary tensor network vertex set | [§16.1.1](/monograph/stage/holography/16.1/#16.1.1) |
| $\gamma_A$ | Ryu-Takayanagi Minimal Surface | [§16.1.2](/monograph/stage/holography/16.1/#16.1.2) |
| $G_N$ | Boundary Newton gravitational constant | [§16.1.2](/monograph/stage/holography/16.1/#16.1.2) |
| $S(\rho_A)$ | Von Neumann entanglement entropy of subregion $A$ | [§16.1.2](/monograph/stage/holography/16.1/#16.1.2) |
| $r_A$ | Bipartite Schmidt Rank Capacity | [§16.1.3](/monograph/stage/holography/16.1/#16.1.3) |
| $W_k$ | Isometric tensor mapping bulk to boundary | [§16.1.5.1](/monograph/stage/holography/16.1/#16.1.5.1) |
| $d_{\text{AdS}}$ | Anti-de Sitter Geodesic Distance | [§16.1.6](/monograph/stage/holography/16.1/#16.1.6) |
| $\rho_{\text{max}}$ | Bulk Saturation Density Limit | [§16.2.1](/monograph/stage/holography/16.2/#16.2.1) |
| $S(\Omega)$ | Universal holographic information bound on spatial subgraph | [§16.2.2](/monograph/stage/holography/16.2/#16.2.2) |
| $\text{Area}(\partial \Omega)$ | Surface area of holographic screen boundary $\partial \Omega$ | [§16.2.4](/monograph/stage/holography/16.2/#16.2.4) |
| $\Phi_S$ | Information entropy flux through holographic screen boundary | [§16.2.4](/monograph/stage/holography/16.2/#16.2.4) |
| $\eta$ | Horizon 3-Cycle Tiling Efficiency ($1/4$) | [§16.2.5](/monograph/stage/holography/16.2/#16.2.5) |
| $S_{\text{BH}}$ | Bekenstein-Hawking Black Hole Entropy | [§16.2.6](/monograph/stage/holography/16.2/#16.2.6) |
| $\mathcal{W}_E(A)$ | Entanglement Wedge of Subregion $A$ | [§16.3.1](/monograph/stage/holography/16.3/#16.3.1) |
| $K(x, z; x')$ | HKLL Bulk-to-Boundary Smearing Kernel | [§16.3.3](/monograph/stage/holography/16.3/#16.3.3) |
| $\Phi(x,z)$ | Bulk scalar field dual to $\mathcal{O}_\Delta(x)$ | [§16.4.1](/monograph/stage/holography/16.4/#16.4.1) |
| $\mathcal{O}_\Delta(x)$ | Boundary CFT scalar operator of scaling dimension $\Delta$ | [§16.4.1](/monograph/stage/holography/16.4/#16.4.1) |
| $H_A$ | Boundary Modular Hamiltonian | [§16.4.2](/monograph/stage/holography/16.4/#16.4.2) |
| $g_{(d)\alpha\beta}$ | Fefferman-Graham Metric Coefficient | [§16.4.3](/monograph/stage/holography/16.4/#16.4.3) |
| $T_{\alpha\beta}^{\text{boundary}}$ | Holographic Energy-Momentum Tensor | [§16.4.3](/monograph/stage/holography/16.4/#16.4.3) |
| $S_{\text{ct}}$ | Holographic Renormalization Counterterm Action | [§16.4.4](/monograph/stage/holography/16.4/#16.4.4) |
| $\mathcal{T}$ | Causal tube history subgraph | [§17.1.1](/monograph/stage/worldsheets/17.1/#17.1.1) |
| $\Sigma$ | Discrete worldsheet / causal tube | [§17.1.1](/monograph/stage/worldsheets/17.1/#17.1.1) |
| $\Phi$ | Topological Berry phase of holonomy loop | [§17.1.4.1](/monograph/stage/worldsheets/17.1/#17.1.4.1) |
| $S_{NG}$ | Nambu-Goto informational action | [§17.1.5](/monograph/stage/worldsheets/17.1/#17.1.5) |
| $T_0$ | Relativistic string tension | [§17.1.5](/monograph/stage/worldsheets/17.1/#17.1.5) |
| $h_{ab}$ | Auxiliary 2D worldsheet metric tensor | [§17.1.5](/monograph/stage/worldsheets/17.1/#17.1.5) |
| $R$ | Kaluza-Klein / toroidal compactification radius | [§17.2.1](/monograph/stage/worldsheets/17.2/#17.2.1) |
| $H(R)$ | Hamiltonian operator of compactified string | [§17.2.2](/monograph/stage/worldsheets/17.2/#17.2.2) |
| $\mathcal{D}$ | T-duality transformation | [§17.2.2](/monograph/stage/worldsheets/17.2/#17.2.2) |
| $T_H$ | Hagedorn maximum temperature bound | [§17.2.5](/monograph/stage/worldsheets/17.2/#17.2.5) |
| $D_L, D_R$ | Left-moving and right-moving critical dimensions | [§17.3.3.2](/monograph/stage/worldsheets/17.3/#17.3.3.2) |
| $\mathcal{H}_{Het}$ | Heterotic chiral-fusion Hilbert space | [§17.4.1](/monograph/stage/worldsheets/17.4/#17.4.1) |
| $\Gamma_{16}$ | Even self-dual rank-16 momentum lattice | [§17.4.1](/monograph/stage/worldsheets/17.4/#17.4.1) |
| $E_8 \times E_8$ | Heterotic unified gauge lattice group | [§17.4.2](/monograph/stage/worldsheets/17.4/#17.4.2) |
| $B_{\mu\nu}$ | Kalb-Ramond 2-form field | [§17.4.5.1](/monograph/stage/worldsheets/17.4/#17.4.5.1) |
| $A_\mu$ | Emergent heterotic gauge field | [§17.4.6.1](/monograph/stage/worldsheets/17.4/#17.4.6.1) |
| $k, b$ | Root coordination number ($k=3$) and internal branching factor ($b=2$) | [§18.1.1](/monograph/output/inflation/18.1/#18.1.1) |
| $\rho_3$ | Directed 3-cycle intensive density in pre-geometric vacuum ($=0$) | [§18.1.1](/monograph/output/inflation/18.1/#18.1.1) |
| $d_S, d_H$ | Spectral and Hausdorff dimensions of emergent spatial slice ($1 \to 4$) | [§18.1.1](/monograph/output/inflation/18.1/#18.1.1) |
| $P_{\text{alignment}}$ | Directed out-degree slot alignment probability ($=2^{-6}=0.015625$) | [§18.1.3](/monograph/output/inflation/18.1/#18.1.3) |
| $N_{\text{active-precursors}}$ | Active directed 2-path precursor abundance ($=2N$) | [§18.1.4](/monograph/output/inflation/18.1/#18.1.4) |
| $\mathcal{P}$ | Topological parity projection operator breaking bipartite stasis | [§18.1.5](/monograph/output/inflation/18.1/#18.1.5) |
| $J_{\text{in}}$ | Spontaneous loop nucleation current ($=N/32$) | [§18.1.7](/monograph/output/inflation/18.1/#18.1.7) |
| $N_3(t)$ | Directed 3-cycle count (emergent macroscopic spatial 3-volume) | [§18.2.1](/monograph/output/inflation/18.2/#18.2.1) |
| $a(t)$ | Emergent cosmic scale factor ($a(t) \propto N_3(t)^{1/3}$) | [§18.2.1](/monograph/output/inflation/18.2/#18.2.1) |
| $H(t)$ | Emergent Hubble expansion parameter ($H(t) \equiv \dot{a}(t)/a(t)$) | [§18.2.2](/monograph/output/inflation/18.2/#18.2.2) |
| $d(u,v)$ | Reconstructed physical distance between graph vertices | [§18.2.3](/monograph/output/inflation/18.2/#18.2.3) |
| $L(t)$ | Macroscopic hypersurface geodesic separation | [§18.2.4](/monograph/output/inflation/18.2/#18.2.4) |
| $\rho(t)$ | Intensive 3-cycle density ($N_3(t)/\lvert V(t) \rvert$) | [§18.3.1](/monograph/output/inflation/18.3/#18.3.1) |
| $\rho_0$ | Frictionless cycle growth threshold density ($> 1/18 \approx 0.0556$) | [§18.3.2](/monograph/output/inflation/18.3/#18.3.2) |
| $B(v, R)$ | Topological ball of radius $R$ at vertex $v$ | [§18.3.4](/monograph/output/inflation/18.3/#18.3.4) |
| $\Delta_{G_n}$ | Discrete graph Laplacian converging to manifold Laplacian $\Delta_g$ | [§18.3.6](/monograph/output/inflation/18.3/#18.3.6) |
| $\varepsilon$ | First inflationary slow-roll parameter ($-\dot{H}/H^2 \approx 0.0125$) | [§18.4.1](/monograph/output/inflation/18.4/#18.4.1) |
| $\eta(\rho)$ | Second inflationary slow-roll parameter ($-\alpha_{\mathrm{sr}} F'(\rho)/H(\rho) \approx 0.0050$) | [§18.4.4](/monograph/output/inflation/18.4/#18.4.4) |
| $n_s$ | Primordial scalar spectral index ($= 1 - 2\varepsilon - 2\eta \approx 0.965$) | [§18.4.1](/monograph/output/inflation/18.4/#18.4.1) |
| $P_{\mathcal{R}}(k)$ | Primordial curvature perturbation power spectrum amplitude at horizon exit | [§18.4.1](/monograph/output/inflation/18.4/#18.4.1) |
| $D_{\text{noise}}(\rho)$ | Steric-damped stochastic update noise diffusion coefficient | [§18.4.3.1](/monograph/output/inflation/18.4/#18.4.3.1) |
| $\sigma_0^2$ | Bare quantum rewrite fluctuation amplitude | [§18.4.3.1](/monograph/output/inflation/18.4/#18.4.3.1) |
| $\Omega_k(t)$ | Macroscopic spatial curvature density parameter ($\Omega_k(t) = \Omega_{k,0} e^{Jt}$) | [§18.5.1](/monograph/output/inflation/18.5/#18.5.1) |
| $G_{uv}(s)$ | Relational causal propagator resolvent ($\propto 2^{-d(u,v)}$) | [§18.5.5](/monograph/output/inflation/18.5/#18.5.5) |
| $T_{\text{rh}}$ | Primordial reheating temperature generated by topological defect annihilation ($\approx 1.2 \times 10^{15}\text{ GeV}$) | [§19.1.1](/monograph/output/nucleosynthesis/19.1/#19.1.1) |
| $\eta_{fr}$ | Golden-ratio reheating energy conversion efficiency ($\phi^{-1} \approx 0.618034$) | [§19.1.1](/monograph/output/nucleosynthesis/19.1/#19.1.1) |
| $C_{relax}$ | Steric density relaxation rate constant ($9\mu e^{-6\mu\rho^*} \approx 8.2706\text{ s}^{-1}$) | [§19.1.2.1](/monograph/output/nucleosynthesis/19.1/#19.1.2.1) |
| $R_N(t)$ | Volumetric topological defect nucleation rate ($\Gamma_{RH}(\rho(t)-\rho^*)^2$) | [§19.1.3](/monograph/output/nucleosynthesis/19.1/#19.1.3) |
| $\Gamma_{RH}$ | Topological defect nucleation rate coefficient ($\approx 8.2706 \times 10^{16}\text{ s}^{-1}$) | [§19.1.3](/monograph/output/nucleosynthesis/19.1/#19.1.3) |
| $P(C)$ | Boltzmann creation probability for braid defect of crossing complexity $C$ | [§19.1.4](/monograph/output/nucleosynthesis/19.1/#19.1.4) |
| $Y_{B-L}$ | Primordial lepton-minus-baryon asymmetry yield prior to sphaleron redistribution | [§19.2.1](/monograph/output/nucleosynthesis/19.2/#19.2.1) |
| $w_{top}$ | Signed topological braid writhe winding integer ($w_{top} \in \mathbb{Z}$) | [§19.2.2](/monograph/output/nucleosynthesis/19.2/#19.2.2) |
| $\epsilon_{CP}$ | Majorana defect decay CP-violation asymmetry parameter ($\approx 2.429 \times 10^{-6}$) | [§19.2.3](/monograph/output/nucleosynthesis/19.2/#19.2.3) |
| $C_{sph}$ | Electroweak sphaleron $B/(B-L)$ chemical conversion factor ($=28/79 \approx 0.3544$) | [§19.2.4](/monograph/output/nucleosynthesis/19.2/#19.2.4) |
| $W_{twist}(u)$ | Total crossing writhe invariant of valence quark braid ($W_{twist}(u)=+2, W_{twist}(d)=-1$) | [§19.3.1](/monograph/output/nucleosynthesis/19.3/#19.3.1) |
| $N_{shared}$ | Constructive shared boundary cycle count between parallel quark twists | [§19.3.1](/monograph/output/nucleosynthesis/19.3/#19.3.1) |
| $\Delta m_{np}$ | Neutron-proton rest mass difference ($= 1.2930\text{ MeV}$) | [§19.3.2](/monograph/output/nucleosynthesis/19.3/#19.3.2) |
| $\kappa_{\text{top}}$ | Topological mass splitting energy scale ($= 0.6843\text{ MeV}$) | [§19.3.2](/monograph/output/nucleosynthesis/19.3/#19.3.2) |
| $\Delta m_{\text{top}}$ | Topological mass defect contribution ($=+2.0530\text{ MeV}$) | [§19.3.2](/monograph/output/nucleosynthesis/19.3/#19.3.2) |
| $\Delta m_{\text{EM}}$ | Hadronic electromagnetic Coulomb self-energy contribution ($-0.7600\text{ MeV}$) | [§19.3.2](/monograph/output/nucleosynthesis/19.3/#19.3.2) |
| $C_{uud}$ | Effective composite crossing complexity of the proton ($=1$) | [§19.3.3](/monograph/output/nucleosynthesis/19.3/#19.3.3) |
| $Y_p$ | Primordial Helium-4 mass fraction abundance ($\approx 0.248$) | [§19.4.1](/monograph/output/nucleosynthesis/19.4/#19.4.1) |
| $\tau_n$ | Free neutron decay lifetime ($= 879.4\text{ s}$) | [§19.4.1](/monograph/output/nucleosynthesis/19.4/#19.4.1) |
| $T_f$ | Weak interaction freeze-out temperature ($\approx 0.8135\text{ MeV}$) | [§19.4.2](/monograph/output/nucleosynthesis/19.4/#19.4.2) |
| $(n_n/n_p)_0$ | Primordial neutron-to-proton freeze-out ratio ($\approx 0.2040$) | [§19.4.3](/monograph/output/nucleosynthesis/19.4/#19.4.3) |
| $X_n(0)$ | Initial freeze-out free neutron fractional abundance ($\approx 0.1695$) | [§19.4.3.1](/monograph/output/nucleosynthesis/19.4/#19.4.3.1) |
| $B_d$ | Deuteron nuclear binding energy ($= 2.2246\text{ MeV}$) | [§19.4.4](/monograph/output/nucleosynthesis/19.4/#19.4.4) |
| $T_{BBN}$ | Deuterium bottleneck breakthrough temperature ($\approx 0.0767\text{ MeV}$) | [§19.4.4](/monograph/output/nucleosynthesis/19.4/#19.4.4) |
| $f_{survival}$ | Free neutron survival fraction across weak freeze-out to BBN ($\approx 0.6461$) | [§19.4.5.1](/monograph/output/nucleosynthesis/19.4/#19.4.5.1) |
| $z_*$ | Last Scattering Surface photon decoupling redshift ($\approx 1090$) | [§20.1.1](/monograph/output/web/20.1/#20.1.1) |
| $\Gamma_{\mathcal{R}}$ | Microscopic photon-plasma local rewrite scattering frequency | [§20.1.2](/monograph/output/web/20.1/#20.1.2) |
| $\mu_\gamma$ | Relativistic photon ensemble chemical potential ($\equiv 0$) | [§20.1.2](/monograph/output/web/20.1/#20.1.2) |
| $T_{\text{rec}}$ | Hydrogen recombination temperature threshold ($\approx 0.30\text{ eV}$) | [§20.1.3](/monograph/output/web/20.1/#20.1.3) |
| $x_e$ | Fractional free electron ionization abundance ($n_e / n_H$) | [§20.1.3](/monograph/output/web/20.1/#20.1.3) |
| $\alpha_B$ | Case-B hydrogen recombination rate coefficient | [§20.1.3.1](/monograph/output/web/20.1/#20.1.3.1) |
| $z_{\text{rec}}$ | Peak hydrogen recombination redshift ($= 1275.45$) | [§20.1.3.1](/monograph/output/web/20.1/#20.1.3.1) |
| $\Phi_c(x)$ | Discrete gravitational potential sourced by 3-cycle overdensity | [§20.1.4](/monograph/output/web/20.1/#20.1.4) |
| $\frac{\delta T}{T}$ | Sachs-Wolfe gravitational potential temperature anisotropy ($\frac{1}{3}\Phi_c/c^2$) | [§20.1.4](/monograph/output/web/20.1/#20.1.4) |
| $g(z)$ | Photon decoupling visibility function ($\frac{d\tau}{dz}e^{-\tau(z)}$) | [§20.1.5](/monograph/output/web/20.1/#20.1.5) |
| $\tau(z)$ | Thomson scattering optical depth from observer to redshift $z$ | [§20.1.5](/monograph/output/web/20.1/#20.1.5) |
| $C_\ell$ | CMB angular power spectrum multipole expansion coefficients | [§20.2.1](/monograph/output/web/20.2/#20.2.1) |
| $\ell_*$ | Fundamental acoustic multipole spacing ($= 302.28$) | [§20.2.1](/monograph/output/web/20.2/#20.2.1) |
| $c_s(\eta)$ | Relativistic baryon-photon plasma adiabatic sound speed | [§20.2.2](/monograph/output/web/20.2/#20.2.2) |
| $r_s(z_*)$ | Comoving sound horizon scale at photon decoupling ($= 144.42 \pm 0.26\text{ Mpc}$) | [§20.2.3](/monograph/output/web/20.2/#20.2.3) |
| $\Omega_\Lambda$ | Dark energy cosmological constant density parameter | [§20.2.3.1](/monograph/output/web/20.2/#20.2.3.1) |
| $\Omega_m$ | Total non-relativistic matter cosmic density parameter | [§20.2.3.1](/monograph/output/web/20.2/#20.2.3.1) |
| $\theta_*$ | Angular scale subtended by sound horizon at decoupling ($\approx 0.5955^\circ$) | [§20.2.4](/monograph/output/web/20.2/#20.2.4) |
| $k_D$ | Silk photon diffusion damping wavenumber ($\approx 0.1007\text{ Mpc}^{-1}$) | [§20.2.5](/monograph/output/web/20.2/#20.2.5) |
| $T(k)$ | Linear matter density transfer function | [§20.3.1](/monograph/output/web/20.3/#20.3.1) |
| $M_J$ | Baryonic Jeans gravitational collapse mass threshold | [§20.3.4](/monograph/output/web/20.3/#20.3.4) |
| $\mathcal{D}_{ij}(\mathbf{q})$ | Discrete Zel'dovich tidal deformation tensor ($\partial^2\Phi_0/\partial q_i\partial q_j$) | [§20.4.1](/monograph/output/web/20.4/#20.4.1) |
| $\lambda_1 > \lambda_2 > \lambda_3$ | Ordered tidal deformation tensor principal eigenvalues | [§20.4.4](/monograph/output/web/20.4/#20.4.4) |
| $\mathcal{Q}_{\mathcal{D}}$ | Buchert cosmic void-wall kinematic backreaction invariant | [§20.5.1](/monograph/output/web/20.5/#20.5.1) |
| $P(k, z)$ | Evolved linear matter power spectrum at redshift $z$ | [§20.6.1](/monograph/output/web/20.6/#20.6.1) |
| $r_{\text{BAO}}$ | Baryon Acoustic Oscillation standard ruler scale ($101.72 \pm 0.30 h^{-1}\text{ Mpc}$) | [§20.6.3](/monograph/output/web/20.6/#20.6.3) |
| $\sigma_8$ | Linear matter fluctuation amplitude within $8 h^{-1}\text{ Mpc}$ spheres ($= 0.811$) | [§20.6.3.1](/monograph/output/web/20.6/#20.6.3.1) |
| $\Omega_{DM}/\Omega_B$ | Dark-to-baryonic cosmic mass density ratio ($\approx 5.36$) | [§21.1](/monograph/output/relics/21.1/#21.1) |
| $n_{B_4}/n_B$ | Primordial freeze-out 4-strand defect-to-baryon number ratio ($1.000$) | [§21.1.1](/monograph/output/relics/21.1/#21.1.1) |
| $\Omega_{\text{DM}}$ | Cold dark matter cosmic density parameter | [§21.1.1](/monograph/output/relics/21.1/#21.1.1) |
| $B_4$ | Four-strand braid group topological dark relic sector | [§21.1.2](/monograph/output/relics/21.1/#21.1.2) |
| $\beta_4$ | Gauge-sterile 4-strand topological dark matter braid defect | [§21.1.2](/monograph/output/relics/21.1/#21.1.2) |
| $H_1(G \setminus K, \mathbb{Z})$ | First graph complement homology group protecting 4-strand relic stability | [§21.1.2.1](/monograph/output/relics/21.1/#21.1.2.1) |
| $\hat{T}^a$ | Standard Model gauge generator annihilating sterile 4-strand relic states | [§21.1.3](/monograph/output/relics/21.1/#21.1.3) |
| $m_{B_4}$ | Ground-state rest mass of 4-strand dark relic ($= 5.0265\text{ GeV}$) | [§21.1.4](/monograph/output/relics/21.1/#21.1.4) |
| $\kappa_H$ | Hadronic / crystallization scale mass quantum ($\approx 314.159\text{ MeV}$) | [§21.1.4](/monograph/output/relics/21.1/#21.1.4) |
| $C[\beta_4]$ | Crossing complexity of minimal 4-strand defect ($=16$) | [§21.1.4](/monograph/output/relics/21.1/#21.1.4) |
| $n_{B_4}$ | Volumetric number density of 4-strand dark relics | [§21.1.5](/monograph/output/relics/21.1/#21.1.5) |
| $\xi(t_{\text{cryst}})$ | Kibble-Zurek topological correlation length at crystallization freeze-out | [§21.1.5](/monograph/output/relics/21.1/#21.1.5) |
| $\rho_{vac}$ | Holographic vacuum energy density ($\approx 10^{-122} \rho_{Pl}$) | [§21.2.1](/monograph/output/relics/21.2/#21.2.1) |
| $P_{vac}$ | Master Equation vacuum negative isotropic pressure ($-\rho_{vac} c^2$) | [§21.2.1](/monograph/output/relics/21.2/#21.2.1) |
| $w$ | Dark energy equation of state parameter ($= -1.000$) | [§21.2.1](/monograph/output/relics/21.2/#21.2.1) |
| $L_{IR}$ | Cosmological holographic infrared horizon radius ($c H_0^{-1}$) | [§21.2.1](/monograph/output/relics/21.2/#21.2.1) |
| $J_+$ | Equilibrium unpinned 3-cycle creation current density ($\approx 0.0256\text{ cycles/tick/node}$) | [§21.2.2](/monograph/output/relics/21.2/#21.2.2) |
| $\sigma_{\text{geom}}$ | Atmospheric hadronic-scale geometric contact cross section ($\approx 30\text{ mb}$) | [§21.3.1](/monograph/output/relics/21.3/#21.3.1) |
| $\lambda_{\text{CMB}}$ | Relic mean free path through CMB photon bath ($\to \infty$) | [§21.3.1](/monograph/output/relics/21.3/#21.3.1) |
| $\sigma_{\text{SI}}$ | Spin-independent dark matter-nucleon scattering cross section | [§21.3.6.2](/monograph/output/relics/21.3/#21.3.6.2) |
| $t_{\text{sat}}$ | Master Equation attractor saturation timescale ($\approx 13.8\text{ Gyr}$) | [§21.4.3](/monograph/output/relics/21.4/#21.4.3) |
| $\Delta \ln a$ | Cosmic coincidence window expansion duration ($= 1.535$ $e$-folds) | [§21.4.4](/monograph/output/relics/21.4/#21.4.4) |
| $\mathcal{C}_{\text{core}}$ | Saturated graph core induced subgraph at extreme compression | [§22.1.1](/monograph/output/extremes/22.1/#22.1.1) |
| $\rho_{\text{crit}}$ | Critical incompressible 3-cycle packing density ($1/(6\mu_0) \approx 0.4178$) | [§22.1.1](/monograph/output/extremes/22.1/#22.1.1) |
| $V_{\text{core}}$ | Asymptotic saturated core spatial volume lower bound | [§22.1.2](/monograph/output/extremes/22.1/#22.1.2) |
| $P_{\text{acc}}(v)$ | Steric exponentially suppressed rewrite acceptance probability | [§22.1.3](/monograph/output/extremes/22.1/#22.1.3) |
| $R(v)$ | Bounded discrete scalar curvature ($R(v) \le 6/\ell_0^2$) | [§22.1.6](/monograph/output/extremes/22.1/#22.1.6) |
| $N(r)$ | Emergent gravitational lapse function in regular black hole core | [§22.1.7](/monograph/output/extremes/22.1/#22.1.7) |
| $R_{\text{core}}$ | Minimum quantum core radius of non-singular regular black holes | [§22.1.8.1](/monograph/output/extremes/22.1/#22.1.8.1) |
| $\mathcal{H}_{\text{desync}}$ | Causal desynchronization horizon boundary ($N(x)=0$) | [§22.2.1](/monograph/output/extremes/22.2/#22.2.1) |
| $S(\mathcal{H})$ | Horizon Bekenstein-Hawking boundary graph entropy ($A(\mathcal{H})/(4\ell_0^2)$) | [§22.2.2](/monograph/output/extremes/22.2/#22.2.2) |
| $\Delta\tau_{\text{cycle}}(r)$ | Proper-time error-correction syndrome extraction latency | [§22.2.4](/monograph/output/extremes/22.2/#22.2.4) |
| $\hat{\mathcal{E}}_{\text{Hawking}}$ | Boundary swap Hawking evaporation unitary transition operator | [§22.3.1](/monograph/output/extremes/22.3/#22.3.1) |
| $t_{\text{Page}}$ | Unitary quantum island entanglement turnover Page time ($\approx 0.5679 t_{\text{evap}}$) | [§22.3.2](/monograph/output/extremes/22.3/#22.3.2) |
| $\Gamma_{\text{emit}}(\omega)$ | Discrete path-sum Hawking instanton emission rate | [§22.3.3](/monograph/output/extremes/22.3/#22.3.3) |
| $\mathcal{M}_{\text{deg}}$ | Degenerate tripartite braid media codespace lattice | [§22.4.1](/monograph/output/extremes/22.4/#22.4.1) |
| $M_{\text{TOV}}$ | Relativistic tripartite maximum neutron star mass threshold ($\approx 2.14 M_\odot$) | [§22.4.2](/monograph/output/extremes/22.4/#22.4.2) |
| $P_{\text{deg}}$ | Relativistic fermionic braid degeneracy pressure | [§22.4.3](/monograph/output/extremes/22.4/#22.4.3) |
| $\Psi_{\text{cond}}$ | Macroscopic Cooper braid stabilizer condensate state | [§22.5.1](/monograph/output/extremes/22.5/#22.5.1) |
| $\rho_{\text{DC}}$ | Macroscopic DC electrical resistivity ($= 0$) | [§22.5.2](/monograph/output/extremes/22.5/#22.5.2) |
| $p_{\text{th}}$ | 3D stabilizer percolation fault-tolerance threshold ($\approx 0.104$) | [§22.5.5](/monograph/output/extremes/22.5/#22.5.5) |
| $\mathcal{G}_{\text{SC}}$ | Superconducting graph discrete $U(1)$ gauge invariance group | [§22.6.1](/monograph/output/extremes/22.6/#22.6.1) |
| $\lambda_L$ | London magnetic screening penetration depth ($\approx 21.69\text{ nm}$) | [§22.6.2](/monograph/output/extremes/22.6/#22.6.2) |
| $\Phi_0$ | Fundamental homological magnetic fluxoid quantum ($h/(2e)$) | [§22.6.5](/monograph/output/extremes/22.6/#22.6.5) |
| $\hat{H}_{\text{Ryd}}$ | Driven-dissipative Rydberg blockade Hamiltonian | [§23.1.1](/monograph/conclusion/universality/23.1/#23.1.1) |
| $R_b$ | Rydberg blockade exclusion radius | [§23.1.1](/monograph/conclusion/universality/23.1/#23.1.1) |
| $R_{\text{fac}}$ | Rydberg facilitation resonance radius | [§23.1.1](/monograph/conclusion/universality/23.1/#23.1.1) |
| $\rho_{\text{Ryd}}^*$ | Synthetic quasi-stationary vacuum density ($\approx 0.037061$) | [§23.1.2](/monograph/conclusion/universality/23.1/#23.1.2) |
| $S_v, S_p$ | Trivalent stabilizer vertex divergence and plaquette flux checks | [§23.2.1](/monograph/conclusion/universality/23.2/#23.2.1) |
| $\hat{U}_{\text{synd}}$ | Transpiled trivalent stabilizer syndrome extraction operator | [§23.2.1](/monograph/conclusion/universality/23.2/#23.2.1) |
| $\Delta t_{\text{circ}}$ | Minimal trivalent syndrome extraction circuit depth ($4\tau_{\text{gate}}$) | [§23.2.1](/monograph/conclusion/universality/23.2/#23.2.1) |
| $\epsilon_L$ | Logical qubit error rate per syndrome extraction cycle | [§23.2.2](/monograph/conclusion/universality/23.2/#23.2.2) |
| $\hat{\Phi}(L, t)$ | Discrete metric optical phase shift operator | [§23.3.1](/monograph/conclusion/universality/23.3/#23.3.1) |
| $S_h(f)$ | Holographic strain cross-power spectral density | [§23.3.1](/monograph/conclusion/universality/23.3/#23.3.1) |
| $\Diamond_x$ | Spacetime causal diamond of cavity optical path | [§23.3.3](/monograph/conclusion/universality/23.3/#23.3.3) |
| $\lvert \Psi_{\text{bif}} \rangle$ | Geodesically bifurcated center-of-mass spatial superposition | [§23.4.1](/monograph/conclusion/universality/23.4/#23.4.1) |
| $\mathcal{F}_{\text{graph}}$ | Inner product overlap of disjointly deformed graph states | [§23.4.1](/monograph/conclusion/universality/23.4/#23.4.1) |
| $\Gamma_{\text{dec}}$ | Discrete lapse desynchronization decoherence rate | [§23.4.2](/monograph/conclusion/universality/23.4/#23.4.2) |
| $E_\Delta$ | Relational gravitational self-energy difference | [§23.4.3](/monograph/conclusion/universality/23.4/#23.4.3) |
| $\mathcal{H}_{\text{phys}}$ | Gauge-invariant physical state space of ribbon networks | [§24.1.1](/monograph/conclusion/derivations/24.1/#24.1.1) |
| $\hat{P}_v$ | Local Haar compact Lie group averaging projector | [§24.1.2](/monograph/conclusion/derivations/24.1/#24.1.2) |
| $\mathcal{P}_{\text{gauge}}$ | Global compact Lie group averaging projector | [§24.1.3](/monograph/conclusion/derivations/24.1/#24.1.3) |
| $\hat{\mathbf{E}}_e^2$ | Non-Abelian electric Casimir operator | [§24.1.4](/monograph/conclusion/derivations/24.1/#24.1.4) |
| $\lvert \Omega \rangle$ | Non-degenerate gauge-invariant vacuum state | [§24.1.5](/monograph/conclusion/derivations/24.1/#24.1.5) |
| $\Delta_{\text{YM}}$ | Non-perturbative Yang-Mills topological mass gap | [§24.2.1](/monograph/conclusion/derivations/24.2/#24.2.1) |
| $C(K)$ | Knot minimal crossing number invariant | [§24.2.2](/monograph/conclusion/derivations/24.2/#24.2.2) |
| $\mathcal{E}(c)$ | Minimal elastic Casimir deformation energy bound ($\ge \kappa\hbar c/\ell_0$) | [§24.2.3](/monograph/conclusion/derivations/24.2/#24.2.3) |
| $\kappa_{\text{eff}}$ | Effective multi-crossing ribbon Casimir modulus | [§24.2.4](/monograph/conclusion/derivations/24.2/#24.2.4) |
| $\Delta_{\text{pl}}$ | Planar plaquette flux spectral gap | [§24.2.5](/monograph/conclusion/derivations/24.2/#24.2.5) |
| $\Lambda_{\text{YM}}$ | Dynamically transmuted non-perturbative hadronic scale | [§24.3.1](/monograph/conclusion/derivations/24.3/#24.3.1) |
| $\mathcal{D}_b$ | Real-space causal poset block-decimation operator | [§24.3.2](/monograph/conclusion/derivations/24.3/#24.3.2) |
| $a_r(\beta)$ | Normalized character expansion ratio | [§24.3.3](/monograph/conclusion/derivations/24.3/#24.3.3) |
| $\beta_0$ | One-loop non-Abelian Callan-Symanzik beta function coefficient | [§24.3.4](/monograph/conclusion/derivations/24.3/#24.3.4) |
| $\mathcal{W}(R, T)$ | Rectangular non-Abelian Wilson loop operator | [§24.4.1](/monograph/conclusion/derivations/24.4/#24.4.1) |
| $\sigma_0$ | Bare lattice quark confinement string tension | [§24.4.2](/monograph/conclusion/derivations/24.4/#24.4.2) |
| $\sigma_{\text{phys}}$ | Renormalized physical quark confinement string tension | [§24.4.4](/monograph/conclusion/derivations/24.4/#24.4.4) |
| $\hat{R}_{\text{snap}}$ | Dynamical ribbon bisection string-breaking rewrite operator | [§24.4.5](/monograph/conclusion/derivations/24.4/#24.4.5) |
| $R_c$ | Meson pair crossover saturation distance ($\approx 1.2\text{ fm}$) | [§24.4.6](/monograph/conclusion/derivations/24.4/#24.4.6) |
| $\mathcal{A}(\Sigma_+)$ | Causal poset antichain observable algebra | [§24.5.2](/monograph/conclusion/derivations/24.5/#24.5.2) |
| $\Theta$ | Causal poset wedge reflection time-involution operator | [§24.5.3](/monograph/conclusion/derivations/24.5/#24.5.3) |
| $\hat{T}$ | Discrete causal poset transfer matrix operator | [§24.5.4](/monograph/conclusion/derivations/24.5/#24.5.4) |
| $R_{\text{gap}}$ | Dimensionless gap-to-string tension scaling ratio ($3\sqrt{\kappa}$) | [§24.6.1](/monograph/conclusion/derivations/24.6/#24.6.1) |
| $\mathcal{G}$ | Universal relational causal graph substrate | [§25.1.1](/monograph/conclusion/synthesis/25.1/#25.1.1) |
| $\operatorname{Aut}(\mathcal{G})$ | Automorphism group of the relational causal network | [§25.1.2](/monograph/conclusion/synthesis/25.1/#25.1.2) |
| $\hat{P}_{\mathcal{S}}$ | Comonadic stabilizer projection operator | [§25.1.3](/monograph/conclusion/synthesis/25.1/#25.1.3) |
| $\mathcal{H}_{\text{univ}}$ | Universal state space of the causal network | [§25.1.3](/monograph/conclusion/synthesis/25.1/#25.1.3) |
| $\Delta S_{\text{rel}}$ | Relational entropy generated by discrete lapse desynchronization | [§25.1.4](/monograph/conclusion/synthesis/25.1/#25.1.4) |
| $b_1(\mathcal{G})$ | First Betti number of causal graph cycle homology | [§25.1.5](/monograph/conclusion/synthesis/25.1/#25.1.5) |
| $\hat{\mathcal{I}}$ | Global cycle-inversion duality operator | [§25.1.5](/monograph/conclusion/synthesis/25.1/#25.1.5) |
| $R_{\min}$ | Minimum spatial scale under cycle-basis inversion ($\approx \ell_0$) | [§25.1.5](/monograph/conclusion/synthesis/25.1/#25.1.5) |
| $\Sigma_{\text{QES}}$ | Cosmological quantum extremal surface | [§25.1.5](/monograph/conclusion/synthesis/25.1/#25.1.5) |
| $S_{\text{vac}}$ | Ground-state vacuum code entropy per erased link ($=\ln 2$) | [§25.1.5](/monograph/conclusion/synthesis/25.1/#25.1.5) |
| $C_{\mu\nu\rho\sigma}$ | Conformal Weyl curvature tensor | [§25.1.5](/monograph/conclusion/synthesis/25.1/#25.1.5) |
| $T^\mu_\mu$ | Trace of the energy-momentum tensor in conformal epoch | [§25.1.5](/monograph/conclusion/synthesis/25.1/#25.1.5) |
| $p_{\text{eff}}$ | Effective error rate per graph rewrite step | [§25.2.2](/monograph/conclusion/synthesis/25.2/#25.2.2) |
| $\mathcal{O}$ | Embedded localized braided observer subsystem | [§25.3](/monograph/conclusion/synthesis/25.3/#25.3) |
| $\hat{\mathcal{W}}_{\text{loop}}$ | Self-observing participatory cosmic closure operator | [§25.3](/monograph/conclusion/synthesis/25.3/#25.3) |
