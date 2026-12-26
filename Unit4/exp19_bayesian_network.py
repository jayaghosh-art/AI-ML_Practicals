"""Exp 19: Burglary-Alarm Bayesian network."""
from itertools import product

P_B, P_E = 0.001, 0.002
P_A = {(True, True): 0.95, (True, False): 0.94, (False, True): 0.29, (False, False): 0.001}
P_J = {True: 0.90, False: 0.05}
P_M = {True: 0.70, False: 0.01}


def p(prob, value):
    return prob if value else 1 - prob


def joint(b, e, a, j, m):
    return p(P_B, b) * p(P_E, e) * p(P_A[b, e], a) * p(P_J[a], j) * p(P_M[a], m)


print(f"P(J, M, A, not B, not E) = {joint(False, False, True, True, True):.6f}")

# P(Burglary | John calls, Mary calls) by enumeration
totals = {True: 0.0, False: 0.0}
for b, e, a in product([True, False], repeat=3):
    totals[b] += joint(b, e, a, True, True)
print(f"P(B | J, M) = {totals[True] / sum(totals.values()):.4f}")
