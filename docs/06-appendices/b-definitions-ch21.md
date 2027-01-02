---
title: "Appendix B: Master List of Definitions & Theorems - Chapter 21"
sidebar_class_name: "theme-doc-sidebar-item-hidden"
---

This appendix serves as a centralized, rigorous catalog of the foundational mathematical postulates, definitions, axioms, lemmas, and theorems introduced in Chapter 21 of the Quantum Braid Dynamics (QBD) monograph.

---

### 21.1.1 Theorem: Relic Abundance Scaling {#21.1.1}

:::info[**Cold Relic Density from a Conserved Excess and Surviving Pairs via Hadronic Crossing Mass**]
:::

Let the cold dark inventory consist of equal-mass relics and anti-relics represented by the reduced alternating four-strand closure $D_4 = \widehat{\beta^4}$ ($\beta = \sigma_1\sigma_2^{-1}\sigma_3\sigma_2^{-1} \in B_4$) and its inverse, with gauge generators supported on the three-strand sector ($T = P_3 T P_3$) and crossing cost anchored to the hadronic unit $\kappa_B = m_p/3 = 312.757\,\mathrm{MeV}$ ($m_p = 0.938272\,\mathrm{GeV}$). Assume formation supplies a positive conserved excess $A = Y_+ - Y_-$ obeying the asymmetric pair freeze-out equation with final baryon yield $Y_B > 0$ and late minority yield $y_\infty = Y_-(\infty)$; then the cold dark-to-baryonic density ratio $R = \Omega_c/\Omega_b$ and its relative tolerance $\delta > 0$ about the excess-only ratio $R_A$ satisfy

$$
\begin{aligned}
R = \frac{\Omega_c}{\Omega_b}
&= \frac{m_{B_4}}{m_p}\frac{A + 2y_\infty}{Y_B}
= R_A\left(1 + \frac{2y_\infty}{A}\right),
\qquad R_A = \frac{16}{3}\frac{A}{Y_B},\\
\frac{|R - R_A|}{R_A} \le \delta
&\quad\Longleftrightarrow\quad 2y_\infty \le \delta A.
\end{aligned}
$$

**In Plain English:**  
Section 21.1.1 formalizes the properties of the QBD theorem regarding relic abundance scaling.

---

### 21.1.2 Lemma: Braid Strand Non-Reduction Obstruction {#21.1.2}

:::info[**Exact Alternating Crossings and Tripartite-Core Selection of the Four-Period Braid via Sublink Additivity**]
:::

Let $\beta = \sigma_1\sigma_2^{-1}\sigma_3\sigma_2^{-1} \in B_4$ and let $D_k = \widehat{\beta^k}$ be the standard downward closure for integers $k \ge 1$. Then every $k \ge 2$ yields a reduced alternating diagram with exact minimal crossing number $c(D_k) = 4k$, and deleting the fixed unknotted strand $C_A = \{3\}$ exposes the interior three-strand core $C_B(k) = \widehat{(\sigma_1\sigma_2)^k}$ with $\gcd(k, 3)$ components and $\operatorname{lk}(3, C_B) = -k$, uniquely selecting $k = 4$ as the minimal prime non-abelian tripartite core $T(3,4) = 8_{19}$ with certified braid index $\operatorname{br}(D_4) = 4$.

**In Plain English:**  
Section 21.1.2 formalizes the properties of the QBD lemma regarding braid strand non-reduction obstruction.

---

### 21.1.2.1 Proof: Braid Strand Non-Reduction Obstruction {#21.1.2.1}

:::tip[**Exact Crossing Minimality and Four-Strand Selection by Reduced Alternation and Sublink Core Additivity**]
:::

**I. Alternation and Reduced Crossing Minimality**

Track the original strand labels through one block $\beta = \sigma_1\sigma_2^{-1}\sigma_3\sigma_2^{-1}$:

$$
1234 \xrightarrow{\sigma_1} 2134
\xrightarrow{\sigma_2^{-1}} 2314
\xrightarrow{\sigma_3} 2341
\xrightarrow{\sigma_2^{-1}} 2431.
$$

The permutation fixes strand $3$ and cycles $(1\,2\,4)$. At gaps $1$ and $3$ the positive crossing carries the left (odd) incoming position over the right (even) incoming position; at gap $2$ the negative crossing carries the right (odd) incoming position over the left (even) incoming position. Every crossing therefore sends an odd position over an even position and switches position parity, while closure arcs preserve position parity. Hence $D_k$ is strictly alternating along every component.

Following each fixed position $j \in \{1,2,3,4\}$ yields four position cycles $P_1, \ldots, P_4$ with vertex counts $(k, 3k, 3k, k)$ and adjacent overlaps $(k, 2k, k)$. For every $k \ge 2$, each position meets at least two vertices (ruling out loop edges), and deleting any single crossing leaves every adjacent pair sharing at least $k - 1 \ge 1$ vertices so the projection graph stays connected (ruling out nugatory crossings). By the Kauffman-Murasugi-Thistlethwaite theorem for reduced alternating links <Cite id="A.132" label="(Murasugi, 1987)" />, every $k \ge 2$ attains exact minimal crossing number $c(D_k) = 4k$, whereas $k = 1$ destabilizes to the Hopf link with $\operatorname{br}(D_1) = 2$ and $c(D_1) = 2$.

**II. Interior Three-Strand Core Extraction**

Since strand $3$ returns to position $3$ after every block, $C_A = \{3\}$ forms an unknotted component with $\operatorname{br}(C_A) = 1$. Deleting every crossing incident to strand $3$ from $\beta = \sigma_1\sigma_2^{-1}\sigma_3\sigma_2^{-1}$ removes both $\sigma_2^{-1}$ crossings (which involve strand $3$ in positions $2,3$) and retains $\sigma_1$ (crossing strands $1,2$ in positions $1,2$) and $\sigma_3$ (crossing strands $1,4$ in positions $3,4$, which become adjacent positions $2,3$ once strand $3$ is deleted). Every block therefore projects onto the positive three-strand word $\sigma_1\sigma_2 \in B_3$, giving the exact interior core

$$
C_B(k) = \widehat{(\sigma_1\sigma_2)^k}, \qquad \operatorname{lk}(3, C_B(k)) = -k.
$$

Because $\sigma_1\sigma_2$ induces the three-cycle $(1\,2\,3)$, the core $C_B(k)$ has $\gcd(k, 3)$ components and realizes the $(3, k)$ torus link $T(3, k)$. Inspecting the sequence $k = 1, 2, 3, 4$ isolates $k = 4$ uniquely:

$$
\begin{array}{c|c|c|c|c}
k & c(D_k) & \operatorname{lk}(3, C_B) & C_B(k) = T(3,k) & \text{Structural Classification} \\\hline
1 & 2 & -1 & \text{unknot } (\operatorname{br}=1) & \text{trivial core} \\
2 & 8 & -2 & \text{trefoil } T(2,3) \; (\operatorname{br}=2) & \text{abelian } 2\text{-strand core} \\
3 & 12 & -3 & 3\text{-component } T(3,3) & \text{reducible multi-component link} \\
4 & 16 & -4 & \text{prime knot } T(3,4) = 8_{19} \; (\operatorname{br}=3) & \text{minimal prime tripartite core}
\end{array}
$$

**III. Disjoint-Strand Additivity and Selection of $D_4$**

The $k = 1$ core is trivial and destabilizes (**Exclusion of Single-Ribbon (n=1)** <Ref id="6.2.4" label="§6.2.4" />). The $k = 2$ core $T(3,2) = T(2,3)$ is the trefoil knot, which reduces to an abelian two-strand presentation and is excluded as a non-abelian particle core (**Exclusion of Two-Ribbon (n=2)** <Ref id="6.2.5" label="§6.2.5" />). The $k = 3$ core splits into three linked unknots ($\gcd(3,3) = 3$). At $k = 4$, $\gcd(4,3) = 1$, so $C_B(4) = T(3,4) = 8_{19}$ is a prime single-component torus knot with exact braid index $\operatorname{br}(T(3,4)) = \min(3,4) = 3$, realizing the minimal prime non-abelian tripartite core (**Tripartite Braid Theorem** <Ref id="6.2.2" label="§6.2.2" />).

Because $C_A$ and $C_B(4)$ are disjoint sublinks of $D_4$, any closed-braid presentation of $D_4$ restricts to disjoint closed-braid presentations of $C_A$ and $C_B(4)$ simultaneously. Disjoint-strand additivity therefore yields the direct lower bound

$$
\operatorname{br}(D_4) \ge \operatorname{br}(C_A) + \operatorname{br}(C_B(4)) = 1 + 3 = 4,
$$

while the explicit presentation $\beta^4 \in B_4$ achieves $\operatorname{br}(D_4) \le 4$. Thus $\operatorname{br}(D_4) = 4$ and $c(D_4) = 16$ hold unconditionally without appealing to HOMFLY polynomials, and any finite sequence of isolated closure-preserving moves preserves $\operatorname{br}(D_4) = 4$, $c(D_4) = 16$, and $\operatorname{lk}(D_4) = -4$.

Q.E.D.

**In Plain English:**  
Section 21.1.2.1 formalizes the properties of the QBD proof regarding braid strand non-reduction obstruction.

---

### 21.1.3 Lemma: Gauge Generator Action on the Relic Sector {#21.1.3}

:::info[**Gauge Neutrality by Support on the Three-Strand Sector**]
:::

Let $P_3, P_4$ be orthogonal sector projections with $P_3 P_4 = 0$ and suppose each physical Standard Model generator satisfies $T = P_3 T P_3$ on a common invariant domain preserved by the projections. Then $T$ annihilates the four-strand sector and its diagonal and transition blocks involving that sector vanish identically.

**In Plain English:**  
Section 21.1.3 formalizes the properties of the QBD lemma regarding gauge generator action on the relic sector.

---

### 21.1.3.1 Proof: Gauge Generator Action on the Relic Sector {#21.1.3.1}

:::tip[**Vanishing of Generator Matrix Elements from the Support Identity**]
:::

**I. Right and Left Actions**

Taking the adjoint of $P_3 P_4 = 0$ gives $P_4 P_3 = 0$. Associativity immediately yields both right and left annihilation:

$$
T P_4 = P_3 T (P_3 P_4) = P_3 T 0 = 0, \qquad
P_4 T = (P_4 P_3) T P_3 = 0.
$$

For any state $\psi_4 = P_4\psi_4$ in the four-strand sector, $T\psi_4 = (TP_4)\psi_4 = 0$.

**II. Diagonal and Cross-Sector Blocks**

Multiplying by $P_3$ or $P_4$ establishes that all three operator blocks touching $\mathcal{H}_4$ vanish identically:

$$
P_4 T P_4 = P_4(TP_4) = 0, \qquad
P_3 T P_4 = P_3(TP_4) = 0, \qquad
P_4 T P_3 = (P_4 T) P_3 = 0.
$$

Hence every matrix element $\langle \psi_i, T\psi_4 \rangle = \langle \psi_i, P_i T P_4 \psi_4 \rangle$ vanishes for $i \in \{3, 4\}$, and every linear combination of Standard Model gauge generators annihilates $\mathcal{H}_4$ (**Tripartite Basis** <Ref id="8.3.1" label="§8.3.1" />).

**III. Necessity of the Support Identity**

Orthogonality alone does not force vanishing action. On $\mathcal{H}_3 \oplus \mathcal{H}_4$, the block operator $\operatorname{diag}(0, I)$ acts as the identity on $\mathcal{H}_4$; on two one-dimensional sectors with basis $e_3, e_4$, the traceless diagonal operator $D = \operatorname{diag}(1, -1)$ has $D e_4 = -e_4$, and the Hermitian exchange operator $U = \left(\begin{smallmatrix} 0 & 1 \\ 1 & 0 \end{smallmatrix}\right)$ has $P_4 U P_4 = 0$ yet drives $U e_4 = e_3$. Gauge sterility of $D_4$ therefore rests specifically on confinement of the Standard Model Lie algebra to the three-strand representation space (**Braid Strand Non-Reduction Obstruction** <Ref id="21.1.2" label="§21.1.2" />).

Q.E.D.

**In Plain English:**  
Section 21.1.3.1 formalizes the properties of the QBD proof regarding gauge generator action on the relic sector.

---

### 21.1.4 Lemma: 4-Strand Topological Mass Functional {#21.1.4}

:::info[**Relic Mass and Proton Ratio from Exact Crossing Count via the Hadronic Crossing Unit**]
:::

Let $D_4 = \widehat{\beta^4}$ be the uniquely selected four-strand dark relic with minimal crossing number $c(D_4) = 16$, zero writhe $w(\beta^4) = 0$, and zero parallel ribbon sharing, and anchor its per-crossing energy cost to the hadronic crossing unit $\kappa_B = m_p/3 = 312.757\,\mathrm{MeV}$ ($m_p = 0.938272\,\mathrm{GeV}$). Then the relic rest mass and dark-to-proton mass ratio satisfy

$$
m_{B_4} = 16\kappa_B = \frac{16}{3}m_p = 5.004118\,\mathrm{GeV}, \qquad
\frac{m_{B_4}}{m_p} = \frac{16}{3} \approx 5.333333.
$$

**In Plain English:**  
Section 21.1.4 formalizes the properties of the QBD lemma regarding 4-strand topological mass functional.

---

### 21.1.4.1 Proof: 4-Strand Topological Mass Functional {#21.1.4.1}

:::tip[**Evaluation of the Four-Period Mass by Crossing Minimization and Hadronic Unit Scaling**]
:::

**I. Zero Writhe and Crossing Count**

Each repeating block $\beta = \sigma_1\sigma_2^{-1}\sigma_3\sigma_2^{-1}$ contains two positive and two negative crossings, so $w(\beta) = 1 - 1 + 1 - 1 = 0$ and $w(\beta^4) = 0$. The reduced alternating proof establishes exact minimal crossing count $C = c(D_4) = 16$ (**Braid Strand Non-Reduction Obstruction** <Ref id="21.1.2" label="§21.1.2" />). With zero parallel ribbon sharing ($|L_{ij}|_\parallel = 0$), the crossing functional evaluates directly to

