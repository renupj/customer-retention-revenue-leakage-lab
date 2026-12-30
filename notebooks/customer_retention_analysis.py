from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt

DATA = Path(__file__).resolve().parents[1] / "data" / "customer_transactions_simulated.csv"
OUT = Path(__file__).resolve().parents[1] / "reports"
df = pd.read_csv(DATA, parse_dates=["order_date"])

required = ["order_id","customer_id","order_date","order_status","gross_order_value",
            "discount_amount","refund_amount","net_revenue"]
missing = [c for c in required if c not in df.columns]
if missing:
    raise ValueError(f"Missing required columns: {missing}")

completed = df[df.order_status.eq("Completed")]
customers = completed.groupby("customer_id").agg(
    completed_orders=("order_id","count"),
    net_revenue=("net_revenue","sum"),
    last_purchase=("order_date","max")
).reset_index()
customers["days_since_last_purchase"] = (pd.Timestamp("2025-12-31") - customers.last_purchase).dt.days
customers["customer_type"] = customers.completed_orders.ge(2).map({True:"Repeat",False:"One-time"})
customers["risk_proxy"] = customers.days_since_last_purchase.gt(60).map({True:"At risk (60+ days)",False:"Recently active"})

print("DATA QUALITY")
print(df.info())
print("Missing values:\\n", df.isna().sum())
print("Duplicate order IDs:", df.order_id.duplicated().sum())
print("\\nCUSTOMER RETENTION")
print(customers.groupby("customer_type").agg(customers=("customer_id","count"),
      avg_completed_orders=("completed_orders","mean"),net_revenue=("net_revenue","sum")).round(2))
print("\\nREFUND/CANCELLATION BY CATEGORY")
print(df.assign(refunded=df.order_status.eq("Refunded"),cancelled=df.order_status.eq("Cancelled"))
      .groupby("product_category").agg(orders=("order_id","count"),
      refund_rate=("refunded","mean"),cancellation_rate=("cancelled","mean")).round(3))
print("\\nLEAKAGE DIAGNOSTICS")
print("Discounts:", round(df.discount_amount.sum(),2))
print("Refunds:", round(df.refund_amount.sum(),2))
print("Cancelled gross value:", round(df.loc[df.order_status.eq("Cancelled"),"gross_order_value"].sum(),2))

monthly = completed.assign(month=completed.order_date.dt.to_period("M").astype(str)).groupby("month").net_revenue.sum()
monthly.plot(kind="line", marker="o", title="Monthly Net Revenue (Simulated)")
plt.ylabel("Net revenue"); plt.tight_layout()
plt.savefig(OUT.parent/"screenshots"/"monthly_net_revenue.png", dpi=150); plt.close()

status = df.order_status.value_counts()
status.plot(kind="bar", title="Order Status Mix (Simulated)")
plt.ylabel("Orders"); plt.tight_layout()
plt.savefig(OUT.parent/"screenshots"/"order_status_mix.png", dpi=150); plt.close()

category = df.groupby("product_category").agg(
    refund_rate=("order_status",lambda s:(s=="Refunded").mean()),
    cancellation_rate=("order_status",lambda s:(s=="Cancelled").mean()))
category.plot(kind="bar", title="Refund and Cancellation Rates by Category")
plt.ylabel("Rate"); plt.tight_layout()
plt.savefig(OUT.parent/"screenshots"/"category_failure_rates.png", dpi=150); plt.close()

customers.to_csv(OUT/"customer_level_metrics.csv", index=False)
print("\\nSaved customer-level metrics and charts.")
