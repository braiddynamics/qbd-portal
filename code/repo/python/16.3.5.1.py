import numpy as np

def run_covariance_projection():
    """§16.3.5.1: Check covariance projection for a prescribed compact kernel."""
    print("Clipped-Support Covariance Projection (Section 16.3.5.1)")
    print("=" * 80)

    N_boundary = 100
    Delta = 2.0
    C_Delta = (Delta - 1.0) / np.pi  # Amplitude of the prescribed compact profile
    eps_uv = 2.0 * np.sin(np.pi / N_boundary)

    # Construct UV-regulated positive-definite CFT_2 two-point correlation matrix C_ij on a circle
    C_matrix = np.zeros((N_boundary, N_boundary))
    for i in range(N_boundary):
        for j in range(N_boundary):
            chord = 2.0 * np.sin(np.pi * abs(i - j) / N_boundary)
            C_matrix[i, j] = (eps_uv**(2.0 * Delta)) / ((chord**2 + eps_uv**2)**Delta)
    assert np.linalg.eigvalsh(C_matrix).min() > 0.0

    z_bulk_list = [0.10, 0.30, 0.50, 0.70, 0.90]
    subregion_fractions = [0.20, 0.40, 0.60, 0.80]
    center_site = N_boundary // 2

    print(f"{'Bulk Depth (z)':<14} | {'Subregion A Frac':<18} | {'Support Threshold':<14} | {'Support Included':<14} | {'Projected Weight Fraction':<14} | {'Status'}")
    print("-" * 90)

    for z in z_bulk_list:
        # Prescribe a support width as a function of the profile parameter z.
        support_threshold = (2.0 / np.pi) * np.arcsin(z)
        theta_shadow = np.pi * support_threshold

        # Sample the prescribed compact profile on the circle.
        K_vector = np.zeros(N_boundary)
        for j in range(N_boundary):
            d_site = min(abs(j - center_site), N_boundary - abs(j - center_site))
            theta_j = 2.0 * np.pi * d_site / N_boundary
            if theta_j <= theta_shadow:
                K_vector[j] = C_Delta * (1.0 - (theta_j / theta_shadow)**2)**(Delta - 1.0)

        W_total = float(K_vector.T @ C_matrix @ K_vector)
        assert W_total > 0.0

        for frac in subregion_fractions:
            includes_support = frac >= support_threshold
            half_width = int(round(frac * N_boundary / 2))
            idx_A = [(center_site + k) % N_boundary for k in range(-half_width, half_width + 1)]
            C_AA = C_matrix[np.ix_(idx_A, idx_A)]

            # Project onto the sampled subspace in the covariance metric.
            w_A = np.linalg.pinv(C_AA, rcond=1e-10) @ (C_matrix[idx_A, :] @ K_vector)
            retained_weight = float(w_A.T @ C_AA @ w_A) / W_total

            if includes_support:
                assert np.isclose(retained_weight, 1.0, atol=1e-6)
                status = "pass (prescribed support included)"
            else:
                assert retained_weight < 1.0 - 1e-4
                status = "pass (projection loses weight)"

            print(f"{z:<14.2f} | {frac:<18.2f} | {support_threshold:<14.4f} | {str(includes_support):<14} | {retained_weight:<14.6f} | {status}")

    print("-" * 90)
    print("checks:")
    print("1. CFT Two-Point Matrix Assembly       : pass (Positive-Definite Regulated C_ij)")
    print("2. Prescribed Kernel & Covariance Norm       : pass (Compact Profile, W_total > 0)")
    print("3. Covariance Projection              : pass (unit retained weight for included support)")
    print("=" * 80)

if __name__ == "__main__":
    run_covariance_projection()
