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
