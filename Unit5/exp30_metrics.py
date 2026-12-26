"""Exp 30: Confusion matrix, accuracy, precision, recall, F1."""
TP, TN, FP, FN = 50, 35, 5, 10

accuracy = (TP + TN) / (TP + TN + FP + FN)
precision = TP / (TP + FP)
recall = TP / (TP + FN)
f1 = 2 * precision * recall / (precision + recall)

print("Confusion matrix        Pred +  Pred -")
print(f"Actual +               {TP:6}  {FN:6}")
print(f"Actual -               {FP:6}  {TN:6}")
for name, v in [("Accuracy", accuracy), ("Precision", precision), ("Recall", recall), ("F1-Score", f1)]:
    print(f"{name}: {v:.2%}")
