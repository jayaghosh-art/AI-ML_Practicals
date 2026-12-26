"""Exp 20: Uncertain reasoning with confidence factors."""

# rule: (required symptoms, conclusion, rule confidence)
RULES = [
    (["fever", "cough"], "flu", 0.8),
    (["body_ache"], "flu", 0.5),
    (["sneezing"], "cold", 0.6),
]
evidence = {"fever": 0.9, "cough": 0.7, "body_ache": 0.6, "sneezing": 0.3}


def combine(a, b):
    """Combine two positive confidence factors."""
    return a + b * (1 - a)


results = {}
for needed, conclusion, cf in RULES:
    strength = min(evidence.get(s, 0) for s in needed) * cf
    results[conclusion] = combine(results.get(conclusion, 0), strength)

for name, cf in sorted(results.items(), key=lambda x: -x[1]):
    print(f"{name}: confidence {cf:.2f}")
