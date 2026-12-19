"""Generate summary tables and charts from cleaned automobile sales data."""
from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt

ROOT = Path(__file__).resolve().parents[1]
INPUT = ROOT / "outputs" / "car_sales_clean.csv"
OUT = ROOT / "outputs"
OUT.mkdir(exist_ok=True)

def main():
    df = pd.read_csv(INPUT, parse_dates=["saledate"])
    summary = {
        "total_records": int(len(df)),
        "total_revenue": round(float(df["sellingprice"].sum()), 2),
        "cars_sold": int(df["sale_id"].nunique()),
        "average_selling_price": round(float(df["sellingprice"].mean()), 2),
        "average_price_difference": round(float(df["price_difference"].mean()), 2),
        "unique_brands": int(df["make"].nunique()),
    }
    pd.Series(summary, name="value").to_csv(OUT / "kpi_summary.csv")
    brand = df.groupby("make", as_index=False).agg(
        cars_sold=("sale_id","count"), revenue=("sellingprice","sum"),
        avg_selling_price=("sellingprice","mean")
    ).sort_values("revenue", ascending=False)
    brand.to_csv(OUT / "brand_performance.csv", index=False)
    monthly = df.groupby(df["saledate"].dt.to_period("M"))["sellingprice"].sum()
    monthly.index = monthly.index.astype(str)
    monthly.to_csv(OUT / "monthly_revenue.csv", header=["revenue"])

    plt.figure(figsize=(10,5))
    brand.plot(kind="bar", x="make", y="revenue", legend=False, figsize=(10,5))
    plt.title("Revenue by Automobile Brand")
    plt.xlabel("Brand"); plt.ylabel("Revenue")
    plt.tight_layout(); plt.savefig(OUT / "revenue_by_brand.png", dpi=150)
    plt.close()
    print("KPIs:", summary)
    print("Created KPI, brand, monthly summaries and chart in outputs/")

if __name__ == "__main__":
    main()
