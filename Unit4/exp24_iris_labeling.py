"""Exp 24: Data labeling and categorization on an Iris sample."""
from collections import Counter

# sepal_length, sepal_width, petal_length, petal_width
SAMPLES = [(5.1, 3.5, 1.4, 0.2), (4.9, 3.0, 1.4, 0.2), (4.7, 3.2, 1.3, 0.2),
           (7.0, 3.2, 4.7, 1.4), (6.4, 3.2, 4.5, 1.5), (6.9, 3.1, 4.9, 1.5),
           (6.3, 3.3, 6.0, 2.5), (5.8, 2.7, 5.1, 1.9), (7.1, 3.0, 5.9, 2.1)]


def label(petal_length, petal_width):
    if petal_length < 2.5:
        return "setosa"
    if petal_width < 1.75:
        return "versicolor"
    return "virginica"


labels = []
for s in SAMPLES:
    species = label(s[2], s[3])
    size = "small" if s[0] < 5.5 else "medium" if s[0] < 6.5 else "large"
    labels.append(species)
    print(s, "->", species, f"({size} sepal)")
print("Count per class:", dict(Counter(labels)))
