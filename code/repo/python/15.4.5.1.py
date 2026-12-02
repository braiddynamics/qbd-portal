import numpy as np

def sample_braid_translation_lengths():
    """§15.4.5.1: Measure translation lengths of sampled freely reduced braid words."""
    print("Braid Word Translation Length (Section 15.4.5.1)")
    print("=" * 80)

    # Use the two-shear representation B_4 -> B_3 -> SL(2, Z).
    sigma_1 = np.array([[1.0, 1.0], [0.0, 1.0]], dtype=complex)
    sigma_1_inv = np.array([[1.0, -1.0], [0.0, 1.0]], dtype=complex)

    sigma_2 = np.array([[1.0, 0.0], [-1.0, 1.0]], dtype=complex)
    sigma_2_inv = np.array([[1.0, 0.0], [1.0, 1.0]], dtype=complex)

    sigma_3 = sigma_1.copy()
    sigma_3_inv = sigma_1_inv.copy()

    generators = [sigma_1, sigma_1_inv, sigma_2, sigma_2_inv, sigma_3, sigma_3_inv]
    inv_map = {0: 1, 1: 0, 2: 3, 3: 2, 4: 5, 5: 4}
    assert all(np.isclose(np.linalg.det(g), 1.0) for g in generators)
    assert np.allclose(sigma_1 @ sigma_2 @ sigma_1, sigma_2 @ sigma_1 @ sigma_2)
    assert np.allclose(sigma_1 @ sigma_3, sigma_3 @ sigma_1)
    assert np.allclose(sigma_2 @ sigma_3 @ sigma_2, sigma_3 @ sigma_2 @ sigma_3)

    word_lengths = [0, 5, 10, 20, 50, 100]
    n_trials = 500
    lengths = []

    print(f"{'Sampled Word Length (C)':<22} | {'Matrix Trace |Tr M|':<22} | {'Mean Translation Length':<24} | {'Mean Length / C'}")
    print("-" * 90)

    rng = np.random.default_rng(42)

    for C in word_lengths:
        trial_traces = []
        trial_lengths = []
        for _ in range(n_trials):
            # Exact Python int 2x2 multiplication preserves det(M) = 1 without float drift
            a, b, c_m, d = 1, 0, 0, 1
            prev = None
            for _ in range(C):
                choices = [i for i in range(len(generators)) if prev is None or i != inv_map[prev]]
                idx = int(rng.choice(choices))
                prev = idx
                g = generators[idx]
                ga, gb, gc, gd = int(g[0, 0].real), int(g[0, 1].real), int(g[1, 0].real), int(g[1, 1].real)
                a, b, c_m, d = a * ga + b * gc, a * gb + b * gd, c_m * ga + d * gc, c_m * gb + d * gd
            assert a * d - b * c_m == 1
            tr_i = float(abs(a + d))
            trial_traces.append(tr_i)
            trial_lengths.append(2.0 * np.arccosh(max(1.0, tr_i / 2.0)))

        tr_val = float(np.mean(trial_traces))
        mean_length = float(np.mean(trial_lengths))
        lengths.append(mean_length)

        mean_per_letter = (mean_length - 0.0) / C if C > 0 else 0.0

        print(f"{C:<22} | {tr_val:<22.4f} | {mean_length:<24.4f} | {mean_per_letter:.4f}")

    assert all(lengths[i] > lengths[i - 1] for i in range(1, len(lengths)))
    print("-" * 90)
    print("checks:")
    print("1. Braid Group Artin Representation    : pass (determinant and Artin relations checked)")
    print("2. Translation Length                : computed with clipped trace formula")
    print("3. Sampled Mean Lengths               : pass (increasing on listed lengths)")
    print("=" * 80)

if __name__ == "__main__":
    sample_braid_translation_lengths()
