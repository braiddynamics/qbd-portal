import networkx as nx
import numpy as np
from scipy.optimize import curve_fit

def fit_weighted_paths():
    """§17.1.7.1: Fit mean weighted-path costs to sigma L + V0 - gamma/L."""
    print("Disordered-Lattice Weighted-Path Benchmark (Section 17.1.7.1)")
    print("=" * 80)

    separations = [2, 4, 6, 8, 10, 12, 16, 20, 24]
    energies = []

    np.random.seed(42)
    n_samples = 30  # Number of independent random grids

    print(f"{'Separation (L)':<18} | {'Mean Path Cost':<20} | {'Mean Cost / L':<20} | {'Status'}")
    print("-" * 85)

    for L in separations:
        grid_size = L + 12
        sample_actions = []

        for sample in range(n_samples):
            G = nx.grid_2d_graph(grid_size, grid_size)

            # Use independent clipped Gaussian edge weights.
            for u, v in G.edges():
                G[u][v]['weight'] = max(0.1, 1.0 + np.random.normal(0.0, 0.15))

            source = (grid_size // 2, 2)
            sink = (grid_size // 2, 2 + L)

            min_action = nx.shortest_path_length(G, source, sink, weight='weight')
            sample_actions.append(min_action)

        mean_energy = float(np.mean(sample_actions))
        energies.append(mean_energy)

        eff_tension = mean_energy / L
        status = "sampled"

        print(f"{L:<18} | {mean_energy:<20.4f} | {eff_tension:<20.4f} | {status}")

    print("-" * 85)

    # Fit the phenomenological cost model: V(L) = sigma * L + V_0 - gamma / L
    def string_potential(L, sigma, V_0, gamma):
        return sigma * L + V_0 - (gamma / L)

    popt, _ = curve_fit(string_potential, separations, energies, p0=[1.0, 0.0, 0.1])
    sigma_fit, V0_fit, gamma_fit = popt

    # Reference Luescher coefficient for the separate 3D effective-string model: pi / 24.
    gamma_theory = np.pi / 24.0
    assert sigma_fit > 0

    print(f"Weighted-Path Cost Fit:")
    print(f"  Linear Coefficient (sigma):      {sigma_fit:.4f} cost per lattice step")
    print(f"  Offset (V_0):    {V0_fit:.4f}")
    print(f"  Inverse-Length Coefficient (gamma): {gamma_fit:.4f}  (Reference Value = {gamma_theory:.4f})")
    print("-" * 85)
    print("checks:")
    print("1. Random Grid Sampling               : 30 realizations per separation")
    print("2. Positive Fitted Linear Term        : pass")
    print("3. Inverse-Length Coefficient         : reported as a fitted parameter")
    print("=" * 80)

if __name__ == "__main__":
    fit_weighted_paths()
