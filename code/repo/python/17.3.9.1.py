"""Check Virasoro central coefficients for standard heterotic ghost weights."""


def ghost_charge(weight, commuting=False):
    charge = 1 - 3 * (2 * weight - 1) ** 2
    return -charge if commuting else charge


def verify_central_charges():
    bc = ghost_charge(2)
    beta_gamma = ghost_charge(1.5, commuting=True)
    left_matter = 26
    right_matter = 10 + 10 / 2
    mode = 2
    central_factor = mode * (mode**2 - 1) / 12
    print("Central charge from ghost conformal weights (Section 17.3.9.1)")
    print(f"b,c (weight 2): {bc:+g}")
    print(f"beta,gamma (weight 3/2): {beta_gamma:+g}")
    print(f"Left central coefficient at m=2: {(left_matter + bc) * central_factor:g}")
    print(
        "Right central coefficient at m=2: "
        f"{right_matter * central_factor:g} {bc * central_factor:+g} "
        f"{beta_gamma * central_factor:+g} = "
        f"{(right_matter + bc + beta_gamma) * central_factor:g}"
    )
    assert bc == -26 and beta_gamma == 11
    assert left_matter + bc == right_matter + bc + beta_gamma == 0


if __name__ == "__main__":
    verify_central_charges()
