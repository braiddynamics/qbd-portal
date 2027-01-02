# §20.2.2.2 — Topological CP Phase Integration
from cmath import exp
from math import pi
import numpy as np

print("W    Re(character)   Im(character)   arg(h12^2)/pi   rephasing_err")
for w in (0, 1, -1):
    phase = exp(2j * pi * w / 3)
    assert abs(phase**3 - 1) < 1e-14
    Y = np.array([[0.6, 0.25 * exp(1j * pi * w / 3)], [0.0, 0.1]], dtype=complex)
    h = Y.conj().T @ Y
    changed = np.diag([exp(0.3j), exp(-0.7j)]) @ Y @ np.diag([-1.0, 1.0])
    h_new = changed.conj().T @ changed
    reph_err = abs(h_new[0, 1]**2 - h[0, 1]**2)
    assert reph_err < 1e-16
    assert abs(h[0, 1]**2 / abs(h[0, 1])**2 - phase) < 1e-14
    ang = (np.angle(h[0, 1]**2) % (2.0 * pi)) / pi
    print(f"{w:2d}   {phase.real:12.8f}   {phase.imag:12.8f}   {ang:12.6f}   {reph_err:.2e}")
