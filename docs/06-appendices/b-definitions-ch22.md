---
title: "Appendix B: Master List of Definitions & Theorems - Chapter 22"
sidebar_class_name: "theme-doc-sidebar-item-hidden"
---

This appendix serves as a centralized, rigorous catalog of the foundational mathematical postulates, definitions, axioms, lemmas, and theorems introduced in Chapter 22 of the Quantum Braid Dynamics (QBD) monograph.

---

### 22.1.1 Theorem: Recombination Decoupling Transition {#22.1.1}

:::info[**Recombination and the Distribution of Last Scattering via Hydrogen Kinetics and Optical Depth**]
:::

Let a thermal photon bath prepared by detailed-balance relaxation redshift with $T_\gamma=T_0(1+z)$ in an expanding background with $a_0=1$, and let hydrogen in the presence of neutral helium obey the frozen-branching Peebles model below with initial hydrogen ionization $0<x_e\le1$ and initial temperature $0<T_{m,i}\le T_{\gamma,i}$. Assume independent Thomson scattering at rate $\Gamma_{\mathrm{scat}}=c\sigma_T n_H x_e$, positive differentiable $H(z)$ and a supplied foreground optical depth $\tau_l$ at the lower redshift $z_l$. Then $0<x_e\le1$ persists and the last-scattering probability on $[z_l,z_h]$ has the following densities per redshift and per conformal time $\mathrm d\eta=\mathrm dt/a$, respectively,

$$
\begin{aligned}
p&=\frac{\Gamma_{\mathrm{scat}}}{(1+z)H},&
\tau(z)&=\tau_l+\int_{z_l}^z p(u)\,\mathrm du,\\
g_z&=p e^{-\tau},&
g_\eta&=H g_z,\\
\int_{z_l}^{z_h}g_z\,\mathrm dz&=e^{-\tau_l}-e^{-\tau(z_h)},&
\frac{\Gamma_{\mathrm{scat}}}{H}&=(1+z)p,
\end{aligned}
$$

with distinct interior modes whenever both maxima are interior and $H'>0$ throughout the interval.

**In Plain English:**  
Section 22.1.1 formalizes the properties of the QBD theorem regarding recombination decoupling transition.

---

### 22.1.2 Lemma: Plasma Ergodic Mixing {#22.1.2}

:::info[**Local Photon Relaxation via Number-Changing Detailed Balance**]
:::

Let a positive-frequency photon mode in a fixed bath of temperature $T>0$ have occupation $n\ge0$ and number-changing kinetics $\dot n=j(1+n)-\kappa n$ with $j,\kappa>0$ and $j/\kappa=\exp[-h_{\rm P}\nu/(k_BT)]$, where $h_{\rm P}=2\pi\hbar$. Then the unique stationary occupation is Planckian with photon chemical potential $\mu_\gamma=0$ and the deviation decays by the factor $\exp[-\int(\kappa-j)\,\mathrm dt]$ over any interval of fixed bath temperature and mode frequency.

**In Plain English:**  
Section 22.1.2 formalizes the properties of the QBD lemma regarding plasma ergodic mixing.

---

### 22.1.2.1 Proof: Plasma Ergodic Mixing {#22.1.2.1}

:::tip[**Stationary Occupation and Decay of the Initial Displacement via a Gain and Loss Equation**]
:::

**I. Number balance**

Write $x=h_{\rm P}\nu/(k_BT)>0$. The assumed ratio gives $0<j=\kappa e^{-x}<\kappa$. The balance equation is $j+jn=\kappa n$, so

$$
(\kappa-j)n_*=j,\qquad
n_*=\frac{j/\kappa}{1-j/\kappa}=\frac{e^{-x}}{1-e^{-x}}=\frac1{e^x-1}.
$$

For a Bose occupation with chemical potential $\mu_\gamma$, the ratio $n/(1+n)$ equals $\exp[-(h_{\rm P}\nu-\mu_\gamma)/(k_BT)]$. At $n_*$ this is $e^{-x}$, so $\exp[\mu_\gamma/(k_BT)]=1$ and $\mu_\gamma=0$.

**II. Relaxation condition**

The ratio is fixed even if the two rates vary together. Subtraction of the stationary equation gives $\dot d=-(\kappa-j)d$ for $d=n-n_*$. With $I(t)=\int_{t_i}^t(\kappa-j)\,\mathrm du$,

$$
\frac{\mathrm d}{\mathrm dt}(e^I d)=e^I[(\kappa-j)d+\dot d]=0,\qquad
n(t)=e^{-I}n(t_i)+(1-e^{-I})n_*.
$$

Both weights are nonnegative. For nonzero initial deviation and $0<\varepsilon<1$, the requirement $|d(t)|\le\varepsilon|d(t_i)|$ is equivalent to $I(t)\ge\ln(1/\varepsilon)$. Complete relaxation of arbitrary initial data requires $I\to\infty$. In an expanding bath the same argument applies along a redshifting mode if $\nu/T$ stays fixed. Since $\mathrm d\ln a=H\,\mathrm dt$, the accumulated rate is $\int[(\kappa-j)/H]\,\mathrm d\ln a$.

**III. Scope of the kinetic assumption**

Double Compton emission and bremsstrahlung with their inverse reactions are possible number-changing channels inside the post-reheating plasma (**Reheating Temperature** <Ref id="20.1.1" label="§20.1.1" />). The displayed equation assumes an effective bath for each relevant mode. If a collision only replaces one photon by another, each event contributes $1-1=0$ to the total photon count. Two populations with different conserved counts cannot both approach the same fixed-temperature distribution with a unique count. Rapid elastic scattering alone therefore leaves an independent number constraint possible ahead of **Recombination Decoupling Transition** <Ref id="22.1.1" label="§22.1.1" />.

Q.E.D.

**In Plain English:**  
Section 22.1.2.1 formalizes the properties of the QBD proof regarding plasma ergodic mixing.

---

### 22.1.3 Lemma: Blackbody Entropy Maximum {#22.1.3}

:::info[**Blackbody Occupation and Photon Density via Constrained Entropy Maximization**]
:::

Let independent bosonic modes of positive energies $E_i=h_{\rm P}\nu_i$ have fixed mean total energy equal to that of the Planck occupations at $T>0$, with no photon-number constraint and entropy $S/k_B=\sum_i[(1+n_i)\ln(1+n_i)-n_i\ln n_i]$. Then the Planck occupations uniquely maximize entropy, and in the continuum limit with two transverse polarizations and $\nu=ck/(2\pi)$ their number density is $n_\gamma=2\zeta(3)(k_BT/\hbar c)^3/\pi^2$.

**In Plain English:**  
Section 22.1.3 formalizes the properties of the QBD lemma regarding blackbody entropy maximum.

---

### 22.1.3.1 Proof: Blackbody Entropy Maximum {#22.1.3.1}

:::tip[**Photon Density via Concavity and Polarization Counting**]
:::

**I. Energy constraint**

For $s(n)=(1+n)\ln(1+n)-n\ln n$ extend $s(0)=0$ by continuity. For $n>0$,

$$
s'(n)=\ln(1+n)+1-\ln n-1=\ln\frac{1+n}{n},\qquad
s''(n)=\frac1{1+n}-\frac1n=-\frac1{n(1+n)}<0.
$$

At $n_i^*=(e^{E_i/(k_BT)}-1)^{-1}$ the ratio $(1+n_i^*)/n_i^*$ equals $e^{E_i/(k_BT)}$. Thus $s'(n_i^*)=E_i/(k_BT)$. Strict concavity puts every other occupation below the tangent, including the zero endpoint. Summing for a finite collection of modes gives

$$
\frac{S(n)-S(n^*)}{k_B}
\le\sum_i s'(n_i^*)(n_i-n_i^*)
=\frac{\sum_i E_i n_i-\sum_i E_i n_i^*}{k_BT}=0.
$$

Equality requires every $n_i=n_i^*$. In the continuum the same nonnegative tangent deficit integrates to zero only for equality almost everywhere, assuming finite energy and entropy densities. This identifies the equilibrium selected by **Plasma Ergodic Mixing** <Ref id="22.1.2" label="§22.1.2" />.

**II. Modes per unit volume**

In a periodic cube of side $L$ adjacent wavevectors differ by $2\pi/L$ along each axis. Dividing the shell volume by the volume per wavevector, multiplying by two polarizations and dividing by $L^3$ gives in the continuum limit

$$
g(\nu)\,\mathrm d\nu
=\frac{2}{L^3}\frac{4\pi k^2\,\mathrm dk}{(2\pi/L)^3}
=\frac{k^2\,\mathrm dk}{\pi^2}
=\frac{(2\pi\nu/c)^2(2\pi/c)}{\pi^2}\,\mathrm d\nu
=\frac{8\pi\nu^2}{c^3}\,\mathrm d\nu.
$$

**III. Photon count**

With $u=h_{\rm P}\nu/(k_BT)$, the product $\nu^2\,\mathrm d\nu$ becomes $(k_BT/h_{\rm P})^3 u^2\,\mathrm du$. For $u>0$ the geometric series gives $(e^u-1)^{-1}=\sum_{m=1}^\infty e^{-mu}$. Nonnegative terms permit termwise integration. Two integrations by parts give

$$
\int_0^\infty u^2e^{-mu}\,\mathrm du
=\left[-\frac{u^2e^{-mu}}m\right]_0^\infty
+\frac2m\int_0^\infty ue^{-mu}\,\mathrm du
=\frac2{m^2}\int_0^\infty e^{-mu}\,\mathrm du
=\frac2{m^3},
$$

since both $ue^{-mu}$ and $u^2e^{-mu}$ vanish at both endpoints. Therefore

$$
n_\gamma=\int_0^\infty g(\nu)n^*(\nu)\,\mathrm d\nu
=\frac{8\pi}{c^3}\left(\frac{k_BT}{2\pi\hbar}\right)^3
\sum_{m=1}^\infty\frac2{m^3}
=\frac{2\zeta(3)}{\pi^2}\left(\frac{k_BT}{\hbar c}\right)^3.
$$

This fixes the equilibrium photon inventory entering **Recombination Decoupling Transition** <Ref id="22.1.1" label="§22.1.1" />.

Q.E.D.

**In Plain English:**  
Section 22.1.3.1 formalizes the properties of the QBD proof regarding blackbody entropy maximum.

---

### 22.1.4 Lemma: Atomic Recombination Branching {#22.1.4}

:::info[**Ground-State Completion Probability via Competing Atomic Rates**]
:::

Let an excited hydrogen atom have frozen success rate $A=\Lambda_{2s}+\Lambda_\alpha$ and photoionization rate $B=\beta_B$, where $\Lambda_\alpha=8\pi H/(\lambda_\alpha^3 n_{1s})$ for ground-state density $n_{1s}>0$, $H,\lambda_\alpha,\Lambda_{2s}>0$ and $\beta_B\ge0$. Then under independent exponential exit clocks the completion probability is

$$
C=\frac{\Lambda_{2s}n_{1s}+8\pi H/\lambda_\alpha^3}
{(\Lambda_{2s}+\beta_B)n_{1s}+8\pi H/\lambda_\alpha^3},
$$

with continuous extension $C=1$ at $n_{1s}=0$.

**In Plain English:**  
Section 22.1.4 formalizes the properties of the QBD lemma regarding atomic recombination branching.

---

### 22.1.4.1 Proof: Atomic Recombination Branching {#22.1.4.1}

:::tip[**Completion via Radiative Escape in Competition with Photoionization**]
:::

**I. First exit**

For elapsed atomic time $u$ the probability of neither exit is the product $e^{-Au}e^{-Bu}=e^{-(A+B)u}$. Success in the next $\mathrm du$ has conditional probability $A\,\mathrm du+o(\mathrm du)$. Its integrated probability is

$$
C=\int_0^\infty A e^{-(A+B)u}\,\mathrm du
=\left[-\frac A{A+B}e^{-(A+B)u}\right]_0^\infty
=0+\frac A{A+B}.
$$

**II. Regular expression**

Put $K=8\pi H/\lambda_\alpha^3>0$. Multiplying both parts of the fraction by $n_{1s}$ gives

$$
C=\frac{\Lambda_{2s}+K/n_{1s}}{\Lambda_{2s}+\beta_B+K/n_{1s}}
=\frac{\Lambda_{2s}n_{1s}+K}{\Lambda_{2s}n_{1s}+K+\beta_B n_{1s}}.
$$

The denominator exceeds or equals the positive numerator. At zero neutral density the ratio tends to $K/K=1$, so $0<C\le1$ throughout the closed physical range.

**III. Frozen rates**

For time-dependent hazards the survival function solves $S'=-(A+B)S$ with $S(0)=1$. Integration of $(\ln S)'$ gives $S(u)=\exp[-\int_0^u(A(v)+B(v))\,\mathrm dv]$. The completion probability is then $\int_0^\infty A(u)S(u)\,\mathrm du$. Using the preceding rational expression at each redshift freezes the cosmological rates over a single atomic exit against the Planck photon bath (**Blackbody Entropy Maximum** <Ref id="22.1.3" label="§22.1.3" />), supplying the regularized branching factor for **Recombination Decoupling Transition** <Ref id="22.1.1" label="§22.1.1" />.

Q.E.D.

**In Plain English:**  
Section 22.1.4.1 formalizes the properties of the QBD proof regarding atomic recombination branching.

---

### 22.1.5 Lemma: Peebles Recombination Kinetics {#22.1.5}

:::info[**Physical Ionization Interval and Matter Temperature via Coupled Hydrogen Kinetics**]
:::

Let $H,n_H,T_\gamma=T_0/a$ be smooth and positive on a finite interval with neutral helium, conserved comoving hydrogen and the case-B and Compton coefficients below, and assume the frozen-branching model

$$
\begin{aligned}
n_e=n_p&=x_en_H,\qquad n_{1s}=(1-x_e)n_H,\qquad 0\le x_{e,i}\le1,\\
\dot n_e+3Hn_e&=C\beta_B n_{1s}e^{-E_\alpha/(k_BT_\gamma)}-C\alpha_B n_en_p,\\
\dot T_m&=-2HT_m+\Gamma_C(T_\gamma-T_m),\qquad 0<T_{m,i}\le T_{\gamma,i}.
\end{aligned}
$$

Then the solution from $t_i$ satisfies

$$
\dot x_e=C\left[\beta_B(1-x_e)e^{-E_\alpha/(k_BT_\gamma)}
-\alpha_B n_H x_e^2\right],\qquad
0<x_e(t)<1,\quad
T_{m,i}(a_i/a)^2\le T_m(t)\le T_\gamma(t)
\quad(t>t_i).
$$

**In Plain English:**  
Section 22.1.5 formalizes the properties of the QBD lemma regarding peebles recombination kinetics.

---

### 22.1.5.1 Proof: Peebles Recombination Kinetics {#22.1.5.1}

:::tip[**Physical Bounds via Hydrogen Balance and Compton Heat Exchange**]
:::

**I. Background and particle counts**

Write $H_0=hH_{100}$, $H_{100}=100\,\mathrm{km\,s^{-1}\,\mathrm{Mpc}^{-1}}$, $\omega_j=h^2\Omega_j$ and $\rho_{100}=3H_{100}^2/(8\pi G)$. Here densities used for counting baryons are mass densities. For $u=1+z=a^{-1}$, assume flat expansion with radiation, baryons, cold relics and vacuum. Since $\omega_m=\omega_b+\omega_c$ and $\Omega_\Lambda=1-(\omega_m+\omega_r)/h^2$,

$$
H^2=H_0^2(\Omega_r u^4+\Omega_m u^3+\Omega_\Lambda)
=H_{100}^2[\omega_r u^4+\omega_m u^3+h^2-\omega_r-\omega_m].
$$

With $Y_p$ the helium mass fraction and masses $m_p,4m_p$ per hydrogen and helium nucleus, $\rho_b=\omega_b\rho_{100}u^3$ gives

$$
n_H=\frac{(1-Y_p)\omega_b\rho_{100}}{m_p}u^3,\qquad
f_{\rm He}=\frac{n_{\rm He}}{n_H}
=\frac{Y_p\rho_b/(4m_p)}{(1-Y_p)\rho_b/m_p}
=\frac{Y_p}{4(1-Y_p)}.
$$

**II. Supplied rates and the electron equation**

Let $E_I=13.605693\,\mathrm{eV}$, $E_\alpha=3E_I/4$, $\lambda_\alpha=121.567\,\mathrm{nm}$ and $\Lambda_{2s}=8.22458\,\mathrm{s}^{-1}$. Use the effective hydrogen fit and Compton coupling

$$
\begin{aligned}
t_4&=T_m/(10^4\,\mathrm K),&
\alpha_B&=\frac{4.309\times10^{-19}t_4^{-0.6166}}{1+0.6703t_4^{0.5300}}\,\mathrm{m^3\,s^{-1}},\\
\Phi(T)&=\left(\frac{m_e k_BT}{2\pi\hbar^2}\right)^{3/2},&
\beta_B&=\alpha_B\Phi(T_\gamma)e^{-E_I/(4k_BT_\gamma)},\\
\Gamma_C&=\frac{8\sigma_T a_{\mathrm{rad}}T_\gamma^4}{3m_ec}
\frac{x_e}{1+x_e+f_{\rm He}}.
\end{aligned}
$$

The radiation constant is $a_{\rm rad}$. Hydrogen conservation gives $\dot n_H=-3Hn_H$, so

$$
\begin{aligned}
\dot n_e+3Hn_e
&=n_H\dot x_e+x_e(\dot n_H+3Hn_H)=n_H\dot x_e\\
&=C[\beta_B(1-x_e)n_H e^{-E_\alpha/(k_BT_\gamma)}
-\alpha_B x_e^2 n_H^2].
\end{aligned}
$$

Division by $n_H>0$ gives the claimed equation. The regular branching factor remains positive even at full ionization (**Atomic Recombination Branching** <Ref id="22.1.4" label="§22.1.4" />).

**III. Invariant region and continuation**

On any interval with positive $T_m$, the two faces have inward derivatives

$$
\dot x_e\big|_{x_e=0}=C\beta_B e^{-E_\alpha/(k_BT_\gamma)}>0,\qquad
\dot x_e\big|_{x_e=1}=-\alpha_B n_H<0.
$$

A first contact from the interior with the lower face would require a nonpositive derivative, and contact with the upper face a nonnegative derivative. The signs exclude both and move initial boundary data inward. While $0\le x_e\le1$, $\Gamma_C\ge0$. At $T_m=T_\gamma$ the derivative of the difference is $-2HT_\gamma-(-HT_\gamma)=-HT_\gamma<0$, excluding an upward crossing. Thus

$$
\frac d{dt}(a^2T_m)=a^2(2HT_m+\dot T_m)=a^2\Gamma_C(T_\gamma-T_m)\ge0.
$$

Integration gives $a^2T_m\ge a_i^2T_{m,i}>0$. Together these estimates exclude a first exit through any face. On the finite interval the lower temperature bound is positive, all denominators stay positive and the state derivatives of the right side are bounded on the resulting compact region. Local existence and uniqueness therefore extend to the entire interval.

**IV. Initial data and direction of integration**

At $T_{m,i}=T_{\gamma,i}=T_i$ impose initial rate balance. Cancelling $C\alpha_B$ and adding the excitation energies $E_I/4+3E_I/4=E_I$ gives

$$
\frac{x_i^2}{1-x_i}=\frac{\Phi(T_i)}{n_H(z_i)}e^{-E_I/(k_BT_i)}=:S_i,\qquad
x_i^2+S_ix_i-S_i=0.
$$

The negative root is inadmissible. Rationalizing the positive root gives

$$
x_i=\frac{\sqrt{S_i^2+4S_i}-S_i}{2}
=\frac{2S_i}{\sqrt{S_i^2+4S_i}+S_i}
=\frac2{1+\sqrt{1+4/S_i}}.
$$

Finally $\dot z=-\dot a/a^2=-(1+z)H$, so $(x_e',T_m')=-(\dot x_e,\dot T_m)/[(1+z)H]$ for primes denoting redshift derivatives. The computation integrates toward decreasing redshift without clipping either state against the thermal photon inventory (**Blackbody Entropy Maximum** <Ref id="22.1.3" label="§22.1.3" />).

Q.E.D.

**In Plain English:**  
Section 22.1.5.1 formalizes the properties of the QBD proof regarding peebles recombination kinetics.

---

### 22.1.5.2 Calculation: Ionization Fraction Evolution {#22.1.5.2}

:::note[**Ionization History and Initial-Condition Sensitivity via Radau Integration**]
:::

Verification of **Peebles Recombination Kinetics** <Ref id="22.1.5.1" label="§22.1.5.1" /> is based on the following protocols:

1.  **Initialization:** The Planck benchmark REF uses $(\omega_b,\omega_c,Y_p)=(0.02237,0.1200,0.248)$. L01 and L10 use the linked excess-only densities and helium fractions at bottleneck thresholds $0.1$ and $1$, respectively. All runs use $h=0.6736$, $T_0=2.7255\,\mathrm K$ and $\omega_r=2.47\times10^{-5}(1+0.2271\times3.046)$.
2.  **Execution:** NumPy and SciPy evaluate the case-B fit and atomic branching factor (**Atomic Recombination Branching** <Ref id="22.1.4" label="§22.1.4" />), integrate the coupled equations to $z=500$ and locate the $x_e=0.5$ and $0.1$ thresholds. The solver changes relative tolerance from $10^{-7}$ to $10^{-9}$ at $z_i=1600$ and repeats the tighter run from $1800$.
3.  **Metric:** The maximum relative change under tolerance refinement across the five reported diagnostics must stay below $10^{-5}$. The start shift is reported separately. The physical bounds are checked at 4401 samples. The value at $600$ is a finite-redshift measurement of the model solution.

```python
# §22.1.5.2 — Ionization Fraction Evolution
from pathlib import Path

import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import brentq

# SI units. Physical densities are omega_j = Omega_j h^2.
c, kb, hbar = 2.99792458e8, 1.380649e-23, 1.054571817e-34
me, mp, G = 9.1093837e-31, 1.6726219e-27, 6.67430e-11
sigma, arad = 6.6524587e-29, 7.5657e-16
ion, wave, decay = 13.605693*1.602176634e-19, 121.567e-9, 8.22458
T0, h = 2.7255, 0.6736
H100 = 1e5 / 3.085677581e22
rho100 = 3*H100**2 / (8*np.pi*G)
wr = 2.47e-5 * (1 + 0.2271*3.046)
photons = 2*1.202056903159594/np.pi**2 * (kb*T0/(hbar*c))**3
wb_link = mp*6.10575086397e-10*photons/rho100
wc_link = wb_link * (1.6*np.pi/0.938272)
runs = {"REF": (0.02237, 0.1200, 0.248),
        "L01": (wb_link, wc_link, 0.2483765279),
        "L10": (wb_link, wc_link, 0.2368548369)}


def history(tag, start=1600, tol=1e-9):
    wb, wc, Y = runs[tag]
    wm = wb + wc
    fHe = Y/(4*(1-Y))

    def H(z):
        return H100*np.sqrt(wr*(1+z)**4 + wm*(1+z)**3 + (h*h-wr-wm))

    def hydrogen(z):
        return (1-Y)*wb*rho100/mp*(1+z)**3

    def phase(T):
        return (me*kb*T/(2*np.pi*hbar**2))**1.5

    def rhs(z, state):
        x, Tm = state
        Tg, rate, n = T0*(1+z), H(z), hydrogen(z)
        t4 = Tm/1e4
        alpha = 4.309e-19*t4**(-0.6166)/(1+0.6703*t4**0.5300)
        beta = alpha*phase(Tg)*np.exp(-ion/(4*kb*Tg))
        neutral = n*(1-x)
        escape = 8*np.pi*rate/wave**3
        C = (decay*neutral+escape)/((decay+beta)*neutral+escape)
        dx = C*(beta*(1-x)*np.exp(-3*ion/(4*kb*Tg))-alpha*n*x*x)
        gamma = 8*sigma*arad*Tg**4*x/(3*me*c*(1+x+fHe))
        dT = -2*rate*Tm + gamma*(Tg-Tm)
        return np.array([dx, dT])/(-(1+z)*rate)

    Ti = T0*(1+start)
    S = phase(Ti)*np.exp(-ion/(kb*Ti))/hydrogen(start)
    xi = 2/(1+np.sqrt(1+4/S))
    sol = solve_ivp(rhs, (start, 500), [xi, Ti], method="Radau",
                    rtol=tol, atol=tol/100, dense_output=True)
    if not sol.success:
        raise RuntimeError(sol.message)
    x, T = sol.sol(np.linspace(500, start, 4401))
    if not (np.all((x > 0) & (x <= 1)) and np.all(T > 0)):
        raise ArithmeticError("Unphysical sample")
    return sol.sol, H, hydrogen, rhs


def diagnostics(tag, start, tol):
    sol, H, n, rhs = history(tag, start, tol)
    half, tenth = [brentq(lambda z: sol(z)[0]-level, 500, start)
                   for level in (0.5, 0.1)]
    return np.array([half, tenth, sol(600)[0], *sol(1090)])


if __name__ == "__main__":
    lines = ["ID    omega_b     omega_c      Y_p        Omega_Lambda",
             *[f"{tag}  {b:.9f} {d:.9f} {Y:.9f}  {1-(b+d+wr)/h**2:.9f}"
               for tag, (b, d, Y) in runs.items()],
             "ID   start   z(0.5)     z(0.1)      xe(600)     xe(1090)   Tm(1090) K"]
    for tag in runs:
        coarse = diagnostics(tag, 1600, 1e-7)
        base = diagnostics(tag, 1600, 1e-9)
        early = diagnostics(tag, 1800, 1e-9)
        for start, row in [(1600, base), (1800, early)]:
            a, b, x, y, T = row
            lines.append(f"{tag}  {start}  {a:10.5f} {b:10.5f}  {x:.7e}  {y:.7f}  {T:.5f}")
        err = np.max(abs(coarse/base-1))
        shift = np.max(abs(early/base-1))
        lines.append(f"  max relative change: tolerance {err:.3e}, start {shift:.3e}")
        if not (err < 1e-5 and base[0] > base[1] > 600):
            raise ArithmeticError("Ionization check failed")
    output = "\n".join(lines + ["status: pass"]) + "\n"
    print(output, end="")
    path = Path("code/repo/python/outputs/22.1.5.2.txt")
    if path.parent.is_dir():
        path.write_text(output, encoding="utf8")
```

**Simulation Results:**
```text
ID    omega_b     omega_c      Y_p        Omega_Lambda
REF  0.022370000 0.120000000 0.248000000  0.686135804
L01  0.022331370 0.119634508 0.248376528  0.687026455
L10  0.022331370 0.119634508 0.236854837  0.687026455
ID   start   z(0.5)     z(0.1)      xe(600)     xe(1090)   Tm(1090) K
REF  1600  1273.17975 1062.92699  1.0636358e-03  0.1317987  2973.48441
REF  1800  1273.17975 1062.92699  1.0636358e-03  0.1317987  2973.48441
  max relative change: tolerance 1.004e-07, start 1.358e-09
L01  1600  1273.10677 1062.86103  1.0647030e-03  0.1318865  2973.48446
L01  1800  1273.10677 1062.86103  1.0647030e-03  0.1318865  2973.48446
  max relative change: tolerance 4.355e-08, start 1.064e-09
L10  1600  1273.86653 1063.70780  1.0495359e-03  0.1307776  2973.48434
L10  1800  1273.86653 1063.70780  1.0495359e-03  0.1307776  2973.48434
  max relative change: tolerance 3.005e-08, start 4.665e-10
status: pass
```

