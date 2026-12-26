"""Exp 21: Naive Bayes on the Play Tennis data, with Laplace smoothing."""
from collections import Counter

# outlook, temperature, humidity, wind, play
DATA = [r.split() for r in """sunny hot high weak no
sunny hot high strong no
overcast hot high weak yes
rain mild high weak yes
rain cool normal weak yes
rain cool normal strong no
overcast cool normal strong yes
sunny mild high weak no
sunny cool normal weak yes
rain mild normal weak yes
sunny mild normal strong yes
overcast mild high strong yes
overcast hot normal weak yes
rain mild high strong no""".splitlines()]


def predict(sample):
    classes = Counter(row[-1] for row in DATA)
    scores = {}
    for c, n in classes.items():
        score = n / len(DATA)
        for i, value in enumerate(sample):
            count = sum(r[i] == value and r[-1] == c for r in DATA)
            score *= (count + 1) / (n + len({r[i] for r in DATA}))
        scores[c] = score
    total = sum(scores.values())
    return {c: s / total for c, s in scores.items()}


sample = ["sunny", "cool", "high", "strong"]
result = predict(sample)
print("Sample:", sample)
for c, pr in result.items():
    print(f"P({c}) = {pr:.3f}")
print("Prediction:", max(result, key=result.get))
