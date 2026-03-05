# pip install pandas numpy pyreadstat linearmodels statsmodels matplotlib

import pandas as pd
import matplotlib.pyplot as plt
import numpy as np

path = "coefficients and se.xlsx"
sheet = "Table2b"   # <- put the sheet name you want

df = pd.read_excel(path, sheet_name=sheet).sort_values("event_time")

z = 1.96
plt.figure(figsize=(8,5))
plt.errorbar(df["event_time"], df["coef"], yerr=z*df["se"], fmt="o", capsize=4)
plt.axhline(0, linestyle="--")
plt.axvline(-1, linestyle=":")
plt.xlabel("Years since treatment")
plt.ylabel("Coefficient")
plt.title(f"Event study – {sheet}")
plt.tight_layout()
plt.show()