$$
C + k_w w^2 - k_{\mathrm{share}}|L_{ij}|_\parallel = 16 + k_w(0)^2 - k_{\mathrm{share}}(0) = 16.
$$

**II. Hadronic Crossing Unit and Planck Comparison**

The three-strand proton carries three minimal valence crossings at total rest energy $m_p = 0.938272088\,\mathrm{GeV}$, defining the hadronic crossing unit $\kappa_B = m_p/3 \approx 312.757363\,\mathrm{MeV}$. Evaluating the **16** minimal crossings of $D_4$ at $\kappa_B$ replaces the phenomenological $100\pi\,\mathrm{MeV}$ constant with an exact rational ratio:

$$
m_{B_4} = 16\kappa_B = \frac{16}{3}m_p \approx 5.004118\,\mathrm{GeV}, \qquad
\frac{m_{B_4}}{m_p} = \frac{16}{3} = 5.333333.
$$

Comparing against the Planck 2018 cosmological density ratio $\Omega_c/\Omega_b = 0.1200/0.02237 = 5.3643 \pm 0.0646$ yields a deviation of $-0.58\%$ ($-0.48\sigma$).

**III. Physical Mass-Scale Bridge**

Because $D_4$ is $SU(3)_c$-sterile (**Gauge Generator Action on the Relic Sector** <Ref id="21.1.3" label="§21.1.3" />), its crossings do not couple to ordinary QCD gluons. Anchoring $m_{B_4}$ to $\kappa_B = m_p/3$ therefore corresponds physically to either an intrinsic four-strand dark confinement tension matching the hadronic string scale ($\sigma_4 \approx \sigma_{\mathrm{QCD}}$) or a high internal cycle torsion count $N_3 = m_{B_4}/\kappa_m \approx 29{,}380$ at the bare single-ribbon scale $\kappa_m = 0.17033\,\mathrm{MeV}$ (**Topological Mass Functional** <Ref id="7.4.2" label="§7.4.2" />).

Q.E.D.

**In Plain English:**  
Section 21.1.4.1 formalizes the properties of the QBD proof regarding 4-strand topological mass functional.

---

### 21.1.5 Lemma: Extended Sphaleron Equilibrium and Portal Bounds {#21.1.5}

:::info[**Chemical Equilibration Ratios for Minimal Gauge-Singlet Portals via Rank-Five Sphaleron Balance**]
:::

Let the high-temperature Standard Model plasma ($N_f = 3$, $N_H = 1$) satisfy Yukawa equilibrium, electroweak sphaleron balance ($3\mu_Q + \mu_L = 0$), and hypercharge neutrality, augmented by either minimal gauge-singlet dark-sector portal $u_R d_R d_R \leftrightarrow B_4$ or $L H \leftrightarrow \bar B_4$ for a dark sector of $c_4$ Weyl-equivalent degrees of freedom. Then both portals lock the dark chemical potential to $\mu_4 = \frac{33}{7}\mu_Q$ and fix the equilibrium asymmetry ratio to $A/Y_B = \frac{11 c_4}{28}$, yielding $\Omega_c/\Omega_b = \frac{44 c_4}{21}$ at $m_{B_4} = \frac{16}{3}m_p$.

**In Plain English:**  
Section 21.1.5 formalizes the properties of the QBD lemma regarding extended sphaleron equilibrium and portal bounds.

---

### 21.1.5.1 Proof: Extended Sphaleron Equilibrium and Portal Bounds {#21.1.5.1}

:::tip[**Exact Rational Solution via Extended Chemical Equilibrium**]
:::

**I. Standard Model Chemical Equilibrium Backbone**

In the symmetric phase above $T_{\mathrm{EW}}$, fast Standard Model Yukawa interactions enforce $\mu_{u_R} = \mu_Q + \mu_H$, $\mu_{d_R} = \mu_Q - \mu_H$, and $\mu_{e_R} = \mu_L - \mu_H$, while electroweak sphalerons enforce $3\mu_Q + \mu_L = 0$ (**Electroweak Sphaleron Chemical Equilibrium** <Ref id="20.2.4" label="§20.2.4" />). Enforcing vanishing total hypercharge across $N_f = 3$ generations and $N_H = 1$ Higgs doublet gives

$$
3\mu_Q + 6\mu_{u_R} - 3\mu_{d_R} - 3\mu_L - 3\mu_{e_R} + 2\mu_H = 0.
$$

Substituting the Yukawa and sphaleron relations into hypercharge neutrality yields $3\mu_Q + 6(\mu_Q + \mu_H) - 3(\mu_Q - \mu_H) + 9\mu_Q + 3(3\mu_Q + \mu_H) + 2\mu_H = 24\mu_Q + 14\mu_H = 0$, fixing $\mu_H = -\frac{12}{7}\mu_Q$, $\mu_{u_R} = -\frac{5}{7}\mu_Q$, $\mu_{d_R} = \frac{19}{7}\mu_Q$, $\mu_L = -3\mu_Q$, and $\mu_{e_R} = -\frac{9}{7}\mu_Q$. Total baryon and lepton charges per generation factor read $B = 3(2\mu_Q + \mu_{u_R} + \mu_{d_R}) = 12\mu_Q$ and $L = 3(2\mu_L + \mu_{e_R}) = -\frac{153}{7}\mu_Q$, recovering $C_{\mathrm{sph}} = B/(B - L) = 28/79$.

**II. Equivalence of Both Minimal Singlet Portals**

Because $B_4$ is a Standard Model gauge singlet (**Gauge Generator Action on the Relic Sector** <Ref id="21.1.3" label="§21.1.3" />), the lowest-dimension transfer operators coupling it to visible matter are the baryon portal $u_R d_R d_R \leftrightarrow B_4$ and the lepton portal $L H \leftrightarrow \bar B_4$. Evaluating both chemical balance conditions on the exact solution above gives the identical dark chemical potential:

$$
\mu_4 = \mu_{u_R} + 2\mu_{d_R} = \left(-\frac{5}{7} + \frac{38}{7}\right)\mu_Q = \frac{33}{7}\mu_Q, \qquad
\mu_4 = -(\mu_L + \mu_H) = -\left(-3 - \frac{12}{7}\right)\mu_Q = \frac{33}{7}\mu_Q.
$$

**III. Asymmetry Ratios and Cogenesis Selection**

For $c_4$ relativistic Weyl-equivalent dark degrees of freedom ($c_4 = 1$ for one Weyl fermion, $c_4 = 2$ for one Dirac fermion or complex scalar, $c_4 = 3$ for three Weyl flavors), the equilibrium dark-to-baryon number ratio and resulting mass density ratio at $m_{B_4}/m_p = 16/3$ (**4-Strand Topological Mass Functional** <Ref id="21.1.4" label="§21.1.4" />) are

$$
\frac{A}{Y_B} = \frac{c_4 \mu_4}{B} = \frac{c_4 (33/7)}{12} = \frac{11 c_4}{28}, \qquad
\frac{\Omega_c}{\Omega_b} = \frac{16}{3}\frac{11 c_4}{28} = \frac{44 c_4}{21}.
$$

Evaluating $c_4 \in \{1, 2, 3\}$ gives $\Omega_c/\Omega_b = 44/21 \approx 2.0952$ ($-60.9\%$ vs. Planck), $88/21 \approx 4.1905$ ($-21.9\%$), and $44/7 \approx 6.2857$ ($+17.2\%$). Every high-temperature thermal portal misses Planck by $17\%$ to $61\%$, whereas out-of-equilibrium cogenesis below $T_{\mathrm{EW}}$ conserving $B - D = 0$ fixes $A/Y_B = 1$ and $\Omega_c/\Omega_b = 16/3 \approx 5.3333$ ($-0.58\%$).

Q.E.D.

**In Plain English:**  
Section 21.1.5.1 formalizes the properties of the QBD proof regarding extended sphaleron equilibrium and portal bounds.

---

### 21.1.6 Lemma: Asymmetric Chiral Parity and Supply Bounds {#21.1.6}

:::info[**Kibble-Zurek Formation Supply and Exact Excess Conservation by Joint Unbraiding**]
:::

Let a linear crystallization quench with $\epsilon = (t - t_c)/\tau_Q$, $\tau = \tau_0|\epsilon|^{-\nu z}$, $\xi = \ell_0|\epsilon|^{-\nu}$, and $(\nu, z) = (1/2, 2)$ produce expected total defect yield $Y_c = \frac{\zeta}{s_c \ell_0^3}(\tau_0/\tau_Q)^{3/4}$, and let subsequent dark-sector kinetics proceed solely through paired cut-and-join unbraiding of $b = \beta^4$ with $b^{-1}$. Then the signed excess $A = Y_+ - Y_-$ is bounded by $|A| \le Y_c$, remains strictly conserved under pair reactions, and satisfies $y_i = 2Y_{\mathrm{eq}}^2/(\sqrt{A^2 + 4Y_{\mathrm{eq}}^2} + A)$ at pair-equilibrium initialization $Y_+ Y_- = Y_{\mathrm{eq}}^2 > 0$.

**In Plain English:**  
Section 21.1.6 formalizes the properties of the QBD lemma regarding asymmetric chiral parity and supply bounds.

---

### 21.1.6.1 Proof: Asymmetric Chiral Parity and Supply Bounds {#21.1.6.1}

:::tip[**Quench Supply and Pair Cancellation by Comoving Balance**]
:::

**I. Kibble-Zurek Supply Bound**

Equating the relaxation time $\tau_0 u^{-\nu z}$ to the remaining quench time $\tau_Q u$ at $u = |\epsilon| > 0$ with $1 + \nu z = 2$ yields $u = (\tau_0/\tau_Q)^{1/2}$ and frozen correlation length $\xi = \ell_0(\tau_Q/\tau_0)^{1/4}$. Weighting each $j$-domain junction by $1/j$ gives mean defect density $n_c = \zeta/\xi^3$ and total yield $Y_c = \frac{\zeta}{s_c \ell_0^3}(\tau_0/\tau_Q)^{3/4}$. Since $Y_{\pm,c} = (Y_c \pm A)/2 \ge 0$, any positive excess requires $Y_c \ge A > 0$ with fractional bias $\alpha = A/Y_c \in (0, 1]$.

**II. Joint Unbraiding and Comoving Conservation**

While isolated closure-preserving moves protect $D_4$ permanently (**Braid Strand Non-Reduction Obstruction** <Ref id="21.1.2" label="§21.1.2" />), pairing a marked word $b = g_1\cdots g_m$ with its exact inverse $b^{-1} = g_m^{-1}\cdots g_1^{-1}$ along a joint cut concatenates matching endpoints inductively: $(bg)(bg)^{-1} = bgg^{-1}b^{-1} = bb^{-1} = 1$, releasing unpinned vacuum cycles. In any comoving cell with conserved entropy $S = sV$, creating $P$ pairs and annihilating $D$ pairs changes both counts identically ($\Delta N_+ = P - D = \Delta N_-$), so

$$
\Delta(Y_+ - Y_-) = \frac{\Delta N_+ - \Delta N_-}{S} = 0.
$$

Under post-electroweak cogenesis conserving $B - D = 0$ (**Extended Sphaleron Equilibrium and Portal Bounds** <Ref id="21.1.5" label="§21.1.5" />), $A$ locks onto the frozen post-sphaleron baryon yield $Y_B \approx 8.693 \times 10^{-11}$ (**Sakharov Compliance** <Ref id="20.2.1" label="§20.2.1" />).

**III. Rationalized Pair-Equilibrium Initialization**

Imposing pair equilibrium $Y_+ Y_- = Y_{\mathrm{eq}}^2 = E^2 > 0$ at $x_i = m_{B_4}/T_i$ with $Y_+ = y_i + A$ gives $y_i^2 + A y_i = E^2$, whose unique positive root rationalizes without cancellation to

$$
y_i = \frac{\sqrt{A^2 + 4E^2} - A}{2} = \frac{2E^2}{\sqrt{A^2 + 4E^2} + A}.
$$

Q.E.D.

**In Plain English:**  
Section 21.1.6.1 formalizes the properties of the QBD proof regarding asymmetric chiral parity and supply bounds.

---

### 21.1.7 Lemma: Minority Yield Bounds and Self-Scattering {#21.1.7}

:::info[**Asymmetric Freeze-Out Tail Bounds and Bullet Cluster Compliance via Geometric Annihilation**]
:::

Let the minority anti-relic yield $y(x) = Y_-(x)$ evolve for $x = m_{B_4}/T \ge x_i$ under $y' = -\lambda x^{-2}[y(y + A) - Y_{\mathrm{eq}}(x)(Y_{\mathrm{eq}}(x) + A)]$ with constant $\lambda = \sqrt{\pi g_*/45}\,M_{\mathrm{Pl}} m_{B_4}\langle\sigma v\rangle > 0$, $A > 0$, and $Y_{\mathrm{eq}}(x) = c x^{3/2} e^{-x}$. Then $y(x)$ converges to a finite positive limit $y_\infty$ bounded at any restart $X \ge x_i$ by

$$
q = \frac{y(X)}{y(X) + A} e^{-A\lambda/X}, \qquad
z_\infty = \frac{A q}{1 - q}, \qquad
0 \le y_\infty - z_\infty \le \lambda c^2(X/2 + 1/4)e^{-2X},
$$

and geometric cut-and-join cross-sections from Compton ($\pi/m_{B_4}^2$) to confinement ($\pi/(0.25\,\mathrm{GeV})^2$) yield $\lambda \in [1.013 \times 10^{19}, 4.057 \times 10^{21}]$, suppressing $2y_\infty/A$ identically to zero while satisfying $\sigma/m_{B_4} \le 2.194 \times 10^{-3}\,\mathrm{cm}^2/\mathrm{g} \ll 1.0\,\mathrm{cm}^2/\mathrm{g}$.

