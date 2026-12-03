import networkx as nx
import numpy as np

def verify_distance_gap():
    """§15.1.8.1: compare bulk hop distance d_bulk, topological d_topo, and weighted graph conductance G_eff."""
    print("Grid Distance and Graph Conductance (Section 15.1.8.1)")
    print("=" * 80)

    grid_sizes = [4, 8, 12, 16, 20]
    g_eff_values = []

    print(f"{'Grid Size (L x L)':<18} | {'Spatial d_bulk':<15} | {'Topological d_topo':<20} | {'Bridge Edges (k)':<15} | {'Eff Conductance G_eff'}")
    print("-" * 88)

    for L in grid_sizes:
        # Construct 2D grid graph representing spatial geometry M
        G = nx.grid_2d_graph(L, L)

        node_A = (0, 0)
        node_B = (L-1, L-1)

        # Spatial geodesic distance (Manhattan metric on 2D grid)
        d_bulk = nx.shortest_path_length(G, source=node_A, target=node_B)

        # Add k parallel non-local EPR stabilizer bridge bonds between corners A and B
        k_bonds = L // 4
        G.add_edge(node_A, node_B, weight=float(k_bonds))

        # Topological causal graph metric d_topo
        d_topo = nx.shortest_path_length(G, source=node_A, target=node_B)

        # Compute effective Laplacian conductance G_eff(A, B) via weighted graph resistance
        L_matrix = nx.laplacian_matrix(G, weight='weight').toarray().astype(float)
        L_pinv = np.linalg.pinv(L_matrix)

        node_list = list(G.nodes())
        idx_A = node_list.index(node_A)
        idx_B = node_list.index(node_B)

        R_eff = L_pinv[idx_A, idx_A] + L_pinv[idx_B, idx_B] - 2.0 * L_pinv[idx_A, idx_B]
        G_eff = 1.0 / R_eff if R_eff > 0 else 0.0
        g_eff_values.append(G_eff)

        assert d_bulk == 2 * (L - 1)
        assert d_topo == 1
        print(f"{f'{L}x{L}':<18} | {d_bulk:<15} | {d_topo:<20} | {k_bonds:<15} | {G_eff:.4f}")

    assert all(g_eff_values[i] > g_eff_values[i - 1] for i in range(1, len(g_eff_values)))
    print("-" * 88)
    print("checks:")
    print("1. Spatial Geodesic Metric (d_bulk)    : pass (Scales linearly with grid extent L)")
    print("2. Bridged Hop Metric (d_topo)       : pass (d_topo = 1 in the fixture)")
    print("3. Weighted Graph Conductance        : pass (increasing over the listed grids)")
    print("=" * 80)

if __name__ == "__main__":
    verify_distance_gap()
