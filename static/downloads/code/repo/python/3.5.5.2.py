import pandas as pd

# 1. F2 Syndrome Classification & Explicit Inverse across all 8 triad states
rows = []
for i in range(8):
    x1, x2, x3 = (i >> 2) & 1, (i >> 1) & 1, i & 1
    s1, s2, s3 = x1 ^ x2, x2 ^ x3, x3 ^ x1
    t = x1 ^ x2 ^ x3
    assert (s1 ^ s2 ^ s3) == 0, "Even parity violated"
    inv = (t ^ s2, t ^ s3, t ^ s1)
    assert inv == (x1, x2, x3), "Inverse failed"
    rows.append({
        "State |x1x2x3>": f"|{x1}{x2}{x3}>",
        "Pair (s1,s2,s3)": f"{s1}{s2}{s3}",
        "Vol t": t,
        "Inverse (t^s2,t^s3,t^s1)": f"{inv[0]}{inv[1]}{inv[2]}",
        "Complement": f"|{x1^1}{x2^1}{x3^1}>",
    })

print("Triplet F2 Syndrome & Inversion Table")
print(pd.DataFrame(rows).to_markdown(index=False, tablefmt="github"))
print()

# 2. Single-edge Pauli channel detection against diagonal checks (S1, S2, S3, V)
checks = ["ZZI", "IZZ", "ZIZ", "ZZZ"]

def commutes(p1: str, p2: str) -> bool:
    return sum(a in "XYZ" and b in "XYZ" and a != b for a, b in zip(p1, p2)) % 2 == 0

def syndrome_delta(op: str) -> str:
    return "".join("0" if commutes(op, c) else "1" for c in checks)

chan_rows = [{"Operator": "III (None)", "Edge": "-", "Delta (S1,S2,S3,V)": syndrome_delta("III"), "Detected": "No"}]
for q in range(3):
    for p in ["X", "Y", "Z"]:
        op = ["I", "I", "I"]
        op[q] = p
        op_s = "".join(op)
        d = syndrome_delta(op_s)
        chan_rows.append({
            "Operator": op_s,
            "Edge": f"e{q+1}",
            "Delta (S1,S2,S3,V)": d,
            "Detected": "Yes" if "1" in d else "No (commutes)",
        })

print("Diagonal Triad Channel Detection Table")
print(pd.DataFrame(chan_rows).to_markdown(index=False, tablefmt="github"))
