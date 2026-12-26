"""Exp 23: Bayesian exam result prediction from attendance and internal marks."""
# (attendance %, internal marks out of 30, passed)
DATA = [(90, 25, True), (85, 22, True), (78, 18, True), (95, 28, True), (60, 10, False),
        (55, 12, False), (70, 20, True), (40, 8, False), (80, 11, False), (65, 19, True)]


def predict(attendance, internal):
    features = (attendance >= 75, internal >= 15)
    scores = {}
    for outcome in (True, False):
        rows = [r for r in DATA if r[2] == outcome]
        score = len(rows) / len(DATA)
        for i, limit in enumerate((75, 15)):
            count = sum((r[i] >= limit) == features[i] for r in rows)
            score *= (count + 1) / (len(rows) + 2)
        scores[outcome] = score
    return scores[True] / sum(scores.values())


for a, m in [(88, 24), (50, 9), (72, 21)]:
    pr = predict(a, m)
    print(f"attendance={a}%, internal={m}: P(pass)={pr:.2f} -> {'PASS' if pr >= 0.5 else 'FAIL'}")
