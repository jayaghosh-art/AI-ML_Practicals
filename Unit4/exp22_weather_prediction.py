"""Exp 22: Predict weather from humidity and temperature (Naive Bayes)."""
# (humidity, temperature, weather)
DATA = [("high", "low", "rainy"), ("high", "medium", "rainy"), ("high", "low", "rainy"),
        ("high", "high", "cloudy"), ("medium", "medium", "cloudy"), ("medium", "low", "cloudy"),
        ("low", "high", "sunny"), ("low", "medium", "sunny"), ("medium", "high", "sunny"),
        ("low", "high", "sunny")]


def predict(humidity, temperature):
    scores = {}
    for w in {d[2] for d in DATA}:
        rows = [d for d in DATA if d[2] == w]
        ph = (sum(d[0] == humidity for d in rows) + 1) / (len(rows) + 3)
        pt = (sum(d[1] == temperature for d in rows) + 1) / (len(rows) + 3)
        scores[w] = len(rows) / len(DATA) * ph * pt
    total = sum(scores.values())
    return {w: s / total for w, s in scores.items()}


for h, t in [("high", "low"), ("low", "high"), ("medium", "medium")]:
    r = predict(h, t)
    best = max(r, key=r.get)
    print(f"humidity={h}, temperature={t} -> {best} ({r[best]:.0%})")
