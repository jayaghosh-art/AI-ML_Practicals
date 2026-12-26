"""Exp 28: Bar chart, pie chart and histogram. Needs: pip install matplotlib"""
import matplotlib.pyplot as plt

classes = ["setosa", "versicolor", "virginica"]
counts = [50, 50, 50]
petal_lengths = [1.4, 1.3, 1.5, 1.4, 1.7, 1.6, 4.7, 4.5, 4.9, 4.0, 4.6, 4.5,
                 6.0, 5.1, 5.9, 5.6, 5.8, 6.6]

fig, (a, b, c) = plt.subplots(1, 3, figsize=(14, 4))
a.bar(classes, counts)
a.set_title("Samples per class")
b.pie(counts, labels=classes, autopct="%1.1f%%")
b.set_title("Class share")
c.hist(petal_lengths, bins=6, edgecolor="black")
c.set_title("Petal length (sample)")
plt.tight_layout()
plt.savefig("exp28_charts.png")
print("Interpretation: classes are balanced. Petal length has a separate low")
print("group (setosa), so it is a useful feature for classification.")
plt.show()
