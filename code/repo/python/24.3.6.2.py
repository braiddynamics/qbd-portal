# §24.3.6.2 — Simple and Double Horizon Clock Rates
from decimal import Decimal as D, getcontext
from math import pi, sqrt

getcontext().prec = 60
re = D(3).sqrt()
me = 3 * re / 4

def latency(mass, radius):
    f = 1 - 2 * mass * radius**2 / (radius**3 + 2 * mass)
    assert f > 0
    return 1 / f.sqrt()

print("§24.3.6.2 Simple and Double Horizon Clock Rates")
print(f"critical mass coefficient: {float(me) / sqrt(8 * pi / 3):.11f}")
print("h       sqrt(h)*simple   h*double")
previous = (D(1), D(1))
for j in (2, 4, 6, 8):
    h = D(10) ** (-j)
    simple = h.sqrt() * latency(D(4) / 3, 2 + h)
    double = h * latency(me, re + h)
    errors = (abs(simple - D(8).sqrt()), abs(double - re))
    assert all(a < b for a, b in zip(errors, previous))
    print(f"1e-{j:02d}   {simple:.10f}     {double:.10f}")
    previous = errors
assert max(previous) < D("1e-7")
print("status: pass")