**In Plain English:**  
Section 21.1.7 formalizes the properties of the QBD lemma regarding minority yield bounds and self-scattering.

---

### 21.1.7.1 Proof: Minority Yield Bounds and Self-Scattering {#21.1.7.1}

:::tip[**Two-Sided Analytic Tail Control and Geometric Cross-Section Bounds by Differential Comparison**]
:::

**I. Existence and Source-Free Continuation**

Writing $S(x) = \lambda Y_{\mathrm{eq}}(Y_{\mathrm{eq}} + A)/x^2 > 0$, the smooth right-hand side forces $y(x) > 0$ for all $x \ge x_i$ and $y'(x) \le S(x)$. Integrating $S(x)$ from $X$ to $\infty$ shows $y(x)$ is uniformly bounded and Cauchy, guaranteeing a finite limit $y_\infty > 0$. Restarting the source-free comparison equation $z' = -\lambda z(z + A)/x^2$ at $z(X) = y(X)$ separates directly:

$$
\frac{1}{A}\frac{\mathrm{d}}{\mathrm{d}x}\ln\frac{z}{z + A} = -\frac{\lambda}{x^2}
\implies \frac{z(\infty)}{z(\infty) + A} = \frac{y(X)}{y(X) + A} e^{-A\lambda/X} = q,
$$

yielding the exact source-free limit $z_\infty = Aq/(1 - q) > 0$.

**II. Differential Comparison for the Residual Tail**

Let $d = y - z$. Subtracting the two equations yields $d' + p(x) d = S(x)$ with $p(x) = \lambda(y + z + A)/x^2 \ge 0$ and $d(X) = 0$. Using the integrating factor $\exp\big(\int_X^x p(v)\,\mathrm{d}v\big) \ge 1$ and noting that for $X \gg 1$ with $Y_{\mathrm{eq}}(X) \ll A$ the dominant thermal creation integral obeys $\int_X^\infty \lambda c^2 u e^{-2u}\,\mathrm{d}u = \lambda c^2(X/2 + 1/4)e^{-2X}$, we obtain the two-sided asymptotic bracket $0 \le y_\infty - z_\infty \le \lambda c^2(X/2 + 1/4)e^{-2X}$ (**Asymmetric Chiral Parity and Supply Bounds** <Ref id="21.1.6" label="§21.1.6" />).

**III. Geometric Annihilation Coupling and Bullet Cluster Compliance**

For $A = Y_B = 8.693 \times 10^{-11}$, $m_{B_4} = 5.004118\,\mathrm{GeV}$ (**4-Strand Topological Mass Functional** <Ref id="21.1.4" label="§21.1.4" />), $g_* = 25$, and $M_{\mathrm{Pl}} = 1.22089 \times 10^{19}\,\mathrm{GeV}$, the freeze-out prefactor is $\sqrt{\pi g_*/45}\,M_{\mathrm{Pl}} m_{B_4} = 8.071 \times 10^{19}\,\mathrm{GeV}^2$. Reaching the **1%** asymptotic residual threshold ($2z_\infty/A = 9.92 \times 10^{-3} < 0.01$ at $\lambda = 1.4 \times 10^{12}$) requires only $\langle\sigma v\rangle_{\min} = 1.735 \times 10^{-8}\,\mathrm{GeV}^{-2} = 6.754\,\mathrm{pb}$. By contrast, geometric cut-and-join cross-sections ($\hbar c = 1.97327 \times 10^{-14}\,\mathrm{GeV\,cm}$, $1\,\mathrm{GeV} = 1.78266 \times 10^{-24}\,\mathrm{g}$) evaluate to

$$
\begin{aligned}
\sigma_{\mathrm{Compton}} = \frac{\pi}{m_{B_4}^2} &= 0.0489\,\mathrm{mb}
\implies \lambda = 1.013 \times 10^{19}, \qquad
\frac{\sigma_{\mathrm{Compton}}}{m_{B_4}} = 5.476 \times 10^{-6}\,\mathrm{cm}^2/\mathrm{g}, \\
\sigma_{\mathrm{conf}} = \frac{\pi}{(0.25\,\mathrm{GeV})^2} &= 19.572\,\mathrm{mb}
\implies \lambda = 4.057 \times 10^{21}, \qquad
\frac{\sigma_{\mathrm{conf}}}{m_{B_4}} = 2.194 \times 10^{-3}\,\mathrm{cm}^2/\mathrm{g}.
\end{aligned}
$$

Both values exceed the annihilation threshold by seven to nine orders of magnitude while sitting more than two orders of magnitude below the Bullet Cluster self-interaction ceiling $\sigma_{\mathrm{self}}/m_{B_4} \lesssim 1.0\,\mathrm{cm}^2/\mathrm{g}$.

Q.E.D.

**In Plain English:**  
Section 21.1.7.1 formalizes the properties of the QBD proof regarding minority yield bounds and self-scattering.

---

### 21.1.7.2 Calculation: B4 Cores, Portals, and Freeze-Out {#21.1.7.2}

:::note[**Sublink Selection and Freeze-Out Verification via Radau ODE**]
:::

Verification of **Minority Yield Bounds and Self-Scattering** <Ref id="21.1.7.1" label="§21.1.7.1" /> is based on the following protocols:

1.  **Initialization:** Trace $\beta^k = (\sigma_1\sigma_2^{-1}\sigma_3\sigma_2^{-1})^k$ for $k = 1, 2, 3, 4$, delete strand $3$ to extract $C_B(k) = (\sigma_1\sigma_2)^k$, evaluate $m_{B_4} = \frac{16}{3}m_p$ at $m_p = 0.938272088\,\mathrm{GeV}$ (**Relic Abundance Scaling** <Ref id="21.1.1" label="§21.1.1" />), and solve the exact $6 \times 6$ rational chemical equilibrium system for $c_4 \in \{1, 2, 3\}$.
2.  **Execution:** Integrate the stiff asymmetric freeze-out ODE $y' = -\lambda x^{-2}[y(y + A) - y_{\mathrm{eq}}(y_{\mathrm{eq}} + A)]$ with Radau from $x = 10$ to $X = 200$ at $A = 8.693 \times 10^{-11}$ and $g_* = 25$ across $\lambda \in [5 \times 10^{11}, 10^{13}]$, applying analytic source-free continuation and tail bounds.
3.  **Metric:** Confirm $c(D_k) = 4k$, $C_B(k) = (\sigma_1\sigma_2)^k$, $\mu_4 = \frac{33}{7}\mu_Q$, $C_{\mathrm{sph}} = 28/79$, asymptotic threshold $\langle\sigma v\rangle_{\min} = 6.754\,\mathrm{pb}$ at $\lambda = 1.4 \times 10^{12}$, and Bullet Cluster compliance $\sigma/m_{B_4} < 1.0\,\mathrm{cm}^2/\mathrm{g}$ at both Compton and confinement scales.

```python
# §21.1.7.2 — B4 Sublink Cores, Sphaleron Portals, Freeze-Out, and Self-Scattering
from fractions import Fraction
from math import exp, expm1, gcd, log, log1p, pi, sqrt
from pathlib import Path

import numpy as np
from scipy.integrate import solve_ivp

lines = [
    "-" * 76,
    "§21.1.7.2 B4 Sublink Cores, Sphaleron Portals, Freeze-Out, and Self-Scattering",
    "-" * 76,
]

# 1. Exact alternating crossing counts and interior 3-strand cores C_B(k)
beta = [(1, +1), (2, -1), (3, +1), (2, -1)]
lines.append("k  slots  c(D_k)  lk(3,C_B)  core C_B(k)     comp(C_B)")
for k in (1, 2, 3, 4):
    slots = [1, 2, 3, 4]
    counts = {(i, j): 0 for i in range(1, 5) for j in range(i + 1, 5)}
    columns = [[] for _ in slots]
    core_word = []
    for vertex, (pos, sgn) in enumerate(beta * k):
        a, b = slots[pos - 1], slots[pos]
        counts[(min(a, b), max(a, b))] += sgn
        columns[pos - 1].append(vertex)
        columns[pos].append(vertex)
        if a != 3 and b != 3:
            c_pos = sum(1 for x in slots[:pos - 1] if x != 3) + 1
            core_word.append((c_pos, sgn))
        slots[pos - 1], slots[pos] = b, a
    length = sum(abs(v) for v in counts.values())
    assert length == 4 * k and sum(counts.values()) == 0
    assert core_word == [(1, +1), (2, +1)] * k
    if k >= 2:
        assert all(len(c) >= 2 for c in columns)
        for removed in range(length):
            paths = [set(c) - {removed} for c in columns]
            assert all(u & v for u, v in zip(paths, paths[1:]))
    lk = (counts[(1, 3)] + counts[(2, 3)] + counts[(3, 4)]) // 2
    assert lk == -k
    n_comp = gcd(k, 3)
    labels = "".join(map(str, slots))
    lines.append(
        f"{k}  {labels}   {length:6d}  {lk:9d}  (s1 s2)^{k:<7d}  {n_comp:9d}"
    )

m_p = 0.938272088  # GeV (PDG)
kappa_B = m_p / 3.0
m_B4 = 16.0 * kappa_B
ratio_exact = 16.0 / 3.0
planck_ratio = 0.1200 / 0.02237
planck_err = planck_ratio * sqrt((0.0012 / 0.1200) ** 2 + (0.00015 / 0.02237) ** 2)
rel_diff_pct = 100.0 * (ratio_exact - planck_ratio) / planck_ratio
sigma_diff = (ratio_exact - planck_ratio) / planck_err
lines.append(
    f"kappa_B = m_p/3 = {kappa_B * 1e3:.3f} MeV   m_B4 = (16/3)*m_p = {m_B4:.6f} GeV"
)
lines.append(
    f"m_B4/m_p = 16/3 = {ratio_exact:.6f} vs Planck {planck_ratio:.4f} +/- {planck_err:.4f} "
    f"({rel_diff_pct:+.2f}%, {sigma_diff:+.2f} sigma)"
)

# 2. Exact extended SM + B4 sphaleron chemical equilibrium vs cogenesis
A_mat = np.array([
    [1, -1,  0,  0,  0,  1,  0],  # u-Yukawa
    [1,  0, -1,  0,  0, -1,  0],  # d-Yukawa
    [0,  0,  0,  1, -1, -1,  0],  # e-Yukawa
    [3,  0,  0,  1,  0,  0,  0],  # EW sphaleron
    [3,  6, -3, -3, -3,  2,  0],  # Hypercharge neutrality (N_f=3, N_H=1)
    [0,  1,  2,  0,  0,  0, -1],  # Baryon portal: mu_4 = mu_uR + 2*mu_dR
], dtype=float)
sol_mu = np.r_[1.0, np.linalg.solve(A_mat[:, 1:], -A_mat[:, 0])]
mu_Q, mu_uR, mu_dR, mu_L, mu_eR, mu_H, mu_4 = [
    Fraction(v).limit_denominator(100) for v in sol_mu
]
assert mu_4 == -(mu_L + mu_H) == Fraction(33, 7)
B_val = 3 * (2 * mu_Q + mu_uR + mu_dR)
L_val = 3 * (2 * mu_L + mu_eR)
assert B_val / (B_val - L_val) == Fraction(28, 79)

lines.extend([
    "-" * 76,
    f"Extended sphaleron: mu_4/mu_Q = {mu_4}  B/mu_Q = {B_val}  C_sph = {B_val/(B_val-L_val)}",
    "Channel                   A/Y_B (exact)   Omega_c/Omega_b   vs Planck",
])
for c4, label in [
    (1, "Portal c_4=1 (1 Weyl)   "),
    (2, "Portal c_4=2 (1 Dirac)  "),
    (3, "Portal c_4=3 (3 Weyl)   "),
]:
    r_ay = c4 * mu_4 / B_val
    om = r_ay * Fraction(16, 3)
    pct = 100.0 * (float(om) - planck_ratio) / planck_ratio
    lines.append(f"{label}  {str(r_ay):>7s} = {float(r_ay):.4f}   {str(om):>5s} = {float(om):.4f}   {pct:+6.1f}%")
lines.append(
    f"Cogenesis (B-D = 0)             1 = 1.0000    16/3 = {ratio_exact:.4f}   {rel_diff_pct:+6.2f}%"
)

# 3. Asymmetric freeze-out ODE & Bullet Cluster self-scattering compliance
A_linked = 8.693e-11  # Y_B from locked Ch. 20
g_star_f = 25.0       # Near T_f ~ 200 MeV (m_B4 / 25)
c_eq = (45.0 / (2.0 * pi**4 * g_star_f)) * 2.0 * sqrt(pi / 2.0)


def solve_freezeout(A_val, lam_val, X_end=200.0):
    def y_eq(x):
        return c_eq * (x ** 1.5) * exp(-x)

    def rhs(x, y):
        ye = y_eq(x)
        return [-lam_val / (x * x) * (y[0] * (y[0] + A_val) - ye * (ye + A_val))]

    sol = solve_ivp(rhs, (10.0, X_end), [y_eq(10.0)], method="Radau", rtol=1e-11, atol=1e-25)
    assert sol.success and sol.t[-1] == X_end
    y_end = float(sol.y[0, -1])
    logq = -log1p(A_val / y_end) - A_val * lam_val / X_end
    z_inf = A_val * exp(logq) / (-expm1(logq))
    tail_width = lam_val * c_eq * c_eq * (X_end / 2.0 + 0.25) * exp(-2.0 * X_end)
    return 2.0 * y_end / A_val, 2.0 * z_inf / A_val, 2.0 * tail_width / A_val


lines.extend([
    "-" * 76,
    f"Asymmetric freeze-out (A = Y_B = {A_linked:.3e}, g_* = {g_star_f:.1f}, X = 200)",
    "lambda       2*y(X)/A       2*z_inf/A      tail width     R = (16/3)(1+2z/A)",
])
for lam_val in (5.0e11, 1.0e12, 1.4e12, 1.6e12, 2.0e12, 1.0e13):
    end_r, lo_r, w_r = solve_freezeout(A_linked, lam_val)
    lines.append(
        f"{lam_val:9.2e}   {end_r:12.5e}   {lo_r:12.5e}   {w_r:10.3e}     {ratio_exact * (1.0 + lo_r):.6f}"
    )

M_Pl = 1.22089e19            # GeV
hbar_c_cm = 1.973269804e-14  # GeV cm
GeV_to_g = 1.78266192e-24
pref = sqrt(pi / 45.0) * sqrt(g_star_f) * M_Pl * m_B4
sv_min = 1.4e12 / pref
sv_min_pb = sv_min * (hbar_c_cm ** 2) / 1e-36
lines.extend([
    "-" * 76,
    f"1% asymptotic threshold (lambda = 1.4e12): <sigma v>_min = {sv_min:.3e} GeV^-2 = {sv_min_pb:.3f} pb",
    "Geometric scale           lambda        sigma (mb)    sigma/m_B4 (cm^2/g)",
])
for name, sigma_gev2 in [
    ("Compton (pi/m_B4^2)     ", pi / (m_B4 ** 2)),
    ("Confinement (pi/0.25^2) ", pi / (0.25 ** 2)),
]:
    lam_g = pref * sigma_gev2
    sigma_cm2 = sigma_gev2 * (hbar_c_cm ** 2)
    sigma_mb = sigma_cm2 / 1e-27
    sigma_over_m = sigma_cm2 / (m_B4 * GeV_to_g)
    assert sigma_over_m < 1.0
    lines.append(f"{name}  {lam_g:10.3e}    {sigma_mb:10.4f}    {sigma_over_m:12.3e}")

lines.extend(["-" * 76, "status: pass", "-" * 76])
output = "\n".join(lines) + "\n"
print(output, end="")
Path("code/repo/python/outputs/21.1.7.2.txt").write_text(output, encoding="utf-8")
```

