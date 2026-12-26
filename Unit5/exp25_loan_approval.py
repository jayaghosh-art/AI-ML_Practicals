"""Exp 25: Loan approval with a k-nearest-neighbour (distance-based) classifier."""
from math import dist

# (income in thousands, credit score, loan in thousands), decision
DATA = [((80, 750, 200), "approved"), ((95, 800, 300), "approved"), ((60, 700, 100), "approved"),
        ((30, 550, 200), "rejected"), ((25, 600, 150), "rejected"), ((45, 500, 250), "rejected")]

columns = list(zip(*(x for x, _ in DATA)))
LOW = [min(c) for c in columns]
HIGH = [max(c) for c in columns]


def scale(x):
    return [(v - lo) / (hi - lo) for v, lo, hi in zip(x, LOW, HIGH)]


def classify(x, k=3):
    near = sorted(DATA, key=lambda d: dist(scale(d[0]), scale(x)))[:k]
    votes = [d[1] for d in near]
    return max(set(votes), key=votes.count)


for applicant in [(70, 720, 150), (28, 520, 220)]:
    print(applicant, "->", classify(applicant))
