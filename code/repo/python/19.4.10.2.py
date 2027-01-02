# §19.4.10.2 — De Sitter Scale Factor Growth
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
