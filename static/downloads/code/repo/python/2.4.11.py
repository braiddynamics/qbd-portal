"""
Pedagogical Topological Cycle Digestion Demonstrator (§2.4.11).

Demonstrates cycle-length reduction on unweighted directed k-cycles
to verify termination at simplicial ground states (L_max <= 3).
Physical rewrites use the timestamp-aware atomic scheduler (Axioms 1-3).
"""

import networkx as nx
import pandas as pd
import math 

def create_directed_cycle(k):
    """Creates a simple directed $k$-cycle graph: the initial topological defect."""
    G = nx.DiGraph()
    nodes = list(range(k))
    for i in range(k):
        G.add_edge(nodes[i], nodes[(i + 1) % k])
    return G

def get_max_cycle_len(G):
    """Returns the length of the longest simple cycle, or 0 if acyclic."""
    try:
        cycles = list(nx.simple_cycles(G))
        if not cycles:
            return 0
        return max(len(c) for c in cycles)
    except nx.NetworkXNoCycle:
        return 0

def find_compliant_2_paths(G):
    """
    Identifies all open 2-paths (v→w→u) that satisfy the
    Principle of Unique Causality (PUC) for chord addition.
    This is the recognition phase of the rewrite rule.
    """
    paths = []
    for v in G.nodes():
        for w in G.successors(v):
            for u in G.successors(w):
                if u == v: 
                    continue  # Prevent trivial loops
                
                # Constraint 1: Direct chord must not exist
                if G.has_edge(v, u): 
                    continue
                
                # Constraint 2: No parallel 2-path (PUC)
                redundant = False
                for x in G.successors(v):
                    if x != w and G.has_edge(x, u):
                        redundant = True
                        break
                if not redundant:
                    paths.append((v, w, u))
    return paths

def phase_1_add_chords(G):
    """Phase 1: Exhaustive chord insertion on all compliant sites (parallel update)."""
    paths = find_compliant_2_paths(G)  # Collect all sites first, simulating parallel application
    ops = 0
    for v, w, u in paths:
        if not G.has_edge(u, v):        # Direction: close with (u → v)
            G.add_edge(u, v)
            ops += 1
    return ops

def phase_2_delete_cycles(G):
    """Phase 2: Entropic deletion: break remaining macro-cycles by removing perimeter edges."""
    ops = 0
    while True:
        max_len = get_max_cycle_len(G)
        if max_len <= 3:
            break
           
        # Find and break one macro-cycle
        target_cycle = None
        for c in nx.simple_cycles(G):
            if len(c) > 3:
                target_cycle = c
                break
       
        if target_cycle:
            # Delete the first edge of the detected cycle: thermodynamic pruning
            u, v = target_cycle[0], target_cycle[1]
            if G.has_edge(u, v):
                G.remove_edge(u, v)
                ops += 1
        else:
            break
    return ops

def run_reduction_protocol(k):
    """Full reduction protocol for a single $k$-cycle, returning (add_ops, del_ops)."""
    if k <= 3: 
        return 0, 0
   
    G = create_directed_cycle(k)
    add_ops = phase_1_add_chords(G)
    del_ops = phase_2_delete_cycles(G)
   
    return add_ops, del_ops


def atomic_cycle_reduction_step(G):
    """
    Companion reference: Timestamp-aware atomic cycle reduction step (Lemma 2.4.5).
    Applies chord addition and perimeter deletion in a single atomic rewrite step,
    filtering reciprocal collision pairs to strictly preserve Axiom 1 (no 2-cycles).
    """
    paths = find_compliant_2_paths(G)
    if not paths:
        return 0, 0
    
    proposals_add = {(u, v) for v, w, u in paths}
    # Symmetric Reciprocal Filter (§2.4.2): drop colliding pairs and self-loops
    filtered_add = {
        (u, v) for (u, v) in proposals_add
        if (v, u) not in proposals_add and u != v
    }
    
    proposals_del = set()
    for c in nx.simple_cycles(G):
        if len(c) > 3:
            proposals_del.add((c[0], c[1]))
            break
            
    for u, v in filtered_add:
        G.add_edge(u, v)
    for u, v in proposals_del:
        if G.has_edge(u, v):
            G.remove_edge(u, v)
            
    return len(filtered_add), len(proposals_del)


# === Execution and Verification ===
results = []
for k in range(4, 13):
    adds, dels = run_reduction_protocol(k)
    results.append({
        "Cycle Length (k)": k,
        "Add Ops": adds,
        "Del Ops": dels,
        "Total Steps": adds + dels
    })

df = pd.DataFrame(results)
print(df.to_markdown(index=False))

# Verify the symmetric reciprocal filter blocks all 4 colliding chords on C_4
assert atomic_cycle_reduction_step(create_directed_cycle(4)) == (0, 1)
