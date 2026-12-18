import pandas as pd
import matplotlib.pyplot as plt
from pathlib import Path
data = Path(__file__).resolve().parents[1] / "data" / "ecommerce_orders.csv"
df = pd.read_csv(data, parse_dates=["OrderDate"])
delivered = df[df.OrderStatus == "Delivered"]
print("Orders:", df.OrderID.nunique())
print("Customers:", df.CustomerID.nunique())
print("Delivered revenue:", round(delivered.Sales.sum(), 2))
print("\nRevenue by category:")
print(delivered.groupby("Category").Sales.sum().sort_values(ascending=False))
monthly = delivered.set_index("OrderDate").resample("MS").Sales.sum()
monthly.plot(figsize=(10,5), marker="o", title="Monthly Delivered Sales")
plt.ylabel("Revenue (INR)")
plt.tight_layout()
plt.savefig(Path(__file__).resolve().parent / "monthly_sales.png", dpi=150)
plt.show()