**Simulation Results:**
```text
----------------------------------------------------------------------------
§21.1.7.2 B4 Sublink Cores, Sphaleron Portals, Freeze-Out, and Self-Scattering
----------------------------------------------------------------------------
k  slots  c(D_k)  lk(3,C_B)  core C_B(k)     comp(C_B)
1  2431        4         -1  (s1 s2)^1                1
2  4132        8         -2  (s1 s2)^2                1
3  1234       12         -3  (s1 s2)^3                3
4  2431       16         -4  (s1 s2)^4                1
kappa_B = m_p/3 = 312.757 MeV   m_B4 = (16/3)*m_p = 5.004118 GeV
m_B4/m_p = 16/3 = 5.333333 vs Planck 5.3643 +/- 0.0646 (-0.58%, -0.48 sigma)
----------------------------------------------------------------------------
Extended sphaleron: mu_4/mu_Q = 33/7  B/mu_Q = 12  C_sph = 28/79
Channel                   A/Y_B (exact)   Omega_c/Omega_b   vs Planck
Portal c_4=1 (1 Weyl)       11/28 = 0.3929   44/21 = 2.0952    -60.9%
Portal c_4=2 (1 Dirac)      11/14 = 0.7857   88/21 = 4.1905    -21.9%
Portal c_4=3 (3 Weyl)       33/28 = 1.1786    44/7 = 6.2857    +17.2%
Cogenesis (B-D = 0)             1 = 1.0000    16/3 = 5.3333    -0.58%
----------------------------------------------------------------------------
Asymmetric freeze-out (A = Y_B = 8.693e-11, g_* = 25.0, X = 200)
lambda       2*y(X)/A       2*z_inf/A      tail width     R = (16/3)(1+2z/A)
 5.00e+11    4.01525e-01    3.10902e-01   1.185e-153     6.991479
 1.00e+12    6.68205e-02    4.27621e-02   2.369e-153     5.561398
 1.40e+12    1.83000e-02    9.91680e-03   3.317e-153     5.386223
 1.60e+12    9.75389e-03    4.85391e-03   3.791e-153     5.359221
 2.00e+12    2.83504e-03    1.18760e-03   4.739e-153     5.339667
 1.00e+13    1.35827e-12    1.75923e-14   2.369e-152     5.333333
----------------------------------------------------------------------------
1% asymptotic threshold (lambda = 1.4e12): <sigma v>_min = 1.735e-08 GeV^-2 = 6.754 pb
Geometric scale           lambda        sigma (mb)    sigma/m_B4 (cm^2/g)
Compton (pi/m_B4^2)        1.013e+19        0.0489       5.476e-06
Confinement (pi/0.25^2)    4.057e+21       19.5723       2.194e-03
----------------------------------------------------------------------------
status: pass
----------------------------------------------------------------------------
```

**In Plain English:**  
Section 21.1.7.2 formalizes the properties of the QBD calculation regarding b4 cores, portals, and freeze-out.

---

### 21.1.8 Proof: Relic Abundance Scaling {#21.1.8}

:::tip[**Relic Density Ratio by Sublink Selection, Conserved Excess, and Freeze-Out Control**]
:::

**I. Topological Selection and Gauge Sterility**

Deleting the fixed strand $C_A = \{3\}$ from $D_k = \widehat{\beta^k}$ isolates $D_4$ uniquely via its prime non-abelian tripartite core $T(3,4) = 8_{19}$, establishing exact crossing count $c(D_4) = 16$, linking number $\operatorname{lk}(D_4) = -4$, and braid index $\operatorname{br}(D_4) = 4$ (**Braid Strand Non-Reduction Obstruction** <Ref id="21.1.2" label="§21.1.2" />). Confining Standard Model gauge generators to the three-strand sector ($T = P_3 T P_3$) forces $TP_4 = P_4 T = 0$, guaranteeing exact gauge neutrality (**Gauge Generator Action on the Relic Sector** <Ref id="21.1.3" label="§21.1.3" />). Anchoring the zero-writhe crossing functional to $\kappa_B = m_p/3$ fixes $m_{B_4} = \frac{16}{3}m_p = 5.004118\,\mathrm{GeV}$ (**4-Strand Topological Mass Functional** <Ref id="21.1.4" label="§21.1.4" />).

**II. Excess Conservation and Surviving Pairs**

Kibble-Zurek defect formation bounds any positive excess by $A \le Y_c$, while paired cut-and-join unbraiding preserves $Y_+ - Y_- = A$ identically (**Asymmetric Chiral Parity and Supply Bounds** <Ref id="21.1.6" label="§21.1.6" />). Late-time yields therefore satisfy $Y_+(\infty) = A + y_\infty$ and $Y_{\mathrm{tot}} = A + 2y_\infty$, with $y_\infty$ tightly bracketed by $z_\infty \le y_\infty \le z_\infty + B_X$ (**Minority Yield Bounds and Self-Scattering** <Ref id="21.1.7" label="§21.1.7" />).

**III. Density Ratio and Tolerance Equivalence**

Canceling the common critical density $\rho_{\mathrm{crit}}$ and comoving entropy density $s$ at any late epoch yields

$$
R = \frac{\Omega_c}{\Omega_b}
= \frac{m_{B_4} s (A + 2y_\infty)}{m_p s Y_B}
= \frac{16}{3}\frac{A}{Y_B}\left(1 + \frac{2y_\infty}{A}\right)
= R_A\left(1 + \frac{2y_\infty}{A}\right).
$$

Since $R_A > 0$ and $y_\infty \ge 0$, $|R - R_A|/R_A = 2y_\infty/A \le \delta$ holds if and only if $2y_\infty \le \delta A$. Under $B - D = 0$ cogenesis ($A = Y_B$, **Extended Sphaleron Equilibrium and Portal Bounds** <Ref id="21.1.5" label="§21.1.5" />) and geometric cut-and-join annihilation ($\lambda \ge 10^{19}$), $2y_\infty/A \to 0$ and $R = 16/3 = 5.333333$.

Q.E.D.

**In Plain English:**  
Section 21.1.8 formalizes the properties of the QBD proof regarding relic abundance scaling.

---

### 21.2.1 Theorem: Cosmological Constant Scale {#21.2.1}

:::info[**Ultraviolet Sequestering, Unimodular Constancy, and Plaquette Capacity via Null-Cone Gravity**]
:::

Let emergent spacetime satisfy the null-pencil gravitational equation $(R_{\mu\nu} - \kappa T_{\mu\nu})k^\mu k^\nu = 0$ for all null vectors $k^\mu$, global Henneaux-Teitelboim unimodular closure with $\nabla^\mu T_{\mu\nu} = 0$, and the de Sitter binary-plaquette horizon capacity $N_f^{\max} = A_{\mathrm{dS}}/(4\ell_P^2\ln 2)$ in natural units ($\hbar = c = 1$, $M_{\mathrm{Pl}}^2 = 1/G = \ell_P^{-2}$). Then any constant local Master Equation vacuum stress $T_{\mu\nu}^{\mathrm{vac}} = -V(\rho^*)g_{\mu\nu}$ is sequestered identically, $\Lambda_{\mathrm{eff}}$ enters strictly as a spacetime-constant integration constant enforcing $w \equiv -1$ on shell, and the macroscopic vacuum density satisfies

$$
\rho_\Lambda = \frac{\Lambda_{\mathrm{eff}}}{8\pi G} = \frac{3}{8\ln 2}\frac{M_{\mathrm{Pl}}^4}{N_f^{\max}}, \qquad
\rho_\Lambda = 2.521 \times 10^{-47}\,\mathrm{GeV}^4 \iff N_f^{\max} = 4.7686 \times 10^{122}.
$$

**In Plain English:**  
Section 21.2.1 formalizes the properties of the QBD theorem regarding cosmological constant scale.

---

### 21.2.2 Lemma: Null-Cone Ultraviolet Vacuum Sequestering {#21.2.2}

:::info[**Exact Decoupling of Local Vacuum Stress from Emergent Gravity via Null-Pencil Equilibrium**]
:::

Let emergent spacetime curvature obey Jacobson's null-pencil identity $(R_{\mu\nu} - \kappa T_{\mu\nu})k^\mu k^\nu = 0$ for every null vector $k^\mu$ ($g_{\mu\nu}k^\mu k^\nu = 0$), and let the microscopic Master Equation equilibrium generate any constant local vacuum stress $T_{\mu\nu}^{\mathrm{vac}} = -V(\rho^*)g_{\mu\nu}$. Then $T_{\mu\nu}^{\mathrm{vac}}k^\mu k^\nu \equiv 0$, the trace-free projection of $T_{\mu\nu}^{\mathrm{vac}}$ vanishes identically, and $V(\rho^*)$ drops out of the emergent gravitational field equations for every finite value of $V(\rho^*)$.

**In Plain English:**  
Section 21.2.2 formalizes the properties of the QBD lemma regarding null-cone ultraviolet vacuum sequestering.

---

### 21.2.2.1 Proof: Null-Cone Ultraviolet Vacuum Sequestering {#21.2.2.1}

:::tip[**Decoupling of Local Vacuum Energy by Null-Cone Contraction and Trace-Free Projection**]
:::

**I. Null-Pencil Identity**

From entanglement-entropy stationarity on local causal horizons, emergent gravity fixes the symmetric tensor equation $(R_{\mu\nu} - \kappa T_{\mu\nu})k^\mu k^\nu = 0$ for all null vectors $k^\mu$ (**Einstein Field Equations** <Ref id="14.4.1" label="§14.4.1" />) (**Einstein Field Equations** <Ref id="14.4.5" label="§14.4.5" />). By the null-cone lemma for symmetric two-tensors, there exists a scalar function $\Phi(x)$ such that

$$
R_{\mu\nu} - \kappa T_{\mu\nu} = \Phi\,g_{\mu\nu}.
$$

Taking the trace with $g^{\mu\nu}$ in four spacetime dimensions ($g^{\mu\nu}g_{\mu\nu} = 4$) fixes $\Phi = \frac{1}{4}(R - \kappa T)$, leaving the trace-free Einstein equations

$$
R_{\mu\nu} - \frac{1}{4}R\,g_{\mu\nu} = \kappa\left(T_{\mu\nu} - \frac{1}{4}T\,g_{\mu\nu}\right).
$$

**II. Identical Vanishing of Constant Local Vacuum Stress**

Now add any constant local Master Equation vacuum energy $T_{\mu\nu}^{\mathrm{vac}} = -V(\rho^*)g_{\mu\nu}$ to the total stress-energy tensor $T_{\mu\nu} = T_{\mu\nu}^{\mathrm{mat}} + T_{\mu\nu}^{\mathrm{vac}}$. Contracting with any null vector $k^\mu$ gives

$$
T_{\mu\nu}^{\mathrm{vac}}k^\mu k^\nu = -V(\rho^*)\left(g_{\mu\nu}k^\mu k^\nu\right) = -V(\rho^*)\cdot 0 \equiv 0.
$$

Equivalently, computing its trace $T^{\mathrm{vac}} = g^{\mu\nu}(-V(\rho^*)g_{\mu\nu}) = -4V(\rho^*)$ shows that its trace-free part vanishes identically:

$$
T_{\mu\nu}^{\mathrm{vac}} - \frac{1}{4}T^{\mathrm{vac}} g_{\mu\nu}
= -V(\rho^*)g_{\mu\nu} - \frac{1}{4}\bigl(-4V(\rho^*)\bigr)g_{\mu\nu} \equiv 0.
$$

**III. Elimination of the Local Ultraviolet Catastrophe**

Because $T_{\mu\nu}^{\mathrm{vac}}$ lies strictly in the kernel of both the null-cone contraction and the trace-free projector, even a Planck-scale local vacuum energy $V(\rho^*) \sim M_{\mathrm{Pl}}^4$ produces zero curvature source in the trace-free field equations. The **123**-order-of-magnitude discrepancy between local quantum zero-point energy and macroscopic cosmic acceleration is therefore eliminated structurally rather than through fine-tuned counterterm subtraction.

