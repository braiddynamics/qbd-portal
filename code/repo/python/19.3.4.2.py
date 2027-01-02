# §19.3.4.2 — Continuous-time spectral walks on a periodic grid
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
