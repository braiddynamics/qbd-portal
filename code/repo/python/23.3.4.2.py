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
