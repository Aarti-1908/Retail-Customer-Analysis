from pathlib import Path
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
transactions = pd.read_csv(ROOT / "data" / "retail_data_transactions.csv")
response = pd.read_csv(ROOT / "data" / "retail_data_response.csv")

transactions["trans_date"] = pd.to_datetime(
    transactions["trans_date"], format="%d-%b-%y", errors="coerce"
)
transactions["tran_amount"] = pd.to_numeric(transactions["tran_amount"], errors="coerce")
transactions = transactions.dropna(subset=["customer_id", "trans_date", "tran_amount"]).drop_duplicates()

df = transactions.merge(response, on="customer_id", how="left")
df["response"] = df["response"].fillna(0).astype(int)
df["month_year"] = df["trans_date"].dt.to_period("M").astype(str)

out = ROOT / "outputs"
out.mkdir(exist_ok=True)

monthly = df.groupby("month_year", as_index=False)["tran_amount"].sum()
monthly = monthly.rename(columns={"tran_amount": "total_sales"})
customers = df.groupby("customer_id").agg(
    total_transactions=("tran_amount", "count"),
    total_spend=("tran_amount", "sum"),
    average_transaction=("tran_amount", "mean")
).reset_index()

reference_date = df["trans_date"].max() + pd.Timedelta(days=1)
rfm = df.groupby("customer_id").agg(
    recency=("trans_date", lambda x: (reference_date - x.max()).days),
    frequency=("tran_amount", "count"),
    monetary=("tran_amount", "sum")
).reset_index()

monthly.to_csv(out / "monthly_sales.csv", index=False)
customers.to_csv(out / "customer_summary.csv", index=False)
rfm.to_csv(out / "customer_rfm_base.csv", index=False)
print("Analysis complete. Results saved in outputs/.")