Q.E.D.

**In Plain English:**  
Section 21.2.2.1 formalizes the properties of the QBD proof regarding null-cone ultraviolet vacuum sequestering.

---

### 21.2.3 Lemma: Unimodular Constant and Vacuum Stress {#21.2.3}

:::info[**Spacetime Constancy and Exact Negative Pressure via Contracted Bianchi Closure and Unimodular Gravity**]
:::

Let spacetime obey the trace-free Einstein equations $R_{\mu\nu} - \frac{1}{4}R g_{\mu\nu} = \kappa(T_{\mu\nu} - \frac{1}{4}T g_{\mu\nu})$ with $\nabla^\mu T_{\mu\nu} = 0$ and the global Henneaux-Teitelboim unimodular structure $[\hat\Lambda, \hat{\mathcal{T}}] = i\hbar$. Then the trace sector closes to $R_{\mu\nu} - \frac{1}{2}R g_{\mu\nu} + \Lambda_{\mathrm{eff}} g_{\mu\nu} = \kappa T_{\mu\nu}$ with a spacetime-constant integration constant $\Lambda_{\mathrm{eff}}$ ($\partial_\nu \Lambda_{\mathrm{eff}} = 0$), inducing effective vacuum density $\rho_\Lambda = \Lambda_{\mathrm{eff}}/\kappa$, pressure $P_\Lambda = -\rho_\Lambda$, and exact $w \equiv -1$ on shell.

**In Plain English:**  
Section 21.2.3 formalizes the properties of the QBD lemma regarding unimodular constant and vacuum stress.

---

### 21.2.3.1 Proof: Unimodular Constant and Vacuum Stress {#21.2.3.1}

:::tip[**Closure of the Trace-Free Field Equations by Contracted Bianchi Identity and Unimodular Constancy**]
:::

**I. Contracted Bianchi Closure**

Rewrite the trace-free field equation (**Null-Cone Ultraviolet Vacuum Sequestering** <Ref id="21.2.2" label="§21.2.2" />) in terms of the Einstein tensor $G_{\mu\nu} = R_{\mu\nu} - \frac{1}{2}R g_{\mu\nu}$:

$$
G_{\mu\nu} + \frac{1}{4}(R + \kappa T)g_{\mu\nu} = \kappa T_{\mu\nu}.
$$

Apply the covariant divergence $\nabla^\mu$ to both sides. By the contracted Bianchi identity $\nabla^\mu G_{\mu\nu} \equiv 0$, metric compatibility $\nabla^\mu g_{\mu\nu} = 0$, and covariant matter conservation $\nabla^\mu T_{\mu\nu} = 0$, we obtain

$$
\frac{1}{4}\nabla_\nu(R + \kappa T) = 0 \implies R + \kappa T = 4\Lambda_{\mathrm{eff}},
$$

where $\Lambda_{\mathrm{eff}}$ is strictly constant across every connected spacetime component ($\partial_\nu \Lambda_{\mathrm{eff}} = 0$).

**II. Unimodular Quantization and Global Conjugate Time**

Substituting $R + \kappa T = 4\Lambda_{\mathrm{eff}}$ back into the field equation recovers the full Einstein equation with a global cosmological constant, $G_{\mu\nu} + \Lambda_{\mathrm{eff}} g_{\mu\nu} = \kappa T_{\mu\nu}$. Within the discrete sequencer, this exact structure is realized by Henneaux-Teitelboim unimodular gravity, where $\Lambda_{\mathrm{eff}}$ is canonically conjugate to global four-volume time $\mathcal{T}$ via $[\hat\Lambda, \hat{\mathcal{T}}] = i\hbar$ (**Global Logical Time** <Ref id="1.3.3" label="§1.3.3" />). Thus $\Lambda_{\mathrm{eff}}$ is a global boundary constant of the universe rather than a local potential parameter.

**III. Effective Vacuum Stress and Exact $w \equiv -1$**

Moving $-\Lambda_{\mathrm{eff}} g_{\mu\nu}$ to the source side defines the effective macroscopic vacuum stress $T_{\mu\nu}^\Lambda = -(\Lambda_{\mathrm{eff}}/\kappa)g_{\mu\nu} = -\rho_\Lambda g_{\mu\nu}$, with mixed components $T^\mu{}_\nu{}^\Lambda = -\rho_\Lambda \delta^\mu_\nu$. Reading the comoving diagonal $(-\rho_\Lambda, P_\Lambda, P_\Lambda, P_\Lambda)$ immediately yields $P_\Lambda = -\rho_\Lambda$, $\dot\rho_\Lambda = 0$, and $w = P_\Lambda/\rho_\Lambda \equiv -1$ identically on shell.

Q.E.D.

**In Plain English:**  
Section 21.2.3.1 formalizes the properties of the QBD proof regarding unimodular constant and vacuum stress.

---

### 21.2.4 Lemma: Master Equation Homeostasis and Relaxation {#21.2.4}

:::info[**Microscopic Vacuum Turnover and Exponential Contraction via the Canonical Flux Jacobian**]
:::

Let $\rho_3(s)$ evolve under the canonical Master Equation $\mathrm{d}\rho_3/\mathrm{d}s = F(\rho_3) = J_+(\rho_3) - J_-(\rho_3)$ with $J_+(x) = (1/64 + 9x^2)e^{-bx}$, $J_-(x) = x/2 + 3(e - 1)x^2$, and $b = 6/\sqrt{2\pi}$. Then the unique positive equilibrium $\rho^* \approx 0.037061286260$ satisfies $J_+(\rho^*) = J_-(\rho^*) \approx 0.02561102413$ with negative Jacobian $J = F'(\rho^*) \approx -0.33292210$, and every displaced trajectory satisfies the exponential contraction bound $|\rho_3(s) - \rho^*| \le |\rho_3(s_0) - \rho^*|e^{J(s - s_0)/2}$.

**In Plain English:**  
Section 21.2.4 formalizes the properties of the QBD lemma regarding master equation homeostasis and relaxation.

---

### 21.2.4.1 Proof: Master Equation Homeostasis and Relaxation {#21.2.4.1}

:::tip[**Equilibrium Flux Balance and Nonlinear Contraction by Mean Value Derivative Bounds**]
:::

**I. Equilibrium Turnover**

With canonical parameters $\Lambda_{\mathrm{seed}} = 1/64$, $\mu_0 = 1/\sqrt{2\pi}$, and $\lambda_{\mathrm{cat}} = e - 1$ (**Transcendental Balance** <Ref id="5.4.1" label="§5.4.1" />), the unique positive root exists globally (**Global Stability** <Ref id="5.4.3" label="§5.4.3" />) at $\rho^* \approx 0.037061286260$. Evaluating both currents at $\rho^*$ yields

$$
J_+(\rho^*) = J_-(\rho^*) = \frac{\rho^*}{2} + 3(e - 1)(\rho^*)^2 \approx 0.02561102413 > 0.
$$

Thus the microscopic vacuum maintains steady combinatorial turnover while net intensive drift vanishes identically.

**II. Nonlinear Exponential Contraction**

At $\rho^*$, the flux derivative is strictly negative: $J = F'(\rho^*) \approx -0.33292210$ (**Net Flux Jacobian and Local Relaxation** <Ref id="19.7.3" label="§19.7.3" />). By continuity, there exists a closed neighborhood of $\rho^*$ on which $3J/2 \le F'(x) \le J/2 < 0$. By global stability, any nonnegative trajectory enters and remains inside this neighborhood for all $s \ge s_0$. Setting $d(s) = \rho_3(s) - \rho^*$, the mean value theorem gives $\frac{\mathrm{d}}{\mathrm{d}s}\ln|d(s)| = F'(\xi_s) \le J/2 < 0$ for all $s \ge s_0$, so integration yields

$$
|d(s)| \le |d(s_0)|e^{J(s - s_0)/2}, \qquad
|\rho_3'(s)| \le \frac{3}{2}|J|\,|d(s_0)|e^{J(s - s_0)/2}.
$$

**III. Separation from Macroscopic Gravity**

For any differentiable local constitutive map $r = f(\rho_3)$ with bounded slope $M = \max|f'|$ and bounded clock conversion $\dot s$, $|\dot r| \le \frac{3}{2} M \dot s |J| |d(s_0)|e^{J(s - s_0)/2} \to 0$. At the fixed point $\rho_3 \equiv \rho^*$, the constant local stress $-f(\rho^*)g_{\mu\nu}$ is sequestered identically from emergent gravity (**Null-Cone Ultraviolet Vacuum Sequestering** <Ref id="21.2.2" label="§21.2.2" />).

Q.E.D.

**In Plain English:**  
Section 21.2.4.1 formalizes the properties of the QBD proof regarding master equation homeostasis and relaxation.

---

### 21.2.5 Lemma: Equation of State Parameter Invariance {#21.2.5}

:::info[**Unimodular Equation of State and Continuity Transient Bound via FLRW Divergence**]
:::

Let $T^\mu{}_\nu = \operatorname{diag}(-r, P, P, P)$ be homogeneous on a spatially flat expanding FLRW background with $H = \dot a/a > 0$, $r > 0$, $w = P/r$, and energy exchange $Q = -\nabla_\mu T^\mu{}_0$. Then

$$
w + 1 = \frac{Q - \dot r}{3Hr}
= -\frac{1}{3}\frac{\mathrm{d}\ln r}{\mathrm{d}\ln a} + \frac{Q}{3Hr},
$$

so on the separately conserved unimodular branch ($Q = 0$, $\dot\rho_\Lambda = 0$) the equation of state is identically $w \equiv -1$, while any relaxing transient obeys $|w + 1| = |\dot r|/(3Hr) \to 0$ exponentially.

**In Plain English:**  
Section 21.2.5 formalizes the properties of the QBD lemma regarding equation of state parameter invariance.

---

### 21.2.5.1 Proof: Equation of State Parameter Invariance {#21.2.5.1}

:::tip[**Mixed-Index FLRW Energy Balance by Connection Contraction and Exponential Decay Bound**]
:::

**I. Time Component of the Covariant Divergence**

On flat FLRW ($g_{00} = -1$, $g_{ij} = a^2\delta_{ij}$), $\Gamma^0_{00} = 0$, $\Gamma^i_{j0} = H\delta^i_j$, and $\Gamma^\mu_{\mu 0} = 3H$. Expanding $-Q = \nabla_\mu T^\mu{}_0 = \partial_0(-r) + \Gamma^\mu_{\mu 0}(-r) - \sum_i \Gamma^i_{i0} P$ gives $-Q = -\dot r - 3Hr - 3HP$. Substituting $P = wr$ and dividing by $3Hr > 0$ yields

$$
w + 1 = \frac{Q - \dot r}{3Hr} = \frac{Q}{3Hr} - \frac{1}{3}\frac{\mathrm{d}\ln r}{\mathrm{d}\ln a}.
$$

**II. Unimodular On-Shell Branch ($w \equiv -1$)**

For the global unimodular cosmological constant, $\partial_\nu \Lambda_{\mathrm{eff}} = 0$ enforces $\dot\rho_\Lambda = 0$ and $Q = 0$ (**Unimodular Constant and Vacuum Stress** <Ref id="21.2.3" label="§21.2.3" />). Substituting into the continuity balance gives $w + 1 = 0$, locking $w \equiv -1$ identically across all cosmological epochs.

**III. Transient Relaxation Bound**

For any off-equilibrium effective fluid $r = f(\rho_3)$ with $Q = 0$, bounded $|f'/f| \le C$, and bounded $\dot s/H \le K$, the nonlinear contraction bound (**Master Equation Homeostasis and Relaxation** <Ref id="21.2.4" label="§21.2.4" />) gives

$$
|w + 1| = \frac{|\dot r|}{3Hr} \le \frac{CK|J|}{2}|d(s_0)|e^{J(s - s_0)/2} \longrightarrow 0.
$$

Thus even a **1%** initial displacement at $a = 1/11$ with $\dot s = 10^4 H_0$ decays from $w + 1 \approx 0.53618$ to $< 10^{-10}$ by $a = 0.25$.

Q.E.D.

**In Plain English:**  
Section 21.2.5.1 formalizes the properties of the QBD proof regarding equation of state parameter invariance.

---

### 21.2.5.2 Calculation: Null-Cone Sequestering and Plaquette Capacity {#21.2.5.2}

:::note[**Sequestering, Homeostasis, and Horizon Capacity via Exact Verification**]
:::

Verification of **Equation of State Parameter Invariance** <Ref id="21.2.5.1" label="§21.2.5.1" /> is based on the following protocols:

1.  **Initialization:** Construct the Minkowski metric $\eta_{\mu\nu} = \operatorname{diag}(-1,1,1,1)$, unit local vacuum stress $T_{\mu\nu}^{\mathrm{vac}}/V_{\mathrm{local}} = -\eta_{\mu\nu}$, three exact integer null vectors, canonical Master Equation constants, and Planck 2018 background scales ($H_0 = 67.36\,\mathrm{km\,s^{-1}\,Mpc^{-1}}$, $\Omega_{\Lambda,0} = 0.6862$, $M_{\mathrm{Pl}} = 1.22089 \times 10^{19}\,\mathrm{GeV}$, **Cosmological Constant Scale** <Ref id="21.2.1" label="§21.2.1" />).
2.  **Execution:** Evaluate $k^\mu T_{\mu\nu}^{\mathrm{vac}} k^\nu$ and the trace-free projection, solve $F(\rho^*) = 0$ and the transient Radau relaxation ODE from $1.01\rho^*$ at $a = 1/11$ to $a = 1$, and compute $N_f^{\max} = \frac{3}{8\ln 2}(M_{\mathrm{Pl}}^4/\rho_\Lambda)$, $S_{\mathrm{dS}}/k_B$, and the Sorkin four-volume fluctuation scale $M_{\mathrm{Pl}}^2/\sqrt{H_0^{-4}}$.
3.  **Metric:** Confirm exact zero null-cone contraction and trace-free residual ($0.00$), $\rho^* = 0.037061286260$, $J = -0.332922102913$, transient collapse $|w + 1| < 10^{-10}$ by $a = 0.25$, $N_f^{\max} = 4.768614 \times 10^{122}$, and Sorkin scale $1.385 \times 10^{-122} M_{\mathrm{Pl}}^4$.

