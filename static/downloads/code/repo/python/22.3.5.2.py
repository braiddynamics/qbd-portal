# §22.3.5.2 — Physical Jeans Scales
from math import pi, sqrt
from pathlib import Path

G, kb, mp = 6.67430e-11, 1.380649e-23, 1.6726219e-27
c, mpc, solar = 299792458., 3.085677581e22, 1.98847e30
rho100 = 3*(1e5/mpc)**2/(8*pi*G)
wg, mu = 2.47e-5, 1.22
# Physical densities, conformal visibility mode and helium mass fraction
runs = {"REF": (0.02237, 0.1200, 1089.69592, 0.248),
        "L01": (0.022331370, 0.119634508, 1089.72494, 0.2483765279),
        "L10": (0.022331370, 0.119634508, 1089.34036, 0.2368548369)}


def scales(rho, speed, u):
    length = speed*sqrt(pi/(G*rho))
    mass = 4*pi*rho*(length/2)**3/3
    kJ = 2*pi*mpc/(length*u)
    return mass/solar, kJ


if __name__ == "__main__":
    lines = ["ID   rho [kg/m^3]  c+ [km/s]  c- [km/s]  M+ [Msun]  M- [Msun]  M-/M+"]
    for tag, (wb, wc, z, Y) in runs.items():
        u = 1+z
        rho = (wb+wc)*rho100*u**3
        R = 3*wb/(4*wg*u)
        hot = c/sqrt(3*(1+R))
        cold = sqrt(5*kb*3000/(3*mu*mp))
        plus, kplus = scales(rho, hot, u)
        minus, kminus = scales(rho, cold, u)
        ratio = minus/plus
        if abs(ratio/(cold/hot)**3-1) > 1e-12:
            raise ArithmeticError("Mass ratio disagrees")
        neutral_mu = 1/(1-0.75*Y)
        alt = scales(rho, cold*sqrt(mu/neutral_mu), u)[0]
        lines.append(f"{tag}  {rho:.7e}  {hot/1e3:.3f}  {cold/1e3:.6f}  "
                     f"{plus:.6e} {minus:.6e} {ratio:.6e}")
        lines.append(f"     kJ [1/Mpc]: {kplus:.6g}, {kminus:.6f}  "
                     f"neutral mu={neutral_mu:.7f}  M- [Msun]={alt:.6e}")
    output = "\n".join(lines+["status: pass"]) + "\n"
    print(output, end="")
    path = Path("code/repo/python/outputs/22.3.5.2.txt")
    if path.parent.is_dir():
        path.write_text(output, encoding="utf8")
