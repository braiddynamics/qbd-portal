# §19.6.6.2 — Overdense Bottleneck Nonlinear Integration
import mpmath as mp

def run_bottleneck(dps):
    mp.mp.dps = dps
    c = 6 / mp.sqrt(2 * mp.pi)
    b_cat = 3 * (mp.e - 1)

    def F(r):
        return (mp.mpf(1) / 64 + 9 * r * r) * mp.exp(-c * r) - r / 2 - b_cat * r * r

    star = mp.findroot(F, "0.037")

    def R2(r):
        return -F(r) * mp.exp(c * r) / ((1 - r) * (r - star) ** 2)

    rt = mp.findroot(lambda r: mp.diff(R2, r), ("0.15", "0.16"))
    r2_min = R2(rt)
    r2_sec = mp.diff(R2, rt, 2)

    # Verify eta_0 = 0 eternal de Sitter fixed point (D(rt) = D'(rt) = 0)
    def D_zero(r):
        return F(r) + (1 - r) * r2_min * (r - star) ** 2 * mp.exp(-c * r)

    assert abs(D_zero(rt)) < mp.mpf("1e-25")
    assert abs(mp.diff(D_zero, rt)) < mp.mpf("1e-20")

    def eval_branch(eta_str, volume_law):
        eta = mp.mpf(eta_str)

        def G(r):
            return r2_min * (1 - eta) * (r - star) ** 2 * mp.exp(-c * r)

        def D(r):
            return F(r) + (1 - r) * G(r)

        def H_node(r):
            return G(r) / 3

        def H_tri(r):
            return (F(r) + G(r)) / (3 * r)

        h = H_tri if volume_law == "triangle" else H_node

        def eps1(r):
            return -mp.diff(h, r) * D(r) / h(r) ** 2

        end = mp.findroot(lambda r: eps1(r) - 1, ("0.134", "0.143"))
        if volume_law == "triangle":
            start = mp.findroot(lambda r: mp.diff(h, r), "0.18")
        else:
            start = mp.findroot(lambda r: eps1(r) - 1, ("0.17", "0.19"))

        u = mp.sqrt(2 * r2_min * eta / r2_sec)
        th_lo = mp.atan((end - rt) / u)
        th_hi = mp.atan((start - rt) / u)

        def efolds_th(th):
            def integrand(v):
                x = rt + u * mp.tan(v)
                return -h(x) / D(x) * u / mp.cos(v) ** 2

            return mp.quad(integrand, [th_lo, th])

        n_tot = efolds_th(th_hi)
        log10_curv_tot = 2 * (mp.log(h(start) / h(end)) - n_tot) / mp.log(10)

        def tilt(r):
            e1 = eps1(r)
            e2 = mp.diff(eps1, r) * D(r) / (e1 * h(r))
            return 1 - (2 * e1 + e2) / (1 - e1)

        pivots = {}
        for n_rem in (50, 55, 60):
            th_p = mp.findroot(lambda th: efolds_th(th) - n_rem, (th_lo, th_hi),
                               solver="anderson", tol=mp.mpf("1e-21"))
            r_p = rt + u * mp.tan(th_p)
            e1 = eps1(r_p)
            ns = tilt(r_p)
            r_t = 16 * e1
            alpha_s = mp.diff(tilt, r_p) * D(r_p) / (h(r_p) * (1 - e1))
            n_l = h(r_p) / mp.sqrt(8 * mp.pi ** 2 * e1 * mp.mpf("2.1e-9"))
            log10_c = 2 * (mp.log(h(r_p) / h(end)) - n_rem) / mp.log(10)
            pivots[n_rem] = (r_p, ns, r_t, alpha_s, n_l, h(end) / n_l, log10_c)

        inst_exit = -D(end) / ((end - star) * h(end))
        late_plat = -mp.diff(F, star) / h(rt)
        return {
            "start": start,
            "end": end,
            "n_tot": n_tot,
            "log10_curv_tot": log10_curv_tot,
            "pivots": pivots,
            "inst_exit": inst_exit,
            "late_plat": late_plat,
            "eps1_node_1": eps1(mp.mpf(1)) if volume_law == "node" else None,
            "eps1_node_085": eps1(mp.mpf("0.85")) if volume_law == "node" else None,
        }

    tri_7 = eval_branch("1e-7", "triangle")
    node_7 = eval_branch("1e-7", "node")
    tri_6 = eval_branch("1e-6", "triangle")
    tri_8 = eval_branch("1e-8", "triangle")
    sub_tri = mp.log(mp.mpf(197) / 97) / 3
    sub_node = mp.log(mp.mpf(197) / 194) / 3
    asymp_c = mp.pi * mp.sqrt(2 * r2_min / r2_sec) / (3 * (1 - rt))
    return {
        "star": star,
        "rt": rt,
        "r2_min": r2_min,
        "r2_sec": r2_sec,
        "sub_tri": sub_tri,
        "sub_node": sub_node,
        "asymp_c": asymp_c,
        "tri_7": tri_7,
        "node_7": node_7,
        "tri_6": tri_6,
        "tri_8": tri_8,
    }