```python
# §21.2.5.2 — Null-Cone Sequestering, Homeostasis, and Horizon Plaquette Capacity
from math import exp, log, pi, sqrt
from pathlib import Path

import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import brentq

lines = [
    "-" * 76,
    "§21.2.5.2 Null-Cone Sequestering, Homeostasis, and Horizon Plaquette Capacity",
    "-" * 76,
]

# 1. Exact null-cone trace-free sequestering of local vacuum stress (units of V_local = M_Pl^4)
eta_metric = np.diag([-1.0, 1.0, 1.0, 1.0])
M_Pl = 1.22089e19  # GeV
T_vac_unit = -eta_metric  # T_vac / V_local = -g_munu
null_vectors = [
    np.array([1.0, 1.0, 0.0, 0.0]),
    np.array([5.0, 3.0, 4.0, 0.0]),
    np.array([3.0, 2.0, 2.0, 1.0]),
]
max_null_contraction = max(abs(float(k @ T_vac_unit @ k)) for k in null_vectors)
T_tracefree = T_vac_unit - 0.25 * np.trace(eta_metric @ T_vac_unit) * eta_metric
max_tf_entry = float(np.max(np.abs(T_tracefree)))
assert max_null_contraction == 0.0 and max_tf_entry == 0.0
lines.append(
    f"Null-cone UV sequestering (T_vac/V_local = -g): "
    f"max |k^T (-g) k| = {max_null_contraction:.2e}, max |T_tf| = {max_tf_entry:.2e}"
)

# 2. Canonical Master Equation homeostasis and relaxation continuity bound
seed, b, lam = 1.0 / 64.0, 6.0 / sqrt(2.0 * pi), exp(1.0) - 1.0
matter, vacuum = 0.3138, 0.6862


def birth(rho):
    return (seed + 9.0 * rho * rho) * np.exp(-b * rho)


def loss(rho):
    return rho / 2.0 + 3.0 * lam * rho * rho


def flux(rho):
    return birth(rho) - loss(rho)


star = brentq(flux, 0.037, 0.038, xtol=1e-15)
J = exp(-b * star) * (18.0 * star - b * (seed + 9.0 * star * star)) - 0.5 - 6.0 * lam * star
assert J < 0.0 and abs(flux(star)) < 1e-15
lines.append(f"rho* = {star:.12f}   J = {J:.12f}")
lines.append(f"J_+(rho*) = {birth(star):.11f}   J_-(rho*) = {loss(star):.11f}")

u0, clock = -log(11.0), 1.0e4


def E_rate(u):
    return np.sqrt(matter * np.exp(-3.0 * u) + vacuum)


def drift(u, rho):
    return clock * flux(rho) / E_rate(u)


sol = solve_ivp(
    drift, (u0, 0.0), [1.01 * star], method="Radau",
    rtol=1e-12, atol=1e-15, dense_output=True
)
assert sol.success and sol.t[-1] == 0.0
lines.extend(["-" * 76, "Transient relaxation continuity check (1% excess at a = 1/11)"])
lines.append("a             rho_3           |w + 1|")
for a in (1.0 / 11.0, 0.095, 0.1, 0.25, 1.0):
    t = u0 if a == 1.0 / 11.0 else log(a)
    r_val = float(sol.sol(t)[0])
    dev = abs(float(drift(t, r_val)) / (3.0 * r_val))
    label = f"{dev:.7e}" if dev >= 1e-10 else "<1e-10"
    lines.append(f"{a:.9f}   {r_val:.10f}    {label}")
assert abs(r_val - star) < 1e-12 and dev < 1e-10

# 3. Global de Sitter binary-plaquette capacity and Sorkin 4-volume scale
H0_s = 67.36 * 1000.0 / 3.085677581e22
H0 = H0_s * 6.582119569e-25  # GeV
H_inf = H0 * sqrt(vacuum)
L_dS = 1.0 / H_inf
rho_crit = 3.0 * (M_Pl ** 2) * (H0 ** 2) / (8.0 * pi)
rho_L = vacuum * rho_crit
N_f_max = (3.0 / (8.0 * log(2.0))) * (M_Pl ** 4 / rho_L)
S_dS = N_f_max * log(2.0)
# Sorkin 4-volume Poisson fluctuation scale for V_4 ~ H_0^-4
V_4 = H0 ** (-4)
delta_rho_sorkin = (M_Pl ** 2) / sqrt(V_4)

lines.extend([
    "-" * 76,
    f"H_0 = {H0:.9e} GeV   H_inf = {H_inf:.9e} GeV   L_dS = {L_dS:.9e} GeV^-1",
    f"rho_Lambda = {rho_L:.9e} GeV^4 = {rho_L / M_Pl**4:.9e} M_Pl^4",
    f"N_f^max = {N_f_max:.6e} binary plaquettes   S_dS/k_B = {S_dS:.6e} nats",
    f"Sorkin scale M_Pl^2 / sqrt(H_0^-4) = {delta_rho_sorkin:.6e} GeV^4 = {delta_rho_sorkin / M_Pl**4:.6e} M_Pl^4",
    "-" * 76,
    "status: pass",
    "-" * 76,
])
output = "\n".join(lines) + "\n"
print(output, end="")
Path("code/repo/python/outputs/21.2.5.2.txt").write_text(output, encoding="utf-8")
```

**Simulation Results:**
```text
----------------------------------------------------------------------------
§21.2.5.2 Null-Cone Sequestering, Homeostasis, and Horizon Plaquette Capacity
----------------------------------------------------------------------------
Null-cone UV sequestering (T_vac/V_local = -g): max |k^T (-g) k| = 0.00e+00, max |T_tf| = 0.00e+00
rho* = 0.037061286260   J = -0.332922102913
J_+(rho*) = 0.02561102413   J_-(rho*) = 0.02561102413
----------------------------------------------------------------------------
Transient relaxation continuity check (1% excess at a = 1/11)
a             rho_3           |w + 1|
0.090909091   0.0374318991    5.3618157e-01
0.095000000   0.0370615119    3.5279404e-04
0.100000000   0.0370612863    3.5926328e-08
0.250000000   0.0370612863    <1e-10
1.000000000   0.0370612863    <1e-10
----------------------------------------------------------------------------
H_0 = 1.436869415e-42 GeV   H_inf = 1.190262244e-42 GeV   L_dS = 8.401509881e+41 GeV^-1
rho_Lambda = 2.520692001e-47 GeV^4 = 1.134523868e-123 M_Pl^4
N_f^max = 4.768614e+122 binary plaquettes   S_dS/k_B = 3.305351e+122 nats
Sorkin scale M_Pl^2 / sqrt(H_0^-4) = 3.077426e-46 GeV^4 = 1.385101e-122 M_Pl^4
----------------------------------------------------------------------------
status: pass
----------------------------------------------------------------------------
```

**In Plain English:**  
Section 21.2.5.2 formalizes the properties of the QBD calculation regarding null-cone sequestering and plaquette capacity.

---

### 21.2.6 Lemma: Horizon Plaquette Capacity and Sorkin Scale {#21.2.6}

:::info[**Macroscopic Vacuum Density via de Sitter Binary-Plaquette Capacity and Four-Volume Fluctuations**]
:::

Let the asymptotic de Sitter horizon of the global unimodular constant $\Lambda_{\mathrm{eff}} > 0$ have area $A_{\mathrm{dS}} = 4\pi L_{\mathrm{dS}}^2 = 12\pi/\Lambda_{\mathrm{eff}}$ and calibrated binary-plaquette capacity $N_f^{\max} = A_{\mathrm{dS}}/(4\ell_P^2\ln 2)$ with $\ell_P = M_{\mathrm{Pl}}^{-1}$. Then the macroscopic vacuum density satisfies

$$
\rho_\Lambda = \frac{\Lambda_{\mathrm{eff}}}{8\pi G} = \frac{3}{8\ln 2}\frac{M_{\mathrm{Pl}}^4}{N_f^{\max}}, \qquad
S_{\mathrm{dS}}/k_B = N_f^{\max}\ln 2 = \frac{3}{8}\frac{M_{\mathrm{Pl}}^4}{\rho_\Lambda},
$$

which gives $N_f^{\max} = 4.7686 \times 10^{122}$ plaquettes ($S_{\mathrm{dS}}/k_B = 3.3054 \times 10^{122}$ nats) at $\rho_\Lambda = 2.521 \times 10^{-47}\,\mathrm{GeV}^4$, matching the unimodular four-volume fluctuation scale $\Delta\rho_\Lambda \sim M_{\mathrm{Pl}}^2/\sqrt{\mathcal{V}_4} \sim 10^{-122} M_{\mathrm{Pl}}^4$ for $\mathcal{V}_4 \sim H_0^{-4}$.

**In Plain English:**  
Section 21.2.6 formalizes the properties of the QBD lemma regarding horizon plaquette capacity and sorkin scale.

---

### 21.2.6.1 Proof: Horizon Plaquette Capacity and Sorkin Scale {#21.2.6.1}

:::tip[**Unimodular Density and Sorkin Scaling via Horizon Plaquette Capacity**]
:::

**I. Horizon Area and Binary-Plaquette Capacity**

For a positive global unimodular constant $\Lambda_{\mathrm{eff}} = 3/L_{\mathrm{dS}}^2$, the asymptotic de Sitter horizon has surface area $A_{\mathrm{dS}} = 4\pi L_{\mathrm{dS}}^2 = 12\pi/\Lambda_{\mathrm{eff}}$. Chapter 16's calibrated horizon bound assigns one binary plaquette per area $4\ell_P^2\ln 2$ (**Horizon Entropy Bound** <Ref id="16.2.2" label="§16.2.2" />), fixing total horizon capacity

$$
N_f^{\max} = \frac{A_{\mathrm{dS}}}{4\ell_P^2\ln 2} = \frac{3\pi}{\Lambda_{\mathrm{eff}}\ell_P^2\ln 2}.
$$

**II. Inversion to Macroscopic Vacuum Density**

Solving for $\Lambda_{\mathrm{eff}} = 3\pi/(N_f^{\max}\ell_P^2\ln 2)$ and dividing by $8\pi G = 8\pi\ell_P^2$ cancels $\pi$ identically and yields

$$
\rho_\Lambda = \frac{\Lambda_{\mathrm{eff}}}{8\pi\ell_P^2}
= \frac{3}{8\ln 2}\frac{1}{N_f^{\max}\ell_P^4}
= \frac{3}{8\ln 2}\frac{M_{\mathrm{Pl}}^4}{N_f^{\max}}.
$$

Evaluating at the Planck 2018 baseline $\rho_\Lambda = 2.520692 \times 10^{-47}\,\mathrm{GeV}^4 = 1.134524 \times 10^{-123} M_{\mathrm{Pl}}^4$ fixes $N_f^{\max} = 4.768614 \times 10^{122}$ binary plaquettes and Gibbons-Hawking entropy $S_{\mathrm{dS}}/k_B = N_f^{\max}\ln 2 = 3.305351 \times 10^{122}$ nats.

**III. Canonical Unimodular Four-Volume Fluctuation Scale**

In Henneaux-Teitelboim unimodular gravity (**Global Logical Time** <Ref id="1.3.3" label="§1.3.3" />), the cosmological constant is conjugate to spacetime four-volume $\mathcal{V}_4$ with Poisson counting fluctuation $\Delta\mathcal{V}_4 \sim \ell_P^2\sqrt{\mathcal{V}_4}$ in a causal set of $N_4 \sim \mathcal{V}_4/\ell_P^4$ elements. The resulting Sorkin uncertainty scale is

$$
\Delta\rho_\Lambda \sim \frac{M_{\mathrm{Pl}}^2}{\sqrt{\mathcal{V}_4}}.
$$

For the observable cosmic four-volume $\mathcal{V}_4 \sim H_0^{-4}$, $M_{\mathrm{Pl}}^2/\sqrt{H_0^{-4}} = M_{\mathrm{Pl}}^2 H_0^2 \approx 3.077 \times 10^{-46}\,\mathrm{GeV}^4 = 1.385 \times 10^{-122} M_{\mathrm{Pl}}^4$, matching the observed order of magnitude of $\rho_\Lambda$ naturally without circularly substituting $L_{\mathrm{dS}} = (H_0\sqrt{\Omega_\Lambda})^{-1}$ as a derivation of $\Omega_\Lambda$, while identifying the exact frozen global count $N_f^{\max}$ transparently as a single cosmological boundary condition.

Q.E.D.

**In Plain English:**  
Section 21.2.6.1 formalizes the properties of the QBD proof regarding horizon plaquette capacity and sorkin scale.

---

### 21.2.7 Proof: Cosmological Constant Scale {#21.2.7}

:::tip[**Complete Dark-Energy Resolution by Null-Cone Sequestering, Unimodular Closure, and Horizon Capacity**]
:::

**I. Structural UV Sequestering**

Emergent null-pencil gravity $(R_{\mu\nu} - \kappa T_{\mu\nu})k^\mu k^\nu = 0$ projects the field equations onto their trace-free part, annihilating every constant local Master Equation vacuum term $T_{\mu\nu}^{\mathrm{vac}} = -V(\rho^*)g_{\mu\nu}$ identically (**Null-Cone Ultraviolet Vacuum Sequestering** <Ref id="21.2.2" label="§21.2.2" />). Microscopic graph homeostasis remains dynamically stable at $\rho^* \approx 0.03706129$ ($J = -0.332922$) without sourcing Planck-scale curvature (**Master Equation Homeostasis and Relaxation** <Ref id="21.2.4" label="§21.2.4" />).

