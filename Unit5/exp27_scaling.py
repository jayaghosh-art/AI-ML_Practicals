"""Exp 27: Min-Max scaling and standardization."""
from statistics import mean, pstdev

data = [20, 35, 50, 65, 80, 95]
lo, hi, mu, sd = min(data), max(data), mean(data), pstdev(data)

print("Original:    ", data)
print("Min-Max:     ", [round((x - lo) / (hi - lo), 3) for x in data])
print("Standardized:", [round((x - mu) / sd, 3) for x in data])
