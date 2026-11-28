import networkx as nx
import numpy as np
import random
from scipy.optimize import curve_fit

# Set seeds for reproducibility
random.seed(42)
np.random.seed(42)


def count_directed_open_2paths(G):
    """
    Counts compliant directed open 2-paths u -> v -> w (u != w) where the
    closing return chord (w, u) is absent.
    """
    paths = 0
    for v in G.nodes():
        preds = list(G.predecessors(v))
        succs = list(G.successors(v))
        if not preds or not succs:
            continue
        for u in preds:
            for w in succs:
                if u != w and not G.has_edge(w, u):
                    paths += 1
    return paths


def count_undirected_open_2paths(G):
    """
    Counts undirected open 2-paths u - v - w where no edge u - w exists.
    """
    paths = 0
    for v in G.nodes():
        neighbors = list(G.neighbors(v))
        k = len(neighbors)
        if k < 2:
            continue
        for i in range(k):
            for j in range(i + 1, k):
                u, w = neighbors[i], neighbors[j]
                if not G.has_edge(u, w):
                    paths += 1
    return paths


# Simulation parameters
N = 1000          # Number of nodes
runs = 50         # Number of independent runs
max_cycles = 150  # Maximum cycles added per run

all_densities = []
all_dir_paths = []
all_undir_paths = []

for _ in range(runs):
    G_dir = nx.DiGraph()
    G_dir.add_nodes_from(range(N))
    G_undir = nx.Graph()
    G_undir.add_nodes_from(range(N))

    current_densities = []
    current_dir_paths = []
    current_undir_paths = []

    for c in range(1, max_cycles + 1):
        # Add a random directed 3-cycle a -> b -> c -> a (and undirected counterpart)
        a, b, d = random.sample(range(N), 3)
        G_dir.add_edges_from([(a, b), (b, d), (d, a)])
        G_undir.add_edges_from([(a, b), (b, d), (d, a)])

        if c > 10:
            rho = c / N
            current_densities.append(rho)
            current_dir_paths.append(count_directed_open_2paths(G_dir) / N)
            current_undir_paths.append(count_undirected_open_2paths(G_undir) / N)

    all_densities.append(current_densities)
    all_dir_paths.append(current_dir_paths)
    all_undir_paths.append(current_undir_paths)

mean_rho = np.mean(all_densities, axis=0)
mean_dir = np.mean(all_dir_paths, axis=0)
mean_undir = np.mean(all_undir_paths, axis=0)


def power_law(x, a, b):
    return a * (x ** b)


popt_dir, pcov_dir = curve_fit(power_law, mean_rho, mean_dir, p0=[9.0, 2.0])
amp_dir, exp_dir = popt_dir
amp_dir_err, exp_dir_err = np.sqrt(np.diag(pcov_dir))

popt_undir, pcov_undir = curve_fit(power_law, mean_rho, mean_undir, p0=[18.0, 2.0])
amp_undir, exp_undir = popt_undir
amp_undir_err, exp_undir_err = np.sqrt(np.diag(pcov_undir))

print(f"Number of Nodes (N):       {N}")
print(f"Number of Runs:            {runs}")
print(f"Directed Amplitude (a):    {amp_dir:.4f} ± {amp_dir_err:.4f} (Theoretical:  9.0000)")
print(f"Directed Exponent (b):     {exp_dir:.4f} ± {exp_dir_err:.4f} (Theoretical:  2.0000)")
print(f"Undirected Amplitude (a):  {amp_undir:.4f} ± {amp_undir_err:.4f} (Theoretical: 18.0000)")
print(f"Undirected Exponent (b):   {exp_undir:.4f} ± {exp_undir_err:.4f} (Theoretical:  2.0000)")
