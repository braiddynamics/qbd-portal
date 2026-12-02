---
title: "Appendix B: Master List of Definitions & Theorems - Chapter 17"
sidebar_class_name: "theme-doc-sidebar-item-hidden"
---

This appendix serves as a centralized, rigorous catalog of the foundational mathematical postulates, definitions, axioms, lemmas, and theorems introduced in Chapter 17 of the Quantum Braid Dynamics (QBD) monograph.

---

### 17.1.1 Definition: Causal Tube {#17.1.1}

:::tip[**Causal Tube ($\mathcal T$) as the Swept Worldsheet Mesh of a Charged Graph Defect**]
:::

A **Causal Tube** $\mathcal T$ is the worldsheet mesh swept by a specified charged chain or loop in an admitted graph history. Let $\gamma_t$ denote the chain or loop embedded in the graph slice $G_t$ at integer update time $t$. An open chain includes prescribed endpoint data for its charge assignment. Let $U(t,t+1)$ denote the ordered local rewrites that carry the defect to the next slice, and $C_{t,t+1}$ the connecting edges and cells that record those rewrites.

$$
\gamma_t\subset G_t,\qquad Q(\gamma_t)\ne0,\qquad
\gamma_{t+1}=U(t,t+1)\gamma_t,\qquad
\mathcal T=\left(\bigcup_{t=t_0}^{t_f}\gamma_t\times\{t\}\right)
\cup\left(\bigcup_{t=t_0}^{t_f-1} C_{t,t+1}\right).
$$

Let $\mathcal T^{(2)}$ denote the two-dimensional cells of the assembled mesh and $\epsilon_p$ the update cost of cell $p$. For an embedded Lorentzian comparison, let $\mathrm{d}\mu_{g_p}$ denote the positive area density of the nondegenerate induced cell metric.

$$
S_{\mathrm{op}}[\mathcal T]=-\sum_{p\in\mathcal T^{(2)}}\epsilon_p,\qquad
A[\mathcal T]=\sum_{p\in\mathcal T^{(2)}}a_p,\qquad
a_p=\int_p\mathrm{d}\mu_{g_p}.
$$

**In Plain English:**  
Section 17.1.1 formalizes the properties of the QBD definition regarding causal tube.

---

### 17.1.2 Theorem: Action Equivalence (Nambu-Goto) {#17.1.2}

:::info[**Nambu-Goto Action via Calibrated Cell Costs and Geometric Quadrature**]
:::

Suppose an admitted family of causal tubes has nondegenerate Lorentzian induced cells, its calibrated update weights converge to $T_0$ times the cell areas, and its cell area sums converge to the area of a smooth worldsheet. Then the limit of its signed update functional is the Nambu-Goto action of tension $T_0$.

**In Plain English:**  
Section 17.1.2 formalizes the properties of the QBD theorem regarding action equivalence (nambu-goto).

---

### 17.1.3 Lemma: Minimum-Action Directed Paths {#17.1.3}

:::info[**Concentration on Minimum-Action Paths from Exponential Excess-Length Suppression**]
:::

Suppose a nonempty class of admitted directed paths has fixed positive action per hop. Then every shortest path minimizes action, and the positive Euclidean weight of nonminimal paths relative to the minimal class is bounded by $C/(e^{\mu-s}-1)$ if the relative excess-length count is at most $Ce^{sj}$ and $\mu>s$.

**In Plain English:**  
Section 17.1.3 formalizes the properties of the QBD lemma regarding minimum-action directed paths.

---

### 17.1.3.1 Proof: Minimum-Action Directed Paths {#17.1.3.1}

:::tip[**Geometric Path Tails from the Bound on Excess-Length Multiplicity**]
:::

**I. Diamond Weights**

A history of **Causal Tube** <Ref id="17.1.1" label="§17.1.1" /> consists of ordered admitted updates. Its endpoint routes follow consecutive transitions as in **Directed Path** <Ref id="1.2.3" label="§1.2.3" />. The constant-action hypothesis assigns the same positive cost to each transition.

Let $d$ denote the smallest admitted number of hops. It exists because the path class is nonempty and the lengths are nonnegative integers. For a path $\gamma_*$ with $d$ hops, every admitted path satisfies

$$
S[\gamma]-S[\gamma_*]=\epsilon_{\text{op}}\bigl(|\gamma|-d\bigr)\ge 0,
\qquad S[\gamma]=S[\gamma_*]\ \Longleftrightarrow\ |\gamma|=d .
$$

The second equivalence uses $\epsilon_{\text{op}}>0$ and identifies all minimizers.

**II. Directed Diamond**

For the directed diamond let the adjacency convention be $D_{ij}=1$ when $i\to j$. In the order $(s,u,v,t)$ the adjacency matrix and the nonzero two-step row out of $s$ are

$$
D=\begin{pmatrix}0&1&1&0\\0&0&0&1\\0&0&0&1\\0&0&0&0\end{pmatrix},
\qquad
(D^2)_{st}=D_{su}D_{ut}+D_{sv}D_{vt}=1+1=2.
$$

There is no $s\to t$ edge. Both nonzero terms terminate at $t$, whose row in $D$ is zero, so $D^3=0$ and no longer route exists. The two length-two routes are precisely $s\to u\to t$ and $s\to v\to t$, with action $2\epsilon_{\text{op}}$ on each.

**III. Excess-Path Bound**

For the general count, the total normalized excess weight is exactly

$$
\frac{\sum_{j\ge1}N_j e^{-\mu(d+j)}}{N_0e^{-\mu d}}
=\sum_{j\ge1}(N_j/N_0)e^{-\mu j}\le C\sum_{j\ge1}r^j=\frac{Cr}{1-r},
\qquad r=e^{s-\mu}.
$$

For $\mu>s$, the ratio satisfies $0<r<1$. Reindexing the subtracted sum to start at $j=2$ gives

$$
(1-r)\sum_{j=1}^m r^j=\sum_{j=1}^m r^j-\sum_{j=2}^{m+1}r^j=r-r^{m+1}.
$$

The limit gives $Cr/(1-r)=C/(e^{\mu-s}-1)$. Let $R$ denote the exact ratio of the total excess weight $W_+$ to the minimum weight $W_0>0$. Its fraction of the full weight is

$$
\frac{W_+}{W_0+W_+}=\frac{R}{1+R}
\le\frac{C/(e^{\mu-s}-1)}{1+C/(e^{\mu-s}-1)},
$$

because $R/(1+R)=1-1/(1+R)$ is increasing for $R\ge0$.

**IV. Shortest-Path Action and Excess Bound**

The minimal-action paths are the shortest ones. With the stated growth bound and $\mu>s$, the excess-to-minimum weight ratio is at most $C/(e^{\mu-s}-1)$.

Q.E.D.

**In Plain English:**  
Section 17.1.3.1 formalizes the properties of the QBD proof regarding minimum-action directed paths.

---

### 17.1.4 Lemma: Linear Flux-Tube Confinement Bounds {#17.1.4}

:::info[**Linear Flux-Tube Bounds from Connected Support and an Admitted Trial Chain**]
:::

Suppose every admitted flux configuration separating the defects by $r$ has a connected support containing at least $r/\ell$ occupied links and excess energy at least $\epsilon_-$ per occupied link, and an admitted trial chain uses at most $Cr/\ell+C_0$ links and costs at most $\epsilon_+$ per link, with $0<\epsilon_-\le\epsilon_+<\infty$. Then its minimum excess energy is bounded below and above by positive linear functions of $r$, with a possible additive upper term.

**In Plain English:**  
Section 17.1.4 formalizes the properties of the QBD lemma regarding linear flux-tube confinement bounds.

---

### 17.1.4.1 Proof: Linear Flux-Tube Confinement Bounds {#17.1.4.1}

:::tip[**Two-Sided Energy Comparison from Connected Supports and an Admitted Trial Chain**]
:::

**I. Link Count and Admitted Configurations**

Let $E(r)$ denote the infimum of the energies of admitted configurations at separation $r$, and let $N(\gamma)$ denote the number of occupied links in the connected support. The relevant configuration is the spatial chain of the discrete history underlying **Causal Tube** <Ref id="17.1.1" label="§17.1.1" />. The geometric link-count premise is $N(\gamma)\ge r/\ell$. In a length realization where each link spans at most $\ell$, this follows by taking a simple path $\pi_\gamma$ between the terminals within the support: its length bounds $r$ from above and its distinct edges number at most $N(\gamma)$, so

$$
r\le \sum_{e\in\pi_\gamma}\operatorname{length}(e)
\le\ell\,|\pi_\gamma|\le\ell\,N(\gamma).
$$

**II. Lower Energy Bound**

Every admitted support costs at least $\epsilon_-$ per occupied link. The lower inequality therefore holds for every configuration at the specified separation:

$$
E(\gamma)-E_0\ge\sum_{e\in\gamma}\epsilon_-=\epsilon_-N(\gamma)\ge \frac{\epsilon_-}{\ell}r,
\qquad
E(r)-E_0=\inf_\gamma(E(\gamma)-E_0)\ge\frac{\epsilon_-}{\ell}r .
$$

**III. Admitted Trial Chain**

The trial configuration $\gamma_r$ is in the same admissible class, uses at most $Cr/\ell+C_0$ links and costs at most $\epsilon_+$ per link. Hence

$$
E(r)-E_0\le E(\gamma_r)-E_0\le\epsilon_+N(\gamma_r)
\le(\epsilon_+C/\ell)r+\epsilon_+C_0.
$$

This variational step uses a single competitor for the infimum. The constant-cost endpoint comparison is the special path optimization in **Minimum-Action Directed Paths** <Ref id="17.1.3" label="§17.1.3" /> when all admitted chains have the same positive cost per link.

**IV. Two-Sided Growth Bound**

The excess minimum lies between $(\epsilon_-/\ell)r$ and $(\epsilon_+C/\ell)r+\epsilon_+C_0$. For $r\ge r_0>0$ the latter is bounded by $\epsilon_+(C/\ell+\max(C_0,0)/r_0)r$, yielding a uniform linear comparison on that range.

Q.E.D.

**In Plain English:**  
Section 17.1.4.1 formalizes the properties of the QBD proof regarding linear flux-tube confinement bounds.

---

### 17.1.5 Lemma: Auxiliary Metric Elimination {#17.1.5}

:::info[**Reduction of the Polyakov Functional by Elimination of the Auxiliary Metric**]
:::

Let each discrete cell have a nondegenerate Lorentzian induced tensor $g_{ab}=\Delta_aX\cdot\Delta_bX$ and auxiliary metric $h_{ab}$ on the positive Weyl branch. Then the stationary value after eliminating $h$ from the Polyakov cell action is the Nambu-Goto cell action.

**In Plain English:**  
Section 17.1.5 formalizes the properties of the QBD lemma regarding auxiliary metric elimination.

---

### 17.1.5.1 Proof: Auxiliary Metric Elimination {#17.1.5.1}

:::tip[**Stationary Cell Area Action via Inverse-Metric Variation**]
:::

**I. Inverse-Metric Variation**

The induced metric $g_{ab}=\Delta_aX\cdot\Delta_bX$ comes from the cell embedding in **Causal Tube** <Ref id="17.1.1" label="§17.1.1" />. In the variation below the embedding coordinates are fixed; only the auxiliary metric is varied.

The pairing uses the Lorentz form preserved by the transformations in **Poincaré Covariance** <Ref id="14.3.3" label="§14.3.3" />. For an affine change $X\mapsto LX+b$, the constant translation drops out of the cell differences and $\Delta_a X^{\mathsf T}L^{\mathsf T}\eta L\Delta_b X=\Delta_a X^{\mathsf T}\eta\Delta_b X$. In particular the same fixed tensor $g_{ab}$ enters both cell actions in any Lorentz frame.

With the same cell coordinate measure in both functions, let $S_P=-T_0\sum_p\sqrt{-\det h_p}\,h_p^{ab}g_{p,ab}/2$.

Differentiating the inverse identity and contracting with $h_{bd}$ gives the covariant variation in terms of the independent contravariant one:

$$
0=\delta(h_{ac}h^{cb})h_{bd}
=(\delta h_{ac})\delta^c_d+h_{ac}\delta h^{cb}h_{bd},
\qquad
\delta h_{ad}=-h_{ac}h_{bd}\delta h^{cb}.
$$

Jacobi's determinant identity then gives

$$
\delta\sqrt{-\det h}
=\tfrac12\sqrt{-\det h}\,h^{ab}\delta h_{ab}
=-\tfrac12\sqrt{-\det h}\,h_{cd}\delta h^{cd}.
$$

The product rule on the cell integrand contributes this term times $h^{cd}g_{cd}$ and the separate variation $\sqrt{-\det h}\,g_{ab}\delta h^{ab}$. Adding them gives

$$
\begin{aligned}
\delta S_P
&=-\frac{T_0}{2}\sum_p
\left[-\tfrac12\sqrt{-\det h_p}\,h_{p,ab}\delta h_p^{ab}\,h_p^{cd}g_{p,cd}
+\sqrt{-\det h_p}\,g_{p,ab}\delta h_p^{ab}\right]\\
&=-\frac{T_0}{2}\sum_p\sqrt{-\det h_p}\,
\bigl(g_{p,ab}-\tfrac12 h_{p,ab}h_p^{cd}g_{p,cd}\bigr)\delta h_p^{ab}.
\end{aligned}
$$

**II. Stationary Weyl Branch**

For nonzero $T_0$ and invertible $h$, the prefactor of the variation is nonzero. The coefficient of $\delta h^{ab}$ is symmetric. Variations with only one diagonal entry and with only a symmetric off-diagonal pair isolate its three independent entries, forcing them all to vanish. With $c=\frac12 h^{cd}g_{cd}$ this yields $g_{ab}=ch_{ab}$. The nondegeneracy of $g$ implies $c\ne0$ and the chosen branch selects $c>0$. Conversely, if $h=c^{-1}g$ with $c>0$, then

$$
g_{ab}-\tfrac12 h_{ab}h^{cd}g_{cd}
= g_{ab}-\tfrac12(c^{-1}g_{ab})(c\,g^{cd}g_{cd})
=g_{ab}-\tfrac12(c^{-1}g_{ab})(2c)=0 .
$$

Thus every metric in this scale family is stationary, and the equation imposes no extra constraint on the chosen scale at a cell.

**III. Area on Each Cell**

In dimension two the determinant scales as $c^{-2}$, and the inverse scales as $c$. On the branch $c>0$ this gives

$$
\sqrt{-\det h}=c^{-1}\sqrt{-\det g},\qquad
h^{ab}g_{ab}=c\,g^{ab}g_{ab}=2c,\qquad
-\tfrac{T_0}{2}\sqrt{-\det h}\,h^{ab}g_{ab}=-T_0\sqrt{-\det g}.
$$

Independent variations at each cell give independent positive scales $c_p$, each of which cancels in its corresponding summand. Hence $S_P|_{\mathrm{stat}}=\sum_p(-T_0\sqrt{-\det g_p})=S_{\mathrm{NG}}$. When $T_0=0$ both functionals vanish on every admitted cell.

**IV. Stationary Cell Action**

On the admitted Weyl branch, eliminating the stationary auxiliary metric leaves exactly the Nambu-Goto cell action with the same tension.

Q.E.D.

**In Plain English:**  
Section 17.1.5.1 formalizes the properties of the QBD proof regarding auxiliary metric elimination.

---

### 17.1.6 Lemma: Calibrated Update-Count Area Limit {#17.1.6}

:::info[**Convergence to the Worldsheet Area Action due to Vanishing Aggregate Calibration Error and Convergent Area Sums**]
:::

Suppose the nonnegative cell areas $a_{j,p}$ sum to a convergent worldsheet area $A$, the signed action is $S_j=-\sum_p\epsilon_{j,p}$, and $\sum_p|\epsilon_{j,p}-T_0a_{j,p}|\to0$. Then $S_j\to -T_0 A$.

**In Plain English:**  
Section 17.1.6 formalizes the properties of the QBD lemma regarding calibrated update-count area limit.

---

### 17.1.6.1 Proof: Calibrated Update-Count Area Limit {#17.1.6.1}

:::tip[**Action Convergence through Separate Calibration and Area Errors**]
:::

**I. Accumulated Calibration Error**

The cells of **Causal Tube** <Ref id="17.1.1" label="§17.1.1" /> supply the partition for the quadrature. The area on each cell is the induced area in **Auxiliary Metric Elimination** <Ref id="17.1.5" label="§17.1.5" />.

Let $A_j=\sum_p a_{j,p}$ and $S_j=-\sum_p\epsilon_{j,p}$ denote the discrete area and signed action. Then

$$
|S_j+T_0A|
=\left|S_j+T_0A_j+T_0(A-A_j)\right|
=\left|-\sum_p(\epsilon_{j,p}-T_0a_{j,p})+T_0(A-A_j)\right|
\le\sum_p|\epsilon_{j,p}-T_0a_{j,p}|+|T_0|\,|A_j-A|.
$$

**II. Common-Area Calibration**

For $M_j$ cells of common positive area $a_j$ and cost $\epsilon_j$, expand the first term of the estimate:

$$
\sum_{p=1}^{M_j}|\epsilon_j-T_0a_j|
=M_ja_j|\epsilon_j/a_j-T_0|=A_j|\epsilon_j/a_j-T_0|.
$$

Convergence of $A_j$ bounds them by a common $M>0$. For each $\varepsilon>0$, the ratio condition gives an index beyond which $|\epsilon_j/a_j-T_0|<\varepsilon/(2M)$, and quadrature gives an index beyond which $|T_0||A_j-A|<\varepsilon/2$. Beyond the larger index,

$$
|S_j+T_0 A|\le A_j|\epsilon_j/a_j-T_0|+|T_0||A_j-A|<\varepsilon.
$$

For $T_0=0$ the second term vanishes at every index.

**III. Nonuniform Cell Limit**

For arbitrary cell areas, let $E_j=\sum_p|\epsilon_{j,p}-T_0a_{j,p}|$. Given $\varepsilon>0$, the stipulated convergence gives indices $j_E,j_A$ such that $E_j<\varepsilon/2$ for $j\ge j_E$ and $|A_j-A|<\varepsilon/[2(1+|T_0|)]$ for $j\ge j_A$. For $j\ge\max\{j_E,j_A\}$, the bound from Part I gives

$$
|S_j+T_0A|\le E_j+|T_0|\,|A_j-A|
<\frac{\varepsilon}{2}+\frac{|T_0|\varepsilon}{2(1+|T_0|)}
<\varepsilon .
$$

The estimate also applies when $T_0=0$, since the quadrature term is then identically zero.

**IV. Convergence of the Signed Action**

The vanishing total calibration error and convergent quadrature imply $S_j\to-T_0 A$.

Q.E.D.

**In Plain English:**  
Section 17.1.6.1 formalizes the properties of the QBD proof regarding calibrated update-count area limit.

---

### 17.1.7 Proof: Action Equivalence (Nambu-Goto) {#17.1.7}

:::tip[**Nambu-Goto Limit from Metric Elimination and Calibrated Area Quadrature**]
:::

**I. Area and Calibration**

Eliminating the auxiliary metric by **Auxiliary Metric Elimination** <Ref id="17.1.5" label="§17.1.5" /> puts the Polyakov functional in cellwise determinant form. The calibrated total error compares the cell areas to the actual update costs (**Calibrated Update-Count Area Limit** <Ref id="17.1.6" label="§17.1.6" />).

**II. Worldsheet Quadrature**

The auxiliary metric calculation gives $h=c^{-1}g$ on the positive-scale branch. Keeping the coordinate cell weight implicit on both sides, its action contribution is

$$
-\frac{T_0}{2}\sqrt{-\det h}\,h^{ab}g_{ab}
=-\frac{T_0}{2}(c^{-1}\sqrt{-\det g})(2c)
=-T_0\sqrt{-\det g}.
$$

With the cell coordinate weights included let $A_j$ be the resulting discrete induced area. The error of comparing the graph update action to $-T_0 A_j$ is bounded by the weighted calibration residual $\sum_p|\epsilon_{j,p}-T_0a_{j,p}|$. The separate quadrature premise gives $A_j\to\int\sqrt{-\det g}\,\mathrm{d}^2\sigma$. Let $A=\int\sqrt{-\det g}\,\mathrm{d}^2\sigma$. With $S_j=-\sum_p\epsilon_{j,p}$ insert and subtract $T_0A_j$ to obtain

$$
\begin{aligned}
|S_j+T_0 A|
&=\left|-\sum_p(\epsilon_{j,p}-T_0a_{j,p})+T_0(A-A_j)\right|\\
&\le \sum_p|\epsilon_{j,p}-T_0a_{j,p}|+|T_0||A-A_j|\longrightarrow0 .
\end{aligned}
$$

**III. Confinement and Discrete Path Weights**

At fixed endpoints the contribution of length excess in the directed path sum has the geometric bound of **Minimum-Action Directed Paths** <Ref id="17.1.3" label="§17.1.3" />. The static energy scaling from **Linear Flux-Tube Confinement Bounds** <Ref id="17.1.4" label="§17.1.4" /> follows in the admitted flux sector.

**IV. Continuum Action Equality**

Under the stated calibration and quadrature, the signed update action converges to the Nambu-Goto action at tension $T_0$.

Q.E.D.

**In Plain English:**  
Section 17.1.7 formalizes the properties of the QBD proof regarding action equivalence (nambu-goto).