res35 = run_bottleneck(35)
res45 = run_bottleneck(45)

# Cross-precision agreement check (< 1e-12)
assert abs(res35["tri_7"]["n_tot"] - res45["tri_7"]["n_tot"]) < mp.mpf("1e-12")
assert abs(res35["tri_7"]["pivots"][55][1] - res45["tri_7"]["pivots"][55][1]) < mp.mpf("1e-12")
assert abs(res35["node_7"]["n_tot"] - res45["node_7"]["n_tot"]) < mp.mpf("1e-12")

print(f"rho*   = {mp.nstr(res35['star'], 12)}   rho_t  = {mp.nstr(res35['rt'], 12)}")
print(f"R2_min = {mp.nstr(res35['r2_min'], 12)}   R2''   = {mp.nstr(res35['r2_sec'], 12)}")
print(f"sub-attractor [0.015,0.030] caps: triangle={mp.nstr(res35['sub_tri'], 8)}  node={mp.nstr(res35['sub_node'], 8)}")
print(f"asymptotic sqrt(eta0)*N_tot coeff: {mp.nstr(res35['asymp_c'], 10)}")
print(f"node eps1(0.85)={mp.nstr(res35['node_7']['eps1_node_085'], 8)}  eps1(1)={mp.nstr(res35['node_7']['eps1_node_1'], 8)}")
print("\nPrimary Triangle Volume (a^3 ~ N_3) sweep:")
print("eta0   N_tot      rho_exit   N   n_s        r           alpha_s     N_L        log10_curv")
for eta_s, data in [("1e-6", res35["tri_6"]), ("1e-7", res35["tri_7"]), ("1e-8", res35["tri_8"])]:
    for n_rem in (50, 55, 60):
        r_p, ns, r_t, al, nl, hexit, lc = data["pivots"][n_rem]
        print(
            f"{eta_s:4s} {mp.nstr(data['n_tot'], 8):>9s}  {mp.nstr(data['end'], 8):>8s}  "
            f"{n_rem:2d}  {mp.nstr(ns, 8):>9s}  {mp.nstr(r_t, 6):>10s}  "
            f"{mp.nstr(al, 6):>10s}  {mp.nstr(nl, 7):>9s}  {mp.nstr(lc, 7):>9s}"
        )

print("\nVolume-Law Sensitivity at eta0 = 1e-7, N = 55:")
for label, d in [("triangle", res35["tri_7"]), ("node    ", res35["node_7"])]:
    r_p, ns, r_t, al, nl, hexit, lc = d["pivots"][55]
    print(
        f"{label}: N_tot={mp.nstr(d['n_tot'], 8)}  rho_up={mp.nstr(d['start'], 8)}  "
        f"rho_exit={mp.nstr(d['end'], 8)}  n_s={mp.nstr(ns, 8)}  r={mp.nstr(r_t, 7)}  "
        f"curv_tot={mp.nstr(d['log10_curv_tot'], 7)}  exit_decay={mp.nstr(d['inst_exit'], 6)}"
    )
