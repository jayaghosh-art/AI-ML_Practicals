"""Exp 26: Bias-variance tradeoff by varying k in k-NN."""
import random

random.seed(1)


def make_data(n):
    data = []
    for _ in range(n):
        x = random.random()
        y = int(x > 0.5)
        if random.random() < 0.15:  # label noise
            y = 1 - y
        data.append((x, y))
    return data


train, test = make_data(100), make_data(500)


def predict(x, k):
    near = sorted(train, key=lambda d: abs(d[0] - x))[:k]
    return int(sum(y for _, y in near) > k / 2)


def accuracy(data, k):
    return sum(predict(x, k) == y for x, y in data) / len(data)


print("  k  train   test")
for k in (1, 5, 15, 45, 99):
    print(f"{k:3}  {accuracy(train, k):.2f}   {accuracy(test, k):.2f}")
print("Small k: high variance (overfits). Very large k: high bias (underfits).")
