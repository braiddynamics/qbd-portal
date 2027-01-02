# §19.1.9.3 — Exact weighted trace and independent opening trials
import numpy as np

n = 1 + 3 * (2**5 - 1)
A = np.zeros((n, n), dtype=np.int64)
T = np.zeros_like(A)
sign = np.ones(n, dtype=np.int64)
parent = [0] * n
for v in range(1, n):
    u = parent[v] = max(0, (v - 2) // 2)
    A[u, v] = 1
    sign[v] = -sign[u]
    if v >= 4:
        T[v, parent[u]] = 1

rng = np.random.default_rng(190193)
draws = rng.integers(10, size=(2000, n - 4))
print("weight  defect  trace  cycles  sample mean  empty trials")
for k in range(11):
    B = 10 * A + k * T
    defect = np.abs(sign[:, None] * B * sign + B).sum()
    trace = np.trace(B @ B @ B)
    counts = (draws < k).sum(axis=1)
    assert defect == 2 * k * (n - 4)
    assert trace == 300 * k * (n - 4)
    print(f"{k/10:6.1f} {defect/10:7.1f} {trace/1000:6.1f} {trace/3000:7.1f}"
          f" {counts.mean():12.4f} {(counts == 0).sum():13d}")