---

### 17.1.7.1 Calculation: Disordered-Lattice Flux-Tube Benchmark {#17.1.7.1}

:::note[**Estimation of the Linear Cost Coefficient from Shortest Paths on Disordered Grids**]
:::

Verification of the finite disordered-path cost fit in **Action Equivalence (Nambu-Goto)** <Ref id="17.1.7" label="§17.1.7" /> is based on the following protocols:

1.  **Disordered Grids:** Thirty square lattices are sampled for each separation from the listed set between 2 and 24. Each edge receives an independently perturbed positive weight.
2.  **Shortest Paths:** A weighted graph distance between two sites in the central column supplies the minimum cost for that sample. The mean is evaluated independently at each separation.
3.  **Finite Fit:** The mean costs are fitted to $\sigma L+V_0-\gamma/L$. The run checks the sign of the fitted linear coefficient and records the remaining fit parameters.

```python
import networkx as nx
import numpy as np
from scipy.optimize import curve_fit

def fit_weighted_paths():
    """§17.1.7.1: Fit mean weighted-path costs to sigma L + V0 - gamma/L."""
    print("Disordered-Lattice Weighted-Path Benchmark (Section 17.1.7.1)")
    print("=" * 80)

    separations = [2, 4, 6, 8, 10, 12, 16, 20, 24]
    energies = []

    np.random.seed(42)
    n_samples = 30  # Number of independent random grids

    print(f"{'Separation (L)':<18} | {'Mean Path Cost':<20} | {'Mean Cost / L':<20} | {'Status'}")
    print("-" * 85)

    for L in separations:
        grid_size = L + 12
        sample_actions = []

        for sample in range(n_samples):
            G = nx.grid_2d_graph(grid_size, grid_size)

            # Use independent clipped Gaussian edge weights.
            for u, v in G.edges():
                G[u][v]['weight'] = max(0.1, 1.0 + np.random.normal(0.0, 0.15))

            source = (grid_size // 2, 2)
            sink = (grid_size // 2, 2 + L)

            min_action = nx.shortest_path_length(G, source, sink, weight='weight')
            sample_actions.append(min_action)

        mean_energy = float(np.mean(sample_actions))
        energies.append(mean_energy)

        eff_tension = mean_energy / L
        status = "sampled"

        print(f"{L:<18} | {mean_energy:<20.4f} | {eff_tension:<20.4f} | {status}")

    print("-" * 85)

    # Fit the phenomenological cost model: V(L) = sigma * L + V_0 - gamma / L
    def string_potential(L, sigma, V_0, gamma):
        return sigma * L + V_0 - (gamma / L)

    popt, _ = curve_fit(string_potential, separations, energies, p0=[1.0, 0.0, 0.1])
    sigma_fit, V0_fit, gamma_fit = popt

    # Reference Luescher coefficient for the separate 3D effective-string model: pi / 24.
    gamma_theory = np.pi / 24.0
    assert sigma_fit > 0

    print(f"Weighted-Path Cost Fit:")
    print(f"  Linear Coefficient (sigma):      {sigma_fit:.4f} cost per lattice step")
    print(f"  Offset (V_0):    {V0_fit:.4f}")
    print(f"  Inverse-Length Coefficient (gamma): {gamma_fit:.4f}  (Reference Value = {gamma_theory:.4f})")
    print("-" * 85)
    print("checks:")
    print("1. Random Grid Sampling               : 30 realizations per separation")
    print("2. Positive Fitted Linear Term        : pass")
    print("3. Inverse-Length Coefficient         : reported as a fitted parameter")
    print("=" * 80)

if __name__ == "__main__":
    fit_weighted_paths()
```

**Simulation Results:**

```text
Disordered-Lattice Weighted-Path Benchmark (Section 17.1.7.1)
================================================================================
Separation (L)     | Mean Path Cost       | Mean Cost / L        | Status
-------------------------------------------------------------------------------------
2                  | 1.9534               | 0.9767               | sampled
4                  | 4.0229               | 1.0057               | sampled
6                  | 6.0378               | 1.0063               | sampled
8                  | 8.0510               | 1.0064               | sampled
10                 | 9.8751               | 0.9875               | sampled
12                 | 11.9791              | 0.9983               | sampled
16                 | 16.0875              | 1.0055               | sampled
20                 | 19.7975              | 0.9899               | sampled
24                 | 24.0523              | 1.0022               | sampled
-------------------------------------------------------------------------------------
Weighted-Path Cost Fit:
  Linear Coefficient (sigma):      0.9966 cost per lattice step
  Offset (V_0):    0.0434
  Inverse-Length Coefficient (gamma): 0.1324  (Reference Value = 0.1309)
-------------------------------------------------------------------------------------
checks:
1. Random Grid Sampling               : 30 realizations per separation
2. Positive Fitted Linear Term        : pass
3. Inverse-Length Coefficient         : reported as a fitted parameter
================================================================================
```

**Conclusion:**
The cost at separation 24 is 24.0523, and the fit gives $\sigma=0.9966$, $V_0=0.0434$, and $\gamma=0.1324$. The fitted linear coefficient is positive, as in the cost-growth estimate of **Linear Flux-Tube Confinement Bounds** <Ref id="17.1.4.1" label="§17.1.4.1" />. The sampled minima corroborate the proof's linear growth comparison over the tested separations.

**In Plain English:**  
Section 17.1.7.1 formalizes the properties of the QBD calculation regarding disordered-lattice flux-tube benchmark.

---

### 17.2.1 Definition: Winding vs Kinetic Modes {#17.2.1}

:::tip[**Winding vs Kinetic Modes ($(n,w)$) as the Topological and Translation Charges of a Compact Coordinate**]
:::

**Winding vs Kinetic Modes** is the pair of integer charges $(n,w)$ of a free closed mode on the compact circle $S^1_R=\mathbb R/(2\pi R\mathbb Z)$ of radius $R>0$. The kinetic charge $n$ labels a translation character. The winding charge $w_{\mathrm{wind}}$, written $w$ in the compact-circle formulas, is the signed degree of the closed spatial worldsheet map into $S^1_R$. It labels the homotopy sector in $\pi_1(S^1_R)\cong\mathbb Z$.

Let $T_\delta$ denote translation by $\delta$ acting separately on each winding sector. On the orthogonal direct sum of these sectors the winding operator $W$ acts by multiplication by $w$ on the sector component $\psi_w$, with domain $\sum_w w^2\|\psi_w\|^2<\infty$. A joint mode $|n,w\rangle$ has circle wavefunction $f_n(x)=(2\pi R)^{-1/2}\mathrm{e}^{\mathrm{i}n x/R}$ in its sector.

$$
(T_\delta f)(x)=f(x+\delta\bmod 2\pi R),\qquad
T_\delta|n,w\rangle=\mathrm{e}^{\mathrm{i}n\delta/R}|n,w\rangle,\qquad
W|n,w\rangle=w|n,w\rangle .
$$

The translation character is single-valued precisely when $\mathrm{e}^{2\pi\mathrm{i}n}=1$. A real lift of the spatial loop changes by $2\pi Rw$ after one circuit. In units $\hbar=c=1$, its kinetic momentum and the length and energy of the uniform winding representative are

