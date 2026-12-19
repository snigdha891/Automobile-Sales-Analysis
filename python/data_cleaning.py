"""Clean automobile sales CSV and create analysis-ready output."""
from pathlib import Path
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
INPUT = ROOT / "data" / "car_sales_sample.csv"
OUTPUT = ROOT / "outputs" / "car_sales_clean.csv"

def main():
    df = pd.read_csv(INPUT)
    df.columns = df.columns.str.strip().str.lower()
    df = df.drop_duplicates()
    for col in ["year", "condition", "odometer", "mmr", "sellingprice"]:
        df[col] = pd.to_numeric(df[col], errors="coerce")
    df["saledate"] = pd.to_datetime(df["saledate"], errors="coerce")
    df = df.dropna(subset=["saledate", "make", "model", "sellingprice"])
    df = df[(df["sellingprice"] > 0) & (df["mmr"] > 0)]
    df["sale_year"] = df["saledate"].dt.year
    df["sale_month"] = df["saledate"].dt.month
    df["sale_month_name"] = df["saledate"].dt.strftime("%b")
    df["vehicle_age"] = (df["sale_year"] - df["year"]).clip(lower=0)
    df["price_difference"] = df["sellingprice"] - df["mmr"]
    df["price_difference_pct"] = (df["price_difference"] / df["mmr"] * 100).round(2)
    OUTPUT.parent.mkdir(exist_ok=True)
    df.to_csv(OUTPUT, index=False)
    print(f"Saved {len(df):,} cleaned rows to {OUTPUT}")
    print(df.isna().sum().to_string())

if __name__ == "__main__":
    main()
