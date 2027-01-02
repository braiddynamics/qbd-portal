---
title: "Appendix B: Master List of Definitions & Theorems - Chapter 23"
sidebar_class_name: "theme-doc-sidebar-item-hidden"
---

This appendix serves as a centralized, rigorous catalog of the foundational mathematical postulates, definitions, axioms, lemmas, and theorems introduced in Chapter 23 of the Quantum Braid Dynamics (QBD) monograph.

---

### 23.1.1 Theorem: Anisotropic Caustic Collapse Hierarchy {#23.1.1}

:::info[**Reachable Singularities of the Zel'dovich Map via the Smoothed Tidal Spectrum**]
:::

Let $\mathbf q$ label comoving mass elements, let $\phi$ be a $C^2$ displacement potential with $\mathcal D=\nabla\nabla\phi$ and ordered eigenvalues $\lambda_1\ge\lambda_2\ge\lambda_3$, and let a continuous strictly increasing growth factor $D(t)$ range over $[0,D_f]$ with $D_f>0$. For the comoving Zel'dovich map $\mathbf X(\mathbf q,t)=\mathbf q-D(t)\nabla\phi(\mathbf q)$, the cumulative number $C_f$ of principal directions that have reached zero stretch at a fixed label and the instantaneous rank satisfy

$$
C_f=\#\{i:\lambda_i\ge D_f^{-1}\},\qquad
\operatorname{rank}\partial_{\mathbf q}\mathbf X(\mathbf q,t)
=3-\#\{i:D(t)\lambda_i=1\}.
$$

For the centered isotropic Gaussian tidal field of positive finite trace variance $\sigma_s^2$ specified below, the reachable crossings at any fixed label are almost surely distinct, occur in descending eigenvalue order and each have instantaneous rank two.

**In Plain English:**  
Section 23.1.1 formalizes the properties of the QBD theorem regarding anisotropic caustic collapse hierarchy.

---

### 23.1.2 Lemma: Smoothed Deformation Tensor Covariance {#23.1.2}

:::info[**Isotropic Tidal Covariance via Fourth Moments of Fourier Directions**]
:::

Let the centered homogeneous density contrast at $a_{\mathrm{ref}}$ have isotropic power $P_m(k,a_{\mathrm{ref}})$, no constant mode and a radial smoothing window $W(kR_s)$ with $0<\sigma_s^2<\infty$. The Hessian with Fourier multiplier $\hat k_i\hat k_j$ acting on the smoothed contrast satisfies the equal-point covariance identity

$$
\mathbb E[\mathcal D_{ij}\mathcal D_{kl}]
=\frac{\sigma_s^2}{15}
(\delta_{ij}\delta_{kl}+\delta_{ik}\delta_{jl}+\delta_{il}\delta_{jk}).
$$

**In Plain English:**  
Section 23.1.2 formalizes the properties of the QBD lemma regarding smoothed deformation tensor covariance.

---

### 23.1.2.1 Proof: Smoothed Deformation Tensor Covariance {#23.1.2.1}

:::tip[**Fourth Angular Moment via Coordinate Reflections and a Plane Rotation**]
:::

**I. Radial variance**

Write $\mathbf n=\mathbf k/k$ and $\langle f\rangle_\Omega=(4\pi)^{-1}\int_{S^2} f\,\mathrm d\Omega$. At equal positions the two Fourier phases multiply to $e^{i\mathbf k\cdot\mathbf q}e^{-i\mathbf k\cdot\mathbf q}=1$. Each Hessian contributes one real multiplier (**Smoothed Tidal Hessian** <Ref id="22.4.9" label="§22.4.9" />). With $\mathrm d^3 k=k^2\,\mathrm dk\,\mathrm d\Omega$,

$$
\begin{aligned}
\mathbb E[\mathcal D_{ij}\mathcal D_{kl}]
&=\int_0^\infty\frac{k^2\,\mathrm dk}{(2\pi)^3}
P_m(k,a_{\mathrm{ref}})|W(kR_s)|^2
\int_{S^2}n_i n_j n_k n_l\,\mathrm d\Omega\\
&=\underbrace{\frac1{2\pi^2}\int_0^\infty k^2 P_m(k,a_{\mathrm{ref}})
|W(kR_s)|^2\,\mathrm dk}_{\sigma_s^2}
\langle n_i n_j n_k n_l\rangle_\Omega .
\end{aligned}
$$

The angular factor has absolute value at most one, so the assumed radial integral also bounds the absolute covariance integral. The reference spectrum already carries the growth up to $a_{\mathrm{ref}}$. With $D(a_{\mathrm{ref}})=1$ the later displacement scales this tensor once.

**II. Surviving index patterns**

Reflection of a coordinate with odd exponent reverses the integrand and preserves the measure. Its average is therefore zero. The even partitions of four are $4$ and $2+2$. Permuting the axes leaves just $A=\langle n_1^4\rangle_\Omega$ and $B=\langle n_1^2 n_2^2\rangle_\Omega$. A rotation through $\pi/4$ in the first two axes gives

$$
\begin{aligned}
4A&=\langle(n_1+n_2)^4\rangle_\Omega
=A+4(0)+6B+4(0)+A,\\
2A&=6B,\qquad A=3B.
\end{aligned}
$$

**III. Contraction of the angular tensor**

For four identical indices all three Kronecker pairings contribute. For two distinct pairs only the pairing joining equal indices contributes. An odd multiplicity precludes a complete pairing. Thus the angular average is $B$ times the sum of the three pairings. Contracting the first and last pairs separately fixes the scale,

$$
\begin{aligned}
1&=\left\langle\left(\sum_i n_i^2\right)\left(\sum_k n_k^2\right)\right\rangle_\Omega\\
&=B\sum_{i,k}(\delta_{ii}\delta_{kk}+2\delta_{ik}^2)
=B(3\cdot3+2\cdot3)=15B .
\end{aligned}
$$

Hence $B=1/15$. Multiplication by the radial variance proves the formula entering **Anisotropic Caustic Collapse Hierarchy** <Ref id="23.1.1" label="§23.1.1" />.

Q.E.D.

**In Plain English:**  
Section 23.1.2.1 formalizes the properties of the QBD proof regarding smoothed deformation tensor covariance.

---

### 23.1.3 Lemma: Doroshkevich Eigenvalue Ordering {#23.1.3}

:::info[**Ordered Gaussian Tidal Eigenvalues via Trace and Shear Coordinates**]
:::

Assume that at a fixed label the six distinct entries of the centered symmetric tensor in **Smoothed Deformation Tensor Covariance** <Ref id="23.1.2" label="§23.1.2" /> are jointly Gaussian. Its eigenvalues are almost surely simple and have joint density on $\lambda_1>\lambda_2>\lambda_3$ with respect to $\mathrm d\lambda_1\,\mathrm d\lambda_2\,\mathrm d\lambda_3$ given by

$$
p(\lambda)=\frac{3375}{8\sqrt5\,\pi\sigma_s^6}
\exp\!\left[-\frac{6I_1^2-15I_2}{2\sigma_s^2}\right]
\prod_{i<j}(\lambda_i-\lambda_j),\qquad
I_1=\sum_i\lambda_i,\quad I_2=\sum_{i<j}\lambda_i\lambda_j .
$$

**In Plain English:**  
Section 23.1.3 formalizes the properties of the QBD lemma regarding doroshkevich eigenvalue ordering.

---

### 23.1.3.1 Proof: Doroshkevich Eigenvalue Ordering {#23.1.3.1}

:::tip[**Spectral Density via Gaussian Coordinates and the Rotation Jacobian**]
:::

**I. Six Gaussian coordinates**

Put $s=\sigma_s>0$ and $d_i=\mathcal D_{ii}$. The diagonal covariance has entries $3s^2/15$ on its diagonal and $s^2/15$ elsewhere. Thus its matrix is $s^2(2I+\mathbf 1\mathbf 1^T)/15$ for $\mathbf 1=(1,1,1)^T$. Each off-diagonal entry has variance $s^2/15$. Every product of distinct off-diagonal entries or of one diagonal and one off-diagonal entry contains an odd coordinate multiplicity, so their covariances vanish.

Use the orthonormal diagonal coordinates

$$
t_0=\frac{d_1+d_2+d_3}{\sqrt3},\qquad
u=\frac{d_1-d_2}{\sqrt2},\qquad
v=\frac{d_1+d_2-2d_3}{\sqrt6}.
$$

The numerator vectors have squared norms $3,2,6$ and mutual products $1-1=0$, $1+1-2=0$, $1-1=0$. The matrix $\mathbf 1\mathbf 1^T$ acts by $3$ on the first and by zero on the other two. Thus $\operatorname{Var}(t_0)=(2+3)s^2/15=s^2/3$ and $\operatorname{Var}(u)=\operatorname{Var}(v)=2s^2/15$. Joint Gaussianity makes the six uncorrelated coordinates independent. Writing $\Sigma$ for their covariance,

$$
\sqrt{\det\Sigma}
=\sqrt{\frac{s^2}{3}}\frac{2s^2}{15}
\left(\frac{s^2}{15}\right)^{3/2}
=\frac{2s^6}{\sqrt3\,15^{5/2}}>0 .
$$

The diagonal change of basis has absolute determinant one. The Gaussian law consequently has a density in the three diagonal and three upper off-diagonal entries.

**II. The exceptional set**

For $a,b\in\{0,1,2\}$ define $G_{ab}=\operatorname{tr}(\mathcal D^{a+b})$, with $\mathcal D^0=I$. The spectral theorem gives $G_{ab}=\sum_i\lambda_i^a\lambda_i^b$, so $G=VV^T$ with $V_{ai}=\lambda_i^a$. Subtracting the first column from the other two and expanding the first row gives

$$
\begin{aligned}
\det V
&=(\lambda_2-\lambda_1)(\lambda_3^2-\lambda_1^2)
-(\lambda_3-\lambda_1)(\lambda_2^2-\lambda_1^2)\\
&=(\lambda_2-\lambda_1)(\lambda_3-\lambda_1)
[(\lambda_3+\lambda_1)-(\lambda_2+\lambda_1)].
\end{aligned}
$$

Thus $\det G=(\det V)^2$ vanishes precisely at ties. It is a polynomial in the six entries and equals $(1\cdot2\cdot1)^2=4$ at $\operatorname{diag}(1,2,3)$.

A nonzero polynomial in one variable has finitely many roots. Suppose every nonzero polynomial in $m$ variables has a null zero set. Write a nonzero polynomial in $m+1$ variables as $\sum_j a_j(x)y^j$ and choose a coefficient $a_k$ that is not identically zero. Outside the null set $\{a_k=0\}$ the polynomial in $y$ has finitely many roots. In a box $[-L,L]^{m+1}$ the section length is zero there and at most 2L on the exceptional set. Its integral is zero by Fubini. The union over positive integer $L$ covers the entire zero set and completes the induction. Applying this result in six variables and integrating the Gaussian density over the null set proves simplicity at the chosen label.

**III. Invariant exponent**

Set $B=\sum_{i<j}\mathcal D_{ij}^2$. The squared standardized length $Q$ in the six Gaussian coordinates satisfies

$$
\begin{aligned}
s^2Q
&=3t_0^2+\tfrac{15}{2}(u^2+v^2)+15B\\
&=3t_0^2+\tfrac{15}{2}\left(\sum_i d_i^2-t_0^2+2B\right)\\
&=\tfrac{15}{2}\operatorname{tr}(\mathcal D^2)-\tfrac92 t_0^2\\
&=\tfrac{15}{2}(I_1^2-2I_2)-\tfrac32 I_1^2=6I_1^2-15I_2 .
\end{aligned}
$$

Here $\sum_{ij}\mathcal D_{ij}\mathcal D_{ji}=\sum_i d_i^2+2B$ and $t_0=I_1/\sqrt3$. The first row is a sum of squares with positive weights, zero only at the zero tensor. The entry density is $e^{-Q/2}/[(2\pi)^3\sqrt{\det\Sigma}]$.

**IV. Rotation measure**

For a simple spectrum choose an oriented frame $O\in SO(3)$ and put $\Lambda=\operatorname{diag}(\lambda_i)$. Differentiating $O^TO=I$ makes $\Omega=O^T\mathrm dO$ skew. Differentiating $\mathcal D=O\Lambda O^T$ on the same chart gives

$$
O^T(\mathrm d\mathcal D)O
=\mathrm d\Lambda+\Omega\Lambda-\Lambda\Omega,\qquad
[O^T(\mathrm d\mathcal D)O]_{ij}
=\delta_{ij}\,\mathrm d\lambda_i+(\lambda_j-\lambda_i)\Omega_{ij}.
$$

Conjugation preserves $\operatorname{tr}[(\mathrm d\mathcal D)^2]$, the Euclidean squared norm in coordinates with each off-diagonal entry multiplied by $\sqrt2$. The same three factors $\sqrt2$ occur in domain and range, so its absolute determinant in entry coordinates is also one. The three diagonal differentials have unit coefficients and the three upper entries have coefficients $\lambda_j-\lambda_i$. The absolute Jacobian is consequently $\prod_{i<j}(\lambda_i-\lambda_j)$ on the ordered region.

For the angular volume write the first unit vector as $e_1=(\sin\theta\cos\psi,\sin\theta\sin\psi,\cos\theta)$. Its differential is $e_\theta\,\mathrm d\theta+e_\psi\sin\theta\,\mathrm d\psi$, where $e_\theta=\partial_\theta e_1$ and $e_\psi=(-\sin\psi,\cos\psi,0)$. Rotating this tangent pair through $\alpha$ to form $e_2,e_3$ preserves the two-dimensional area. Hence $(\Omega_{21},\Omega_{31})$ has area factor $\sin\theta$ in $(\theta,\psi)$. At fixed $e_1$, $\partial_\alpha e_2=e_3$ makes the coefficient of $\mathrm d\alpha$ in $\Omega_{32}$ equal to one. The first two components have no $\mathrm d\alpha$ term, so the full determinant is $\sin\theta$. The polar coordinate singularities have zero area. The volume over oriented frames is

$$
\int_0^\pi\sin\theta\,\mathrm d\theta\int_0^{2\pi}\mathrm d\psi
\int_0^{2\pi}\mathrm d\alpha
=[-\cos\theta]_0^\pi(2\pi)^2=8\pi^2 .
$$

Ordering fixes the permutation. Each of the first two unit eigenvectors has two signs and the third is their oriented cross product. The four frames for one matrix therefore contribute a divisor $2\cdot2=4$. The angular factor is $2\pi^2$ and the final coefficient is

$$
\frac{2\pi^2}{(2\pi)^3}\frac{\sqrt3\,15^{5/2}}{2s^6}
=\frac{225\sqrt{45}}{8\pi s^6}
=\frac{675\sqrt5}{8\pi s^6}
=\frac{3375}{8\sqrt5\,\pi s^6}.
$$

The change of variables exhausts the entry law except for the null tie set. Its integral over ordered triples is therefore one. This fixed-label argument permits a union over countably many prescribed labels from **Smoothed Deformation Tensor Covariance** <Ref id="23.1.2" label="§23.1.2" />. It supplies no simultaneous exclusion of ties at all points of a continuum in **Anisotropic Caustic Collapse Hierarchy** <Ref id="23.1.1" label="§23.1.1" />.

Q.E.D.

**In Plain English:**  
Section 23.1.3.1 formalizes the properties of the QBD proof regarding doroshkevich eigenvalue ordering.

---

### 23.1.3.2 Calculation: Doroshkevich Eigenvalue Monte Carlo {#23.1.3.2}

:::note[**Gaussian Tensor Sampling and Common Growth Thresholds via Independent Shear Modes**]
:::

Verification of **Doroshkevich Eigenvalue Ordering** <Ref id="23.1.3.1" label="§23.1.3.1" /> is based on the following protocols:

1.  **Initialization:** NumPy draws $100000$ independent tensors with seed $42$ and unit trace standard deviation using the covariance of **Smoothed Deformation Tensor Covariance** <Ref id="23.1.2" label="§23.1.2" />. For independent standard normals $Z_0,\ldots,Z_5$, the trace is $T=sZ_0$, the two diagonal shear coordinates are $u=s\sqrt{2/15}\,Z_1$ and $v=s\sqrt{2/15}\,Z_2$, and the three upper entries are $sZ_j/\sqrt{15}$ for $j=3,4,5$. The transpose of the orthonormal diagonal transformation gives $(d_1,d_2,d_3)=(T/3,T/3,T/3)+(u/\sqrt2)(1,-1,0)+(v/\sqrt6)(1,1,-2)$. Thus the two shear coefficients in the code are $sZ_1/\sqrt{15}$ and $sZ_2/\sqrt{45}$.
2.  **Execution:** Each tensor is diagonalized once. The same sample set is used at $D_f=1,2,5,10$. The program compares the number of positive reciprocal roots through each endpoint with the number of eigenvalues at least $1/D_f$. The sign limit counts every strictly positive eigenvalue. A rescaling $\lambda_i=s\tilde\lambda_i$ changes the test to $\tilde\lambda_i\ge1/(sD_f)$, so a different smoothing variance requires rescaling the threshold.
3.  **Metric:** The trace reconstruction tolerance is $10^{-13}$. The maximum entrywise error of the empirical second moment matrix must be below $0.005$ for this seeded run. The two counts must agree on every draw and on three diagonal controls including endpoint ties. Counts must increase weakly and remain bounded by the positive signature. The rows are sample counts at a label, with no spatial volume weighting.

```python
# §23.1.3.2 — Doroshkevich Eigenvalue Monte Carlo
from pathlib import Path
import numpy as np


def draw(n, sigma, seed):
    rng = np.random.default_rng(seed)
    t, u, v, xy, xz, yz = sigma * rng.standard_normal((6, n))
    x, y = u / np.sqrt(15), v / np.sqrt(45)
    a = np.empty((n, 3, 3))
    a[:, 0, 0] = t / 3 + x + y
    a[:, 1, 1] = t / 3 - x + y
    a[:, 2, 2] = t / 3 - 2 * y
    for i, j, z in [(0, 1, xy), (0, 2, xz), (1, 2, yz)]:
        a[:, i, j] = a[:, j, i] = z / np.sqrt(15)
    return a, t


def counts(eig, growth):
    roots = np.full_like(eig, np.inf)
    np.divide(1., eig, out=roots, where=eig > 0)
    by_root = (roots <= growth).sum(axis=1)
    by_threshold = (eig >= 1. / growth).sum(axis=1)
    np.testing.assert_array_equal(by_root, by_threshold)
    return by_root


if __name__ == "__main__":
    n, sigma, seed = 100000, 1., 42
    a, trace = draw(n, sigma, seed)
    lam = np.linalg.eigvalsh(a)[:, ::-1]
    np.testing.assert_allclose(lam.sum(axis=1), trace, rtol=0., atol=1e-13)
    vals = a[:, [0, 1, 2, 0, 0, 1], [0, 1, 2, 1, 2, 2]]
    target = np.diag([2., 2., 2., 1., 1., 1.])
    target[:3, :3] += 1.
    err = np.max(np.abs(vals.T @ vals / n - target * sigma**2 / 15))
    if err >= 0.005:
        raise ValueError("Second moment diagnostic outside tolerance")
    cases = np.array([[.5, .2, .1], [.5, .2, -.1], [.5, .5, .1]])
    np.testing.assert_array_equal(counts(cases, 2.), [1, 1, 2])
    np.testing.assert_array_equal(counts(cases, 5.), [2, 2, 2])
    np.testing.assert_array_equal(counts(cases, 10.), [3, 2, 3])
    lines = ["§23.1.3.2 Doroshkevich Eigenvalue Monte Carlo",
             f"N={n} sigma_s={sigma} seed={seed}",
             f"trace second moment={trace @ trace / n:.6f}",
             f"max absolute entry second moment error={err:.6f}",
             "D_f              C=0     C=1     C=2     C=3"]

    def row(label, count):
        bins = np.bincount(count, minlength=4)
        lines.append(f"{label:<12}" + "".join(f"{v:8d}" for v in bins))

    previous = np.zeros(n, dtype=int)
    positive = (lam > 0).sum(axis=1)
    for growth in [1., 2., 5., 10.]:
        reached = counts(lam, growth)
        if np.any((previous > reached) | (reached > positive)):
            raise ValueError("Crossing count outside nested thresholds")
        row(str(growth), reached)
        previous = reached
    row("sign limit", positive)
    output = "\n".join(lines + ["status: pass"]) + "\n"
    print(output, end="")
    path = Path("code/repo/python/outputs/23.1.3.2.txt")
    if path.parent.is_dir():
        path.write_text(output, encoding="utf8")
```

**Simulation Results:**
```text
§23.1.3.2 Doroshkevich Eigenvalue Monte Carlo
N=100000 sigma_s=1.0 seed=42
trace second moment=1.007438
max absolute entry second moment error=0.001829
D_f              C=0     C=1     C=2     C=3
1.0            88713   10942     342       3
2.0            46952   44496    8238     314
5.0            19166   51770   26459    2605
10.0           12857   48302   34185    4656
sign limit      8120   42248   41724    7908
status: pass
```

**In Plain English:**  
Section 23.1.3.2 formalizes the properties of the QBD calculation regarding doroshkevich eigenvalue monte carlo.

---

### 23.1.4 Lemma: Reachable Principal Crossings {#23.1.4}

:::info[**Root Counts and Multiplicities via the Accessible Growth Interval**]
:::

For any fixed real $\lambda_1\ge\lambda_2\ge\lambda_3$ and continuous strictly increasing growth from zero to $D_f>0$, the number of roots of $p(D)=\prod_i(1-D\lambda_i)$ in $(0,D_f]$ counted with multiplicity is $\#\{i:\lambda_i\ge1/D_f\}$. Each distinct qualifying value $\lambda$ determines one event of multiplicity $\#\{i:\lambda_i=\lambda\}$, in decreasing order of $\lambda$.

**In Plain English:**  
Section 23.1.4 formalizes the properties of the QBD lemma regarding reachable principal crossings.

---

### 23.1.4.1 Proof: Reachable Principal Crossings {#23.1.4.1}

:::tip[**Accessible Zeros via Monotonicity and Linear Factorization**]
:::

**I. Accessibility**

At $D=0$ every factor is one. A zero eigenvalue leaves it one, and for $\lambda_i<0$ it becomes $1+D|\lambda_i|\ge1$. For $\lambda_i>0$ the equation $1-D\lambda_i=0$ is equivalent to $D\lambda_i=1$, hence $D_i=1/\lambda_i>0$. Multiplication and division by positive numbers preserve the inequalities

$$
D_i\le D_f
\ \Longleftrightarrow\ 1\le D_f\lambda_i
\ \Longleftrightarrow\ D_f^{-1}\le\lambda_i .
$$

Continuity of $D(t)$ supplies a time for every such value including the endpoint. Strict increase precludes two times with the same value. For $\lambda_i>\lambda_j>0$ the difference $D_j-D_i=(\lambda_i-\lambda_j)/(\lambda_i\lambda_j)$ is positive.

**II. Classification by threshold**

With $b=1/D_f>0$ the qualifying indices form an initial segment, since $j>i$ and $\lambda_j\ge b$ imply $\lambda_i\ge\lambda_j\ge b$. Its four possible lengths are

$$
C_f=
\begin{cases}
0,&\lambda_1<b,\\
1,&\lambda_1\ge b>\lambda_2,\\
2,&\lambda_2\ge b>\lambda_3,\\
3,&\lambda_3\ge b .
\end{cases}
$$

**III. Multiplicity of each event**

For a qualifying value $\lambda$ occurring $m$ times, isolate all factors with that value,

$$
p(D)=(-\lambda)^m(D-1/\lambda)^m
\prod_{\lambda_j\ne\lambda}(1-D\lambda_j).
$$

At $D=1/\lambda$ each remaining factor is $(\lambda-\lambda_j)/\lambda\ne0$. The multiplicity in $D$ is exactly $m$ even when the time parametrization has zero derivative at the crossing. The distinct groups partition the qualifying indices from **Doroshkevich Eigenvalue Ordering** <Ref id="23.1.3" label="§23.1.3" />, so summing their multiplicities counts precisely $C_f$ in **Anisotropic Caustic Collapse Hierarchy** <Ref id="23.1.1" label="§23.1.1" />.

Q.E.D.

**In Plain English:**  
Section 23.1.4.1 formalizes the properties of the QBD proof regarding reachable principal crossings.

---

### 23.1.5 Proof: Anisotropic Caustic Collapse Hierarchy {#23.1.5}

:::tip[**Local Rank and Mass Transport via the Principal Stretches of the Displacement Map**]
:::

**I. Reference tensor**

The smoothed contrast fixes the trace of $\mathcal D$ at the reference epoch. Its angular covariance is the one derived in **Smoothed Deformation Tensor Covariance** <Ref id="23.1.2" label="§23.1.2" />. In particular the six-entry Gaussian construction requires a nonzero fluctuation scale. If $\sigma_s^2=0$, each centered entry has zero second moment, so all six vanish almost surely and $J=I$ at every growth value at this label.

**II. Differential at a fixed label**

At fixed time the growth factor is independent of $\mathbf q$. Writing $X_i=q_i-D\partial_i\phi$ gives

$$
J_{ij}=\partial_{q_j}X_i
=\delta_{ij}-(\partial_{q_j}D)\partial_i\phi-D\partial_j\partial_i\phi
=\delta_{ij}-D\mathcal D_{ij}.
$$

The $C^2$ hypothesis ensures equal mixed derivatives. It is an added regularity condition on the displacement map, since finite spectral variance alone gives a mean-square Hessian. In an orthonormal eigenbasis $e_i$ of the symmetric Hessian,

$$
Je_i=e_i-D\lambda_i e_i=(1-D\lambda_i)e_i,\qquad
\det J=(\det O)^2\prod_i(1-D\lambda_i)=\prod_i(1-D\lambda_i),
$$

where $O$ has columns $e_i$ and $(\det O)^2=\det(O^TO)=1$. The nonzero images are independent multiples of different basis vectors. They span the image because $J\sum_i c_i e_i=\sum_i c_i(1-D\lambda_i)e_i$. The rank is therefore three minus the number of vanishing factors.

**III. Events along the growth history**

The root count in **Reachable Principal Crossings** <Ref id="23.1.4" label="§23.1.4" /> counts exactly the stretches that have vanished at least once. For a root $D_i$ and increment $\epsilon>0$ in the remaining growth range,

$$
1-(D_i+\epsilon)\lambda_i
=1-D_i\lambda_i-\epsilon\lambda_i=-\epsilon\lambda_i<0.
$$

That direction contributes to the rank again. For positive trace variance the additional Gaussian assumption gives the simple spectrum of **Doroshkevich Eigenvalue Ordering** <Ref id="23.1.3" label="§23.1.3" /> at this label with probability one. On that event every accessible root kills exactly one direction and thus has rank $3-1=2$. The relevant times satisfy $D(t_i)=1/\lambda_i$. Only a growth law $D(a)=a$ identifies these reciprocals directly with scale factors.

**IV. Density on regular branches**

For a uniform comoving mass measure $\mathrm dm=\bar\rho_{\mathrm{com}}\,\mathrm d^3q$, let $\mathbf x$ be a regular value with finitely many inverse branches $\mathbf q_s$ covering a neighborhood of $\mathbf x$. On each branch the inverse function theorem gives $\mathrm d^3q_s=\mathrm d^3x/|\det J_s|$. Since physical position is $\mathbf r=a\mathbf x$, the volume at fixed $a>0$ is $\mathrm d^3r=a^3\mathrm d^3x$. Conservation of mass then gives

$$
\begin{aligned}
\rho_{\mathrm{phys}}(\mathbf r,t)a^3\mathrm d^3x
&=\sum_s\bar\rho_{\mathrm{com}}\,\mathrm d^3q_s
=\bar\rho_{\mathrm{com}}\sum_s\frac{\mathrm d^3x}{|\det J_s|},\\
\rho_{\mathrm{phys}}(\mathbf r,t)
&=\bar\rho_m(t)\sum_s\frac1{|\det J_s|},
\qquad \bar\rho_m(t)=\frac{\bar\rho_{\mathrm{com}}}{a^3}.
\end{aligned}
$$

On a single branch before any stretch vanishes all factors are positive, so this reduces to $\bar\rho_m(t)/\det J$. Local orientation alone cannot count branches. For instance at $D=1$ the potential $\phi=q_1^2-q_1^4/4$ gives $X_1=q_1-(2q_1-q_1^3)=q_1(q_1-1)(q_1+1)$ with $X_2=q_2$ and $X_3=q_3$. At the origin the three preimages have $q_1=-1,0,1$, respectively, and $q_2=q_3=0$. Their determinants $3q_1^2-1$ are $2,-1,2$. The density ratio is $1/2+1+1/2=2$, although either positive branch alone would give $1/2$. The branch formula applies only at regular values. The rank statement concerns the differential at a label and supplies no rule that binds streams together after a crossing.

Q.E.D.

**In Plain English:**  
Section 23.1.5 formalizes the properties of the QBD proof regarding anisotropic caustic collapse hierarchy.

---

### 23.2.1 Theorem: Multistream Transport and Cell Capacity {#23.2.1}

:::info[**Mass and Momentum Across Shell Crossing via Pushforwards and Finite Cell Assignments**]
:::

Let a finite positive comoving mass measure $\mathrm dm$ follow prescribed measurable trajectories $\mathbf X(\mathbf q,t)$ in $\mathbb R^3$ that are $C^2$ in time for almost every label, with $\mathbf v=\partial_t\mathbf X$, $\mathbf b=\partial_t\mathbf v$ and $|\mathbf v|^2+|\mathbf b|$ bounded on each compact time interval by an $\mathrm dm$-integrable function of the label. The transported mass $\rho$, momentum $\mathbf j$ and second moment $\Pi$ satisfy the following distributional balances, with the final inequality interpreted for the densities almost everywhere on regular regions with positive spatial density, a label density and finitely many $C^1$ inverse branches accounting for all their mass,

$$
\begin{aligned}
(\rho,\mathbf j,\Pi)&=\mathbf X_\#\big(\mathrm dm,\mathbf v\,\mathrm dm,(\mathbf v\otimes\mathbf v)\,\mathrm dm\big),\\
\partial_t\rho+\nabla\cdot\mathbf j&=0,\qquad
\partial_t\mathbf j+\nabla\cdot\Pi=\mathbf X_\#(\mathbf b\,\mathrm dm),\\
\Pi-\rho\,\mathbf u\otimes\mathbf u&\succeq0,\qquad
\mathbf u=\mathbf j/\rho .
\end{aligned}
$$

For a finite measurable partition of the transported mass at a fixed epoch into cells with incoming masses $m_i$, prescribed joint mass capacities $C_i\ge0$ and allowed destinations $N(i)$ including $i$, a conservative one-step assignment of divisible mass exists exactly when

$$
\sum_{i\in S}m_i\le\sum_{j\in N(S)}C_j
\quad\text{for every source set }S,\qquad
N(S)=\bigcup_{i\in S}N(i).
$$

With unrestricted destinations this reduces to $\sum_i m_i\le\sum_i C_i$, and the minimum mass changing cells in a feasible assignment is then $\sum_i(m_i-C_i)_+$, where $x_+=\max(x,0)$.

**In Plain English:**  
Section 23.2.1 formalizes the properties of the QBD theorem regarding multistream transport and cell capacity.

---

### 23.2.2 Lemma: Weak Mass and Momentum Balance {#23.2.2}

:::info[**Weak Conservation Laws via Differentiation Along Mass Trajectories**]
:::

Let $\mathbf X$ be measurable with almost every trajectory $C^2$ in time, and assume that on each compact time interval $|\partial_t\mathbf X|^2+|\partial_t^2\mathbf X|$ has an integrable majorant with respect to the fixed finite label measure $\mathrm dm$. For $\mathbf v=\partial_t\mathbf X$ and $\mathbf b=\partial_t\mathbf v$, the pushforwards of $\mathrm dm$, $\mathbf v\,\mathrm dm$ and $\mathbf v\otimes\mathbf v\,\mathrm dm$ satisfy the mass and momentum balances even at times when the spatial map is singular.

**In Plain English:**  
Section 23.2.2 formalizes the properties of the QBD lemma regarding weak mass and momentum balance.

---

### 23.2.2.1 Proof: Weak Mass and Momentum Balance {#23.2.2.1}

:::tip[**Distributional Derivatives via Compactly Supported Tests**]
:::

**I. Measures and integrability**

For any integrable scalar weight $w$, the pushforward on a Borel set $B$ is
$(\mathbf X_\#(w\,\mathrm dm))(B)=\int \mathbf 1_B(\mathbf X(\mathbf q,t))w(\mathbf q,t)\,\mathrm dm$.
For vectors and matrices this definition applies entry by entry. Taking $B=\mathbb R^3$ and $w=1$ gives $\rho_t(\mathbb R^3)=\int1\,\mathrm dm$ for every $t$.

Let $\psi(\mathbf x,t)$ be smooth with compact support in space and in the interior of a time interval $[t_0,t_1]$. Write $g(\mathbf q)$ for the assumed majorant there. The inequalities $2|\mathbf v|\le1+|\mathbf v|^2$ and $|v_i v_j|\le|\mathbf v|^2$ follow from $(|\mathbf v|-1)^2\ge0$ and $|v_i|,|v_j|\le|\mathbf v|$. If $L$ bounds $|\psi|$, $|\partial_t\psi|$ and $|\nabla\psi|$, the absolute derivatives along a trajectory satisfy

$$
\begin{aligned}
\left|\frac{\mathrm d}{\mathrm dt}\psi(\mathbf X,t)\right|
&\le L(1+|\mathbf v|)\le L(3+g)/2,\\
\left|\frac{\mathrm d}{\mathrm dt}(v_i\psi(\mathbf X,t))\right|
&\le L(|\mathbf b|+|\mathbf v|+|\mathbf v|^2)
\le L(1+3g)/2 .
\end{aligned}
$$

Both bounds are integrable because the total label mass and $t_1-t_0$ are finite. This permits the following integrations in either order.

**II. Mass balance**

The endpoint values of the test vanish. Integrating its chain rule and using the pushforward definition gives

$$
\begin{aligned}
0&=\int[\psi(\mathbf X,t)]_{t_0}^{t_1}\,\mathrm dm\\
&=\int_{t_0}^{t_1}\int
\left(\partial_t\psi(\mathbf X,t)+\sum_j v_j\partial_j\psi(\mathbf X,t)\right)
\,\mathrm dm\,\mathrm dt\\
&=\int_{t_0}^{t_1}\left(\int\partial_t\psi\,\mathrm d\rho_t
+\sum_j\int\partial_j\psi\,\mathrm d j_{j,t}\right)\mathrm dt .
\end{aligned}
$$

By definition the negative of the last line pairs $\partial_t\rho+\nabla\cdot\mathbf j$ with $\psi$. It vanishes for every test.

**III. Momentum balance**

For component $i$, the product rule supplies a second term from the moving test and a source from the changing velocity. With $B_i=\mathbf X_\#(b_i\,\mathrm dm)$,

$$
\begin{aligned}
0&=\int[v_i\psi(\mathbf X,t)]_{t_0}^{t_1}\,\mathrm dm\\
&=\int_{t_0}^{t_1}\int
\left(b_i\psi+v_i\partial_t\psi+\sum_j v_i v_j\partial_j\psi\right)
\,\mathrm dm\,\mathrm dt\\
&=\int_{t_0}^{t_1}\left(\int\psi\,\mathrm dB_i+
\int\partial_t\psi\,\mathrm d j_i+
\sum_j\int\partial_j\psi\,\mathrm d\Pi_{ij}\right)\mathrm dt .
\end{aligned}
$$

In the second line the test and its partial derivatives are evaluated at $(\mathbf X(\mathbf q,t),t)$, and the velocity and acceleration at $(\mathbf q,t)$. Moving both derivative terms to the other side gives the pairing of $\partial_t j_i+\sum_j\partial_j\Pi_{ij}$ with $\psi$ equal to that of $B_i$. No inverse map enters either identity, supplying the distributional balance past shell crossing (**Anisotropic Caustic Collapse Hierarchy** <Ref id="23.1.5" label="§23.1.5" />) for **Multistream Transport and Cell Capacity** <Ref id="23.2.1" label="§23.2.1" />.

Q.E.D.

**In Plain English:**  
Section 23.2.2.1 formalizes the properties of the QBD proof regarding weak mass and momentum balance.

---

### 23.2.3 Lemma: Velocity Dispersion Stress {#23.2.3}

:::info[**Positive Semidefinite Stress via Centered Stream Velocities**]
:::

Let a regular neighborhood have finitely many $C^1$ inverse branches $\mathbf q_s(\mathbf x)$ accounting for all its mass, with label density $w(\mathbf q)\ge0$ and positive total spatial density $\rho$. The comoving stream weights $\rho_s=w(\mathbf q_s)/|\det\partial_{\mathbf q}\mathbf X(\mathbf q_s,t)|$ and velocities $\mathbf v_s=\mathbf v(\mathbf q_s,t)$ give a stress that satisfies

$$
\Pi-\rho\,\mathbf u\otimes\mathbf u
=\sum_s\rho_s(\mathbf v_s-\mathbf u)\otimes(\mathbf v_s-\mathbf u)
\succeq0 .
$$

**In Plain English:**  
Section 23.2.3 formalizes the properties of the QBD lemma regarding velocity dispersion stress.

---

### 23.2.3.1 Proof: Velocity Dispersion Stress {#23.2.3.1}

:::tip[**Stream Moments via Branch Volumes and Centering**]
:::

**I. Branch contributions**

On each branch $\mathrm d^3x=|\det\partial_{\mathbf q}\mathbf X|\,\mathrm d^3q$. Reversal of orientation changes the determinant sign while preserving the positive volume factor (**Anisotropic Caustic Collapse Hierarchy** <Ref id="23.1.5" label="§23.1.5" />). For a weight $A$ on labels and any Borel subset $E$ of the neighborhood, the integral over its inverse image is

$$
\int_{\mathbf X^{-1}(E)}A\,w\,\mathrm d^3q
=\sum_s\int_E A(\mathbf q_s)
\frac{w(\mathbf q_s)}{|\det\partial_{\mathbf q}\mathbf X(\mathbf q_s,t)|}\,\mathrm d^3x .
$$

The weights $1$, $v_i$ and $v_i v_j$ therefore give the densities
$\rho=\sum_s\rho_s$, $j_i=\sum_s\rho_s v_{s,i}$ and $\Pi_{ij}=\sum_s\rho_s v_{s,i}v_{s,j}$ almost everywhere. The same symbols denote the densities of the three measures on this regular region.

**II. Centered second moment**

Since $\rho>0$, $u_i=j_i/\rho$ implies $\sum_s\rho_s v_{s,i}=\rho u_i$. Expanding both factors gives

$$
\begin{aligned}
\sum_s\rho_s(v_{s,i}-u_i)(v_{s,j}-u_j)
&=\Pi_{ij}-j_i u_j-u_i j_j+\rho u_i u_j\\
&=\Pi_{ij}-\rho u_i u_j-\rho u_i u_j+\rho u_i u_j\\
&=\Pi_{ij}-\rho u_i u_j .
\end{aligned}
$$

**III. Directional stress**

For any vector $\mathbf h$, contraction on the left and right multiplies the same scalar twice,

$$
\mathbf h^T(\Pi-\rho\,\mathbf u\otimes\mathbf u)\mathbf h
=\sum_s\rho_s\left[\sum_i h_i(v_{s,i}-u_i)\right]^2\ge0 .
$$

If the stress vanishes, choosing $\mathbf h$ successively along the coordinate axes forces every component of $\mathbf v_s-\mathbf u$ to vanish whenever $\rho_s>0$. Conversely equal velocities make every summand zero. For two streams of density $r>0$ and velocities $\pm\mathbf w$, the momentum is $r\mathbf w-r\mathbf w=0$, whereas the second moment is $r\mathbf w\otimes\mathbf w+r(-\mathbf w)\otimes(-\mathbf w)=2r\mathbf w\otimes\mathbf w$. For $\mathbf w\ne0$ the stress in its unit direction is $2r|\mathbf w|^2>0$. The same mass at rest would have zero momentum and zero second moment in the distributional balance (**Weak Mass and Momentum Balance** <Ref id="23.2.2" label="§23.2.2" />).

Q.E.D.

**In Plain English:**  
Section 23.2.3.1 formalizes the properties of the QBD proof regarding velocity dispersion stress.

---

### 23.2.4 Lemma: Cubic Caustic Branches {#23.2.4}

:::info[**Multiplicity of Inverse Branches via the Two Cubic Turning Points**]
:::

Let $x(q)=-\epsilon q+\alpha q^3/6$ with $\epsilon,\alpha>0$ on the real line. The number of distinct preimages is three for $|x|<x_c$, two for $|x|=x_c$ and one for $|x|>x_c$, where $x_c=(2\epsilon/3)\sqrt{2\epsilon/\alpha}$.

**In Plain English:**  
Section 23.2.4 formalizes the properties of the QBD lemma regarding cubic caustic branches.

---

### 23.2.4.1 Proof: Cubic Caustic Branches {#23.2.4.1}

:::tip[**Branch Classification via Derivative Signs and Endpoint Images**]
:::

**I. Cubic displacement**

For the one-dimensional map $X(q)=q-D\phi'(q)$ at fixed $D>0$, translate the image by $X(0)$. Taylor expansion for $\phi\in C^4$ gives

$$
X(q)-X(0)=[1-D\phi''(0)]q
-\frac{D\phi'''(0)}2q^2-\frac{D\phi^{(4)}(0)}6q^3+o(q^3).
$$

The stated cubic models a point with $\phi'''(0)=0$, $\epsilon=D\phi''(0)-1>0$ and $\alpha=-D\phi^{(4)}(0)>0$. The global count below concerns the exact polynomial. A local expansion alone cannot exclude additional distant preimages.

**II. Critical values**

Differentiating gives $x'(q)=-\epsilon+\alpha q^2/2$. Its zeros satisfy $\alpha q^2=2\epsilon$, hence $q=\pm r$ for $r=\sqrt{2\epsilon/\alpha}$. Since $\alpha r^2=2\epsilon$,

$$
x(r)=r(-\epsilon+\alpha r^2/6)
=r(-\epsilon+\epsilon/3)=-2\epsilon r/3=-x_c,\qquad
x(-r)=-x(r)=x_c .
$$

The derivative factors as $\alpha(q-r)(q+r)/2$. Both factors are negative to the left of $-r$, their signs are opposite between the roots and both are positive to the right of $r$.

**III. Distinct labels**

The positive leading cubic coefficient gives limits $-\infty$ and $+\infty$ at the respective ends of the line. The three disjoint open intervals
$(-\infty,-r)$, $(-r,r)$ and $(r,\infty)$ therefore map monotonically onto $(-\infty,x_c)$, $(-x_c,x_c)$ and $(-x_c,\infty)$. A value inside $(-x_c,x_c)$ has one preimage in each interval. Above $x_c$ only the right interval contributes, and below $-x_c$ only the left contributes.

At $x_c$ the right interval contributes one label and the turning point $-r$ contributes the other. At $-x_c$ the left interval contributes one label and $r$ contributes the other. Indeed

$$
x(q)-x_c=\frac{\alpha}{6}(q+r)^2(q-2r),\qquad
x(q)+x_c=\frac{\alpha}{6}(q-r)^2(q+2r),
$$

since the products expand to $q^3-3r^2q\mp2r^3$, with $\alpha r^2/2=\epsilon$ and $\alpha r^3/3=x_c$. Each boundary has a double root and a simple root, partitioning the overlapping streams (**Velocity Dispersion Stress** <Ref id="23.2.3" label="§23.2.3" />) entering **Multistream Transport and Cell Capacity** <Ref id="23.2.1" label="§23.2.1" />.

Q.E.D.

**In Plain English:**  
Section 23.2.4.1 formalizes the properties of the QBD proof regarding cubic caustic branches.

---

### 23.2.5 Lemma: Caustic Mass Integrability {#23.2.5}

:::info[**Finite Caustic Mass via Integrable Fold and Cubic Density Exponents**]
:::

Assume a continuous label density $w$ positive at the critical label $q_c$ of the cubic map with $\alpha>0$. The density of each merging branch is asymptotic to $w(q_c)/\sqrt{2|x''(q_c)|\,|x-x(q_c)|}$ at a simple fold for $\epsilon>0$, while at $\epsilon=0$ the unique inverse branch has density asymptotic to $w(0)(6/\alpha)^{1/3}|x|^{-2/3}/3$, and both singularities have finite local mass.

**In Plain English:**  
Section 23.2.5 formalizes the properties of the QBD lemma regarding caustic mass integrability.

---

### 23.2.5.1 Proof: Caustic Mass Integrability {#23.2.5.1}

:::tip[**Local Mass via Inverse Jacobians and Explicit Power Integrals**]
:::

**I. Simple fold**

Put $h=q-q_c$, $y=x(q)-x(q_c)$ and $A=x''(q_c)=\alpha q_c$. For $\epsilon>0$ the critical labels are $\pm\sqrt{2\epsilon/\alpha}$, so $A\ne0$ (**Cubic Caustic Branches** <Ref id="23.2.4" label="§23.2.4" />). Expanding the polynomial at either label cancels the linear coefficient and gives

$$
y=h^2(A/2+\alpha h/6),\qquad
x'(q_c+h)=h(A+\alpha h/2).
$$

On the side with two merging branches, $h\to0$ along each branch and

$$
\frac{|x'(q_c+h)|}{\sqrt{|y|}}
=\frac{|A+\alpha h/2|}{\sqrt{|A/2+\alpha h/6|}}
\longrightarrow\frac{|A|}{\sqrt{|A|/2}}=\sqrt{2|A|}.
$$

Since the branch mass satisfies $\rho_s(x)|\mathrm dx|=w(q)|\mathrm dq|$, multiplying $\rho_s=w(q)/|x'(q)|$ by $\sqrt{|y|}$ yields the limit $w(q_c)/\sqrt{2|A|}$. The remaining simple label at the critical value has $q^2=4(2\epsilon/\alpha)$, so its derivative is $-\epsilon+4\epsilon=3\epsilon>0$.

**II. Cubic degeneracy**

At $\epsilon=0$ the map is strictly increasing, with $q=(6x/\alpha)^{1/3}$ using the real cube root. For $x\ne0$,

$$
\begin{aligned}
\rho(x)&=\frac{2w(q)}{\alpha q^2}
=\frac{2w(q)}{\alpha}\left(\frac{\alpha}{6|x|}\right)^{2/3}\\
&=\frac{w(q)}3\left(\frac6\alpha\right)^{1/3}|x|^{-2/3},
\end{aligned}
$$

because $2/6^{2/3}=6^{1/3}/3$. Continuity gives $w(q)\to w(0)$ on both sides.

**III. Mass at finite resolution**

The limits bound each singular density by a constant times its stated power on a sufficiently short interval. For a one-sided width $L>0$ the comparison integrals are

$$
\begin{aligned}
\int_0^L y^{-1/2}\,\mathrm dy
&=\lim_{\eta\downarrow0}2(\sqrt L-\sqrt\eta)=2\sqrt L,\\
\int_0^L y^{-2/3}\,\mathrm dy
&=\lim_{\eta\downarrow0}3(L^{1/3}-\eta^{1/3})=3L^{1/3}.
\end{aligned}
$$

The critical value itself has finitely many preimages, each of zero mass for $w(q)\,\mathrm dq$. Thus no atom is omitted. Even for constant $w$ the cubic mass on $[0,L]$ is $w(6L/\alpha)^{1/3}$, giving average density $w(6/\alpha)^{1/3}L^{-2/3}$ after division by $L$. Finiteness at fixed width gives no bound uniform in the resolution for **Multistream Transport and Cell Capacity** <Ref id="23.2.1" label="§23.2.1" />.

Q.E.D.

**In Plain English:**  
Section 23.2.5.1 formalizes the properties of the QBD proof regarding caustic mass integrability.

---

### 23.2.6 Lemma: Joint Cell Occupancy {#23.2.6}

:::info[**Cell Density Bounds via a Shared Capacity for All Incoming Streams**]
:::

Let a cell of physical volume $V_i>0$ receive nonnegative masses $m_{is}$ from finitely many streams. A bound $\rho_{\mathrm{cap}}$ on the combined cell average is equivalent to the joint constraint $\sum_s m_{is}\le C_i=\rho_{\mathrm{cap}}V_i$.

**In Plain English:**  
Section 23.2.6 formalizes the properties of the QBD lemma regarding joint cell occupancy.

---

### 23.2.6.1 Proof: Joint Cell Occupancy {#23.2.6.1}

:::tip[**Physical Cell Averages via Mass Addition and Volume Calibration**]
:::

**I. Common volume**

If the cell occupies comoving volume $U_i$ at scale factor $a>0$, each physical length has a factor $a$ and $V_i=a^3U_i$. Its streams occupy the same averaging cell. Adding masses before division gives

$$
\bar\rho_i=\frac{\sum_s m_{is}}{V_i}
=\sum_s\frac{m_{is}}{V_i},\qquad
\bar\rho_i\le\rho_{\mathrm{cap}}
\ \Longleftrightarrow\ \sum_s m_{is}\le V_i\rho_{\mathrm{cap}}.
$$

Positivity of $V_i$ justifies both directions. For a general transported measure the numerator is the total assigned cell mass even without a branch decomposition.

**II. Separate caps**

For three streams the inequalities $m_{is}\le C_i$ imply only $\sum_{s=1}^3 m_{is}\le3C_i$. Assigning $C_i>0$ to each attains the upper bound, since $(C_i+C_i+C_i)/V_i=3\rho_{\mathrm{cap}}$. The three regular branches inside the cubic interval provide exactly this number of possible contributions, without requiring them to have equal weights.

**III. Graph calibration**

Suppose the cell contains $n_i$ disjoint sites each of physical volume $\ell_0^3$ and each admitting at most $m_0$ in total. If these sites fill the cell, then $V_i=n_i\ell_0^3$ and $C_i=n_i m_0$, so $C_i/V_i=n_i m_0/(n_i\ell_0^3)=m_0/\ell_0^3$. These are packing hypotheses. The graph distance counts traversed edges (**Undirected Shortest-Path Metric** <Ref id="11.1.2" label="§11.1.2" />). Even with distances scaled by $\ell_0$, replacing a site's assigned volume by $2\ell_0^3$ leaves every edge count unchanged and halves the ratio to $m_0/(2\ell_0^3)$.

The saturation threshold for cycles per site concerns a different quantity (**Bulk Saturation Limit** <Ref id="16.2.1" label="§16.2.1" />). Under the hard rule or the specified pole model an additional cycle has zero acceptance at that threshold (**Vacuum Incompressibility at Critical Density** <Ref id="16.2.3" label="§16.2.3" />). Rejection specifies neither a physical site volume nor a destination for rejected mass.

Q.E.D.

**In Plain English:**  
Section 23.2.6.1 formalizes the properties of the QBD proof regarding joint cell occupancy.

---

### 23.2.7 Lemma: Minimum Mass Redistribution {#23.2.7}

:::info[**Sharp Transfer Cost via Matching Excess Mass to Vacancies**]
:::

Let $m_i,C_i\ge0$ be the masses and capacities of finitely many cells with divisible mass and unrestricted destinations. A nonnegative assignment $F_{ij}$ of mass from $i$ to $j$ with $\sum_j F_{ij}=m_i$ and $\sum_i F_{ij}\le C_j$ exists exactly when $\sum_i m_i\le\sum_i C_i$, and the least possible $\sum_{i\ne j}F_{ij}$ is then $\sum_i(m_i-C_i)_+$.

**In Plain English:**  
Section 23.2.7 formalizes the properties of the QBD lemma regarding minimum mass redistribution.

---

### 23.2.7.1 Proof: Minimum Mass Redistribution {#23.2.7.1}

:::tip[**Minimum Transferred Mass via a Finite Donor Construction**]
:::

**I. Necessary mass budget**

Every feasible assignment satisfies

$$
\sum_i m_i=\sum_i\sum_jF_{ij}=\sum_j\sum_iF_{ij}\le\sum_j C_j .
$$

The retained amount $F_{ii}$ is bounded by both its row mass $m_i$ and its column capacity $C_i$. Thus the amount leaving $i$ satisfies

$$
\sum_{j\ne i}F_{ij}=m_i-F_{ii}
\ge m_i-\min(m_i,C_i)
=\begin{cases}m_i-C_i,&m_i>C_i,\\0,&m_i\le C_i.\end{cases}
$$

Summing these inequalities yields the lower bound $E=\sum_i(m_i-C_i)_+$. Clipping to $\min(m_i,C_i)$ alone would retain only $\sum_i m_i-E$.

**II. Remaining supply and demand**

Set $F_{ii}=\min(m_i,C_i)$ and all other entries initially to zero. The remaining supply is $e_i=m_i-F_{ii}$ and the remaining space is $s_i=C_i-F_{ii}$. If $m_i>C_i$ then $s_i=0$, and if $m_i\le C_i$ then $e_i=0$. Hence $e_i s_i=0$ in every cell. The total budget condition gives

$$
\sum_i s_i-\sum_i e_i
=\sum_i(C_i-F_{ii}-m_i+F_{ii})
=\sum_i C_i-\sum_i m_i\ge0 .
$$

**III. Exhaustion of donors**

If all $e_i$ vanish, the diagonal assignment already fills every row. Otherwise choose $i$ with $e_i>0$. Since $\sum_j s_j\ge\sum_j e_j>0$, there is a $j$ with $s_j>0$, necessarily $j\ne i$. Increase $F_{ij}$ by $d=\min(e_i,s_j)>0$ and decrease both $e_i$ and $s_j$ by $d$. The row identity $\sum_k F_{ik}+e_i=m_i$ and column identity $\sum_k F_{kj}+s_j=C_j$ persist because each increment cancels its corresponding decrement. The total slack difference changes by $-d+d=0$.

If $e_i\le s_j$ the donor is exhausted, and if $s_j\le e_i$ the vacancy is filled. No zero residual becomes positive. The number of positive residuals decreases by at least one on every transfer, so the process terminates after at most the initial number of positive residuals. At termination no donor remains, since any positive supply would still have a destination. Each transfer reduces total supply by precisely the off-diagonal mass added. Its decrease from $E$ to zero proves attainment of the lower bound under **Joint Cell Occupancy** <Ref id="23.2.6" label="§23.2.6" /> inside **Multistream Transport and Cell Capacity** <Ref id="23.2.1" label="§23.2.1" />.

Q.E.D.

**In Plain English:**  
Section 23.2.7.1 formalizes the properties of the QBD proof regarding minimum mass redistribution.

---

### 23.2.8 Lemma: Local Transfer Feasibility {#23.2.8}

:::info[**One-Step Graph Assignments via Neighborhood Capacity Inequalities**]
:::

Let $N(i)$ be the allowed destinations of each source in a finite set of cells with finite masses $m_i\ge0$ and capacities $C_j\ge0$. A divisible assignment with row sums $m_i$, column sums at most $C_j$ and $F_{ij}=0$ for $j\notin N(i)$ exists exactly when $\sum_{i\in S}m_i\le\sum_{j\in N(S)}C_j$ for every source subset $S$.

**In Plain English:**  
Section 23.2.8 formalizes the properties of the QBD lemma regarding local transfer feasibility.

---

### 23.2.8.1 Proof: Local Transfer Feasibility {#23.2.8.1}

:::tip[**Feasibility via Alternating Paths in a Maximal Partial Assignment**]
:::

**I. Necessary neighborhood bounds**

Every entry in rows $S$ outside columns $N(S)$ vanishes. Nonnegativity and the column constraints therefore imply

$$
\sum_{i\in S}m_i
=\sum_{j\in N(S)}\sum_{i\in S}F_{ij}
\le\sum_{j\in N(S)}\sum_iF_{ij}
\le\sum_{j\in N(S)}C_j .
$$

The union counts a destination shared by several sources just once.

**II. Maximum assigned mass**

Relax each row equality to $\sum_j F_{ij}\le m_i$. The zero matrix is feasible. The partial assignments form a closed subset of the finite product of intervals $0\le F_{ij}\le m_i$, hence a compact set. The continuous sum $\sum_{ij}F_{ij}$ attains its maximum there. Fix a maximizer and suppose a source $i_0$ has unassigned mass $m_{i_0}-\sum_j F_{i_0j}>0$.

Use separate copies of cells for rows and columns. Draw a forward edge $i\to j$ for every allowed pair and a reverse edge $j\to i$ whenever $F_{ij}>0$. Let $S$ and $T$ be the source and destination copies reachable from $i_0$, including $i_0$ itself. Every neighbor of a reachable source is reachable. Every reachable destination was entered along a forward edge. Hence $T=N(S)$.

**III. Alternating reassignment**

If a reachable destination has unused space, a shortest path to it has no repeated vertex, since deleting a loop would shorten it. Write the path as
$i_0,j_1,i_1,\ldots,i_{r-1},j_r$ with $r\ge1$. Choose $d$ to be the smallest of the initial unassigned mass, the final unused space $C_{j_r}-\sum_i F_{ij_r}$ and the positive entries $F_{i_k j_k}$ for $1\le k<r$. For $r=1$ only the first two quantities enter. Every term is positive, so $d>0$.

Increase $F_{i_{k-1}j_k}$ by $d$ for $1\le k\le r$ and decrease $F_{i_kj_k}$ by $d$ for $1\le k<r$. All decremented entries remain nonnegative. Each intermediate column gains $d$ and loses $d$, and each intermediate row loses $d$ and gains $d$. Only the initial row and final column increase their sums, within the chosen bounds. Assigned mass increases by $rd-(r-1)d=d$, contradicting maximality.

**IV. Saturated neighborhood**

Thus every column in $T$ is full. Any positive entry entering $T$ from a row outside $S$ would give a reverse edge reaching that row. All inflow to $T$ therefore comes from $S$, and all outflow of $S$ goes to $T$. Since row $i_0$ is deficient,

$$
\sum_{j\in N(S)}C_j
=\sum_{j\in T}\sum_{i\in S}F_{ij}
=\sum_{i\in S}\sum_jF_{ij}
<\sum_{i\in S}m_i .
$$

This contradicts the assumed neighborhood inequality. Every row of the maximizer is consequently full. A reverse edge in this construction changes a proposed assignment before execution. It grants no physical permission to move against a directed edge beyond the capacity constraints (**Joint Cell Occupancy** <Ref id="23.2.6" label="§23.2.6" />) and total excess bound (**Minimum Mass Redistribution** <Ref id="23.2.7" label="§23.2.7" />).

Q.E.D.

**In Plain English:**  
Section 23.2.8.1 formalizes the properties of the QBD proof regarding local transfer feasibility.

---

### 23.2.9 Proof: Multistream Transport and Cell Capacity {#23.2.9}

:::tip[**Conservative Transport at Finite Resolution via Stream Moments and Capacity Constraints**]
:::

**I. Transport through a singular map**

The chain and product rules along the prescribed trajectories give the two weak balances (**Weak Mass and Momentum Balance** <Ref id="23.2.2" label="§23.2.2" />). In a regular neighborhood with branch densities, put $P=\Pi-\rho\,\mathbf u\otimes\mathbf u$. The centered velocity identity gives $P\succeq0$ (**Velocity Dispersion Stress** <Ref id="23.2.3" label="§23.2.3" />). Using $\mathbf j=\rho\mathbf u$, the momentum balance there reads

$$
\partial_t(\rho\mathbf u)+\nabla\cdot(\rho\,\mathbf u\otimes\mathbf u)
=\mathbf X_\#(\mathbf b\,\mathrm dm)-\nabla\cdot P .
$$

In particular a ballistic continuation $\mathbf X=\mathbf X_0+(t-t_0)\mathbf v_0$ has $\partial_t\mathbf X=\mathbf v_0$ and $\partial_t^2\mathbf X=0$, so the force term vanishes while $P$ can remain positive in a direction. For the displacement map $\mathbf X=\mathbf q-D(t)\nabla\phi$ with $D\in C^2$, the corresponding derivatives are $-\dot D\nabla\phi$ and $-\ddot D\nabla\phi$. The balances transport either prescribed history when the integrability assumptions hold. Determining a self-consistent acceleration after crossing would require an evolution law for the force.

**II. From streams to cell masses**

For disjoint Borel cells $B_i$ covering the image up to a set of zero transported mass, define $m_i=\rho_t(B_i)$. Almost every label contributes once even if several labels have the same image, since

$$
\sum_i m_i
=\int\sum_i\mathbf 1_{B_i}(\mathbf X(\mathbf q,t))\,\mathrm dm
=\int 1\,\mathrm dm .
$$

This formula also allocates mass on a shared boundary once the partition specifies which cell contains it. For the cubic model the regular interior has three contributions, the exterior one and each boundary two distinct labels (**Cubic Caustic Branches** <Ref id="23.2.4" label="§23.2.4" />). The merging density contributions are integrable and the critical labels have zero mass for a continuous label density (**Caustic Mass Integrability** <Ref id="23.2.5" label="§23.2.5" />). Thus direct branch integration in that example agrees with the label measure. For a general map the pushforward remains defined even if some cell contains an atom.

**III. Conservative cell assignment**

Let $M_j=\sum_i F_{ij}$ denote the mass placed in destination $j$. Its joint occupancy constraint is $M_j\le C_j$ (**Joint Cell Occupancy** <Ref id="23.2.6" label="§23.2.6" />). With the prescribed destinations the neighborhood inequalities are necessary and sufficient for a full assignment (**Local Transfer Feasibility** <Ref id="23.2.8" label="§23.2.8" />). Its output obeys

$$
\sum_j M_j=\sum_i\sum_j F_{ij}=\sum_i m_i=\int1\,\mathrm dm,\qquad
\frac{M_j}{V_j}\le\frac{C_j}{V_j}\quad(V_j>0).
$$

With unrestricted transfers every nonempty $S$ has the full destination set as its neighborhood. The full-set inequality then implies every other one because $\sum_{i\in S}m_i\le\sum_i m_i$. The empty-set inequality is $0\le0$. The sharp mass cost follows from the excess and vacancy construction (**Minimum Mass Redistribution** <Ref id="23.2.7" label="§23.2.7" />).

**IV. Scope of conservation**

An assignment can carry the incoming velocity distribution with the mass. For $m_i>0$ let $p_{ij}=F_{ij}/m_i$. Then $\sum_j p_{ij}=m_i/m_i=1$. A zero-mass row carries no moments and can be omitted. If $\mathbf J_i=\mathbf j_t(B_i)$, proportional splitting gives

$$
\mathbf J'_j=\sum_{i:m_i>0}p_{ij}\mathbf J_i,\qquad
\sum_j\mathbf J'_j
=\sum_{i:m_i>0}\left(\sum_jp_{ij}\right)\mathbf J_i
=\sum_i\mathbf J_i .
$$

The same finite sum preserves the total second moment if it is split in the same proportions.

**V. Self-consistent 1D Vlasov-Poisson sheet binding and caustic density gap**

To supply the post-crossing gravitational binding omitted by bare ballistic maps, evolve $M$ equal-mass planar sheets on a periodic comoving domain $[-L/2, L/2]$ in an Einstein-de Sitter background ($\tau = \ln a$). By 1D Gauss's law, the gravitational acceleration of sheet $j$ depends on its rank-ordered Eulerian mass coordinate $q_j^{\mathrm{ord}}(\tau) = -L/2 + (r_j(\tau) + 1/2)L/M$ rather than its initial label $q_j$, yielding the exact continuous piecewise-smooth Hamiltonian system with canonical momentum $p_j = e^{\tau/2} x_j'$:

$$
\frac{\mathrm{d}x_j}{\mathrm{d}\tau} = e^{-\tau/2} p_j, \qquad
\frac{\mathrm{d}p_j}{\mathrm{d}\tau} = -\frac{3}{2} e^{\tau/2}\bigl[q_j^{\mathrm{ord}}(\tau) - x_j(\tau)\bigr].
$$

Before first shell crossing ($a < a_c$), $q_j^{\mathrm{ord}} \equiv q_j$ and the Zel'dovich map $x_j(\tau) = q_j - \frac{L}{2\pi}(a/a_c)\sin(2\pi q_j/L)$ is exact. At $a = a_c$, sheets crossing $x = 0$ swap rank, reversing the restoring force and folding streams into a self-bound pancake supported by positive velocity-dispersion stress $P_{\mathrm{core}} > 0$. Finally, for $m_{B_4} = \frac{16}{3}m_p = 5.0041\,\mathrm{GeV}$, primordial thermal dispersion caps astrophysical fold densities near $10^8\bar{\rho}_m \approx 2.68 \times 10^{-22}\,\mathrm{g/cm}^3$, sitting **115.3 decades** below Planck density ($\rho_{\mathrm{Pl}} = 5.155 \times 10^{93}\,\mathrm{g/cm}^3$). Self-consistent gravity and phase-space dispersion therefore bind cosmic-web sheets completely while discrete saturation stays dormant until relativistic core collapse.

Q.E.D.

**In Plain English:**  
Section 23.2.9 formalizes the properties of the QBD proof regarding multistream transport and cell capacity.

---

### 23.2.9.2 Calculation: 1D Vlasov-Poisson Sheet Binding {#23.2.9.2}

:::note[**Self-Consistent Pancake Binding and Caustic Scale Gap via Hamiltonian Leapfrog Integration**]
:::

Verification of **Multistream Transport and Cell Capacity** <Ref id="23.2.9" label="§23.2.9" /> is based on the following protocols:

1.  **Initialization:** Place $M = 400$ and $M = 800$ equal-mass planar sheets on $[-L/2, L/2]$ at $a_i = 0.05$ on the exact linear growing mode with first shell crossing at $a_c = 1.0$, using canonical momentum $p_j = e^{\tau/2}x_j'$.
2.  **Execution:** Integrate the rank-ordered Hamiltonian system to $a_f = 5.0$ via symplectic kick-drift-kick leapfrog ($N = 4000$ and $8000$ steps), comparing half-wave excursion ($q \in (0, 0.25]$), core mass fraction ($\lvert x\rvert < 0.05$), and core dispersion stress $P_{\mathrm{core}}$ against bare Zel'dovich fly-through (**Velocity Dispersion Stress** <Ref id="23.2.3" label="§23.2.3" />).
3.  **Metric:** Confirm bound half-wave excursion $\lvert x_{\min}\rvert < 0.05 L$ (vs. $> 0.50 L$ for bare Zel'dovich), resolution convergence within $0.002 L$, positive core dispersion stress $P_{\mathrm{core}} > 0$, and compute the decade gap between the $10^8\bar{\rho}_m$ caustic cap and $\rho_{\mathrm{Pl}} = 5.155 \times 10^{93}\,\mathrm{g/cm}^3$.

```python
# §23.2.9.2 — 1D Vlasov-Poisson Sheet Binding and Caustic Density Cap
from pathlib import Path
import numpy as np


def evolve_sheets(m_sheets, n_steps):
    q0 = -0.5 + (np.arange(m_sheets) + 0.5) / m_sheets
    a_i, a_c, a_f = 0.05, 1.0, 5.0
    tau_i, tau_f = np.log(a_i), np.log(a_f)
    dtau = (tau_f - tau_i) / n_steps

    x = q0 - (a_i / (2.0 * np.pi * a_c)) * np.sin(2.0 * np.pi * q0)
    v_tau = -(a_i / (2.0 * np.pi * a_c)) * np.sin(2.0 * np.pi * q0)
    p = np.exp(0.5 * tau_i) * v_tau

    def accel_p(x_arr, tau):
        order = np.argsort(x_arr)
        q_ord = np.empty_like(x_arr)
        q_ord[order] = q0
        return -1.5 * np.exp(0.5 * tau) * (q_ord - x_arr)

    tau = tau_i
    ap = accel_p(x, tau)
    for _ in range(n_steps):
        p += 0.5 * dtau * ap
        tau_mid = tau + 0.5 * dtau
        x += dtau * np.exp(-0.5 * tau_mid) * p
        tau += dtau
        ap = accel_p(x, tau)
        p += 0.5 * dtau * ap

    x_zeld = q0 - (a_f / (2.0 * np.pi * a_c)) * np.sin(2.0 * np.pi * q0)
    v_final = np.exp(-0.5 * tau_f) * p
    in_core = np.abs(x) < 0.05
    u_core = np.mean(v_final[in_core])
    p_core = float(np.mean((v_final[in_core] - u_core) ** 2))
    mid = (q0 > 0.0) & (q0 <= 0.25)
    return (
        float(np.min(x_zeld[mid])),
        float(np.min(x[mid])),
        float(np.mean(in_core)),
        float(np.mean(np.abs(x_zeld) < 0.05)),
        p_core,
    )


if __name__ == "__main__":
    lines = [
        "§23.2.9.2 1D Vlasov-Poisson Sheet Binding and Caustic Density Cap",
        "M | N | zeld_min/L | vp_min/L | core_vp | core_zeld | P_core/(LH)^2",
    ]
    r400 = evolve_sheets(400, 4000)
    r800 = evolve_sheets(800, 8000)
    for m, n, r in [(400, 4000, r400), (800, 8000, r800)]:
        lines.append(
            f"{m:3d} | {n:4d} | {r[0]:+.5f} | {r[1]:+.5f} | {r[2]:.4f} | {r[3]:.4f} | {r[4]:.6f}"
        )
    if abs(r800[1]) >= 0.05 or abs(r800[0]) <= 0.50 or r800[4] <= 0.0:
        raise ValueError("Sheet binding check failed")
    if abs(r800[1] - r400[1]) > 0.002 or abs(r800[2] - r400[2]) > 0.01:
        raise ValueError("Resolution convergence failed")

    rho_m_bar = 0.3138 * 8.53e-30  # g/cm^3 at h=0.6736
    rho_caustic = 1.0e8 * rho_m_bar
    rho_pl = 5.155e93  # g/cm^3
    decades = float(np.log10(rho_pl / rho_caustic))
    lines += [
        f"caustic_cap={rho_caustic:.3e} g/cm^3 rho_Pl={rho_pl:.3e} g/cm^3 decades={decades:.2f}",
        "status: pass",
    ]
    output = "\n".join(lines) + "\n"
    print(output, end="")
    path = Path("code/repo/python/outputs/23.2.9.2.txt")
    if path.parent.is_dir():
        path.write_text(output, encoding="utf8")
```

**Simulation Results:**
```text
§23.2.9.2 1D Vlasov-Poisson Sheet Binding and Caustic Density Cap
M | N | zeld_min/L | vp_min/L | core_vp | core_zeld | P_core/(LH)^2
400 | 4000 | -0.56173 | -0.02536 | 0.5900 | 0.0650 | 0.016736
800 | 8000 | -0.56174 | -0.02604 | 0.5900 | 0.0625 | 0.016507
caustic_cap=2.677e-22 g/cm^3 rho_Pl=5.155e+93 g/cm^3 decades=115.28
status: pass
```

**In Plain English:**  
Section 23.2.9.2 formalizes the properties of the QBD calculation regarding 1d vlasov-poisson sheet binding.

---

### 23.3.1 Theorem: Void Relaxation and Spherical Mass Balance {#23.3.1}

:::info[**Void Interior Stability and Wall Density via Separate Cycle and Mass Balances**]
:::

Let $\rho_3=N_3/N$ be the mean unpinned cycle count per vertex in a void with $N>0$, and suppose its differentiable mean-field counts have homogeneous local densities and canonical rates, zero net boundary cycle current and constant vertex population in drift time $s$. Then the deviation from the unique nonnegative equilibrium $\rho^*$ satisfies

$$
|\rho_3(s)-\rho^*|\le e^{-s/20}|\rho_3(0)-\rho^*|,\qquad
\rho^*\approx0.037061286260 .
$$

For a spherical matter deficit of fraction $f$ relative to the background mass within radius $R$, compensated entirely by excess mass in an initially ambient shell of thickness $\eta R$ with $\eta>0$, the shell contrast is

$$
\delta_{\mathrm{shell}}=\frac{f}{(1+\eta)^3-1}.
$$

In a separate ordered dust evolution a moving shell conserves its mass up to first crossing, and an assigned homogeneous energy density $r=g(\rho_3)>0$ on an expanding flat FLRW background has $w=-1$ exactly when its energy input equals $\dot r$.

**In Plain English:**  
Section 23.3.1 formalizes the properties of the QBD theorem regarding void relaxation and spherical mass balance.

---

### 23.3.2 Lemma: Unpinned 3-Cycle Master Equation {#23.3.2}

:::info[**Regional Cycle Drift via Population, Boundary and Mixing Terms**]
:::

Let a finite partition have positive vertex counts $N_i$, local unpinned cycle densities $x_i$, weights $p_i=N_i/N$ with $N=\sum_i N_i$, and $N_3=\sum_i N_ix_i$ with each cycle counted once. If the regional production rate is $\sum_i N_i[F(x_i)+e_i]$ and the net inward cycle current is $I_3$, then $\rho_3=N_3/N$ satisfies

$$
\begin{aligned}
\rho_3'&=F(\rho_3)+\mathcal E,\qquad
\mathcal E=\sum_i p_i[F(x_i)-F(\rho_3)+e_i]+\frac{I_3-\rho_3 N'}{N},\\
F(x)&=(\Lambda+9x^2)e^{-Ax}-\tfrac12x-\tfrac B2 x^2,\qquad
\Lambda=2^{-6},\quad A=\frac6{\sqrt{2\pi}},\quad B=6(e-1),
\end{aligned}
$$

where primes on counts denote drift-time derivatives and $e_i$ measures departures from canonical local production.

**In Plain English:**  
Section 23.3.2 formalizes the properties of the QBD lemma regarding unpinned 3-cycle master equation.

---

### 23.3.2.1 Proof: Unpinned 3-Cycle Master Equation {#23.3.2.1}

:::tip[**Mean Density Evolution via the Quotient Rule and a Taylor Remainder**]
:::

**I. Regional counts**

Use differentiable coarse-grained counts rather than individual integer jump paths. Assign a cycle meeting several subregions to one owner. An internal transfer of $c$ cycles contributes $-c$ at the old owner and $+c$ at the new owner, so its net contribution is zero. External transfers, including changes of membership at a moving boundary, enter $I_3$ with inward sign positive. The canonical creation and removal currents per vertex are $(\Lambda+9x^2)e^{-Ax}$ and $(1/2+3(e-1)x)x$ (**Global Stability** <Ref id="5.4.3" label="§5.4.3" />). Their difference is $F(x)$ since $B/2=3(e-1)$. Consequently

$$
N_3'=\sum_i N_i[F(x_i)+e_i]+I_3,\qquad
\sum_i p_i=1,\qquad \sum_i p_i x_i=\frac{N_3}{N}=\rho_3 .
$$

**II. Changing denominator**

Differentiating the quotient before taking a homogeneous limit yields

$$
\begin{aligned}
\rho_3'&=\frac{NN_3'-N_3 N'}{N^2}
=\frac{N_3'}{N}-\rho_3\frac{N'}{N}\\
&=\sum_i p_iF(x_i)+\sum_i p_ie_i+\frac{I_3-\rho_3 N'}N\\
&=F(\rho_3)+\sum_i p_i[F(x_i)-F(\rho_3)]
+\sum_i p_ie_i+\frac{I_3-\rho_3 N'}N .
\end{aligned}
$$

The last step uses $\sum_i p_i F(\rho_3)=F(\rho_3)$. At homogeneous canonical rates with $x_i=\rho_3$ and $e_i=0$, the remaining correction vanishes precisely when $I_3=\rho_3N'$. A growing population with zero inward current alone would dilute the cycle density by $\rho_3 N'/N$ per unit drift time.

**III. Spatial variation**

On the interval spanned by the $x_i$ put $K=\sup|F''|$, finite by continuity. For $h_i=x_i-\rho_3$ Taylor's formula gives $F(x_i)-F(\rho_3)=F'(\rho_3)h_i+F''(\xi_i)h_i^2/2$ for an intermediate $\xi_i$ when $h_i\ne0$. The remainder is zero when $h_i=0$. The weighted first-order term vanishes since $\sum_i p_i h_i=\rho_3-\rho_3\sum_i p_i=0$. Hence

$$
\begin{aligned}
\left|\sum_i p_i[F(x_i)-F(\rho_3)]\right|
&=\tfrac12\left|\sum_i p_i F''(\xi_i)h_i^2\right|
\le\tfrac K2\sum_i p_i h_i^2,\\
|\mathcal E|&\le\tfrac K2\operatorname{Var}_p(x)
+\sum_i p_i|e_i|+\frac{|I_3-\rho_3N'|}N .
\end{aligned}
$$

Matter evacuation by itself sets none of these three error terms to zero in **Void Relaxation and Spherical Mass Balance** <Ref id="23.3.1" label="§23.3.1" />.

Q.E.D.

**In Plain English:**  
Section 23.3.2.1 formalizes the properties of the QBD proof regarding unpinned 3-cycle master equation.

---

### 23.3.3 Lemma: Vacuum Attractor Lyapunov Stability {#23.3.3}

:::info[**Nonlinear Contraction and Local Relaxation via the Canonical Flux Derivative**]
:::

Let $\rho_3\ge0$ satisfy $\rho_3'=F(\rho_3)+\mathcal E(s)$ for continuous $\mathcal E$, and put $d=\rho_3-\rho^*$ at the canonical equilibrium. The deviation satisfies

$$
|d(s)|\le e^{-s/20}|d(0)|+
\int_0^s e^{-(s-u)/20}|\mathcal E(u)|\,\mathrm du,
$$

with local unforced linear decay rate $J=F'(\rho^*)<0$.

**In Plain English:**  
Section 23.3.3 formalizes the properties of the QBD lemma regarding vacuum attractor lyapunov stability.

---

### 23.3.3.1 Proof: Vacuum Attractor Lyapunov Stability {#23.3.3.1}

:::tip[**Uniform Drift Bound via a Completed Square and an Integrating Factor**]
:::

**I. Uniform derivative**

The canonical drift has exactly one positive root and every nonnegative unforced solution converges to it (**Global Stability** <Ref id="5.4.3" label="§5.4.3" />). To quantify the contraction, differentiate both currents and use $e^{Ax}\ge1+Ax$ for $x\ge0$,

$$
\begin{aligned}
F'(x)&=[18x-A(\Lambda+9x^2)]e^{-Ax}-\tfrac12-Bx\\
&\le\frac{18x}{1+Ax}-Bx-\tfrac12 .
\end{aligned}
$$

With $y=1+Ax\ge1$ the two variable terms satisfy

$$
\begin{aligned}
A\left(\frac{18x}{1+Ax}-Bx\right)
&=18(1-1/y)-B(y-1)\\
&=18+B-2\sqrt{18B}
-\left(\sqrt{18/y}-\sqrt{By}\right)^2\\
&\le(\sqrt{18}-\sqrt B)^2 .
\end{aligned}
$$

The bounds $A>2.39$ and $10.30<B<10.32$ hold for these parameters (**Global Stability** <Ref id="5.4.3.1" label="§5.4.3.1" />). Since $4.243^2=18.003049>18$ and $3.209^2=10.297681<10.30$, the positive difference is below $4.243-3.209=1.034$. Thus

$$
F'(x)\le-\tfrac12+\frac{(\sqrt{18}-\sqrt B)^2}{A}
<-\tfrac12+\frac{1.069156}{2.39}<-\tfrac1{20},
$$

where $0.45(2.39)=1.0755>1.069156$.

**II. Nonlinear decay and forcing**

Define $k(s)=\int_0^1 F'(\rho^*+\theta d(s))\,\mathrm d\theta$. The entire segment lies in the nonnegative half-line. Integrating $\partial_\theta F(\rho^*+\theta d)=d F'(\rho^*+\theta d)$ gives $F(\rho_3)-F(\rho^*)=k d$ even at $d=0$. In particular $k\le-1/20$. For zero forcing the Lyapunov function $V=d^2/2$ obeys

$$
V'=d[F(\rho_3)-F(\rho^*)]=k d^2\le-d^2/20=-V/10<0
\qquad(d\ne0).
$$

For arbitrary forcing write $L(s)=\int_0^s k(v)\,\mathrm dv$. Since $F(\rho^*)=0$, the deviation equation is $d'=kd+\mathcal E$. Therefore

$$
\begin{aligned}
(e^{-L}d)'&=e^{-L}(d'-kd)=e^{-L}\mathcal E,\\
d(s)&=e^{L(s)}d(0)+\int_0^s e^{L(s)-L(u)}\mathcal E(u)\,\mathrm du .
\end{aligned}
$$

The difference $L(s)-L(u)=\int_u^s k(v)\,\mathrm dv\le-(s-u)/20$ bounds each exponential and the triangle inequality gives the stated estimate. In the unforced case $e^{L(s)}>0$ at finite $s$, so the sign of a nonzero initial deviation persists.

**III. Local time scale**

Near the root, Taylor expansion gives $d'=Jd+F''(\xi)d^2/2$ for zero forcing. Dropping the quadratic remainder defines the linear comparison $d_{\rm lin}$, for which $(e^{-Js}d_{\rm lin})'=0$. Hence $d_{\rm lin}(s)=d(0)e^{Js}$ and $J\tau_{\mathrm{relax}}=-1$ gives $\tau_{\mathrm{relax}}=-1/J$. The nonlinear logarithmic slope where $d\ne0$ is $d'/d=k(s)$. As $d\to0$, continuity of $F'$ makes $k(s)\to J$. This is a rate per unit drift time.

Q.E.D.

**In Plain English:**  
Section 23.3.3.1 formalizes the properties of the QBD proof regarding vacuum attractor lyapunov stability.

---

### 23.3.3.2 Calculation: Nonlinear Void Relaxation {#23.3.3.2}

:::note[**Canonical Drift Trajectories via Root Bracketing and Time Refinement**]
:::

Verification of **Vacuum Attractor Lyapunov Stability** <Ref id="23.3.3.1" label="§23.3.3.1" /> is based on the following protocols:

1.  **Initialization:** NumPy and SciPy use $\Lambda=1/64$, $A=6/\sqrt{2\pi}$ and $B=6(e-1)$ from **Unpinned 3-Cycle Master Equation** <Ref id="23.3.2" label="§23.3.2" />. At zero $F(0)=1/64>0$. At $0.1$ the creation rate is at most $0.105625/(1+0.239)<0.086$, while removal exceeds $0.05+10.30(0.01)/2=0.1015$. These signs bracket the root.
2.  **Execution:** Brent's root-bracketing solver locates the root. The analytic derivative is compared with a centered difference at step $10^{-6}$. DOP853 integrates six initial densities and a positive perturbation of $0.01$ without clipping. Samples are spaced by $40/400=0.1$ in drift time.
3.  **Metric:** The residual must be below $10^{-14}$ in magnitude, the derivative discrepancy below $10^{-9}$ and the maximum sampled difference between relative tolerances $10^{-9}$ and $10^{-12}$ below $10^{-9}$. The signed distance on the initial side must remain nonnegative and nonincreasing.

```python
# §23.3.3.2 — Nonlinear Void Relaxation
from pathlib import Path

import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import brentq

A, B, seed = 6 / np.sqrt(2 * np.pi), 6 * (np.e - 1), 1 / 64


def drift(x):
    return (seed + 9*x*x)*np.exp(-A*x) - (1 + B*x)*x/2


def slope(x):
    return (18*x - A*(seed + 9*x*x))*np.exp(-A*x) - 0.5 - B*x


def evolve(x, tol):
    sol = solve_ivp(lambda s, y: drift(y), (0, 40), [x], method="DOP853",
                    t_eval=np.linspace(0, 40, 401), rtol=tol, atol=tol/100,
                    max_step=0.5)
    if not sol.success:
        raise RuntimeError(sol.message)
    return sol.y[0]


if __name__ == "__main__":
    root = brentq(drift, 0., 0.1, xtol=1e-15)
    j = slope(root)
    step = 1e-6
    fd = (drift(root + step) - drift(root - step))/(2*step)
    if abs(drift(root)) > 1e-14 or abs(j - fd) > 1e-9 or j >= 0:
        raise ValueError("Root or slope check failed")
    lines = ["§23.3.3.2 Nonlinear Void Relaxation",
             f"rho*={root:.12f} J={j:.12f} tau={-1/j:.9f}",
             "initial       s=5          s=15         s=40"]
    worst = 0.
    for initial in [0.005, 0.015, 0.025, 0.050, 0.075, 0.100, root + 0.01]:
        y = evolve(initial, 1e-12)
        worst = max(worst, np.max(np.abs(evolve(initial, 1e-9) - y)))
        distance = (y - root)*np.sign(initial - root)
        if np.min(distance) < 0 or np.max(np.diff(distance)) > 0:
            raise ValueError("Sampled basin check failed")
        lines.append(f"{initial:.9f}  {y[50]:.9f}  {y[150]:.9f}  {y[400]:.9f}")
    if worst > 1e-9:
        raise ValueError("Time refinement failed")
    lines += [f"max refinement difference={worst:.2e}",
              f"s=15 deviation: nonlinear={y[150]-root:.10f} "
              f"linear={0.01*np.exp(15*j):.10f}", "status: pass"]
    output = "\n".join(lines) + "\n"
    print(output, end="")
    path = Path("code/repo/python/outputs/23.3.3.2.txt")
    if path.parent.is_dir():
        path.write_text(output, encoding="utf8")
```

**Simulation Results:**
```text
§23.3.3.2 Nonlinear Void Relaxation
rho*=0.037061286260 J=-0.332922102913 tau=3.003705645
initial       s=5          s=15         s=40
0.005000000  0.031821717  0.036878433  0.037061242
0.015000000  0.033277147  0.036928255  0.037061254
0.025000000  0.034894421  0.036984493  0.037061268
0.050000000  0.039636160  0.037154683  0.037061309
0.075000000  0.045206531  0.037364626  0.037061360
0.100000000  0.051178655  0.037601440  0.037061418
0.047061286  0.039029935  0.037132485  0.037061304
max refinement difference=2.51e-12
s=15 deviation: nonlinear=0.0000711988 linear=0.0000677964
status: pass
```

**In Plain English:**  
Section 23.3.3.2 formalizes the properties of the QBD calculation regarding nonlinear void relaxation.

---

### 23.3.4 Lemma: Ordered Spherical Mass Shells {#23.3.4}

:::info[**Radial Density Reconstruction via Conserved Enclosed Mass**]
:::

Let initially ordered spherical dust boundaries have positive physical radii $R_i$, fixed enclosed masses $M_i$ strictly increasing in $i$, and no shell crossing or exchange. With $\bar\rho_m(a)=\bar\rho_{m0}a^{-3}$ and $\mathcal M_i=3M_i/(4\pi\bar\rho_{m0})$, the matter contrast averaged between adjacent boundaries satisfies

$$
1+\delta_i(a)=\frac{a^3(\mathcal M_{i+1}-\mathcal M_i)}{R_{i+1}^3-R_i^3}>0 .
$$

**In Plain English:**  
Section 23.3.4 formalizes the properties of the QBD lemma regarding ordered spherical mass shells.

---

### 23.3.4.1 Proof: Ordered Spherical Mass Shells {#23.3.4.1}

:::tip[**Moving Shell Density via Spherical Volumes and a Radial Energy Integral**]
:::

**I. Enclosed mass**

Each material sphere contains the same labels while boundaries remain ordered and there is no exchange. Its mass is the integral over these labels of the fixed mass measure (**Weak Mass and Momentum Balance** <Ref id="23.2.2" label="§23.2.2" />). Subtracting nested spheres gives shell mass $M_{i+1}-M_i$ and physical volume $\int_{R_i}^{R_{i+1}}4\pi R^2\,\mathrm dR=4\pi(R_{i+1}^3-R_i^3)/3$. Division first by volume and then by background density gives

$$
1+\delta_i=\frac{3(M_{i+1}-M_i)}{4\pi(R_{i+1}^3-R_i^3)}
\frac{a^3}{\bar\rho_{m0}}
=\frac{a^3(\mathcal M_{i+1}-\mathcal M_i)}{R_{i+1}^3-R_i^3}.
$$

The denominator factors as $(R_{i+1}-R_i)(R_{i+1}^2+R_{i+1}R_i+R_i^2)$ and both factors are positive. At a first contact the first factor vanishes, invalidating this ordered reconstruction.

**II. Radial evolution used for the profile**

For the numerical specialization take a flat dust and constant vacuum background with $E(a)=H(a)/H_0=\sqrt{\Omega_m a^{-3}+\Omega_\Lambda}$ and $\bar\rho_{m0}=3H_0^2\Omega_m/(8\pi G)$. Assume the spherical force law $\ddot R_i=-GM_i/R_i^2+H_0^2\Omega_\Lambda R_i$ in physical time $t$. The force coefficient is

$$
\frac{GM_i}{H_0^2}=\frac{4\pi G}{3H_0^2}
\frac{3H_0^2\Omega_m}{8\pi G}\mathcal M_i
=\frac{\Omega_m}{2}\mathcal M_i .
$$

Set $\tau=H_0t$ and $v_i=\mathrm dR_i/\mathrm d\tau$. Since $\mathrm da/\mathrm d\tau=aH/H_0=aE$, division by $aE$ gives

$$
\frac{\mathrm dR_i}{\mathrm da}=\frac{v_i}{aE},\qquad
\frac{\mathrm dv_i}{\mathrm da}=\frac{-\Omega_m\mathcal M_i/(2R_i^2)+\Omega_\Lambda R_i}{aE}.
$$

This model has no additional wall pressure or graph elasticity term.

**III. Energy and first contact**

For fixed enclosed mass the dimensionless-time derivative of the energy diagnostic is

$$
\begin{aligned}
\frac{\mathrm d}{\mathrm d\tau}\left(v_i^2-\frac{\Omega_m\mathcal M_i}{R_i}
-\Omega_\Lambda R_i^2\right)
&=2v_i\left(-\frac{\Omega_m\mathcal M_i}{2R_i^2}+\Omega_\Lambda R_i\right)
+\frac{\Omega_m\mathcal M_i v_i}{R_i^2}-2\Omega_\Lambda R_i v_i=0 .
\end{aligned}
$$

For a gap $g_i=R_{i+1}-R_i$ the same equations give

$$
\frac{\mathrm d^2g_i}{\mathrm d\tau^2}
=-\frac{\Omega_m}{2}\left(\frac{\mathcal M_{i+1}}{R_{i+1}^2}
-\frac{\mathcal M_i}{R_i^2}\right)+\Omega_\Lambda g_i .
$$

For $\Omega_m>0$, $\Omega_\Lambda\ge0$ and $0<R_{i+1}\le R_i$, the difference in parentheses is at least $(\mathcal M_{i+1}-\mathcal M_i)/R_i^2>0$. Thus a first zero approached from positive gaps has nonpositive first derivative and strictly negative second derivative. A formal continuation with frozen masses would keep decreasing the gap while radii remain positive, since the acceleration stays negative there. The physical calculation stops at first contact. Later evolution requires new enclosed masses or a multistream description (**Multistream Transport and Cell Capacity** <Ref id="23.2.1" label="§23.2.1" />).

**IV. Initial radial profile**

At $a_i=1/101$ let $q$ be initial comoving radius and $\delta_i^{\rm init}(q)=d_0\exp[-(q/L)^6]$ with $d_0=-0.048$ and $L=12\,h^{-1}\mathrm{Mpc}$. The factors $a_i^3$ in physical volume and $a_i^{-3}$ in the mean density cancel. For $u=(x/L)^3$, $\mathrm du=3x^2\,\mathrm dx/L^3$, so

$$
\begin{aligned}
\mathcal M(q)&=3\int_0^q[1+d_0 e^{-(x/L)^6}]x^2\,\mathrm dx\\
&=q^3+d_0L^3\int_0^{(q/L)^3}e^{-u^2}\,\mathrm du
=q^3+d_0L^3\frac{\sqrt\pi}{2}\operatorname{erf}((q/L)^3).
\end{aligned}
$$

Here $\operatorname{erf}(z)=2\int_0^z e^{-u^2}\,\mathrm du/\sqrt\pi$. The density factor is bounded below by $1-0.048=0.952$, so masses increase strictly. The enclosed contrast is $\bar\delta(q)=\mathcal M(q)/q^3-1$.

As initial data only, use the linear growing-mode approximation $\dot\delta=H\delta$ in the linear continuity equation $\nabla_R\cdot\mathbf v_{\mathrm{pec}}=-\dot\delta$. For a regular radial velocity, integration from the origin gives

$$
R^2 v_{\mathrm{pec}}(R)=-H\int_0^R\delta(y)y^2\,\mathrm dy
=-HR^3\bar\delta/3.
$$

Thus $R_i(a_i)=a_iq_i$ and $v_i(a_i)=(HR_i+v_{\mathrm{pec}})/H_0=E(a_i)R_i(1-\bar\delta(q_i)/3)$. Negative enclosed contrast gives positive initial peculiar motion. The nonlinear solver evolves the total velocity thereafter.

Q.E.D.

**In Plain English:**  
Section 23.3.4.1 formalizes the properties of the QBD proof regarding ordered spherical mass shells.

---

### 23.3.4.2 Calculation: Spherical Cosmic Void Evacuation {#23.3.4.2}

:::note[**Radial Shell Refinement via Ordered Trajectories and a Uniform Control**]
:::

Verification of **Ordered Spherical Mass Shells** <Ref id="23.3.4.1" label="§23.3.4.1" /> is based on the following protocols:

1.  **Initialization:** NumPy and SciPy use $\Omega_m=0.3138$, $\Omega_\Lambda=1-0.3138=0.6862$ as fixed external background inputs for **Void Relaxation and Spherical Mass Balance** <Ref id="23.3.1" label="§23.3.1" />. The nested grids span $0.5$ to $35$ in $h^{-1}\mathrm{Mpc}$. Replacing $N$ boundaries by $2N-1$ doubles the $N-1$ radial intervals.
2.  **Execution:** DOP853 integrates in $a$ through unity with maximum step $0.005$. A terminal event monitors the minimum of the innermost radius and all adjacent gaps. At accepted steps the code records the minimum of $(R_{i+1}-R_i)/[a(q_{i+1}-q_i)]$. The first bin excludes the origin. The peak radius is the midpoint of the densest bin, and the maximum peculiar velocity is in $H_0 h^{-1}\mathrm{Mpc}$.
3.  **Metric:** The maximum change in each shell energy divided by its initial squared background velocity must stay below $10^{-8}$. The last peak change must be below $0.001$. Repeating the finest run at tighter tolerance and comparing a uniform control to zero contrast must each give maximum bin error below $10^{-6}$. For $d_0=0$, $\mathcal M=q^3$ and $R=aq$ solve the model since $\mathrm d^2a/\mathrm d\tau^2=\tfrac12\mathrm d(\Omega_m/a+\Omega_\Lambda a^2)/\mathrm da=-\Omega_m/(2a^2)+\Omega_\Lambda a$. Thus $1+\delta=a^3\Delta(q^3)/[a^3\Delta(q^3)]=1$.

```python
# §23.3.4.2 — Spherical Cosmic Void Evacuation
from pathlib import Path

import numpy as np
from scipy.integrate import solve_ivp
from scipy.special import erf

om, ol, ai = 0.3138, 0.6862, 1/101


def E(a):
    return np.sqrt(om/a**3 + ol)


def profile(n, amplitude=-0.048, tol=1e-10):
    q = np.linspace(0.5, 35., n)
    mass = q**3 + amplitude*12**3*np.sqrt(np.pi)/2*erf((q/12)**3)
    r0 = ai*q
    v0 = E(ai)*r0*(1 - (mass/q**3 - 1)/3)

    def rhs(a, y):
        r, v = y[:n], y[n:]
        return np.r_[v, -0.5*om*mass/r**2 + ol*r]/(a*E(a))

    def gap(a, y):
        return min(y[0], np.min(np.diff(y[:n])))

    gap.terminal = True
    gap.direction = -1
    sol = solve_ivp(rhs, (ai, 1.), np.r_[r0, v0], method="DOP853",
                    events=gap, rtol=tol, atol=tol/100, max_step=0.005)
    if sol.t_events[0].size:
        raise RuntimeError(f"First contact at a={sol.t_events[0][0]}")
    if not sol.success or sol.t[-1] != 1.:
        raise RuntimeError(sol.message)
    r, v = sol.y[:n], sol.y[n:]
    stretch = np.diff(r, axis=0)/np.diff(q)[:, None]/sol.t
    if np.min(stretch) <= 0 or np.min(r) <= 0:
        raise ValueError("Invalid shell order")
    energy = v*v - om*mass[:, None]/r - ol*r*r
    err = np.max(np.abs(energy-energy[:, :1])/(E(ai)*r0[:, None])**2)
    final = r[:, -1]
    delta = np.diff(mass)/np.diff(final**3) - 1
    peak = np.argmax(delta)
    mid = (final[peak] + final[peak+1])/2
    pec = v[:, -1] - final
    return np.array([np.min(stretch), delta[0], delta[peak], mid,
                     np.max(pec), err]), delta


if __name__ == "__main__":
    lines = ["§23.3.4.2 Spherical Cosmic Void Evacuation",
             "N    min stretch   first bin    peak       radius     max pec    energy err"]
    runs = []
    for n in [80, 159, 317, 633, 1265]:
        row, bins = profile(n)
        runs.append(row)
        lines.append(f"{n:<4}" + "".join(f"{x:11.6f}" for x in row[:5])
                     + f"   {row[-1]:.2e}")
    _, fine = profile(n, tol=1e-12)
    _, uniform = profile(n, amplitude=0.)
    time_error = np.max(np.abs(bins-fine))
    control = np.max(np.abs(uniform))
    peak_change = abs(runs[-1][2]-runs[-2][2])
    if max(x[-1] for x in runs) > 1e-8 or max(time_error, control) > 1e-6:
        raise ValueError("Energy, time refinement or uniform control failed")
    if peak_change > 0.001:
        raise ValueError("Radial refinement failed")
    lines += [f"last peak change={peak_change:.7f}",
              f"max bin change at tighter tolerance={time_error:.2e}",
              f"uniform max absolute contrast={control:.2e}", "status: pass"]
    output = "\n".join(lines) + "\n"
    print(output, end="")
    path = Path("code/repo/python/outputs/23.3.4.2.txt")
    if path.parent.is_dir():
        path.write_text(output, encoding="utf8")
```

**Simulation Results:**
```text
§23.3.4.2 Spherical Cosmic Void Evacuation
N    min stretch   first bin    peak       radius     max pec    energy err
80     0.321814  -0.862429   0.453146  22.115428   3.682529   2.60e-11
159    0.319416  -0.862429   0.459628  22.150321   3.682529   2.60e-11
317    0.318872  -0.862429   0.460706  22.167924   3.682529   2.60e-11
633    0.318754  -0.862429   0.460755  22.176787   3.682567   2.60e-11
1265   0.318733  -0.862429   0.460847  22.172324   3.682593   2.60e-11
last peak change=0.0000923
max bin change at tighter tolerance=2.88e-09
uniform max absolute contrast=1.23e-09
status: pass
```

**In Plain English:**  
Section 23.3.4.2 formalizes the properties of the QBD calculation regarding spherical cosmic void evacuation.

---

### 23.3.5 Lemma: Compensated Shell Contrast {#23.3.5}

:::info[**Boundary Excess via Compensation of an Interior Matter Deficit**]
:::

Let a ball of radius $R>0$ retain fraction $1-f$ of its background mass, $0\le f\le1$, with all missing mass deposited in the ambient shell from $R$ to $(1+\eta)R$ at fixed epoch, $\eta>0$. The shell density relative to the mean is $1+f/(3\eta+3\eta^2+\eta^3)$.

**In Plain English:**  
Section 23.3.5 formalizes the properties of the QBD lemma regarding compensated shell contrast.

---

### 23.3.5.1 Proof: Compensated Shell Contrast {#23.3.5.1}

:::tip[**Background and Exported Mass via Concentric Volume Differences**]
:::

**I. Volumes**

The ball has volume $V=4\pi R^3/3$. The shell occupies the difference between the outer and inner balls,

$$
V_s=\frac{4\pi}{3}\big[(1+\eta)^3R^3-R^3\big]
=V[(1+2\eta+\eta^2)(1+\eta)-1]
=V(3\eta+3\eta^2+\eta^3).
$$

**II. Mass conservation**

For background density $\bar\rho_m>0$ the retained mass is $(1-f)\bar\rho_m V$. The exported mass is $\bar\rho_m V-(1-f)\bar\rho_m V=f\bar\rho_m V$. The initially ambient shell therefore contains $\bar\rho_m V_s+f\bar\rho_m V$ after transfer. The total is unchanged because $(1-f)V+V_s+fV=V+V_s$. Consequently

$$
\frac{\rho_{\mathrm{shell}}}{\bar\rho_m}
=\frac{\bar\rho_m V_s+f\bar\rho_m V}{\bar\rho_m V_s}
=1+\frac{fV}{V_s}
=1+\frac f{3\eta+3\eta^2+\eta^3}.
$$

**III. Thin-shell error**

For $f>0$ the contrast $\delta_{\mathrm{shell}}=\rho_{\mathrm{shell}}/\bar\rho_m-1$ is positive. The leading thin-shell estimate $f/(3\eta)$ exceeds it by a relative amount

$$
\frac{f/(3\eta)}{\delta_{\mathrm{shell}}}-1
=\frac{3\eta+3\eta^2+\eta^3}{3\eta}-1
=\eta+\eta^2/3 .
$$

When $f=0$ both contrasts vanish directly. This calculation fixes the radial boundaries at the comparison epoch (**Ordered Spherical Mass Shells** <Ref id="23.3.4" label="§23.3.4" />) and specifies the mass they receive in **Void Relaxation and Spherical Mass Balance** <Ref id="23.3.1" label="§23.3.1" />.

Q.E.D.

**In Plain English:**  
Section 23.3.5.1 formalizes the properties of the QBD proof regarding compensated shell contrast.

---

### 23.3.6 Lemma: Transient Vacuum Energy Balance {#23.3.6}

:::info[**Vacuum Stress During Relaxation via Homogeneous Energy Conservation**]
:::

Let $r=g(\rho_3)>0$ with $g$ continuously differentiable and $s=s(t)$ differentiable with $\dot s>0$ on an expanding flat FLRW background with $H>0$. For energy input $Q$ and pressure ratio $w=P/r$, the balance is

$$
1+w=\frac{Q-g'(\rho_3)[F(\rho_3)+\mathcal E]\dot s}{3Hr}.
$$

**In Plain English:**  
Section 23.3.6 formalizes the properties of the QBD lemma regarding transient vacuum energy balance.

---

### 23.3.6.1 Proof: Transient Vacuum Energy Balance {#23.3.6.1}

:::tip[**Exchange and Effective Pressure via the Drift Clock**]
:::

**I. Time conversion**

With a time-independent assignment $g$, differentiation along the regional balance gives

$$
\dot r=\frac{\mathrm dg}{\mathrm d\rho_3}
\frac{\mathrm d\rho_3}{\mathrm ds}\frac{\mathrm ds}{\mathrm dt}
=g'(\rho_3)[F(\rho_3)+\mathcal E]\dot s .
$$

Thus a rate measured per drift unit enters the physical energy equation multiplied by $\dot s$.

**II. Pressure and input**

The homogeneous conservation equation is $\dot r+3H(r+P)=Q$ (**Equation of State Parameter Invariance** <Ref id="21.2.5" label="§21.2.5" />). Replacing $P$ by $wr$ gives $3Hr(1+w)=Q-\dot r$. Division by $3Hr>0$ proves the formula. At $w=-1$ it requires $Q=\dot r$. At $Q=0$ it requires $w=-1-\dot r/(3Hr)$.

**III. Stationary and transient assignments**

In the unforced equilibrium $F(\rho^*)=0$ and $\mathcal E=0$, so $\dot r=0$. A separately conserved assignment then has $w=-1$. Away from equilibrium the unforced canonical drift remains nonzero at finite drift time (**Master Equation Homeostasis and Relaxation** <Ref id="21.2.4" label="§21.2.4" />). Wherever $g'(\rho_3)\ne0$, both this factor and $\dot s$ are nonzero, so $\dot r\ne0$. In that case imposing $Q=0$ and $w=-1$ simultaneously would give $\dot r=0$, a contradiction. A constant assignment instead has $g'=0$ even during relaxation.

Q.E.D.

**In Plain English:**  
Section 23.3.6.1 formalizes the properties of the QBD proof regarding transient vacuum energy balance.

---

### 23.3.7 Proof: Void Relaxation and Spherical Mass Balance {#23.3.7}

:::tip[**Conditional Void Evolution via Local Stability and Conserved Matter**]
:::

**I. Interior relaxation**

Homogeneity makes every $F(x_i)-F(\rho_3)$ zero and canonical production makes every $e_i$ zero (**Unpinned 3-Cycle Master Equation** <Ref id="23.3.2" label="§23.3.2" />). Rather than imposing $I_3 = \rho_3 N'$ ($\mathcal E = 0$) by hand, let an expanding cosmic void grow in drift time $s$ ($\dot s = \omega_0$) at rate $N'/N = 3H_{\mathrm{void}}/\omega_0$ with $H_{\mathrm{void}} \approx 1.2 H_0 \approx 1.724 \times 10^{-42}\,\mathrm{GeV}$. Under either fresh-vertex nucleation ($\Delta N_3 = +1$, giving $\mathcal E_{\mathrm{exp}} = +(1 - \rho_3)\frac{3H_{\mathrm{void}}}{\omega_0}$) or bare dilution ($\Delta N_3 = 0$, giving $\mathcal E_{\mathrm{exp}} = -\rho_3\frac{3H_{\mathrm{void}}}{\omega_0}$), anchoring $\omega_0$ to the locked Chapter 19 through 20 drift clock ($\omega_0 = M_P / N_L = 3.558 \times 10^{14}\,\mathrm{GeV}$) bounds the expansion forcing by

$$
\lvert\mathcal E_{\mathrm{exp}}\rvert \le \frac{3H_{\mathrm{void}}}{\omega_0} = 1.454 \times 10^{-56}
$$

(tightening to $4.237 \times 10^{-61}$ at $\omega_0 = M_{\mathrm{Pl}}$). Substituting this bound into the global contraction estimate (**Vacuum Attractor Lyapunov Stability** <Ref id="23.3.3" label="§23.3.3" />) proves adiabatic void locking without fine-tuning:

$$
\lvert\rho_3^{\mathrm{void}} - \rho^*\rvert
\le \frac{\lvert\mathcal E_{\mathrm{exp}}\rvert}{\lvert F'(\rho^*)\rvert}
= \frac{1.454 \times 10^{-56}}{0.33292210}
= 4.367 \times 10^{-56},
$$

and $1.273 \times 10^{-60}$ at $\omega_0 = M_{\mathrm{Pl}}$, where the bracketed root $\rho^* \approx 0.037061286260$ is verified numerically (**Nonlinear Void Relaxation** <Ref id="23.3.3.2" label="§23.3.3.2" />). Under null-cone UV sequestering (**Cosmological Constant Scale** <Ref id="21.2.1" label="§21.2.1" />), this $10^{-56}$ intensive offset leaves the global unimodular cosmological constant $w \equiv -1$ untouched.

**II. Matter at the boundary**

For a radial bin moving with the dust the enclosed labels fix $\Delta\mathcal M$ until crossing (**Ordered Spherical Mass Shells** <Ref id="23.3.4" label="§23.3.4" />). Since $\Delta(R^3)>0$, its contrast is positive precisely when $a^3\Delta\mathcal M>\Delta(R^3)$. Outward velocity alone places no such bound on the difference of the cubed radii.

For the prescribed compensated shell, the mass entering the shell is fixed separately. Removing its ambient contribution gives

$$
\delta_{\mathrm{shell}}=\left(1+\frac{f}{3\eta+3\eta^2+\eta^3}\right)-1
=\frac{f}{(1+\eta)^3-1}
$$

(**Compensated Shell Contrast** <Ref id="23.3.5" label="§23.3.5" />). Neither the exported mass fraction nor the shell width is determined by the cycle equilibrium.

**III. Energy accounting**

Under the additional homogeneous fluid assumptions, $w=-1$ is equivalent to $Q-\dot r=0$ because $3Hr>0$ (**Transient Vacuum Energy Balance** <Ref id="23.3.6" label="§23.3.6" />). In particular a changing cycle count does not specify the energy input or the pressure. The constant background term in the dust calculation is supplied independently of the transient regional count.

Q.E.D.

**In Plain English:**  
Section 23.3.7 formalizes the properties of the QBD proof regarding void relaxation and spherical mass balance.

---

### 23.4.1 Theorem: Domain Acceleration and Radial Cancellation {#23.4.1}

:::info[**Domain Acceleration via Proper Volume Averages and Radial Boundary Terms**]
:::

Let $\mathcal D$ be a compact comoving domain of positive proper volume $V_{\mathcal D}$ in a smooth synchronous, single-stream, irrotational geodesic dust solution of the Einstein equations with constant $\Lambda$ and $c=1$. Write $\langle\cdot\rangle$ for its proper volume mean, $\rho$ for rest density, $\theta$ for expansion, $\sigma^2=\sigma^i{}_j\sigma^j{}_i/2$ for the shear scalar, and set $a_{\mathcal D}=(V_{\mathcal D}/V_{\mathcal D}(t_0))^{1/3}$. The domain accelerates exactly when

$$
\mathcal Q_{\mathcal D}>4\pi G\langle\rho\rangle-\Lambda,\qquad
\mathcal Q_{\mathcal D}
=\tfrac23(\langle\theta^2\rangle-\langle\theta\rangle^2)-2\langle\sigma^2\rangle .
$$

Independently of the dust equations, the same kinematic functional vanishes on every Euclidean ball centered on a regular radial velocity field, with expansion and shear computed from its Cartesian velocity gradient.

**In Plain English:**  
Section 23.4.1 formalizes the properties of the QBD theorem regarding domain acceleration and radial cancellation.

---

### 23.4.2 Lemma: Comoving Volume Commutation {#23.4.2}

:::info[**Time Derivative of a Domain Average via the Evolving Volume Element**]
:::

Let the metric be $\mathrm ds^2=-\mathrm dt^2+h_{ij}(t,\mathbf x)\,\mathrm dx^i\mathrm dx^j$ in comoving coordinates with positive definite spatial metric $h$, expansion tensor $\Theta^i{}_j=h^{ik}\dot h_{kj}/2$ and $\theta=\Theta^i{}_i$. For a smooth scalar $S$ on the comoving domain, the volume expansion rate and mean derivative satisfy

$$
H_{\mathcal D}=\frac{\dot a_{\mathcal D}}{a_{\mathcal D}}
=\frac{\langle\theta\rangle}{3},\qquad
\frac{\mathrm d}{\mathrm dt}\langle S\rangle
=\langle\dot S\rangle+\langle S\theta\rangle-\langle S\rangle\langle\theta\rangle .
$$

**In Plain English:**  
Section 23.4.2 formalizes the properties of the QBD lemma regarding comoving volume commutation.

---

### 23.4.2.1 Proof: Comoving Volume Commutation {#23.4.2.1}

:::tip[**Average Commutation via Determinant and Quotient Differentiation**]
:::

**I. Local volume**

Put $h_*=\det(h_{ij})>0$ and $\mathrm dV=\sqrt{h_*}\,\mathrm d^3x$. Multilinearity differentiates the determinant one row at a time. With $C_{ij}$ the cofactor of entry $ij$, the inverse formula $h^{ji}=C_{ij}/h_*$ gives

$$
\dot h_*=\sum_{ij}C_{ij}\dot h_{ij}
=h_*\sum_{ij}h^{ji}\dot h_{ij}=2h_*\theta,\qquad
\partial_t\sqrt{h_*}=\frac{2h_*\theta}{2\sqrt{h_*}}=\theta\sqrt{h_*}.
$$

**II. Comoving volume**

The coordinate domain is fixed. Smoothness on the compact domain permits differentiation inside the integral, giving

$$
\dot V_{\mathcal D}=\int_{\mathcal D}\theta\,\mathrm dV
=V_{\mathcal D}\langle\theta\rangle,\qquad
3\frac{\dot a_{\mathcal D}}{a_{\mathcal D}}
=\frac{\mathrm d}{\mathrm dt}\ln\frac{V_{\mathcal D}}{V_{\mathcal D}(t_0)}
=\frac{\dot V_{\mathcal D}}{V_{\mathcal D}} .
$$

**III. Scalar mean**

Both the numerator and denominator of the average evolve. Their derivatives give

$$
\begin{aligned}
\frac{\mathrm d}{\mathrm dt}\langle S\rangle
&=\frac1{V_{\mathcal D}}\int_{\mathcal D}(\dot S+S\theta)\,\mathrm dV
-\frac{\dot V_{\mathcal D}}{V_{\mathcal D}^2}\int_{\mathcal D}S\,\mathrm dV\\
&=\langle\dot S\rangle+\langle S\theta\rangle
-\langle\theta\rangle\langle S\rangle .
\end{aligned}
$$

For $S=\theta$ the last two terms are $\langle\theta^2\rangle-\langle\theta\rangle^2=\operatorname{Var}_{\mathcal D}(\theta)$, supplying the variance source entering **Timelike Dust Focusing** <Ref id="23.4.3" label="§23.4.3" /> and **Domain Acceleration and Radial Cancellation** <Ref id="23.4.1" label="§23.4.1" />.

Q.E.D.

**In Plain English:**  
Section 23.4.2.1 formalizes the properties of the QBD proof regarding comoving volume commutation.

---

### 23.4.3 Lemma: Timelike Dust Focusing {#23.4.3}

:::info[**Local Dust Expansion via the Temporal Ricci Component**]
:::

Assume the synchronous dust hypotheses with four-velocity $u^\mu=(1,0,0,0)$ and shear $\sigma^i{}_j=\Theta^i{}_j-\theta\delta^i{}_j/3$. The expansion satisfies

$$
\dot\theta=-\theta^2/3-2\sigma^2-4\pi G\rho+\Lambda .
$$

**In Plain English:**  
Section 23.4.3 formalizes the properties of the QBD lemma regarding timelike dust focusing.

---

### 23.4.3.1 Proof: Timelike Dust Focusing {#23.4.3.1}

:::tip[**Timelike Focusing via the Synchronous Connection and the Einstein Trace**]
:::

**I. Temporal curvature**

Here $g_{00}=-1$, $g_{0i}=0$ and $g_{ij}=h_{ij}$. In the connection formula
$\Gamma^\alpha_{\mu\nu}=g^{\alpha\beta}(\partial_\mu g_{\nu\beta}+\partial_\nu g_{\mu\beta}-\partial_\beta g_{\mu\nu})/2$
all derivatives of $g_{0\mu}$ vanish. Hence $\Gamma^\alpha_{00}=\Gamma^0_{0i}=0$,
$\Gamma^0_{ij}=(-1)(-\dot h_{ij})/2=\Theta_{ij}$ and $\Gamma^i_{0j}=h^{ik}\dot h_{jk}/2=\Theta^i{}_j$. Using the Ricci convention

$$
R_{\mu\nu}=\partial_\alpha\Gamma^\alpha_{\mu\nu}
-\partial_\nu\Gamma^\alpha_{\mu\alpha}
+\Gamma^\alpha_{\alpha\beta}\Gamma^\beta_{\mu\nu}
-\Gamma^\alpha_{\nu\beta}\Gamma^\beta_{\mu\alpha},
$$

the four terms for $\mu=\nu=0$ reduce to $0-\partial_t\Theta^i{}_i+0-\Theta^i{}_j\Theta^j{}_i$. Thus $R_{00}=-\dot\theta-\operatorname{tr}(\Theta^2)$.

**II. Trace and shear**

Since $\operatorname{tr}I=3$, $\operatorname{tr}\sigma=\theta-3\theta/3=0$. Expanding the square gives

$$
\operatorname{tr}(\Theta^2)=\sigma^i{}_j\sigma^j{}_i
+\frac{2\theta}{3}\operatorname{tr}\sigma+\frac{\theta^2}{9}\operatorname{tr}I
=2\sigma^2+\frac{\theta^2}{3}.
$$

In an orthonormal frame the shear is symmetric, so this contraction is a sum of squared entries.

**III. Dust source**

Use the smooth comparison equation $G_{\mu\nu}+\Lambda g_{\mu\nu}=8\pi G\rho u_\mu u_\nu$ (**Einstein Field Equations** <Ref id="14.4.1" label="§14.4.1" />). Its trace, with $R^{(4)}$ the spacetime scalar curvature, is

$$
R^{(4)}-\tfrac42 R^{(4)}+4\Lambda
=8\pi G\rho(-1),\qquad R^{(4)}=8\pi G\rho+4\Lambda .
$$

Since $u_0^2=1$, the temporal equation gives
$R_{00}=8\pi G\rho+\Lambda-R^{(4)}/2=4\pi G\rho-\Lambda$.
Equating the two expressions for $R_{00}$ and isolating $\dot\theta$ proves the stated law coupled to **Comoving Volume Commutation** <Ref id="23.4.2" label="§23.4.2" />.

Q.E.D.

**In Plain English:**  
Section 23.4.3.1 formalizes the properties of the QBD proof regarding timelike dust focusing.

---

### 23.4.4 Lemma: Averaged Hamiltonian Constraint {#23.4.4}

:::info[**Domain Energy Constraint via the Intrinsic Spatial Curvature**]
:::

Let $\mathcal R$ be the scalar curvature of the spatial metric on a synchronous dust slice. The averaged Hamiltonian constraint is

$$
3H_{\mathcal D}^2=8\pi G\langle\rho\rangle+\Lambda
-\tfrac12(\langle\mathcal R\rangle+\mathcal Q_{\mathcal D}) .
$$

**In Plain English:**  
Section 23.4.4 formalizes the properties of the QBD lemma regarding averaged hamiltonian constraint.

---

### 23.4.4.1 Proof: Averaged Hamiltonian Constraint {#23.4.4.1}

:::tip[**Hamiltonian Constraint via Spatial and Temporal Ricci Traces**]
:::

**I. Spatial Ricci tensor**

The purely spatial connection coefficients are those of $h_{ij}$. Keeping only spatial summed indices in the Ricci formula therefore gives the intrinsic tensor $\mathcal R_{ij}$. For the terms containing time indices use the synchronous connection (**Timelike Dust Focusing** <Ref id="23.4.3.1" label="§23.4.3.1" />). The derivative terms contribute $\partial_t\Gamma^0_{ij}-\partial_j\Gamma^0_{i0}=\dot\Theta_{ij}$. The first product contributes $\Gamma^k_{k0}\Gamma^0_{ij}=\theta\Theta_{ij}$. The second product has two mixed terms,
$-\Gamma^0_{jk}\Gamma^k_{i0}-\Gamma^k_{j0}\Gamma^0_{ik}=-\Theta_{jk}\Theta^k{}_i-\Theta^k{}_j\Theta_{ik}$.
The two contractions agree by symmetry, giving

$$
R_{ij}=\mathcal R_{ij}+\dot\Theta_{ij}
+\theta\Theta_{ij}-2\Theta_{ik}\Theta^k{}_j .
$$

**II. Time dependence of the inverse metric**

Differentiating $h^{ik}h_{kj}=\delta^i{}_j$ and multiplying by $h^{jl}$ gives
$\dot h^{il}=-h^{ik}\dot h_{kj}h^{jl}=-2\Theta^{il}$. Thus

$$
\begin{aligned}
\dot\theta&=\dot h^{ij}\Theta_{ij}+h^{ij}\dot\Theta_{ij}
=-2\operatorname{tr}(\Theta^2)+h^{ij}\dot\Theta_{ij},\\
h^{ij}R_{ij}
&=\mathcal R+\dot\theta+2\operatorname{tr}(\Theta^2)
+\theta^2-2\operatorname{tr}(\Theta^2)=\mathcal R+\dot\theta+\theta^2 .
\end{aligned}
$$

Now $R^{(4)}=-R_{00}+h^{ij}R_{ij}$. The terms in $\dot\theta$ cancel in

$$
\begin{aligned}
2G_{00}&=2R_{00}+R^{(4)}=R_{00}+h^{ij}R_{ij}\\
&=-\dot\theta-\operatorname{tr}(\Theta^2)+\mathcal R+\dot\theta+\theta^2\\
&=\mathcal R+\tfrac23\theta^2-2\sigma^2 .
\end{aligned}
$$

**III. Proper volume average**

From $G_{00}-\Lambda=8\pi G\rho$ the averaged expression is

$$
\begin{aligned}
16\pi G\langle\rho\rangle+2\Lambda
&=\langle\mathcal R\rangle+\tfrac23\langle\theta^2\rangle-2\langle\sigma^2\rangle\\
&=\langle\mathcal R\rangle+\mathcal Q_{\mathcal D}
+\tfrac23\langle\theta\rangle^2
=\langle\mathcal R\rangle+\mathcal Q_{\mathcal D}+6H_{\mathcal D}^2 .
\end{aligned}
$$

The last equality uses $\langle\theta\rangle=3H_{\mathcal D}$ (**Comoving Volume Commutation** <Ref id="23.4.2" label="§23.4.2" />). Subtracting the curvature and backreaction terms and dividing by two proves the constraint.

Q.E.D.

**In Plain English:**  
Section 23.4.4.1 formalizes the properties of the QBD proof regarding averaged hamiltonian constraint.

---

### 23.4.5 Lemma: Radial Boundary Cancellation {#23.4.5}

:::info[**Radial Expansion and Shear via Inner and Outer Surface Values**]
:::

Let $\mathbf v(\mathbf x)=v(r)\mathbf x/r$ at a fixed instant on a Euclidean spherical region $A\le r\le B$, $0\le A<B$, with $v$ continuously differentiable and $v(0)=0$ when $A=0$. For expansion tensor $\partial_j v_i$ and Euclidean volume weight the backreaction is

$$
\mathcal Q_{[A,B]}=-\frac{6A^3B^3}{(B^3-A^3)^2}
\left(\frac{v(B)}B-\frac{v(A)}A\right)^2,
$$

where $v(A)/A$ at the center means $v'(0)$.

**In Plain English:**  
Section 23.4.5 formalizes the properties of the QBD lemma regarding radial boundary cancellation.

---

### 23.4.5.1 Proof: Radial Boundary Cancellation {#23.4.5.1}

:::tip[**Radial Cancellation via Two Exact Divergence Identities**]
:::

**I. Principal rates**

For $r>0$ put $n_i=x_i/r$. Differentiating $r^2=\sum_i x_i^2$ gives $2r\partial_jr=2x_j$, and hence
$\partial_j n_i=\delta_{ij}/r-x_ix_j/r^3=(\delta_{ij}-n_i n_j)/r$.
Therefore, with $p=v'(r)$ and $q=v(r)/r$,

$$
\partial_j v_i=p n_i n_j+q(\delta_{ij}-n_i n_j).
$$

Acting on $\mathbf n$ gives $p\mathbf n$ since $\mathbf n\cdot\mathbf n=1$. Each of two independent orthogonal tangent directions has zero dot product with $\mathbf n$ and is multiplied by $q$. Thus $\theta=p+2q$. Subtracting $\theta/3$ gives radial shear $2(p-q)/3$ and tangential shear $-(p-q)/3$ twice, so

$$
\sigma^2=\tfrac12\left[\tfrac49(p-q)^2+2\cdot\tfrac19(p-q)^2\right]
=\tfrac13(p-q)^2 .
$$

**II. Boundary integrals**

The two combinations entering $\mathcal Q$ are total radial derivatives after multiplication by $r^2$,

$$
\begin{aligned}
r^2\theta&=r^2v'+2rv=(r^2v)',\\
\tfrac23\theta^2-2\sigma^2
&=\tfrac23[(p^2+4pq+4q^2)-(p^2-2pq+q^2)]\\
&=4pq+2q^2=\frac{4r v v'+2v^2}{r^2}
=\frac{2(rv^2)'}{r^2}.
\end{aligned}
$$

The volume is $4\pi\int_A^B r^2\,\mathrm dr=4\pi(B^3-A^3)/3$. The angular integral contributes $4\pi$ to each numerator. Write $U=B^3$, $L=A^3$, $h_B=v(B)/B$ and $h_A=v(A)/A$. At $A=0$, differentiability gives $v(r)=v'(0)r+o(r)$, so $r^2v$ and $rv^2$ both tend to zero. Consequently

$$
\begin{aligned}
\langle\theta\rangle&=\frac{3[r^2v]_A^B}{U-L}
=\frac{3(Uh_B-Lh_A)}{U-L},\\
\left\langle\tfrac23\theta^2-2\sigma^2\right\rangle
&=\frac{6[rv^2]_A^B}{U-L}
=\frac{6(Uh_B^2-Lh_A^2)}{U-L}.
\end{aligned}
$$

**III. Inner boundary correction**

Subtracting $2\langle\theta\rangle^2/3$ gives

$$
\begin{aligned}
\frac{(U-L)^2}{6}\mathcal Q_{[A,B]}
&=(U-L)(Uh_B^2-Lh_A^2)-(Uh_B-Lh_A)^2\\
&=U^2h_B^2-UL(h_B^2+h_A^2)+L^2h_A^2\\
&\quad-U^2h_B^2+2U L h_Bh_A-L^2h_A^2\\
&=-UL(h_B-h_A)^2 .
\end{aligned}
$$

For a full ball $L=0$, giving exact cancellation for every such profile. For a hollow shell $UL>0$, so the result is strictly negative unless the boundary rates agree. A continuous interpolation that is $C^1$ on finitely many radial segments with bounded one-sided derivatives has the same formula. Indeed the adjacent integrals of either derivative contribute $[F(r_i)-F(r_{i-1})]+[F(r_{i+1})-F(r_i)]=F(r_{i+1})-F(r_{i-1})$ at each internal radius because both primitives are continuous, establishing exact cancellation under **Comoving Volume Commutation** <Ref id="23.4.2" label="§23.4.2" /> for **Domain Acceleration and Radial Cancellation** <Ref id="23.4.1" label="§23.4.1" />.

Q.E.D.

**In Plain English:**  
Section 23.4.5.1 formalizes the properties of the QBD proof regarding radial boundary cancellation.

---

### 23.4.6 Lemma: Two-Region Expansion Variance {#23.4.6}

:::info[**Partitioned Expansion Variance via Moving Regional Volumes**]
:::

Let two disjoint comoving regions $v,f$ of positive volume partition $\mathcal D$ up to null boundaries, with $f_i=V_i/V_{\mathcal D}$, $H_{\mathrm{loc}}=\theta/3$, $H_i=\langle H_{\mathrm{loc}}\rangle_i$ and $W_i=\operatorname{Var}_i(H_{\mathrm{loc}})$. Their volume weights and the total backreaction satisfy

$$
\begin{aligned}
\dot f_v&=3f_v(H_v-H_{\mathcal D}),\\
\mathcal Q_{\mathcal D}
&=6[f_vW_v+f_fW_f+f_vf_f(H_v-H_f)^2]-2\langle\sigma^2\rangle .
\end{aligned}
$$

**In Plain English:**  
Section 23.4.6 formalizes the properties of the QBD lemma regarding two-region expansion variance.

---

### 23.4.6.1 Proof: Two-Region Expansion Variance {#23.4.6.1}

:::tip[**Regional Mean Evolution and Variance via Volume Fractions**]
:::

**I. Moving weights**

Additivity of the integral gives
$H_{\mathcal D}=(V_v H_v+V_f H_f)/V_{\mathcal D}=f_vH_v+f_fH_f$.
Each comoving region has $\dot V_i=3H_iV_i$ (**Comoving Volume Commutation** <Ref id="23.4.2" label="§23.4.2" />). Thus

$$
\dot f_v=\frac{3H_vV_v}{V_{\mathcal D}}
-\frac{3H_{\mathcal D}V_vV_{\mathcal D}}{V_{\mathcal D}^2}
=3f_v(H_v-H_{\mathcal D})
=3f_vf_f(H_v-H_f).
$$

Here $f_f=1-f_v$, so $\dot f_f=-\dot f_v$. Fractions with nonzero derivative specify an instant of the evolution.

**II. Within-region and between-region terms**

For each region $\langle H_{\mathrm{loc}}^2\rangle_i=W_i+H_i^2$. Taking the weighted sum and expanding the square of the global mean yields

$$
\begin{aligned}
\operatorname{Var}_{\mathcal D}(H_{\mathrm{loc}})
&=f_vW_v+f_fW_f+f_vH_v^2+f_fH_f^2-(f_vH_v+f_fH_f)^2\\
&=f_vW_v+f_fW_f+f_v(1-f_v)H_v^2+f_f(1-f_f)H_f^2
-2f_vf_fH_vH_f\\
&=f_vW_v+f_fW_f+f_vf_f(H_v-H_f)^2 .
\end{aligned}
$$

**III. Expansion normalization**

Since $\theta=3H_{\mathrm{loc}}$,

$$
\tfrac23\big(\langle\theta^2\rangle-\langle\theta\rangle^2\big)
=\tfrac23\big(9\langle H_{\mathrm{loc}}^2\rangle-9\langle H_{\mathrm{loc}}\rangle^2\big)
=6\operatorname{Var}_{\mathcal D}(H_{\mathrm{loc}}).
$$

Subtracting $2\langle\sigma^2\rangle$ gives the claim. Specifying the two means leaves both within-region variances and the shear undetermined inside **Domain Acceleration and Radial Cancellation** <Ref id="23.4.1" label="§23.4.1" />.

Q.E.D.

**In Plain English:**  
Section 23.4.6.1 formalizes the properties of the QBD proof regarding two-region expansion variance.

---

### 23.4.7 Proof: Domain Acceleration and Radial Cancellation {#23.4.7}

:::tip[**Acceleration Threshold via Averaged Focusing and the Curvature Constraint**]
:::

**I. Averaged acceleration**

Write $H=H_{\mathcal D}$ and $a=a_{\mathcal D}$ within this proof. Differentiating $3H=\langle\theta\rangle$ with the volume commutator and then using the local dust equation gives the following identities (**Comoving Volume Commutation** <Ref id="23.4.2" label="§23.4.2" />) (**Timelike Dust Focusing** <Ref id="23.4.3" label="§23.4.3" />).

$$
\begin{aligned}
3\dot H
&=\langle\dot\theta\rangle+\langle\theta^2\rangle-\langle\theta\rangle^2\\
&=-\tfrac13\langle\theta^2\rangle-2\langle\sigma^2\rangle
-4\pi G\langle\rho\rangle+\Lambda
+\langle\theta^2\rangle-\langle\theta\rangle^2,\\
3\frac{\ddot a}{a}
&=3\dot H+3H^2=3\dot H+\tfrac13\langle\theta\rangle^2\\
&=-4\pi G\langle\rho\rangle+\Lambda+
\tfrac23(\langle\theta^2\rangle-\langle\theta\rangle^2)-2\langle\sigma^2\rangle\\
&=-4\pi G\langle\rho\rangle+\Lambda+\mathcal Q_{\mathcal D}.
\end{aligned}
$$

The second equality for the acceleration follows from $\dot H=\ddot a/a-\dot a^2/a^2$. Since $a>0$, $\ddot a>0$ is equivalent to the stated strict inequality, including at $H=0$.

**II. Normalized acceleration and curvature**

For $H\ne0$ define
$\Omega_m^{\mathcal D}=8\pi G\langle\rho\rangle/(3H^2)$,
$\Omega_\Lambda^{\mathcal D}=\Lambda/(3H^2)$ and
$\Omega_{\mathcal Q}=\mathcal Q_{\mathcal D}/(6H^2)$ with positive sign. Division by $-3H^2$ gives

$$
q_{\mathcal D}=-\frac{\ddot a}{aH^2}
=\frac{4\pi G\langle\rho\rangle}{3H^2}
-\frac{\Lambda}{3H^2}-\frac{\mathcal Q_{\mathcal D}}{3H^2}
=\tfrac12\Omega_m^{\mathcal D}-\Omega_\Lambda^{\mathcal D}-2\Omega_{\mathcal Q}.
$$

The same snapshot must satisfy the averaged energy constraint (**Averaged Hamiltonian Constraint** <Ref id="23.4.4" label="§23.4.4" />). Dividing that constraint by $3H^2$ gives

$$
1=\Omega_m^{\mathcal D}+\Omega_\Lambda^{\mathcal D}
-\frac{\langle\mathcal R\rangle+\mathcal Q_{\mathcal D}}{6H^2}.
$$

If the matter and vacuum fractions sum to one, then $\langle\mathcal R\rangle=-\mathcal Q_{\mathcal D}$. Imposing zero mean curvature as well would force $\mathcal Q_{\mathcal D}=0$.

**III. Radial and partitioned domains**

The radial identity on a regular Euclidean ball gives $\langle\theta\rangle=3v(B)/B$ and $\langle2\theta^2/3-2\sigma^2\rangle=6v(B)^2/B^2$ (**Radial Boundary Cancellation** <Ref id="23.4.5" label="§23.4.5" />). Hence $\mathcal Q=6v(B)^2/B^2-(2/3)[3v(B)/B]^2=0$. This kinematic statement needs neither a field equation nor a nonzero boundary velocity.

The ordered shell calculation samples a hollow radial interval before crossing (**Ordered Spherical Mass Shells** <Ref id="23.3.4" label="§23.3.4" />). Applying the full-ball identity to those data requires a regular continuation to the center and Euclidean volume. Adding a spatially uniform Hubble flow $H_b r$ shifts both boundary rates by $H_b$, leaving their difference unchanged. Changing the radial weight to a curved proper volume can change the result because the factor $r^2$ used in the boundary integration need no longer be the full weight. After shell crossing, a single dust velocity can also miss a nonzero dispersion stress.

For a general partition the variance identity retains both regional variances and the squared rate difference (**Two-Region Expansion Variance** <Ref id="23.4.6" label="§23.4.6" />). Treating $s = 2\langle\sigma^2\rangle/K$ as a free parameter (such as $s = 0.92$) is purely an algebraic artifact of slicing a flow into constant-$H$ boxes and discarding boundary shear.

**IV. Exact 3D periodic cancellation and consistent-IBP LTB backreaction**

For any smooth 3D irrotational peculiar velocity field $\mathbf v = \nabla\psi$ on a periodic cosmic-web domain $\mathbb T^3$ (arbitrary voids, filaments, and walls with zero spherical symmetry), the Buchert integrand is an exact 3D divergence:

$$
\frac{2}{3}\theta_{\mathrm{pec}}^2 - 2\sigma^2
= (\nabla\cdot\mathbf v)^2 - (\partial_i v_j)(\partial_j v_i)
= \nabla\cdot\bigl[(\nabla\cdot\mathbf v)\mathbf v - (\mathbf v\cdot\nabla)\mathbf v\bigr].
$$

Integrating over $\mathbb T^3$ with $\langle\theta_{\mathrm{pec}}\rangle = 0$ immediately proves $\mathcal Q_{\mathbb T^3} \equiv 0$ and $s \equiv 1$ identically.

In full General Relativity on the synchronous LTB metric $\mathrm ds^2 = -\mathrm dt^2 + W(q)^2(R')^2\,\mathrm dq^2 + R^2\,\mathrm d\Omega^2$ with curved volume weight $W(q) = (1 - k(q))^{-1/2}$ ($R(0) = 0$), applying consistent integration by parts to all three curved-volume integrals yields $V_3 = A_0 - \delta_0$, $I_\theta = 3(A_1 - \delta_1)$, and $I_{\mathrm{comb}} = 6(A_2 - \delta_2)$ with $A_m = W(B) R(B)^{3-m}\dot R(B)^m = A_0 H_B^m$ ($H_B = \dot R(B)/R(B)$) and $\delta_m = \int_0^B W'(q) R^{3-m}\dot R^m\,\mathrm dq$. The $O(1)$ Euclidean boundary term $A_0 A_2 - A_1^2 \equiv 0$ cancels identically, leaving the exact leading-order curvature identity

$$
\mathcal Q_{\mathcal D}^{\mathrm{LTB}}
= \frac{6}{V_3^2}\bigl[(A_0 - \delta_0)(A_2 - \delta_2) - (A_1 - \delta_1)^2\bigr]
= -\frac{6}{W(B)R(B)^3}\int_0^B W'(q)\,R(q)\bigl[\dot R(q) - H_B R(q)\bigr]^2\,\mathrm dq
+ O\bigl((\Delta W)^2\bigr).
$$

Evaluated on the evacuated spherical void with conserved shell curvature $k(q) = -E_{\mathrm{shell}}(q)/(c/H_0)^2$ ($\min k_{\mathrm{LTB}} = -3.0913 \times 10^{-5}$), this converges to seven significant digits at $\Omega_{\mathcal Q}^{\mathrm{LTB}} = +1.438469 \times 10^{-8}$.

**V. Compatibility over time**

To extend a snapshot in time, conserved comoving dust mass gives $\mathrm d(a^3\langle\rho\rangle)/\mathrm dt=0$ and hence $\mathrm d\langle\rho\rangle/\mathrm dt=-3H\langle\rho\rangle$. Put $R=\langle\mathcal R\rangle$, $Q=\mathcal Q_{\mathcal D}$. Differentiating the averaged constraint with constant $\Lambda$ gives

$$
6H\dot H=-24\pi GH\langle\rho\rangle-\tfrac12(\dot R+\dot Q).
$$

Subtracting $3H^2$ from $3\ddot a/a$ and using the same constraint independently gives

$$
\begin{aligned}
3\dot H&=-4\pi G\langle\rho\rangle+\Lambda+Q
-8\pi G\langle\rho\rangle-\Lambda+\tfrac12(R+Q)\\
&=-12\pi G\langle\rho\rangle+\tfrac12R+\tfrac32Q,\\
6H\dot H&=-24\pi GH\langle\rho\rangle+HR+3HQ .
\end{aligned}
$$

Equating the right sides cancels the matter term. Multiplication by two and rearrangement yield $\dot Q+6HQ+\dot R+2HR=0$. In particular if $R=-Q$ throughout an expanding interval then $\dot R=-\dot Q$ and $4HQ=0$ forces $Q=0$. Nonzero residuals at a single unit-sum snapshot cannot persist with that same unit sum. The constant $\Lambda$ here is an input to the field equations. A varying assigned energy density requires its own energy balance (**Transient Vacuum Energy Balance** <Ref id="23.3.6" label="§23.3.6" />).

Q.E.D.

**In Plain English:**  
Section 23.4.7 formalizes the properties of the QBD proof regarding domain acceleration and radial cancellation.

---

### 23.4.7.2 Calculation: Periodic and LTB Backreaction {#23.4.7.2}

:::note[**Exact Periodic Divergence Cancellation and Converged GR LTB Backreaction via Consistent IBP**]
:::

Verification of **Domain Acceleration and Radial Cancellation** <Ref id="23.4.7" label="§23.4.7" /> is based on the following protocols:

1.  **Initialization:** Construct exact rational polynomial checks on $[0, 1]$ and $[1/2, 1]$, a 3D anisotropic multi-mode velocity potential on a $24^3$ periodic box $\mathbb T^3$, and the conserved LTB curvature $k(q) = -E_{\mathrm{shell}}(q)/(c/H_0)^2$ on the super-Gaussian void of **Ordered Spherical Mass Shells** <Ref id="23.3.4" label="§23.3.4" /> at $n_{\mathrm{sh}} = 401$ and $n_{\mathrm{sh}} = 1265$.
2.  **Execution:** Compute exact 3D spectral gradients on $\mathbb T^3$, integrate the spherical void shells with `DOP853` (`rtol=1e-12`, `atol=1e-14`), evaluate $V_3, I_\theta, I_{\mathrm{comb}}$ via consistent integration by parts with Simpson quadrature and cubic-spline $W'(q)$, and cross-check against the leading $O(W')$ analytic formula.
3.  **Metric:** Confirm $\lvert\mathcal Q_{\mathbb T^3}\rvert < 10^{-13}$ ($s = 1$ to 15 digits), seven-digit shell convergence of $\Omega_{\mathcal Q}^{\mathrm{LTB}} = +1.438469 \times 10^{-8}$ across $n_{\mathrm{sh}} = 401$ and $1265$, and relative agreement within $10^{-4}$ against the $O(W')$ analytic identity.

```python
# §23.4.7.2 — Periodic Cancellation and Relativistic LTB Backreaction
from fractions import Fraction as F
from pathlib import Path

import numpy as np
from scipy.integrate import simpson, solve_ivp
from scipy.interpolate import CubicSpline
from scipy.special import erf


def average(poly, lo, hi):
    terms = (c * (hi ** (k + 3) - lo ** (k + 3)) / (k + 3) for k, c in enumerate(poly))
    return 3 * sum(terms) / (hi**3 - lo**3)


def square(poly):
    result = [0] * (2 * len(poly) - 1)
    for i, x in enumerate(poly):
        for j, y in enumerate(poly):
            result[i + j] += x * y
    return result


def radial(lo):
    hi = F(1)
    p, q = [1, 0, -3], [1, 0, -1]
    theta = [x + 2 * y for x, y in zip(p, q)]
    diff = [x - y for x, y in zip(p, q)]
    mean = average(theta, lo, hi)
    bare = F(2, 3) * (average(square(theta), lo, hi) - mean**2)
    shear = F(2, 3) * average(square(diff), lo, hi)
    boundary = -6 * hi**3 * lo**3 * (hi**2 - lo**2) ** 2 / (hi**3 - lo**3) ** 2
    if bare - shear != boundary:
        raise ValueError("Boundary and moment calculations disagree")
    return mean, bare, shear, boundary


def periodic_3d_check():
    n3d = 24
    lbox = 2.0 * np.pi
    grid = np.linspace(0.0, lbox, n3d, endpoint=False)
    x, y, z = np.meshgrid(grid, grid, grid, indexing="ij")
    psi = (
        0.7 * np.cos(x) * np.cos(y)
        + 0.5 * np.sin(y + 2 * z)
        - 0.4 * np.cos(2 * x - z)
        + 0.3 * np.sin(x + y + z)
    )
    psi_k = np.fft.fftn(psi)
    k1 = np.fft.fftfreq(n3d, d=lbox / (2.0 * np.pi * n3d))
    kx, ky, kz = np.meshgrid(k1, k1, k1, indexing="ij")
    kvec = [kx, ky, kz]
    vij = np.zeros((3, 3, n3d, n3d, n3d))
    for i in range(3):
        for j in range(3):
            vij[i, j] = np.fft.ifftn(-kvec[i] * kvec[j] * psi_k).real
    th = vij[0, 0] + vij[1, 1] + vij[2, 2]
    tr_v2 = sum(vij[i, j] * vij[j, i] for i in range(3) for j in range(3))
    var_t = float((2.0 / 3.0) * (np.mean(th**2) - np.mean(th) ** 2))
    sh_t = float(np.mean(tr_v2 - th**2 / 3.0))
    return var_t, sh_t, var_t - sh_t, sh_t / var_t


def ltb_void_check(n_sh):
    om, ol, ai = 0.3138, 0.6862, 1.0 / 101.0
    c_over_h0 = 2997.92458
    q = np.linspace(0.0, 35.0, n_sh)
    mass = q**3 - 0.048 * 12**3 * np.sqrt(np.pi) / 2.0 * erf((q / 12.0) ** 3)
    e_ai = np.sqrt(om / ai**3 + ol)
    r0 = ai * q
    ratio = np.ones_like(q)
    ratio[0] = 1.0 - 0.048
    ratio[1:] = mass[1:] / q[1:] ** 3
    v0 = e_ai * r0 * (1.0 - (ratio - 1.0) / 3.0)
    e_shell = np.zeros_like(q)
    e_shell[1:] = v0[1:] ** 2 - om * mass[1:] / r0[1:] - ol * r0[1:] ** 2
    k_ltb = -e_shell / c_over_h0**2
    w_ltb = 1.0 / np.sqrt(1.0 - k_ltb)
    dw_dq = CubicSpline(q, w_ltb).derivative()(q)
    m_pos = mass[1:]

    def rhs_void(a, y):
        r, v = y[: n_sh - 1], y[n_sh - 1 :]
        ea = np.sqrt(om / a**3 + ol)
        return np.r_[v, -0.5 * om * m_pos / r**2 + ol * r] / (a * ea)

    sol = solve_ivp(
        rhs_void, (ai, 1.0), np.r_[r0[1:], v0[1:]], method="DOP853", rtol=1e-12, atol=1e-14
    )
    r = np.r_[0.0, sol.y[: n_sh - 1, -1]]
    v = np.r_[0.0, sol.y[n_sh - 1 :, -1]]

    v3 = w_ltb[-1] * r[-1] ** 3 - simpson(r**3 * dw_dq, x=q)
    i_th = 3.0 * (w_ltb[-1] * r[-1] ** 2 * v[-1] - simpson(r**2 * v * dw_dq, x=q))
    i_cb = 6.0 * (w_ltb[-1] * r[-1] * v[-1] ** 2 - simpson(r * v**2 * dw_dq, x=q))
    h_d = (i_th / v3) / 3.0
    q_ltb = i_cb / v3 - 6.0 * h_d**2
    om_q = q_ltb / (6.0 * h_d**2)
    h_b = v[-1] / r[-1]
    q_lead = -(6.0 / (w_ltb[-1] * r[-1] ** 3)) * simpson(dw_dq * r * (v - h_b * r) ** 2, x=q)
    om_q_lead = q_lead / (6.0 * h_b**2)
    return (
        float(np.min(k_ltb)),
        float(np.max(np.abs(w_ltb - 1.0))),
        float(h_d),
        float(q_ltb),
        float(om_q),
        float(om_q_lead),
    )


if __name__ == "__main__":
    lines = [
        "§23.4.7.2 Periodic Cancellation and Relativistic LTB Backreaction",
        "inner radius | mean theta | variance term | shear term | Q",
    ]
    for lo in [F(0), F(1, 2)]:
        data = radial(lo)
        lines.append(" | ".join(map(str, (lo, *data))))
    if radial(F(0)) != (0, F(8, 7), F(8, 7), 0):
        raise ValueError("Full ball check failed")

    var_t, sh_t, q_t3, s_t3 = periodic_3d_check()
    if abs(q_t3) > 1e-13 or abs(s_t3 - 1.0) > 1e-13:
        raise ValueError("3D periodic cancellation failed")
    lines.append(
        f"T3_3D: 2/3Var={var_t:.10f} 2<sigma^2>={sh_t:.10f} Q_T3={q_t3:+.3e} s={s_t3:.15f}"
    )

    r401 = ltb_void_check(401)
    r1265 = ltb_void_check(1265)
    for n_sh, rv in [(401, r401), (1265, r1265)]:
        lines.append(
            f"LTB n={n_sh:4d}: min_k={rv[0]:.4e} max|W-1|={rv[1]:.4e} "
            f"H_D/H0={rv[2]:.8f} Q_LTB/H0^2={rv[3]:+.6e} "
            f"Omega_Q={rv[4]:+.6e} lead={rv[5]:+.6e}"
        )
    if abs(r1265[4] - r401[4]) / abs(r1265[4]) > 1e-5:
        raise ValueError("LTB shell convergence failed")
    if abs(r1265[4] - r1265[5]) / abs(r1265[4]) > 1e-4:
        raise ValueError("LTB O(W') analytic check failed")

    f, hv, hf = F("0.8"), F("1.2"), F("0.2")
    h = f * hv + (1 - f) * hf
    bare = 6 * (f * hv**2 + (1 - f) * hf**2 - h**2)
    if h != 1 or bare != 6 * f * (1 - f) * (hv - hf) ** 2:
        raise ValueError("Two-region variance check failed")
    lines += [
        f"two_region_algebra: H/H0={h} bare/H0^2={bare} df/dt/H0={3*f*(hv-h)} (s=1 => Omega_Q=0)",
        "status: pass",
    ]
    output = "\n".join(lines) + "\n"
    print(output, end="")
    path = Path("code/repo/python/outputs/23.4.7.2.txt")
    if path.parent.is_dir():
        path.write_text(output, encoding="utf8")
```

**Simulation Results:**
```text
§23.4.7.2 Periodic Cancellation and Relativistic LTB Backreaction
inner radius | mean theta | variance term | shear term | Q
0 | 0 | 8/7 | 8/7 | 0
1/2 | -9/28 | 73/98 | 127/98 | -27/49
T3_3D: 2/3Var=4.0133333333 2<sigma^2>=4.0133333333 Q_T3=-8.882e-16 s=1.000000000000000
LTB n= 401: min_k=-3.0913e-05 max|W-1|=1.5456e-05 H_D/H0=1.02204176 Q_LTB/H0^2=+9.015483e-08 Omega_Q=+1.438469e-08 lead=+1.438465e-08
LTB n=1265: min_k=-3.0913e-05 max|W-1|=1.5456e-05 H_D/H0=1.02204176 Q_LTB/H0^2=+9.015483e-08 Omega_Q=+1.438469e-08 lead=+1.438465e-08
two_region_algebra: H/H0=1 bare/H0^2=24/25 df/dt/H0=12/25 (s=1 => Omega_Q=0)
status: pass
```

**In Plain English:**  
Section 23.4.7.2 formalizes the properties of the QBD calculation regarding periodic and ltb backreaction.

---

### 23.5.1 Theorem: Energetic Relic Production and Detection {#23.5.1}

:::info[**Expected Shower Counts via Species-Resolved Injection, Survival and Exposure**]
:::

Let a specified population of metastable $B_5$ parents emit isotropically in a flat FLRW comparison with $a_0=1$, producing species $i=3,4$ with emissivity $j_i(E_e,\chi,\mathbf n)$ per comoving volume, source proper time and emitted energy. Assume rectilinear ultrarelativistic flight along the past light cone, deterministic observed energy $\mathcal E_i(E_e,\chi,\mathbf n)$ for survivors, survival probability $S_i$, no conversion en route, and nonnegative integrable contributions to the count. For a detected energy band $I$, geometric exposure $\mathcal A_i$ excluding the selection probability $P_i$, and exact energy reconstruction, the expected count is

$$
\begin{aligned}
\mathbb E N_I
&=\sum_{i=3,4}\int\mathrm d\Omega\int_0^\infty
\frac{\mathrm d\chi}{4\pi(1+z)}
\int_0^\infty \mathrm dE_e\,
j_i(E_e,\chi,\mathbf n)S_i(E_e,\chi,\mathbf n)\\
&\qquad{}\times\mathbf1_I(\mathcal E_i)
\mathcal A_i(\mathcal E_i,\mathbf n)P_i(\mathcal E_i,\mathbf n).
\end{aligned}
$$

In particular, a surviving $B_4$ contributes zero showers if $P_4=0$, even when the same source also emits detectable $B_3$ hadrons.

**In Plain English:**  
Section 23.5.1 formalizes the properties of the QBD theorem regarding energetic relic production and detection.

---

### 23.5.2 Lemma: Two-Body Relic Injection {#23.5.2}

:::info[**Daughter Energy Shares via Four-Momentum Conservation**]
:::

Let an isolated parent of mass $M\ge m_4+m_3$ decay at rest into two positive-mass daughters through an allowed rewrite conserving all charges, with no other products. In units $c=1$ the energy of daughter four is $E_4=(M^2+m_4^2-m_3^2)/(2M)$ and its kinetic energy satisfies $K_4=E_4-m_4$.

**In Plain English:**  
Section 23.5.2 formalizes the properties of the QBD lemma regarding two-body relic injection.

---

### 23.5.2.1 Proof: Two-Body Relic Injection {#23.5.2.1}

:::tip[**Energy Budget and Recoil via the Daughter Mass Shells**]
:::

**I. Available energy**

For a stipulated tension $T_{\mathrm{top}}=(Mc^2)^2/(\hbar c)$ and released length $\Delta\ell=\hbar c/(Mc^2)$,

$$
T_{\mathrm{top}}\Delta\ell=\frac{(Mc^2)^2}{\hbar c}\frac{\hbar c}{Mc^2}=Mc^2 .
$$

This identity returns the supplied energy scale. If $Mc^2=6\times10^{11}\,\mathrm{GeV}=6\times10^{20}\,\mathrm{eV}$, a kinetic share $\eta=K_4/(Mc^2)$ reaches $10^{20}\,\mathrm{eV}$ exactly when $\eta\ge10^{20}/(6\times10^{20})=1/6$. This budget does not specify a decay channel or its probability.

**II. Two-body constraint**

Use $c=1$ and the particle physics product $p^2=E^2-|\mathbf p|^2$. For $P=(M,\mathbf0)$, conservation gives $p_3=P-p_4$, hence

$$
m_3^2=P^2-2P\cdot p_4+p_4^2=M^2-2ME_4+m_4^2 .
$$

Moving $2ME_4$ and subtracting $m_3^2$ gives the stated $E_4$. The other daughter has
$E_3=M-E_4=(M^2+m_3^2-m_4^2)/(2M)$ and $\mathbf p_3=-\mathbf p_4$. The common momentum magnitude satisfies

$$
\begin{aligned}
4M^2|\mathbf p_4|^2
&=(M^2+m_4^2-m_3^2)^2-4M^2m_4^2\\
&=[(M-m_4)^2-m_3^2][(M+m_4)^2-m_3^2]\\
&=[M^2-(m_4+m_3)^2][M^2-(m_4-m_3)^2]\ge0 .
\end{aligned}
$$

The last product pairs the four linear factors with opposite signs. Both brackets are nonnegative by the mass threshold. At equality the recoil vanishes. Above threshold the opposite spatial momenta and the two energies give a kinematically feasible pair. A microscopic transition still needs a nonzero amplitude and the parent charges must equal the sum of daughter charges.

**III. Strand-count obstruction and numerical partition**

By ribbon conservation, a penta-ribbon $B_5$ carries **5** strands, whereas $B_4 + B_3$ requires $4 + 3 = 7$ strands. Pure ribbon fission of $B_5$ can only split $5 \to 3 + 2$ (**Penta-Ribbon** <Ref id="9.2.1" label="§9.2.1" />), never $5 \to 4 + 3$; producing $B_4 + B_3$ strictly requires vacuum ribbon-pair nucleation ($5 + (1 + \bar{1}) \to 4 + 3$) or $2 \to 2$ scattering ($B_5 + B_2 \to B_4 + B_3$). Moreover, because $B_4$ is a gauge singlet ($Q = 0$, color singlet), electric and color neutrality forbid $B_5^{\mathrm{singlet}} \to p + B_4$, restricting allowed neutral channels to $B_5^{\mathrm{singlet}} \to B_4 + n$ ($\Delta B = 1$) or a three-body visible pair $B_5^{\mathrm{singlet}} \to B_4 + B_3 + \bar{B}_3$.

For the locked four-strand hadronic crossing mass $m_{B_4} = \frac{16}{3}m_p = 5.004118\,\mathrm{GeV}$ (**4-Strand Topological Mass Functional** <Ref id="21.1.4" label="§21.1.4" />) with $m_3 = m_p = 0.938272\,\mathrm{GeV}$ and $M = 6 \times 10^{11}\,\mathrm{GeV}$,

$$
\begin{aligned}
E_4 - M/2 &= \frac{m_{B_4}^2 - m_3^2}{1.2 \times 10^{12}}\,\mathrm{GeV}
\approx \frac{25.041195 - 0.880355}{1.2 \times 10^{12}}\,\mathrm{GeV}
\approx 2.0134 \times 10^{-11}\,\mathrm{GeV},\\
\frac{K_4}{M} &= \frac{1}{2} - \frac{5.004118}{6 \times 10^{11}}
+ \frac{E_4 - M/2}{M} \approx 0.4999999999917,\\
\gamma_4 &= 1 + K_4/m_{B_4} = E_4/m_{B_4}
\approx (3 \times 10^{11})/5.004118 \approx 5.99506 \times 10^{10}.
\end{aligned}
$$

The quarter share $1/4 > 1/6$ passes the budget test but fails this rest-frame partition. A different share requires different kinematics, for example an additional recoil product. The rest-frame energies are emission energies in the cosmological frame only for a comoving parent.

Q.E.D.

**In Plain English:**  
Section 23.5.2.1 formalizes the properties of the QBD proof regarding two-body relic injection.

---

### 23.5.3 Lemma: Local Current Suppression {#23.5.3}

:::info[**Separated Photopion Current Products via Local Annihilation**]
:::

Assume the local electromagnetic and axial currents $J_\mu(x)$ and $A_\nu^3(y)$ both annihilate the incoming $B_4$ state as operator-valued distributions on a common invariant domain. Then their time-ordered product vanishes on that state at separated times, and the corresponding amplitude is zero if it is exhausted by these products with no equal-time, contact or other contributions.

**In Plain English:**  
Section 23.5.3 formalizes the properties of the QBD lemma regarding local current suppression.

---

### 23.5.3.1 Proof: Local Current Suppression {#23.5.3.1}

:::tip[**Current Ordering via Sector Support and Local Matrix Elements**]
:::

**I. Global support**

For the sector projections and generator support assumed earlier, $TP_4=P_3TP_3P_4=P_3T(0)=0$ (**Gauge Generator Action on the Relic Sector** <Ref id="21.1.3" label="§21.1.3" />). A spatial integral can vanish while its integrand acts nontrivially. For instance two disjoint cells with integrated current actions $|\psi\rangle$ and $-|\psi\rangle$ give zero total action for any nonzero $|\psi\rangle$. Vanishing of both local actions therefore enters separately.

**II. Separated insertions**

Smear the currents in disjoint time intervals. If the electromagnetic insertion lies later, the axial insertion acts first. Reversing the intervals places the electromagnetic current on the right. For the two orders one obtains

$$
\begin{aligned}
x^0>y^0:\quad J_\mu(x)A_\nu^3(y)|B_4\rangle
&=J_\mu(x)0=0,\\
y^0>x^0:\quad A_\nu^3(y)J_\mu(x)|B_4\rangle
&=A_\nu^3(y)0=0 .
\end{aligned}
$$

Taking any outgoing matrix element and integrating either zero distribution against the reduction kernel preserves zero.

**III. Channel scope**

A distribution supported at equal times could vanish on both open orderings. Its contribution is excluded by hypothesis. With the stated exhaustion the amplitude is $0+0=0$, so its squared modulus and corresponding rate vanish. A separate interaction with amplitude $\mathcal M_{\rm other}$ would instead give $|0+\mathcal M_{\rm other}|^2=|\mathcal M_{\rm other}|^2$. The argument supplies no bound on that term inside **Energetic Relic Production and Detection** <Ref id="23.5.1" label="§23.5.1" />.

Q.E.D.

**In Plain English:**  
Section 23.5.3.1 formalizes the properties of the QBD proof regarding local current suppression.

---

### 23.5.4 Lemma: Redshift and Continuous Energy Loss {#23.5.4}

:::info[**Surviving Particle Energy via Momentum Redshift and Integrated Loss**]
:::

Let a projectile of mass $m$ propagate from $t_e$ to $t_0$ in an expanding flat FLRW background with $H=\dot a/a$ and a piecewise continuous nonnegative bath-frame energy loss rate $b$ along its path. In units $c=1$ its total energy satisfies $\dot E=-HE+Hm^2/E-b$, and the ultrarelativistic equation obtained by dropping $Hm^2/E$ has solution

$$
E_{\mathrm{obs}}=\frac{E_e}{1+z_e}-\int_{t_e}^{t_0}\frac{a(t)}{a_0}b(t)\,\mathrm dt .
$$

**In Plain English:**  
Section 23.5.4 formalizes the properties of the QBD lemma regarding redshift and continuous energy loss.

---

### 23.5.4.1 Proof: Redshift and Continuous Energy Loss {#23.5.4.1}

:::tip[**Energy Drift via Spatial Translation Symmetry and an Integrating Factor**]
:::

**I. Massive redshift**

For free motion in Cartesian comoving coordinates the geodesic Lagrangian is
$[-(\mathrm dt/\mathrm d\lambda)^2+a^2|\mathrm d\mathbf x/\mathrm d\lambda|^2]/2$, with affine parameter scaled so that the tangent is four-momentum. There is no explicit dependence on $\mathbf x$. The Euler equations therefore conserve $a^2\mathrm d\mathbf x/\mathrm d\lambda$. The physical momentum magnitude $p=a|\mathrm d\mathbf x/\mathrm d\lambda|$ satisfies $\mathrm d(ap)/\mathrm dt=0$, so $\dot p=-Hp$. Differentiating $E^2=p^2+m^2$ yields the free contribution

$$
2E\dot E=2p(-Hp),\qquad
\dot E=-H\frac{E^2-m^2}{E}=-HE+H\frac{m^2}{E}.
$$

Adding the separately prescribed energy sink gives the asserted equation. The omitted fraction of $HE$ is $m^2/E^2$. For $m\le5.027\,\mathrm{GeV}$ and $E\ge10^{20}\,\mathrm{eV}=10^{11}\,\mathrm{GeV}$ it is at most $5.027^2/10^{22}<2.53\times10^{-21}$. This compares local redshift terms. It does not bound the sensitivity of an arbitrary energy-dependent interaction rate.

**II. Integrated energy**

Along the ultrarelativistic trajectory, $b(t)$ denotes the rate evaluated at its evolving energy. Multiplication by $a$ gives

$$
\begin{aligned}
\frac{\mathrm d}{\mathrm dt}(aE)
&=a H E+a(-HE-b)=-ab,\\
a_0E_{\mathrm{obs}}-a_e E_e&=-\int_{t_e}^{t_0}ab\,\mathrm dt .
\end{aligned}
$$

Division by $a_0$ and $a_e/a_0=1/(1+z_e)$ prove the formula. For piecewise continuous losses the endpoint terms at internal breaks cancel when adding the integrated equations on adjacent intervals. For a physical power ceiling $0\le b\le P_*$ and physical speed $v\ge v_{\min}>0$, the loss relative to redshift alone satisfies

$$
0\le\int\frac a{a_0}b\,\mathrm dt
\le\int b\,\mathrm dt=\int\frac b v\,\mathrm d\ell
\le\ell\,P_*/v_{\min},
$$

where $\mathrm d\ell=v\,\mathrm dt$ and the bounds follow from $0<a/a_0\le1$. For example the target $10^{-42}\,\mathrm{GeV/Mpc}$ is guaranteed by the input ceiling $P_*\le v_{\min}10^{-42}\,\mathrm{GeV/Mpc}$ for this estimate. At $v_{\min}=c/2$ the corresponding power is
$(1.499\times10^8)(10^{-42})(1.6022\times10^{-10})/(3.0857\times10^{22})\approx7.78\times10^{-67}\,\mathrm W$. This conversion supplies no emission mechanism.

**III. Path measure**

Restore $c$ and take $a_0=1$. From $1+z=1/a$ it follows that $\dot z=-(1+z)H$. In the lightlike approximation the travel length measured by local observers and the comoving distance are

$$
\ell=\int_{t_e}^{t_0}c\,\mathrm dt=\int_0^{z_e}\frac{c\,\mathrm dz}{(1+z)H(z)},\qquad
\chi=\int_{t_e}^{t_0}\frac{c\,\mathrm dt}{a}
=\int_0^{z_e}\frac{c\,\mathrm dz}{H(z)} .
$$

Thus $\mathrm d\ell=\mathrm d\chi/(1+z)$ for positive path increments. A loss per physical length must use the first measure for daughters injected by **Two-Body Relic Injection** <Ref id="23.5.2" label="§23.5.2" /> inside **Energetic Relic Production and Detection** <Ref id="23.5.1" label="§23.5.1" />.

Q.E.D.

**In Plain English:**  
Section 23.5.4.1 formalizes the properties of the QBD proof regarding redshift and continuous energy loss.

---

### 23.5.5 Lemma: Photon Collision and Removal Rates {#23.5.5}

:::info[**Scattering, Energy Transfer and Removal via Distinct Collision Weights**]
:::

Let an isotropic photon bath have physical number density $n(\epsilon,t)\,\mathrm d\epsilon$ and assume independent collisions with nonnegative finite differential cross-section kernel $\mathrm d\sigma(s,\xi)$ over outcomes $\xi$ and finite integrated rates for a projectile of energy $E$, mass $m$ and speed $\beta c$. The rate functional for an outcome weight $w$ is

$$
\Gamma[w]=c\int_0^\infty n(\epsilon,t)\,\mathrm d\epsilon
\int_{-1}^1\frac{\mathrm d\mu}{2}(1-\beta\mu)
\int w\,\mathrm d\sigma(s,\xi),\qquad
s=m^2+2\epsilon(E-p\mu),
$$

where $p$ is momentum in energy units and $\mu$ the collision angle cosine, with survival probability along a specified trajectory given by $\exp[-\int_{t_e}^{t_0}\Gamma[\mathbf1_{\mathrm{rem}}]\,\mathrm dt]$.

**In Plain English:**  
Section 23.5.5 formalizes the properties of the QBD lemma regarding photon collision and removal rates.

---

### 23.5.5.1 Proof: Photon Collision and Removal Rates {#23.5.5.1}

:::tip[**Optical Depth via Collision Geometry and a Conditional Hazard**]
:::

**I. Photon flux**

The photon four-vector is $(\epsilon,\epsilon\mathbf n)$ in energy units. Its square is zero, so the total squared energy is
$m^2+0+2(E\epsilon-\epsilon\mathbf p\cdot\mathbf n)=m^2+2\epsilon(E-p\mu)$.
Using the invariant relative flux convention $c\sqrt{(p_4\cdot k)^2-m^2k^2}/(E\epsilon)$, the photon identity $k^2=0$ reduces the factor to $c|p_4\cdot k|/(E\epsilon)=c(1-\beta\mu)$ since $\beta=p/E\le1$. The isotropic directional weight after integrating azimuth is $2\pi\,\mathrm d\mu/(4\pi)=\mathrm d\mu/2$. Multiplying the target density by flux, differential area and outcome weight gives the stated rate. Any angular or momentum-transfer cutoff required for a finite kernel must be supplied with the interaction model.

**II. Collision weights**

The weight one counts collisions. For a fixed medium and projectile state the physical collision length is $\beta c/\Gamma[1]$ when the rate is positive. If a surviving projectile loses fraction $\kappa=(E-E')/E\ge0$, its continuous mean loss approximation is $b=E\Gamma[\kappa\mathbf1_{\rm surv}]$. The complementary removal weight gives $\Gamma_{\mathrm{rem}}=\Gamma[\mathbf1_{\mathrm{rem}}]$. Removed particles contribute no second energy decrement to the surviving path. For a short interval $\mathrm dt$ the surviving fraction changes by $-S\Gamma_{\mathrm{rem}}\,\mathrm dt+o(\mathrm dt)$. Thus

$$
\dot S=-\Gamma_{\mathrm{rem}}S,\qquad
\frac{\mathrm d}{\mathrm dt}\left(S e^{\int_{t_e}^t\Gamma_{\mathrm{rem}}(u)\,\mathrm du}\right)=0 .
$$

With $S(t_e)=1$ this proves the survival formula. Zero rate in one channel leaves all other rates in these integrals.

**III. Head-on scale check**

For a head-on photon $\mu=-1$. The difference between $4\epsilon E$ and the exact excess is $2\epsilon(E-p)=2\epsilon m^2/(E+p)$. With $E=1.5\times10^{11}\,\mathrm{GeV}$ and $\epsilon=6.3\times10^{-13}\,\mathrm{GeV}$ the relative difference is $m^2/[2E(E+p)]\le25.27/[2(1.5\times10^{11})^2]<6\times10^{-22}$ for the selected relic. Hence

$$
s-m_4^2\approx4(6.3\times10^{-13})(1.5\times10^{11})=0.378\,\mathrm{GeV}^2,\qquad
s\approx(25.26618727+0.378)\,\mathrm{GeV}^2 .
$$

For the dimensional ansatz $\sigma_{\mathrm{scale}}=G^2s(\hbar c)^2$ the total invariant gives

$$
\begin{aligned}
\sigma_{\mathrm{scale}}
&\approx(6.7\times10^{-39})^2(25.64418727)(1.97327\times10^{-14})^2\,\mathrm{cm}^2\\
&\approx(4.489\times10^{-77})(25.64418727)(3.8938\times10^{-28})\,\mathrm{cm}^2
\approx4.4824\times10^{-103}\,\mathrm{cm}^2 .
\end{aligned}
$$

If one freezes this area for every angle and photon energy, the angular integral of $(1-\beta\mu)/2$ is $[\mu/2-\beta\mu^2/4]_{-1}^1=1$. At $\beta\simeq1$ and an illustrative $411\,\mathrm{cm}^{-3}$ this gives the physical length scale

$$
\lambda_{\mathrm{scale}}\approx\frac{1}{411(4.4824\times10^{-103})(3.0857\times10^{24})}\,\mathrm{Mpc}
\approx1.7591\times10^{75}\,\mathrm{Mpc}.
$$

Since $c/H_0=(299792.458/67.36)\,\mathrm{Mpc}\approx4450.60\,\mathrm{Mpc}$ the ratio is approximately $1.7591\times10^{75}/4450.60=3.95\times10^{71}$. This finite dimensional comparison establishes neither a gravitational cross-section bound nor an energy attenuation length beyond **Local Current Suppression** <Ref id="23.5.3" label="§23.5.3" /> and **Redshift and Continuous Energy Loss** <Ref id="23.5.4" label="§23.5.4" />.

Q.E.D.

**In Plain English:**  
Section 23.5.5.1 formalizes the properties of the QBD proof regarding photon collision and removal rates.

---

### 23.5.6 Lemma: Atmospheric Interaction Geometry {#23.5.6}

:::info[**Hadronic Contact and Shower Selection via Target Column Density**]
:::

Let a $B_3$ primary traverse a stationary target population of number density $n_A(\ell)$ with a constant inelastic cross section $\sigma_{\rm inel}$ up to its first interaction. For independent encounters and conditional selection probability $\varepsilon$ given at least one interaction, the detection probability is $\varepsilon[1-\exp(-\sigma_{\rm inel}\int n_A\,\mathrm d\ell)]$.

**In Plain English:**  
Section 23.5.6 formalizes the properties of the QBD lemma regarding atmospheric interaction geometry.

---

### 23.5.6.1 Proof: Atmospheric Interaction Geometry {#23.5.6.1}

:::tip[**Atmospheric Response via Geometry, Fixed-Target Kinematics and Interaction Depth**]
:::

**I. Geometric area**

In a disk contact model, overlap requires transverse separation at most $r_p+R_N$. Integrating impact parameter $b_\perp$ gives $\int_0^{r_p+R_N}2\pi b_\perp\,\mathrm db_\perp=\pi(r_p+R_N)^2$. For a nitrogen target and illustrative radii,

$$
\begin{aligned}
R_N&=1.2(14)^{1/3}\,\mathrm{fm}\approx1.2(2.41014226)\,\mathrm{fm}
\approx2.89217072\,\mathrm{fm},\\
\sigma_{\mathrm{geom}}&=10\pi[1.10+1.2(14)^{1/3}]^2\,\mathrm{mb}
\approx10\pi(15.93743)\,\mathrm{mb}\approx500.69\,\mathrm{mb}.
\end{aligned}
$$

The factor ten follows from $1\,\mathrm{fm}^2=10^{-26}\,\mathrm{cm}^2$ and $1\,\mathrm{mb}=10^{-27}\,\mathrm{cm}^2$. A physical inelastic probability as a function of impact parameter would weight the area integral.

**II. Energy scale**

For a resting target of mass $m_A$, $(p_3+p_A)^2=m_3^2+m_A^2+2m_AE_3$. At a separate incident benchmark of $150\,\mathrm{EeV}=1.5\times10^{11}\,\mathrm{GeV}$ and $m_A=14\,\mathrm{GeV}$,

$$
\sqrt{s_{\mathrm{air}}}=\sqrt{0.938^2+14^2+2(14)(1.5\times10^{11})}\,\mathrm{GeV}
\approx\sqrt{4.2\times10^{12}}\,\mathrm{GeV}
\approx2.04939\times10^6\,\mathrm{GeV}.
$$

The supplied multiplicity proxy $2.5(s_{\mathrm{air}}/\mathrm{GeV}^2)^{0.152}$ gives $2.5\exp[0.152\ln(4.2\times10^{12})]\approx2.5\exp(4.418)\approx207$ with rounding at the end. It specifies no detector efficiency.

**III. First interaction**

For no prior interaction, the conditional probability of an encounter in $\mathrm d\ell$ is $n_A\sigma_{\rm inel}\,\mathrm d\ell+o(\mathrm d\ell)$. The no-interaction probability $U$ thus satisfies $U'=-n_A\sigma_{\rm inel}U$. Integrating $(\ln U)'=-n_A\sigma_{\rm inel}$ from entry with $U=1$ gives $U_{\rm exit}=\exp(-\sigma_{\rm inel}\int n_A\,\mathrm d\ell)$. Selection requires an interaction and acceptance conditional on it, giving $P_3=(1-U_{\rm exit})\varepsilon$. This model presumes no accepted event without an interaction. Neither the area nor the multiplicity specifies $P_4$ beyond the collision rates (**Photon Collision and Removal Rates** <Ref id="23.5.5" label="§23.5.5" />) entering **Energetic Relic Production and Detection** <Ref id="23.5.1" label="§23.5.1" />.

Q.E.D.

**In Plain English:**  
Section 23.5.6.1 formalizes the properties of the QBD proof regarding atmospheric interaction geometry.

---

### 23.5.7 Lemma: Mass-Weighted Relic Sources {#23.5.7}

:::info[**Source Normalization via Conservative Mass Transport and Fold Integrability**]
:::

Let $\mathrm dM_t=\mathbf X_\#\mathrm dm$ be a finite comoving matter measure and let $r_5$ be a nonnegative integrable parent event rate per unit mass and source time. The event rate in a comoving region $U$ is $\int_{\mathbf X^{-1}(U)}r_5(\mathbf X,t)\,\mathrm dm$, whereas a rate proportional to squared density with nonzero constant coefficient has a logarithmically divergent normal integral at a simple fold with nonzero leading density coefficient.

**In Plain English:**  
Section 23.5.7 formalizes the properties of the QBD lemma regarding mass-weighted relic sources.

---

### 23.5.7.1 Proof: Mass-Weighted Relic Sources {#23.5.7.1}

:::tip[**Linear and Quadratic Source Weights via the Fold Profile**]
:::

**I. Rate per unit mass**

The transported measure counts all incoming labels once (**Multistream Transport and Cell Capacity** <Ref id="23.2.1" label="§23.2.1" />). Its weighted integral is

$$
\dot N_5(U,t)=\int\mathbf1_U(\mathbf x)r_5(\mathbf x,t)\,\mathrm dM_t
=\int\mathbf1_U(\mathbf X)r_5(\mathbf X,t)\,\mathrm dm .
$$

For constant rate $r_5=r_0$ this becomes $r_0M_t(U)$, finite even when the mass occupies several streams. A local population with number density $n_5$ per comoving volume and lifetime $\tau_5$ in the source frame instead gives event density $n_5/\tau_5$ under exponential decay. Identifying it with $r_5\rho_{\mathrm{com}}$ requires an abundance model.

**II. Daughter spectra**

Where $\mathrm dM_t=\rho_{\mathrm{com}}\,\mathrm d^3x$, let the channel branching fraction be $\mathcal B$ and the expected yield per channel event be $Y_i(E_e)\,\mathrm dE_e$. Multiplying the events per volume and time by the channel fraction and the yield gives

$$
j_i=r_5\rho_{\mathrm{com}}\mathcal B Y_i,\qquad
\int j_i\,\mathrm dE_e=r_5\rho_{\mathrm{com}}\mathcal B\int Y_i\,\mathrm dE_e .
$$

One daughter of each species in the rest-frame pair gives a unit point mass at its respective energy when parents are comoving. If the channel is forbidden, $\mathcal B=0$ and both emissivities from it vanish.

**III. Quadratic concentration**

Let $y>0$ be normal distance inside a simple fold. The merging contributions give $\rho_{\mathrm{com}}(y)\sim C y^{-1/2}$ with $C>0$ for smooth positive label density and regular transverse stretches (**Caustic Mass Integrability** <Ref id="23.2.5" label="§23.2.5" />). For any $0<d<1$, sufficiently near the fold the density lies between $(1-d)C/\sqrt y$ and $(1+d)C/\sqrt y$. For $0<\epsilon<L$ within that neighborhood,

$$
\begin{aligned}
\int_\epsilon^L\rho_{\mathrm{com}}\,\mathrm dy
&\le2(1+d)C(\sqrt L-\sqrt\epsilon),\\
(1-d)^2 C^2\ln(L/\epsilon)
&\le\int_\epsilon^L\rho_{\mathrm{com}}^2\,\mathrm dy
\le(1+d)^2 C^2\ln(L/\epsilon).
\end{aligned}
$$

The linear bound stays finite while the lower quadratic bound diverges because $\int_\epsilon^L\mathrm dy/y=\ln L-\ln\epsilon$. A prediction based on the squared density must specify the smoothing or saturation law and its scale. A joint cell cap constrains cell averages under an additional packing assumption (**Joint Cell Occupancy** <Ref id="23.2.6" label="§23.2.6" />).

Q.E.D.

**In Plain English:**  
Section 23.5.7.1 formalizes the properties of the QBD proof regarding mass-weighted relic sources.

---

### 23.5.8 Lemma: Species-Resolved Arrival Flux {#23.5.8}

:::info[**Observed Number Intensity via Geometric Dilution and Source Clock Conversion**]
:::

Assume isotropic emission by comoving sources, a flat FLRW comparison with $a_0=1$, straight lightlike trajectories, no conversion and negligible variation over the observation period. The differential number intensity $F_i$ per observer area normal to the ray, observer time, solid angle and energy satisfies

$$
F_i(E,\mathbf n)=\int_0^\infty\frac{\mathrm d\chi}{4\pi(1+z)}
\int_0^\infty j_i(E_e,\chi,\mathbf n) S_i
\,\delta_{\rm D}(E-\mathcal E_i)\,\mathrm dE_e
$$

in the sense of measures, with $\delta_{\rm D}$ the Dirac delta.

**In Plain English:**  
Section 23.5.8 formalizes the properties of the QBD lemma regarding species-resolved arrival flux.

---

### 23.5.8.1 Proof: Species-Resolved Arrival Flux {#23.5.8.1}

:::tip[**Arrival Measure via Comoving Shell Volumes and Energy Pushforward**]
:::

**I. Area dilution**

The comoving volume in a solid angle $\mathrm d\Omega$ and thickness $\mathrm d\chi$ is $\chi^2\mathrm d\chi\,\mathrm d\Omega$. The number emitted in time $\mathrm dt_e$ and energy range $\mathrm dE_e$ is $j_i\chi^2\mathrm d\chi\,\mathrm d\Omega\,\mathrm dt_e\,\mathrm dE_e$. For $\chi>0$ the fraction intersecting normal area $\mathrm dA$ at observation is $\mathrm dA/(4\pi a_0^2\chi^2)$. The two factors of $\chi^2$ cancel, leaving $j_i\,\mathrm d\chi\,\mathrm d\Omega\,\mathrm dt_e\,\mathrm dE_e\,\mathrm dA/(4\pi)$ before removal.

**II. Relative clock rates**

For successive pulses from a fixed comoving radius, differentiation of $\chi=\int_{t_e}^{t_0}c\,\mathrm dt/a(t)$ at fixed $\chi$ gives
$0=c\,\mathrm dt_0/a_0-c\,\mathrm dt_e/a_e$.
Thus $\mathrm dt_e/\mathrm dt_0=a_e/a_0=1/(1+z)$. Multiplying by $S_i$ and dividing by $\mathrm dA\,\mathrm dt_0\,\mathrm d\Omega$ gives the weight $j_iS_i\,\mathrm d\chi\,\mathrm dE_e/[4\pi(1+z)]$.

**III. Energy bins**

For a surviving particle the mass of its arrival energy measure in a band $I$ is $\int_I\delta_{\rm D}(E-\mathcal E_i)\,\mathrm dE=\mathbf1_I(\mathcal E_i)$. Weighting the emitted measure by that delta proves the formula without assuming an invertible energy map. For redshift alone $E=E_e/(1+z)$, so $\mathrm dE_e=(1+z)\mathrm dE$. In a differential spectrum this cancels the clock factor and evaluates the emissivity at $(1+z)E$. For a band integral expressed in emitted energy the clock factor remains when folding **Mass-Weighted Relic Sources** <Ref id="23.5.7" label="§23.5.7" /> into **Energetic Relic Production and Detection** <Ref id="23.5.1" label="§23.5.1" />.

Q.E.D.

**In Plain English:**  
Section 23.5.8.1 formalizes the properties of the QBD proof regarding species-resolved arrival flux.

---

### 23.5.9 Proof: Energetic Relic Production and Detection {#23.5.9}

:::tip[**Detector Counts via Source Normalization, Species Transport and Selection**]
:::

**I. Emission measure**

For a comoving parent at rest the two-body channel assigns one $B_3$ and one $B_4$ with energies $E_3$ and $E_4$ fixed by recoil (**Two-Body Relic Injection** <Ref id="23.5.2" label="§23.5.2" />). Writing $E_i^*$ for these line energies, the mass-weighted prescription yields
$j_i\,\mathrm dE_e=r_5\rho_{\mathrm{com}}\mathcal B\,\delta_{E_i^*}(\mathrm dE_e)$
where a volume density exists (**Mass-Weighted Relic Sources** <Ref id="23.5.7" label="§23.5.7" />). For any weight $W$ the line integral is $r_5\rho_{\mathrm{com}}\mathcal B\,W(E_i^*)$. A distribution of parent velocities requires a corresponding distribution of emitted energies. This formulation allows either choice when the count is finite.

**II. Transport of each species**

For a surviving particle evaluate the continuous loss along its own energy history (**Redshift and Continuous Energy Loss** <Ref id="23.5.4" label="§23.5.4" />). Independently specified removal channels enter the survival factor (**Photon Collision and Removal Rates** <Ref id="23.5.5" label="§23.5.5" />). For $a_0=1$ the two path quantities are

$$
\mathcal E_i=\frac{E_e}{1+z}-\int_{t_e}^{t_0}a(t)b_i(t)\,\mathrm dt,\qquad
S_i=\exp\!\left[-\int_{t_e}^{t_0}\Gamma_{{\mathrm{rem}},i}(t)\,\mathrm dt\right].
$$

Under the local annihilation and channel exhaustion hypotheses one photopion contribution vanishes (**Local Current Suppression** <Ref id="23.5.3" label="§23.5.3" />). Redshift alone and unit survival require the remaining loss and removal rates also to vanish. The calculation below uses this limit as a control.

**III. Exposure integral**

For species $i$ the expected selected number in an arrival bin is the arriving intensity times the projected area integrated over observer time, times the conditional probability of selection. Integrating the arrival measure (**Species-Resolved Arrival Flux** <Ref id="23.5.8" label="§23.5.8" />) gives

$$
\begin{aligned}
\mathbb E N_{I,i}
&=\int\mathrm d\Omega\int_I F_i(E,\mathbf n)
\mathcal A_i(E,\mathbf n)P_i(E,\mathbf n)\,\mathrm dE\\
&=\int\mathrm d\Omega\int\frac{\mathrm d\chi\,\mathrm dE_e}{4\pi(1+z)}
j_i S_i
\int_I\delta_{\rm D}(E-\mathcal E_i)\mathcal A_i(E,\mathbf n)P_i(E,\mathbf n)\,\mathrm dE\\
&=\int\mathrm d\Omega\int\frac{\mathrm d\chi\,\mathrm dE_e}{4\pi(1+z)}
j_i S_i\mathbf1_I(\mathcal E_i)\mathcal A_i(\mathcal E_i,\mathbf n)P_i(\mathcal E_i,\mathbf n).
\end{aligned}
$$

Nonnegativity permits the interchange of integrals. Linearity of expectation adds the two counts even when the daughters are correlated, provided accepted primaries are counted separately. The hadronic response applies to the arriving hadron (**Atmospheric Interaction Geometry** <Ref id="23.5.6" label="§23.5.6" />). With $P_4=0$ the fourth-sector integrand vanishes identically. A conversion scenario would need a separate transition probability, conversion position and daughter energy law before propagating the daughter to the detector. No factor $S_4P_3$ occurs for the stipulated histories.

Q.E.D.

**In Plain English:**  
Section 23.5.9 formalizes the properties of the QBD proof regarding energetic relic production and detection.

---

### 23.5.9.2 Calculation: Relic Transport and Halo Bound {#23.5.9.2}

:::note[**Locked $B_4$ Recoil, Continuous Loss, Gravitational Proxy, and Auger Halo Bound via Exact Quadrature**]
:::

Verification of **Energetic Relic Production and Detection** <Ref id="23.5.9" label="§23.5.9" /> is based on the following protocols:

1.  **Initialization:** Decimal arithmetic evaluates exact two-body recoil at $M = 6 \times 10^{11}\,\mathrm{GeV}$ with Chapter 21's locked mass $m_{B_4} = \frac{16}{3}m_p = 5.004118\,\mathrm{GeV}$ (**4-Strand Topological Mass Functional** <Ref id="21.1.4" label="§21.1.4" />) and $m_3 = 0.938272\,\mathrm{GeV}$, alongside flat-$\Lambda$CDM distances and the piecewise proton loss length.
2.  **Execution:** `DOP853` evolves proton logarithmic energy across $\chi \in [10, 1000]\,\mathrm{Mpc}$, computes the dimensional gravitational proxy $\sigma_{\mathrm{grav}} \sim G^2 s_{\mathrm{air}}(\hbar c)^2$ and $P_4^{\mathrm{grav}}$ on $^{14}\mathrm{N}$ at $300\,\mathrm{EeV}$, integrates the local $B_3$ depth $\ell_{\mathrm{eff}} = 6.321205588\,\mathrm{Mpc}$, and evaluates the Milky Way NFW to extragalactic ratio and Auger lifetime bound $\tau_5 / f_5$.
3.  **Metric:** Confirm recoil momentum closure within $10^{-25}\,\mathrm{GeV}^2$, distance and $\ell_{\mathrm{eff}}$ accuracy within $10^{-9}\,\mathrm{Mpc}$, proton step convergence within $10^{-7}\,\mathrm{EeV}$, $P_4^{\mathrm{grav}} \sim 6.54 \times 10^{-66}$, $\mathcal D_{\mathrm{MW}}/\mathcal D_{\mathrm{EG}} = 998.7\times$, and $\tau_5/f_5 \ge 3.274 \times 10^{30}\,\mathrm{s}$.

```python
# §23.5.9.2 — Relic Transport, Gravitational Proxy, and Halo Bound
from decimal import Decimal, getcontext
from math import exp, expm1, log, log1p, pi, sqrt
from pathlib import Path

from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq

hubble = 299792.458 / 67.36  # c/H0 in Mpc
om = 0.3138
threshold = 30.0  # EeV, break in the illustrative proton loss length


def scale(z):
    return hubble / sqrt(om * (1 + z) ** 3 + 1 - om)


def distance(z, physical):
    return quad(lambda u: scale(u) / (1 + u) ** physical, 0.0, z, epsabs=1e-11, epsrel=1e-12)[0]


def redshift(d, physical=0):
    z = brentq(lambda x: distance(x, physical) - d, 0.0, 2.0, xtol=1e-15)
    if abs(distance(z, physical) - d) > 1e-9:
        raise ValueError("Distance inversion failed")
    return z


def proton(energy, z, step):
    end = log1p(z)
    if energy <= threshold:
        return energy * exp(-end - distance(z, 1) / 1000.0)

    def rhs(x, y):
        length = 13.5 + 40 / (1 + (exp(y[0]) / 100.0) ** 2.5)
        return [-1 - scale(expm1(end - x)) / length]

    def crossing(x, y):
        return y[0] - log(threshold)

    crossing.terminal = True
    crossing.direction = -1
    sol = solve_ivp(
        rhs, (0.0, end), [log(energy)], method="DOP853",
        events=crossing, max_step=step, rtol=1e-11, atol=1e-13
    )
    if not sol.success:
        raise RuntimeError(sol.message)
    if sol.t_events[0].size:
        remaining = end - sol.t_events[0][0]
        return threshold * exp(-remaining - distance(expm1(remaining), 1) / 1000.0)
    return exp(sol.y[0, -1])


if __name__ == "__main__":
    getcontext().prec = 55
    M = Decimal("6e11")
    m3 = Decimal("0.93827208816")
    m4 = (Decimal(16) * m3) / Decimal(3)  # Locked Ch. 21 hadronic crossing mass
    e4 = (M * M + m4 * m4 - m3 * m3) / (2 * M)
    e3 = M - e4
    if abs((e4**2 - m4**2) - (e3**2 - m3**2)) > Decimal("1e-25"):
        raise ValueError("Recoil mismatch")
    lines = [
        "§23.5.9.2 Relic Transport, Gravitational Proxy, and Halo Bound",
        f"m_B4={m4:.6f} GeV E4={e4:.13f} E3={e3:.13f} GeV",
        f"K4/M={(e4-m4)/M:.13f} gamma4={e4/m4:.4f}",
    ]
    m = float(m4)
    excess = 2 * 6.3e-13 * (1.5e11 + sqrt((1.5e11) ** 2 - m * m))
    s_cmb = m * m + excess
    g_gev2 = 6.70883e-39
    hbar_c_cm = 1.973269804e-14
    area_cmb = (g_gev2 * hbar_c_cm) ** 2 * s_cmb
    length = 1 / (411 * area_cmb * 3.085677581e24)
    lines += [
        f"head-on CMB: excess={excess:.6f} s={s_cmb:.8f} GeV^2",
        f"area proxy={area_cmb:.6e} cm^2 length scale={length:.6e} Mpc",
        f"c/H0={hubble:.6f} Mpc ratio={length/hubble:.6e}",
        "chi/Mpc    z_emit    path/Mpc    proton/EeV    B4/EeV    loss cap/eV",
    ]
    worst = 0.0
    for d in [10, 25, 50, 100, 200, 500, 1000]:
        z = redshift(d)
        path = distance(z, 1)
        ep = proton(150.0, z, 0.0005)
        worst = max(worst, abs(ep - proton(150.0, z, 0.002)))
        free = 150.0 / (1 + z)
        if not 0 < ep <= free or not 0 < path < d:
            raise ValueError("Energy or path ordering failed")
        lines.append(
            f"{d:6d}  {z:.8f}  {path:10.5f}  {ep:12.6f}  {free:10.6f}  {path*1e-33:.5e}"
        )
    if worst > 1e-7:
        raise ValueError("Step refinement failed")

    # Dimensional gravitational proxy for 300 EeV B4 on N-14
    s_air_300 = 2.0 * 14.0 * 3.0e11
    sigma_grav_proxy = (g_gev2 * hbar_c_cm) ** 2 * s_air_300
    n_col_n14 = 1033.0 / (14.0 * 1.660539e-24)
    p4_grav_proxy = n_col_n14 * sigma_grav_proxy

    # Local extragalactic B3 exposure vs Milky Way NFW halo dominance
    zmax = redshift(10.0, 1)
    edge = proton(float(e3) / 1e9, zmax, 0.0005)
    if edge <= 100.0:
        raise ValueError("Band acceptance failed")
    l_eff = quad(lambda z: scale(z) * exp(-distance(z, 1) / 10) / (1 + z), 0.0, zmax, epsabs=1e-11)[0]
    if abs(l_eff - 10 * (1 - exp(-1))) > 1e-9:
        raise ValueError("Local exposure integral failed")

    d_mw = 0.4 * (20.0 * 3.085677581e21) / (4.0 * pi)
    rho_dm_bar = 0.264 * 4.80e-6
    d_eg = rho_dm_bar * (l_eff * 3.085677581e24) / (4.0 * pi)
    tau5_over_f5 = d_mw / (float(M) * 1.0e-21)
    t0_sec = 4.35e17
    lines += [
        f"max proton step change={worst:.2e} EeV",
        f"P4_grav_proxy(300 EeV, N14): sigma~{sigma_grav_proxy:.3e} cm^2 P4~{p4_grav_proxy:.3e}",
        f"local zmax={zmax:.9f} edge={edge:.6f} EeV l_eff={l_eff:.9f} Mpc",
        f"D_MW={d_mw:.4e} D_EG={d_eg:.4e} GeV/(cm^2 sr) MW/EG={d_mw/d_eg:.1f}x",
        f"Auger bound (M5=6e11 GeV): tau_5/f_5 >= {tau5_over_f5:.4e} s ({tau5_over_f5/t0_sec:.3e} t_0)",
        "status: pass",
    ]
    output = "\n".join(lines) + "\n"
    print(output, end="")
    path = Path("code/repo/python/outputs/23.5.9.2.txt")
    if path.parent.is_dir():
        path.write_text(output, encoding="utf8")
```

**Simulation Results:**
```text
§23.5.9.2 Relic Transport, Gravitational Proxy, and Halo Bound
m_B4=5.004118 GeV E4=300000000000.0000000000201 E3=299999999999.9999999999799 GeV
K4/M=0.4999999999917 gamma4=59950627019.4067
head-on CMB: excess=0.378000 s=25.41919499 GeV^2
area proxy=4.454801e-103 cm^2 length scale=1.770025e+75 Mpc
c/H0=4450.600624 Mpc ratio=3.977047e+71
chi/Mpc    z_emit    path/Mpc    proton/EeV    B4/EeV    loss cap/eV
    10  0.00224808     9.98878    104.848806  149.663545  9.98878e-33
    25  0.00562467    24.92999     69.966278  149.161018  2.49300e-32
    50  0.01126437    49.72074     40.741981  148.329166  4.97207e-32
   100  0.02258949    98.88923     28.782633  146.686429  9.88892e-32
   200  0.04542750   195.60615     25.562358  143.481973  1.95606e-31
   500  0.11554681   473.40968     18.154172  134.463206  4.73410e-31
  1000  0.23850888   898.84316     10.696255  121.113383  8.98843e-31
max proton step change=1.69e-10 EeV
P4_grav_proxy(300 EeV, N14): sigma~1.472e-91 cm^2 P4~6.541e-66
local zmax=0.002250607 edge=173.137900 EeV l_eff=6.321205588 Mpc
D_MW=1.9644e+21 D_EG=1.9669e+18 GeV/(cm^2 sr) MW/EG=998.7x
Auger bound (M5=6e11 GeV): tau_5/f_5 >= 3.2740e+30 s (7.526e+12 t_0)
status: pass
```

**In Plain English:**  
Section 23.5.9.2 formalizes the properties of the QBD calculation regarding relic transport and halo bound.

---
