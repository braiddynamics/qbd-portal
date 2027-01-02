# §19.2.9.2 — Directed cycles, undirected distances and seeded bounds
from collections import deque
from itertools import combinations, product
from math import log


def grid(n):
    vertices = list(product(range(n), repeat=3))
    out = {v: set() for v in vertices}
    adj = {v: set() for v in vertices}
    for x in vertices:
        for size in (1, 2):
            if size == 2 and max(x) == n-1:
                continue
            for axes in combinations(range(3), size):
                y = tuple(a + (j in axes) for j, a in enumerate(x))
                if max(y) >= n:
                    continue
                u, v = (x, y) if size == 1 else (y, x)
                out[u].add(v)
                adj[u].add(v)
                adj[v].add(u)
    cycles = sum(x in out[z] for x in vertices for y in out[x] for z in out[y])
    assert cycles == 3*6*(n-1)**3
    distance = {vertices[0]: 0}
    queue = deque(distance)
    while queue:
        x = queue.popleft()
        for y in adj[x]:
            if y not in distance:
                distance[y] = distance[x]+1
                queue.append(y)
    count = cycles//3
    hops = distance[vertices[-1]]
    return count, hops, (count/48)**(1/3), hops*(count/n**3)**(1/3)


print("side count hops scale length")
for n in (3, 5):
    count, hops, scale, length = grid(n)
    print(n, count, hops, f"{scale:.6f}", f"{length:.6f}")

print("depth  min log scale  max log scale  min pair factor")
for d in (5, 6, 258, 259):
    n = 3*2**d-2
    print(d, f"{log(n-18)/3:.12f}", f"{log(n-4)/3:.12f}", f"{(n-18)**(1/3)/2:.7g}")
assert log(3*2**258-6) < 180 < log(3*2**259-20)