**In Plain English:**  
Section 22.1.5.2 formalizes the properties of the QBD calculation regarding ionization fraction evolution.

---

### 22.1.6 Lemma: Photon Decoupling Visibility {#22.1.6}

:::info[**Optical Depth and Unconditional Last-Scattering Probability via Survival**]
:::

Let the positive continuous Thomson rate $\Gamma_{\mathrm{scat}}=c\sigma_T n_Hx_e$ be the intensity of independent scattering events, and let $\tau_l\ge0$ specify the optical depth from today to $z_l$. Then for $z_l\le z_a<z_b\le z_h$ the probability of last scattering in $[z_a,z_b]$ is

$$
e^{-\tau(z_a)}-e^{-\tau(z_b)},\qquad
\tau(z)=\tau_l+\int_{z_l}^z\frac{\Gamma_{\mathrm{scat}}(v)}{(1+v)H(v)}\,\mathrm dv.
$$

**In Plain English:**  
Section 22.1.6 formalizes the properties of the QBD lemma regarding photon decoupling visibility.

---

### 22.1.6.1 Proof: Photon Decoupling Visibility {#22.1.6.1}

:::tip[**Interval Probability via Transmission through the Foreground**]
:::

**I. Transmission**

For physical time $t$, an additional path interval of duration $|\mathrm dt|$ contributes $\Gamma_{\mathrm{scat}}|\mathrm dt|$ to optical depth. With $|\mathrm dt/\mathrm dz|=1/[(1+z)H]$ and $n_e=x_en_H$ (**Peebles Recombination Kinetics** <Ref id="22.1.5" label="§22.1.5" />),

$$
p=\tau'=\frac{c\sigma_T n_H x_e}{(1+z)H},\qquad
\frac{\Gamma_{\mathrm{scat}}}{H}=(1+z)p.
$$

If $U(z)$ is the probability of no intervening collision, independence gives $U(z+\mathrm dz)=U(z)[1-p(z)\,\mathrm dz+o(\mathrm dz)]$. Subtraction and division by $\mathrm dz$ give $U'=-pU$. Since $U(z_l)=e^{-\tau_l}$, integration gives $\ln U(z)=-\tau_l-\int_{z_l}^z p(v)\,\mathrm dv=-\tau(z)$.

**II. Last collision**

The event of no collision between $z_a$ and today contains the event of no collision between $z_b$ and today. Their difference requires a collision in the intervening interval and none later. Its density and probability are

$$
g_z=-U'=p e^{-\tau},\qquad
\int_{z_a}^{z_b}g_z\,\mathrm dz=[-e^{-\tau}]_{z_a}^{z_b}
=e^{-\tau(z_a)}-e^{-\tau(z_b)}.
$$

In particular the retained probability is $M=e^{-\tau_l}-e^{-\tau(z_h)}$. Conditioning on this interval gives $g_z/M$ because its integral is $M/M=1$.

**III. Foreground sensitivity**

Let $P(z)=\int_{z_l}^z p(v)\,\mathrm dv$. Then $g_z=e^{-\tau_l}p e^{-P}$, so changing $\tau_l$ multiplies the unconditioned profile and its integral by the same factor, fixing the visibility measure for **Recombination Decoupling Transition** <Ref id="22.1.1" label="§22.1.1" />. A unity crossing requires $P(z_1)=1-\tau_l$. Since $P'=p>0$, it exists uniquely when $0\le1-\tau_l\le P(z_h)$. Differentiation at an interior root gives $p(z_1)\,\mathrm dz_1/\mathrm d\tau_l=-1$, hence $\mathrm dz_1/\mathrm d\tau_l=-1/p(z_1)<0$.

Q.E.D.

**In Plain English:**  
Section 22.1.6.1 formalizes the properties of the QBD proof regarding photon decoupling visibility.

---

### 22.1.7 Lemma: Visibility Modes {#22.1.7}

:::info[**Redshift and Conformal-Time Visibility Modes via the Expansion Jacobian**]
:::

Let $p,H>0$ be differentiable, $g_z=p e^{-\tau}$ with $\tau'=p$, and $\mathrm d\eta=\mathrm dt/a$. Then the conformal-time density is $g_\eta=Hg_z$ and the respective interior stationary points in redshift coordinates satisfy