**II. Unimodular Integration Constant and Exact $w \equiv -1$**

Applying the contracted Bianchi identity and $\nabla^\mu T_{\mu\nu} = 0$ to the trace-free equations restores $\Lambda_{\mathrm{eff}}$ strictly as a spacetime-constant global integration constant ($\partial_\nu\Lambda_{\mathrm{eff}} = 0$, **Unimodular Constant and Vacuum Stress** <Ref id="21.2.3" label="§21.2.3" />). Substituting $\dot\rho_\Lambda = 0$ and $Q = 0$ into the FLRW energy balance fixes $w \equiv -1$ identically on shell (**Equation of State Parameter Invariance** <Ref id="21.2.5" label="§21.2.5" />).

**III. Binary-Plaquette Capacity Evaluation**

Relating the asymptotic de Sitter horizon area $A_{\mathrm{dS}} = 12\pi/\Lambda_{\mathrm{eff}}$ to Chapter 16's binary-plaquette capacity yields $\rho_\Lambda = \frac{3}{8\ln 2}M_{\mathrm{Pl}}^4/N_f^{\max}$ (**Horizon Plaquette Capacity and Sorkin Scale** <Ref id="21.2.6" label="§21.2.6" />). At $\rho_\Lambda = 2.521 \times 10^{-47}\,\mathrm{GeV}^4$, this fixes $N_f^{\max} = 4.7686 \times 10^{122}$ plaquettes ($S_{\mathrm{dS}}/k_B = 3.3054 \times 10^{122}$ nats), matching the Sorkin four-volume fluctuation scale $1.385 \times 10^{-122} M_{\mathrm{Pl}}^4$.

Q.E.D.

**In Plain English:**  
Section 21.2.7 formalizes the properties of the QBD proof regarding cosmological constant scale.

---

### 21.3.1 Theorem: Cosmic Coincidence Dynamical Resolution {#21.3.1}

:::info[**Matter-Vacuum Equality and Coexistence Duration via Autonomous Phase Flow**]
:::

Let a flat universe of separately conserved dust and constant vacuum energy expand from $a(0)=0$ to $a(t_0)=1$ and beyond, where the present density fractions are positive, sum to one and enter the following expansion law

$$
\begin{aligned}
H&=\dot a/a>0,\qquad H^2=H_0^2(\Omega_{m,0}a^{-3}+\Omega_{\Lambda,0}),\qquad H_0=H(t_0),\\
R&=\rho_m/\rho_{\mathrm{vac}},\qquad R_0=\Omega_{m,0}/\Omega_{\Lambda,0},\qquad z=a^{-1}-1,\\
H_\infty&=H_0\sqrt{\Omega_{\Lambda,0}},\qquad C=2/(3H_\infty).
\end{aligned}
$$

Then the trajectory of $\Omega_m=R/(1+R)$ is a heteroclinic orbit from $1$ to $0$ in $N=\ln a$, with acceleration beginning strictly before the unique matter-vacuum equality at the respective epochs

$$
\begin{aligned}
(a_{\mathrm{acc}},z_{\mathrm{acc}},t_{\mathrm{acc}})
&=\left((R_0/2)^{1/3},(2/R_0)^{1/3}-1,C\operatorname{arcsinh}(1/\sqrt2)\right),\\
(a_{\mathrm{eq}},z_{\mathrm{eq}},t_{\mathrm{eq}})
&=\left(R_0^{1/3},R_0^{-1/3}-1,C\operatorname{arcsinh}(1)\right).
\end{aligned}
$$

For every $b>1$ the coexistence band $1/b\le R\le b$ has widths

$$
\Delta\ln a=\frac23\ln b,\qquad
\Delta t(b)=C\left[\operatorname{arcsinh}\sqrt b-\operatorname{arcsinh}(1/\sqrt b)\right],
$$

and for $b=10$, $H_0=67.36\,\mathrm{km\,s^{-1}\,Mpc^{-1}}$ and $(\Omega_{m,0},\Omega_{\Lambda,0})=(0.3138,0.6862)$, the band contains today and spans approximately $1.535057$ e-folds or $18.1936\,\mathrm{Gyr}$.

**In Plain English:**  
Section 21.3.1 formalizes the properties of the QBD theorem regarding cosmic coincidence dynamical resolution.

---

### 21.3.2 Lemma: Autonomous Matter-Vacuum Expansion System {#21.3.2}

:::info[**Matter Fraction and Unique Equality via Separate Conservation**]
:::

Let $\rho_m,\rho_{\mathrm{vac}}>0$ satisfy $\dot\rho_m+3H\rho_m=0$ and $\dot\rho_{\mathrm{vac}}=0$ with $H=\dot a/a>0$ and $R=R_0>0$ at $a=1$. Then with primes denoting derivatives in $N=\ln a$,

$$
R=R_0e^{-3N},\qquad
\Omega_m'=-3\Omega_m(1-\Omega_m),
$$

and the interior solution approaches the repeller $1$ as $N\to-\infty$ and the attractor $0$ as $N\to+\infty$, crossing $\Omega_m=1/2$ exactly once, at $a_{\mathrm{eq}}=R_0^{1/3}$.

**In Plain English:**  
Section 21.3.2 formalizes the properties of the QBD lemma regarding autonomous matter-vacuum expansion system.

---

### 21.3.2.1 Proof: Autonomous Matter-Vacuum Expansion System {#21.3.2.1}

:::tip[**Autonomous Flow via the Density Ratio and Its Endpoint Limits**]
:::

**I. Conservation in logarithmic scale**

The separately conserved vacuum branch has $P_{\mathrm{vac}}=-\rho_{\mathrm{vac}}$ and $\dot\rho_{\mathrm{vac}}=0$ (**Equation of State Parameter Invariance** <Ref id="21.2.5" label="§21.2.5" />). Since $\dot N=\dot a/a=H>0$, the dust law gives $\rho_m'=\dot\rho_m/H=-3\rho_m$. Hence

$$
R'=\frac{\rho_m'\rho_{\mathrm{vac}}-\rho_m\rho_{\mathrm{vac}}'}{\rho_{\mathrm{vac}}^2}
=\frac{-3\rho_m\rho_{\mathrm{vac}}}{\rho_{\mathrm{vac}}^2}=-3R.
$$

Positivity permits division by $R$. Integrating $(\ln R)'=-3$ from $0$ to $N$ gives $\ln(R/R_0)=-3N$, so $R=R_0e^{-3N}=R_0a^{-3}$.

**II. Phase flow and endpoints**

Dividing numerator and denominator of $\rho_m/(\rho_m+\rho_{\mathrm{vac}})$ by $\rho_{\mathrm{vac}}$ gives $\Omega_m=R/(1+R)$ and $1-\Omega_m=1/(1+R)$. Therefore

$$
\Omega_m'=\frac{R'(1+R)-RR'}{(1+R)^2}
=\frac{-3R}{(1+R)^2}=-3\Omega_m(1-\Omega_m).
$$

The vector field vanishes only at $0$ and $1$ and is negative between them. For finite $N$, $0<R<\infty$, so $0<\Omega_m<1$. As $N\to-\infty$, $R\to\infty$ and $1-\Omega_m\to0$. As $N\to+\infty$, $R\to0$ and $\Omega_m\to0$. Every interior initial fraction $x$ occurs for $R_0=x/(1-x)>0$, so all such orbits leave the vicinity of $1$ and approach $0$ in forward time.

**III. Crossing**

The equation $R/(1+R)=1/2$ reduces to $2R=1+R$, hence $R=1$. Then $R_0e^{-3N}=1$ gives $3N=\ln R_0$ and $a=e^N=R_0^{1/3}$ (**Cosmic Coincidence Dynamical Resolution** <Ref id="21.3.1" label="§21.3.1" />). Strict decrease excludes a second crossing.

Q.E.D.

**In Plain English:**  
Section 21.3.2.1 formalizes the properties of the QBD proof regarding autonomous matter-vacuum expansion system.

---

### 21.3.3 Lemma: Exact Flat-$\Lambda$CDM Crossover Cosmic Age {#21.3.3}

:::info[**Cosmic Age at a Given Density Ratio via the Flat Friedmann Integral**]
:::

Let $H(a)=H_0\sqrt{\Omega_{m,0}a^{-3}+\Omega_{\Lambda,0}}$ with positive parameters and $t(0)=0$ by continuity in $a$. Then the elapsed cosmic time to $a>0$ is

$$
t(a)=\frac{2}{3H_0\sqrt{\Omega_{\Lambda,0}}}
\operatorname{arcsinh}\left(\sqrt{\frac{\Omega_{\Lambda,0}}{\Omega_{m,0}}}\,a^{3/2}\right)
=C\operatorname{arcsinh}(R^{-1/2}).
$$

**In Plain English:**  
Section 21.3.3 formalizes the properties of the QBD lemma regarding exact flat-$\lambda$cdm crossover cosmic age.

---

### 21.3.3.1 Proof: Exact Flat-$\Lambda$CDM Crossover Cosmic Age {#21.3.3.1}

:::tip[**Evaluation of the Age Integral via the Inverse Square Root of the Density Ratio**]
:::

**I. Lower endpoint**

Since $\dot a=aH>0$ (**Cosmic Coincidence Dynamical Resolution** <Ref id="21.3.1" label="§21.3.1" />), the change of variable from time to scale factor has derivative $\mathrm dt/\mathrm da=1/(aH)$ (**Autonomous Matter-Vacuum Expansion System** <Ref id="21.3.2" label="§21.3.2" />). For $x>0$ the square root in $H(x)$ factors as $x^{-3/2}\sqrt{\Omega_{m,0}+\Omega_{\Lambda,0}x^3}$. Thus

$$
t(a)=\int_0^a\frac{\mathrm dx}{xH(x)}
=\frac1{H_0}\int_0^a\frac{x^{1/2}\,\mathrm dx}{\sqrt{\Omega_{m,0}+\Omega_{\Lambda,0}x^3}}.
$$

The omitted time below a cutoff $\epsilon>0$ is bounded above by
$\int_0^\epsilon x^{1/2}\,\mathrm dx/(H_0\sqrt{\Omega_{m,0}})=2\epsilon^{3/2}/(3H_0\sqrt{\Omega_{m,0}})\to0$.

**II. Change of variable**

For $u=\sqrt{\Omega_{\Lambda,0}/\Omega_{m,0}}\,x^{3/2}$,

$$
\begin{aligned}
\mathrm du&=\frac32\sqrt{\frac{\Omega_{\Lambda,0}}{\Omega_{m,0}}}\,x^{1/2}\mathrm dx,
&x^{1/2}\mathrm dx&=\frac23\sqrt{\frac{\Omega_{m,0}}{\Omega_{\Lambda,0}}}\,\mathrm du,\\
\Omega_{m,0}+\Omega_{\Lambda,0}x^3&=\Omega_{m,0}(1+u^2),
&u(a)^2&=a^3/R_0=1/R(a).
\end{aligned}
$$

The upper endpoint uses the ratio law (**Autonomous Matter-Vacuum Expansion System** <Ref id="21.3.2" label="§21.3.2" />). The lower endpoint is $u(0)=0$. Cancelling the factor $\sqrt{\Omega_{m,0}}$ gives

$$
t(a)=\frac{2\sqrt{\Omega_{m,0}/\Omega_{\Lambda,0}}}{3H_0\sqrt{\Omega_{m,0}}}
\int_0^{u(a)}\frac{\mathrm du}{\sqrt{1+u^2}}
=C\int_0^{u(a)}\frac{\mathrm du}{\sqrt{1+u^2}}.
$$

**III. Antiderivative and special epochs**

For $A(u)=\ln(u+\sqrt{1+u^2})=\operatorname{arcsinh}u$,

$$
A'(u)=\frac{1+u/\sqrt{1+u^2}}{u+\sqrt{1+u^2}}
=\frac{\sqrt{1+u^2}+u}{\sqrt{1+u^2}(u+\sqrt{1+u^2})}
=\frac1{\sqrt{1+u^2}}.
$$

Since $A(0)=\ln1=0$, the integral equals $A(u(a))$. At equality $u=1$, so $t_{\mathrm{eq}}=C\ln(1+\sqrt2)$. At $a=1$ the argument is $R_0^{-1/2}$ and $t_0=C A(R_0^{-1/2})$.

Q.E.D.

**In Plain English:**  
Section 21.3.3.1 formalizes the properties of the QBD proof regarding exact flat-$\lambda$cdm crossover cosmic age.

---

### 21.3.4 Lemma: Extended Crossover Epoch Duration {#21.3.4}

:::info[**Coexistence Width in Logarithmic Scale and Cosmic Time via Reciprocal Thresholds**]
:::

Let $R=R_0a^{-3}$ and $t(a)=C\operatorname{arcsinh}(R^{-1/2})$ with $R_0,C>0$. For $b>1$ the band $1/b\le R\le b$ is exactly $a_-\le a\le a_+$, where

$$
a_-=(R_0/b)^{1/3},\qquad a_+=(bR_0)^{1/3}.
$$

Its logarithmic width is $2\ln b/3$ and its duration is $C[\operatorname{arcsinh}\sqrt b-\operatorname{arcsinh}(1/\sqrt b)]$.

**In Plain English:**  
Section 21.3.4 formalizes the properties of the QBD lemma regarding extended crossover epoch duration.

---

### 21.3.4.1 Proof: Extended Crossover Epoch Duration {#21.3.4.1}

:::tip[**Band Endpoints via Monotonicity and Elapsed Time via the Age Difference**]
:::

**I. Locating the interval**

