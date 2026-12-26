"""Exp 29: Viral infection likelihood from symptoms (illustrative probabilities)."""
PRIOR = 0.30
# symptom: (P(symptom | viral), P(symptom | not viral))
LIKELIHOOD = {"fever": (0.85, 0.20), "cough": (0.75, 0.25), "fatigue": (0.70, 0.30)}

patient = {"fever": True, "cough": True, "fatigue": True,
           "covid_test": None, "blood_test": None}  # None = not available / pending

yes, no = PRIOR, 1 - PRIOR
for name, (p_viral, p_other) in LIKELIHOOD.items():
    value = patient.get(name)
    if value is None:
        continue
    yes *= p_viral if value else 1 - p_viral
    no *= p_other if value else 1 - p_other

prob = yes / (yes + no)
print(f"Probability of viral infection: {prob:.1%}")
print("Missing:", [k for k, v in patient.items() if v is None])
print("Advice:", "Likely viral; confirm with pending tests." if prob > 0.5
      else "Unlikely; await test results.")
