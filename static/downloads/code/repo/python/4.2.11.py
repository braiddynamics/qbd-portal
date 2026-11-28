import networkx as nx
import itertools


def verify_partial_order():
    # 1. Setup: Create a valid Causal DAG with timestamps that contains
    # composable pairs in raw effective influence R while showing that
    # raw R is not transitive in general, whereas its transitive closure R^+
    # is a strict partial order.
    G = nx.DiGraph()
    edges = [
        (0, 1, {'t': 10}),
        (1, 2, {'t': 20}),
        (0, 2, {'t': 15}),  # Length-1 shortcut (not effective on its own)
        (2, 3, {'t': 15}),
        (3, 4, {'t': 25}),
        (4, 5, {'t': 35}),
    ]
    G.add_edges_from(edges)

    nodes = sorted(G.nodes())

    # 2. Define raw Effective Influence R(u, v):
    # Exists a simple directed path u -> ... -> v of length >= 2 with
    # strictly increasing edge timestamps.
    def has_raw_effective_influence(u, v):
        if u == v:
            return False

        try:
            paths = nx.all_simple_paths(G, source=u, target=v)
        except nx.NodeNotFound:
            return False

        for path in paths:
            if len(path) - 1 < 2:
                continue

            timestamps = []
            valid_time = True
            for i in range(len(path) - 1):
                t = G[path[i]][path[i + 1]]['t']
                if timestamps and t <= timestamps[-1]:
                    valid_time = False
                    break
                timestamps.append(t)

            if valid_time:
                return True

        return False

    # Build raw relation R and its nonempty transitive closure R^+
    raw_R = {
        (u, v)
        for u in nodes
        for v in nodes
        if has_raw_effective_influence(u, v)
    }

    R_graph = nx.DiGraph()
    R_graph.add_nodes_from(nodes)
    R_graph.add_edges_from(raw_R)
    closure_R = {
        (u, v)
        for u in nodes
        for v in nx.descendants(R_graph, u)
    }

    print("Partial Order Property Verification (Raw R vs. Closure R^+)")
    print("=" * 59)
    print(f"Raw R pairs ({len(raw_R)}):     {sorted(raw_R)}")
    print(f"Closure R^+ pairs ({len(closure_R)}): {sorted(closure_R)}")

    # 3. Raw R transitivity check (non-vacuous)
    raw_composable = [
        (u, v, w)
        for u, v, w in itertools.permutations(nodes, 3)
        if (u, v) in raw_R and (v, w) in raw_R
    ]
    raw_missing = [
        (u, v, w)
        for u, v, w in raw_composable
        if (u, w) not in raw_R
    ]
    print(f"Raw R composable triples checked: {len(raw_composable)}")
    print(f"Raw R transitivity failures:      {len(raw_missing)} {raw_missing}")

    # 4. Closure R^+ strict partial order verification (non-vacuous)
    irreflexive = all((n, n) not in closure_R for n in nodes)
    asymmetric = all((v, u) not in closure_R for (u, v) in closure_R)

    closure_composable = [
        (u, v, w)
        for u, v, w in itertools.permutations(nodes, 3)
        if (u, v) in closure_R and (v, w) in closure_R
    ]
    transitive = all((u, w) in closure_R for u, v, w in closure_composable)

    assert len(raw_composable) > 0, "Raw R composable check must be non-vacuous"
    assert len(raw_missing) > 0, "Raw R should demonstrate non-transitivity"
    assert len(closure_composable) > 0, "R^+ transitivity check must be non-vacuous"
    assert irreflexive and asymmetric and transitive

    print(f"R^+ Irreflexivity Verification:   {'PASS' if irreflexive else 'FAIL'}")
    print(f"R^+ Asymmetry Verification:       {'PASS' if asymmetric else 'FAIL'} ({len(closure_R)} pairs checked)")
    print(f"R^+ Transitivity Verification:    {'PASS' if transitive else 'FAIL'} ({len(closure_composable)} composable triples checked)")

    # 5. Specific Edge Case Checks
    # 0->2 has a length-1 shortcut (t=15) and a mediated path 0->1->2 (t=10,20)
    check_0_2 = (0, 2) in raw_R
    check_0_1 = (0, 1) in raw_R
    print(f"Check (0,2) in R (via 0->1->2):   {'PASS' if check_0_2 else 'FAIL'} (Expected True)")
    print(f"Check (0,1) not in R (len=1):     {'PASS' if not check_0_1 else 'FAIL'} (Expected False)")


if __name__ == "__main__":
    verify_partial_order()