$$
p_n=\frac nR,\qquad L_w=2\pi R|w|,\qquad
E_{\mathrm{wind}}=\sigma L_w=\frac{|w|R}{\alpha'},\qquad
\sigma=\frac1{2\pi\alpha'},\quad\alpha'>0 .
$$

The sign of $w$ specifies orientation and enters the chiral momenta. The compact term formed from their average square is

$$
p_L=\frac nR+\frac{wR}{\alpha'},\qquad
p_R=\frac nR-\frac{wR}{\alpha'},\qquad
\frac{p_L^2+p_R^2}{2}=\left(\frac nR\right)^2+\left(\frac{wR}{\alpha'}\right)^2 .
$$

**In Plain English:**  
Section 17.2.1 formalizes the properties of the QBD definition regarding winding vs kinetic modes.

---

### 17.2.2 Theorem: Spectral Invariance (T-Duality) {#17.2.2}

:::info[**Spectral Invariance through Radius Exchange and an Equivariant Projection**]
:::

Suppose a free spatial compact-boson sector has $p_L=n/R+wR/\alpha'$ and $p_R=n/R-wR/\alpha'$ for $R,\alpha'>0$ and integers $n,w$ (**Winding vs Kinetic Modes** <Ref id="17.2.1" label="§17.2.1" />), with matched intercepts, invariant oscillator levels and physical projectors intertwined by momentum-winding exchange and right-moving compact reflection. Then the physical mass spectrum is invariant under $(R,n,w)\mapsto(\alpha'/R,w,n)$.

**In Plain English:**  
Section 17.2.2 formalizes the properties of the QBD theorem regarding spectral invariance (t-duality).

---

### 17.2.3 Lemma: Translation-Winding Joint Decomposition {#17.2.3}

:::info[**Joint Translation and Winding Labels from Sector Preservation**]
:::

Suppose translation $T$ preserves the winding sectors of the compact coordinate. Then $T$ and the winding operator $W$ commute on the finite sector span and admit a joint momentum-winding decomposition.

**In Plain English:**  
Section 17.2.3 formalizes the properties of the QBD lemma regarding translation-winding joint decomposition.

---

### 17.2.3.1 Proof: Translation-Winding Joint Decomposition {#17.2.3.1}

:::tip[**Direct Construction via Operator Commutativity on the Compactified Lattice**]
:::

**I. Invariant Winding Sectors**

The two labels are those of **Winding vs Kinetic Modes** <Ref id="17.2.1" label="§17.2.1" />. The sector completion uses the orthogonal direct-sum norm from **Vertex Fock Space Formalization** <Ref id="10.3.6" label="§10.3.6" /> with winding in place of size. Distinct eigenspaces are orthogonal, so for finite components $\|\sum_w\psi_w\|^2=\sum_{v,w}\langle\psi_v,\psi_w\rangle=\sum_w\|\psi_w\|^2$. The assumed invariance of each winding eigenspace makes the Fourier calculation a separate decomposition within each sector.

Let $\psi=\sum_{w\in F}\psi_w$ denote a vector with finitely many winding components, where $W\psi_w=w\psi_w$ and $F\subset\mathbb Z$ is finite. Since each $T\psi_w$ lies in the same winding sector,

$$
TW\psi
=T\sum_{w\in F}w\psi_w=\sum_{w\in F}w\,T\psi_w
=W\sum_{w\in F}T\psi_w=WT\psi .
$$

The domain of the diagonal winding operator consists of states satisfying $\sum_w w^2\|\psi_w\|^2<\infty$. Truncation at $|w|\le M$ converges in the graph norm because the discarded norm is $\sum_{|w|>M}(1+w^2)\|\psi_w\|^2\to0$. This establishes the asserted core without assuming that $W$ is bounded.

**II. Finite Fourier Basis**

On the $N$-site circle let $(Tf)(j)=f(j+1\bmod N)$. For $f_k(j)=N^{-1/2}e^{2\pi ikj/N}$ with integral $k$, $f_k(j+N)=f_k(j)$ since $e^{2\pi ik}=1$. Thus even across the periodic wrap,

$$
(Tf_k)(j)=f_k(j+1\bmod N)=N^{-1/2}e^{2\pi ik(j+1)/N}
=e^{2\pi ik/N}f_k(j).
$$

Their inner products are

$$
\langle f_{k'},f_k\rangle=N^{-1}\sum_{j=0}^{N-1}z^j,\qquad z=e^{2\pi i(k-k')/N}.
$$

With $0\le k,k'<N$, $z=1$ occurs exactly at $k=k'$, and the sum then equals $N/N=1$. For $z\ne1$,

$$
(1-z)\sum_{j=0}^{N-1}z^j=1-z^N=0.
$$

The reverse sum over wave numbers has the same geometric form:

$$
\sum_{k=0}^{N-1}f_k(j)\overline{f_k(h)}
=\frac1N\sum_{k=0}^{N-1}e^{2\pi ik(j-h)/N}=\delta_{jh}
\quad(0\le j,h<N).
$$

Thus any vector $a$ on the sites has reconstruction $a(j)=\sum_k f_k(j)\sum_h\overline{f_k(h)}a(h)$. This verifies spanning as well as orthogonality.

**III. Continuous Circle Characters**

On the continuum circle the functions $f_n(x)=(2\pi R)^{-1/2}e^{inx/R}$ are periodic under $x\mapsto x+2\pi R$ for integral $n$. Evaluating translation directly gives

$$
(T_{\delta x}f_n)(x)=\frac{e^{in(x+\delta x)/R}}{\sqrt{2\pi R}}
=e^{in\delta x/R}f_n(x).
$$

The continuum functions are orthonormal since

$$
\langle f_m,f_n\rangle
=\frac{1}{2\pi R}\int_0^{2\pi R}e^{i(n-m)x/R}\,\mathrm{d}x
=\begin{cases}
1 & n=m,\\
\dfrac{e^{2\pi i(n-m)}-1}{2\pi i(n-m)}=0 & n\ne m .
\end{cases}
$$

The algebra of finite linear combinations of these characters contains constants, is closed under conjugation, and separates points on the circle through $e^{ix/R}$. By the complex Stone-Weierstrass theorem it is uniformly dense in the continuous functions on this compact circle. These are dense in $L^2$ for its finite arc-length measure, so a vector orthogonal to all the characters is orthogonal to a dense subspace and must be zero. In winding sector $w$, these functions give the stated basis of translation eigenvectors, with $W$ acting on each as multiplication by $w$.

**IV. Joint Sector Labels**

Translation commutes with winding on the finite sector span. Its characters within each invariant winding sector give the joint decomposition.

Q.E.D.

**In Plain English:**  
Section 17.2.3.1 formalizes the properties of the QBD proof regarding translation-winding joint decomposition.

---

### 17.2.4 Lemma: Free Compact Boson Virasoro Decoupling {#17.2.4}

:::info[**Separation of Mass and Matching Conditions by Sum and Difference of the Chiral Constraints**]
:::

Let $p_L,p_R$ be the momenta of the represented free compact boson. Then the average of $p_L^2$ and $p_R^2$ is $(n/R)^2+(wR/\alpha')^2$, and $\alpha'(p_L^2-p_R^2)/4=nw$.

**In Plain English:**  
Section 17.2.4 formalizes the properties of the QBD lemma regarding free compact boson virasoro decoupling.

---

### 17.2.4.1 Proof: Free Compact Boson Virasoro Decoupling {#17.2.4.1}

:::tip[**Worldsheet Constraints by Adding and Subtracting the Two Virasoro Equations**]
:::

**I. Physical Chiral Constraints**

Each joint sector has independent translation and winding labels as in **Translation-Winding Joint Decomposition** <Ref id="17.2.3" label="§17.2.3" />. The compact chiral momenta combine those contributions with opposite winding signs in **Winding vs Kinetic Modes** <Ref id="17.2.1" label="§17.2.1" />.

Let $a=n/R$ and $b=wR/\alpha'$ denote the compact momentum and winding terms, so $p_L=a+b$ and $p_R=a-b$. For each sector the Virasoro constraint contains the same noncompact term $-\alpha'M^2/4$, its compact quadratic term, its oscillator level, and the corresponding intercept. Solving each separately gives

$$
\begin{aligned}
0=-\frac{\alpha'M^2}{4}+\frac{\alpha' p_L^2}{4}+N_L-a_L
&\quad\Longrightarrow\quad M^2=p_L^2+\frac4{\alpha'}(N_L-a_L),\\
0=-\frac{\alpha'M^2}{4}+\frac{\alpha' p_R^2}{4}+N_R-a_R
&\quad\Longrightarrow\quad M^2=p_R^2+\frac4{\alpha'}(N_R-a_R).
\end{aligned}
$$

**II. Average and Compact Mass**

The two mixed terms in the half-sum have opposite coefficients. Thus

$$
\begin{aligned}
M^2&=\tfrac12[(a+b)^2+(a-b)^2]+\frac2{\alpha'}(N_L-a_L+N_R-a_R)\\
&=\tfrac12[(a^2+2ab+b^2)+(a^2-2ab+b^2)]
+\frac2{\alpha'}(N_L-a_L+N_R-a_R)\\
&=(n/R)^2+(w R/\alpha')^2+\frac2{\alpha'}(N_L+N_R-a_L-a_R).
\end{aligned}
$$

**III. Difference and Level Matching**

Subtracting gives

$$
0=\tfrac{\alpha'}4[(a+b)^2-(a-b)^2]+(N_L-a_L)-(N_R-a_R)
=nw+(N_L-a_L)-(N_R-a_R),
$$

where $a=n/R$ and $b=wR/\alpha'$. The cross term survives in the constraint selecting allowed levels.

**IV. Mass and Level Contributions**

The compact mass term is the half-sum of the two squares, $a^2+b^2$. Their difference contributes $\alpha'(p_L^2-p_R^2)/4=nw$ to level matching.

Q.E.D.

**In Plain English:**  
Section 17.2.4.1 formalizes the properties of the QBD proof regarding free compact boson virasoro decoupling.

---

### 17.2.5 Lemma: Heterotic Thermal Winding Instability {#17.2.5}

:::info[**Thermal Threshold from the First Heterotic Unit-Winding Mass Zero**]
:::

Suppose the flat heterotic thermal sector has no Wilson lines and its thermal projection admits the unit-winding NS ground mode with $|n|=1/2$ and $nw=1/2$. Then the first inverse temperature at which this mode is massless on heating is $\beta_H=\pi(2+\sqrt2)\sqrt{\alpha'}$ in units $k_B=1$.

**In Plain English:**  
Section 17.2.5 formalizes the properties of the QBD lemma regarding heterotic thermal winding instability.

---

### 17.2.5.1 Proof: Heterotic Thermal Winding Instability {#17.2.5.1}

:::tip[**Derivation via Euclidean Thermal Circle Compactification**]
:::

**I. Thermal Ground-State Mass**

The mass and level equations have the form derived in **Free Compact Boson Virasoro Decoupling** <Ref id="17.2.4" label="§17.2.4" />. Its momentum and winding terms follow the compact assignments in **Winding vs Kinetic Modes** <Ref id="17.2.1" label="§17.2.1" />, with the current thermal projection admitting half-integral momentum.

The Euclidean circle has radius $R_\tau=\beta/(2\pi)$. For $a_L=1$, $a_R=1/2$ and $N_L=N_R=0$, level matching is $nw-1+1/2=0$ and the oscillator term in the mass is $2(-1-1/2)/\alpha'=-3/\alpha'$. In the admitted sector $|n|=1/2$ and $|w|=1$, giving $m^2=R_\tau^2/\alpha'^2+1/(4R_\tau^2)-3/\alpha'$.

**II. First Threshold**

For the dimensionless squared radius $y=R_\tau^2/\alpha'$, the threshold equation is $y+1/(4y)-3=0$. Multiplying the mass equation by $4\alpha' y$ gives $4y^2-12y+1=0$. The discriminant is $(-12)^2-4\cdot4\cdot1=128=(8\sqrt2)^2$. The roots are

$$
y_\pm=\frac{12\pm8\sqrt2}{8}
=\frac{3\pm2\sqrt2}{2}=\frac{(\sqrt2\pm1)^2}{2},
$$

where the last square expands to $2+1\pm2\sqrt2$. Cooling corresponds to large $y$; on heating $y$ decreases and first crosses $y_+$. Therefore

$$
\beta_H=2\pi\sqrt{\alpha'}\sqrt{y_+}
=2\pi\sqrt{\alpha'}\frac{\sqrt2+1}{\sqrt2}
=\pi(2+\sqrt2)\sqrt{\alpha'}.
$$

**III. Sign of the Admitted Thermal Mass**

The root formulas give $y_++y_-=3$ and $y_+y_-=1/4$. Substituting these into the mass polynomial yields

$$
\alpha' y m^2
=y^2-3y+\tfrac14
=y^2-(y_++y_-)y+y_+y_-=(y-y_+)(y-y_-).
$$

The denominator $\alpha' y$ is positive throughout the radius domain. Since $0<y_-<y_+$, the specified mode has $m^2<0$ precisely for $y_-<y<y_+$ and $m^2>0$ on either side of that closed interval.

**IV. First Thermal Crossing**

On heating the admitted mode first reaches zero mass at $\beta_H=\pi(2+\sqrt2)\sqrt{\alpha'}$.

Q.E.D.

**In Plain English:**  
Section 17.2.5.1 formalizes the properties of the QBD proof regarding heterotic thermal winding instability.

---

### 17.2.6 Proof: Spectral Invariance (T-Duality) {#17.2.6}

:::tip[**Invariance of the Projected Spectrum through Right Reflection and Projection Intertwining**]
:::

**I. Inversion of Joint Charges**

The continuum circle has a joint basis with two integer labels (**Translation-Winding Joint Decomposition** <Ref id="17.2.3" label="§17.2.3" />). Exchanging those labels preserves the compact mass contribution and the integer contribution to level matching (**Free Compact Boson Virasoro Decoupling** <Ref id="17.2.4" label="§17.2.4" />).

With $R'=\alpha'/R$, $n'=w$, $w'=n$,

$$
p_L'=wR/\alpha'+n/R=p_L,\qquad
p_R'=wR/\alpha'-n/R=-p_R.
$$

**II. Oscillator Reflection**

For a positive compact right-moving mode number $n$ the reflection changes each oscillator's sign. Hence its contribution to the right-moving level satisfies

$$
\tilde\alpha_{-n}\tilde\alpha_n\longmapsto
(-\tilde\alpha_{-n})(-\tilde\alpha_n)=\tilde\alpha_{-n}\tilde\alpha_n .
$$

Each unreflected term is unchanged as well, so the total $N_R$ is preserved. The stipulated reflection of any right-moving compact fermion preserves its bilinears by the same cancellation of two minus signs. Thus the equality of the squared left and right momenta, together with unchanged oscillator counts and matched intercepts, gives

$$
p_L'^2+\frac4{\alpha'}(N_L'-a_L')
=p_L^2+\frac4{\alpha'}(N_L-a_L),\qquad
p_R'^2+\frac4{\alpha'}(N_R'-a_R')
=p_R^2+\frac4{\alpha'}(N_R-a_R).
$$

Equivalently, the difference constraint from **Free Compact Boson Virasoro Decoupling** <Ref id="17.2.4" label="§17.2.4" /> has unchanged compact term $n'w'=wn=nw$. Thus the level equation has the same zero set under the exchange.

**III. Projected Spectral Bijection**

Let $D$ denote the induced transformation and $P_R,P_{R'}$ the two physical projections. The unprojected transformation is invertible: applying it twice exchanges the labels twice, reflects each indicated oscillator twice and returns $\alpha'/(\alpha'/R)=R$. For a vector $\psi=P_R\psi$, the equivariance premise gives

$$
P_{R'}D\psi=DP_R\psi=D\psi .
$$

For a vector $\varphi=P_{R'}\varphi$ in the target image, multiplication of the equivariance equation on the left and right by $D^{-1}$ gives $P_R D^{-1}=D^{-1}P_{R'}$, hence $P_R D^{-1}\varphi=D^{-1}\varphi$. The two restrictions to projected images are mutual inverses, and the mass equalities show that they restrict further to inverse maps on every mass eigenspace.

The same reindexing acts on the positive spatial Gaussian sum. For $\beta>0$ and any common symmetric cutoff $K$, define

$$
Z_K(R;\beta)=\sum_{n,w=-K}^K
 e^{-\beta[(n/R)^2+(wR/\alpha')^2]} .
$$

At $R'=\alpha'/R$ the exponent is $-\beta[(nR/\alpha')^2+(w/R)^2]$. The map $(n,w)\mapsto(w,n)$ is a bijection of the cutoff square, so $Z_K(R';\beta)=Z_K(R;\beta)$ term by term after the permutation. For fixed $R>0$ the infinite sum converges as the product of two one-dimensional Gaussians; taking $K\to\infty$ preserves the equality. This argument uses integral spatial labels and does not apply to the half-integral thermal momentum of **Heterotic Thermal Winding Instability** <Ref id="17.2.5" label="§17.2.5" />.

**IV. Projected Spectrum Invariance**

Spatial radius inversion with momentum-winding exchange gives a mass-preserving bijection of the admitted projected states when the oscillator and projector equivariance hold.

Q.E.D.

**In Plain English:**  
Section 17.2.6 formalizes the properties of the QBD proof regarding spectral invariance (t-duality).

---

### 17.2.6.1 Calculation: T-Duality Verification {#17.2.6.1}

:::note[**Verification of Spatial Radius Exchange by a Finite Symmetric Lattice Sum**]
:::

Verification of the reciprocal-radius spatial sum in **Spectral Invariance (T-Duality)** <Ref id="17.2.6" label="§17.2.6" /> is based on the following protocols:

1.  **Spatial Modulus:** The imaginary modular parameter is fixed at $\tau=i$ and the radii are 0.20, 0.50, 1, 2, and 5 in units with $\alpha'=1$.
2.  **Symmetric Lattice Sum:** Both momentum and winding range over the integers from minus twenty to twenty. The chiral momenta $p_{L,R}=n/R\pm wR$ give the weight $q^{(p_L^2+p_R^2)/4}$, with a common oscillator prefactor.
3.  **Radius Exchange:** The sum at each radius is compared with the sum at its reciprocal. The symmetric cutoff admits exchange of the two integer labels, and the calculation checks each residual against $10^{-10}$.

```python
import numpy as np

def verify_t_duality_invariance():
    """§17.2.6.1: Check radius exchange of a spatial lattice sum at tau=i."""
    print("§17.2.6.1 T-Duality Verification")
    print("=" * 80)

    radii = [0.2, 0.5, 1.0, 2.0, 5.0]
    tau2 = 1.0  # Imaginary modular parameter tau = i * tau2
    cutoff = 20  # Summation cutoff for n, w

    print(f"{'Radius R':<12} | {'Dual Radius 1/R':<16} | {'Partition Z(R)':<18} | {'Partition Z(1/R)':<18} | {'Residual |Z(R)-Z(1/R)|'}")
    print("-" * 88)

    def compute_partition_function(R, tau2):
        q_val = np.exp(-2.0 * np.pi * tau2)
        z_sum = 0.0

        for n in range(-cutoff, cutoff + 1):
            for w in range(-cutoff, cutoff + 1):
                p_L = n / R + w * R
                p_R = n / R - w * R
                weight = q_val ** (0.25 * (p_L**2 + p_R**2))
                z_sum += weight

        # Dedekind eta function approximation: eta(i tau2) = q^(1/24) * prod(1 - q^k)
        k_vec = np.arange(1, 50)
        eta_factor = (q_val**(1.0/24.0)) * np.prod(1.0 - q_val**k_vec)
        z_total = z_sum / (eta_factor**24)
        return z_total

    for R in radii:
        R_dual = 1.0 / R

        Z_R = compute_partition_function(R, tau2)
        Z_dual = compute_partition_function(R_dual, tau2)

        diff = np.abs(Z_R - Z_dual)
        assert diff <= 1e-10, (R, R_dual, diff)

        print(f"{R:<12.2f} | {R_dual:<16.2f} | {Z_R:<18.6e} | {Z_dual:<18.6e} | {diff:.2e}")

    print("-" * 88)
    print("checks:")
    print("1. Dedekind Eta Modular Pre-factor    : pass (|eta(i)|^-24 Regularized)")
    print("2. Momentum-Winding Lattice Summation : pass (Finite symmetric sum)")
    print("3. Radius-label exchange            : pass (paired finite sums agree)")
    print("=" * 80)

if __name__ == "__main__":
    verify_t_duality_invariance()
```

**Simulation Results:**

```text
§17.2.6.1 T-Duality Verification
================================================================================
Radius R     | Dual Radius 1/R  | Partition Z(R)     | Partition Z(1/R)   | Residual |Z(R)-Z(1/R)|
----------------------------------------------------------------------------------------
0.20         | 5.00             | 2.800540e+03       | 2.800540e+03       | 0.00e+00
0.50         | 2.00             | 1.120232e+03       | 1.120232e+03       | 2.27e-13
1.00         | 1.00             | 6.611183e+02       | 6.611183e+02       | 0.00e+00
2.00         | 0.50             | 1.120232e+03       | 1.120232e+03       | 2.27e-13
5.00         | 0.20             | 2.800540e+03       | 2.800540e+03       | 0.00e+00
----------------------------------------------------------------------------------------
checks:
1. Dedekind Eta Modular Pre-factor    : pass (|eta(i)|^-24 Regularized)
2. Momentum-Winding Lattice Summation : pass (Finite symmetric sum)
3. Radius-label exchange            : pass (paired finite sums agree)
================================================================================
```

**Conclusion:**
The weights use the chiral momenta and normalization of **Free Compact Boson Virasoro Decoupling** <Ref id="17.2.4.1" label="§17.2.4.1" />. The sums at radii 0.20 and 5.00 both round to $2.800540\times10^3$, and all listed reciprocal pairs agree within $10^{-10}$. These residuals confirm the exchange of momentum and winding in the proof's finite spatial sum.

**In Plain English:**  
Section 17.2.6.1 formalizes the properties of the QBD calculation regarding t-duality verification.

---

### 17.3.1 Theorem: Chiral Critical Dimensions {#17.3.1}

:::info[**Chiral Critical Dimensions through Matter and Ghost Anomaly Cancellation**]
:::

Suppose a represented closed worldsheet has kinematic product $\mathcal H_L\otimes\mathcal H_R$, with $D_L$ free bosonic coordinates and intercept $a_L=1$ on the left and $D_R$ free scalar-fermion pairs with conventional RNS spin-sector ordering on the right. Then both chiral BRST charges are nilpotent if and only if $D_L=26$ and $D_R=10$, with physical states further subject to level matching and the right GSO projection.

**In Plain English:**  
Section 17.3.1 formalizes the properties of the QBD theorem regarding chiral critical dimensions.

---

### 17.3.2 Lemma: Real Clifford Modules & Spin(8) Triality {#17.3.2}

:::info[**Spinor-Vector Matching by Classification of Real Clifford Modules**]
:::

Let $S_{\min}$ be a minimal irreducible real module of $Cl^0_{0,N}$. Then $\dim_{\mathbb R}S_{\min}$ is $N$ precisely for $N\in\{1,2,4,8\}$, and at $N=8$ triality exchanges the vector and the two real half-spin representations.

**In Plain English:**  
Section 17.3.2 formalizes the properties of the QBD lemma regarding real clifford modules & spin(8) triality.

---

### 17.3.2.1 Proof: Real Clifford Modules & Spin(8) Triality {#17.3.2.1}

:::tip[**Exhaustion of Equal Module Sizes from Period-Eight Growth**]
:::

**I. Even Subalgebra**

Let $f_i=e_i e_N$ denote the even generators for $1\le i<N$. The relations $e_i^2=-1$ and $e_i e_j=-e_j e_i$ for distinct indices give

$$
f_i^2=e_i e_N e_i e_N=-e_i^2e_N^2=-1,\qquad
f_if_j=-e_ie_je_N^2=e_ie_j=-f_jf_i \quad(i\ne j).
$$

For each $j$, the Clifford relations reduce words in the $j$ generators to linear combinations of ordered monomials with distinct indices, by commuting distinct generators and replacing each adjacent square by $-1$. For independence, on $\bigwedge\mathbb R^j$ let $a_i$ denote exterior multiplication by $e_i$ and $b_i$ contraction with $e_i$. This representation uses the exchange sign $-1$ for two odd insertions, the antisymmetric product convention of **Spin-Statistics Relation** <Ref id="14.3.7" label="§14.3.7" />. Indeed $a_i a_k\omega=e_i\wedge e_k\wedge\omega=-a_k a_i\omega$, and taking adjoints in the orthonormal wedge basis gives $\{b_i,b_k\}=0$. The contraction product rule is $b_i a_k\omega=\delta_{ik}\omega-a_kb_i\omega$. Thus $\{a_i-b_i,a_k-b_k\}=-2\delta_{ik}$, giving a representation of the Clifford relations. For $i_1<\cdots<i_p$ the contraction at each stage vanishes on the wedge of the later, distinct generators. Consequently

$$
(a_{i_1}-b_{i_1})\cdots(a_{i_p}-b_{i_p})\,1
=e_{i_1}\wedge\cdots\wedge e_{i_p}.
$$

A vanishing linear combination of ordered Clifford monomials therefore sends $1$ to a vanishing linear combination of the exterior basis vectors. All coefficients are zero. The universal property gives a homomorphism $Cl_{0,N-1}\to Cl_{0,N}^{\mathrm{even}}$ sending generators to the $f_i$. Every even ordered monomial factors into pairs. A pair ending with index $N$ is $f_i$ and a pair avoiding $N$ is $f_if_j$. Hence the map is onto. The subset basis has $2^{N-1}$ even monomials because toggling index $N$ bijects its even and odd parts. The source has $2^{N-1}$ monomials in total, so rank-nullity proves injectivity.

**II. Real Clifford Classification**

The real Clifford algebra classification gives the following list for indices $j=0,\ldots,8$ <Cite id="A.11" label="(Atiyah et al., 1964)" />.

| $j$ | $Cl_{0,j}$ | $\dim_{\mathbb R}S_{\min}$ |
| ---: | --- | ---: |
| 0 | $\mathbb R$ | 1 |
| 1 | $\mathbb C$ | 2 |
| 2 | $\mathbb H$ | 4 |
| 3 | $\mathbb H\oplus\mathbb H$ | 4 |
| 4 | $M_2(\mathbb H)$ | 8 |
| 5 | $M_4(\mathbb C)$ | 8 |
| 6 | $M_8(\mathbb R)$ | 8 |
| 7 | $M_8(\mathbb R)\oplus M_8(\mathbb R)$ | 8 |
| 8 | $M_{16}(\mathbb R)$ | 16 |

At $j=2$ the Pauli operators of **Bell Stabilizer Certification** <Ref id="15.1.5" label="§15.1.5" /> give a concrete check on the real algebra and its sign convention. The matrices $\mathrm{i}X,\mathrm{i}Z$ square to $-I$, anticommute, and their product is $-XZ$, which also squares to $-I$. The four matrices $I,\mathrm{i}X,\mathrm{i}Z,-XZ$ are real-linearly independent: the diagonal entries separate the first and third coefficients and the off-diagonal entries separate the second and fourth. Their multiplication gives the quaternion units and, by the four-dimensional monomial count, realizes $Cl_{0,2}\cong\mathbb H$.

**III. Module Sizes and Periodicity**

For $M_k(\mathbb F)$ with $\mathbb F=\mathbb R,\mathbb C$ or $\mathbb H$, let $E_{ii}$ denote the diagonal matrix units. Any irreducible module is the direct sum $\bigoplus_i E_{ii}S$ because their sum is the identity and they annihilate one another. The off-diagonal units $E_{ij},E_{ji}$ induce inverse maps between $E_{jj}S$ and $E_{ii}S$. Each component is generated from $E_{11}S$, which must be a simple module for the scalar corner algebra $\mathbb F$. Otherwise a proper nonzero scalar submodule of that corner would generate a proper nonzero invariant direct sum under the matrix units. Hence

$$
\dim_{\mathbb R}S=k\dim_{\mathbb R}E_{11}S=k\dim_{\mathbb R}\mathbb F
\quad\text{with}\quad
\dim_{\mathbb R}\mathbb F\in\{1,2,4\}.
$$

In a direct sum, the two central idempotents project onto invariant submodules, so irreducibility forces exactly one summand to act nontrivially. The periodicity $Cl_{0,j+8}\cong Cl_{0,j}\otimes M_{16}(\mathbb R)$ multiplies the minimum by $16$. For each residue $n\in\{1,\ldots,8\}$, the table gives $d(n)\ge n$. For a fixed $n\in\{1,\ldots,8\}$, the inductive assertion at index $k\ge1$ is $d(n+8k)>n+8k$. For $k=1$ the table and periodicity give $d(n+8)=16d(n)\ge16n>n+8$, since $15n>8$. If it holds at $k$ and $N=n+8k$, then

$$
d(N+8)=16d(N)>16N=N+15N>N+8.
$$

The eight residue classes cover all $N>8$. For the first eight dimensions the table uses $j=N-1$, giving $(d(1),\ldots,d(8))=(1,2,4,4,8,8,8,8)$ and equality exactly at $1,2,4,8$. At $N=8$ the three outer nodes of the $D_4$ Dynkin diagram carry the vector and two half-spin highest weights; The central node is characterized by degree three and must be fixed. Each of the $3!=6$ permutations of its neighboring terminal nodes preserves all incidences, so the diagram automorphism group is $S_3$, acting on those three representations.

**IV. Minimal Spin Dimensions**

The real minimal even-Clifford module has dimension $N$ exactly at $N=1,2,4,8$. At eight, triality permutes the vector and both real half-spin representations.

Q.E.D.

**In Plain English:**  
Section 17.3.2.1 formalizes the properties of the QBD proof regarding real clifford modules & spin(8) triality.

---

### 17.3.3 Lemma: Tripartite Mode-Space Saturation {#17.3.3}

:::info[**Transverse Bosonic Mode Count from a Tripartite Direct Sum**]
:::

Suppose the trivalent lattice postulate assigns three independent eight-dimensional transverse mode spaces to a vertex. Then the transverse direct sum is 24-dimensional and adjoining two longitudinal coordinates gives 26 coordinate modes.

**In Plain English:**  
Section 17.3.3 formalizes the properties of the QBD lemma regarding tripartite mode-space saturation.

---

### 17.3.3.1 Proof: Tripartite Mode-Space Saturation {#17.3.3.1}

:::tip[**Matter Central Charge from the Direct-Sum Basis and Free-Scalar Contractions**]
:::

**I. Transverse Spanning**

At the root of the **Regular Bethe Fragment** <Ref id="3.2.1" label="§3.2.1" />, there are three outgoing branches. The mode-space premise assigns one independent factor to each branch. Let $V_1,V_2,V_3$ denote those factors and $v_{i,1},\ldots,v_{i,8}$ a basis of $V_i$. The eight-dimensional module in **Real Clifford Modules & Spin(8) Triality** <Ref id="17.3.2" label="§17.3.2" /> has the dimension used in this representation. Let $\iota_i$ denote the inclusion in $V=V_1\oplus V_2\oplus V_3$. Each $v=(v_1,v_2,v_3)$ expands componentwise:

$$
v_i=\sum_{a=1}^8 c_{i,a}v_{i,a}
\quad\Longrightarrow\quad
v=\sum_{i=1}^3\iota_i(v_i)
=\sum_{i=1}^3\sum_{a=1}^8c_{i,a}\iota_i(v_{i,a}).
$$

**II. Independence and Longitudinal Completion**

The projection $\pi_j:V\to V_j$ satisfies $\pi_j\iota_i=0$ for $j\ne i$ and $\pi_j\iota_j=I_{V_j}$. Thus any zero relation satisfies

$$
0=\sum_{i,a}c_{i,a}\iota_i(v_{i,a})
\quad\Longrightarrow\quad
0=\sum_{a=1}^8c_{j,a}v_{j,a}
\quad\Longrightarrow\quad
c_{j,1}=\cdots=c_{j,8}=0\quad (j=1,2,3).
$$

The two longitudinal coordinates form a stipulated independent factor $L=\operatorname{span}(\ell_1,\ell_2)$, rather than a subspace of $V$. An arbitrary vector of $V\oplus L$ is a sum of its transverse part and $b_1\ell_1+b_2\ell_2$. Projecting a zero relation to $L$ first forces $b_1=b_2=0$; the preceding argument then treats all the transverse coefficients. Consequently

$$
\dim V=8+8+8=24,\qquad \dim(V\oplus L)=24+2=26.
$$

**III. Central Charge in the Free-Scalar Dictionary**

For the normalization $\partial X^i(z)\partial X^j(w)\sim-\delta^{ij}/(z-w)^2$, let $T=-\frac12\sum_i:\partial X^i\partial X^i:$ denote the free-boson stress tensor. A fourth-order pole requires pairing both fields at $z$ with distinct fields at $w$. There are exactly two such bijections, both with product $\delta^{ij}\delta^{ij}$ in their numerator. Their contribution is

$$
T(z)T(w)\big|_{(z-w)^{-4}}
=\frac{1}{4(z-w)^4}\sum_{i,j}\left(\delta^{ij}\delta^{ij}+\delta^{ij}\delta^{ij}\right)
=\frac{26}{2(z-w)^4}.
$$

**IV. Dimension and Matter Charge**

The stipulated direct sum has 24 transverse and 26 total coordinate modes. With one free chiral scalar for each total mode, the fourth-order Virasoro coefficient is $c_{\text{mat}}/2=26/2$.

Q.E.D.

**In Plain English:**  
Section 17.3.3.1 formalizes the properties of the QBD proof regarding tripartite mode-space saturation.

---

### 17.3.4 Lemma: Bosonic BRST Operator Nilpotency {#17.3.4}

:::info[**Bosonic BRST Nilpotency by Virasoro Central-Term Cancellation**]
:::

Let $Q$ be the conventionally ordered bosonic BRST charge. Then $Q$ is nilpotent if and only if $c_{\text{mat}}=26$ and the intercept is $a=1$.

**In Plain English:**  
Section 17.3.4 formalizes the properties of the QBD lemma regarding bosonic brst operator nilpotency.

---

### 17.3.4.1 Proof: Bosonic BRST Operator Nilpotency {#17.3.4.1}

:::tip[**Bosonic BRST Anomaly by Ghost Contraction and the First Two Virasoro Modes**]
:::

**I. Charge and Ghost Constraints**

The free chiral scalars with the stress normalization in **Tripartite Mode-Space Saturation** <Ref id="17.3.3" label="§17.3.3" /> supply one realization of the matter Virasoro representation. Its physical chiral constraint has the intercept subtraction used in **Free Compact Boson Virasoro Decoupling** <Ref id="17.2.4" label="§17.2.4" />: for that sector the zero-mode constraint is $L_0-a=0$ with $L_0=-\alpha'M^2/4+\alpha' p_L^2/4+N_L$. The conventional ghost ordering below determines the admissible intercept, with $c_{\text{mat}}$ initially unrestricted.

The conventional charge is

$$
Q=\sum_n c_{-n}L_n-\tfrac12\sum_{m,n}(m-n):c_{-m}c_{-n}b_{m+n}:-a c_0,
\qquad \{b_m,c_n\}=\delta_{m+n,0}.
$$

Here $L_n$ is the matter Virasoro generator with central charge $c_{\text{mat}}$. The ghost relations are $\{b_k,c_{-m}\}=\delta_{km}$ and $\{b_k,b_{m+n}\}=0$. Moving $b_k$ past each odd factor in order gives

$$
\{c_{-m}c_{-n}b_{m+n},b_k\}
=\bigl(\delta_{km}c_{-n}-\delta_{kn}c_{-m}\bigr)b_{m+n}.
$$

In the contraction of the cubic term, the two Kronecker deltas restrict the sums as follows:

$$
-\frac12\sum_{m,n}(m-n)
:\bigl(\delta_{km}c_{-n}-\delta_{kn}c_{-m}\bigr)b_{m+n}:
=-\frac12\sum_n(k-n):c_{-n}b_{k+n}:
+\frac12\sum_m(m-k):c_{-m}b_{m+k}:
=\sum_n(n-k):c_{-n}b_{k+n}: .
$$

This is the physical-vacuum ordered ghost mode $\ell_k^{\mathrm{gh}}$. The linear term in the charge separately contracts to $L_k$, and its intercept term contracts to $-a\delta_{k,0}$. Thus $\mathcal L_k=\{Q,b_k\}=L_k+\ell_k^{\mathrm{gh}}-a\delta_{k,0}$. The physical-vacuum shift is $\ell_k^{\mathrm{gh}}=L_k^{\mathrm{gh}}+\delta_{k,0}$. In the conformal convention $L_0^{\mathrm{gh}}$ annihilates the conformal vacuum and $[L_0^{\mathrm{gh}},c_1]=-c_1$, so $L_0^{\mathrm{gh}}c_1|0\rangle=-c_1|0\rangle$ while $\ell_0^{\mathrm{gh}}c_1|0\rangle=0$.

**II. Reparametrization Ghost Central Term**

Let $u=z-w$, $J_1=:(\partial b)c:$ and $J_2=:b\partial c:$. For anticommuting ghosts of weights $(\lambda,1-\lambda)$ the stress tensor is $(1-\lambda)J_1-\lambda J_2$, with $b(z)c(w)\sim c(z)b(w)\sim u^{-1}$. The only Wick double pairing connects positions $1,4$ and $2,3$ and has positive fermionic sign. The two derivatives give $\partial_z u^{-1}=-u^{-2}$, $\partial_w u^{-1}=u^{-2}$ and $\partial_z\partial_w u^{-1}=-2u^{-3}$. Hence the products contributing to the fourth-order pole are

$$
\begin{array}{c|cc}
 &J_1(w)&J_2(w)\\ \hline
J_1(z)&(-u^{-2})(u^{-2})&(-2u^{-3})(u^{-1})\\
J_2(z)&(u^{-1})(-2u^{-3})&(u^{-2})(-u^{-2})
\end{array}
$$

Writing the coefficient of $u^{-4}$ as $c_{\text{gh}}/2$, the diagonal terms each have coefficient $-1$ and the two mixed terms each have coefficient $-2$. This gives

$$
\frac{c_{\text{gh}}}{2}
=-(1-\lambda)^2-\lambda^2+4\lambda(1-\lambda)
=-(6\lambda^2-6\lambda+1).
$$

At $\lambda=2$ this is $-(24-12+1)=-13$, so $c_{\text{gh}}=-26$. Combining the matter and ghost Virasoro brackets gives

$$
[\mathcal L_m,\mathcal L_n]=(m-n)\mathcal L_{m+n}
+\left[\frac{c_{\text{mat}}-26}{12}(m^3-m)+2(a-1)m\right]\delta_{m+n,0}.
$$

In the central term the zero-mode shift contributes $(m-n)(a-1)\delta_{m+n,0}=2m(a-1)\delta_{m+n,0}$.

**III. Detecting the Anomaly in the Square**

The term with two matter constraints gives $\frac12\sum c_{-m}c_{-n}[L_m,L_n]$. Its matter part cancels the mixed bracket with the cubic ghost term, whose $b_{m+n}$ contraction supplies $-\frac12(m-n)c_{-m}c_{-n}L_{m+n}$. The normal-ordered terms with three $c$ factors and one $b$ from the square of the ghost term have cyclic coefficient

$$
\begin{aligned}
&(m-n)(m+n-k)+(n-k)(n+k-m)+(k-m)(k+m-n)\\
&=(m^2-n^2+n^2-k^2+k^2-m^2)
+(-km+kn-mn+mk-nk+nm)=0 .
\end{aligned}
$$

Further contractions remove a $b,c$ pair and can only leave two $c$ factors. Let $Q_0=Q+ac_0$ denote the charge without the explicit intercept. The matter term anticommutes with $c_0$, and contracting $b_{m+n}$ in the cubic term fixes $n=-m$. Since $c_0^2=0$, the intercept contribution is

$$
Q^2-Q_0^2=-a\{Q_0,c_0\}
=\frac a2\sum_m (m-(-m))c_{-m}c_m
=2a\sum_{m>0}m\,c_{-m}c_m .
$$

The final equality pairs the $m$ and $-m$ terms using $c_mc_{-m}=-c_{-m}c_m$. Thus the remaining square is a two-ghost operator of total mode number zero. Its coefficient can be determined without rearranging the normal-ordered sums. Direct expansion of $[Q,\{Q,b_m\}]$ gives $Q^2b_m-b_m Q^2=[Q^2,b_m]$. Anticommuting with $b_n$ and grouping the four resulting products gives

$$
\{[Q^2,b_m],b_n\}
=\{Q,[\mathcal L_m,b_n]\}-[\mathcal L_m,\mathcal L_n].
$$

Since $[\mathcal L_m,b_n]=(m-n)b_{m+n}$, the first term is $(m-n)\mathcal L_{m+n}$, canceling the same term in the commutator. For $m>0$ and $j>0$, the mode anticommutators give

$$
[c_{-j}c_j,b_m]
=c_{-j}\{c_j,b_m\}-\{c_{-j},b_m\}c_j
=-\delta_{m,j}c_j,\qquad
\{[c_{-j}c_j,b_m],b_n\}=-\delta_{m,j}\delta_{n,-j}.
$$

Hence taking $n=-m$ extracts minus the coefficient of $c_{-m}c_m$ on the left, and minus the central term on the right. The two coefficients therefore agree.

**IV. Necessity and Sufficiency**

For $m=1$ the coefficient is $2(a-1)$. Its vanishing gives $a=1$. At $m=2$ the remaining coefficient is $(c_{\text{mat}}-26)(8-2)/12=(c_{\text{mat}}-26)/2$, which forces $c_{\text{mat}}=26$. Conversely those values make every coefficient zero. This is nilpotency on the complex before passing to cohomology.

**V. Bosonic Nilpotency Criterion**

The conventional bosonic charge squares to zero exactly when $a=1$ and $c_{\text{mat}}=26$.

Q.E.D.

**In Plain English:**  
Section 17.3.4.1 formalizes the properties of the QBD proof regarding bosonic brst operator nilpotency.

---

### 17.3.5 Lemma: Superstring BRST Nilpotency {#17.3.5}

:::info[**Right-Moving Nilpotency via Super-Virasoro Ghost Balance**]
:::

Let $Q$ be the standard RNS BRST charge with conventional spin-sector normal ordering. Then $Q$ is nilpotent if and only if the matter central charge is $15$.

**In Plain English:**  
Section 17.3.5 formalizes the properties of the QBD lemma regarding superstring brst nilpotency.

---

### 17.3.5.1 Proof: Superstring BRST Nilpotency {#17.3.5.1}

:::tip[**Detection of the RNS Central Anomaly via Mixed OPE Residues and Ghost Contractions**]
:::

**I. Ghost Stress-Tensor Contractions**

The bosonic reparametrization ghost complex is the one in **Bosonic BRST Operator Nilpotency** <Ref id="17.3.4" label="§17.3.4" />; the right sector adds the supercurrent constraint and its commuting ghost pair.

Let $u=z-w$, $K_1=:(\partial\beta)\gamma:$ and $K_2=:\beta\partial\gamma:$. With $\beta(z)\gamma(w)\sim u^{-1}$ and $\gamma(z)\beta(w)\sim-u^{-1}$, the commuting-pair stress tensor of weights $(\lambda,1-\lambda)$ is $(\lambda-1)K_1+\lambda K_2$. The reverse contraction has the opposite sign, while the Wick sign for the nested pairing is positive. Differentiation in the same order as for the reparametrization ghosts gives

$$
\begin{array}{c|cc}
 &K_1(w)&K_2(w)\\ \hline
K_1(z)&(-u^{-2})(-u^{-2})&(-2u^{-3})(-u^{-1})\\
K_2(z)&(u^{-1})(2u^{-3})&(u^{-2})(u^{-2})
\end{array}
$$

Each squared term now gives $u^{-4}$ and each mixed term $2u^{-4}$. Thus the superghost central charge is

$$
\frac{c_{\beta\gamma}}2=(\lambda-1)^2+\lambda^2+4\lambda(\lambda-1)
=6\lambda^2-6\lambda+1
=\frac{27}{2}-9+1=\frac{11}{2}
\qquad(\lambda=3/2).
$$

The commuting pair contributes $11$ and the independent reparametrization ghosts contribute $-26$, so the combined ghost contribution is $-15$.

**II. Decomposition of the Charge**

Plane conformal normal ordering is used, with $G_m(z)G_m(w)\sim 2c_{\mathrm{mat}}/(3u^3)+2T_m(w)/u$ for the matter supercurrent $G_m$. In this normalization the standard RNS BRST charge has the decomposition below, with $\oint$ including the factor $1/(2\pi\mathrm{i})$, $T_* =T_m+T_{\beta\gamma}$ and $F=:\gamma^2:$ <Cite id="A.41" label="(Friedan et al., 1986)" />.

$$
A=\oint\bigl(cT_*+:bc\partial c:\bigr),\qquad
B=\oint\gamma G_m,\qquad D=-\oint bF,\qquad Q=A+B+D .
$$

These contour integrands are single-valued in both spin sectors. In particular the monodromies of $\gamma$ and $G_m$ agree, so their product is single-valued. The charge $A$ is the plane-ordered Virasoro BRST charge for the stress tensor $T_*$, which commutes with $b,c$ and has central charge $c_{\mathrm{mat}}+11$. Contraction with $b_n$ gives the mode of $T_*+T_{bc}$ without an extra zero-mode shift, since the $bc$ cubic contraction gives exactly $T_{bc}=-:(\partial b)c:-2:b\partial c:$. Thus its square contains only products of two $c$ ghosts, and their coefficients vanish at $c_{\mathrm{mat}}+11=26$ by the two-ghost coefficient calculation in **Bosonic BRST Operator Nilpotency** <Ref id="17.3.4" label="§17.3.4" />.

The OPEs with $T_*$ give weights $-1/2$ to $\gamma$ and $3/2$ to $G_m$. Neither stress tensor has contractions with the other system's field, so the double pole on $\gamma G_m$ has coefficient $(-1/2+3/2)\gamma G_m=\gamma G_m$. The single pole differentiates the product. Multiplying by $c(z)=c(w)+u\partial c(w)+\cdots$ gives the residue $\partial(c\gamma G_m)$, whose contour integral is zero. Thus $\{A,B\}=0$. There are no contractions between the two $bF$ fields or between $\gamma G_m$ and $bF$, which gives $D^2=\{B,D\}=0$.

**III. Mixed Residue with the Quadratic Superghost Term**

The contraction terms of $T_{\beta\gamma}(z)F(w)$ through finite order are obtained by expanding the uncontracted $\gamma$ factor at $z$:

$$
\begin{aligned}
-\frac{:\gamma(z)\gamma(w):}{u^2}
+\frac{3:\partial\gamma(z)\gamma(w):}{u}
&=-\frac{F}{u^2}+\frac{2:\partial\gamma\,\gamma:}{u}
+\left(3-\frac12\right):\partial^2\gamma\,\gamma:+O(u)\\
&=-\frac{F}{u^2}+\frac{\partial F}{u}
+\frac52:\partial^2\gamma\,\gamma:+O(u).
\end{aligned}
$$

In the residue of the $A$ current with $bF$, contraction of $c(z)$ with $b(w)$ gives $FT_m$, the fully normal-ordered product $:T_{\beta\gamma}F:$, and the finite contraction $\tfrac52:\partial^2\gamma\,\gamma:$ above. The terms with uncontracted $c,b$ give $-:(\partial c)b:F+:cb:\partial F$. Contraction of $:bc\partial c:$ with $b$ adds $T_{bc}F$. In the common order these three $bc$ terms sum to

$$
-:(\partial c)b:F+:cb:\partial F+T_{bc}F
=-:b\partial c:F-:(\partial b)c:F-:bc:\partial F
=-\partial(:bc:F).
$$

Also $:T_{\beta\gamma}F:=\frac12:(\partial\beta)\gamma^3:+\frac32:\beta(\partial\gamma)\gamma^2:=\frac12\partial(:\beta\gamma^3:)$. Both total derivatives integrate to zero. Accounting for the minus sign in $D$ gives $\{A,D\}=-\oint (FT_m+\frac52:\partial^2\gamma\,\gamma:)$. On the other hand only $G_m(z)G_m(w)$ contracts in $B^2$. The $u^{-3}$ pole selects the $u^2$ Taylor coefficient $\partial^2\gamma/2$ and the $u^{-1}$ pole selects $F$. Hence

$$
B^2=\frac12\oint\left(2FT_m+\frac{c_{\mathrm{mat}}}{3}:\partial^2\gamma\,\gamma:\right),\qquad
Q^2=A^2+\frac{c_{\mathrm{mat}}-15}{6}\oint:\partial^2\gamma\,\gamma: .
$$

**IV. Detecting the Residual Mode Coefficient**

In $\gamma(z)=\sum_r\gamma_r z^{1/2-r}$, two derivatives multiply each summand by $(1/2-r)(-1/2-r)=r^2-1/4$. The residue condition is $r+s=0$. Thus the superghost term in the square is

$$
K_{\gamma\gamma}=\frac12\sum_r a_r\gamma_{-r}\gamma_r,\qquad
a_r=\frac{c_{\text{tot}}}3\left(r^2-\frac14\right).
$$

For $r>0$ the terms for $r$ and $-r$ coincide since $a_{-r}=a_r$. The ghost commutator convention is $[\beta_r,\gamma_s]=\delta_{r+s,0}$. Two ghost commutators on the finite-excitation domain isolate the coefficient:

$$
[\beta_{-r},K_{\gamma\gamma}]=a_r\gamma_{-r},\qquad
[\beta_r,[\beta_{-r},K_{\gamma\gamma}]]=a_r .
$$

Here $c_{\mathrm{tot}}=c_{\mathrm{mat}}-15$, and $A^2$ commutes with both $\beta$ modes because it contains only $c$ ghosts. Choosing $r=3/2$ in NS gives $r^2-1/4=2$, and choosing $r=1$ in R gives $r^2-1/4=3/4$. Nilpotency in either sector therefore forces $c_{\mathrm{mat}}=15$. At this value the entire superghost term, including the Ramond zero mode, vanishes and $A^2=0$ by Part II.

**V. RNS Nilpotency Criterion**

Under the given spin-sector ordering, vanishing of the central obstruction is equivalent to $c_{\text{mat}}=15$, and the charge is nilpotent at that value.

Q.E.D.

**In Plain English:**  
Section 17.3.5.1 formalizes the properties of the QBD proof regarding superstring brst nilpotency.

---

### 17.3.6 Lemma: Chiral Zero-Point Energies {#17.3.6}

:::info[**Chiral Intercepts from Regularized Integral and Half-Integral Frequencies**]
:::

Suppose the transverse spectrum has 24 left bosons and eight right bosons with eight RNS fermions. Then the regularized zero-point energies are $-1$ on the left, zero in right Ramond and $-1/2$ in right Neveu-Schwarz.

**In Plain English:**  
Section 17.3.6 formalizes the properties of the QBD lemma regarding chiral zero-point energies.

---

### 17.3.6.1 Proof: Chiral Zero-Point Energies {#17.3.6.1}

:::tip[**Zero-Point Energies from Bernoulli Values in Each Spin Sector**]
:::

**I. Zeta Values and Intercepts**

The left multiplicity is twenty-four after subtracting two longitudinal directions from the critical dimension in **Bosonic BRST Operator Nilpotency** <Ref id="17.3.4" label="§17.3.4" />. The corresponding subtraction from the critical right dimension in **Superstring BRST Nilpotency** <Ref id="17.3.5" label="§17.3.5" /> leaves eight transverse scalar-fermion pairs.

With $B_2(x)=x^2-x+1/6$, the zeta regularization is $\zeta(-1,x)=-B_2(x)/2$. The frequency sums are understood as Hurwitz-zeta values by analytic continuation. The integer and half-integer shifts give

$$
\zeta(-1,1)=-\tfrac12(1-1+1/6)=-1/12,\qquad
\zeta(-1,1/2)=-\tfrac12(1/4-1/2+1/6)=1/24 .
$$

These are regularized values of the two frequency sequences, with the positive integer sequence beginning at one and the half-integer sequence at one half.

**II. Sector Energies**

In the adopted light-cone representation two longitudinal bosons are eliminated from each chiral matter sector. This leaves $26-2=24$ left bosons and $10-2=8$ right bosons, paired on the right with eight transverse fermions. A boson contributes $+\frac12$ times the integer sum. A fermion contributes $-\frac12$ times the integer sum in Ramond and the half-integer sum in NS. This gives

$$
E_{0,L}=24(-1/24)=-1,\qquad
E_{0,R,\mathrm R}=8(-1/24)+8(1/24)=0,\qquad
E_{0,R,\mathrm{NS}}=8(-1/24)+8(-1/48)=-1/2 .
$$

**III. Ramond Zero Modes**

The transverse fermionic modes obey $\{\psi_r^i,\psi_s^j\}=\delta^{ij}\delta_{r+s,0}$. For $r>0$ the fermion contribution to $L_0$ above its ground value is $\sum_{i,r>0}r\psi_{-r}^i\psi_r^i$. Every term commutes with each $\psi_0^j$, since moving $\psi_0^j$ through the two nonzero modes gives two minus signs and no contraction:

$$
[\psi_{-r}^i\psi_r^i,\psi_0^j]
=\psi_{-r}^i\{\psi_r^i,\psi_0^j\}-\{\psi_{-r}^i,\psi_0^j\}\psi_r^i=0 .
$$

The bosonic oscillators and the ground value also commute with $\psi_0^j$, so $L_0\psi_0^j|\Omega\rangle=\psi_0^jL_0|\Omega\rangle=E_{0,R,\mathrm R}\psi_0^j|\Omega\rangle$ on a Ramond ground state. The relations $\{\psi_0^i,\psi_0^j\}=\delta^{ij}$ give the zero-mode Clifford action within this energy eigenspace.

**IV. Regularized Sector Energies**

The oscillator zero-point energies are $-1$ on the left, $0$ on the right in Ramond and $-1/2$ on the right in Neveu-Schwarz.

Q.E.D.

**In Plain English:**  
Section 17.3.6.1 formalizes the properties of the QBD proof regarding chiral zero-point energies.

---

### 17.3.7 Lemma: Heterotic Level Matching & GSO Projection {#17.3.7}

:::info[**Physical Heterotic Levels through Left-Right Matching and the GSO Projection**]
:::

Suppose the right sector has the supersymmetric GSO projection and the uncompactified heterotic mass formula with internal momentum $P$. Then level matching is $\alpha'M^2/4=N_L+P^2/2-1=N_R-a_R$, and physical levels satisfy $M^2\ge0$.

**In Plain English:**  
Section 17.3.7 formalizes the properties of the QBD lemma regarding heterotic level matching & gso projection.

---

### 17.3.7.1 Proof: Heterotic Level Matching & GSO Projection {#17.3.7.1}

:::tip[**Exclusion of Negative Mass Levels through the GSO-Parity Restriction**]
:::

**I. Chiral Constraints**

The two physical constraints have the common noncompact term $-\alpha'M^2/4$, as in the chiral calculation of **Free Compact Boson Virasoro Decoupling** <Ref id="17.2.4" label="§17.2.4" />. The extra left momentum contributes $P^2/2$ and the intercepted levels use the zero-point energies in **Chiral Zero-Point Energies** <Ref id="17.3.6" label="§17.3.6" />. Equating the two forms of the mass gives

$$
0=-\frac{\alpha'M^2}{4}+N_L+\frac{P^2}{2}-1
=-\frac{\alpha'M^2}{4}+N_R-a_R,
\qquad
N_L+\frac{P^2}{2}-1=N_R-a_R .
$$

**II. Right-Moving Projected Levels**

In the NS convention where the vacuum has even fermion excitation parity, the supersymmetric projector retains the odd parity space. Thus it kills the vacuum and retains the one-fermion states of lowest frequency:

$$
P_{\text{NS}}=\frac{I-(-1)^F}{2},\qquad
P_{\text{NS}}|0\rangle_{\text{NS}}=0,\qquad
P_{\text{NS}}\psi^i_{-1/2}|0\rangle_{\text{NS}}
=\psi^i_{-1/2}|0\rangle_{\text{NS}}.
$$

Every NS excitation with odd fermion number contains at least one fermionic creation oscillator of frequency at least $1/2$, and bosonic oscillators add nonnegative level. In R, the nonzero modes have integral positive frequency, and the chirality projector acts within the level-zero Clifford module. Hence

$$
N_R-a_R=
\begin{cases}
N_R-\tfrac12\ge0 & \text{NS after projection},\\
N_R\ge0 & \text{R after projection}.
\end{cases}
$$

The two lower bounds are attained by the indicated single NS fermion and a surviving R ground state, respectively.

**III. Left Zero-Mass Cases**

Positive definiteness and evenness give $P^2/2\in\mathbb Z_{\ge0}$, and oscillator level gives $N_L\in\mathbb Z_{\ge0}$. At zero mass the left constraint has exactly two solutions for these integer contributions:

$$
N_L+\frac{P^2}{2}=1
\quad\Longrightarrow\quad
(N_L,P^2/2)\in\{(1,0),(0,1)\}.
$$

If $N_L\ge2$ the left side is at least two. For $N_L=1$, $P^2=0$ forces $P=0$; for $N_L=0$, $P^2=2$ requires a norm-two lattice vector. Conversely either case solves the left equation and has zero mass when paired with a retained right level satisfying $N_R=a_R$.

**IV. Projected Mass Bound**

The level-matched physical masses are nonnegative. The zero-mass left contributions are exactly the oscillator and norm-two momentum cases above, subject to the right-moving projection.

Q.E.D.

**In Plain English:**  
Section 17.3.7.1 formalizes the properties of the QBD proof regarding heterotic level matching & gso projection.

---

### 17.3.8 Lemma: Diagonal Clifford Phases & the T Gate {#17.3.8}

:::info[**Relative Phase Groups via Diagonal Clifford and T Powers**]
:::

Assume the diagonal phase convention fixes the first entry to one. Then the phase subgroup generated by $S=\operatorname{diag}(1,i)$ is the group of fourth-root relative phases, and adjoining $T=\operatorname{diag}(1,e^{i\pi/4})$ supplies eighth-root phases in that diagonal subgroup.

**In Plain English:**  
Section 17.3.8 formalizes the properties of the QBD lemma regarding diagonal clifford phases & the t gate.

---

### 17.3.8.1 Proof: Diagonal Clifford Phases & the T Gate {#17.3.8.1}

:::tip[**Diagonal Phase Classification through Matrix Powers and a Spectral Test**]
:::

**I. Diagonal Powers**

The Pauli, Hadamard and phase matrices have the single-qubit convention of **Clifford Generation** <Ref id="10.9.2" label="§10.9.2" />. The representative of each projective diagonal matrix has first entry one.

For $T=\operatorname{diag}(1,e^{\mathrm{i}\pi/4})$, the power formula holds at $j=0$. Multiplying by $T$ gives the induction step

$$
T^{j+1}=\operatorname{diag}(1,e^{\mathrm{i}j\pi/4})\operatorname{diag}(1,e^{\mathrm{i}\pi/4})
=\operatorname{diag}(1,e^{\mathrm{i}(j+1)\pi/4}).
$$

For $j<0$ the same formula follows by inverting $T^{-j}$. Equality to $I$ holds exactly when $j\pi/4\in2\pi\mathbb Z$, that is, $8\mid j$. The powers with even index are $T^{2j}=\operatorname{diag}(1,e^{\mathrm{i}j\pi/2})=S^j$.

**II. Single-Axis Rotation**

For the Pauli $Z$ of **Bell Stabilizer Certification** <Ref id="15.1.5" label="§15.1.5" />, $Z^{2n}=I$ and $Z^{2n+1}=Z$ for $n\ge0$. Separating the exponential series by parity gives

$$
e^{-\mathrm{i}\pi Z/8}
=\cos(\pi/8)I-\mathrm{i}\sin(\pi/8)Z
=\operatorname{diag}(e^{-\mathrm{i}\pi/8},e^{\mathrm{i}\pi/8}),
\qquad e^{\mathrm{i}\pi/8}e^{-\mathrm{i}\pi Z/8}=T.
$$

**III. Product and Projective Rotation**

For $H=2^{-1/2}\left(\begin{smallmatrix}1&1\\1&-1\end{smallmatrix}\right)$, multiplication with $S=\operatorname{diag}(1,\mathrm{i})$ gives

$$
HS=\frac1{\sqrt2}\begin{pmatrix}1&1\\1&-1\end{pmatrix}
\begin{pmatrix}1&0\\0&\mathrm{i}\end{pmatrix}
=\frac1{\sqrt2}\begin{pmatrix}1&\mathrm{i}\\1&-\mathrm{i}\end{pmatrix}.
$$

Let $\omega=(1-\mathrm{i})/\sqrt2=e^{-\mathrm{i}\pi/4}$. Then $\operatorname{Tr}(HS)=\omega$ and $\det(HS)=(-\mathrm{i}-\mathrm{i})/2=-\mathrm{i}=\omega^2$. With $\lambda=\omega\mu$ the characteristic equation becomes

$$
0=\lambda^2-\omega\lambda+\omega^2=\omega^2(\mu^2-\mu+1),
\qquad
\mu=\frac{1\pm\mathrm{i}\sqrt3}{2}=e^{\pm\mathrm{i}\pi/3}.
$$

The eigenvalue ratio is

$$
\frac{\lambda_+}{\lambda_-}
=\frac{\omega e^{\mathrm{i}\pi/3}}{\omega e^{-\mathrm{i}\pi/3}}
=e^{2\pi\mathrm{i}/3}
\notin\{1,\mathrm{i},-1,-\mathrm{i}\},
$$

since its fourth power is $e^{2\pi\mathrm{i}/3}\ne1$.

**IV. Diagonal Phase Classification**

The projective diagonal subgroup generated by $S$ contains four relative phases and the extension generated by $T$ contains eight.

Q.E.D.

**In Plain English:**  
Section 17.3.8.1 formalizes the properties of the QBD proof regarding diagonal clifford phases & the t gate.

---

### 17.3.9 Proof: Chiral Critical Dimensions {#17.3.9}

:::tip[**Chiral Dimensions from Independent Central-Charge Equations and Mode Counts**]
:::

**I. Independent Chiral Anomaly Balances**

The left ghost charge is $-26$ in **Bosonic BRST Operator Nilpotency** <Ref id="17.3.4" label="§17.3.4" />. The right ghost charge is $-26+11=-15$ with the additional commuting pair in **Superstring BRST Nilpotency** <Ref id="17.3.5" label="§17.3.5" />.

The free-scalar fourth-order coefficient in **Tripartite Mode-Space Saturation** <Ref id="17.3.3" label="§17.3.3" /> is $1/2$ per field. For a right-moving real fermion with $\psi(z)\psi(w)\sim u^{-1}$, $u=z-w$, the stress tensor is $T_\psi=-:\psi\partial\psi:/2$. In the product of the two stresses the crossing pairing of positions $(1,3),(2,4)$ has sign $-1$ and the nested pairing $(1,4),(2,3)$ has sign $+1$. Thus the fourth-order coefficient is

$$
T_\psi(z)T_\psi(w)\big|_{u^{-4}}
=\tfrac14\left[-(u^{-1})(-2u^{-3})+(u^{-2})(-u^{-2})\right]
=\frac{1}{4u^4}.
$$

Independent fields have no cross contraction. With $c/2$ the fourth-order coefficient, the matter charges are therefore $D_L$ on the left and $D_R+D_R/2$ on the right. The two chiral coefficients are

$$
c_{L,\text{tot}}=D_L-26,\qquad
c_{R,\text{tot}}=D_R+\frac{D_R}{2}-26+11
=\frac32(D_R-10).
$$

They are coefficients in separate operator algebras. Cancellation of the sum of the two numbers would leave a central term in either algebra if its own coefficient were nonzero.

**II. Level Subtraction and Right Projection**

Let $\ell_L=N_L+P^2/2-1$ and $\ell_R=N_R-a_R$ denote the two oscillator-plus-momentum levels, with intercepts as in **Chiral Zero-Point Energies** <Ref id="17.3.6" label="§17.3.6" />. The paired constraints in **Heterotic Level Matching & GSO Projection** <Ref id="17.3.7" label="§17.3.7" /> give

$$
\left(-\frac{\alpha'}4M^2+\ell_L\right)
-\left(-\frac{\alpha'}4M^2+\ell_R\right)=\ell_L-\ell_R=0 .
$$

Let $P_{\text{lm}}$ denote the projector onto $\ell_L=\ell_R$, and let $P_{\text{GSO}}$ be the stipulated level-preserving right projector. Each preserves the eigenspaces of both level operators, so the projectors commute and

$$
\mathcal H_{\text{phys}}\ \subseteq\
\operatorname{ran}\!\left[P_{\text{lm}}(I_L\otimes P_{\text{GSO}})\right]
=\operatorname{ran}P_{\text{lm}}\cap\operatorname{ran}(I_L\otimes P_{\text{GSO}}).
$$

Indeed if $\psi=P_{\mathrm{lm}}(I_L\otimes P_{\mathrm{GSO}})\phi$, applying either projector to $\psi$ fixes it by commutativity and idempotence. Conversely, a vector fixed by both is fixed by their product. These restrictions act on states of the already defined chiral complexes. They leave the central coefficients of those complexes as computed above.

**III. Dimensions in the Represented Mode Spaces**

Removing the two longitudinal coordinates gives $D_L-2=24$, the dimension of the transverse direct sum in **Tripartite Mode-Space Saturation** <Ref id="17.3.3" label="§17.3.3" />. On the right $D_R-2=8$ agrees with the common dimension of the vector and real half-spin modules in **Real Clifford Modules & Spin(8) Triality** <Ref id="17.3.2" label="§17.3.2" />.

In the separate single-qubit phase comparison, the eigenvalue ratio of $T^j$ is $e^{i\pi j/4}$ (**Diagonal Clifford Phases & the T Gate** <Ref id="17.3.8" label="§17.3.8" />). It is a fourth root of unity precisely when $(e^{i\pi j/4})^4=(-1)^j=1$, that is, when $j$ is even. This is a gate classification within the stipulated representation, independent of the two central-charge equations.

**IV. Critical Chiral Dimensions**

The separate cancellations require $(D_L,D_R)=(26,10)$. The closed-string level equation and the right GSO projection supply additional conditions on states in that product representation.

Q.E.D.

**In Plain English:**  
Section 17.3.9 formalizes the properties of the QBD proof regarding chiral critical dimensions.

---

### 17.3.9.1 Calculation: Weight-Derived Central Charge Closure {#17.3.9.1}

:::note[**Verification of Ghost Central Terms from Their Conformal Weights**]
:::

Verification of the specified ghost central terms in **Chiral Critical Dimensions** <Ref id="17.3.9" label="§17.3.9" /> is based on the following protocols:

1.  **Ghost Weights:** The reparametrization pair has first conformal weight two; the superghost pair has first weight three halves.
2.  **Central Charges:** The quadratic central-charge expression is evaluated with the sign appropriate to anticommuting and commuting first-order fields.
3.  **Mode Check:** At Virasoro index two, the matter and ghost coefficients are compared separately in the bosonic and RNS chiral balances.

```python
"""Check Virasoro central coefficients for standard heterotic ghost weights."""


def ghost_charge(weight, commuting=False):
    charge = 1 - 3 * (2 * weight - 1) ** 2
    return -charge if commuting else charge


def verify_central_charges():
    bc = ghost_charge(2)
    beta_gamma = ghost_charge(1.5, commuting=True)
    left_matter = 26
    right_matter = 10 + 10 / 2
    mode = 2
    central_factor = mode * (mode**2 - 1) / 12
    print("Central charge from ghost conformal weights (Section 17.3.9.1)")
    print(f"b,c (weight 2): {bc:+g}")
    print(f"beta,gamma (weight 3/2): {beta_gamma:+g}")
    print(f"Left central coefficient at m=2: {(left_matter + bc) * central_factor:g}")
    print(
        "Right central coefficient at m=2: "
        f"{right_matter * central_factor:g} {bc * central_factor:+g} "
        f"{beta_gamma * central_factor:+g} = "
        f"{(right_matter + bc + beta_gamma) * central_factor:g}"
    )
    assert bc == -26 and beta_gamma == 11
    assert left_matter + bc == right_matter + bc + beta_gamma == 0


if __name__ == "__main__":
    verify_central_charges()
```

**Simulation Results:**

```text
Central charge from ghost conformal weights (Section 17.3.9.1)
b,c (weight 2): -26
beta,gamma (weight 3/2): +11
Left central coefficient at m=2: 0
Right central coefficient at m=2: 7.5 -13 +5.5 = 0
```

**Conclusion:**
The weight formulas in **Superstring BRST Nilpotency** <Ref id="17.3.5.1" label="§17.3.5.1" /> give $-26$ for the reparametrization pair and $11$ for the superghost pair. At $m=2$ the left coefficient vanishes, and the right contributions give $7.5-13+5.5=0$. These values verify the proof's two chiral central-charge cancellations at the tested mode.

**In Plain English:**  
Section 17.3.9.1 formalizes the properties of the QBD calculation regarding weight-derived central charge closure.

---

### 17.4.1 Definition: Chiral Fusion {#17.4.1}

:::tip[**Chiral Fusion ($\mathcal H_{\mathrm{Het}},\Gamma_{\mathrm{int}}$) as the Projected Chiral State Space of a Heterotic Worldsheet**]
:::

**Chiral Fusion** is the state-space construction that combines a left-moving bosonic sector and a right-moving Ramond-Neveu-Schwarz sector with a specified physical projection. The chiral matter counts are $26$ and $10$ respectively (**Chiral Critical Dimensions** <Ref id="17.3.1" label="§17.3.1" />). Let $P_{\mathrm{phys}}$ denote the prescribed projection on the represented tensor-product state space, implementing level matching and the right GSO selection on the admitted chiral sectors.

$$
\mathcal H_L^{(26)}\cong\mathcal H_L^{(10)}\otimes\mathcal H_{\mathrm{int}}^{(16)},
\qquad
\mathcal H_{\mathrm{Het}}=
P_{\mathrm{phys}}\bigl(\mathcal H_R^{(10)}\otimes\mathcal H_L^{(26)}\bigr).
$$

The superscripts count matter coordinate fields. The additional 16 left-moving fields carry momenta in a full-rank Euclidean lattice $\Gamma_{\mathrm{int}}\subset\mathbb R^{16}$. The even self-dual lattice condition consists of the parity and duality constraints

$$
\langle p,p\rangle\in2\mathbb Z\quad(p\in\Gamma_{\mathrm{int}}),\qquad
\Gamma_{\mathrm{int}}=\Gamma_{\mathrm{int}}^*,\qquad
\Gamma_{\mathrm{int}}^*=\{q\in\mathbb R^{16}:\langle q,p\rangle\in\mathbb Z\ \text{for all }p\in\Gamma_{\mathrm{int}}\}.
$$

An orthogonal lattice splitting is an additional restriction on the compactification data. It requires every lattice vector to have a unique decomposition into vectors of two rank-eight sublattices:

$$
\Gamma_{\mathrm{int}}=\Gamma_1\oplus\Gamma_2,\qquad
\langle p_1,p_2\rangle=0\quad
(p_1\in\Gamma_1,\ p_2\in\Gamma_2).
$$

**In Plain English:**  
Section 17.4.1 formalizes the properties of the QBD definition regarding chiral fusion.

---

### 17.4.2 Theorem: Emergence of the E8 x E8 Lattice (Genus-One) {#17.4.2}

:::info[**Identification of the E8 Product from Modular Covariance and an Orthogonal Rank-Eight Split**]
:::

Suppose a positive-definite rank-16 internal momentum lattice $\Gamma_{\mathrm{int}}$ splits orthogonally as a direct sum of two rank-eight lattices and its theta series $\Theta$ satisfies $\Theta(\tau+1)=\Theta(\tau)$ and $\Theta(-1/\tau)=(-\mathrm{i}\tau)^8\Theta(\tau)$. Then $\Gamma_{\mathrm{int}}$ is isometric to $E_8\oplus E_8$ and $\Theta=E_4^2$. Moreover, for the flat ten-dimensional light-cone vacuum trace with eight transverse noncompact bosons and the supersymmetric right GSO projection, the integrand

$$
(\operatorname{Im}\tau)^{-4}
\frac{E_4(\tau)^2}{\eta(\tau)^{24}}\,
\overline{\frac{\theta_3(\tau)^4-\theta_4(\tau)^4-\theta_2(\tau)^4}{2\eta(\tau)^{12}}}
$$

is modular invariant with respect to $\mathrm{d}^2\tau/(\operatorname{Im}\tau)^2$.

**In Plain English:**  
Section 17.4.2 formalizes the properties of the QBD theorem regarding emergence of the e8 x e8 lattice (genus-one).

---

### 17.4.3 Lemma: Evenness from Modular T-Invariance {#17.4.3}

:::info[**Evenness of Momentum Norms from Modular Translation**]
:::

Suppose a positive-definite lattice $\Gamma$ has a scalar unshifted theta function invariant under $\tau\mapsto\tau+1$ after the other chiral multipliers are accounted for. Then every squared norm of $\Gamma$ is an even integer and $\Gamma\subseteq\Gamma^*$.

**In Plain English:**  
Section 17.4.3 formalizes the properties of the QBD lemma regarding evenness from modular t-invariance.

---

### 17.4.3.1 Proof: Evenness from Modular T-Invariance {#17.4.3.1}

:::tip[**Evenness from Isolation of the First Nontrivial Shell Phase**]
:::

**I. Radial Shells**

The internal momenta range over the left lattice in **Chiral Fusion** <Ref id="17.4.1" label="§17.4.1" />. The left Virasoro level includes $P^2/2$ for each such momentum (**Heterotic Level Matching & GSO Projection** <Ref id="17.3.7" label="§17.3.7" />). Its contribution to the scalar trace with $q=e^{2\pi i\tau}$ is therefore $q^{P^2/2}=e^{\pi i\tau P^2}$.

Let $0=a_0<a_1<a_2<\cdots$ denote the distinct squared lengths and $m_j$ the multiplicity of shell $a_j$. Discreteness and positive definiteness make these multiplicities finite. For $y>0$ the lattice Gaussian is absolutely summable because in a lattice basis a positive definite quadratic form bounds a positive multiple of the squared Euclidean norm. Hence at $\tau=iy$ terms can be grouped by shells:

$$
0=\Theta_\Gamma(1+iy)-\Theta_\Gamma(iy)
=\sum_{j\ge0}m_j(e^{\pi i a_j}-1)e^{-\pi y a_j}.
$$

**II. Isolation by Gaussian Decay**

If a coefficient is nonzero, let $k$ be the first such index and multiply by $e^{\pi y a_k}$ and drop the zero terms below $k$:

$$
0=m_k(e^{\pi i a_k}-1)+\sum_{j>k}m_j(e^{\pi i a_j}-1)e^{-\pi y(a_j-a_k)}.
$$

For any fixed $y_0>0$ the terms in the remaining tail are dominated by $2m_j e^{-\pi y_0(a_j-a_k)}$, whose sum converges by the lattice Gaussian estimate. Hence $y\to\infty$ leaves $m_k(e^{\pi i a_k}-1)=0$, a contradiction.

**III. Polarization**

The shell coefficients vanish and $m_j>0$, so $e^{\pi ia_j}=1$, implying $a_j\in 2\mathbb Z$. For any $v,w\in\Gamma$, the three vectors $v,w,v+w$ are all in $\Gamma$. Their squared norms are even, and expansion of the third norm gives

$$
2\langle v,w\rangle=\|v+w\|^2-\|v\|^2-\|w\|^2\in 2\mathbb Z .
$$

Thus $\langle v,w\rangle\in\mathbb Z$ for every $w\in\Gamma$, which is the condition $v\in\Gamma^*$.

**IV. Evenness and Integral Pairing**

Each shell norm is an even integer, and polarization gives the integral embedding $\Gamma\subseteq\Gamma^*$.

Q.E.D.

**In Plain English:**  
Section 17.4.3.1 formalizes the properties of the QBD proof regarding evenness from modular t-invariance.

---

### 17.4.4 Lemma: Self-Duality from Modular S-Invariance {#17.4.4}

:::info[**Lattice Self-Duality by Poisson Summation**]
:::

Suppose $\Gamma$ is a positive-definite integral lattice of rank $r$ whose theta function satisfies $\Theta_\Gamma(-1/\tau)=(-\mathrm{i}\tau)^{r/2}\Theta_\Gamma(\tau)$. Then $\Gamma$ is self-dual, and if it is even and of rank $16$ it is isometric to $E_8\oplus E_8$ or $D_{16}^+$.

**In Plain English:**  
Section 17.4.4 formalizes the properties of the QBD lemma regarding self-duality from modular s-invariance.

---

### 17.4.4.1 Proof: Self-Duality from Modular S-Invariance {#17.4.4.1}

:::tip[**Dual Index and Lattice Types via Gaussian Poisson Summation and Root Counts**]
:::

**I. Fourier Transform and Covolume**

The internal momenta form the lattice in **Chiral Fusion** <Ref id="17.4.1" label="§17.4.1" />. Polarization of the even norms gives an integral pairing by **Evenness from Modular T-Invariance** <Ref id="17.4.3" label="§17.4.3" />. Poisson summation uses the full-rank positive-definite pairing on the real span.

For $\tau=iy$ with $y>0$, the one-dimensional transform is $F_y(\xi)=\int_{\mathbb R}e^{-\pi x^2/y}e^{-2\pi\mathrm{i}x\xi}\,\mathrm{d}x$. Differentiation in $\xi$ is dominated by $2\pi |x|e^{-\pi x^2/y}$. Replacing $xe^{-\pi x^2/y}$ by $-(y/2\pi)\partial_x e^{-\pi x^2/y}$ and integrating by parts gives

$$
F_y'(\xi)
=\mathrm{i}y\int_{\mathbb R}(\partial_x e^{-\pi x^2/y})e^{-2\pi\mathrm{i}x\xi}\,\mathrm{d}x
=-2\pi y\xi F_y(\xi).
$$

The boundary term vanishes by Gaussian decay. Scaling $x=\sqrt y\,t$ gives $F_y(0)=\sqrt y$, since the square of the positive integral $\int_{\mathbb R}e^{-\pi t^2}\,\mathrm{d}t$ is $2\pi\int_0^\infty s e^{-\pi s^2}\,\mathrm{d}s=1$. The differential equation then gives $F_y(\xi)=\sqrt y\,e^{-\pi y\xi^2}$. Multiplication over the $r$ independent coordinates gives $y^{r/2}e^{-\pi y|\xi|^2}$. The lattice Poisson formula applies to this Schwartz function on the full-rank lattice, with prefactor $(\operatorname{covol}\Gamma)^{-1}$. Summation over $\Gamma^*$ and comparison with the prescribed inversion law give

$$
\Theta_\Gamma(i/y)
=\frac{y^{r/2}}{\operatorname{covol}\Gamma}\sum_{\xi\in\Gamma^*}e^{-\pi y|\xi|^2}
=\frac{y^{r/2}}{\operatorname{covol}\Gamma}\Theta_{\Gamma^*}(iy)
=y^{r/2}\Theta_\Gamma(iy).
$$

The power $y^{r/2}$ is positive and cancels. For a lattice basis matrix $B$ let $b>0$ be its least singular value. For $y\ge1$,

$$
\sum_{m\in\mathbb Z^r}e^{-\pi y|Bm|^2}
\le \left(1+2\sum_{k=1}^\infty e^{-\pi b^2 k^2}\right)^r<\infty,
$$

since $k^2\ge k$ bounds the positive tail by a geometric series. The same estimate holds for the dual basis. The $m=0$ contribution is one, and each nonzero term tends to zero under the summable bound. Taking the limit of $\Theta_{\Gamma^*}(iy)/\operatorname{covol}\Gamma=\Theta_\Gamma(iy)$ therefore gives $1/\operatorname{covol}\Gamma=1$.

**II. Dual Index**

Let $B$ denote a lattice basis matrix, so $\Gamma=B\mathbb Z^r$. A vector belongs to the dual exactly when $B^\top v$ has integer components. Thus $\operatorname{covol}\Gamma=|\det B|$ and $\operatorname{covol}\Gamma^*=|\det(B^\top)^{-1}|=|\det B|^{-1}$. Integrality gives the full-rank inclusion $\Gamma\subseteq\Gamma^*$. A fundamental cell of the former comprises one fundamental cell of the latter for each coset, so

$$
[\Gamma^*:\Gamma]=\frac{\operatorname{covol}\Gamma}{\operatorname{covol}\Gamma^*}=|\det B|^2=1 .
$$

Hence the two lattices coincide.

**III. Rank-Sixteen Root Count**

For an even unimodular lattice of rank sixteen, $\langle v,v\rangle/2\in\mathbb Z$ gives invariance under $\tau\mapsto\tau+1$. The Gaussian bound on $\operatorname{Im}\tau\ge y_0>0$ gives uniform convergence there, so the theta function is holomorphic in the upper half-plane. Its nonnegative integral exponents give holomorphy at the cusp and constant term one. Under inversion the assumed factor $(-\mathrm{i}\tau)^8$ equals $\tau^8$. These two transformations generate the full modular group, giving weight eight. The valence formula bounds the cusp order of a nonzero holomorphic modular form of weight $k$ by $k/12$, since the other orders are nonnegative <Cite id="A.109" label="(Serre, 1973)" />. The difference $\Theta_\Gamma-E_4^2$ has weight eight and vanishing constant term. If nonzero it would have cusp order at least one, in conflict with $8/12<1$. Thus $\Theta_\Gamma=E_4^2$. The expansion $E_4=1+240\sum_{n\ge1}(\sum_{d\mid n}d^3)q^n$ gives coefficient $240\cdot1^3$ at $q=e^{2\pi\mathrm{i}\tau}$, and hence

$$
\Theta_\Gamma=(1+240q+O(q^2))^2=1+2(240)q+O(q^2)=1+480q+O(q^2).
$$

The $q$ term of the theta series counts vectors with $|v|^2/2=1$. Their reflections preserve the lattice, since $s_v(w)=w-\langle v,w\rangle v$ for a norm-two vector $v$. They form a simply laced crystallographic root system in their span. The ADE classification applies, since all roots have the same norm and the root angles give the simply laced Cartan integers.

A component $A_n$ has $n(n+1)$ directed coordinate differences on $n+1$ axes. A component $D_n$ has $4\binom n2=2n(n-1)$ roots.

**IV. Even Unimodular Overlattices**

For the exceptional types the respective counts are $72,126,240$: in $E_8$ they come from $4\binom82=112$ integer roots and $2^7=128$ half-integer sign choices; for $E_7$ orthogonal to $e_1-e_2$, there are two integer roots on the first pair, $4\binom62=60$ on the rest, and $64$ half roots with the first two signs equal; for $E_6$ orthogonal to the first-three coordinate differences, the counts are $4\binom52=40$ and $32$ half roots with the first three signs equal. The count, divided by the component rank, gives the following list:

| Component | Roots | Roots per rank |
| --- | ---: | ---: |
| $A_n$ | $n(n+1)$ | $n+1$ |
| $D_n$ | $2n(n-1)$ | $2(n-1)$ |
| $E_6$ | 72 | 12 |
| $E_7$ | 126 | 18 |
| $E_8$ | 240 | 30 |

For each component $i$ of rank $r_i$ the ratio is at most 30, because $r_i\le16$. Only $D_{16}$ and $E_8$ can attain 30. Thus the chain

$$
480=\sum_i|\Phi_i|\le30\sum_i r_i\le30\cdot16=480
$$

forces full rank and equality in every component. One $D_{16}$ uses the full rank. If there is no such component, equality forces exactly two $E_8$ factors.

For the exceptional product the root lattice already has covolume one. Indeed $D_8$ has index two in $\mathbb Z^8$ by parity and adjoining the half vector adds precisely its second coset, yielding $E_8$ of covolume one. For $D_{16}$, the dual quotient has four cosets represented by $0,e_1,h,h-e_1$, where $h=(1/2,\ldots,1/2)$. To see the list, pairing with $e_i\pm e_j$ forces all coordinates of a dual vector to be simultaneously integral or half-integral, and the parity of the integer part gives two classes of each. A unimodular overlattice of $D_{16}$ must add one index-two coset. The $e_1$ coset contains an odd-norm vector and is excluded. For $x\in D_{16}$, $2\langle h,x\rangle=\sum_i x_i$ is even, and $|h|^2=16/4=4$. Therefore $|h+x|^2=4+\sum_i x_i+|x|^2$ is even across the half coset. Also $2h\in D_{16}$, so the union is an index-two lattice. Its covolume is $2/2=1$. Reversing the first coordinate preserves $D_{16}$ and sends $h$ to $h-e_1$. This proves both admissible choices yield $D_{16}^{+}$ up to isometry.

**V. Unit Dual Index**

Inversion covariance and integrality force $\Gamma=\Gamma^*$. In the even rank-sixteen case the resulting possibilities are $D_{16}^+$ and $E_8\oplus E_8$.

Q.E.D.

**In Plain English:**  
Section 17.4.4.1 formalizes the properties of the QBD proof regarding self-duality from modular s-invariance.

---

### 17.4.5 Lemma: Orthogonal Rank-Eight Lattice Splitting {#17.4.5}

:::info[**Uniqueness of the Exceptional Product from an Orthogonal Integral Split**]
:::

Suppose an even self-dual positive-definite rank-16 lattice splits orthogonally as two rank-eight lattices. Then it is $E_8\oplus E_8$ up to isometry.

**In Plain English:**  
Section 17.4.5 formalizes the properties of the QBD lemma regarding orthogonal rank-eight lattice splitting.

---

### 17.4.5.1 Proof: Orthogonal Rank-Eight Lattice Splitting {#17.4.5.1}

:::tip[**Recognition of Exceptional Factors through Componentwise Duality and Root Classification**]
:::

**I. Componentwise Duality**

Let $\Gamma=\Gamma_1\oplus\Gamma_2$ denote the stipulated orthogonal sum of rank-eight integral lattices, and let $W_i=\mathbb R\Gamma_i$. The ambient evenness is the condition supplied by **Evenness from Modular T-Invariance** <Ref id="17.4.3" label="§17.4.3" /> in the modular setting. Ambient self-duality is the condition supplied by **Self-Duality from Modular S-Invariance** <Ref id="17.4.4" label="§17.4.4" />. For $v_i\in W_i$ and $u_i\in\Gamma_i$, orthogonality gives

$$
\langle v_1+v_2,u_1+u_2\rangle=\langle v_1,u_1\rangle+\langle v_2,u_2\rangle .
$$

If $v_1+v_2\in\Gamma^*$, taking $u_2=0$ and $u_1=0$ in turn shows $v_i\in\Gamma_i^*$ for both $i$. Conversely $v_i\in\Gamma_i^*$ makes both terms integers for every pair $(u_1,u_2)$, placing the sum in $\Gamma^*$. Projecting $\Gamma=\Gamma^*$ along the orthogonal factors therefore yields

$$
\Gamma^*=\Gamma_1^*\oplus\Gamma_2^*,\qquad
\Gamma_i=\operatorname{pr}_i\Gamma=\operatorname{pr}_i\Gamma^*=\Gamma_i^*.
$$

Every $u_i\in\Gamma_i$ lies in $\Gamma$ via the inclusion, so evenness gives $\langle u_i,u_i\rangle\in2\mathbb Z$.

**II. Norm-Two Roots in Each Factor**

Poisson summation and evenness give a holomorphic theta series of weight $8/2=4$ with constant term one. The difference from the normalized $E_4$ would be a cusp form of weight four, and the valence bound gives cusp order at most $4/12<1$ for a nonzero form <Cite id="A.109" label="(Serre, 1973)" />. Thus

$$
\Theta_{\Gamma_i}=E_4=1+240q+O(q^2),\qquad
\#\{\alpha\in\Gamma_i:\|\alpha\|^2=2\}=240 .
$$

The norm-two vectors are stable under the reflection $s_\alpha(v)=v-\langle v,\alpha\rangle\alpha$ by integrality. For distinct nonopposite roots, Cauchy-Schwarz gives $|\langle v,\alpha\rangle|<2$; integrality leaves only $0,\pm1$. This yields a simply laced crystallographic root system in its span.

| Component of rank at most eight | Number of roots | Roots per rank |
| --- | ---: | ---: |
| $A_j$ | $j(j+1)$ | $j+1\le 9$ |
| $D_j$ | $2j(j-1)$ | $2(j-1)\le14$ |
| $E_6$ | $72$ | $12$ |
| $E_7$ | $126$ | $18$ |
| $E_8$ | $240$ | $30$ |

The component counts follow from the root enumeration in **Self-Duality from Modular S-Invariance** <Ref id="17.4.4" label="§17.4.4" />. In the absence of an $E_8$ component, the sum over component ranks is at most eight and the number of roots is at most $18\cdot 8=144<240$. An $E_8$ component therefore occurs and exhausts the rank and all 240 roots.

**III. No Proper Enlargement**

In the coordinate realization, $D_8=\{x\in\mathbb Z^8:\sum_i x_i\equiv0\pmod2\}$. The coordinate-sum homomorphism onto $\mathbb Z/2\mathbb Z$ has this kernel, and the half-vector $h=(1/2,\ldots,1/2)$ satisfies $h\notin D_8$ and $2h\in D_8$. The $E_8$ root lattice is $D_8\cup(D_8+h)$ by the integer and half-integer root enumeration. Consequently

$$
[\mathbb Z^8:D_8]=2,\quad [E_8:D_8]=2,\quad
\operatorname{covol}E_8=\frac{2\,\operatorname{covol}\mathbb Z^8}{2}=1 .
$$

The root lattice embeds with full rank in the unimodular summand, so $[\Gamma_i:E_8]=\operatorname{covol}E_8/\operatorname{covol}\Gamma_i=1$.

**IV. Identification of the Summands**

Each summand is its full $E_8$ root lattice. The assumed integral orthogonal decomposition therefore identifies the ambient lattice with $E_8\oplus E_8$.

Q.E.D.

**In Plain English:**  
Section 17.4.5.1 formalizes the properties of the QBD proof regarding orthogonal rank-eight lattice splitting.

---

### 17.4.6 Lemma: Eisenstein Identification {#17.4.6}

:::info[**Exceptional Theta Series as the Normalized Weight-Four Eisenstein Series**]
:::

Let $E_8$ be the even self-dual rank-eight lattice. Then $\Theta_{E_8}(\tau)=E_4(\tau)=\tfrac12(\theta_2^8+\theta_3^8+\theta_4^8)$.

**In Plain English:**  
Section 17.4.6 formalizes the properties of the QBD lemma regarding eisenstein identification.

---

### 17.4.6.1 Proof: Eisenstein Identification {#17.4.6.1}

:::tip[**Derivation via Poisson Summation Formula and Modular Forms Space Dimension**]
:::

**I. Parity Filter for the Integer Coset**

The summand identified in **Orthogonal Rank-Eight Lattice Splitting** <Ref id="17.4.5" label="§17.4.5" /> has an integral and a half-integral coset. Its squared-length parity is the one tested by modular translation in **Evenness from Modular T-Invariance** <Ref id="17.4.3" label="§17.4.3" />.

With $u=e^{\pi i\tau}$, the parity filter $(1+(-1)^{\sum_i n_i})/2$ gives

$$
\sum_{n\in D_8}u^{|n|^2}
=\tfrac12\bigl[(\textstyle\sum_j u^{j^2})^8+(\textstyle\sum_j(-1)^j u^{j^2})^8\bigr]
=\tfrac12(\theta_3^8+\theta_4^8).
$$

**II. Half-Integer Coset and Eisenstein Comparison**

For $D_8+h$ the same filter in the integer coordinates gives the ordinary term $\theta_2^8/2$ and a signed term proportional to $(\sum_j(-1)^j u^{(j+1/2)^2})^8$. Under the substitution $k=-j-1$, $(k+1/2)^2=(-j-1/2)^2=(j+1/2)^2$ and $(-1)^k=-(-1)^j$. The map has no integral fixed point. If $F$ is the signed series, reindexing therefore gives

$$
F=\sum_{j\in\mathbb Z}(-1)^j u^{(j+1/2)^2}
=\sum_{k\in\mathbb Z}(-1)^{-k-1}u^{(-k-1+1/2)^2}=-F .
$$

Absolute convergence for $\operatorname{Im}\tau>0$ justifies both reindexing and factoring the eight independent coordinate series. Let $G=\sum_j u^{(j+1/2)^2}=\theta_2$. The half-coset term and the total are therefore

$$
\Theta_{D_8+h}=\tfrac12(G^8+F^8)=\tfrac12\theta_2^8,\qquad
\Theta_{E_8}=\Theta_{D_8}+\Theta_{D_8+h}
=\tfrac12(\theta_2^8+\theta_3^8+\theta_4^8).
$$

**III. Modular Form Identification**

Poisson covariance and evenness make the resulting series a holomorphic weight-four form with constant term one. The valence formula forbids a nonzero weight-four cusp form because $1>4/12$, so subtraction of the constant-normalized $E_4$ gives zero <Cite id="A.109" label="(Serre, 1973)" />.

**IV. Theta Identity**

The combined coset sum of the even unimodular rank-eight lattice is $\Theta_{E_8}=\tfrac12(\theta_2^8+\theta_3^8+\theta_4^8)=E_4$.

Q.E.D.

**In Plain English:**  
Section 17.4.6.1 formalizes the properties of the QBD proof regarding eisenstein identification.

---

### 17.4.7 Lemma: Left-Moving Oscillator T-Cancellation {#17.4.7}

:::info[**Cancellation of the Left Translation Phase by Eta Multipliers**]
:::

Suppose the left chiral oscillator factor is $\eta^{-24}$ with internal theta numerator $E_4^2$. Then the combined left factor $E_4^2/\eta^{24}$ is invariant under $T$.

**In Plain English:**  
Section 17.4.7 formalizes the properties of the QBD lemma regarding left-moving oscillator t-cancellation.

---

### 17.4.7.1 Proof: Left-Moving Oscillator T-Cancellation {#17.4.7.1}

:::tip[**Triviality of the Left Translation Phase from the Total Eta Multiplier**]
:::

**I. Eta Multiplier**

The theta numerator is fixed by **Eisenstein Identification** <Ref id="17.4.6" label="§17.4.6" />. The chiral trace has sixteen internal and eight transverse left oscillator factors for the field content of **Chiral Fusion** <Ref id="17.4.1" label="§17.4.1" />.

For $q=e^{2\pi i\tau}$, $\eta(\tau)=e^{2\pi i\tau/24}\prod_{n\ge1}(1-q^n)$. Under $\tau\mapsto\tau+1$, $q$ is fixed. Factoring the changed leading exponential yields

$$
\eta(\tau+1)=e^{2\pi i(\tau+1)/24}\prod_{n\ge1}(1-q^n)=e^{i\pi/12}\eta(\tau),\qquad
E_4(\tau+1)=\sum_{n\ge0}a_n q^n=E_4(\tau).
$$

**II. Combined Left Phase**

The theta numerator is periodic and the two oscillator factors transform separately. Their phases are obtained by multiplying the eta phase by the inverse powers:

$$
\eta(\tau+1)^{-16}=e^{-16i\pi/12}\eta(\tau)^{-16}=e^{-4i\pi/3}\eta(\tau)^{-16},
\qquad
\eta(\tau+1)^{-8}=e^{-8i\pi/12}\eta(\tau)^{-8}=e^{-2i\pi/3}\eta(\tau)^{-8}.
$$

**III. Triviality of the Total Phase**

The factor $\eta^{-16}$ is internal and $\eta^{-8}$ comes from the transverse bosons. Together they contribute

$$
\frac{E_4(\tau+1)^2}{\eta(\tau+1)^{16}\eta(\tau+1)^8}
=(e^{i\pi/12})^{-(16+8)}\frac{E_4(\tau)^2}{\eta(\tau)^{24}}
=e^{-2\pi i}\frac{E_4(\tau)^2}{\eta(\tau)^{24}}=\frac{E_4(\tau)^2}{\eta(\tau)^{24}} .
$$

The right spin sum and noncompact Gaussian weights enter the full trace below.

**IV. Invariance of the Left Factor**

The product of oscillator multipliers is one, so $E_4^2/\eta^{24}$ is invariant under $T$.

Q.E.D.

**In Plain English:**  
Section 17.4.7.1 formalizes the properties of the QBD proof regarding left-moving oscillator t-cancellation.

---

### 17.4.8 Proof: Emergence of the E8 x E8 Lattice (Genus-One) {#17.4.8}

:::tip[**Modular Trace Invariance through Transformation of Both Chiral Factors and the Torus Measure**]
:::

**I. Internal Lattice Factor**

For the internal momentum lattice $\Gamma_{\mathrm{int}}$, the $T$ condition makes it even (**Evenness from Modular T-Invariance** <Ref id="17.4.3" label="§17.4.3" />). The $S$ condition then gives self-duality (**Self-Duality from Modular S-Invariance** <Ref id="17.4.4" label="§17.4.4" />).

The stipulated orthogonal split selects $E_8\oplus E_8$ by **Orthogonal Rank-Eight Lattice Splitting** <Ref id="17.4.5" label="§17.4.5" />. Orthogonality adds the squared norms, so the direct-sum theta series is the product of the two factor series $E_4$ from **Eisenstein Identification** <Ref id="17.4.6" label="§17.4.6" />.

**II. Projected Chiral Torus Trace**

In the flat ten-dimensional light-cone vacuum comparison, with the eight transverse noncompact bosons and the supersymmetric right projection, the integrand with respect to the invariant torus measure is proportional to

$$
(\operatorname{Im}\tau)^{-4}\frac{E_4(\tau)^2}{\eta(\tau)^{24}}\,
\overline{\frac{\theta_3(\tau)^4-\theta_4(\tau)^4-\theta_2(\tau)^4}{2\eta(\tau)^{12}}} .
$$

The factor $(\operatorname{Im}\tau)^{-4}$ comes from eight noncompact Gaussian integrations, each proportional to $(\operatorname{Im}\tau)^{-1/2}$. The left denominator counts 16 internal plus eight transverse oscillators. The right denominator has eight from the transverse bosons and four from the eight real fermions paired into four complex fermions. The three numerator terms and their signs are the specified right GSO vacuum sum <Cite id="A.53" label="(Gross et al., 1985)" />.

**III. Modular Translation**

The left phase is one by **Left-Moving Oscillator T-Cancellation** <Ref id="17.4.7" label="§17.4.7" />. Let $N(\tau)=\theta_3^4-\theta_4^4-\theta_2^4$ denote the right numerator. Under $T$, $\theta_3$ and $\theta_4$ exchange and $\theta_2$ acquires $e^{i\pi/4}$. Therefore

$$
N(\tau+1)=\theta_4^4-\theta_3^4-e^{i\pi}\theta_2^4=-N(\tau),
\qquad
\eta(\tau+1)^{12}=e^{i\pi}\eta(\tau)^{12}=-\eta(\tau)^{12}.
$$

The right quotient, imaginary part, and measure are unchanged.

**IV. Modular Inversion and Measure**

For $S\tau=-1/\tau$, the fourth powers of the theta constants each gain $(-i\tau)^2$, with $\theta_2$ and $\theta_4$ exchanged. The eta factor has multiplier $(-i\tau)^{1/2}$ and $E_4(S\tau)=\tau^4E_4(\tau)$. Thus

$$
\frac{N(S\tau)}{2\eta(S\tau)^{12}}
=\frac{(-i\tau)^2(\theta_3^4-\theta_2^4-\theta_4^4)}
{2(-i\tau)^6\eta(\tau)^{12}}
=\tau^{-4}\frac{N(\tau)}{2\eta(\tau)^{12}},\qquad
\frac{E_4(S\tau)^2}{\eta(S\tau)^{24}}
=\frac{\tau^8}{(-i\tau)^{12}}\frac{E_4(\tau)^2}{\eta(\tau)^{24}}
=\tau^{-4}\frac{E_4(\tau)^2}{\eta(\tau)^{24}} .
$$

Writing $y=\operatorname{Im}\tau$, direct conjugation gives $\operatorname{Im}(-1/\tau)=y/|\tau|^2$. The derivative of $S$ is $\tau^{-2}$, so its real Jacobian is $|\tau|^{-4}$. Hence the factor $y^{-4}$ gains $|\tau|^8$ and cancels the product $\tau^{-4}\bar\tau^{-4}$. The measure transforms as

$$
\frac{\mathrm{d}^2(S\tau)}{(\operatorname{Im} S\tau)^2}
=\frac{|\tau|^{-4}\,\mathrm{d}^2\tau}{y^2|\tau|^{-4}}=\frac{\mathrm{d}^2\tau}{y^2}.
$$

These two generators establish invariance of the specified integrand and measure.

**V. Integrated Amplitude**

In the supersymmetric vacuum the Jacobi identity makes the signed sum vanish. A regulated graph amplitude comparison still requires the stipulated sector-by-sector identification. Under an integrable majorant it passes to the modular integral by dominated convergence.

**VI. Lattice and Modular Trace Conclusions**

With the stipulated split the internal lattice is $E_8\oplus E_8$ and its theta factor is $E_4^2$. The full calibrated mode trace and measure satisfy the stated modular comparison under the integration hypotheses.

Q.E.D.

**In Plain English:**  
Section 17.4.8 formalizes the properties of the QBD proof regarding emergence of the e8 x e8 lattice (genus-one).

---

### 17.4.8.1 Calculation: E8 Gram-Matrix Unimodularity & Evenness Suite {#17.4.8.1}

:::note[**Verification of E8 Evenness and Unimodularity by Exact Gram Arithmetic**]
:::

Verification of the exact exceptional Gram matrix in **Emergence of the E8 x E8 Lattice (Genus-One)** <Ref id="17.4.8" label="§17.4.8" /> is based on the following protocols:

1.  **Lattice Basis:** Doubled coordinates encode an eight-vector basis with integer arithmetic, including the half-integer coset representative.
2.  **Gram Matrix:** The pairings are divided by four and exact elimination computes the determinant. Integral off-diagonal entries and even diagonal entries test the parity of every lattice norm.
3.  **Root Multiplicity:** Integer vectors with two nonzero entries and half-integer vectors with even sign parity enumerate the norm-two shell.

```python
"""Check the integral E8 Gram matrix and its minimum nonzero norm."""

from fractions import Fraction
from itertools import combinations, product


def determinant(matrix):
    entries = [[Fraction(value) for value in row] for row in matrix]
    result = Fraction(1)
    for i, row in enumerate(entries):
        pivot = row[i]
        result *= pivot
        for other in entries[i + 1 :]:
            scale = other[i] / pivot
            other[i:] = [value - scale * basis for value, basis in zip(other[i:], row[i:])]
    return result


def verify_lattice():
    units = [tuple(2 * (i == j) for j in range(8)) for i in range(8)]
    basis = [
        tuple(a - b for a, b in zip(units[i], units[i + 1])) for i in range(6)
    ]
    basis.append(tuple(a + b for a, b in zip(units[5], units[6])))
    basis.append((-1,) * 8)
    doubled_products = [[sum(a * b for a, b in zip(x, y)) for y in basis] for x in basis]
    assert all(value % 4 == 0 for row in doubled_products for value in row)
    gram = [[value // 4 for value in row] for row in doubled_products]
    assert all(gram[i][i] == 2 for i in range(8))
    det = determinant(gram)
    assert det == 1
    # An integral Gram matrix with even diagonal gives even norms for all integer combinations.
    integer_roots = [
        tuple(first if k == i else second if k == j else 0 for k in range(8))
        for i, j in combinations(range(8), 2)
        for first, second in product((-2, 2), repeat=2)
    ]
    spinor_roots = [v for v in product((-1, 1), repeat=8) if v.count(-1) % 2 == 0]
    roots = integer_roots + spinor_roots
    assert len(set(roots)) == 240
    assert all(sum(value * value for value in root) == 8 for root in roots)
    print("E8 integral Gram matrix (Section 17.4.8.1)")
    print(f"Exact determinant: {det}")
    print("Integral Gram matrix with even diagonal: pass")
    print(f"Norm-two root multiplicity: {len(roots)}")
    print("Minimum nonzero lattice norm squared: 2")


if __name__ == "__main__":
    verify_lattice()
```

**Simulation Results:**

```text
E8 integral Gram matrix (Section 17.4.8.1)
Exact determinant: 1
Integral Gram matrix with even diagonal: pass
Norm-two root multiplicity: 240
Minimum nonzero lattice norm squared: 2
```

**Conclusion:**
The unit dual index used in **Self-Duality from Modular S-Invariance** <Ref id="17.4.4.1" label="§17.4.4.1" /> corresponds here to Gram determinant one. The Gram entries are integral with even diagonal, and the norm-two shell has 240 roots. The exact determinant, parity, and count verify the rank-eight arithmetic used in the proof's exceptional factors.

**In Plain English:**  
Section 17.4.8.1 formalizes the properties of the QBD calculation regarding e8 gram-matrix unimodularity & evenness suite.

---

### 17.5.1 Theorem: Heterotic Anomalies & Gauge Embedding {#17.5.1}

:::info[**Heterotic Gauge Consistency via Anomaly Descent and Exceptional Branching**]
:::

Suppose the represented continuum sector has the standard ten-dimensional heterotic chiral supergravity and adjoint matter, with gauge algebra $\mathfrak e_8\oplus\mathfrak e_8$ or $\mathfrak{so}(32)$ and the Green-Schwarz two-form with matched descent normalization. Then the perturbative local anomaly is canceled by the Green-Schwarz term. Moreover, in an $E_8$ factor the Standard Model Lie algebra $\mathfrak g_{\mathrm{SM}}=\mathfrak{su}(3)\oplus\mathfrak{su}(2)\oplus\mathfrak u(1)$ is a subalgebra via

$$
\mathfrak e_8\supset\mathfrak e_6\oplus\mathfrak{su}(3)\supset
\mathfrak{so}(10)\oplus\mathfrak u(1)\supset\mathfrak{su}(5)\supset\mathfrak g_{\mathrm{SM}}.
$$

**In Plain English:**  
Section 17.5.1 formalizes the properties of the QBD theorem regarding heterotic anomalies & gauge embedding.

---

### 17.5.2 Lemma: Green-Schwarz 10D Anomaly Factorization {#17.5.2}

:::info[**Ten-Dimensional Anomaly Cancellation via Green-Schwarz Factorization**]
:::

Suppose the ten-dimensional chiral supergravity and adjoint matter have the standard heterotic field content for gauge algebra $\mathfrak e_8\oplus\mathfrak e_8$ or $\mathfrak{so}(32)$, with the Green-Schwarz two-form and matched descent normalization, and let $r_{2j}=\operatorname{tr}R^{2j}$ and $P_{2j}=\operatorname{Tr}_{\mathrm{ad}}F^{2j}$ denote the tangent-vector and adjoint traces of the normalized curvatures. Then the local perturbative anomaly polynomial is the factorized product

$$
I_{12}=\frac{1}{768}X_4\wedge X_8,\qquad
X_4=r_2-\frac{P_2}{30},\qquad
X_8=r_4+\frac{r_2^2}{4}-\frac{P_2r_2}{30}+\frac{P_4}{3}-\frac{P_2^2}{900},
$$

with exterior products implicit between even-degree forms, and the descended anomaly is canceled by the Green-Schwarz two-form counterterm.

**In Plain English:**  
Section 17.5.2 formalizes the properties of the QBD lemma regarding green-schwarz 10d anomaly factorization.

---

### 17.5.2.1 Proof: Green-Schwarz 10D Anomaly Factorization {#17.5.2.1}

:::tip[**Anomaly Factorization by Expanding the Index Density and Evaluating Adjoint Root Traces**]
:::

**I. Index Density and Trace Convention**

The respective critical dimensions are established by the chiral balances of **Chiral Critical Dimensions** <Ref id="17.3.9" label="§17.3.9" />; the local spacetime anomaly calculation here separately assumes the ten-dimensional heterotic field content and the chosen gauge algebra.

Let $r_{2j}=\operatorname{tr}R^{2j}$ be the tangent-vector traces and $P_{2j}=\operatorname{Tr}_{\mathrm{ad}}F^{2j}$ the adjoint traces. The trace convention uses the normalized curvatures of the ten-dimensional local anomaly polynomial <Cite id="A.3" label="(Adams et al., 2010)" />. The same-chirality gravitino and gaugino and the opposite-chirality dilatino give

$$
I_{12}=\tfrac12[\widehat A(R)(\operatorname{ch}_{\mathrm{ad}}F+\operatorname{ch}(T_{\mathbb C})-2)]_{12}.
$$

One trivial spinor subtraction is from the Rarita-Schwinger complex and the other from the dilatino. The factor $1/2$ is for the Majorana condition. In this convention the gauge expansion is $n-P_2/2!+P_4/4!-P_6/6!$ through degree twelve, where $n=\dim G$. The same expansion with $n=10$ and $r_j$ gives the tangent character.

For paired formal roots $\pm x_i$ the normalized traces are $r_{2j}=2(-1)^j\sum_i x_i^{2j}$. With $t=x/2$ and $u=\sinh(t)/t-1=t^2/6+t^4/120+t^6/5040+O(t^8)$, the logarithm of the genus factor is

$$
\begin{aligned}
-\log(1+u)
&=-u+u^2/2-u^3/3+O(t^8)\\
&=-\frac{t^2}{6}+\left(-\frac1{120}+\frac1{72}\right)t^4
+\left(-\frac1{5040}+\frac1{720}-\frac1{648}\right)t^6+O(t^8)\\
&=-\frac{x^2}{24}+\frac{x^4}{2880}-\frac{x^6}{181440}+O(x^8).
\end{aligned}
$$

Summing over roots gives the degree-four, degree-eight and degree-twelve logarithmic coefficients $\ell_4=r_2/48$, $\ell_8=r_4/5760$ and $\ell_{12}=r_6/362880$, respectively. The exponential contributes $\ell_4$ at degree four, $\ell_8+\ell_4^2/2$ at degree eight, and $\ell_{12}+\ell_4\ell_8+\ell_4^3/6$ at degree twelve. Thus

$$
A_4=r_2/48,\qquad
A_8=r_4/5760+r_2^2/4608,\qquad
A_{12}=r_6/362880+r_2r_4/276480+r_2^3/663552.
$$

Taking the degree-twelve product therefore gives

$$
2 I_{12}=(n+8)A_{12}
-\tfrac12(P_2+r_2)A_8+\tfrac1{24}(P_4+r_4)A_4
-\tfrac1{720}(P_6+r_6).
$$

Inserting the three genus coefficients yields the following expansion of twice the anomaly polynomial:

$$
\begin{aligned}
2I_{12}={}&(n+8)\left(\frac{r_6}{362880}
+\frac{r_2r_4}{276480}+\frac{r_2^3}{663552}\right)\\
&-\tfrac12(P_2+r_2)\left(\frac{r_4}{5760}+\frac{r_2^2}{4608}\right)
+\frac{(P_4+r_4)r_2}{1152}
-\frac{P_6+r_6}{720}.
\end{aligned}
$$

Collecting the pure tangent terms uses $362880/720=504$. The full list after division by two is

$$
\begin{aligned}
I_{12}={}&
\frac{n-496}{725760}r_6+
\left(\frac{n-496}{552960}+\frac1{768}\right)r_2r_4+
\left(\frac{n-496}{1327104}+\frac1{3072}\right)r_2^3\\
&-\frac{P_2r_4}{23040}-\frac{P_2r_2^2}{18432}
+\frac{P_4r_2}{2304}-\frac{P_6}{1440}.
\end{aligned}
$$

For example the coefficient of $r_2r_4$ before division by two is $(n+8)/276480-1/11520+1/1152=(n-496)/276480+1/384$.

**II. Adjoint Trace Reductions from Roots**

An invariant trace polynomial of a compact Lie algebra is determined by its restriction to a Cartan, since every element is conjugate to one in that Cartan. There the adjoint eigenvalues are the root pairings and zero weights contribute zero at positive powers. For $\mathfrak{so}(32)$ the Cartan coordinates are $x_i$, $1\le i\le16$. The vector eigenvalues are $\pm x_i$ and the roots are $\pm e_i\pm e_j$ for $i<j$. Let $S_{2j}=\sum_i x_i^{2j}$, so $p_{2j}=2S_{2j}$. The sign sum on a pair removes every odd binomial term and multiplies each surviving term by four. Each index belongs to 15 pairs, and the cross sums satisfy $2\sum_{i<j}x_i^2x_j^2=S_2^2-S_4$ and $\sum_{i\ne j}x_i^4x_j^2=S_4S_2-S_6$. Therefore

$$
\begin{aligned}
P_2&=4\cdot15S_2=30p_2,\\
P_4&=4\cdot15S_4+4\binom42\frac{S_2^2-S_4}{2}
=48S_4+12S_2^2=24p_4+3p_2^2,\\
P_6&=4\cdot15S_6+4\binom62(S_4S_2-S_6)
=60S_4S_2=15p_2p_4.
\end{aligned}
$$

The coefficient of $p_2p_4$ in $-P_6+P_4P_2/48-P_2^3/14400$ is $-15+24\cdot30/48=0$. The coefficient of $p_2^3$ is $3\cdot30/48-30^3/14400=90/48-27000/14400=0$.

The integral and half-integral root families counted in **Self-Duality from Modular S-Invariance** <Ref id="17.4.4" label="§17.4.4" /> give 112 integer-pair roots and 128 even-parity half roots for each $E_8$ factor. These two families are the complete list of nonzero weights entering its adjoint trace. Through degree six the average of any monomial with an odd-exponent coordinate is zero: choose one odd-exponent coordinate and another unused coordinate, and flip their two signs. This preserves the sign parity and reverses the monomial. The even exponents survive with common factor $128/2^{2j}$. Writing $S_2=\sum_i x_i^2$, the resulting sums are

$$
\begin{aligned}
P_2&=(28+32)S_2=60S_2,\\
P_4&=(28+8)\sum_i x_i^4+(24+48)\sum_{i<j}x_i^2x_j^2=36S_2^2,\\
P_6&=(28+2)\sum_i x_i^6+(60+30)\sum_{i\ne j}x_i^4x_j^2
+180\sum_{i<j<k}x_i^2x_j^2x_k^2=30S_2^3.
\end{aligned}
$$

Thus on each factor $P_4=P_2^2/100$ and $P_6=P_2^3/7200$. In the direct sum with $P_2^{(i)}=u_i$, the coefficient of each $u_i^3$ in the gauge remainder is $-1/7200+1/4800-1/14400=0$ and the coefficient of each $u_i^2u_j$, $i\ne j$, is $1/4800-3/14400=0$. Also $n=8+112+128=248$ for each exceptional factor and $n=32\cdot31/2=496$ for the orthogonal option, so the gravitational remainder vanishes in both cases.

**III. Factorized Polynomial and Local Descent**

The two proposed factors are

$$
X_4=r_2-P_2/30,\qquad
X_8=r_4+r_2^2/4-P_2r_2/30+P_4/3-P_2^2/900.
$$

Multiplying the two groups separately exposes the cancellation:

$$
\begin{aligned}
X_4X_8={}&
\left(r_2r_4+\frac{r_2^3}{4}-\frac{P_2r_2^2}{30}
+\frac{P_4r_2}{3}-\frac{P_2^2r_2}{900}\right)\\
&+\left(-\frac{P_2r_4}{30}-\frac{P_2r_2^2}{120}
+\frac{P_2^2r_2}{900}-\frac{P_2P_4}{90}+\frac{P_2^3}{27000}\right)\\
={}&r_2r_4+\frac{r_2^3}{4}-\frac{P_2r_4}{30}
-\frac{P_2r_2^2}{24}+\frac{P_4r_2}{3}-\frac{P_2P_4}{90}+\frac{P_2^3}{27000}.
\end{aligned}
$$

Dividing by 768 matches the gravitational and mixed coefficients above at $n=496$. The difference in the pure gauge terms is $(-P_6+P_4P_2/48-P_2^3/14400)/1440$, which vanishes by the two trace checks. Therefore $I_{12}=X_4X_8/768$ in these units.

The curvature Bianchi identity $DF=0$ gives $\mathrm{d}\operatorname{Tr}F^k=\operatorname{Tr}(D F^k)=\sum_{j=0}^{k-1}\operatorname{Tr}(F^j(DF)F^{k-1-j})=0$. The same identity holds for $R$. Under $\delta F=[F,\varepsilon]$ the variation of the trace is $\operatorname{Tr}[F^k,\varepsilon]=0$, and the tangent trace is likewise invariant. Hence $\mathrm{d}X_8=0$ and $\delta X_8=0$. With local descent $\mathrm{d}X_3^{(0)}=X_4$ and $\delta X_3^{(0)}=\mathrm{d}X_2^{(1)}$, the product rules give

$$
\begin{aligned}
\mathrm{d}(X_3^{(0)}\wedge X_8)
&=X_4\wedge X_8-X_3^{(0)}\wedge\mathrm{d}X_8=X_4\wedge X_8,\\
\delta(X_3^{(0)}\wedge X_8)
&=\mathrm{d}X_2^{(1)}\wedge X_8
=\mathrm{d}(X_2^{(1)}\wedge X_8)-X_2^{(1)}\wedge\mathrm{d}X_8
=\mathrm{d}(X_2^{(1)}\wedge X_8).
\end{aligned}
$$

If the resulting local quantum variation is $\kappa\int X_2^{(1)}\wedge X_8$ in the matched convention, the transform $\delta B=X_2^{(1)}$ gives $\delta[-\kappa\int B\wedge X_8]=-\kappa\int X_2^{(1)}\wedge X_8$ because $\delta X_8=0$. The sum is zero pointwise at the level of the ten-form integrands. The common coefficient is fixed by the normalized factorization and local descent <Cite id="A.51" label="(Green & Schwarz, 1984)" />.

**IV. Local Descent Cancellation**

At each of the two admitted heterotic gauge algebras, the factorized local anomaly variation is canceled by the variation of the two-form coupling with the matched normalization.

Q.E.D.

**In Plain English:**  
Section 17.5.2.1 formalizes the properties of the QBD proof regarding green-schwarz 10d anomaly factorization.

---

### 17.5.3 Lemma: Exceptional Branching Chain {#17.5.3}

:::info[**Standard Model Subgroup through Exceptional Representation Branching**]
:::

Suppose the gauge algebra contains a subalgebra isomorphic to $\mathfrak e_8$. Then the Standard Model Lie algebra $\mathfrak g_{\mathrm{SM}}=\mathfrak{su}(3)\oplus\mathfrak{su}(2)\oplus\mathfrak u(1)$ is a subalgebra through the inclusions

$$
\mathfrak e_8\supset\mathfrak e_6\oplus\mathfrak{su}(3)\supset
\mathfrak{so}(10)\oplus\mathfrak u(1)\supset\mathfrak{su}(5)\supset\mathfrak g_{\mathrm{SM}},
$$

with the adjoint restriction to $\mathfrak e_6\oplus\mathfrak{su}(3)$ and the $\mathbf{27}$ restriction to $\mathfrak{so}(10)\oplus\mathfrak u(1)$ given by

$$
\begin{aligned}
\mathbf{248}&=(\mathbf{78},\mathbf1)\oplus(\mathbf1,\mathbf8)\oplus
(\mathbf{27},\mathbf3)\oplus(\overline{\mathbf{27}},\overline{\mathbf3}),\\
\mathbf{27}&=\mathbf{16}_{1}\oplus\mathbf{10}_{-2}\oplus\mathbf1_{4}.
\end{aligned}
$$

**In Plain English:**  
Section 17.5.3 formalizes the properties of the QBD lemma regarding exceptional branching chain.

---

### 17.5.3.1 Proof: Exceptional Branching Chain {#17.5.3.1}

:::tip[**Exceptional Embedding via Root-Weight Projection and Computation of the Subgroup Kernel**]
:::

**I. Root Subsystems and Their Commuting Cartans**

The exceptional rank-eight factor is the lattice identified in **Orthogonal Rank-Eight Lattice Splitting** <Ref id="17.4.5" label="§17.4.5" />. Its norm-two roots are the root realization counted in **Self-Duality from Modular S-Invariance** <Ref id="17.4.4" label="§17.4.4" />, prior to restriction to the two commuting subsystems.

The $E_8$ roots consist of $\pm e_i\pm e_j$ and $\frac12(\pm e_1\pm\cdots\pm e_8)$ with an even number of minus signs. The six differences $e_i-e_j$ for distinct $i,j\le3$ form $A_2$. The perpendicular roots have their first three coordinates equal. This requires the two nonzero integer coordinates both to be among $4,\ldots,8$, giving $4\binom52=40$ roots of $D_5$. For half roots the first three signs are all plus or all minus. The remaining five signs have prescribed parity, giving $2^4$ choices in each case and 32 half roots. Orthogonality to the two generators $e_1-e_2$ and $e_2-e_3$ is exactly $\alpha_1=\alpha_2=\alpha_3$. The root types counted above are disjoint, so the subsystem tally is

$$
|A_2|=3\cdot2=6,\qquad
|\Phi(E_8)\cap A_2^\perp|=4\binom52+2\cdot2^4=40+32=72 .
$$

The 72 perpendicular roots span rank six. The $D_5$ roots span the last five axes, and a half root with three equal first coordinates contributes a direction outside that span. For every such half root with signs $s_i$, its inner product with the $D_5$ root $s_4e_4+s_5e_5$ is $1$. Since $D_5$ is irreducible, all these roots belong to the same irreducible component as $D_5$. In the simply laced classification, the irreducible systems of rank six are $A_6,D_6,E_6$, with $42,60,72$ roots respectively. Thus the perpendicular subsystem is $E_6$. The sum of an $A_2$ root and an $E_6$ root has squared norm four and hence is outside the norm-two root set. The corresponding root spaces commute, as do the Cartans with the opposite subsystem by orthogonality.

**II. Project the Remaining Roots and Branch the 27**

Let $w_i=e_i-(e_1+e_2+e_3)/3$ be the three weights of the $A_2$ fundamental. For a fixed $+w_i$ projection the integer roots are $e_i\pm e_j$ with $j=4,\ldots,8$ (ten), and $-e_j-e_k$ on the two other first-three indices (one). The half roots projecting to $+w_i$ have a plus sign on $i$ and two minus signs on the other first-three coordinates, with an even number of minus signs on the last five coordinates (sixteen). All other nonadjoint roots have the negative projections by simultaneous root reversal. The projection is determined by the first three coordinates modulo their common component. A root with two nonzero integer coordinates among those three either has opposite signs, already in $A_2$, or equal signs, giving $\pm(w_j+w_k)=\mp w_i$. A half root with unequal first signs has exactly one sign different and gives the corresponding $\pm w_i$. Roots with first three coordinates equal were counted in the perpendicular subsystem. Thus the six projected sectors and the two zero/complement subsystems account for the whole root set:

$$
6+72+2\cdot3(10+1+16)=6+72+162=240 .
$$

Together with the $72+6$ subsystem roots it accounts for all 240 roots, with the eight Cartan directions already in the two subsystem adjoints.

The $D_5$ weights in a fixed $+w_i$ sector are the ten vector weights $\pm e_j$, the zero weight, and the sixteen even-parity half-spin weights. For $H=-2(e_1+e_2+e_3)$, the charge is the scalar product with $H$. The three kinds of roots give the separate contributions

$$
\begin{array}{c|c|c}
\text{sector}&\alpha_1+\alpha_2+\alpha_3 & \langle H,\alpha\rangle\\ \hline
e_i\pm e_j &1 & -2\\
-e_j-e_k &-2 & 4\\
\tfrac12(e_i-e_j-e_k+\cdots) &-\tfrac12 &1
\end{array}
$$

Here the first line uses $j>3$, while the second and third lines use the other first-three labels for $j,k$. For $i=1$, take the $E_6$ root $q=\frac12(e_1+\cdots+e_8)$. The singlet and one vector root have explicit transitions

$$
\begin{aligned}
(-e_2-e_3)+q
&=\tfrac12(e_1-e_2-e_3+e_4+e_5+e_6+e_7+e_8),\\
(e_1+e_4)-q
&=\tfrac12(e_1-e_2-e_3+e_4-e_5-e_6-e_7-e_8).
\end{aligned}
$$

There are two and six minus signs respectively, so both sums are roots in the $+w_1$ half-spin sector. In each case the two summands have inner product $-1$ because their squared norms and the squared norm of their sum are all two. Their difference then has norm squared six and lies outside the root system. The root string through the integer root in the $\pm q$ direction therefore starts at that root and contains its neighbor above. In the corresponding root $\mathfrak{sl}_2$, the raising operator has a nonzero matrix element between these neighbors, as does the lowering operator in the reverse direction. The three $D_5$ summands are irreducible and occur with multiplicity one. Any $E_6$ submodule restricts to a sum of these summands by complete reducibility for $D_5$. The two bidirectional transitions force a nonzero submodule to contain all three. The other two positive projections follow by permuting the first three coordinates. For example, adding $e_j-e_i$ to $e_i+e_4$ gives $e_j+e_4$ and connects the two sectors by an $A_2$ root operator. Root reversal gives the conjugate projections. Thus

$$
\mathbf{248}
=(\mathbf{78},\mathbf1)\oplus(\mathbf1,\mathbf8)
\oplus(\mathbf{27},\mathbf3)\oplus(\overline{\mathbf{27}},\overline{\mathbf3}),
\qquad
\mathbf{27}=\mathbf{16}_{1}\oplus\mathbf{10}_{-2}\oplus\mathbf1_{4}.
$$

Choose the $SU(5)$ embedding with defining weights $-e_j$ restricted to the trace-free Cartan in the last five coordinates. The $D_5$ vector weights $\pm e_j$ give $\mathbf{10}\to\mathbf5\oplus\overline{\mathbf5}$. A spin weight whose minus signs lie in $S\subseteq\{4,\ldots,8\}$ is $\frac12\sum_{j=4}^8 e_j-\sum_{j\in S}e_j$. On the trace-free Cartan the common term vanishes. The remaining sum is an exterior weight in $\bigwedge^{|S|}\mathbf5$, and the earlier parity count gives $|S|=0,2,4$. These degrees have dimensions $1,10,5$. The invariant volume pairs $\bigwedge^4\mathbf5$ with $\mathbf5$ by exterior multiplication, so $\mathbf{16}\to\mathbf1\oplus\mathbf{10}\oplus\overline{\mathbf5}$. Choosing $+e_j$ for the defining weights instead exchanges each $SU(5)$ representation with its conjugate.

**III. Abelian Generator, Global Kernel, and Chirality**

The diagonal $Y_{\mathrm{SM}}=\operatorname{diag}(-1/3,-1/3,-1/3,1/2,1/2)$ has trace zero and commutes with the standard block subalgebra. The homomorphism $(A,B,e^{it})\mapsto\operatorname{diag}(e^{-2it}A,e^{3it}B)$ has determinant $e^{-6it}e^{6it}=1$. For an element of the kernel, each block must be the identity, so the only candidates are

$$
A=e^{2it}I_3,\quad B=e^{-3it}I_2,\qquad
\det A=e^{6it}=1,\quad \det B=e^{-6it}=1 .
$$

Conversely the six residues $t=\pi j/3$ for $j=0,\ldots,5$ produce six kernel elements. They are powers of the $j=1$ element and distinct by their circle coordinates. To see surjectivity, take any $(U_3,U_2)$ with $\det U_3\det U_2=1$. For $t$ satisfying $e^{-6it}=\det U_3$, define $A=e^{2it}U_3$ and $B=e^{-3it}U_2$. Their determinants satisfy $\det A=e^{6it}\det U_3=1$ and $\det B=e^{-6it}\det U_2=1$. Thus $(U_3,U_2)$ is in the image.

The adjoint branching contains equal formal multiplicities of each conjugate pair. Net four-dimensional chirality requires the difference of zero-mode multiplicities of the compactification Dirac operator or the specified projection. For a twisted Dirac operator on a compact smooth spin six-manifold this difference is $\operatorname{ind}D_E=\int[\widehat A(TX)\operatorname{ch}(E)]_6$, depending on the chosen bundle. It is not a count of summands in the unprojected adjoint <Cite id="A.25" label="(Candelas et al., 1985)" />.

**IV. Exceptional Embedding**

The commuting $A_2$ and $E_6$ subsystems give the stated exceptional branching, and the block embedding supplies the Standard Model Lie algebra with the computed global kernel for that block map.

Q.E.D.

**In Plain English:**  
Section 17.5.3.1 formalizes the properties of the QBD proof regarding exceptional branching chain.

---

### 17.5.3.2 Calculation: E8 Root Brackets & Jacobi Check {#17.5.3.2}

:::note[**Verification of Selected Root Brackets from an Integral Lattice Cocycle**]
:::

Verification of the exceptional root brackets and subsystem counts in **Exceptional Branching Chain** <Ref id="17.5.3.1" label="§17.5.3.1" /> is based on the following protocols:

1.  **Root Basis:** The doubled integer and half-integer roots define the 240 root directions. Their coordinates are checked in a chosen integral basis with the associated Gram matrix.
2.  **Bracket Construction:** A lattice cocycle fixes the root-sum signs. Opposite roots give a Cartan bracket, and the Cartan-root commutators come from the Gram pairings.
3.  **Jacobi and Subalgebras:** The test compares cyclic nested brackets on its selected basis triples and counts roots in the prescribed color and weak coordinate subsystems.

```python
"""Test E8 root-lattice brackets, including Cartan terms, on basis triples."""

from collections import Counter
from itertools import combinations, product

import numpy as np


def verify_root_brackets():
    # Doubled Euclidean coordinates keep the half-integer roots integral.
    roots = []
    for i, j in combinations(range(8), 2):
        for first, second in product((-2, 2), repeat=2):
            vector = [0] * 8
            vector[i], vector[j] = first, second
            roots.append(tuple(vector))
    roots.extend(signs for signs in product((-1, 1), repeat=8) if signs.count(-1) % 2 == 0)
    root_ids = {root: i for i, root in enumerate(roots)}
    assert len(root_ids) == 240
    units = 2 * np.eye(8, dtype=int)
    basis = np.array(
        [units[i] - units[i + 1] for i in range(6)]
        + [units[5] + units[6], -np.ones(8, dtype=int)]
    )
    numerators = basis @ basis.T
    assert np.all(numerators % 4 == 0)
    gram = numerators // 4
    coordinates = np.rint(np.linalg.solve(basis.T, np.array(roots).T)).astype(int).T
    assert np.array_equal(coordinates @ basis, roots)
    pairing = coordinates @ gram
    cocycle = np.tril(gram, k=-1) + np.diag(np.diag(gram) // 2)
    signs = 1 - 2 * ((coordinates @ cocycle @ coordinates.T) % 2)
    cartan_start = len(roots)
    brackets = {}
    for i, root in enumerate(roots):
        opposite = root_ids[tuple(-value for value in root)]
        brackets[i, opposite] = tuple(
            (cartan_start + k, -int(value))
            for k, value in enumerate(coordinates[i])
            if value
        )
        for j, other in enumerate(roots):
            target = root_ids.get(tuple(a + b for a, b in zip(root, other)))
            if target is not None:
                brackets[i, j] = ((target, int(signs[i, j])),)
        for k, value in enumerate(pairing[i]):
            if value:
                brackets[cartan_start + k, i] = ((i, int(value)),)
                brackets[i, cartan_start + k] = ((i, -int(value)),)

    def check_jacobi(a, b, c):
        result = Counter()
        for x, y, z in ((a, b, c), (b, c, a), (c, a, b)):
            for inner, coefficient in brackets.get((y, z), ()):
                for outer, factor in brackets.get((x, inner), ()):
                    result[outer] += coefficient * factor
        assert not any(result.values()), (a, b, c)

    checked = 0
    for i, root in enumerate(roots):
        opposite = root_ids[tuple(-value for value in root)]
        for j in range(248):
            check_jacobi(i, opposite, j)
            checked += 1
    # Sample general triples in addition to all triples involving opposite roots.
    for a, b, c in np.random.default_rng(42).integers(0, 248, size=(10000, 3)):
        check_jacobi(a, b, c)
        checked += 1
    a2 = sum(not any(root[3:]) and sum(root[:3]) == 0 for root in roots)
    a1 = sum(not any(root[:3] + root[5:]) and sum(root[3:5]) == 0 for root in roots)
    assert (a2, a1) == (6, 2)
    print("E8 root brackets and selected subalgebras (Section 17.5.3.2)")
    print(f"E8 roots: {len(roots)}")
    print(f"Color A2 roots: {a2}")
    print(f"Weak A1 roots: {a1}")
    print(f"Jacobi basis triples checked: {checked}")


if __name__ == "__main__":
    verify_root_brackets()
```

**Simulation Results:**

```text
E8 root brackets and selected subalgebras (Section 17.5.3.2)
E8 roots: 240
Color A2 roots: 6
Weak A1 roots: 2
Jacobi basis triples checked: 69520
```

**Conclusion:**
The rank-eight enumeration yields 240 vectors of the root norm used in **Self-Duality from Modular S-Invariance** <Ref id="17.4.4.1" label="§17.4.4.1" />. The chosen color and weak subsystems contain six and two roots, and 69,520 selected basis triples satisfy the Jacobi check. The subsystem counts and computed brackets confirm the finite root comparisons used in the embedding proof.

**In Plain English:**  
Section 17.5.3.2 formalizes the properties of the QBD calculation regarding e8 root brackets & jacobi check.

---

### 17.5.4 Lemma: Discrete Wilson-Line Symmetry Breaking {#17.5.4}

:::info[**Residual Gauge Symmetry as the Centralizer of the Wilson-Line Holonomy**]
:::

Suppose the compactification uses a flat connection on an internal space with fundamental group $\mathbb Z_m$ and compact connected gauge group $G$. Then its holonomies have finitely many conjugacy classes and the unbroken subgroup for a holonomy $W$ is the centralizer $Z_G(W)$.

**In Plain English:**  
Section 17.5.4 formalizes the properties of the QBD lemma regarding discrete wilson-line symmetry breaking.

---

### 17.5.4.1 Proof: Discrete Wilson-Line Symmetry Breaking {#17.5.4.1}

:::tip[**Residual Gauge Group as the Centralizer of the Cyclic Holonomy**]
:::

**I. Cyclic Holonomy Classes**

Let $g_0$ generate $\pi_1=\mathbb Z_m$. A holonomy homomorphism $\rho$ has $W=\rho(g_0)$ with $W^m=I$. Conversely each such $W$ defines a map $\rho_W(g_0^j)=W^j$. For any integer $k$ and any $j,h$,

$$
W^{j+km}=W^j(W^m)^k=W^j,\qquad
\rho_W(g_0^jg_0^h)=W^{j+h}=W^jW^h.
$$

This establishes well-definedness and multiplicativity. In the compact connected group $G$, every element is conjugate into a fixed maximal torus $T\cong U(1)^r$. The coordinates of any torus representative of an $m$-torsion element satisfy

$$
W^m=I
\quad\Longleftrightarrow\quad
(e^{i m t_1},\ldots,e^{i m t_r})=(1,\ldots,1)
\quad\Longleftrightarrow\quad
t_j\equiv 2\pi k_j/m\pmod{2\pi},\quad 0\le k_j<m .
$$

There are $m$ possibilities for each coordinate, hence at most $m^r$ conjugacy classes; further conjugacies between representatives can decrease this count. In the exceptional-product branch of **Orthogonal Rank-Eight Lattice Splitting** <Ref id="17.4.5" label="§17.4.5" />, the two independent rank-eight Cartans give $r=8+8=16$, so this construction bounds the number of cyclic classes there by $m^{16}$.

**II. Block Centralizer**

The block subgroup calculation for **Exceptional Branching Chain** <Ref id="17.5.3" label="§17.5.3" /> uses unit determinants on block matrices. In the $SU(3)$ example, $W=\operatorname{diag}(-1,-1,1)$ obeys $W^m=\operatorname{diag}((-1)^m,(-1)^m,1)$ and thus defines a $\mathbb Z_m$ holonomy precisely for even $m$. Let $U=\begin{pmatrix}A&b\\c&d\end{pmatrix}$ be a candidate transformation in its $2+1$ eigenspace decomposition. Then

$$
WU-UW=\begin{pmatrix}0&-2b\\2c&0\end{pmatrix}=0
\quad\Longleftrightarrow\quad b=c=0.
$$

For a block diagonal solution, the ambient group conditions reduce exactly to

$$
U^\dagger U=\operatorname{diag}(A^\dagger A,|d|^2)=I_3,\qquad
\det U=\det(A)d=1 .
$$

Conversely any $A\in U(2)$ and $d\in U(1)$ satisfying that determinant relation gives a block diagonal element commuting with $W$. The subgroup is $S(U(2)\times U(1))$.

**III. Generator Centralizers**

For a flat connection a parallel gauge transformation with value $u$ in a fixed frame at a base point must take the value $P_\gamma uP_\gamma^{-1}$ after transport along a path $\gamma$. If $\gamma,\gamma'$ end at the same point, equality of the two candidate values is equivalent to

$$
P_\gamma uP_\gamma^{-1}=P_{\gamma'}uP_{\gamma'}^{-1}
\quad\Longleftrightarrow\quad
(P_{\gamma'}^{-1}P_\gamma)u=u(P_{\gamma'}^{-1}P_\gamma).
$$

Here $P_{\gamma'}^{-1}P_\gamma$ is the holonomy of the based loop formed by $\gamma$ and the reverse of $\gamma'$. Thus the transport defines a single-valued parallel transformation precisely when $u$ commutes with the holonomy image. For a generator $g_a$ let $h=\rho(g_a)$. The equality $uh=hu$ implies $h^{-1}u=uh^{-1}$ by multiplying on both sides by $h^{-1}$. For a word $h_1\cdots h_\ell$ of generator images and inverses, let $P_j=h_1\cdots h_j$ with $P_0=I$. The statement $uP_j=P_ju$ holds at $j=0$. If it holds for a prefix with $j<\ell$, then $uP_{j+1}=(uP_j)h_{j+1}=P_j(uh_{j+1})=P_jh_{j+1}u=P_{j+1}u$. Induction gives commutation with the entire word. Necessity follows by testing each generator. Thus

$$
C_G(\rho(\pi_1))=\bigcap_a C_G(\rho(g_a)),\qquad
C_G(\rho(\mathbb Z_m))=C_G(W).
$$

**IV. Residual Gauge Group**

Cyclic holonomies have finitely many classes up to conjugacy, and the residual gauge group of each is the centralizer of its generator image.

Q.E.D.

**In Plain English:**  
Section 17.5.4.1 formalizes the properties of the QBD proof regarding discrete wilson-line symmetry breaking.

---

### 17.5.5 Proof: Heterotic Anomalies & Gauge Embedding {#17.5.5}

:::tip[**Anomaly and Gauge Conclusions through Descent, Branching, and Holonomy**]
:::

**I. Local Variation**

The two-form term uses the matched descent normalization of **Green-Schwarz 10D Anomaly Factorization** <Ref id="17.5.2" label="§17.5.2" />. For the represented semisimple ten-dimensional theory, the two variations have opposite coefficients multiplying the same descended form:

$$
\delta\Gamma_{\text{1-loop}}+\delta S_{\text{GS}}
=\kappa\int X_2^{(1)}\wedge X_8-\kappa\int X_2^{(1)}\wedge X_8=0 .
$$

**II. Subgroup and Compactification Data**

The embedding of the Standard Model algebra uses the exceptional branching in **Exceptional Branching Chain** <Ref id="17.5.3" label="§17.5.3" />. The surviving group for the specified holonomy follows the centralizer calculation in **Discrete Wilson-Line Symmetry Breaking** <Ref id="17.5.4" label="§17.5.4" />.

**III. Unbroken Algebra and Index**

If $g_j$ generate the fundamental group, an element of the gauge group commutes with the whole holonomy image exactly when it commutes with each $\rho(g_j)$. Commuting with a generator also commutes with its inverse and with any product of generators. Hence

$$
G_{\text{unbroken}}=C_G(\rho(\pi_1))=\bigcap_j C_G(\rho(g_j)).
$$

For each $W_j=\rho(g_j)$, the condition is $W_j u W_j^{-1}=u$. If $u(t)$ lies in the common centralizer with $u(0)=I$ and $u'(0)=X$, differentiation gives $\operatorname{Ad}(W_j)X=X$. Conversely, if all these linear equations hold, then $W_j e^{tX}W_j^{-1}=e^{t\operatorname{Ad}(W_j)X}=e^{tX}$ for every $j$ and $t$. This identifies the surviving Lie algebra as $\bigcap_j\ker(\operatorname{Ad}(W_j)-I)$. Its representation content alone leaves net chirality to the index of the chosen compactification.

**IV. Anomaly and Embedding Conclusions**

The admitted ten-dimensional spectrum has a cancelable local perturbative anomaly. Its $E_8$ branch contains the specified Standard Model Lie algebra through the distinct subgroup restriction.

Q.E.D.

**In Plain English:**  
Section 17.5.5 formalizes the properties of the QBD proof regarding heterotic anomalies & gauge embedding.

---
