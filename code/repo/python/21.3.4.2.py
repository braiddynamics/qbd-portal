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