The ratio decreases with $a$ (**Autonomous Matter-Vacuum Expansion System** <Ref id="21.3.2" label="§21.3.2" />). Multiplication by $a^3>0$ preserves both inequalities,

$$
1/b\le R_0a^{-3}\le b
\iff a^3/b\le R_0\le ba^3
\iff R_0/b\le a^3\le bR_0.
$$

The cube root is strictly increasing, giving the stated endpoints.

**II. Logarithmic width**

The endpoint logarithms are $(\ln R_0-\ln b)/3$ and $(\ln R_0+\ln b)/3$. Subtraction gives

$$
\Delta\ln a=\frac{\ln R_0+\ln b-\ln R_0+\ln b}{3}
=\frac{2\ln b}{3}.
$$

**III. Elapsed time**

The squared argument of the age function is $a^3/R_0$ (**Exact Flat-$\Lambda$CDM Crossover Cosmic Age** <Ref id="21.3.3" label="§21.3.3" />). At entry it is $(R_0/b)/R_0=1/b$, and at exit it is $(bR_0)/R_0=b$. Thus

$$
\begin{aligned}
t_-&=C\operatorname{arcsinh}(1/\sqrt b),\qquad
t_+=C\operatorname{arcsinh}\sqrt b,\\
\Delta t(b)&=t_+-t_-=\frac{2}{3H_\infty}
\left[\operatorname{arcsinh}\sqrt b-\operatorname{arcsinh}(1/\sqrt b)\right]>0.
\end{aligned}
$$

Indeed $\sqrt b>1/\sqrt b$ and the derivative of $\operatorname{arcsinh}$ is positive. The duration depends only on $b$ and $H_\infty$. Flatness constrains the partition by $\Omega_{m,0}=1-\Omega_{\Lambda,0}$, so a change of partition at fixed $H_0$ also changes $H_\infty$.

Q.E.D.

**In Plain English:**  
Section 21.3.4.1 formalizes the properties of the QBD proof regarding extended crossover epoch duration.

---

### 21.3.4.2 Calculation: Coincidence Phase Portrait Integration {#21.3.4.2}

:::note[**Numerical Verification of Crossing Ages and Band Duration via Adaptive Quadrature**]
:::

Verification of **Extended Crossover Epoch Duration** <Ref id="21.3.4.1" label="§21.3.4.1" /> is based on the following protocols:

1.  **Initialization:** Both partitions use $H_0=67.36\,\mathrm{km\,s^{-1}\,Mpc^{-1}}$ and $b=10$. The table samples entry, $R=2$ (acceleration onset), equality, today and exit.
2.  **Execution:** Adaptive quadrature integrates $1/(aH)$ from zero to each epoch and separately from entry to exit. The analytic ages use the inverse hyperbolic sine (**Exact Flat-$\Lambda$CDM Crossover Cosmic Age** <Ref id="21.3.3" label="§21.3.3" />).
3.  **Metric:** The maximum of the relative discrepancies in ages, duration and logarithmic width and the direct discrepancy in $t_{\mathrm{acc}}/t_{\mathrm{eq}}$ must be at most $10^{-11}$. The same tolerance applies to the estimated quadrature error in Hubble units.

```python
# §21.3.4.2 — Coincidence Phase Portrait Integration
from math import asinh, log, sqrt
from pathlib import Path

from scipy.integrate import quad

hubble_time = 3.085677581e22 / (67.36 * 1000) / (365.25 * 86400 * 1e9)
lines = [f"Hubble time = {hubble_time:.10f} Gyr"]


def verify(matter, vacuum, b):
    ratio = matter / vacuum
    scale = 2 * hubble_time / (3 * sqrt(vacuum))
    start, end = (ratio / b)**(1/3), (ratio * b)**(1/3)
    equal, onset = ratio**(1/3), (ratio / 2)**(1/3)

    def age(a):
        return scale * asinh(sqrt(a**3 / ratio))

    def elapsed(left, right):
        def integrand(x):
            return 1 / (x * sqrt(matter / x**3 + vacuum))

        value, error = quad(integrand, left, right, epsabs=1e-13, epsrel=1e-13)
        if error > 1e-11:
            raise ArithmeticError("Quadrature tolerance exceeded")
        return hubble_time * value

    epochs = [("Entry", start), ("Onset", onset), ("Equality", equal),
              ("Today", 1.0), ("Exit", end)]
    lines.extend(["-" * 84, f"Matter={matter:.4f}  Vacuum={vacuum:.4f}  b={b:g}"
                  f"  2/(3 H_inf)={scale:.10f} Gyr",
                  "Epoch              a            z          R      Omega_m"
                  "    Age (Gyr)   Quad (Gyr)"])
    errors = []
    for label, a in epochs:
        r = ratio / a**3
        analytic, numeric = age(a), elapsed(0, a)
        errors.append(abs(numeric / analytic - 1))
        lines.append(f"{label:9} {a:11.8f} {1/a-1:+12.8f} {r:10.6f}"
                     f" {r/(1+r):12.8f} {analytic:12.8f} {numeric:12.8f}")

    width = 2 * log(b) / 3
    duration = scale * (asinh(sqrt(b)) - asinh(1 / sqrt(b)))
    direct = elapsed(start, end)
    errors.extend([abs(direct / duration - 1), abs(log(end/start) / width - 1),
                   abs(age(onset) / age(equal) - asinh(1/sqrt(2)) / asinh(1))])
    if max(errors) > 1e-11:
        raise ArithmeticError("Crossover check failed")
    lines.extend([f"t_acc/t_eq={age(onset)/age(equal):.10f}  Delta ln a={width:.10f}",
                  f"Duration (Gyr)  formula={duration:.8f}  direct={direct:.8f}",
                  f"Maximum discrepancy={max(errors):.2e}"])


if __name__ == "__main__":
    verify(0.3138, 0.6862, 10)
    verify(0.5000, 0.5000, 10)
    lines.extend(["-" * 84, "status: pass", "-" * 84])
    output = "\n".join(lines)
    print(output)
    Path("code/repo/python/outputs/21.3.4.2.txt").write_text(output + "\n", encoding="utf8")
```

**Simulation Results:**
```text
Hubble time = 14.5159177780 Gyr
------------------------------------------------------------------------------------
Matter=0.3138  Vacuum=0.6862  b=10  2/(3 H_inf)=11.6822873300 Gyr
Epoch              a            z          R      Omega_m    Age (Gyr)   Quad (Gyr)
Entry      0.35760266  +1.79639977  10.000000   0.90909091   3.63530880   3.63530880
Onset      0.61149195  +0.63534451   2.000000   0.66666667   7.69254028   7.69254028
Equality   0.77043158  +0.29797380   1.000000   0.50000000  10.29645949  10.29645949
Today      1.00000000  +0.00000000   0.457301   0.31380000  13.81927694  13.81927694
Exit       1.65984452  -0.39753393   0.100000   0.09090909  21.82895109  21.82895109
t_acc/t_eq=0.7471053798  Delta ln a=1.5350567287
Duration (Gyr)  formula=18.19364229  direct=18.19364229
Maximum discrepancy=4.44e-16
------------------------------------------------------------------------------------
Matter=0.5000  Vacuum=0.5000  b=10  2/(3 H_inf)=13.6857385279 Gyr
Epoch              a            z          R      Omega_m    Age (Gyr)   Quad (Gyr)
Entry      0.46415888  +1.15443469  10.000000   0.90909091   4.25874525   4.25874525
Onset      0.79370053  +0.25992105   2.000000   0.66666667   9.01177071   9.01177071
Equality   1.00000000  +0.00000000   1.000000   0.50000000  12.06224846  12.06224846
Today      1.00000000  +0.00000000   1.000000   0.50000000  12.06224846  12.06224846
Exit       2.15443469  -0.53584112   0.100000   0.09090909  25.57250207  25.57250207
t_acc/t_eq=0.7471053798  Delta ln a=1.5350567287
Duration (Gyr)  formula=21.31375682  direct=21.31375682
Maximum discrepancy=8.88e-16
------------------------------------------------------------------------------------
status: pass
------------------------------------------------------------------------------------
```

**In Plain English:**  
Section 21.3.4.2 formalizes the properties of the QBD calculation regarding coincidence phase portrait integration.

---

### 21.3.5 Proof: Cosmic Coincidence Dynamical Resolution {#21.3.5}

:::tip[**Ordering Acceleration and Equality via the Friedmann Derivative and the Age Integral**]
:::

**I. Equality and the asymptotic states**

The conserved dust and vacuum obey $R=R_0a^{-3}$ (**Autonomous Matter-Vacuum Expansion System** <Ref id="21.3.2" label="§21.3.2" />). The age $C\operatorname{arcsinh}(a^{3/2}/\sqrt{R_0})$ increases from zero without bound, since its logarithmic form exceeds $C\ln(a^{3/2}/\sqrt{R_0})$ for $a>0$ (**Exact Flat-$\Lambda$CDM Crossover Cosmic Age** <Ref id="21.3.3" label="§21.3.3" />). Thus $N$ runs over the real line, realizing the full orbit between the two fixed points. At its unique crossing $R=1$,

$$
a_{\mathrm{eq}}^3=R_0,\qquad
z_{\mathrm{eq}}=\frac1{R_0^{1/3}}-1,\qquad
t_{\mathrm{eq}}=C\operatorname{arcsinh}(1).
$$

**II. Sign of the acceleration**

Differentiating the assumed Friedmann law in cosmic time and using $\dot a=aH$ gives

$$
2H\dot H=-3H_0^2\Omega_{m,0}a^{-4}\dot a
=-3H_0^2\Omega_{m,0}a^{-3}H.
$$

Since $H>0$, division by $2 H(t)$ gives $\dot H=-3H_0^2\Omega_{m,0}a^{-3}/2$. Also $\dot H=(a\ddot a-\dot a^2)/a^2=\ddot a/a-H^2$. Hence

$$
\begin{aligned}
\frac{\ddot a}{a}
&=H^2+\dot H
=H_0^2\left(\Omega_{m,0}a^{-3}+\Omega_{\Lambda,0}
-\frac32\Omega_{m,0}a^{-3}\right)\\
&=H_0^2\left(\Omega_{\Lambda,0}-\frac12\Omega_{m,0}a^{-3}\right)
=H_\infty^2(1-R/2).
\end{aligned}
$$

The sign changes from negative to positive exactly once as $R$ decreases through $2$. Solving $R_0a^{-3}=2$ gives $a_{\mathrm{acc}}^3=R_0/2$, hence $a_{\mathrm{acc}}=2^{-1/3}a_{\mathrm{eq}}<a_{\mathrm{eq}}$ and $z_{\mathrm{acc}}=(2/R_0)^{1/3}-1$. The age argument is now $\sqrt{(R_0/2)/R_0}=1/\sqrt2$, so

$$
\frac{t_{\mathrm{acc}}}{t_{\mathrm{eq}}}
=\frac{C\operatorname{arcsinh}(1/\sqrt2)}{C\operatorname{arcsinh}(1)}
=\frac{\ln((1+\sqrt3)/\sqrt2)}{\ln(1+\sqrt2)}
\approx\frac{0.65847894846}{0.88137358702}\approx0.74710538.
$$

**III. Baseline evaluation**

With the length conversion used for the vacuum scale (**Cosmological Constant Scale** <Ref id="21.2.7" label="§21.2.7" />) and $365.25$ days per year,

$$
\begin{aligned}
H_0^{-1}&=\frac{3.085677581\times10^{22}}{67.36\times10^3}
\frac{1}{365.25\times86400\times10^9}\,\mathrm{Gyr}
\approx14.5159177780\,\mathrm{Gyr},\\
C&=\frac{2H_0^{-1}}{3\sqrt{0.6862}}\approx11.6822873300\,\mathrm{Gyr},
& R_0&=\frac{0.3138}{0.6862}\approx0.4573010784.
\end{aligned}
$$

The two crossings and today's age follow from the unrounded inputs. Intermediate values below are displayed to show the evaluation.

$$
\begin{aligned}
a_{\mathrm{acc}}&=(0.3138/1.3724)^{1/3}\approx0.61149195,
&z_{\mathrm{acc}}&=(1.3724/0.3138)^{1/3}-1\approx0.63534451,\\
a_{\mathrm{eq}}&=(0.3138/0.6862)^{1/3}\approx0.77043158,
&z_{\mathrm{eq}}&=(0.6862/0.3138)^{1/3}-1\approx0.29797380.
\end{aligned}
$$

$$
\begin{aligned}
t_{\mathrm{acc}}&\approx11.6822873300(0.65847894846)\,\mathrm{Gyr}\approx7.69254028\,\mathrm{Gyr},\\
t_{\mathrm{eq}}&\approx11.6822873300(0.88137358702)\,\mathrm{Gyr}\approx10.29645949\,\mathrm{Gyr},\\
t_0&=C\ln\left(\frac{\sqrt{0.6862}+\sqrt{0.6862+0.3138}}{\sqrt{0.3138}}\right)
\approx C(1.18292561652)\approx13.81927694\,\mathrm{Gyr}.
\end{aligned}
$$

**IV. Coexistence**

The band widths follow for every $b>1$ by applying **Extended Crossover Epoch Duration** <Ref id="21.3.4" label="§21.3.4" /> to this orbit. For $b=10$, $0.1<R_0<10$ places today inside the band. The endpoint arguments give

$$
\begin{aligned}
\Delta\ln a&=\frac23\ln10\approx\frac23(2.302585093)\approx1.535057,\\
\Delta t(10)&=C\left[\ln(\sqrt{10}+\sqrt{11})-\ln((1+\sqrt{11})/\sqrt{10})\right]\\
&\approx11.6822873300(1.86855112110-0.31118125186)\,\mathrm{Gyr}
\approx18.1936\,\mathrm{Gyr}.
\end{aligned}
$$

Q.E.D.

**In Plain English:**  
Section 21.3.5 formalizes the properties of the QBD proof regarding cosmic coincidence dynamical resolution.

---