$$
p'-p^2=0,\qquad p'-p^2+(H'/H)p=0,
$$

so no interior maximum is common to both densities when $H'>0$.

**In Plain English:**  
Section 22.1.7 formalizes the properties of the QBD lemma regarding visibility modes.

---

### 22.1.7.1 Proof: Visibility Modes {#22.1.7.1}

:::tip[**Distinct Visibility Modes via the Redshift Jacobian**]
:::

**I. Probability measure**

Since $\mathrm dt/\mathrm d\eta=a$ and $\dot z=-(1+z)H$, the chain rule gives $\mathrm dz/\mathrm d\eta=-(1+z)Ha=-H$. For $z_a<z_b$, conformal time runs from $\eta(z_b)$ to $\eta(z_a)$ in the forward direction. The interval probability in **Photon Decoupling Visibility** <Ref id="22.1.6" label="§22.1.6" /> is therefore

$$
\int_{z_a}^{z_b}g_z\,\mathrm dz
=\int_{\eta(z_a)}^{\eta(z_b)}-H g_z\,\mathrm d\eta
=\int_{\eta(z_b)}^{\eta(z_a)}H g_z\,\mathrm d\eta.
$$

Thus $g_\eta(\eta(z))=H(z)g_z(z)$. The decreasing coordinate reverses the order of endpoints and preserves local maxima of the composed function.

**II. Derivatives**

Primes below denote differentiation with respect to redshift, including for the composed density. The product rule gives

$$
g_z'=e^{-\tau}(p'-p\tau')=e^{-\tau}(p'-p^2),\qquad
g_\eta'=H e^{-\tau}[p'-p^2+(H'/H)p].
$$

At a stationary point of $g_z$ the second expression reduces to $H'p e^{-\tau}>0$ when $H'>0$. In the radiation and matter background, $2HH'=H_{100}^2(4\omega_r u^3+3\omega_m u^2)>0$ for $u=1+z>0$, so the two interior modes cannot coincide.

**III. Numerical localization criterion**

Since $n_H\propto u^3$, $p\propto x_e u^2/H$. Taking logarithms and differentiating gives the two slopes

$$
\begin{aligned}
(\ln g_z)'&=\frac{x_e'}{x_e}+\frac2u-\frac{H'}H-p,\\
(\ln g_\eta)'&=(\ln g_z)'+\frac{H'}H
=\frac{x_e'}{x_e}+\frac2u-p.
\end{aligned}
$$

The slopes have the signs of the density derivatives because both densities are positive. A change from positive to negative identifies a local maximum along the recombination trajectory (**Peebles Recombination Kinetics** <Ref id="22.1.5" label="§22.1.5" />). A unique such crossing with positive slope to its left and negative slope to its right gives the global maximum. A finite grid tests that sign pattern and compares the candidate against the sampled profile including both endpoints. It cannot exclude unresolved extrema between nodes.

Q.E.D.

**In Plain English:**  
Section 22.1.7.1 formalizes the properties of the QBD proof regarding visibility modes.

---

### 22.1.7.2 Calculation: Visibility Modes and Optical Depth {#22.1.7.2}

:::note[**Visibility Modes and Optical Depth via Rate Integration and Bracketed Roots**]
:::

Verification of **Visibility Modes** <Ref id="22.1.7.1" label="§22.1.7.1" /> is based on the following protocols:

1.  **Initialization:** NumPy and SciPy reconstruct the same REF, L01 and L10 histories as **Ionization Fraction Evolution** <Ref id="22.1.5.2" label="§22.1.5.2" />. The foreground prescription $\tau_{500}=0.054+0.1(501)p(500)$ supplies a reionization contribution and a residual estimate. The zero-offset column removes both.
2.  **Execution:** Trapezoidal integration accumulates optical depth on ascending redshift grids of spacing $0.1$ and $0.025$. Linear interpolation locates unity. The kinetic derivative supplies both logarithmic slopes. The solver brackets each mode and the rate crossing separately, repeats the initial-redshift test and compares each mode to the full sampled profile.
3.  **Metric:** The maximum direct change in the five redshifts under joint grid and tolerance refinement must be below $0.001$. The direct difference between quadrature and the endpoint probability is measured before normalization and must be below $10^{-6}$. Each run must also straddle unit scattering rate between $900$ and $1050$.

```python
# §22.1.7.2 — Visibility Modes and Optical Depth
from pathlib import Path

import numpy as np
from scipy.integrate import cumulative_trapezoid, solve_ivp
from scipy.optimize import brentq

# SI units. Physical densities are omega_j = Omega_j h^2.
c, kb, hbar = 2.99792458e8, 1.380649e-23, 1.054571817e-34
me, mp, G = 9.1093837e-31, 1.6726219e-27, 6.67430e-11
sigma, arad = 6.6524587e-29, 7.5657e-16
ion, wave, decay = 13.605693*1.602176634e-19, 121.567e-9, 8.22458
T0, h = 2.7255, 0.6736
H100 = 1e5 / 3.085677581e22
rho100 = 3*H100**2 / (8*np.pi*G)
wr = 2.47e-5 * (1 + 0.2271*3.046)
photons = 2*1.202056903159594/np.pi**2 * (kb*T0/(hbar*c))**3
wb_link = mp*6.10575086397e-10*photons/rho100
wc_link = wb_link * (1.6*np.pi/0.938272)
runs = {"REF": (0.02237, 0.1200, 0.248),
        "L01": (wb_link, wc_link, 0.2483765279),
        "L10": (wb_link, wc_link, 0.2368548369)}


def history(tag, start=1600, tol=1e-9):
    wb, wc, Y = runs[tag]
    wm = wb + wc
    fHe = Y/(4*(1-Y))

    def H(z):
        return H100*np.sqrt(wr*(1+z)**4 + wm*(1+z)**3 + (h*h-wr-wm))

    def hydrogen(z):
        return (1-Y)*wb*rho100/mp*(1+z)**3

    def phase(T):
        return (me*kb*T/(2*np.pi*hbar**2))**1.5

    def rhs(z, state):
        x, Tm = state
        Tg, rate, n = T0*(1+z), H(z), hydrogen(z)
        t4 = Tm/1e4
        alpha = 4.309e-19*t4**(-0.6166)/(1+0.6703*t4**0.5300)
        beta = alpha*phase(Tg)*np.exp(-ion/(4*kb*Tg))
        neutral = n*(1-x)
        escape = 8*np.pi*rate/wave**3
        C = (decay*neutral+escape)/((decay+beta)*neutral+escape)
        dx = C*(beta*(1-x)*np.exp(-3*ion/(4*kb*Tg))-alpha*n*x*x)
        gamma = 8*sigma*arad*Tg**4*x/(3*me*c*(1+x+fHe))
        dT = -2*rate*Tm + gamma*(Tg-Tm)
        return np.array([dx, dT])/(-(1+z)*rate)

    Ti = T0*(1+start)
    S = phase(Ti)*np.exp(-ion/(kb*Ti))/hydrogen(start)
    xi = 2/(1+np.sqrt(1+4/S))
    sol = solve_ivp(rhs, (start, 500), [xi, Ti], method="Radau",
                    rtol=tol, atol=tol/100, dense_output=True)
    if not sol.success:
        raise RuntimeError(sol.message)
    x, T = sol.sol(np.linspace(500, start, 4401))
    if not (np.all((x > 0) & (x <= 1)) and np.all(T > 0)):
        raise ArithmeticError("Unphysical sample")
    return sol.sol, H, hydrogen, rhs


def profile(tag, dz, tol, start=1600):
    sol, H, n, rhs = history(tag, start, tol)
    wb, wc, Y = runs[tag]
    grid = np.linspace(500, 1600, round(1100/dz)+1)

    def p(z):
        return n(z)*sol(z)[0]*sigma*c/((1+z)*H(z))

    def slope(z, conformal):
        state = sol(z)
        u = 1+z
        dlogH = (4*wr*u**3 + 3*(wb+wc)*u**2)/(2*(H(z)/H100)**2)
        return rhs(z, state)[0]/state[0]+2/u-p(z)-(0 if conformal else dlogH)

    opacity = p(grid)
    tau = cumulative_trapezoid(opacity, grid, initial=0)
    offset = 0.054+0.1*501*opacity[0]
    g = opacity*np.exp(-tau-offset)
    mass = np.exp(-offset)-np.exp(-tau[-1]-offset)
    error = abs(np.trapezoid(g, grid)-mass)

    def mode(conformal):
        values = slope(grid, conformal)
        flips = np.flatnonzero(np.diff(np.signbit(values)))
        if len(flips) != 1 or not values[0] > 0 > values[-1]:
            raise ArithmeticError("Inspect competing modes")
        i = flips[0]
        root = brentq(lambda z: slope(z, conformal), grid[i], grid[i+1])
        sample = g*H(grid) if conformal else g
        if abs(grid[np.argmax(sample)]-root) > dz:
            raise ArithmeticError("Grid maximum disagrees")
        return root

    ratio = opacity*(1+grid)
    if not np.all(np.diff(ratio) > 0) or not offset < 1 < tau[-1]:
        raise ArithmeticError("Check unity brackets")
    rate = brentq(lambda z: (1+z)*p(z)-1, 500, 1600)
    epochs = [np.interp(1-offset, tau, grid), np.interp(1, tau, grid),
              mode(False), mode(True), rate]
    return np.array(epochs), offset, mass, error, 1051*p(1050), 901*p(900)


if __name__ == "__main__":
    lines = ["ID   tau500   integral   tau=1     no offset   z-mode    eta-mode   rate=1"]
    for tag in runs:
        coarse = profile(tag, 0.1, 1e-7)[0]
        fine, offset, mass, error, high, low = profile(tag, 0.025, 1e-9)
        early = profile(tag, 0.025, 1e-9, 1800)[0]
        change = np.max(abs(coarse-fine))
        shift = np.max(abs(early-fine))
        lines.append(f"{tag} {offset:.6f} {mass:.6f} " + " ".join(f"{z:10.5f}" for z in fine))
        lines.append(f"  max |dz|: refinement {change:.3e}, start {shift:.3e}")
        lines.append(f"  integral error {error:.3e}, rate/H at 1050, 900: {high:.6f} {low:.6f}")
        if not (error < 1e-6 and change < 0.001 and high > 1 > low):
            raise ArithmeticError("Visibility check failed")
    output = "\n".join(lines + ["status: pass"]) + "\n"
    print(output, end="")
    path = Path("code/repo/python/outputs/22.1.7.2.txt")
    if path.parent.is_dir():
        path.write_text(output, encoding="utf8")
```

**Simulation Results:**
```text
ID   tau500   integral   tau=1     no offset   z-mode    eta-mode   rate=1
REF 0.056449 0.945115 1086.05905 1090.96791 1079.37258 1089.69592  903.66255
  max |dz|: refinement 1.964e-05, start 3.059e-08
  integral error 4.849e-09, rate/H at 1050, 900: 7.982213 0.945614
L01 0.056449 0.945115 1086.09142 1091.00103 1079.39713 1089.72494  903.68150
  max |dz|: refinement 1.128e-05, start 2.564e-08
  integral error 4.847e-09, rate/H at 1050, 900: 7.978782 0.945344
L10 0.056451 0.945113 1085.63646 1090.53618 1079.05129 1089.34036  903.40920
  max |dz|: refinement 1.914e-05, start 1.176e-08
  integral error 4.879e-09, rate/H at 1050, 900: 8.026784 0.949245
status: pass
```

**In Plain English:**  
Section 22.1.7.2 formalizes the properties of the QBD calculation regarding visibility modes and optical depth.

---

### 22.1.8 Proof: Recombination Decoupling Transition {#22.1.8}

:::tip[**Recombination Decoupling via the Thermal Photon Count, Ionization Bounds and Last-Scattering Measure**]
:::

**I. Thermal input and density calibration**

Number-changing relaxation at fixed $\nu/T_\gamma$ selects the Planck occupation in the complete-relaxation limit (**Plasma Ergodic Mixing** <Ref id="22.1.2" label="§22.1.2" />). After preparation, free redshifting preserves that spectrum if the occupation is conserved along each ray. Indeed $\nu a=\nu_0$ and $T_\gamma a=T_0$ imply $h_{\rm P}\nu/(k_BT_\gamma)=h_{\rm P}\nu_0/(k_BT_0)$. The photon count then scales as $n_\gamma(T_\gamma)=n_{\gamma,0}a^{-3}$ (**Blackbody Entropy Maximum** <Ref id="22.1.3" label="§22.1.3" />).

For the linked histories denote the baryon-to-photon ratio by $\eta_B$ to distinguish it from conformal time. With $\eta_B=6.10575086397\times10^{-10}$ (**Sakharov Compliance** <Ref id="20.2.1" label="§20.2.1" />), the present baryon density is $m_p\eta_B n_{\gamma,0}$. In SI units the numerical steps are

$$
\begin{aligned}
n_{\gamma,0}
&=\frac{2\zeta(3)}{\pi^2}
\left(\frac{1.380649\times10^{-23}(2.7255)}
{1.054571817\times10^{-34}(2.99792458\times10^8)}\right)^3
\,\mathrm m^{-3}\approx4.10726849\times10^8\,\mathrm m^{-3},\\
\rho_{100}
&=\frac{3(10^5/(3.085677581\times10^{22}))^2}{8\pi(6.67430\times10^{-11})}
\,\mathrm{kg\,m^{-3}}\approx1.87834\times10^{-26}\,\mathrm{kg\,m^{-3}},\\
\omega_b&=\frac{m_p\eta_B n_{\gamma,0}}{\rho_{100}}
\approx\frac{(1.6726219\times10^{-27})(6.105750864\times10^{-10})(4.10726849\times10^8)}
{1.87834\times10^{-26}}\approx0.0223314.
\end{aligned}
$$

With relic excess $A=Y_B$, the full density ratio is $(m_{B_4}/m_p)(1+2y_\infty/A)$. The excess-only runs omit the residual pair term. Using the selected mass in GeV gives $\omega_c=\omega_b(1.6\pi/0.938272)\approx0.0223313702(5.35723995)\approx0.11963451$. The two helium fractions retain the separate bottleneck choices.

**II. Free electrons and transmission**

The atomic probability extends to $x_e=1$ (**Atomic Recombination Branching** <Ref id="22.1.4" label="§22.1.4" />). Consequently the inward boundary signs and temperature bounds apply even at full initial ionization (**Peebles Recombination Kinetics** <Ref id="22.1.5" label="§22.1.5" />). With $x_e>0$ and $n_H>0$ the positive rate $c\sigma_Tn_H x_e$ gives $p>0$. The no-collision probability solves $U'=-pU$ with $U(z_l)=e^{-\tau_l}$, hence

$$
U(z)=e^{-\tau_l}e^{-\int_{z_l}^z p(v)\,\mathrm dv}=e^{-\tau(z)},\qquad
\int_{z_l}^{z_h}g_z\,\mathrm dz=U(z_l)-U(z_h)
$$

by **Photon Decoupling Visibility** <Ref id="22.1.6" label="§22.1.6" />.

**III. Distinct criteria**

The conversion $g_\eta=Hg_z$ gives $g_\eta'=H'g_z+Hg_z'$. At an interior maximum of $g_z$ this is $H'g_z>0$ under the stated sign condition (**Visibility Modes** <Ref id="22.1.7" label="§22.1.7" />). Thus the conformal-time mode used for acoustic projection and the redshift mode are distinct. Optical-depth unity instead imposes $\int_{z_l}^{z_1}p\,\mathrm dz=1-\tau_l$, while instantaneous rate equality imposes $p(z_\Gamma)=1/(1+z_\Gamma)$. The former varies with the foreground offset and the latter is independent of it.

Q.E.D.

**In Plain English:**  
Section 22.1.8 formalizes the properties of the QBD proof regarding recombination decoupling transition.

---

### 22.2.1 Theorem: Angular Power Spectrum Acoustic Peaks {#22.2.1}

:::info[**Visibility-Averaged Silk Damping and CMB Acoustic Peaks via Coupled Einstein-Boltzmann Projection**]
:::

Let $z_*$ be the redshift of the conformal-time visibility maximum in an expanding flat radiation, matter, and vacuum background with Peebles ionization history $x_e(z)$, visibility $g_z(z)$, inertia ratio $\mathcal R = 3\rho_b/(4\rho_\gamma)$, and sound speed $c_s = c/\sqrt{3(1 + \mathcal R)}$. Then the comoving acoustic scale projects to $\theta_* = r_s/D_M$ and $\ell_* = \pi/\theta_*$, visibility-averaged Silk damping satisfies $\mathcal D_{\mathrm{vis}}(k) = \int g_z(z)\exp[-k^2 r_D^2(z)]\,\mathrm dz / \int g_z(z)\,\mathrm dz > \exp[-k^2\langle r_D^2\rangle]$, and projecting the coupled Newtonian-gauge Einstein-Boltzmann sources $(\Theta_0 + \Psi, v_b, \Psi' - \Phi')$ through the line-of-sight integral

$$
\Delta_\ell(k) = \int \Big\{g_\eta(\eta)\big[(\Theta_0 + \Psi)j_\ell(kd) + v_b j_\ell'(kd)\big] + e^{-\tau}(\Psi' - \Phi')j_\ell(kd)\Big\}\,\mathrm d\eta, \qquad
C_\ell = 4\pi \int \mathcal P_{\mathcal R}(k)\lvert\Delta_\ell(k)\rvert^2\,\mathrm d\ln k,
$$

directly locates the first three acoustic peaks at $\ell = 220, 530, 810$ with $H_1/H_2 = 2.284$ and $H_1/H_3 = 2.375$ for the locked Chapter 19-21 inventory ($2.288, 2.376$ for REF).

**In Plain English:**  
Section 22.2.1 formalizes the properties of the QBD theorem regarding angular power spectrum acoustic peaks.

---

### 22.2.2 Lemma: Gravitational and Radiation Competing Forces {#22.2.2}

:::info[**Driven Monopole Equation via Momentum Exchange in Tight Coupling**]
:::

Let $k>0$, $c=1$, $\mathcal H=a'/a$ with primes denoting conformal-time derivatives, and let the photon monopole $\Theta_0=\delta_\gamma/4$ and scalar velocities obey the Newtonian-gauge moments below with negligible baryon pressure and photon quadrupole. Then in the common-velocity limit with $\mathcal R\propto a$ the monopole satisfies

$$
\Theta_0''+B\Theta_0'+k^2c_s^2\Theta_0=F,\qquad
B=\frac{\mathcal R'}{1+\mathcal R},\quad
c_s^2=\frac1{3(1+\mathcal R)},\quad
F=-\frac{k^2}3\Psi-\Phi''-B\Phi'.
$$

**In Plain English:**  
Section 22.2.2 formalizes the properties of the QBD lemma regarding gravitational and radiation competing forces.

---

### 22.2.2.1 Proof: Gravitational and Radiation Competing Forces {#22.2.2.1}

:::tip[**Acoustic Propagation via Cancellation of the Internal Drag Forces**]
:::

**I. Moment convention**

Write the metric as $a^2[-(1+2\Psi)\mathrm d\eta^2+(1+2\Phi)\mathrm d\mathbf x^2]$ to first order. The spatial potential convention fixes the sign in the continuity equation. With positive conformal opacity $\chi=-\mathrm d\tau/\mathrm d\eta=a n_e\sigma_T$ (**Photon Decoupling Visibility** <Ref id="22.1.6" label="§22.1.6" />), assume

$$
\begin{aligned}
\Theta_0'&=-kv_\gamma/3-\Phi',\\
v_\gamma'&=k\Theta_0+k\Psi+\chi(v_b-v_\gamma),\\
v_b'&=-\mathcal H v_b+k\Psi+\chi(v_\gamma-v_b)/\mathcal R .
\end{aligned}
$$

The density laws $\rho_b=\rho_{b,0}a^{-3}$ and $\rho_\gamma=\rho_{\gamma,0}a^{-4}$ give $\mathcal R=ba$ with $b=3\rho_{b,0}/(4\rho_{\gamma,0})$, so $\mathcal R'=ba'=\mathcal H\mathcal R$.

**II. Common velocity**

Multiplying the baryon equation by $\mathcal R$ and adding the photon equation gives

$$
\begin{aligned}
v_\gamma'+\mathcal R v_b'
&=k\Theta_0+(1+\mathcal R)k\Psi-\mathcal H\mathcal R v_b
+\chi[(v_b-v_\gamma)+(v_\gamma-v_b)]\\
&=k\Theta_0+(1+\mathcal R)k\Psi-\mathcal R'v_b .
\end{aligned}
$$

Taking the zero-slip limit after cancellation gives $(1+\mathcal R)v'=k\Theta_0+(1+\mathcal R)k\Psi-\mathcal R'v$. This order permits finite momentum exchange as the slip tends to zero. Differentiating the continuity equation and using $kv/3=-\Theta_0'-\Phi'$ gives

$$
\begin{aligned}
\Theta_0''&=-kv'/3-\Phi''\\
&=-\frac{k^2\Theta_0}{3(1+\mathcal R)}-\frac{k^2}3\Psi
+B\frac{kv}{3}-\Phi''\\
&=-k^2c_s^2\Theta_0-\frac{k^2}3\Psi-B\Theta_0'-B\Phi'-\Phi''.
\end{aligned}
$$

Moving the two terms containing $\Theta_0$ and $\Theta_0'$ to the left gives the stated equation.

**III. Variable loading and forcing**

For continuous coefficients set $Y=(\Theta_0,\Theta_0')^{\mathsf T}$, $f=(0,F)^{\mathsf T}$ and

$$
M=\begin{pmatrix}0&1\\-k^2c_s^2&-B\end{pmatrix},\qquad
Y'=MY+f.
$$

Let $U(\eta,s)$ solve $\partial_\eta U=M(\eta)U$ with $U(s,s)=I$. The candidate

$$
Y(\eta)=U(\eta,\eta_i)Y_i+\int_{\eta_i}^{\eta}U(\eta,s)f(s)\,\mathrm ds
$$

has value $IY_i+0$ at $\eta_i$. Differentiation gives $MU(\eta,\eta_i)Y_i+U(\eta,\eta)f(\eta)+M\int_{\eta_i}^{\eta}U(\eta,s)f(s)\,\mathrm ds=MY+f$. Uniqueness for the linear initial-value problem fixes this solution. The driving history thus enters independently of the integrated sound speed in **Angular Power Spectrum Acoustic Peaks** <Ref id="22.2.1" label="§22.2.1" />.

Q.E.D.

**In Plain English:**  
Section 22.2.2.1 formalizes the properties of the QBD proof regarding gravitational and radiation competing forces.

---

### 22.2.3 Lemma: Comoving Sound Horizon Scale {#22.2.3}

:::info[**Sound Horizon via Exact Matter-Radiation Integration and Positive Tail Bounds**]
:::

Let $a_*=(1+z_*)^{-1}$, $\omega_j=h^2\Omega_j$, $b=3\omega_b/(4\omega_\gamma)>0$, $q=b\omega_r/\omega_m$, $R_*=ba_*$ and $H^2=H_{100}^2a^{-4}(\omega_r+\omega_ma+\omega_\Lambda a^4)$ with $\omega_r,\omega_m>0$ and $\omega_\Lambda\ge0$. Then the sound horizon $r_s=\int_{z_*}^\infty c_s\,\mathrm dz/H$ satisfies

$$
\begin{aligned}
r_s^{(0)}&=\frac{2c}{H_{100}\sqrt{3b\omega_m}}
\ln\frac{\sqrt{R_*+q}+\sqrt{1+R_*}}{\sqrt q+1},\\
0&\le r_s^{(0)}-r_s\le r_s^{(0)}\frac{\omega_\Lambda a_*^4}{2\omega_r},
\end{aligned}
$$

where $r_s^{(0)}$ omits vacuum in the integrand at fixed physical matter and radiation densities.

**In Plain English:**  
Section 22.2.3 formalizes the properties of the QBD lemma regarding comoving sound horizon scale.

---

### 22.2.3.1 Proof: Comoving Sound Horizon Scale {#22.2.3.1}

:::tip[**Logarithmic Horizon Formula via the Baryon Loading Variable**]
:::

**I. Comoving distance**

Restore $c$ in the speed from **Gravitational and Radiation Competing Forces** <Ref id="22.2.2" label="§22.2.2" />. A sound ray covers comoving distance $c_s\,\mathrm dt/a$. Since $1+z=1/a$, $\mathrm dz=-\mathrm da/a^2=-H\,\mathrm dt/a$. The limits $z_*,\infty$ correspond to $a_*,0$. Thus

$$
r_s=\frac{c}{\sqrt3 H_{100}}\int_0^{a_*}
\frac{\mathrm da}{\sqrt{1+ba}\sqrt{\omega_r+\omega_ma+\omega_\Lambda a^4}}.
$$

**II. Logarithmic primitive**

For $\omega_\Lambda=0$ write $u=ba$. Then $\mathrm da=\mathrm du/b$ and $\omega_r+\omega_ma=(\omega_m/b)(u+q)$. The constant outside the new integral is $c\sqrt{b/\omega_m}/(\sqrt3 bH_{100})=c/(H_{100}\sqrt{3b\omega_m})$. With $s=\sqrt{u+q}$ and $t=\sqrt{1+u}$,

$$
\frac{\mathrm d}{\mathrm du}2\ln(s+t)
=\frac{2}{s+t}\left(\frac1{2s}+\frac1{2t}\right)
=\frac{t+s}{st(s+t)}=\frac1{\sqrt{(u+q)(1+u)}}.
$$

The upper limit $u=R_*$ contributes $2\ln(\sqrt{R_*+q}+\sqrt{1+R_*})$ and the lower limit contributes $2\ln(\sqrt q+1)$. Subtraction gives the asserted logarithm.

**III. Vacuum correction and high-redshift tail**

Put $y=\omega_\Lambda a^4/(\omega_r+\omega_ma)$. Relative to the vacuum-free integrand the omitted fraction is

$$
0\le1-\frac1{\sqrt{1+y}}
=\frac{y}{\sqrt{1+y}(1+\sqrt{1+y})}
\le\frac y2\le\frac{\omega_\Lambda a_*^4}{2\omega_r}.
$$

Multiplication by the positive vacuum-free integrand and integration gives the bound. For a finite cutoff $z_{\max}>z_*$, $H(z)\ge H_{100}\sqrt{\omega_r}(1+z)^2$ and $0<c_s\le c/\sqrt3$. Consequently

$$
0<\int_{z_{\max}}^\infty\frac{c_s}{H}\,\mathrm dz
\le\frac{c}{H_{100}\sqrt{3\omega_r}}
\left[-\frac1{1+z}\right]_{z_{\max}}^\infty
=\frac{c}{H_{100}\sqrt{3\omega_r}(1+z_{\max})}.
$$

At $z_{\max}=10^7$, $\omega_r=2.47\times10^{-5}(1+0.2271\times3.046)$ gives an upper bound of $2997.92458/[\sqrt{3\omega_r}(10000001)]\,\mathrm{Mpc}\approx0.0267759\,\mathrm{Mpc}$ above the conformal-time visibility mode (**Visibility Modes** <Ref id="22.1.7" label="§22.1.7" />).

Q.E.D.

**In Plain English:**  
Section 22.2.3.1 formalizes the properties of the QBD proof regarding comoving sound horizon scale.

---

### 22.2.3.2 Calculation: Sound Horizon Scale Integration {#22.2.3.2}

:::note[**Sound Horizon and Angular Scale via Independent Distance Integrals**]
:::

Verification of **Comoving Sound Horizon Scale** <Ref id="22.2.3.1" label="§22.2.3.1" /> is based on the following protocols:

1.  **Initialization:** REF, L01 and L10 use the physical densities of **Ionization Fraction Evolution** <Ref id="22.1.5.2" label="§22.1.5.2" /> at the displayed precision. Each run uses its conformal-time mode (**Visibility Modes and Optical Depth** <Ref id="22.1.7.2" label="§22.1.7.2" />) and then the common benchmark $1089.8$ with unchanged densities.
2.  **Execution:** NumPy and SciPy compare the logarithmic formula, full scale-factor quadrature and a second integral in $y=\ln(1+z)$, where $\mathrm dz=e^y\,\mathrm dy$. The latter integral stops at $10^7$ and receives the separately integrated positive tail.
3.  **Metric:** Both analytic bounds must hold and the completed integrals must agree within $10^{-8}\,\mathrm{Mpc}$. The columns report lengths in Mpc and angles in radians. The logarithmic approximation and full result can round to the same printed value.

```python
# §22.2.3.2 — Sound Horizon Scale Integration
from pathlib import Path

import numpy as np
from scipy.integrate import quad

# §22.1.5.2 physical densities and §22.1.7.2 conformal-time modes
inputs = {"REF": (0.02237, 0.1200, 1089.69592),
          "L01": (0.022331370, 0.119634508, 1089.72494),
          "L10": (0.022331370, 0.119634508, 1089.34036)}
h, wg = 0.6736, 2.47e-5
wr = wg*(1+0.2271*3.046)
distance = 299792.458/100  # c/H100 in Mpc


def geometry(wb, wc, z):
    wm = wb+wc
    wl = h*h-wm-wr
    b = 3*wb/(4*wg)
    a, cut = 1/(1+z), 1/(1+1e7)
    r, q = b*a, b*wr/wm
    factor = 2*distance/np.sqrt(3*wm*b)
    log_rs = factor*np.log((np.sqrt(r+q)+np.sqrt(1+r))/(np.sqrt(q)+1))

    def radial(x):
        return distance/np.sqrt(wr+wm*x+wl*x**4)

    def acoustic(x):
        return radial(x)/np.sqrt(3*(1+b*x))

    rs = quad(acoustic, 0, a, epsrel=1e-12)[0]
    dm = quad(radial, a, 1, epsrel=1e-12)[0]
    tail = quad(acoustic, 0, cut)[0]
    tail_max = distance*cut/np.sqrt(3*wr)
    # Independent redshift integral on a logarithmic grid coordinate.
    def redshift(y):
        u = np.exp(y)
        return distance*u/np.sqrt((wr*u**4+wm*u**3+wl)*3*(1+b/u))

    truncated = quad(redshift, np.log1p(z), np.log1p(1e7), epsrel=1e-12)[0]
    bound = log_rs*wl*a**4/(2*wr)
    if not (0 < tail <= tail_max and 0 <= log_rs-rs <= bound
            and abs(truncated+tail-rs) < 1e-8):
        raise ArithmeticError("Sound horizon check failed")
    return r, log_rs, rs, dm, rs/dm, np.pi*dm/rs, tail, tail_max


if __name__ == "__main__":
    lines = ["ID  z           R          log rs      rs          DM          theta        ell*"]
    for tag, (wb, wc, mode) in inputs.items():
        for z in (mode, 1089.8):
            r, analytic, rs, dm, theta, ell, tail, upper = geometry(wb, wc, z)
            lines.append(f"{tag} {z:10.5f} {r:.7f}  {analytic:.7f} {rs:.7f} "
                         f"{dm:.5f} {theta:.9f} {ell:.5f}")
        lines.append(f"  tail={tail:.9f} Mpc, upper bound={upper:.9f} Mpc")
    output = "\n".join(lines+["status: pass"]) + "\n"
    print(output, end="")
    path = Path("code/repo/python/outputs/22.2.3.2.txt")
    if path.parent.is_dir():
        path.write_text(output, encoding="utf8")
```

**Simulation Results:**
```text
ID  z           R          log rs      rs          DM          theta        ell*
REF 1089.69592 0.6227685  144.4860508 144.4860508 13894.08364 0.010399106 302.10218
REF 1089.80000 0.6227090  144.4769956 144.4769956 13894.10362 0.010398439 302.12155
  tail=0.026773154 Mpc, upper bound=0.026775889 Mpc
L01 1089.72494 0.6216765  144.6089489 144.6089489 13909.83795 0.010396163 302.18769
L01 1089.80000 0.6216337  144.6024095 144.6024095 13909.85238 0.010395683 302.20167
  tail=0.026773161 Mpc, upper bound=0.026775889 Mpc
L10 1089.34036 0.6218958  144.6424648 144.6424648 13909.76403 0.010398628 302.11607
L10 1089.80000 0.6216337  144.6024095 144.6024095 13909.85238 0.010395683 302.20167
  tail=0.026773161 Mpc, upper bound=0.026775889 Mpc
status: pass
```

**In Plain English:**  
Section 22.2.3.2 formalizes the properties of the QBD calculation regarding sound horizon scale integration.

---

### 22.2.4 Lemma: Angular Acoustic Metric Projection {#22.2.4}

:::info[**Angular Acoustic Interval via the Transverse Comoving Distance**]
:::

Let $D_M=\int_0^{z_*}c\,\mathrm dz/H$ in flat geometry and adopt the small-angle projection $\ell=k_\perp D_M$. Then the angular size of a transverse comoving ruler $r_s$ is $\theta_*=r_s/D_M$ and the multipole interval for a phase change of $\pi$ is $\ell_*=\pi D_M/r_s$.

**In Plain English:**  
Section 22.2.4 formalizes the properties of the QBD lemma regarding angular acoustic metric projection.

---

### 22.2.4.1 Proof: Angular Acoustic Metric Projection {#22.2.4.1}

:::tip[**Projection via Common Distance Scaling and a Transverse Phase Difference**]
:::

**I. Distance**

For a radial null ray, the comoving path element has magnitude $c|\mathrm dt|/a=c|\mathrm dz|/H$. Flat spatial slices identify the radial distance with $D_M$. With $a$ increasing from $a_*$ to $1$ and the background used in **Comoving Sound Horizon Scale** <Ref id="22.2.3" label="§22.2.3" />,

$$
D_M=\int_{a_*}^1\frac{c\,\mathrm da}{a^2H(a)}
=\frac{c}{H_{100}}\int_{a_*}^1
\frac{\mathrm da}{\sqrt{\omega_r+\omega_ma+\omega_\Lambda a^4}}.
$$

**II. Angular size**

At emission the physical ruler is $a_*r_s$ and the angular diameter distance is $D_A=a_*D_M$. Their small-angle ratio is $(a_*r_s)/(a_*D_M)=r_s/D_M$. For the transverse phase $k_\perp r_s=\ell r_s/D_M$, subtraction of successive phases gives

$$
\pi=(\ell_{m+1}-\ell_m)\frac{r_s}{D_M},\qquad
\ell_{m+1}-\ell_m=\pi\frac{D_M}{r_s}=\ell_*.
$$

**III. Phase shifts**

With a phase correction $\phi(\ell)$, the condition $\ell_m\theta_*+\phi(\ell_m)=m\pi$ gives $\ell_m=m\ell_*-\phi(\ell_m)/\theta_*$. The next spacing is therefore $\ell_*-[\phi(\ell_{m+1})-\phi(\ell_m)]/\theta_*$. Even a constant nonzero shift moves the first extremum while preserving the spacing across the acoustic sequence (**Angular Power Spectrum Acoustic Peaks** <Ref id="22.2.1" label="§22.2.1" />).

Q.E.D.

**In Plain English:**  
Section 22.2.4.1 formalizes the properties of the QBD proof regarding angular acoustic metric projection.

---

### 22.2.5 Lemma: Sachs-Wolfe Time Dilation {#22.2.5}

:::info[**Large-Scale Acoustic Initial Data via Adiabatic Matter-Era Time Dilation**]
:::

Let the initial mode be the regular adiabatic growing mode in Newtonian gauge on scales much larger than the Hubble radius during matter domination, with constant lapse perturbation $\Psi=\Phi_c/c^2$, negligible spatial gradients and velocity, and a common local proper-age history from the unperturbed time origin. Then to first order on a fixed coordinate-time slice the intrinsic photon monopole is $\Theta_{0i}=-2\Psi/3$, the gravitationally shifted monopole is $\Theta_{0i}+\Psi=\Psi/3$ after removing the observer monopole, and $X_i'=0$ for the frozen-loading oscillator $X=\Theta_0+(1+\mathcal R)\Psi$ in the zero-gradient limit.

**In Plain English:**  
Section 22.2.5 formalizes the properties of the QBD lemma regarding sachs-wolfe time dilation.

---

### 22.2.5.1 Proof: Sachs-Wolfe Time Dilation {#22.2.5.1}

:::tip[**Initial Displacement and Velocity via Proper Age and the Static Redshift**]
:::

**I. Slicing**

For the lapse $N=1+\Psi$ to first order and constant $\Psi$ along a comoving worldline, $\mathrm d\tau=N\,\mathrm dt$ integrates from the common origin to $\tau=(1+\Psi)t$. Holding coordinate time $t_i$ fixed gives $\delta\tau=t_i\Psi$. Holding proper age fixed instead gives $t=\tau/(1+\Psi)=\tau(1-\Psi)+O(\Psi^2)$, so the coordinate shift is $-\tau\Psi$ to first order. The initial monopole uses the first slice.

**II. Intrinsic temperature**

Assume the matter-era law $a(\tau)\propto\tau^{2/3}$ and the adiabatic temperature law $T_\gamma\propto a^{-1}$. At the common coordinate time, the same thermal history evaluated at the shifted age gives

$$
1+\Theta_{0i}
=\frac{T_\gamma((1+\Psi)t_i)}{T_\gamma(t_i)}
=(1+\Psi)^{-2/3}
=1-\frac23\Psi+O(\Psi^2).
$$

Indeed $f(x)=(1+x)^{-2/3}$ has $f(0)=1$ and $f'(x)=-(2/3)(1+x)^{-5/3}$, so $f'(0)=-2/3$. The common-age history supplies the adiabatic condition. A lapse alone would leave the intrinsic temperature free.

**III. Gravitational shift and phase**

For static potentials write the metric as $g_{\mu\nu}=a^2\tilde g_{\mu\nu}$ with $\partial_\eta\tilde g_{\mu\nu}=0$. Let $p^\mu=\mathrm dx^\mu/\mathrm d\lambda$ be an affinely parametrized photon tangent. The momentum conjugate to $\eta$ in the geodesic Lagrangian $g_{\mu\nu}p^\mu p^\nu/2$ is $p_\eta=g_{\eta\nu}p^\nu$. Its Euler equation gives

$$
\frac{\mathrm dp_\eta}{\mathrm d\lambda}
=\frac12\partial_\eta g_{\mu\nu}p^\mu p^\nu
=\frac{a'}a g_{\mu\nu}p^\mu p^\nu=0
$$

by null propagation. A comoving observer has $u^\eta=1/(aN)$ from $g_{\eta\eta}(u^\eta)^2=-1$. The measured energy $-p_\eta/(aN)$ therefore gives

$$
\frac{E_o}{E_i}=\frac{a_i(1+\Psi)}{a_o(1+\Psi_o)}
=\frac{a_i}{a_o}\left[1+\Psi-\Psi_o+O(\Psi^2)\right].
$$

Factoring out homogeneous redshift and removing the direction-independent observer term leaves the emitter factor $1+\Psi$. The temperature scales with the photon energy because the occupation depends on $E/(k_BT)$ (**Blackbody Entropy Maximum** <Ref id="22.1.3" label="§22.1.3" />). Thus

$$
(1+\Theta_{0i})(1+\Psi)-1
=\Theta_{0i}+\Psi+O(\Psi^2)
=\left(1-\frac23\right)\Psi+O(\Psi^2)=\frac{\Psi}{3}+O(\Psi^2).
$$

In the constant-potential, zero-gradient limit the intrinsic shift is time independent, so $\Theta_{0i}'=0$. For frozen loading $\mathcal R'=0$ and static $\Psi'=0$, the conformal-time initial data are

$$
X_i=(1/3+\mathcal R)\Psi,\qquad
X_i'=\Theta_{0i}'+\mathcal R'\Psi+(1+\mathcal R)\Psi'=0.
$$

This establishes the initial monopole offset for the tight-coupling oscillator (**Gravitational and Radiation Competing Forces** <Ref id="22.2.2" label="§22.2.2" />).

Q.E.D.

**In Plain English:**  
Section 22.2.5.1 formalizes the properties of the QBD proof regarding sachs-wolfe time dilation.

---

### 22.2.6 Lemma: Acoustic Harmonic Peak Modulation {#22.2.6}

:::info[**Compression and Rarefaction Amplitudes via the Shifted Monopole**]
:::

Let $\mathcal R=\mathcal R_*\ge0$ and $\Phi,\Psi$ be constant over the acoustic interval with $k>0$, $\Theta_{0i}+\Psi=\Psi/3$ and $\Theta_{0i}'=0$. Then for $\varphi=kc_s(\eta-\eta_i)$ the temperature source is

$$
\Theta_0+\Psi=(1/3+\mathcal R_*)\Psi\cos\varphi-\mathcal R_*\Psi,
$$

with values $-(1/3+2\mathcal R_*)\Psi$ and $\Psi/3$ at odd and even multiples of $\pi$, respectively.

**In Plain English:**  
Section 22.2.6 formalizes the properties of the QBD lemma regarding acoustic harmonic peak modulation.

---

### 22.2.6.1 Proof: Acoustic Harmonic Peak Modulation {#22.2.6.1}

:::tip[**Exact Source Extrema via Constant Loading and Adiabatic Initial Phase**]
:::

**I. Static displacement**

For the frozen coefficients $B=0$, $\Phi'=0$ and $\omega=kc_s>0$, the driven equation reduces to $\Theta_0''+\omega^2\Theta_0=-k^2\Psi/3$ (**Gravitational and Radiation Competing Forces** <Ref id="22.2.2" label="§22.2.2" />). Since $\omega^2(1+\mathcal R_*)=k^2/3$, setting $X=\Theta_0+(1+\mathcal R_*)\Psi$ gives

$$
X''+\omega^2X=-k^2\Psi/3+\omega^2(1+\mathcal R_*)\Psi=0.
$$

**II. Both integration constants**

For $X=C_1\cos\varphi+C_2\sin\varphi$, differentiation gives $X'=\omega(-C_1\sin\varphi+C_2\cos\varphi)$ and $X''=-\omega^2X$. At $\varphi=0$ the initial values are $C_1=X_i$ and $\omega C_2=X_i'$. The adiabatic data (**Sachs-Wolfe Time Dilation** <Ref id="22.2.5" label="§22.2.5" />) give

$$
C_1=(\Theta_{0i}+\Psi)+\mathcal R_*\Psi=(1/3+\mathcal R_*)\Psi,\qquad
C_2=X_i'/\omega=0.
$$

Subtracting $\mathcal R_*\Psi$ from $X$ recovers the temperature source. Freezing $\mathcal R$ replaces the background evolution by a constant-coefficient comparison on this interval.

**III. Alternating extrema**

For a real nonzero potential the phase derivative is $-(1/3+\mathcal R_*)\Psi\sin\varphi$. It vanishes at $m\pi$, where the second derivative $-(1/3+\mathcal R_*)\Psi(-1)^m$ alternates sign. Thus

$$
\begin{aligned}
S_\mathrm{odd}&=-(1/3+\mathcal R_*)\Psi-\mathcal R_*\Psi=-(1/3+2\mathcal R_*)\Psi,\\
S_\mathrm{even}&=(1/3+\mathcal R_*)\Psi-\mathcal R_*\Psi=\Psi/3,\\
\frac{|S_\mathrm{odd}|^2}{|S_\mathrm{even}|^2}
&=\left[\frac{1/3+2\mathcal R_*}{1/3}\right]^2=(1+6\mathcal R_*)^2.
\end{aligned}
$$

At $\Psi=0$ the solution vanishes identically and the ratio is undefined. The ratio compares undamped source values before angular integration.

Q.E.D.

**In Plain English:**  
Section 22.2.6.1 formalizes the properties of the QBD proof regarding acoustic harmonic peak modulation.

---

### 22.2.7 Lemma: Silk Diffusion Damping {#22.2.7}

:::info[**Oscillatory Amplitude and Power Attenuation via a Finite-Opacity Closure**]
:::

Let the oscillatory displacement have additional friction $2k^2A$ in conformal length units, with positive opacity $\chi=a n_e\sigma_T$, supplied shear and slip closure

$$
A=\frac{1}{6\chi}\left[\frac{\mathcal R^2}{(1+\mathcal R)^2}
+\frac{16}{15(1+\mathcal R)}\right],\qquad
r_D^2=k_D^{-2}=\int_0^{\eta_*}A\,\mathrm d\eta<\infty.
$$

Then in the weakly damped, slowly varying approximation the leading diffusion multiplier is $e^{-k^2r_D^2}$ for the oscillatory amplitude and $e^{-2k^2r_D^2}$ for its power.

**In Plain English:**  
Section 22.2.7 formalizes the properties of the QBD lemma regarding silk diffusion damping.

---

### 22.2.7.1 Proof: Silk Diffusion Damping {#22.2.7.1}

:::tip[**Diffusion Exponent via Characteristic Roots and Removal of the First Derivative**]
:::

**I. Frozen coefficients**

The perfect-fluid cancellation in **Gravitational and Radiation Competing Forces** <Ref id="22.2.2" label="§22.2.2" /> removes the internal force at zero slip. The finite-opacity coefficient here is an additional input, including the quadrupole coefficient $16/15$. In a short interval with frozen loading and subtracted static displacement, $X''+2k^2AX'+c_s^2k^2X=0$. Writing $X=e^{s\eta}$ gives

$$
s^2+2k^2As+c_s^2k^2=0,\qquad
(s+k^2A)^2=k^4A^2-c_s^2k^2.
$$

Thus for $kA<c_s$,

$$
s_\pm=-k^2A\pm i kc_s\sqrt{1-(kA/c_s)^2}.
$$

For $v=(kA/c_s)^2<1$ the fractional frequency change is $1-\sqrt{1-v}=v/(1+\sqrt{1-v})\le v$. The frozen envelope over $\Delta\eta$ is exactly $e^{-k^2A\Delta\eta}$.

**II. Varying coefficients**

For the homogeneous wave let $P=B+2k^2A$ and set $X=e^{-I}Y$ with $I' = P/2$. Direct differentiation gives

$$
\begin{aligned}
X'&=e^{-I}(Y'-PY/2),\\
X''&=e^{-I}[Y''-PY'+(P^2/4-P'/2)Y],\\
e^I(X''+PX'+k^2c_s^2X)&=Y''+(k^2c_s^2-P'/2-P^2/4)Y.
\end{aligned}
$$

The leading approximation neglects $P'/2$ and $P^2/4$ against $k^2c_s^2$ for both the diffusive and ideal waves and uses a common slowly varying oscillatory solution for $Y$. With the same initial envelope normalization the logarithmic amplitude difference is

$$
-\frac12\int_0^{\eta_*}(P-B)\,\mathrm d\eta
=-\frac12\int_0^{\eta_*}2k^2A\,\mathrm d\eta=-k^2r_D^2.
$$

Squaring the real multiplier gives $e^{-k^2r_D^2}e^{-k^2r_D^2}=e^{-2k^2r_D^2}$. This approximation describes damping of the homogeneous oscillation. It supplies no uniform error estimate through the breakdown of tight coupling.

**III. Diffusion integral and early electrons**

Let $x_e=n_e/n_H$, $n_H=n_{H,0}a^{-3}$ and $K(R)=[R^2/(1+R)^2+16/(15(1+R))]/6$. Restoring SI units with $L_{\rm Mpc}$ meters per Mpc, the conformal path increment in Mpc is $c\,\mathrm da/(L_{\rm Mpc}a^2H)$ and the comoving mean free path in Mpc is

$$
\chi^{-1}=\frac{1}{L_\mathrm{Mpc}a\sigma_T x_e n_{H,0}a^{-3}}
=\frac{a^2}{L_\mathrm{Mpc}\sigma_T n_{H,0}x_e}.
$$

Multiplication yields the numerical squared length in $\mathrm{Mpc}^2$,

$$
r_D^2=\int_0^{a_*}\frac{W(a)}{x_e(a)}\,\mathrm da,\qquad
W(a)=\frac{c K(ba)}{L_\mathrm{Mpc}^2H(a)\sigma_T n_{H,0}}.
$$

For $a_i=1/1601$ the hydrogen calculation supplies the late integral $I_l=\int_{a_i}^{a_*} W/x_e\,\mathrm da$ (**Peebles Recombination Kinetics** <Ref id="22.1.5" label="§22.1.5" />). For $0<a<a_i$ assume hydrogen is at least as ionized as at $a_i$ and helium supplies at most two electrons per nucleus, with no other electron sources. Then $x_i=x_e(a_i)\le x_e\le1+2f_{\rm He}$ for $f_{\rm He}=Y_p/[4(1-Y_p)]$. Since $H^{-1}=O(a^2)$ as $a\to0$ and $K(0)=8/45$, $I_e=\int_0^{a_i}W\,\mathrm da$ is finite. Taking reciprocals and integrating gives

$$
\frac{W}{1+2f_{\rm He}}\le\frac{W}{x_e}\le\frac{W}{x_i}
\quad\Longrightarrow\quad
\sqrt{I_l+\frac{I_e}{1+2f_{\rm He}}}\le r_D\le\sqrt{I_l+\frac{I_e}{x_i}}.
$$

The central comparison uses $x_e=1$ before $a_i$. The bounds measure sensitivity to this early extension for the stated matter content.

**IV. Visibility-averaged damping and Jensen convexity**

Integrating the Gaussian transfer $\exp[-k^2 r_D^2(z)]$ against the normalized Peebles visibility distribution $\hat g_z(z) = g_z(z)/\int g_z(v)\,\mathrm dv$ (**Photon Decoupling Visibility** <Ref id="22.1.6" label="§22.1.6" />) yields the visibility-averaged damping factor

$$
\mathcal D_{\mathrm{vis}}(k) = \int \hat g_z(z)\,\exp\!\left[-k^2 r_D^2(z)\right]\mathrm dz.
$$

Because $u \mapsto e^{-k^2 u}$ is strictly convex for every $k > 0$ and $r_D^2(z)$ varies strictly across the finite recombination width, strict Jensen inequality guarantees $\mathcal D_{\mathrm{vis}}(k) > \exp(-k^2\langle r_D^2\rangle)$. As $k$ grows, the saddle point of $\hat g_z(z)e^{-k^2 r_D^2(z)}$ shifts toward higher redshift (smaller $r_D^2$), bending $-\ln\mathcal D_{\mathrm{vis}}(\ell/D_M)$ from a pure quadratic ($\alpha = 2$) into a sub-quadratic power law $(\ell/\ell_{D,\mathrm{eff}})^{\alpha_{\mathrm{eff}}}$ with $\ell_{D,\mathrm{eff}} = 1633.7, \alpha_{\mathrm{eff}} = 1.411$ (REF) and $\ell_{D,\mathrm{eff}} = 1636.9, \alpha_{\mathrm{eff}} = 1.410$ (Linked) across $\ell \in [200, 1500]$.

Q.E.D.

**In Plain English:**  
Section 22.2.7.1 formalizes the properties of the QBD proof regarding silk diffusion damping.

---

### 22.2.8 Proof: Angular Power Spectrum Acoustic Peaks {#22.2.8}

:::tip[**Acoustic Peaks and Visibility Damping via Coupled Newtonian-Gauge Einstein-Boltzmann Projection**]
:::

**I. From sound speed to angular acoustic spacing**

The reduced fluid has $c_s^2 = 1/[3(1 + \mathcal R)]$ in units $c = 1$ (**Gravitational and Radiation Competing Forces** <Ref id="22.2.2" label="§22.2.2" />). Integrating to the conformal-time visibility mode (**Visibility Modes** <Ref id="22.1.7" label="§22.1.7" />) gives $r_s = \int_{z_*}^\infty c_s\,\mathrm dz/H$ (**Comoving Sound Horizon Scale** <Ref id="22.2.3" label="§22.2.3" />).

Projecting that sound horizon across the comoving angular diameter distance yields $\theta_* = r_s/D_M$ and $\ell_* = \pi/\theta_*$ (**Angular Acoustic Metric Projection** <Ref id="22.2.4" label="§22.2.4" />). In the frozen-potential limit, baryon loading shifts the equilibrium midpoint by $-\mathcal R_*\Psi$ (**Acoustic Harmonic Peak Modulation** <Ref id="22.2.6" label="§22.2.6" />), establishing the odd-even compression bias before dynamical driving and damping are included.

**II. Visibility-averaged diffusion and coupled Boltzmann hierarchy**

Averaging $\exp[-k^2 r_D^2(z)]$ over $\hat g_z(z)$ establishes the Jensen-softened transfer $\mathcal D_{\mathrm{vis}}(k) > \exp[-k^2\langle r_D^2\rangle]$ (**Silk Diffusion Damping** <Ref id="22.2.7" label="§22.2.7" />). Rather than freezing baryon loading or invoking a Hu-Sugiyama cosine fit, evolve the coupled Newtonian-gauge Einstein-Boltzmann system for $(\Phi, \Psi, \delta_c, v_c, \delta_b, v_b, \Theta_{0\dots\ell_{\max}}, \mathcal N_{0\dots\ell_{\max}})$ in $x = \ln a$ with $\kappa = k/\mathcal H$ and $\tau_x = c\sigma_T n_e/H$ from $a_i = 10^{-6}$ on the exact adiabatic growing mode ($\Psi_i = -10/(15 + 4f_\nu)$, $\Phi_i = (10 + 4f_\nu)/(15 + 4f_\nu)$, $\Theta_{0,i} = \mathcal N_{0,i} = -\Psi_i/2$, $\delta_{c,i} = \delta_{b,i} = -3\Psi_i/2$, **Sachs-Wolfe Time Dilation** <Ref id="22.2.5" label="§22.2.5" />):

$$
\begin{aligned}
\Psi &= -\Phi - \frac{12}{\kappa^2}\bigl(\Omega_\gamma\Theta_2 + \Omega_\nu\mathcal N_2\bigr), \\
\Phi_x &= \Psi + \frac{1}{2}\bigl(\Omega_c\delta_c + \Omega_b\delta_b + 4\Omega_\gamma\Theta_0 + 4\Omega_\nu\mathcal N_0\bigr) - \frac{\kappa^2}{3}\Phi.
\end{aligned}
$$

**III. Nyquist-resolved line-of-sight projection**

Inserting the evolved monopole $\Theta_0 + \Psi$, baryon velocity $v_b$, and early-ISW potential drift $\Psi' - \Phi'$ into the exact line-of-sight integral with full optical depth $\tau(z)$ integrated to $z = 0$ and integrating $C_\ell = 4\pi \int \mathcal P_{\mathcal R}(k)\lvert\Delta_\ell(k)\rvert^2\,\mathrm d\ln k$ on a Nyquist-resolved wavenumber grid ($\pi/(\Delta k\,D_M) = 4.52$ samples per oscillation) directly locates the first three acoustic peaks at $\ell = 220, 530, 810$ with height ratios $H_1/H_2 = 2.284$ and $H_1/H_3 = 2.375$ (Linked) and $2.288, 2.376$ (REF).

Q.E.D.

**In Plain English:**  
Section 22.2.8 formalizes the properties of the QBD proof regarding angular power spectrum acoustic peaks.

---

### 22.2.8.2 Calculation: Visibility Damping and CMB Peaks {#22.2.8.2}

:::note[**Visibility-Averaged Silk Damping and Line-of-Sight CMB Spectrum via Coupled Einstein-Boltzmann ODEs**]
:::

Verification of **Angular Power Spectrum Acoustic Peaks** <Ref id="22.2.8" label="§22.2.8" /> is based on the following protocols:

1.  **Initialization:** Solve the Peebles recombination history from $z = 1600$ to $z = 0$ (**Peebles Recombination Kinetics** <Ref id="22.1.5" label="§22.1.5" />) for both Planck REF and the locked Chapter 19-21 linked parameters ($\omega_b = 0.0223314$, $\omega_c = \frac{16}{3}\omega_b$, $Y_p = 0.24184$, $n_s = 0.965292$, $A_s = 2.10 \times 10^{-9}$).
2.  **Execution:** Evaluate visibility-averaged Silk damping $\mathcal D_{\mathrm{vis}}(\ell/D_M)$ across $\ell \in [200, 1500]$, evolve the analytic-Jacobian Newtonian-gauge Einstein-Boltzmann hierarchy (`LMAX=8`) across 95 source wavenumbers, interpolate onto a 1861-point Nyquist-resolved grid ($\pi/(\Delta k\,D_M) \approx 4.52$), and integrate the spherical-Bessel line-of-sight projection across the three acoustic windows.
3.  **Metric:** Confirm interior peak maxima at $\ell = 220, 530, 810$, height ratios $H_1/H_2 \approx 2.28$ and $H_1/H_3 \approx 2.38$, reionization-damped first peak $5675\text{--}5693\,\mu\mathrm{K}^2$, and visibility-averaged damping $(\ell_{D,\mathrm{eff}}, \alpha_{\mathrm{eff}}) = (1633.7, 1.411)$ (REF) and $(1636.9, 1.410)$ (Linked).

```python
# §22.2.8.2 — Visibility-Averaged Silk Damping and Line-of-Sight CMB Peaks
from pathlib import Path

import numpy as np
from scipy.integrate import cumulative_trapezoid, quad, solve_ivp
from scipy.optimize import curve_fit
from scipy.special import spherical_jn

c = 2.99792458e8
kb, hbar = 1.380649e-23, 1.054571817e-34
me, mp, G = 9.1093837e-31, 1.6726219e-27, 6.67430e-11
sigma_T, arad = 6.6524587e-29, 7.5657e-16
E_ion, lam_a, Lam2s = 13.605693 * 1.602176634e-19, 121.567e-9, 8.22458
mpc = 3.085677581e22
T0, h = 2.7255, 0.6736
wg = 2.47e-5
wnu = wg * 0.2271 * 3.046
wr = wg + wnu
fnu = wnu / wr
H100 = 1e5 / mpc
rho100 = 3.0 * H100**2 / (8.0 * np.pi * G)
A_s, k_p = 2.10e-9, 0.05
tau_reio = 0.054
atten_reio = float(np.exp(-2.0 * tau_reio))


def run_cmb_model(label, wb, wc, Yp, n_s, LMAX=8):
    wm = wb + wc
    wl = h * h - wm - wr
    nH0 = (1.0 - Yp) * wb * rho100 / mp
    fHe = Yp / (4.0 * (1.0 - Yp))
    b_load = 3.0 * wb / (4.0 * wg)

    def H_si(a):
        return H100 * np.sqrt(wr / a**4 + wm / a**3 + wl)

    def calH_mpc(a):
        return a * H_si(a) * mpc / c

    def rhs_peebles(z, y):
        x, Tm = y
        Tg, rate = T0 * (1.0 + z), H_si(1.0 / (1.0 + z))
        n = nH0 * (1.0 + z)**3
        t4 = max(Tm, 1.0) / 1e4
        alpha = 4.309e-19 * t4**(-0.6166) / (1.0 + 0.6703 * t4**0.5300)
        beta = alpha * (me * kb * Tg / (2.0 * np.pi * hbar**2))**1.5 * np.exp(-min(E_ion / (4.0 * kb * Tg), 700.0))
        esc = 8.0 * np.pi * rate / lam_a**3
        C = (Lam2s * n * (1.0 - x) + esc) / ((Lam2s + beta) * n * (1.0 - x) + esc)
        dx = C * (beta * (1.0 - x) * np.exp(-min(3.0 * E_ion / (4.0 * kb * Tg), 700.0)) - alpha * n * x * x)
        gamma = 8.0 * sigma_T * arad * Tg**4 * x / (3.0 * me * c * (1.0 + x + fHe))
        dT = -2.0 * rate * Tm + gamma * (Tg - Tm)
        return np.array([dx, dT]) / (-(1.0 + z) * rate)

    Ti = T0 * 1601.0
    S = (me * kb * Ti / (2.0 * np.pi * hbar**2))**1.5 * np.exp(-E_ion / (kb * Ti)) / (nH0 * 1601.0**3)
    xi = 2.0 / (1.0 + np.sqrt(1.0 + 4.0 / S))
    sol_p = solve_ivp(rhs_peebles, (1600.0, 0.0), [xi, Ti], method="Radau", rtol=1e-9, atol=1e-11, dense_output=True)
    assert sol_p.success

    z_full = np.concatenate([np.linspace(0.0, 500.0, 501)[:-1], np.linspace(500.0, 1600.0, 4401)])
    a_full = 1.0 / (1.0 + z_full)
    xe_full = np.maximum(sol_p.sol(z_full)[0], 1e-12)
    p_full = c * sigma_T * nH0 * (1.0 + z_full)**2 * xe_full / H_si(a_full)
    tau_full = cumulative_trapezoid(p_full, z_full, initial=0.0)
    gz_full = p_full * np.exp(-tau_full)

    x_tab = -np.log(1.0 + z_full)[::-1]
    xe_tab = xe_full[::-1]

    mask_rec = z_full >= 500.0
    z_grid, a_grid, xe_grid = z_full[mask_rec], a_full[mask_rec], xe_full[mask_rec]
    gz_norm = gz_full[mask_rec] / np.trapezoid(gz_full[mask_rec], z_grid)
    z_star = float(z_grid[np.argmax(H_si(a_grid) * gz_full[mask_rec])])

    def diff_integrand(a, xe):
        R = b_load * a
        K_ker = ((R / (1.0 + R))**2 + 16.0 / (15.0 * (1.0 + R))) / 6.0
        return (c / (mpc * H_si(a))) * K_ker / (mpc * sigma_T * nH0 * xe)

    rD2_early = quad(lambda a: diff_integrand(a, 1.0), 0.0, 1.0 / 1601.0)[0]
    a_asc, xe_asc = a_grid[::-1], xe_grid[::-1]
    rD2_z = (rD2_early + cumulative_trapezoid(diff_integrand(a_asc, xe_asc), a_asc, initial=0.0))[::-1]

    DM = quad(lambda a: 1.0 / (a * calH_mpc(a)), 1.0 / (1.0 + z_star), 1.0)[0]
    rD_peak = float(np.sqrt(np.interp(z_star, z_grid, rD2_z)))
    ell_D_peak = DM / rD_peak
    ell_fit = np.linspace(200.0, 1500.0, 40)
    D_vis = np.array([np.trapezoid(gz_norm * np.exp(-(el / DM)**2 * rD2_z), z_grid) for el in ell_fit])
    (ell_Deff, alpha_eff), _ = curve_fit(lambda ell, lD, al: -(ell / lD)**al,
                                         ell_fit, np.log(D_vis), p0=[1600.0, 1.4])

    # Precompute conformal time eta(x)
    x_bg = np.linspace(np.log(1e-6), 0.0, 4000)
    eta_bg = cumulative_trapezoid(1.0 / calH_mpc(np.exp(x_bg)), x_bg, initial=0.0) + 1.0 / calH_mpc(1e-6)
    eta0 = float(eta_bg[-1])

    dim = 5 + 2 * (LMAX + 1)
    off = 5 + LMAX + 1
    x0_tab, xe_high = float(x_tab[0]), float(xe_tab[0])

    def build_matrix(k_mpc, x):
        a = np.exp(x)
        E2 = wr / a**4 + wm / a**3 + wl
        H_val = H100 * np.sqrt(E2)
        H_c = a * H_val * mpc / c
        kap = k_mpc / H_c
        Oc, Ob = (wc / a**3) / E2, (wb / a**3) / E2
        Og, Onu = (wg / a**4) / E2, (wnu / a**4) / E2
        R_b = b_load * a
        xe = xe_high if x <= x0_tab else float(np.interp(x, x_tab, xe_tab))
        tau_x = c * sigma_T * nH0 * xe / (a**3 * H_val)
        H_eta = H_c * float(np.interp(x, x_bg, eta_bg))

        M = np.zeros((dim, dim))
        c_th2, c_nu2 = -12.0 * Og / (kap * kap), -12.0 * Onu / (kap * kap)
        M[0, 0] = -1.0 - (kap * kap) / 3.0
        M[0, 1], M[0, 3], M[0, 5], M[0, 7] = 0.5 * Oc, 0.5 * Ob, 2.0 * Og, c_th2
        M[0, off], M[0, off + 2] = 2.0 * Onu, c_nu2

        M[1, :] = -3.0 * M[0, :]
        M[1, 2] -= kap
        M[2, 0], M[2, 2], M[2, 7], M[2, off + 2] = -kap, -1.0, kap * c_th2, kap * c_nu2
        M[3, :] = -3.0 * M[0, :]
        M[3, 4] -= kap
        M[4, 0], M[4, 4], M[4, 6] = -kap, -1.0 - tau_x / R_b, 3.0 * tau_x / R_b
        M[4, 7], M[4, off + 2] = kap * c_th2, kap * c_nu2

        M[5, :] = -M[0, :]
        M[5, 6] -= kap
        M[6, 0], M[6, 4], M[6, 5], M[6, 6] = -kap / 3.0, tau_x / 3.0, kap / 3.0, -tau_x
        M[6, 7], M[6, off + 2] = (-2.0 * kap / 3.0) + (kap / 3.0) * c_th2, (kap / 3.0) * c_nu2
        M[7, 6], M[7, 7], M[7, 8] = 2.0 * kap / 5.0, -0.75 * tau_x, -3.0 * kap / 5.0
        for l in range(3, LMAX):
            M[5 + l, 5 + l - 1] = kap * l / (2 * l + 1)
            M[5 + l, 5 + l] = -tau_x
            M[5 + l, 5 + l + 1] = -kap * (l + 1) / (2 * l + 1)
        M[5 + LMAX, 5 + LMAX - 1] = kap
        M[5 + LMAX, 5 + LMAX] = -((LMAX + 1) / H_eta) - tau_x

        M[off, :] = -M[0, :]
        M[off, off + 1] -= kap
        M[off + 1, 0], M[off + 1, 7] = -kap / 3.0, (kap / 3.0) * c_th2
        M[off + 1, off], M[off + 1, off + 2] = kap / 3.0, (-2.0 * kap / 3.0) + (kap / 3.0) * c_nu2
        for l in range(2, LMAX):
            M[off + l, off + l - 1] = kap * l / (2 * l + 1)
            M[off + l, off + l + 1] = -kap * (l + 1) / (2 * l + 1)
        M[off + LMAX, off + LMAX - 1] = kap
        M[off + LMAX, off + LMAX] = -(LMAX + 1) / H_eta
        return M

    x_los = np.concatenate([
        np.linspace(-np.log(1551.0), -np.log(751.0), 140)[:-1],
        np.linspace(-np.log(751.0), -np.log(21.0), 60),
    ])
    a_los = np.exp(x_los)
    z_los = 1.0 / a_los - 1.0
    eta_los = np.interp(x_los, x_bg, eta_bg)
    tau_los = np.interp(z_los, z_full, tau_full)
    xe_los = np.interp(x_los, x_tab, xe_tab)
    tau_x_los = c * sigma_T * nH0 * xe_los / (a_los**3 * H_si(a_los))
    gx_los = tau_x_los * np.exp(-tau_los)
    exp_mtau = np.exp(-tau_los)
    d_los = eta0 - eta_los

    k_src = np.linspace(0.002, 0.095, 95)
    src_M = np.empty((len(k_src), len(x_los)))
    src_V = np.empty((len(k_src), len(x_los)))
    src_ISW = np.empty((len(k_src), len(x_los)))
    a_i = 1e-6
    Psi_i = -10.0 / (15.0 + 4.0 * fnu)
    Phi_i = (10.0 + 4.0 * fnu) / (15.0 + 4.0 * fnu)
    for i, k in enumerate(k_src):
        kap_i = k / calH_mpc(a_i)
        y0 = np.zeros(dim)
        y0[0], y0[1], y0[3] = Phi_i, -1.5 * Psi_i, -1.5 * Psi_i
        y0[2], y0[4] = 0.5 * kap_i * Psi_i, 0.5 * kap_i * Psi_i
        y0[5], y0[6] = -0.5 * Psi_i, (1.0 / 6.0) * kap_i * Psi_i
        y0[off], y0[off + 1], y0[off + 2] = -0.5 * Psi_i, (1.0 / 6.0) * kap_i * Psi_i, (kap_i**2 / 30.0) * Psi_i
        sol = solve_ivp(lambda x, y: build_matrix(k, x) @ y,
                        (np.log(a_i), x_los[-1]), y0, method="BDF",
                        jac=lambda x, y: build_matrix(k, x),
                        rtol=1e-5, atol=1e-8, dense_output=True)
        assert sol.success
        Y = sol.sol(x_los)
        E2 = wr / a_los**4 + wm / a_los**3 + wl
        Og_l, Onu_l = (wg / a_los**4) / E2, (wnu / a_los**4) / E2
        kap_l = k / calH_mpc(a_los)
        Psi_l = -Y[0] - (12.0 / kap_l**2) * (Og_l * Y[7] + Onu_l * Y[off + 2])
        src_M[i] = Y[5] + Psi_l
        src_V[i] = Y[4]
        src_ISW[i] = np.gradient(Psi_l - Y[0], x_los)

    k_int = np.linspace(0.002, 0.095, 1861)
    dk_int = k_int[1] - k_int[0]
    nyq = float(np.pi / (dk_int * DM))
    src_M_i = np.array([np.interp(k_int, k_src, src_M[:, j]) for j in range(len(x_los))]).T
    src_V_i = np.array([np.interp(k_int, k_src, src_V[:, j]) for j in range(len(x_los))]).T
    src_ISW_i = np.array([np.interp(k_int, k_src, src_ISW[:, j]) for j in range(len(x_los))]).T

    def eval_Dl(ell):
        arg = np.outer(k_int, d_los)
        jl = spherical_jn(ell, arg)
        jlp = spherical_jn(ell, arg, derivative=True)
        Delta_l = np.trapezoid(gx_los[None, :] * (src_M_i * jl + src_V_i * jlp)
                               + exp_mtau[None, :] * src_ISW_i * jl, x_los, axis=1)
        Cl = 4.0 * np.pi * np.trapezoid(A_s * (k_int / k_p)**(n_s - 1.0) * Delta_l**2 / k_int, k_int)
        return float(ell * (ell + 1) * Cl / (2.0 * np.pi) * (T0 * 1e6)**2)

    # Scan acoustic windows at step 5 around the three peaks
    peaks = []
    for lo, hi in [(200, 240), (510, 550), (790, 830)]:
        ells_w = np.arange(lo, hi + 1, 5)
        vals = np.array([eval_Dl(int(el)) for el in ells_w])
        idx = int(np.argmax(vals))
        assert 0 < idx < len(ells_w) - 1
        peaks.append((int(ells_w[idx]), float(vals[idx])))

    out = [
        f"{label}: wb={wb:.5f}, wc={wc:.5f}, Yp={Yp:.5f}, n_s={n_s:.6f}",
        f"  z_* = {z_star:.3f}, D_M = {DM:.2f} Mpc, Nyquist = {nyq:.2f} samples/osc",
        f"  Peak-only r_D = {rD_peak:.4f} Mpc (ell_D = {ell_D_peak:.1f}, exp = 2.0)",
        f"  Visibility-averaged D_vis: ell_D,eff = {ell_Deff:.1f}, alpha_eff = {alpha_eff:.3f}",
        f"  Peaks: ell_1={peaks[0][0]} ({peaks[0][1]:.1f}), ell_2={peaks[1][0]} ({peaks[1][1]:.1f}), "
        f"ell_3={peaks[2][0]} ({peaks[2][1]:.1f}) uK^2",
        f"  Ratios: H1/H2 = {peaks[0][1]/peaks[1][1]:.3f}, H1/H3 = {peaks[0][1]/peaks[2][1]:.3f}, "
        f"reio-damped D_220 = {peaks[0][1]*atten_reio:.1f} uK^2",
    ]
    return out


if __name__ == "__main__":
    lines = [
        "-" * 78,
        "§22.2.8.2 Visibility-Averaged Silk Damping and Line-of-Sight CMB Peaks",
        "-" * 78,
    ]
    lines.extend(run_cmb_model("REF   ", 0.02237, 0.1200, 0.248, 0.965))
    wb_link = 0.0223314
    lines.extend(run_cmb_model("Linked", wb_link, (16.0 / 3.0) * wb_link, 0.24184, 0.965292))
    lines.extend(["-" * 78, "status: pass", "-" * 78])
    output = "\n".join(lines) + "\n"
    print(output, end="")
    Path("code/repo/python/outputs/22.2.8.2.txt").write_text(output, encoding="utf-8")
```

**Simulation Results:**
```text
------------------------------------------------------------------------------
§22.2.8.2 Visibility-Averaged Silk Damping and Line-of-Sight CMB Peaks
------------------------------------------------------------------------------
REF   : wb=0.02237, wc=0.12000, Yp=0.24800, n_s=0.965000
  z_* = 1089.750, D_M = 13894.09 Mpc, Nyquist = 4.52 samples/osc
  Peak-only r_D = 7.1234 Mpc (ell_D = 1950.5, exp = 2.0)
  Visibility-averaged D_vis: ell_D,eff = 1633.7, alpha_eff = 1.411
  Peaks: ell_1=220 (6322.2), ell_2=530 (2762.6), ell_3=810 (2661.2) uK^2
  Ratios: H1/H2 = 2.288, H1/H3 = 2.376, reio-damped D_220 = 5675.0 uK^2
Linked: wb=0.02233, wc=0.11910, Yp=0.24184, n_s=0.965292
  z_* = 1089.500, D_M = 13930.68 Mpc, Nyquist = 4.51 samples/osc
  Peak-only r_D = 7.1266 Mpc (ell_D = 1954.8, exp = 2.0)
  Visibility-averaged D_vis: ell_D,eff = 1636.9, alpha_eff = 1.410
  Peaks: ell_1=220 (6342.6), ell_2=530 (2777.2), ell_3=810 (2670.1) uK^2
  Ratios: H1/H2 = 2.284, H1/H3 = 2.375, reio-damped D_220 = 5693.3 uK^2
------------------------------------------------------------------------------
status: pass
------------------------------------------------------------------------------
```

**In Plain English:**  
Section 22.2.8.2 formalizes the properties of the QBD calculation regarding visibility damping and cmb peaks.

---

### 22.3.1 Theorem: Linear Matter Density Transfer Function {#22.3.1}

:::info[**Linear Matter Transfer via Matched Cold Modes and Coupled Gravitational Infall**]
:::

Let $\delta_j(k,a)=T_j(k,a)S(k)$ be the linear density contrast of component $j=c,b$ for one common initial mode $S$, with constant mass fractions $f_c=1-f_b>0$ and $0\le f_b<1$, negligible relic momentum transfer and negligible free streaming on the scale considered. Assume the smooth-radiation Mészáros approximation for the early cold response with supplied matching data, followed at $a_i$ by two pressureless fluids with a common gravitational source and specified baryon data. Then the total matter transfer and relative contrast satisfy

$$
T_m=f_c T_c+f_b T_b,\qquad
a^2\frac{\mathrm d}{\mathrm dt}(\delta_c-\delta_b)
=a_i^2(\dot\delta_{c,i}-\dot\delta_{b,i}),
$$

and in an Einstein-de Sitter infall stage with $x=a/a_i$, cold initial contrast and $x$-slope both equal to $\Delta\ne0$ and both baryon data zero, the exact solution is

$$
\frac{\delta_c}{\Delta}=f_c x+f_b d,\qquad
\frac{\delta_b}{\Delta}=f_c(x-d),\qquad
d=3-2x^{-1/2},\qquad
0\le\left(1-\frac d x\right)-\frac{\delta_b}{\delta_c}
\le\frac{f_b}{4f_c}.
$$

**In Plain English:**  
Section 22.3.1 formalizes the properties of the QBD theorem regarding linear matter density transfer function.

---

### 22.3.2 Lemma: Collisionless Dark Matter Decoupling {#22.3.2}

:::info[**Cold Relic Approximation via Integrated Momentum Transfer and Free Streaming**]
:::

Let $P_3P_4=0$ for orthogonal sector projections and $T=P_3TP_3$ for each gauge generator, and let a freely redshifting momentum amplitude $p$ experience additional drag $\dot p+Hp=-\Gamma_{\rm tr}p$ on $a_1\le a\le a_2$ with $H>0$ and total transport rate $\Gamma_{\rm tr}\ge0$. Then $TP_4=P_4T=0$, the fractional loss of nonzero comoving momentum is bounded by $\int_{a_1}^{a_2}(\Gamma_{\rm tr}/H)\,\mathrm d\ln a$, and a physical peculiar speed bounded by $v_{\max}(a)$ gives a separate Fourier phase bound $k\int_{a_1}^{a_2}v_{\max}(a)\,\mathrm da/(a^2H)$.

**In Plain English:**  
Section 22.3.2 formalizes the properties of the QBD lemma regarding collisionless dark matter decoupling.

---

### 22.3.2.1 Proof: Collisionless Dark Matter Decoupling {#22.3.2.1}

:::tip[**Interaction and Displacement Bounds via Sector Projection and Momentum Evolution**]
:::

**I. Generator support**

On the common invariant domain the support hypothesis gives

$$
TP_4=P_3T(P_3P_4)=0,\qquad
P_4T=(P_3P_4)^\dagger TP_3=0
$$

(**Gauge Generator Action on the Relic Sector** <Ref id="21.1.3" label="§21.1.3" />). Thus $\langle f|T|i\rangle=0$ whenever $P_4|i\rangle=|i\rangle$. A local current with zero spatial integral need not vanish pointwise. For example, a scalar matrix element $\sin u$ integrates to $[-\cos u]_0^{2\pi}=0$ but equals one at $\pi/2$. To infer zero photon scattering one must also exclude local transition amplitudes, induced interactions and contact terms. Other scatterers require their own rate estimates.

**II. Accumulated drag**

Writing $P=ap$ gives $\dot P=a(\dot p+Hp)=-\Gamma_{\rm tr}P$. For $P_1>0$,

$$
\ln\frac{P_2}{P_1}=-\int_{t_1}^{t_2}\Gamma_{\rm tr}\,\mathrm dt
=-\int_{a_1}^{a_2}\frac{\Gamma_{\rm tr}}H\,\mathrm d\ln a=-I.
$$

Since $0<e^{-u}\le1$ for $u\ge0$, the loss satisfies $1-P_2/P_1=\int_0^I e^{-u}\,\mathrm du\le I$. A uniform rate ratio bounded by $\epsilon$ gives $I\le\epsilon\ln(a_2/a_1)$. If every momentum-transfer channel vanishes, the integrand is identically zero and $P_2=P_1$.

**III. Streaming**

The comoving displacement of a particle with physical peculiar velocity $\mathbf v$ obeys

$$
|\Delta\mathbf x|
=\left|\int_{t_1}^{t_2}\frac{\mathbf v}{a}\,\mathrm dt\right|
\le\int_{a_1}^{a_2}\frac{v_{\max}}{a^2H}\,\mathrm da=:\ell_{\rm fs}.
$$

For phase $\phi=\mathbf k\cdot\Delta\mathbf x$, Cauchy-Schwarz gives $|\phi|\le k\ell_{\rm fs}$. Integrating the derivative of $e^{iu}$ shows $|e^{i\phi}-1|\le\int_0^{|\phi|}1\,\mathrm du=|\phi|$. Averaging preserves this bound by the triangle inequality. Thus the free-streaming multiplier differs from unity by at most $k\ell_{\rm fs}$ in a translation average. Even with $I=0$ this bound requires a velocity input and underpins the collisionless dark-matter sector of **Linear Matter Density Transfer Function** <Ref id="22.3.1" label="§22.3.1" />.

Q.E.D.

**In Plain English:**  
Section 22.3.2.1 formalizes the properties of the QBD proof regarding collisionless dark matter decoupling.

---

### 22.3.3 Lemma: Mészáros Perturbation Growth {#22.3.3}

:::info[**Mészáros Fundamental Pair via the Radiation and Matter Expansion Law**]
:::

Let $y=a/a_{\rm eq}>0$ with $a_{\rm eq}=\rho_{r,0}/\rho_{m,0}$, $H^2=H_{\rm eq}^2(1+y)/(2y^4)$ and $\ddot D+2H\dot D=4\pi G\rho_m D$ in the subhorizon approximation with smooth radiation and the full matter density assigned to the clustering source. Then a fundamental pair and its Wronskian in $y$ are

$$
D_1=1+\frac32 y,\qquad
D_2=D_1\ln\frac{\sqrt{1+y}+1}{\sqrt{1+y}-1}-3\sqrt{1+y},\qquad
W=D_1D_2'-D_1'D_2=-\frac1{y\sqrt{1+y}}.
$$

**In Plain English:**  
Section 22.3.3 formalizes the properties of the QBD lemma regarding mészáros perturbation growth.

---

### 22.3.3.1 Proof: Mészáros Perturbation Growth {#22.3.3.1}

:::tip[**Independent Growth Modes via Direct Substitution and Abel's Identity**]
:::

**I. Change of independent variable**

Since $\rho_r/\rho_m=(\rho_{r,0}/\rho_{m,0})a^{-1}=1/y$, equality occurs at $y=1$. The two densities there are equal, so $H_{\rm eq}^2=16\pi G\rho_{m,\rm eq}/3$ and $4\pi G\rho_m=3H_{\rm eq}^2/(4y^3)$. The cold approximation requires the scale restrictions of **Collisionless Dark Matter Decoupling** <Ref id="22.3.2" label="§22.3.2" />. Replacing the true gravitational source by $\rho_m D$ is a further approximation when baryons are pressure supported.

With primes denoting $y$ derivatives, $\dot y=yH$ gives

$$
\dot D=y H D',\qquad
\ddot D=yH(H+yH')D'+y^2H^2D''.
$$

After adding $2yH^2D'$ and dividing by $y^2H^2$, the coefficient of $D'$ and the source coefficient are

$$
\begin{aligned}
\frac3y+\frac{H'}H
&=\frac3y+\frac12\left(\frac1{1+y}-\frac4y\right)
=\frac{2+3y}{2y(1+y)}=:P(y),\\
\frac{4\pi G\rho_m}{y^2H^2}
&=\frac{3H_{\rm eq}^2}{4y^3}\frac{2y^4}{y^2H_{\rm eq}^2(1+y)}
=\frac3{2y(1+y)}.
\end{aligned}
$$

Multiplication by $2y(1+y)$ puts the equation in the form $\mathcal L D=2y(1+y)D''+(2+3y)D'-3D=0$.

**II. Verification of both modes**

Write $s=\sqrt{1+y}$ and $L=\ln[(s+1)/(s-1)]$. Since $D_1'=3/2$ and $D_1''=0$, $\mathcal L D_1=(2+3y)3/2-3(1+3y/2)=0$. Also

$$
s'=\frac1{2s},\quad s''=-\frac1{4s^3},\quad
L'=\frac1{2s}\left(\frac1{s+1}-\frac1{s-1}\right)=-\frac1{ys},\quad
L''=\frac1{y^2s}+\frac1{2ys^3}.
$$

Hence $2ys^2L''+(2+3y)L'=2s/y+1/s-(2+3y)/(ys)=0$ because $2s^2+y=2+3y$. The product rule now gives

$$
\begin{aligned}
\mathcal L(D_1L)
&=L\mathcal L D_1+D_1[2ys^2L''+(2+3y)L']+4ys^2D_1'L'
=-6s,\\
\mathcal L s
&=-\frac y{2s}+\frac{2+3y}{2s}-3s
=\frac{1+y}s-3s=-2s,\\
\mathcal L D_2&=-6s-3(-2s)=0.
\end{aligned}
$$

**III. Abel's identity and normalization**

Differentiation cancels the mixed first derivatives, giving $W'=D_1D_2''-D_1''D_2$. Inserting the differential equation cancels the two terms proportional to $D_1D_2$, leaving $W'=-P W$. Since $P=1/y+1/[2(1+y)]$, the product rule gives $(ysW)'=ys(W'+PW)=0$. Without dividing by $W$, its constant is

$$
\begin{aligned}
y s W
&=ys\left[D_1^2L'-3D_1s'+3D_1's\right]\\
&=-D_1^2-\frac32 yD_1+\frac92 y(1+y)\\
&=-1-3y-\frac94y^2-\frac32y-\frac94y^2+\frac92 y+\frac92y^2=-1.
\end{aligned}
$$

Thus $W=-1/(ys)$ never vanishes and the two solutions span the initial-data space at every positive $y$.

**IV. Late behavior**

For $s\to\infty$, $L=\ln[1+2/(s-1)]\to0$ and $3s/D_1=6s/(3s^2-1)\to0$. Hence $D_2/D_1=L-3s/D_1\to0$. Using the Wronskian to differentiate this quotient and integrating to infinity gives

$$
\left(\frac{D_2}{D_1}\right)'=\frac{W}{D_1^2},\qquad
\frac{D_2(y)}{D_1(y)}
=\int_y^\infty\frac{\mathrm du}{u\sqrt{1+u}\,(1+3u/2)^2}.
$$

For $u\ge y\ge1$ the denominator is at least $u\sqrt u(3u/2)^2=9u^{7/2}/4$. Thus

$$
0<\frac{D_2(y)}{D_1(y)}
\le\frac49\int_y^\infty u^{-7/2}\,\mathrm du
=\frac49\left[-\frac25u^{-5/2}\right]_y^\infty
=\frac8{45}y^{-5/2}.
$$

Since $D_1(y)\le5y/2$ for $y\ge1$, this gives $D_2(y)\le(4/9)y^{-3/2}$. Consequently $(c_1D_1+c_2D_2)/y\to3c_1/2$ for fixed coefficients. Linear growth in $a$ requires a nonzero growing component to establish the late-time transfer scaling (**Linear Matter Density Transfer Function** <Ref id="22.3.1" label="§22.3.1" />).

Q.E.D.

**In Plain English:**  
Section 22.3.3.1 formalizes the properties of the QBD proof regarding mészáros perturbation growth.

---

### 22.3.3.2 Calculation: Mészáros Growth ODE Integration {#22.3.3.2}

:::note[**Mészáros Growth and Matrix Determinant via Independent ODE Integration**]
:::

Verification of **Mészáros Perturbation Growth** <Ref id="22.3.3.1" label="§22.3.3.1" /> is based on the following protocols:

1.  **Initialization:** NumPy constructs the fundamental matrix of **Mészáros Perturbation Growth** <Ref id="22.3.3" label="§22.3.3" /> with rows $(D_1,D_2)$ and $(yD_1',yD_2')$. At each $y_0$ the system starts at unit contrast with logarithmic slope zero or one.
2.  **Execution:** For $N=\ln y$ and $V=yD'$, $\mathrm dV/\mathrm dN=V+y^2D''=V+[3yD-(2+3y)V]/[2(1+y)]=y(3D-V)/[2(1+y)]$. SciPy integrates this system to $y=10$ and samples equality exactly. The independent matrix solution uses coefficients obtained by solving the two initial equations.
3.  **Metric:** Each component error divided by one plus the magnitude of the reference value must stay below 100 times the relative tolerance, first $10^{-7}$ and then $10^{-11}$. The determinant is $yW$, so the maximum error in $\sqrt{1+y}\det+1$ must stay below $10^{-11}$.

```python
# §22.3.3.2 — Mészáros Growth ODE Integration
from pathlib import Path

import numpy as np
from scipy.integrate import solve_ivp


def basis(y):
    s = np.sqrt(1+y)
    L = 2*np.log1p(s)-np.log(y)
    D = 1+1.5*y
    return np.array([[D, D*L-3*s],
                     [1.5*y, 1.5*y*L-D/s-1.5*y/s]])


def rhs(N, state):
    y = np.exp(N)
    D, V = state
    return V, y*(3*D-V)/(2*(1+y))


def check(y0, slope, tol):
    # The state is (D, y D'). Include equality explicitly.
    t = np.unique(np.r_[np.linspace(np.log(y0), np.log(10), 501), 0.0])
    sol = solve_ivp(rhs, (t[0], t[-1]), [1., slope], t_eval=t,
                    method="DOP853", rtol=tol, atol=tol/100)
    if not sol.success:
        raise RuntimeError(sol.message)
    coeff = np.linalg.solve(basis(y0), [1., slope])
    y = np.exp(t)
    matrices = np.array([basis(u) for u in y])
    exact = matrices @ coeff
    err = np.max(abs(sol.y.T-exact)/(1+abs(exact)))
    det_err = np.max(abs(np.linalg.det(matrices)*np.sqrt(1+y)+1))
    if det_err > 1e-11 or err > 100*tol:
        raise ArithmeticError("Fundamental matrix check failed")
    return sol.y[0, np.searchsorted(t, 0.)], sol.y[0, -1], err, det_err


if __name__ == "__main__":
    lines = ["y0     slope     D(1)         D(10)        coarse err   fine err    det err"]
    for y0 in (0.1, 0.01, 0.001, 0.0001):
        for slope in (0., 1.):
            coarse = check(y0, slope, 1e-7)[2]
            eq, end, fine, det = check(y0, slope, 1e-11)
            lines.append(f"{y0:.4f}   {slope:.0f}    {eq:11.7f}  {end:12.7f}    "
                         f"{coarse:.2e}     {fine:.2e}    {det:.2e}")
    output = "\n".join(lines+["status: pass"]) + "\n"
    print(output, end="")
    path = Path("code/repo/python/outputs/22.3.3.2.txt")
    if path.parent.is_dir():
        path.write_text(output, encoding="utf8")
```

**Simulation Results:**
```text
y0     slope     D(1)         D(10)        coarse err   fine err    det err
0.1000   0      1.8060217    11.3944327    2.21e-07     1.33e-11    1.57e-13
0.1000   1      4.6265218    30.7037818    2.79e-07     1.48e-11    1.57e-13
0.0100   0      2.3514874    15.0337946    2.42e-07     1.38e-11    1.19e-13
0.0100   1      9.9008375    64.4136915    2.55e-07     1.42e-11    1.19e-13
0.0010   0      2.4766264    15.8488432    2.28e-07     1.39e-11    1.32e-13
0.0010   1     15.5824299   100.7712014    2.94e-07     1.48e-11    1.32e-13
0.0001   0      2.4968007    15.9793679    2.44e-07     1.35e-11    7.77e-14
0.0001   1     21.3288009   137.5475068    2.68e-07     1.47e-11    7.77e-14
status: pass
```

**In Plain English:**  
Section 22.3.3.2 formalizes the properties of the QBD calculation regarding mészáros growth ode integration.

---

### 22.3.4 Lemma: Radiation-Era Mode Matching {#22.3.4}

:::info[**Radiation-Era Matching via Density and Logarithmic Slope**]
:::

Let the Mészáros solution have $D(y_0)=U$ and $y_0D'(y_0)=V$ at $0<y_0<1$, with $U,V$ independent of $y_0$. Then its coefficients in $D=c_1D_1+c_2D_2$ are unique and satisfy

$$
c_1=U+V[\ln(4/y_0)-3]+o(1),\qquad c_2=-V+o(1)
\quad(y_0\downarrow0).
$$

**In Plain English:**  
Section 22.3.4 formalizes the properties of the QBD lemma regarding radiation-era mode matching.

---

### 22.3.4.1 Proof: Radiation-Era Mode Matching {#22.3.4.1}

:::tip[**Matching Coefficients and Logarithmic Dependence via Inversion of the Fundamental Matrix**]
:::

**I. Exact inversion**

At $y_0$ the two equations are $D_1c_1+D_2c_2=U$ and $D_1'c_1+D_2'c_2=V/y_0$. Multiplication of the first by $D_2'$ and subtraction of $D_2$ times the second gives $Wc_1=UD_2'-VD_2/y_0$. The other elimination gives $Wc_2=VD_1/y_0-UD_1'$. With $s_0=\sqrt{1+y_0}$ the nonzero determinant (**Mészáros Perturbation Growth** <Ref id="22.3.3" label="§22.3.3" />) gives

$$
c_1=s_0[VD_2(y_0)-Uy_0D_2'(y_0)],\qquad
c_2=s_0[Uy_0D_1'(y_0)-VD_1(y_0)].
$$

**II. Small matching scale**

The identity $(s-1)(s+1)=y$ gives

$$
L=\ln\frac{(s+1)^2}{y}=\ln(4/y)+2\ln[1+(s-1)/2].
$$

Since $0<s-1=y/(s+1)\le y/2$ and $0\le\ln(1+t)=\int_0^t(1+u)^{-1}\,\mathrm du\le t$ for $t\ge0$, the last term lies between zero and $y/2$. Thus

$$
\begin{aligned}
D_2&=(1+3y/2)[\ln(4/y)+O(y)]-3[1+O(y)]
=\ln(4/y)-3+O(y\ln(4/y)),\\
yD_2'&=\tfrac32 yL-D_1/s-3y/(2s)
=-1+O(y\ln(4/y)).
\end{aligned}
$$

Here $y\ln(4/y)\to0$ since $\ln v=\int_1^v u^{-1}\,\mathrm du\le2(\sqrt v-1)$ for $v=4/y\ge1$. The first coefficient is therefore

$$
c_1=[1+O(y_0)]\{V[\ln(4/y_0)-3]+U+O(y_0\ln(4/y_0))\},
$$

and $c_2=s_0[3Uy_0/2-V(1+3y_0/2)]=-V+O(y_0)$. Expansion of the first product leaves an error of order $y_0\ln(4/y_0)$, proving both limits.

**III. Scale dependence and an independent fit**

For fixed $y>0$, $D(y)=D_1(y)[U+V(\ln(4/y_0)-3)]-VD_2(y)+o(1)$. A nonzero fixed $V$ supplies the logarithm. If $V=0$, the limit is $UD_1(y)$. To relate $y_0$ to a wavenumber, define $k_{\rm eq}=a_{\rm eq}H_{\rm eq}/c$ and match at a fixed $kc/(aH)=\alpha$ inside the horizon. With $K=k/k_{\rm eq}$,

$$
\alpha=K\frac{\sqrt2\,y_0}{\sqrt{1+y_0}},\qquad
\ln(4/y_0)=\ln K+\ln(4\sqrt2/\alpha)-\tfrac12\ln(1+y_0).
$$

At fixed $\alpha$ the last term vanishes as $K\to\infty$. Dividing this response by a separately specified reference proportional to $K^2$ gives a $\ln K/K^2$ leading dependence for $V\ne0$. That division depends on the reference convention.

For comparison, the supplied dimensionless fit at $q=k/k_s>0$ with fixed scale $k_s$ is

$$
T_{\mathrm{fit}}(q)=\frac{\ln(1+2.34q)}{2.34q}
[1+3.89q+(16.1q)^2+(5.46q)^3+(6.71q)^4]^{-1/4}.
$$

Factoring $(6.71q)^4$ out of the bracket leaves $1+O(q^{-1})$. Also $\ln(1+2.34q)=\ln q+\ln(2.34+1/q)$, whose second term stays bounded. Hence $T_{\mathrm{fit}}\sim\ln q/[2.34(6.71)q^2]$. The matching equations fix neither these fitted constants nor $k_s$, motivating the unified ODE transfer system (**Linear Matter Density Transfer Function** <Ref id="22.3.1" label="§22.3.1" />).

Q.E.D.

**In Plain English:**  
Section 22.3.4.1 formalizes the properties of the QBD proof regarding radiation-era mode matching.

---

### 22.3.5 Lemma: Baryonic Jeans Mass Collapse {#22.3.5}

:::info[**Jeans Mass Contrast via a Common Gravitating Density**]
:::

Let $z_*^+$ and $z_*^-$ denote the high- and low-redshift sides of an idealized sound-speed switch at fixed physical matter density $\rho_m(z_*)$, and assume the Jeans balance $c_s^2 k_J^2/a_*^2=4\pi G\rho_m$ for comoving $k_J$. Then the mass inside a sphere of radius half the physical Jeans wavelength is

$$
M_J=\frac{\pi^{5/2}c_s^3}{6G^{3/2}\sqrt{\rho_m}},\qquad
\frac{M_J(z_*^-)}{M_J(z_*^+)}=\left(\frac{c_-}{c_+}\right)^3,
$$

where $c_+$ and $c_-$ denote the plasma and neutral gas speeds.

**In Plain English:**  
Section 22.3.5 formalizes the properties of the QBD lemma regarding baryonic jeans mass collapse.

---

### 22.3.5.1 Proof: Baryonic Jeans Mass Collapse {#22.3.5.1}

:::tip[**Absolute Jeans Scales via the Physical Wavelength and Thermal Sound Speed**]
:::

**I. Radius convention**

The pressure frequency is $c_s k/a_*$. Equality with $\sqrt{4\pi G\rho_m}$ gives $k_J=a_*\sqrt{4\pi G\rho_m}/c_s$. Thus

$$
\lambda_J=\frac{2\pi a_*}{k_J}
=\frac{2\pi c_s}{\sqrt{4\pi G\rho_m}}
=c_s\sqrt{\frac{\pi}{G\rho_m}},\qquad
M_J=\frac{4\pi}{3}\rho_m\frac{\lambda_J^3}{8}
=\frac{\pi^{5/2}c_s^3}{6G^{3/2}\sqrt{\rho_m}}.
$$

Dividing the two masses cancels the shared prefactor and density, leaving $c_-^3/c_+^3$.

**II. Reference density and speeds**

In REF use $u_*=1+1089.69592$ (**Visibility Modes and Optical Depth** <Ref id="22.1.7.2" label="§22.1.7.2" />). The physical densities are $\omega_j=h^2\Omega_j$ with $\omega_m=0.02237+0.1200=0.14237$ (**Ionization Fraction Evolution** <Ref id="22.1.5.2" label="§22.1.5.2" />). The mass density is

$$
\begin{aligned}
\rho_{100}&=\frac{3}{8\pi G}\left(\frac{10^5}{3.085677581\times10^{22}}\right)^2
\approx1.878342\times10^{-26}\,\mathrm{kg\,m^{-3}},\\
\rho_m(z_*)&=\rho_{100}\omega_m u_*^3
\approx(1.878342\times10^{-26})(0.14237)(1090.69592)^3\,\mathrm{kg\,m^{-3}}
\approx3.46980\times10^{-18}\,\mathrm{kg\,m^{-3}}.
\end{aligned}
$$

The plasma speed uses $\mathcal R_*=0.6227685$ (**Sound Horizon Scale Integration** <Ref id="22.2.3.2" label="§22.2.3.2" />). For the neutral comparison assume a monatomic gas at $T_b=3000\,\mathrm K$ with mean mass $\mu m_p$ and $\mu=1.22$. Since $P=\rho_b k_BT_b/(\mu m_p)$ and $P\propto\rho_b^{5/3}$ along an adiabat, $\mathrm dP/\mathrm d\rho_b=5P/(3\rho_b)$. Therefore

$$
\begin{aligned}
c_+&=\frac{299792.458}{\sqrt{3(1+0.6227685)}}\,\mathrm{km\,s^{-1}}
\approx135872.57\,\mathrm{km\,s^{-1}},\\
c_-&=\sqrt{\frac{5(1.380649\times10^{-23})(3000)}
{3(1.22)(1.6726219\times10^{-27})}}\,\mathrm{m\,s^{-1}}
\approx5816.31\,\mathrm{m\,s^{-1}}.
\end{aligned}
$$

**III. Absolute masses and scale restriction**

For $G=6.67430\times10^{-11}$ in SI units the common factor $\sqrt{\pi/(G\rho_m)}\approx1.165\times10^{14}\,\mathrm s$. Multiplying by the speeds in meters per second gives $\lambda_+\approx1.58253\times10^{22}\,\mathrm m$ and $\lambda_-\approx6.77435\times10^{17}\,\mathrm m$. With $M_\odot=1.98847\times10^{30}\,\mathrm{kg}$,

$$
\begin{aligned}
\frac{M_+}{M_\odot}
&\approx\frac{\pi(3.46980\times10^{-18})(1.58253\times10^{22})^3}{6(1.98847\times10^{30})}
\approx3.6211\times10^{18},\\
\frac{M_-}{M_\odot}
&\approx\frac{\pi(3.46980\times10^{-18})(6.77435\times10^{17})^3}{6(1.98847\times10^{30})}
\approx2.8405\times10^5,\\
\frac{M_-}{M_+}&\approx(5.816314/135872.572)^3\approx7.8442\times10^{-14}.
\end{aligned}
$$

The pressure-to-gravity coefficient ratio is $c_s^2 k^2/(4\pi G\rho_m a_*^2)=(k/k_J)^2$. For example, at $k=0.1\,\mathrm{Mpc}^{-1}$ the neutral comparison has $k_J=2\pi(3.085677581\times10^{22})/[1090.69592(6.77435\times10^{17})]\,\mathrm{Mpc}^{-1}\approx262.4\,\mathrm{Mpc}^{-1}$. Its coefficient ratio is $(0.1/262.4)^2\approx1.45\times10^{-7}$. This is a single-epoch diagnostic. Pressureless evolution requires control over the entire interval and negligible residual drag. The plasma mass uses the same Newtonian criterion for comparison and does not establish relativistic collapse on that scale.

Q.E.D.

**In Plain English:**  
Section 22.3.5.1 formalizes the properties of the QBD proof regarding baryonic jeans mass collapse.

---

### 22.3.5.2 Calculation: Physical Jeans Scales {#22.3.5.2}

:::note[**Jeans Mass and Composition Sensitivity via the Half-Wavelength Convention**]
:::

Verification of **Baryonic Jeans Mass Collapse** <Ref id="22.3.5.1" label="§22.3.5.1" /> is based on the following protocols:

1.  **Initialization:** REF, L01 and L10 retain the densities, helium abundances and conformal-time visibility modes (**Visibility Modes** <Ref id="22.1.7" label="§22.1.7" />) of the hydrogen calculation. The reference neutral gas uses $3000\,\mathrm K$ and $\mu=1.22$ in every run to isolate the density and loading dependence.
2.  **Execution:** The calculation computes the physical wavelengths, enclosed masses and comoving wavenumbers. In a separate neutral mixture the number of nuclei per unit mass is $(1-Y_p)/m_p+Y_p/(4m_p)=(1-3Y_p/4)/m_p$, so $\mu=(1-3Y_p/4)^{-1}$.
3.  **Metric:** The ratio of the independently enclosed masses divided by the cubed speed ratio must differ from one by less than $10^{-12}$. The last column of each second line reports the alternative neutral mass with composition-dependent $\mu$.

```python
# §22.3.5.2 — Physical Jeans Scales
from math import pi, sqrt
from pathlib import Path

G, kb, mp = 6.67430e-11, 1.380649e-23, 1.6726219e-27
c, mpc, solar = 299792458., 3.085677581e22, 1.98847e30
rho100 = 3*(1e5/mpc)**2/(8*pi*G)
wg, mu = 2.47e-5, 1.22
# Physical densities, conformal visibility mode and helium mass fraction
runs = {"REF": (0.02237, 0.1200, 1089.69592, 0.248),
        "L01": (0.022331370, 0.119634508, 1089.72494, 0.2483765279),
        "L10": (0.022331370, 0.119634508, 1089.34036, 0.2368548369)}


def scales(rho, speed, u):
    length = speed*sqrt(pi/(G*rho))
    mass = 4*pi*rho*(length/2)**3/3
    kJ = 2*pi*mpc/(length*u)
    return mass/solar, kJ


if __name__ == "__main__":
    lines = ["ID   rho [kg/m^3]  c+ [km/s]  c- [km/s]  M+ [Msun]  M- [Msun]  M-/M+"]
    for tag, (wb, wc, z, Y) in runs.items():
        u = 1+z
        rho = (wb+wc)*rho100*u**3
        R = 3*wb/(4*wg*u)
        hot = c/sqrt(3*(1+R))
        cold = sqrt(5*kb*3000/(3*mu*mp))
        plus, kplus = scales(rho, hot, u)
        minus, kminus = scales(rho, cold, u)
        ratio = minus/plus
        if abs(ratio/(cold/hot)**3-1) > 1e-12:
            raise ArithmeticError("Mass ratio disagrees")
        neutral_mu = 1/(1-0.75*Y)
        alt = scales(rho, cold*sqrt(mu/neutral_mu), u)[0]
        lines.append(f"{tag}  {rho:.7e}  {hot/1e3:.3f}  {cold/1e3:.6f}  "
                     f"{plus:.6e} {minus:.6e} {ratio:.6e}")
        lines.append(f"     kJ [1/Mpc]: {kplus:.6g}, {kminus:.6f}  "
                     f"neutral mu={neutral_mu:.7f}  M- [Msun]={alt:.6e}")
    output = "\n".join(lines+["status: pass"]) + "\n"
    print(output, end="")
    path = Path("code/repo/python/outputs/22.3.5.2.txt")
    if path.parent.is_dir():
        path.write_text(output, encoding="utf8")
```

**Simulation Results:**
```text
ID   rho [kg/m^3]  c+ [km/s]  c- [km/s]  M+ [Msun]  M- [Msun]  M-/M+
REF  3.4697975e-18  135872.572  5.816314  3.621088e+18 2.840451e+05 7.844190e-14
     kJ [1/Mpc]: 0.0112325, 262.397007  neutral mu=1.2285012  M- [Msun]=2.811018e+05
L01  3.4602246e-18  135918.310  5.816314  3.629757e+18 2.844377e+05 7.836274e-14
     kJ [1/Mpc]: 0.0112129, 262.027817  neutral mu=1.2289276  M- [Msun]=2.813439e+05
L10  3.4565657e-18  135909.122  5.816314  3.630941e+18 2.845882e+05 7.837863e-14
     kJ [1/Mpc]: 0.0112117, 261.981619  neutral mu=1.2160141  M- [Msun]=2.859886e+05
status: pass
```

**In Plain English:**  
Section 22.3.5.2 formalizes the properties of the QBD calculation regarding physical jeans scales.

---

### 22.3.6 Lemma: Common-Source Relative Motion {#22.3.6}

:::info[**Total Growth and Relative Velocity via a Common Gravitational Source**]
:::

Let $a(t)>0$ be increasing with $H=\dot a/a>0$, let $\delta_m=f_c\delta_c+f_b\delta_b$ for constant $f_c+f_b=1$, and assume $\ddot\delta_j+2H\dot\delta_j=4\pi G\rho_m\delta_m$ for $j=c,b$. Then $\delta_m$ obeys the one-fluid growth equation and the relative displacement $D=\delta_c-\delta_b$ satisfies

$$
a^2\dot D=a_i^2\dot D_i,\qquad
D(a)=D_i+a_i^2\dot D_i\int_{a_i}^a\frac{\mathrm du}{u^3H(u)}.
$$

**In Plain English:**  
Section 22.3.6 formalizes the properties of the QBD lemma regarding common-source relative motion.

---

### 22.3.6.1 Proof: Common-Source Relative Motion {#22.3.6.1}

:::tip[**Separation of the Growing and Relative Modes via Weighted Addition and Subtraction**]
:::

**I. Weighted source**

Multiplying by the respective fractions and summing gives

$$
\begin{aligned}
\ddot\delta_m+2H\dot\delta_m
&=f_c(\ddot\delta_c+2H\dot\delta_c)+f_b(\ddot\delta_b+2H\dot\delta_b)\\
&=(f_c+f_b)4\pi G\rho_m\delta_m=4\pi G\rho_m\delta_m.
\end{aligned}
$$

This separation uses the common force. A baryonic pressure term would contribute $-f_b c_{s,b}^2k^2\delta_b/a^2$ to the sum.

**II. Relative mode**

Subtraction instead gives $\ddot D+2H\dot D=4\pi G\rho_m(\delta_m-\delta_m)=0$. The product derivative is

$$
\frac{\mathrm d}{\mathrm dt}(a^2\dot D)
=a^2\ddot D+2a\dot a\dot D=a^2(\ddot D+2H\dot D)=0.
$$

Thus $\dot D=a_i^2\dot D_i/a^2$. Integration from $t_i$ to $t$ with $\mathrm dt=\mathrm da/(aH)$ gives $D-D_i=a_i^2\dot D_i\int_{a_i}^a u^{-3}H(u)^{-1}\,\mathrm du$. The cancellation holds even when smooth radiation and vacuum contribute to $H$.

**III. Reconstruction and data transfer**

Using $\delta_b=\delta_c-D$ yields $\delta_m=(f_c+f_b)\delta_c-f_bD=\delta_c-f_bD$. Hence

$$
\delta_c=\delta_m+f_bD,\qquad
\delta_b=\delta_m+(f_b-1)D=\delta_m-f_cD.
$$

Writing $N=\ln(a/a_i)$ gives $\dot\delta=H\delta_N$ and $\ddot\delta=H^2\delta_{NN}+\dot H\delta_N$. Dividing the component equation by $H^2$ gives

$$
\delta_{j,NN}+\left(2+\frac{\mathrm d\ln H}{\mathrm dN}\right)\delta_{j,N}
=\frac32\Omega_m(a)\delta_m,\qquad
\Omega_m(a)=\frac{8\pi G\rho_m}{3H^2}.
$$

If $H^2$ is proportional to $r+m+l$ with $r=\omega_ra^{-4}$, $m=\omega_ma^{-3}$ and constant $l=\omega_\Lambda$, then $\mathrm d\ln H/\mathrm dN=(-4r-3m)/[2(r+m+l)]$ and $\Omega_m(a)=m/(r+m+l)$. These are the coefficients used to test the relative invariant numerically for neutral baryons (**Baryonic Jeans Mass Collapse** <Ref id="22.3.5" label="§22.3.5" />) infalling into collisionless dark-matter wells (**Collisionless Dark Matter Decoupling** <Ref id="22.3.2" label="§22.3.2" />).

Q.E.D.

**In Plain English:**  
Section 22.3.6.1 formalizes the properties of the QBD proof regarding common-source relative motion.

---

### 22.3.7 Lemma: Baryon Gravitational Infall Catch-Up {#22.3.7}

:::info[**Baryon Recovery and Test-Fluid Error via the Exact Einstein-de Sitter Solution**]
:::

Let the common-force equations hold in an Einstein-de Sitter stage with $x=a/a_i\ge1$, $0\le f_b<1$, $\Delta\ne0$ and $(\delta_c,\delta_c',\delta_b,\delta_b')_{x=1}=\Delta(1,1,0,0)$ where primes denote $x$ derivatives. Then the recovery fraction is strictly increasing from zero to a limit of one and satisfies

$$
\frac{\delta_b}{\delta_c}=1-\frac{d}{f_c x+f_b d},\qquad
d=3-2x^{-1/2},\qquad
0\le\left(1-\frac d x\right)-\frac{\delta_b}{\delta_c}\le\frac{f_b}{4f_c},
$$

with a unique $90\%$ crossing at $(10-f_b)d=f_c x$.

**In Plain English:**  
Section 22.3.7 formalizes the properties of the QBD lemma regarding baryon gravitational infall catch-up.

---

### 22.3.7.1 Proof: Baryon Gravitational Infall Catch-Up {#22.3.7.1}

:::tip[**Recovery Threshold via Coupled Growth and a Bound on the Test-Fluid Approximation**]
:::

**I. Total growth**

Here $H=H_i x^{-3/2}$, $\Omega_m(a)=1$ and $\mathrm d/\mathrm dN=x\,\mathrm d/\mathrm dx$. With $m=\delta_m/\Delta$ the total equation (**Common-Source Relative Motion** <Ref id="22.3.6" label="§22.3.6" />) becomes

$$
x^2m''+xm'+(2-3/2)xm'=\tfrac32m,\qquad
m''+\frac3{2x}m'=\frac3{2x^2}m.
$$

For $m=x^p$, division by $x^{p-2}$ gives $p(p-1)+3p/2-3/2=(p-1)(p+3/2)=0$. The solutions $x,x^{-3/2}$ have Wronskian $-(3/2)x^{-3/2}-x^{-3/2}=-(5/2)x^{-3/2}\ne0$. Writing $m=A x+B x^{-3/2}$ gives $A+B=f_c$ and $A-3B/2=f_c$ from the initial weighted values. Subtraction gives $5B/2=0$, hence $m=f_c x$.

**II. Relative motion**

With $d=(\delta_c-\delta_b)/\Delta$, subtraction gives $d''+3d'/(2x)=0$, so $(x^{3/2}d')'=0$. Since $d(1)=d'(1)=1$,

$$
d'=x^{-3/2},\qquad
d=1+\int_1^x v^{-3/2}\,\mathrm dv=1+[-2v^{-1/2}]_1^x=3-2x^{-1/2}.
$$

Reconstruction gives $\delta_c/\Delta=f_c x+f_b d$ and $\delta_b/\Delta=f_c x-f_c d$. The denominator $f_c x+f_b d$ is positive. Subtraction of the two normalized contrasts gives $(f_c+f_b)d=d$, hence the stated ratio.

**III. Error against the test fluid**

Set $u=d/x=3/x-2/x^{3/2}$. Then $u(1)=1$, $u\to0$ and $u'=3(x^{-1/2}-1)/x^2<0$ for $x>1$. In the limit $f_b=0$ the ratio is $1-u$. For nonzero baryon loading the excess of that estimate is

$$
\begin{aligned}
(1-u)-\frac{\delta_b}{\delta_c}
&=\frac{u}{f_c+f_bu}-u
=\frac{u(1-f_c-f_bu)}{f_c+f_bu}
=\frac{f_bu(1-u)}{f_c+f_bu}.
\end{aligned}
$$

Since $0<u\le1$, $0\le u(1-u)=1/4-(u-1/2)^2\le1/4$. Using $f_c+f_bu\ge f_c>0$ gives the upper bound $f_b/(4f_c)$.

**IV. Unique recovery threshold**

The derivative of $1-u/(f_c+f_bu)$ with respect to $u$ is $-f_c/(f_c+f_bu)^2<0$. As $u$ decreases from one toward zero, the ratio increases from $1-1/(f_c+f_b)=0$ toward one. Continuity gives one crossing of $0.9$. Its equation is

$$
\frac{d}{f_c x+f_b d}=\frac1{10}
\iff 10d=f_c x+f_b d
\iff (10-f_b)(3-2/\sqrt{x})=f_c x.
$$

Define $F(x)=(10-f_b)(3-2/\sqrt{x})-f_c x$. For $f_b=0$, the values at $26.08399$ and $26.08400$ are approximately $7.29\times10^{-6}$ and $-1.95\times10^{-6}$, quantifying post-decoupling catch-up inside **Linear Matter Density Transfer Function** <Ref id="22.3.1" label="§22.3.1" />. For $f_b=0.0493/0.3138$, the values at $30.82600$ and $30.82601$ are approximately $7.32\times10^{-6}$ and $-5.33\times10^{-7}$. The sign brackets therefore give $x_{90}\approx26.084$ and $30.826$, respectively. Strictly greater recovery requires $x>x_{90}$.

Q.E.D.

**In Plain English:**  
Section 22.3.7.1 formalizes the properties of the QBD proof regarding baryon gravitational infall catch-up.

---

### 22.3.7.2 Calculation: Two-Fluid Baryon Infall ODE {#22.3.7.2}

:::note[**Two-Fluid Baryon Infall via Direct Integration and a Conserved Relative Momentum**]
:::

Verification of **Baryon Gravitational Infall Catch-Up** <Ref id="22.3.7.1" label="§22.3.7.1" /> is based on the following protocols:

1.  **Initialization:** The EdS and vacuum rows use $f_b=0.0493/0.3138$ and $z_i=1090$ with zero baryon seed. The next row changes only the seed to $0.01\Delta$. REF, L01 and L10 use their own densities and visibility modes as trial start times. REF dust+L removes radiation at fixed present expansion rate. REF later changes only the start to $1060$, a sensitivity test independent of the drag calculation.
2.  **Execution:** NumPy and SciPy integrate both contrasts in $N=\ln x$ with the coefficients of **Common-Source Relative Motion** <Ref id="22.3.6.1" label="§22.3.6.1" />. The threshold is bracketed on $[1,100]$ and $1+z_{90}=(1+z_i)/x_{90}$. The columns give the fraction at $30$, the threshold, its redshift and the present fraction.
3.  **Metric:** The normalized invariant $x^2(H/H_i)(\delta_{c,N}-\delta_{b,N})/\Delta$ must differ from one by less than $10^{-5}$. Independent quadrature of the final gap and the EdS ratio check have direct tolerance $10^{-6}$. The largest change in the four diagnostics on tightening the relative tolerance from $10^{-8}$ to $10^{-11}$ must stay below $10^{-5}$.

```python
# §22.3.7.2 — Two-Fluid Baryon Infall ODE
from pathlib import Path

import numpy as np
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq

wr = 2.47e-5*(1+0.2271*3.046)
h = 0.6736
old = 0.0493/0.3138
ref = 0.02237/0.14237
linked = 0.022331370/(0.022331370+0.119634508)


def ratio(x, fb):
    d = 3-2/np.sqrt(x)
    return 1-d/((1-fb)*x+fb*d)


def solve(fb, zi, seed, wm, rad, vacuum, tol):
    # N = log(a/ai). The two slopes are derivatives with respect to N.
    ai = 1/(1+zi)
    def H2(a):
        return rad/a**4+wm/a**3+vacuum

    def rhs(N, state):
        a = ai*np.exp(N)
        dc, vc, db, vb = state
        r, m = rad/a**4, wm/a**3
        drag = 2-(4*r+3*m)/(2*H2(a))
        force = 1.5*m/H2(a)*((1-fb)*dc+fb*db)
        return vc, force-drag*vc, vb, force-drag*vb

    last = np.log(1/ai)
    sol = solve_ivp(rhs, (0, last), [1., 1., seed, 0.],
                    method="DOP853", rtol=tol, atol=tol/100, dense_output=True)
    if not sol.success:
        raise RuntimeError(sol.message)
    x = np.geomspace(1, 1/ai, 401)
    dc, vc, db, vb = sol.sol(np.log(x))
    inv = x**2*np.sqrt(H2(ai*x)/H2(ai))*(vc-vb)
    err = np.max(abs(inv-1))
    gap = 1-seed+quad(lambda N: np.exp(-2*N)*np.sqrt(H2(ai)/H2(ai*np.exp(N))),
                      0, last, epsabs=1e-12, epsrel=1e-12)[0]
    if err > 1e-5 or abs(dc[-1]-db[-1]-gap) > 1e-6:
        raise ArithmeticError("Relative motion check failed")
    if rad == vacuum == seed == 0:
        if np.max(abs(db/dc-ratio(x, fb))) > 1e-6:
            raise ArithmeticError("EdS mismatch")

    def recovery(u):
        c, _, b, _ = sol.sol(np.log(u))
        return b/c
    threshold = brentq(lambda u: recovery(u)-0.90, 1, 100)
    return np.array([recovery(30), threshold, (1+zi)/threshold-1, recovery(1/ai)]), err


if __name__ == "__main__":
    lines = ["EdS fraction    ratio(30)   x90        analytic gap bound"]
    for label, f in [("test", 0.), ("old", old), ("REF", ref), ("linked", linked)]:
        root = brentq(lambda x: ratio(x, f)-0.9, 1, 100)
        lines.append(f"{label:7} {f:.7f} {ratio(30,f):.8f} {root:10.6f} {f/(4*(1-f)):.8f}")

    cases = [("EdS", old, 1090., 0., 1., 0., 0.),
             ("vacuum", old, 1090., 0., 0.3138, 0., 0.6862),
             ("seed 1%", old, 1090., 0.01, 0.3138, 0., 0.6862),
             ("REF dust+L", ref, 1089.69592, 0., 0.14237, 0., h*h-0.14237),
             ("REF", ref, 1089.69592, 0., 0.14237, wr, h*h-0.14237-wr),
             ("REF later", ref, 1060., 0., 0.14237, wr, h*h-0.14237-wr)]
    for tag, z in [("L01", 1089.72494), ("L10", 1089.34036)]:
        matter = 0.022331370+0.119634508
        cases.append((tag, linked, z, 0., matter, wr, h*h-matter-wr))
    lines.append("ID         ratio(30)   x90        z90        ratio(1/ai)  inv err  refinement")
    for name, *args in cases:
        coarse, _ = solve(*args, 1e-8)
        fine, err = solve(*args, 1e-11)
        change = np.max(abs(coarse-fine))
        if not change < 1e-5:
            raise ArithmeticError("Refinement failed")
        r, x90, z90, today = fine
        lines.append(f"{name:10} {r:.8f} {x90:10.6f} {z90:10.6f}  {today:.8f}  "
                     f"{err:.2e} {change:.2e}")
    output = "\n".join(lines+["status: pass"]) + "\n"
    print(output, end="")
    path = Path("code/repo/python/outputs/22.3.7.2.txt")
    if path.parent.is_dir():
        path.write_text(output, encoding="utf8")
```

**Simulation Results:**
```text
EdS fraction    ratio(30)   x90        analytic gap bound
test    0.0000000 0.91217161  26.083998 0.00000000
old     0.1571064 0.89747962  30.826009 0.04659735
REF     0.1571258 0.89747750  30.826704 0.04660417
linked  0.1573010 0.89745838  30.832992 0.04666582
ID         ratio(30)   x90        z90        ratio(1/ai)  inv err  refinement
EdS        0.89747962  30.826009  34.392191  0.99680515  9.61e-12 2.77e-07
vacuum     0.89747885  30.826284  34.391876  0.99595323  1.56e-11 2.73e-07
seed 1%    0.89797398  30.664097  34.579069  0.99597153  9.74e-12 7.32e-07
REF dust+L 0.89747673  30.826979  34.381213  0.99595194  8.06e-12 2.73e-07
REF        0.88019636  36.616950  28.786641  0.99518186  9.40e-12 1.09e-07
REF later  0.88064597  36.463488  28.097600  0.99506984  1.54e-11 1.09e-07
L01        0.88012703  36.640652  28.768164  0.99517573  9.70e-12 1.10e-07
L10        0.88013286  36.638660  28.759286  0.99517432  9.60e-12 1.10e-07
status: pass
```

**In Plain English:**  
Section 22.3.7.2 formalizes the properties of the QBD calculation regarding two-fluid baryon infall ode.

---

### 22.3.8 Proof: Linear Matter Density Transfer Function {#22.3.8}

:::tip[**Linear Density Transfer via Early Matching and Coupled Matter Evolution**]
:::

**I. Initial response**

The cold description requires small integrated transport and displacement on the chosen mode (**Collisionless Dark Matter Decoupling** <Ref id="22.3.2" label="§22.3.2" />). Within the early single-source approximation, write the cold response per unit initial seed as $T_c=c_1D_1+c_2D_2$. The matrix

$$
B(y)=\begin{pmatrix}D_1(y)&D_2(y)\\yD_1'(y)&yD_2'(y)\end{pmatrix}
$$

has determinant $yW=-1/\sqrt{1+y}$ (**Mészáros Perturbation Growth** <Ref id="22.3.3" label="§22.3.3" />). Since $y=a/a_{\rm eq}$, $\mathrm d/\mathrm d\ln a=y\,\mathrm d/\mathrm dy$. For the entry response $(U,V)$ and $y_i=a_i/a_{\rm eq}$, continuity of the contrast and logarithmic slope at the switch gives

$$
\binom{T_{c,i}}{T_{c,N,i}}
=B(y_i)\binom{c_1}{c_2}
=B(y_i)B(y_0)^{-1}\binom{U}{V}
$$

by **Radiation-Era Mode Matching** <Ref id="22.3.4" label="§22.3.4" />. This uses no impulsive force at the switch. The early response need not satisfy $T_{c,N,i}=T_{c,i}$, so the pure growing data in the comparison require a separate choice.

**II. Common evolution**

The neutral Jeans comparison reduces the pressure coefficient for $k\ll k_J$ (**Baryonic Jeans Mass Collapse** <Ref id="22.3.5" label="§22.3.5" />). The actual start of the pressureless model additionally requires that photon momentum exchange has become negligible. The baryon amplitude and slope at that time are independent inputs to this matching calculation.

For a common seed $S$, linearity gives

$$
\delta_m=\frac{\bar\rho_c\delta_c+\bar\rho_b\delta_b}{\bar\rho_c+\bar\rho_b}
=(f_cT_c+f_bT_b)S.
$$

Thus $T_m=f_cT_c+f_bT_b$ and likewise $T_{m,N,i}=f_cT_{c,N,i}+f_bT_{b,N,i}$. To make the evolution explicit, let $G_1,G_2$ solve the total growth equation with initial value and $N$-slope $(1,0)$ and $(0,1)$. The combination

$$
T_m(k,a)=G_1(a)T_{m,i}(k)+G_2(a)T_{m,N,i}(k)
$$

has the required initial value $T_{m,i}+0$ and derivative $0+T_{m,N,i}$. It solves the linear equation by superposition, hence is unique. The common-source difference law gives $a^2(\dot\delta_c-\dot\delta_b)=a_i^2(\dot\delta_{c,i}-\dot\delta_{b,i})$ (**Common-Source Relative Motion** <Ref id="22.3.6" label="§22.3.6" />).

**III. Growing-mode comparison**

For the Einstein-de Sitter data $x=1$ implies $\partial_N=x\partial_x=\partial_x$ at entry. The weighted initial amplitude and slope both equal $f_c\Delta$. Thus $\delta_m=f_c\Delta x$, and the difference is $\Delta(3-2x^{-1/2})$ (**Baryon Gravitational Infall Catch-Up** <Ref id="22.3.7" label="§22.3.7" />). Adding $f_b\Delta d$ to the total gives $\delta_c$ and subtracting $f_c\Delta d$ gives $\delta_b$. The test-fluid excess $f_b(d/x)(1-d/x)/(f_c+f_b d/x)$ is bounded by $f_b/(4f_c)$ as claimed.

Q.E.D.

**In Plain English:**  
Section 22.3.8 formalizes the properties of the QBD proof regarding linear matter density transfer function.

---

### 22.4.1 Theorem: Matter Power Spectrum Evolution {#22.4.1}

:::info[**Matter Covariance and Observable Projections via Linear Transfer and Smoothing**]
:::

Let $X(\mathbf k)$ be centered homogeneous initial modes with isotropic spectral covariance $C_{\rm init}(k)$, and let the linear density response at scale factor $a$ be $\delta_m=T X$ for the row $T=f_cT_c+f_bT_b$ with constant mass fractions summing to one. Assume finite variance at the chosen smoothing radius $R_s$, convergence of the correlation integral at the separations considered and no spatially constant density mode. Then the matter spectrum, isotropic correlation and trace variance of the tidal Hessian of $\nabla^2\phi=\delta_s$ with $\delta_s(\mathbf k)=W(kR_s)\delta_m(\mathbf k)$ satisfy

$$
\begin{aligned}
P_m(k,a)&=T(k,a)C_{\mathrm{init}}(k)T(k,a)^\dagger,\\
\xi(r,a)&=\frac1{2\pi^2}\int_0^\infty k^2P_m(k,a)\frac{\sin(kr)}{kr}\,\mathrm dk,\\
\operatorname{Var}(\operatorname{tr}\nabla\nabla\phi)
&=\frac1{2\pi^2}\int_0^\infty k^2P_m(k,a)|W(kR_s)|^2\,\mathrm dk=:\sigma_s^2,
\end{aligned}
$$

with the additional inversion $P_m(k)=-2\pi P_{1D}'(k)/(b_F^2 k)$ for $k>0$ under a continuous, integrable line-of-sight projection with known nonzero constant flux bias $b_F$ and no velocity anisotropy.

**In Plain English:**  
Section 22.4.1 formalizes the properties of the QBD theorem regarding matter power spectrum evolution.

---

### 22.4.2 Lemma: Linear Spectral Covariance {#22.4.2}

:::info[**Linear Spectral Covariance via the Component Transfer Rows**]
:::

Let $X$ have spectral covariance $C_{\rm init}$ and let $\delta_c=T_cX$, $\delta_b=T_bX$ with $\delta_m=f_c\delta_c+f_b\delta_b$. Then $P_m=T C_{\rm init}T^\dagger$ for $T=f_cT_c+f_bT_b$, and for one common seed of power $P_i$ and real component transfers the result is

$$
P_m=(f_c^2T_c^2+2f_cf_bT_cT_b+f_b^2T_b^2)P_i.
$$

**In Plain English:**  
Section 22.4.2 formalizes the properties of the QBD lemma regarding linear spectral covariance.

---

### 22.4.2.1 Proof: Linear Spectral Covariance {#22.4.2.1}

:::tip[**Coherent and Independent Contributions via Fourier Covariance**]
:::

**I. Spectral convention**

Use $\delta(\mathbf x)=\int e^{i\mathbf k\cdot\mathbf x}\delta(\mathbf k)\,\mathrm d^3k/(2\pi)^3$. Statistical homogeneity is expressed by

$$
\mathbb E[X(\mathbf k)X(\mathbf k')^\dagger]
=(2\pi)^3\delta_{\rm D}^{(3)}(\mathbf k-\mathbf k')C_{\mathrm{init}}(k).
$$

The Dirac distribution enforces equal wavevectors. The density contrast is dimensionless in position space, so its Fourier transform has units of volume. The covariance has units of volume squared and the wavevector delta has units of volume. The remaining power therefore has units of volume.

**II. Propagation**

At each epoch the mass-weighted contrast (**Linear Matter Density Transfer Function** <Ref id="22.3.1" label="§22.3.1" />) is $(f_cT_c+f_bT_b)X$. The deterministic rows pass through the expectation,

$$
\begin{aligned}
\mathbb E[\delta_m(\mathbf k)\overline{\delta_m(\mathbf k')}]
&=T(\mathbf k)\mathbb E[X(\mathbf k)X(\mathbf k')^\dagger]T(\mathbf k')^\dagger\\
&=(2\pi)^3\delta_{\rm D}^{(3)}(\mathbf k-\mathbf k')T(\mathbf k)C_{\mathrm{init}}(k)T(\mathbf k)^\dagger.
\end{aligned}
$$

Reading the coefficient gives $P_m$. Its nonnegativity follows by applying the positive semidefinite covariance form to the column $T^\dagger$.

**III. Cross power**

Writing $P_{ij}=T_i C_{\mathrm{init}} T_j^\dagger$, expansion gives

$$
P_m=f_c^2P_{cc}+f_cf_b(P_{cb}+P_{bc})+f_b^2P_{bb}
=f_c^2P_{cc}+2f_cf_b\operatorname{Re}P_{cb}+f_b^2P_{bb},
$$

because $P_{bc}=\overline{P_{cb}}$. For one common scalar seed with real transfers, $P_{cb}=T_cT_b P_i$. For independent centered component seeds the cross expectation factors into the product of two zero means. Dropping the cross term would therefore change the initial covariance in the coherent calculation of **Matter Power Spectrum Evolution** <Ref id="22.4.1" label="§22.4.1" />.

Q.E.D.

**In Plain English:**  
Section 22.4.2.1 formalizes the properties of the QBD proof regarding linear spectral covariance.

---

### 22.4.3 Lemma: Baryon Drag Epoch {#22.4.3}

:::info[**Baryon Drag Epoch via Integrated Photon Momentum Exchange**]
:::

Let $p=\mathrm d\tau/\mathrm dz>0$ be the prescribed Thomson opacity per redshift and $\mathcal R_b=b/(1+z)$ with $b=3\omega_b/(4\omega_\gamma)>0$. Then the baryon drag depth $\tau_d(z)=\int_0^z p(v)/\mathcal R_b(v)\,\mathrm dv$ has a unique unity crossing $z_d$ whenever it exceeds one at the upper endpoint, and for $z_d<z_*$ the drag sound horizon satisfies $r_s(z_d)>r_s(z_*)$.

**In Plain English:**  
Section 22.4.3 formalizes the properties of the QBD lemma regarding baryon drag epoch.

---

### 22.4.3.1 Proof: Baryon Drag Epoch {#22.4.3.1}

:::tip[**Momentum-Transfer Depth via the Baryon Euler Coefficient and a Foreground Completion**]
:::

**I. Drag convention**

The baryon Euler equation contains $(\chi/\mathcal R_b)(v_\gamma-v_b)$ with $\chi=-\mathrm d\tau/\mathrm d\eta$ (**Gravitational and Radiation Competing Forces** <Ref id="22.2.2" label="§22.2.2" />). With other forces suppressed and photon velocity held fixed, the slip $w=v_b-v_\gamma$ satisfies $w'=-(\chi/\mathcal R_b)w$ in conformal time. Integration from emission to today gives

$$
\frac{w(\eta_0)}{w(\eta)}=\exp\left[-\int_\eta^{\eta_0}\frac{\chi}{\mathcal R_b}\,\mathrm d\eta'\right],
\qquad
\int_\eta^{\eta_0}\frac{\chi}{\mathcal R_b}\,\mathrm d\eta'
=-\int_z^0\frac{p(v)}{\mathcal R_b(v)}\,\mathrm dv=\tau_d(z)
$$

for nonzero initial slip. Unit depth is the one-e-fold convention for this drag term. It does not turn the full coupled system into a sudden switch.

**II. Completing the foreground**

The computed hydrogen history covers $500\le z\le1600$ (**Peebles Recombination Kinetics** <Ref id="22.1.5" label="§22.1.5" />). Below $500$ adopt a residual fraction $x_f=x_e(500)$ and an instantaneous reionization prescription with one electron per hydrogen and one per helium nucleus below $z_{\rm re}$. Put $x_r=1+Y_p/[4(1-Y_p)]$ and

$$
p_1(z)=\frac{c\sigma_T n_H(z)}{(1+z)H(z)},\qquad
I_j(Z)=\int_0^Z p_1(v)\left(\frac{1+v}{b}\right)^j\,\mathrm dv.
$$

Then $p=x_e p_1$ and $x_e=x_f+(x_r-x_f)\mathbf1_{[0,z_{\rm re}]}$ on the foreground. Assigning excess Thomson depth $0.054$ to reionization fixes $(x_r-x_f)I_0(z_{\rm re})=0.054$. The two parts of the drag integral give

$$
\begin{aligned}
\tau_d(500)&=x_r I_1(z_{\rm re})+x_f[I_1(500)-I_1(z_{\rm re})]\\
&=x_f I_1(500)+(x_r-x_f)I_1(z_{\rm re}).
\end{aligned}
$$

The weight $(1+z)/b$ varies with epoch. A single Thomson offset cannot supply this weighted integral without a foreground history.

**III. Ordering of the roots**

For $z_2>z_1$, the integral of $p/\mathcal R_b$ on $[z_1,z_2]$ is positive. The continuous depth starts at zero, so a bracket around unity contains exactly one root. Write $J(z)=\int_{500}^z p/\mathcal R_b\,\mathrm dv$ with integrand evaluated at $v$. For $0<\tau_d(500)<1$, $J(z_d)=1-\tau_d(500)<1=J(z_{\rm cut})$ at the truncated root $z_{\rm cut}$. Thus $z_d<z_{\rm cut}$. If also $z_d<z_*$, splitting the positive sound integral (**Comoving Sound Horizon Scale** <Ref id="22.2.3" label="§22.2.3" />) gives

$$
r_s(z_d)-r_s(z_*)=\int_{z_d}^{z_*}\frac{c_s(v)}{H(v)}\,\mathrm dv>0.
$$

Q.E.D.

**In Plain English:**  
Section 22.4.3.1 formalizes the properties of the QBD proof regarding baryon drag epoch.

---

### 22.4.3.2 Calculation: Baryon Drag and Sound Horizons {#22.4.3.2}

:::note[**Baryon Drag and Sound Horizons via Recombination and Foreground Quadrature**]
:::

Verification of **Baryon Drag Epoch** <Ref id="22.4.3.1" label="§22.4.3.1" /> is based on the following protocols:

1.  **Initialization:** NumPy and SciPy reproduce the REF, L01 and L10 ionization inputs. The comparison uses the conformal-time modes from **Visibility Modes and Optical Depth** <Ref id="22.1.7.2" label="§22.1.7.2" />. The reionization root is bracketed between zero and 30.
2.  **Execution:** The calculation integrates the foreground separately and accumulates the remaining drag depth on the hydrogen grid. Interpolation at one gives the truncated root and interpolation at one minus the foreground gives the completed root. Quadrature in scale factor evaluates the two sound horizons.
3.  **Metric:** The completed root must lie below the truncated root and both below the photon mode. Tightening the Radau tolerance from $10^{-7}$ to $10^{-9}$ and the redshift spacing from $0.1$ to $0.025$ must change $z_d$ by less than $0.001$. The last column reports this change.

```python
# §22.4.3.2 — Baryon Drag and Sound Horizons
from pathlib import Path

import numpy as np
from scipy.integrate import solve_ivp, quad, cumulative_trapezoid
from scipy.optimize import brentq

# SI units. Physical densities are omega_j = Omega_j h^2.
c, kb, hbar = 2.99792458e8, 1.380649e-23, 1.054571817e-34
me, mp, G = 9.1093837e-31, 1.6726219e-27, 6.67430e-11
sigma, arad = 6.6524587e-29, 7.5657e-16
ion, wave, decay = 13.605693*1.602176634e-19, 121.567e-9, 8.22458
T0, h = 2.7255, 0.6736
H100 = 1e5 / 3.085677581e22
rho100 = 3*H100**2 / (8*np.pi*G)
wr = 2.47e-5 * (1 + 0.2271*3.046)
photons = 2*1.202056903159594/np.pi**2 * (kb*T0/(hbar*c))**3
wb_link = mp*6.10575086397e-10*photons/rho100
wc_link = wb_link * (1.6*np.pi/0.938272)
runs = {"REF": (0.02237, 0.1200, 0.248),
        "L01": (wb_link, wc_link, 0.2483765279),
        "L10": (wb_link, wc_link, 0.2368548369)}


def history(tag, start=1600, tol=1e-9):
    wb, wc, Y = runs[tag]
    wm = wb + wc
    fHe = Y/(4*(1-Y))

    def H(z):
        return H100*np.sqrt(wr*(1+z)**4 + wm*(1+z)**3 + (h*h-wr-wm))

    def hydrogen(z):
        return (1-Y)*wb*rho100/mp*(1+z)**3

    def phase(T):
        return (me*kb*T/(2*np.pi*hbar**2))**1.5

    def rhs(z, state):
        x, Tm = state
        Tg, rate, n = T0*(1+z), H(z), hydrogen(z)
        t4 = Tm/1e4
        alpha = 4.309e-19*t4**(-0.6166)/(1+0.6703*t4**0.5300)
        beta = alpha*phase(Tg)*np.exp(-ion/(4*kb*Tg))
        neutral = n*(1-x)
        escape = 8*np.pi*rate/wave**3
        C = (decay*neutral+escape)/((decay+beta)*neutral+escape)
        dx = C*(beta*(1-x)*np.exp(-3*ion/(4*kb*Tg))-alpha*n*x*x)
        gamma = 8*sigma*arad*Tg**4*x/(3*me*c*(1+x+fHe))
        dT = -2*rate*Tm + gamma*(Tg-Tm)
        return np.array([dx, dT])/(-(1+z)*rate)

    Ti = T0*(1+start)
    S = phase(Ti)*np.exp(-ion/(kb*Ti))/hydrogen(start)
    xi = 2/(1+np.sqrt(1+4/S))
    sol = solve_ivp(rhs, (start, 500), [xi, Ti], method="Radau",
                    rtol=tol, atol=tol/100, dense_output=True)
    if not sol.success:
        raise RuntimeError(sol.message)
    x, T = sol.sol(np.linspace(500, start, 4401))
    if not (np.all((x > 0) & (x <= 1)) and np.all(T > 0)):
        raise ArithmeticError("Unphysical sample")
    return sol.sol, H, hydrogen, rhs


def drag(tag, step, tol):
    wb, wc, Y = runs[tag]
    sol, H, n, _ = history(tag, tol=tol)
    b = 3*wb/(4*2.47e-5)
    floor = sol(500)[0]
    ionized = 1+Y/(4*(1-Y))

    def unit(z):
        return c*sigma*n(z)/((1+z)*H(z))

    def integral(z, power):
        return quad(lambda u: unit(u)*((1+u)/b)**power, 0, z, epsabs=1e-12)[0]

    # Excess reionization optical depth above a constant residual electron fraction.
    extra = ionized-floor
    zr = brentq(lambda z: extra*integral(z, 0)-0.054, 0, 30)
    low = floor*integral(500, 1)+extra*integral(zr, 1)
    grid = np.linspace(500, 1600, round(1100/step)+1)
    p = unit(grid)*sol(grid)[0]
    tau = cumulative_trapezoid(p*(1+grid)/b, grid, initial=0)
    if not (0 < low < 1 < tau[-1] and np.all(np.diff(tau) > 0)):
        raise ArithmeticError("Missing drag bracket")
    zd = np.interp(1-low, tau, grid)
    cut = np.interp(1, tau, grid)
    mode = {"REF": 1089.69592, "L01": 1089.72494, "L10": 1089.34036}[tag]

    def sound(z):
        def integrand(a):
            bg = wr+(wb+wc)*a+(h*h-wr-wb-wc)*a**4
            return 2997.92458/np.sqrt(3*(1+b*a)*bg)
        return quad(integrand, 0, 1/(1+z), epsabs=1e-10, epsrel=1e-11)[0]

    if not zd < cut < mode:
        raise ArithmeticError("Check epoch ordering")
    return np.array([zr, low, cut, zd, sound(zd), sound(mode)])


if __name__ == "__main__":
    lines = ["ID   z_re      low drag    cut root    z_d         rs(d) Mpc  rs(*) Mpc   dz"]
    for tag in runs:
        coarse = drag(tag, 0.1, 1e-7)
        fine = drag(tag, 0.025, 1e-9)
        shift = abs(fine[3]-coarse[3])
        if shift > 1e-3:
            raise ArithmeticError("Drag refinement failed")
        zr, low, cut, zd, sd, ss = fine
        lines.append(f"{tag} {zr:.6f}  {low:.8f} {cut:.6f} {zd:.6f}  "
                     f"{sd:.6f} {ss:.6f} {shift:.2e}")
    output = "\n".join(lines+["status: pass"]) + "\n"
    print(output, end="")
    path = Path("code/repo/python/outputs/22.4.3.2.txt")
    if path.parent.is_dir():
        path.write_text(output, encoding="utf8")
```

**Simulation Results:**
```text
ID   z_re      low drag    cut root    z_d         rs(d) Mpc  rs(*) Mpc   dz
REF 7.791371  0.00780567 1060.652174 1060.066449  147.115164 144.486051 2.19e-05
L01 7.795505  0.00781987 1060.550172 1059.963414  147.253649 144.608949 2.23e-05
L10 7.737759  0.00782159 1060.166529 1059.580570  147.288357 144.642465 1.81e-05
status: pass
```

**In Plain English:**  
Section 22.4.3.2 formalizes the properties of the QBD calculation regarding baryon drag and sound horizons.

---

### 22.4.4 Lemma: Einstein-Boltzmann Transfer Function {#22.4.4}

:::info[**First-Principles Linear Matter Transfer via Coupled Newtonian-Gauge Einstein-Boltzmann Equations**]
:::

Let the linear perturbation state $y(x) = (\Phi, \delta_c, v_c, \delta_b, v_b, \Theta_{0\dots\ell_{\max}}, \mathcal N_{0\dots\ell_{\max}})^{\mathsf T}$ evolve in $x = \ln a$ from adiabatic radiation-era initial data at $a_i = 10^{-6}$ for unit primordial curvature ($\mathcal R = 1$) under the coupled Newtonian-gauge Einstein-Boltzmann system with Peebles opacity $\tau_x = c\sigma_T n_e(a)/H(a)$, switching sub-horizon modes ($k > 0.03\,\mathrm{Mpc}^{-1}$) to exact radiation-free two-fluid growth below $z_{\mathrm{sw}} = 100$. Then the present mass-weighted density transfer $\delta_m(k, 1) = f_c\delta_c(k, 1) + f_b\delta_b(k, 1)$ satisfies the direct primordial power relation

$$
P_m(k, 1) = \frac{2\pi^2}{k^3}\lvert\delta_m(k, 1)\rvert^2 A_s\left(\frac{k}{k_p}\right)^{n_s - 1}.
$$

**In Plain English:**  
Section 22.4.4 formalizes the properties of the QBD lemma regarding einstein-boltzmann transfer function.

---

### 22.4.4.1 Proof: Einstein-Boltzmann Transfer Function {#22.4.4.1}

:::tip[**Linear Evolution Matrix, Adiabatic Initialization, and Two-Stage Growth via Exact Jacobian**]
:::

**I. Coupled Newtonian-gauge hierarchy**

With $\kappa = k/\mathcal H$, $\mathcal R_b = 3\omega_b a/(4\omega_\gamma)$, and Peebles free-electron fraction $x_e(a)$ (**Peebles Recombination Kinetics** <Ref id="22.1.5" label="§22.1.5" />), the metric potentials obey $\Psi = -\Phi - \frac{12}{\kappa^2}(\Omega_\gamma\Theta_2 + \Omega_\nu\mathcal N_2)$ and $\Phi_x = \Psi + \frac{1}{2}(\Omega_c\delta_c + \Omega_b\delta_b + 4\Omega_\gamma\Theta_0 + 4\Omega_\nu\mathcal N_0) - \frac{\kappa^2}{3}\Phi$. Cold $B_4$ dark matter, baryons, photons, and massless neutrinos evolve linearly as $\mathrm dy/\mathrm dx = M(k, x)y$:

$$
\begin{aligned}
\delta_{c,x} &= -\kappa v_c - 3\Phi_x, & v_{c,x} &= -v_c + \kappa\Psi, \\
\delta_{b,x} &= -\kappa v_b - 3\Phi_x, & v_{b,x} &= -v_b + \kappa\Psi + \frac{\tau_x}{\mathcal R_b}(3\Theta_1 - v_b), \\
\Theta_{0,x} &= -\kappa\Theta_1 - \Phi_x, & \Theta_{1,x} &= \frac{\kappa}{3}(\Theta_0 - 2\Theta_2 + \Psi) + \tau_x\!\left(\frac{v_b}{3} - \Theta_1\right),
\end{aligned}
$$

with quadrupole shear $\Theta_{2,x} = \frac{\kappa}{5}(2\Theta_1 - 3\Theta_3) - \frac{3}{4}\tau_x\Theta_2$ and standard free-streaming closure at $\ell_{\max}$.

**II. Adiabatic radiation-era initialization**

Deep in radiation domination ($a_i = 10^{-6}$, $\kappa_i \ll 1$) with neutrino fraction $f_\nu = \omega_\nu/\omega_r$, unit primordial curvature $\mathcal R = 1$ uniquely fixes the super-horizon growing mode (**Radiation-Era Mode Matching** <Ref id="22.3.4" label="§22.3.4" />):

$$
\Psi_i = -\frac{10}{15 + 4f_\nu}, \qquad
\Phi_i = \frac{10 + 4f_\nu}{15 + 4f_\nu}, \qquad
\Theta_{0,i} = \mathcal N_{0,i} = -\frac{\Psi_i}{2}, \qquad
\delta_{c,i} = \delta_{b,i} = -\frac{3\Psi_i}{2},
$$

with velocities $v_{c,i} = v_{b,i} = 3\Theta_{1,i} = 3\mathcal N_{1,i} = \frac{1}{2}\kappa_i\Psi_i$ and neutrino quadrupole $\mathcal N_{2,i} = \frac{1}{30}\kappa_i^2\Psi_i$.

**III. Two-stage sub-horizon continuation and covariance propagation**

For large scales ($k \le 0.03\,\mathrm{Mpc}^{-1}$), the full hierarchy integrates directly to $a = 1$. For sub-horizon modes ($k > 0.03\,\mathrm{Mpc}^{-1}$), once $z < z_{\mathrm{sw}} = 100$ both $\Omega_r/\Omega_m$ and $\tau_x$ are negligible and photons have free-streamed away, so the exact five-state system $(\Phi, \delta_c, v_c, \delta_b, v_b)$ propagates the matched state smoothly to $a = 1$. Evaluating $\delta_m(k, 1) = f_c\delta_c(k, 1) + f_b\delta_b(k, 1)$ and applying **Linear Spectral Covariance** <Ref id="22.4.2" label="§22.4.2" /> to $\mathcal P_{\mathcal R}(k) = A_s(k/k_p)^{n_s - 1}$ yields $P_m(k, 1) = \frac{2\pi^2}{k^3}\lvert\delta_m(k, 1)\rvert^2 A_s(k/k_p)^{n_s - 1}$, with multipole truncation verified to **0.16%** between $\ell_{\max} = 8$ and $\ell_{\max} = 12$.

Q.E.D.

**In Plain English:**  
Section 22.4.4.1 formalizes the properties of the QBD proof regarding einstein-boltzmann transfer function.

---

### 22.4.5 Lemma: Spherical Variance Normalization {#22.4.5}

:::info[**First-Principles Spherical Variance and Neutrino Free-Streaming Shift via the Top-Hat Window**]
:::

Let $P_m(k, 1) = \frac{2\pi^2}{k^3}\lvert\delta_m(k, 1)\rvert^2 A_s(k/k_p)^{n_s - 1}$ be the first-principles Einstein-Boltzmann matter power spectrum anchored to Chapter 19's primordial curvature amplitude $A_s = 2.10 \times 10^{-9}$ at $k_p = 0.05\,\mathrm{Mpc}^{-1}$. Then at radius $R_8 = 8\,h^{-1}\mathrm{Mpc}$ the predicted spherical top-hat fluctuation amplitude satisfies

$$
\sigma_8^2 = \frac{1}{2\pi^2}\int_0^\infty k^2 P_m(k, 1) W(k R_8)^2\,\mathrm dk, \qquad
W(x) = \frac{3(\sin x - x\cos x)}{x^3}, \quad W(0) = 1,
$$

yielding $\sigma_8 = 0.8221$ for the locked Chapter 19-21 massless-neutrino inventory ($0.8243$ for Planck REF at $\ell_{\max} = 12$), which shifts to $\sigma_8 \approx 0.8114$ under the $-1.3\%$ free-streaming suppression of Chapter 20's $\sum m_\nu \approx 0.0595\,\mathrm{eV}$ neutrino mass sum.

**In Plain English:**  
Section 22.4.5 formalizes the properties of the QBD lemma regarding spherical variance normalization.

---

### 22.4.5.1 Proof: Spherical Variance Normalization {#22.4.5.1}

:::tip[**Spherical Variance and Massive-Neutrino Suppression via the Top-Hat Fourier Window**]
:::

**I. Fourier window**

Align the polar axis with $\mathbf k$. With $\mu = \cos\theta$, the spherical shell average is $\frac{1}{2}\int_{-1}^1 e^{i k r \mu}\,\mathrm d\mu = \sin(kr)/(kr)$. Averaging over the ball of radius $R$ with $v = kr$ gives

$$
W(kR) = \frac{3}{R^3}\int_0^R r^2\frac{\sin(kr)}{kr}\,\mathrm dr
= \frac{3}{(kR)^3}\bigl[\sin v - v\cos v\bigr]_0^{kR}
= 1 - \frac{(kR)^2}{10} + \frac{(kR)^4}{280} + O\bigl((kR)^6\bigr).
$$

**II. Convergence and direct prediction from $A_s$**

Smoothing multiplies each Fourier mode by $W(kR)$, so **Linear Spectral Covariance** <Ref id="22.4.2" label="§22.4.2" /> fixes $\sigma_R^2 = \frac{1}{2\pi^2}\int_0^\infty k^2 P_m(k, 1) W(kR)^2\,\mathrm dk$. Because $\delta_m(k, 1) \propto k^2$ on super-horizon scales ($k \to 0$) and $\delta_m(k, 1) = O(\ln k)$ on sub-horizon scales while $\lvert W(x)\rvert \le 6/x^2$, the integrand converges strictly at both endpoints for $-3 < n_s < 5$ (**Einstein-Boltzmann Transfer Function** <Ref id="22.4.4" label="§22.4.4" />). Evaluating the integral directly from Chapter 19's $A_s = 2.10 \times 10^{-9}$ requires zero external $\sigma_8$ calibration and produces $\sigma_8 = 0.8221$ (Locked Linked, $\ell_{\max} = 8$) and $\sigma_8 = 0.8257 \to 0.8243$ (Planck REF, $\ell_{\max} = 8 \to 12$).

**III. Free-streaming suppression from Chapter 20 neutrino masses**

The coupled ODE hierarchy models three relativistic massless neutrino species. Including the three-generation normal-ordered seesaw mass sum $\sum m_\nu \approx 0.0595\,\mathrm{eV}$ established in Chapter 20 (**Sakharov Compliance** <Ref id="20.2.1" label="§20.2.1" />) gives a neutrino matter fraction $f_\nu = \sum m_\nu / (93.14\,\mathrm{eV}\,\omega_m) \approx 0.00452$. Standard linear free-streaming suppression below the neutrino Jeans scale reduces small-scale matter growth by $\Delta\sigma_8/\sigma_8 \approx -3 f_\nu \approx -1.3\%$, mapping the locked massless-neutrino prediction $0.8221$ directly to $\sigma_8 \approx 0.8114$, matching Planck 2018 ($0.811 \pm 0.006$).

Q.E.D.

**In Plain English:**  
Section 22.4.5.1 formalizes the properties of the QBD proof regarding spherical variance normalization.

---

### 22.4.6 Lemma: BAO Standard Ruler {#22.4.6}

:::info[**Acoustic Peak Statistics via the Isotropic Fourier Transform**]
:::

Let $P(k)$ be a nonnegative isotropic spectrum at a fixed epoch with $\int_0^\infty k^2P(k)\,\mathrm dk<\infty$. Then for $r>0$ the correlation and the derivatives used to localize the two acoustic statistics satisfy

$$
\begin{aligned}
\xi(r)&=\frac1{2\pi^2}\int_0^\infty k^2P(k)\operatorname{sinc}(kr)\,\mathrm dk,\\
r\xi'(r)&=C(r)-\xi(r),\qquad
(r^2\xi)'=r[C(r)+\xi(r)],\\
C(r)&=\frac1{2\pi^2}\int_0^\infty k^2P(k)\cos(kr)\,\mathrm dk .
\end{aligned}
$$

**In Plain English:**  
Section 22.4.6 formalizes the properties of the QBD lemma regarding bao standard ruler.

---

### 22.4.6.1 Proof: BAO Standard Ruler {#22.4.6.1}

:::tip[**Distinct Stationarity Conditions via Angular Integration and Differentiation**]
:::

**I. From power to separation**

In the inverse Fourier representation of $\mathbb E[\delta(\mathbf x+\mathbf r)\overline{\delta(\mathbf x)}]$, the Dirac distribution sets $\mathbf k'=\mathbf k$ (**Linear Spectral Covariance** <Ref id="22.4.2" label="§22.4.2" />). The product of phases reduces to $e^{i\mathbf k\cdot(\mathbf x+\mathbf r)}e^{-i\mathbf k\cdot\mathbf x}=e^{i\mathbf k\cdot\mathbf r}$. The angular integral is the polar mean derived in **Spherical Variance Normalization** <Ref id="22.4.5.1" label="§22.4.5.1" />. Hence

$$
\xi(r)=\int_0^\infty\frac{k^2P(k)}{(2\pi)^3}
\left[2\pi\int_{-1}^1e^{i k r \mu}\,\mathrm d\mu\right]\mathrm dk
=\frac1{2\pi^2}\int_0^\infty k^2P(k)\frac{\sin(kr)}{kr}\,\mathrm dk .
$$

The unwindowed fit at $n_s=0.965$ satisfies the stronger integrability premise here. At high $k$, $k^2P(k)=O(k^{n_s-2}\ln^2 k)$ and the substitution $t=\ln k$ gives the convergent tail $\int t^2e^{-(1-n_s)t}\,\mathrm dt$ since $1-n_s=0.035>0$.

**II. The two derivatives**

For $r>0$, $\partial_r\operatorname{sinc}(kr)=[\cos(kr)-\operatorname{sinc}(kr)]/r$. On $r\ge r_0>0$ its magnitude is bounded by $2/r_0$, so the integrable weight permits differentiation under the integral. Multiplying by $r$ gives $r\xi'=C-\xi$. The product rule gives

$$
(r^2\xi)'=2r\xi+r^2\xi'=2r\xi+r(C-\xi)=r(C+\xi).
$$

At a positive stationary value of $\xi$, the derivative of $r^2\xi$ is $2r\xi>0$. The two positive peaks therefore cannot have the same location.

**III. Finite numerical statistic**

The calculation uses a uniform $k_h$ grid from zero to $K$ and multiplies the correlation integrand by a cosine taper. The multiplier is one up to $K/2$ and $[1+\cos(\pi(2k_h/K-1))]/2$ above $K/2$, vanishing at $K$. The variance calibration precedes tapering. Denote the tapered correlation by $\xi_K$. Its derivative formulas use the same multiplier in both integrals.

A positive-to-negative derivative bracket identifies a candidate maximum. The calculation refines that bracket and tests both sides of the root. For the control the opposite change identifies a minimum. A sampled sign pattern cannot rule out unresolved roots, and stability across cutoffs measures numerical sensitivity rather than observational uncertainty.

Q.E.D.

**In Plain English:**  
Section 22.4.6.1 formalizes the properties of the QBD proof regarding bao standard ruler.

---

### 22.4.6.2 Calculation: Matter Power Spectrum and BAO {#22.4.6.2}

:::note[**First-Principles Matter Spectrum, Variance, and BAO Localization via Einstein-Boltzmann ODEs**]
:::

Verification of **BAO Standard Ruler** <Ref id="22.4.6.1" label="§22.4.6.1" /> is based on the following protocols:

1.  **Initialization:** Solve the Peebles recombination history from $z = 1600$ to $z = 0$ and initialize the Newtonian-gauge Einstein-Boltzmann hierarchy (**Einstein-Boltzmann Transfer Function** <Ref id="22.4.4" label="§22.4.4" />) at $a_i = 10^{-6}$ for both Planck REF ($\ell_{\max} = 8$ and $\ell_{\max} = 12$) and the locked Chapter 19-21 linked parameters ($\omega_b = 0.0223314$, $\omega_c = \frac{16}{3}\omega_b$, $Y_p = 0.24184$, $n_s = 0.965292$, $A_s = 2.10 \times 10^{-9}$).
2.  **Execution:** Integrate 80 logarithmically spaced modes across $k \in [10^{-3}, 1.5]\,\mathrm{Mpc}^{-1}$ using the exact analytic Jacobian (switching sub-horizon modes $k > 0.03\,\mathrm{Mpc}^{-1}$ to exact two-fluid growth below $z_{\mathrm{sw}} = 100$), evaluate $\sigma_8$ directly from $A_s$ via the top-hat window, and compute the cosine-tapered Fourier correlation $r^2\xi(r)$ across $r \in [120, 175]\,\mathrm{Mpc}$.
3.  **Metric:** Confirm multipole convergence $\lvert\sigma_8(12) - \sigma_8(8)\rvert/\sigma_8(12) < 0.002$ ($0.16\%$), turnover $k_{\mathrm{peak}} = 0.0165\,h\,\mathrm{Mpc}^{-1}$, real-space BAO peak $r_{\mathrm{BAO}} = 151.25\,\mathrm{Mpc}$ ($101.88\,h^{-1}\mathrm{Mpc}$) Linked and $151.00\,\mathrm{Mpc}$ ($101.71\,h^{-1}\mathrm{Mpc}$) REF ($\ell_{\max} = 12$), and massless-neutrino $\sigma_8 = 0.8221$ shifting to $0.8114$ under the $-1.3\%$ Chapter 20 neutrino-mass correction.

```python
# §22.4.6.2 — Einstein-Boltzmann Matter Power Spectrum, sigma_8, and BAO
from pathlib import Path

import numpy as np
from scipy.integrate import cumulative_trapezoid, solve_ivp

c = 2.99792458e8
kb, hbar = 1.380649e-23, 1.054571817e-34
me, mp, G = 9.1093837e-31, 1.6726219e-27, 6.67430e-11
sigma_T, arad = 6.6524587e-29, 7.5657e-16
E_ion, lam_a, Lam2s = 13.605693 * 1.602176634e-19, 121.567e-9, 8.22458
mpc = 3.085677581e22
T0, h = 2.7255, 0.6736
wg = 2.47e-5
wnu = wg * 0.2271 * 3.046
wr = wg + wnu
fnu = wnu / wr
H100 = 1e5 / mpc
rho100 = 3.0 * H100**2 / (8.0 * np.pi * G)
A_s, k_p = 2.10e-9, 0.05


def run_matter_model(label, wb, wc, Yp, n_s, LMAX=8):
    wm = wb + wc
    wl = h * h - wm - wr
    fb, fc = wb / wm, wc / wm
    nH0 = (1.0 - Yp) * wb * rho100 / mp
    fHe = Yp / (4.0 * (1.0 - Yp))
    b_load = 3.0 * wb / (4.0 * wg)

    def H_si(a):
        return H100 * np.sqrt(wr / a**4 + wm / a**3 + wl)

    def calH_mpc(a):
        return a * H_si(a) * mpc / c

    def rhs_peebles(z, y):
        x, Tm = y
        Tg, rate = T0 * (1.0 + z), H_si(1.0 / (1.0 + z))
        n = nH0 * (1.0 + z)**3
        t4 = max(Tm, 1.0) / 1e4
        alpha = 4.309e-19 * t4**(-0.6166) / (1.0 + 0.6703 * t4**0.5300)
        beta = alpha * (me * kb * Tg / (2.0 * np.pi * hbar**2))**1.5 * np.exp(-min(E_ion / (4.0 * kb * Tg), 700.0))
        esc = 8.0 * np.pi * rate / lam_a**3
        C = (Lam2s * n * (1.0 - x) + esc) / ((Lam2s + beta) * n * (1.0 - x) + esc)
        dx = C * (beta * (1.0 - x) * np.exp(-min(3.0 * E_ion / (4.0 * kb * Tg), 700.0)) - alpha * n * x * x)
        gamma = 8.0 * sigma_T * arad * Tg**4 * x / (3.0 * me * c * (1.0 + x + fHe))
        dT = -2.0 * rate * Tm + gamma * (Tg - Tm)
        return np.array([dx, dT]) / (-(1.0 + z) * rate)

    Ti = T0 * 1601.0
    S = (me * kb * Ti / (2.0 * np.pi * hbar**2))**1.5 * np.exp(-E_ion / (kb * Ti)) / (nH0 * 1601.0**3)
    xi = 2.0 / (1.0 + np.sqrt(1.0 + 4.0 / S))
    sol_p = solve_ivp(rhs_peebles, (1600.0, 0.0), [xi, Ti], method="Radau", rtol=1e-9, atol=1e-11, dense_output=True)
    assert sol_p.success

    z_full = np.concatenate([np.linspace(0.0, 500.0, 501)[:-1], np.linspace(500.0, 1600.0, 4401)])
    xe_full = np.maximum(sol_p.sol(z_full)[0], 1e-12)
    x_tab = -np.log(1.0 + z_full)[::-1]
    xe_tab = xe_full[::-1]

    x_bg = np.linspace(np.log(1e-6), 0.0, 4000)
    eta_bg = cumulative_trapezoid(1.0 / calH_mpc(np.exp(x_bg)), x_bg, initial=0.0) + 1.0 / calH_mpc(1e-6)

    dim = 5 + 2 * (LMAX + 1)
    off = 5 + LMAX + 1
    x0_tab, xe_high = float(x_tab[0]), float(xe_tab[0])

    def build_matrix(k_mpc, x):
        a = np.exp(x)
        E2 = wr / a**4 + wm / a**3 + wl
        H_val = H100 * np.sqrt(E2)
        H_c = a * H_val * mpc / c
        kap = k_mpc / H_c
        Oc, Ob = (wc / a**3) / E2, (wb / a**3) / E2
        Og, Onu = (wg / a**4) / E2, (wnu / a**4) / E2
        R_b = b_load * a
        xe = xe_high if x <= x0_tab else float(np.interp(x, x_tab, xe_tab))
        tau_x = c * sigma_T * nH0 * xe / (a**3 * H_val)
        H_eta = H_c * float(np.interp(x, x_bg, eta_bg))

        M = np.zeros((dim, dim))
        c_th2, c_nu2 = -12.0 * Og / (kap * kap), -12.0 * Onu / (kap * kap)
        M[0, 0] = -1.0 - (kap * kap) / 3.0
        M[0, 1], M[0, 3], M[0, 5], M[0, 7] = 0.5 * Oc, 0.5 * Ob, 2.0 * Og, c_th2
        M[0, off], M[0, off + 2] = 2.0 * Onu, c_nu2

        M[1, :] = -3.0 * M[0, :]
        M[1, 2] -= kap
        M[2, 0], M[2, 2], M[2, 7], M[2, off + 2] = -kap, -1.0, kap * c_th2, kap * c_nu2
        M[3, :] = -3.0 * M[0, :]
        M[3, 4] -= kap
        M[4, 0], M[4, 4], M[4, 6] = -kap, -1.0 - tau_x / R_b, 3.0 * tau_x / R_b
        M[4, 7], M[4, off + 2] = kap * c_th2, kap * c_nu2

        M[5, :] = -M[0, :]
        M[5, 6] -= kap
        M[6, 0], M[6, 4], M[6, 5], M[6, 6] = -kap / 3.0, tau_x / 3.0, kap / 3.0, -tau_x
        M[6, 7], M[6, off + 2] = (-2.0 * kap / 3.0) + (kap / 3.0) * c_th2, (kap / 3.0) * c_nu2
        M[7, 6], M[7, 7], M[7, 8] = 2.0 * kap / 5.0, -0.75 * tau_x, -3.0 * kap / 5.0
        for l in range(3, LMAX):
            M[5 + l, 5 + l - 1] = kap * l / (2 * l + 1)
            M[5 + l, 5 + l] = -tau_x
            M[5 + l, 5 + l + 1] = -kap * (l + 1) / (2 * l + 1)
        M[5 + LMAX, 5 + LMAX - 1] = kap
        M[5 + LMAX, 5 + LMAX] = -((LMAX + 1) / H_eta) - tau_x

        M[off, :] = -M[0, :]
        M[off, off + 1] -= kap
        M[off + 1, 0], M[off + 1, 7] = -kap / 3.0, (kap / 3.0) * c_th2
        M[off + 1, off], M[off + 1, off + 2] = kap / 3.0, (-2.0 * kap / 3.0) + (kap / 3.0) * c_nu2
        for l in range(2, LMAX):
            M[off + l, off + l - 1] = kap * l / (2 * l + 1)
            M[off + l, off + l + 1] = -kap * (l + 1) / (2 * l + 1)
        M[off + LMAX, off + LMAX - 1] = kap
        M[off + LMAX, off + LMAX] = -(LMAX + 1) / H_eta
        return M

    def build_late_matrix(k_mpc, x):
        a = np.exp(x)
        E2 = wr / a**4 + wm / a**3 + wl
        H_c = a * H100 * np.sqrt(E2) * mpc / c
        kap = k_mpc / H_c
        Oc, Ob = (wc / a**3) / E2, (wb / a**3) / E2
        M = np.zeros((5, 5))
        M[0, 0], M[0, 1], M[0, 3] = -1.0 - (kap * kap) / 3.0, 0.5 * Oc, 0.5 * Ob
        M[1, :] = -3.0 * M[0, :]
        M[1, 2] -= kap
        M[2, 0], M[2, 2] = -kap, -1.0
        M[3, :] = -3.0 * M[0, :]
        M[3, 4] -= kap
        M[4, 0], M[4, 4] = -kap, -1.0
        return M

    def integrate_today(k_mpc, z_sw=100.0):
        a_i = 1e-6
        kap_i = k_mpc / calH_mpc(a_i)
        Psi_i = -10.0 / (15.0 + 4.0 * fnu)
        Phi_i = (10.0 + 4.0 * fnu) / (15.0 + 4.0 * fnu)
        y0 = np.zeros(dim)
        y0[0], y0[1], y0[3] = Phi_i, -1.5 * Psi_i, -1.5 * Psi_i
        y0[2], y0[4] = 0.5 * kap_i * Psi_i, 0.5 * kap_i * Psi_i
        y0[5], y0[6] = -0.5 * Psi_i, (1.0 / 6.0) * kap_i * Psi_i
        y0[off], y0[off + 1], y0[off + 2] = -0.5 * Psi_i, (1.0 / 6.0) * kap_i * Psi_i, (kap_i**2 / 30.0) * Psi_i
        x_end = 0.0 if k_mpc <= 0.03 else -np.log(1.0 + z_sw)
        sol1 = solve_ivp(lambda x, y: build_matrix(k_mpc, x) @ y,
                         (np.log(a_i), x_end), y0, method="BDF",
                         jac=lambda x, y: build_matrix(k_mpc, x), rtol=1e-5, atol=1e-8)
        assert sol1.success
        y_mid = sol1.y[:5, -1]
        if k_mpc <= 0.03:
            y_end = y_mid
        else:
            sol2 = solve_ivp(lambda x, y: build_late_matrix(k_mpc, x) @ y,
                             (x_end, 0.0), y_mid, method="BDF",
                             jac=lambda x, y: build_late_matrix(k_mpc, x), rtol=1e-6, atol=1e-9)
            assert sol2.success
            y_end = sol2.y[:, -1]
        return float(fc * y_end[1] + fb * y_end[3])

    k_grid = np.geomspace(1e-3, 1.5, 80)
    dm_today = np.array([integrate_today(k) for k in k_grid])
    Pm_k = (2.0 * np.pi**2 / k_grid**3) * dm_today**2 * A_s * (k_grid / k_p)**(n_s - 1.0)
    R8 = 8.0 / h
    x8 = k_grid * R8
    W8 = 3.0 * (np.sin(x8) - x8 * np.cos(x8)) / x8**3
    sigma8 = float(np.sqrt(np.trapezoid(k_grid**2 * Pm_k * W8**2 / (2.0 * np.pi**2), k_grid)))
    k_peak_h = float(k_grid[np.argmax(Pm_k)] / h)

    k_fine = np.linspace(1e-3, 0.6, 4000)
    Pm_fine = np.exp(np.interp(np.log(k_fine), np.log(k_grid), np.log(Pm_k)))
    taper = 0.5 * (1.0 + np.cos(np.pi * np.maximum(0.0, 2.0 * k_fine / 0.6 - 1.0)))
    r_scan = np.linspace(120.0, 175.0, 221)
    r2xi = np.array([r**2 * np.trapezoid(k_fine**2 * Pm_fine * taper * np.sinc(k_fine * r / np.pi), k_fine)
                     / (2.0 * np.pi**2) for r in r_scan])
    r_bao_mpc = float(r_scan[np.argmax(r2xi)])
    return sigma8, k_peak_h, r_bao_mpc


if __name__ == "__main__":
    lines = [
        "-" * 78,
        "§22.4.6.2 Einstein-Boltzmann Matter Power Spectrum, sigma_8, and BAO",
        "-" * 78,
        "Model             LMAX   sigma_8   k_peak (h/Mpc)  r_BAO (Mpc)  r_BAO (Mpc/h)",
    ]
    s8_r8, kp_r8, rb_r8 = run_matter_model("REF", 0.02237, 0.1200, 0.248, 0.965, LMAX=8)
    s8_r12, kp_r12, rb_r12 = run_matter_model("REF", 0.02237, 0.1200, 0.248, 0.965, LMAX=12)
    assert abs(s8_r12 - s8_r8) / s8_r12 < 0.002
    wb_link = 0.0223314
    s8_l8, kp_l8, rb_l8 = run_matter_model("Linked", wb_link, (16.0 / 3.0) * wb_link, 0.24184, 0.965292, LMAX=8)

    lines.append(f"REF (Planck)        8    {s8_r8:.4f}       {kp_r8:.4f}        {rb_r8:7.2f}        {rb_r8*h:7.2f}")
    lines.append(f"REF (Planck)       12    {s8_r12:.4f}       {kp_r12:.4f}        {rb_r12:7.2f}        {rb_r12*h:7.2f}")
    lines.append(f"Linked Ch.19-21     8    {s8_l8:.4f}       {kp_l8:.4f}        {rb_l8:7.2f}        {rb_l8*h:7.2f}")
    lines.append(f"LMAX convergence (8 vs 12): delta sigma_8 / sigma_8 = {100.0*abs(s8_r12-s8_r8)/s8_r12:.2f}%")
    lines.append(f"Massive-neutrino shift (-1.3%, sum m_nu = 0.0595 eV): Linked sigma_8 -> {s8_l8*(1.0-0.013):.4f}")
    lines.extend(["-" * 78, "status: pass", "-" * 78])
    output = "\n".join(lines) + "\n"
    print(output, end="")
    Path("code/repo/python/outputs/22.4.6.2.txt").write_text(output, encoding="utf-8")
```

**Simulation Results:**
```text
------------------------------------------------------------------------------
§22.4.6.2 Einstein-Boltzmann Matter Power Spectrum, sigma_8, and BAO
------------------------------------------------------------------------------
Model             LMAX   sigma_8   k_peak (h/Mpc)  r_BAO (Mpc)  r_BAO (Mpc/h)
REF (Planck)        8    0.8257       0.0165         150.75         101.55
REF (Planck)       12    0.8243       0.0165         151.00         101.71
Linked Ch.19-21     8    0.8221       0.0165         151.25         101.88
LMAX convergence (8 vs 12): delta sigma_8 / sigma_8 = 0.16%
Massive-neutrino shift (-1.3%, sum m_nu = 0.0595 eV): Linked sigma_8 -> 0.8114
------------------------------------------------------------------------------
status: pass
------------------------------------------------------------------------------
```

**In Plain English:**  
Section 22.4.6.2 formalizes the properties of the QBD calculation regarding matter power spectrum and bao.

---

### 22.4.7 Lemma: Lyman-Alpha Flux Linearization {#22.4.7}

:::info[**Lyman-Alpha Flux Response via Photoionization Balance and a Temperature Law**]
:::

Let highly ionized gas have uniform photoionization rate, electron and proton densities proportional to $1+\delta_m$, temperature $T=T_0(1+\delta_m)^{\gamma-1}$ and recombination coefficient proportional to $T^{-0.7}$. Then for optical depth proportional to the neutral density with value $A_F>0$ at $\delta_m=0$, the transmitted flux $F_{\rm tr}$ satisfies

$$
\frac{F_{\rm tr}}{e^{-A_F}}-1=b_F\delta_m+O(\delta_m^2),\qquad
b_F=-A_F[2-0.7(\gamma-1)].
$$

**In Plain English:**  
Section 22.4.7 formalizes the properties of the QBD lemma regarding lyman-alpha flux linearization.

---

### 22.4.7.1 Proof: Lyman-Alpha Flux Linearization {#22.4.7.1}

:::tip[**Linear Flux Bias via the Neutral Fraction and the Transmission Exponential**]
:::

**I. Neutral density**

Assume ionization equilibrium $n_{\rm HI}\Gamma_{\rm UV}=\alpha_A(T)n_en_p$ and gas tracing the matter field. Dividing by the same equation at mean density cancels $\Gamma_{\rm UV}$ and the coefficient normalization. Thus

$$
\frac{n_{\rm HI}}{n_{{\rm HI},0}}
=\left(\frac T{T_0}\right)^{-0.7}(1+\delta_m)^2
=(1+\delta_m)^{2-0.7(\gamma-1)}.
$$

For $\gamma=1.6$ the exponent is $\beta=2-0.7(0.6)=2-0.42=1.58$.

**II. Expansion at mean density**

With $|\delta_m|\le1/2$, the second derivative $\beta(\beta-1)(1+\delta_m)^{\beta-2}$ is bounded. Taylor's formula gives $(1+\delta_m)^\beta=1+\beta\delta_m+O(\delta_m^2)$. Hence the optical-depth shift is $\Delta\tau=A_F\beta\delta_m+O(\delta_m^2)$ and

$$
F_{\rm tr}=e^{-A_F}e^{-\Delta\tau}
=e^{-A_F}[1-\Delta\tau+O(\Delta\tau^2)]
=e^{-A_F}[1-A_F\beta\delta_m+O(\delta_m^2)].
$$

**III. Bias and normalization**

Division by the positive background flux and subtraction of one gives the stated coefficient (**Matter Power Spectrum Evolution** <Ref id="22.4.1" label="§22.4.1" />). For a centered, uniformly small density perturbation the ensemble mean of the linear term is $-A_F\beta\mathbb E[\delta_m]=0$, while its variance inherits **Linear Spectral Covariance** <Ref id="22.4.2" label="§22.4.2" />. The mean flux therefore differs from $e^{-A_F}$ by order $\mathbb E[\delta_m^2]$ in this expansion. A measured effective bias can also incorporate temperature and ionization fluctuations outside these assumptions.

Q.E.D.

**In Plain English:**  
Section 22.4.7.1 formalizes the properties of the QBD proof regarding lyman-alpha flux linearization.

---

### 22.4.8 Lemma: Lyman-Alpha Sightline Projection {#22.4.8}

:::info[**Sightline Power and Conditional Inversion via Transverse-Mode Integration**]
:::

Let the three-dimensional flux power be $P_F(k,\mu)=b_F^2(1+\beta_F\mu^2)^2P_m(k)$ with real constants $b_F\ne0,\beta_F$, where $P_m$ is continuous and $\int_p^\infty kP_m(k)\,\mathrm dk$ is finite for every $p>0$. Then the power along an ideal line of sight at positive parallel wavenumber $p$ is

$$
P_{1D}(p)=\frac{b_F^2}{2\pi}\int_p^\infty k\left(1+\beta_F\frac{p^2}{k^2}\right)^2P_m(k)\,\mathrm dk,
$$

and for $\beta_F=0$ the inverse is $P_m(p)=-2\pi P_{1D}'(p)/(b_F^2p)$.

**In Plain English:**  
Section 22.4.8 formalizes the properties of the QBD lemma regarding lyman-alpha sightline projection.

---

### 22.4.8.1 Proof: Lyman-Alpha Sightline Projection {#22.4.8.1}

:::tip[**Projection and Recovery via the Transverse Jacobian and a Moving Lower Limit**]
:::

**I. Restricting the field**

The linear flux law (**Lyman-Alpha Flux Linearization** <Ref id="22.4.7" label="§22.4.7" />) supplies the isotropic bias model. The velocity factor is a separate input. At fixed transverse position zero the one-dimensional Fourier amplitude is $\int\delta_F(\mathbf k_\perp,p)\,\mathrm d^2k_\perp/(2\pi)^2$. In its covariance the transverse Dirac distribution removes the second transverse integral. The remaining factor $(2\pi)^3/(2\pi)^4=1/(2\pi)$ splits as $2\pi/(2\pi)^2$, so the coefficient of $2\pi\delta_{\rm D}(p-p')$ is

$$
P_{1D}(p)=\int\frac{\mathrm d^2k_\perp}{(2\pi)^2}P_F(k,p/k)
=\frac1{2\pi}\int_0^\infty k_\perp P_F(k,p/k)\,\mathrm dk_\perp.
$$

**II. Projection and differentiation**

At fixed $p$, $k^2=k_\perp^2+p^2$ implies $2k\,\mathrm dk=2k_\perp\,\mathrm dk_\perp$. The lower endpoint becomes $k=p$ and $\mu=p/k$, giving the displayed integral. For $\beta_F=0$, subtracting at $p+h$ and $p$ gives

$$
\frac{P_{1D}(p+h)-P_{1D}(p)}h
=-\frac{b_F^2}{2\pi h}\int_p^{p+h} kP_m(k)\,\mathrm dk
\longrightarrow-\frac{b_F^2}{2\pi}pP_m(p)
$$

by continuity. Multiplying by $-2\pi/(b_F^2p)$ gives the inverse.

**III. Stability and scope**

For $\beta_F\ne0$ the derivative of the integrand weight is $4\beta_F p(1+\beta_F p^2/k^2)/k$, so differentiating introduces a remaining integral as well as the lower boundary term. Even for zero velocity bias the data determine only $b_F^2P_m$ unless the bias is known. For a centered finite difference with sample errors at most $\epsilon$, the derivative error from the samples is at most $(\epsilon+\epsilon)/(2h)=\epsilon/h$ for $h>0$. The inverse amplifies that contribution by $2\pi/(b_F^2p)$. Only interior points with available samples on both sides admit this centered estimate over the linear spectrum (**Linear Spectral Covariance** <Ref id="22.4.2" label="§22.4.2" />).

Q.E.D.

**In Plain English:**  
Section 22.4.8.1 formalizes the properties of the QBD proof regarding lyman-alpha sightline projection.

---

### 22.4.9 Lemma: Smoothed Tidal Hessian {#22.4.9}

:::info[**Tidal Hessian Trace Variance via the Smoothed Matter Field**]
:::

Let $\delta_s(\mathbf k)=W(kR_s)\delta_m(\mathbf k,a_{\mathrm{ref}})$ have finite variance and no constant mode, and define the tidal Hessian through $\nabla^2\phi=\delta_s$ with the Fourier inverse Laplacian on nonzero modes. Then for $\hat k_i=k_i/k$ the Hessian is $\mathcal D_{ij}(\mathbf k)=\hat k_i\hat k_j\delta_s(\mathbf k)$ and

$$
\operatorname{Var}(\operatorname{tr}\mathcal D)
=\sigma_s^2=\frac1{2\pi^2}\int_0^\infty k^2P_m(k,a_{\mathrm{ref}})|W(kR_s)|^2\,\mathrm dk.
$$

**In Plain English:**  
Section 22.4.9 formalizes the properties of the QBD lemma regarding smoothed tidal hessian.

---

### 22.4.9.1 Proof: Smoothed Tidal Hessian {#22.4.9.1}

:::tip[**Deformation Statistics via Fourier Differentiation and Trace Contraction**]
:::

**I. Fourier multiplier**

For a plane wave $\partial_i e^{i\mathbf k\cdot\mathbf x}=ik_i e^{i\mathbf k\cdot\mathbf x}$. A second derivative contributes $-k_i k_j$. Summing diagonal derivatives gives $-\sum_i k_i^2=-k^2$, so for $k>0$,

$$
-k^2\phi(\mathbf k)=\delta_s(\mathbf k),\qquad
\mathcal D_{ij}(\mathbf k)=-k_i k_j\phi(\mathbf k)
=\frac{k_i k_j}{k^2}\delta_s(\mathbf k).
$$

The multiplier has magnitude at most one because $|k_i|,|k_j|\le k$. Consequently each Hessian component has finite variance whenever the smoothed field does. The bounded multiplier defines the Hessian even if the potential itself lacks finite variance.

**II. Trace**

Taking the trace before forming the power keeps the component cross terms,

$$
\operatorname{tr}\mathcal D(\mathbf k)
=\left(\sum_i\frac{k_i^2}{k^2}\right)\delta_s(\mathbf k)
=\delta_s(\mathbf k).
$$

The trace power is thus $|W|^2P_m$. Evaluating the correlation at $r=0$ gives $\operatorname{sinc}(0)=1$, so the variance is the asserted integral (**Spherical Variance Normalization** <Ref id="22.4.5" label="§22.4.5" />).

**III. Epoch and normalization**

If the later displacement map uses $D(a)\nabla\phi$ with $D(a_{\rm ref})=1$ and deterministic scale-independent growth, its deformation tensor is $D(a)\mathcal D$, inheriting its Gaussian covariance directly from **Linear Spectral Covariance** <Ref id="22.4.2" label="§22.4.2" />. Its trace variance is $D(a)^2\sigma_s^2$ by the variance scaling law. Starting with a spectrum already multiplied by $D(a)^2$ and then applying the same growth again would give $D(a)^4\sigma_s^2$. A unit-variance draw requires division of the reference tensor by $\sigma_s>0$ and restoration of that scale when forming the physical displacement. Gaussianity of the initial field is an additional hypothesis for a Gaussian tensor law.

Q.E.D.

**In Plain English:**  
Section 22.4.9.1 formalizes the properties of the QBD proof regarding smoothed tidal hessian.

---

### 22.4.10 Proof: Matter Power Spectrum Evolution {#22.4.10}

:::tip[**Matter Power and Observable Statistics via Transfer, Smoothing and Projection**]
:::

**I. Time dependence**

For initial covariance $C_{\mathrm{init}}$ the matter response has power $T C_{\mathrm{init}}T^\dagger$ (**Linear Spectral Covariance** <Ref id="22.4.2" label="§22.4.2" />). In the special case $T(k,a)=D(a)T(k,1)$ with $D(1)=1$ real,

$$
P_m(k,a)=[D(a)T(k,1)]C_{\mathrm{init}}[D(a)T(k,1)]^\dagger
=D(a)^2 P_m(k,1).
$$

For a common curvature seed $\mathcal R$ define $P_{\mathcal R}=2\pi^2 A_s(k/k_p)^{n_s-1}/k^3$ at a supplied pivot $k_p$. If the density response is modeled by $\delta_m=B k^2 F(k)D(a)\mathcal R$ with constant $B$ of dimension length squared, then

$$
P_m=B^2 k^4 F^2 D^2\frac{2\pi^2 A_s}{k^3}
\left(\frac{k}{k_p}\right)^{n_s-1}
=2\pi^2 B^2 A_s k_p^{1-n_s} k^{n_s}F^2D^2.
$$

This conditional map explains the power of $k$ in the density fit. A tilt alone fixes neither the pivot identification nor the product $B^2A_s$.

**II. First-principles spectrum and BAO statistics**

The drag calculation supplies the acoustic length at unit baryon momentum depth (**Baryon Drag Epoch** <Ref id="22.4.3" label="§22.4.3" />). Integrating the coupled Newtonian-gauge Einstein-Boltzmann system (**Einstein-Boltzmann Transfer Function** <Ref id="22.4.4" label="§22.4.4" />) directly yields $\delta_m(k, 1)$ and $P_m(k, 1) = \frac{2\pi^2}{k^3}\lvert\delta_m(k, 1)\rvert^2 A_s(k/k_p)^{n_s - 1}$ without an empirical transfer fit.

Evaluating the spherical top-hat integral from Chapter 19's $A_s$ determines $\sigma_8$ directly (**Spherical Variance Normalization** <Ref id="22.4.5" label="§22.4.5" />), while angular Fourier integration gives $\xi(r)$ and localizes the real-space BAO peak in $r^2\xi(r)$ (**BAO Standard Ruler** <Ref id="22.4.6" label="§22.4.6" />).

**III. Flux projection and tidal covariance**

For the ionized gas model the linear flux contrast is $b_F\delta_m$ (**Lyman-Alpha Flux Linearization** <Ref id="22.4.7" label="§22.4.7" />). When the velocity term vanishes, $2\pi P_{1D}'(k)=-b_F^2 kP_m(k)$ by **Lyman-Alpha Sightline Projection** <Ref id="22.4.8" label="§22.4.8" />. Division by $-b_F^2k$ recovers the spectrum on the stated domain. Independently, the smoothed matter field has Hessian trace $\sum_i\hat k_i^2\delta_s=\delta_s$ (**Smoothed Tidal Hessian** <Ref id="22.4.9" label="§22.4.9" />). Its variance is therefore $\sigma_s^2$ at the chosen epoch, which completes the transfer from the linear covariance to the initial deformation statistics.

Q.E.D.

**In Plain English:**  
Section 22.4.10 formalizes the properties of the QBD proof regarding matter power spectrum evolution.

---
