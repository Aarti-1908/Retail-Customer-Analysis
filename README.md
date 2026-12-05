# Retail-Customer-Analysis
## About the Project
This project analyzes retail transaction data to understand customer buying behavior. It looks at monthly sales, customer spending, frequent customers, RFM customer segments, and customer response.

## Tools Used
- Python (Pandas, NumPy, Matplotlib)
- Jupyter Notebook
- MySQL
- Excel / CSV
- Power BI (for optional dashboard visualization)

## Dataset
The project uses the three supplied data files:
- `retail_data_transactions.csv` — customer ID, transaction date, and transaction amount (125,000 records).
- `retail_data_response.csv` — customer ID and response value (6,884 records).
- `customer_rfm_segments_reference.csv` — supplied customer recency, frequency, monetary values, and segment (6,884 records).

The original uploads had an `.xls` filename extension, but their contents are comma-separated CSV text. They have been saved here with the correct `.csv` extension.

## Project Objectives
- Calculate total transaction amount and number of transactions.
- Analyze monthly sales trends.
- Find customers with the highest total spending.
- Find customers with the highest number of transactions.
- Calculate Recency, Frequency, and Monetary (RFM) values.
- Group customers into simple RFM segments.
- Analyze customer response counts and response rate.

## Repository Structure
```text
Retail-Customer-Analysis/
├── data/
│   ├── retail_data_transactions.csv
│   ├── retail_data_response.csv
│   └── customer_rfm_segments_reference.csv
├── notebooks/
│   └── retail_customer_analysis.ipynb
├── sql/
│   └── retail_customer_analysis.sql
├── scripts/
│   └── run_analysis.py
├── outputs/
├── requirements.txt
└── README.md
```

## How to Run
1. Download or clone this repository.
2. Install the required Python packages:
   ```bash
   pip install -r requirements.txt
   ```
3. Open `notebooks/retail_customer_analysis.ipynb` in Jupyter Notebook.
4. Run the notebook cells from top to bottom.

You can also run the Python script:
```bash
python scripts/run_analysis.py
```

## SQL Analysis
Open `sql/retail_customer_analysis.sql` in MySQL Workbench. Create the tables and import the CSV data before running the queries.

## Dashboard Ideas for Power BI
- Total Transaction Amount
- Total Transactions
- Unique Customers
- Monthly Transaction Amount
- Top 10 Customers by Spending
- Top 10 Customers by Transaction Count
- Customer Response Count
- Customer Segment Distribution

## Important Dataset Limitation
The supplied transaction data does not contain product names, product IDs, or product quantities. Therefore, this project cannot identify top-selling products. It analyzes customer and transaction performance instead. A product-level dataset is needed for product analysis.

## Conclusion
This project demonstrates practical data cleaning, SQL querying, customer analysis, RFM segmentation, and data visualization skills using retail transaction data.
