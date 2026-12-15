# Insurance Customer Churn Analytics

An exploratory Python and SQL project analyzing customer response patterns in an insurance portfolio. The project uses 9,134 customer records and examines policy coverage, premiums, customer lifetime value, marketing offers and open complaints.

## Dataset and limitations

The supplied dataset is attributed to the IBM Watson Marketing Customer Value Analysis benchmark. Its original `Response` field is converted into a proxy called `churn` (`No` = 1, `Yes` = 0). This is not a verified cancellation or renewal outcome. This project performs exploratory analysis, not churn prediction or causal inference. Original dataset provenance and redistribution terms should be confirmed before publishing publicly.

## Analysis

- Data quality checks, missing values and duplicate keys
- Relational joins across customers, policies and claims
- Customer response and non-response rates by offer, complaints, policy type and tenure
- Eight visualizations using Matplotlib and Seaborn
- Fifteen SQL queries covering joins, aggregations, segmentation and premium/claim comparisons

The supplied data contains 7,826 non-responders (85.68%) and 1,308 responders (14.32%). These are response metrics, not measured churn or retention rates.

## Technology

Python, Pandas, NumPy, Matplotlib, Seaborn, Jupyter Notebook and SQL.

## Run locally

```bash
python -m pip install -r requirements.txt
python -m notebook notebooks/customer_analysis.ipynb
```

Run all notebook cells. For SQL, import the three relational CSV files into SQLite as `customers`, `policies` and `claims`, then execute `sql/analysis_queries.sql`.

## Project structure

```text
data/                          Original and relational CSV files
notebooks/customer_analysis.ipynb  Exploratory analysis and charts
sql/analysis_queries.sql       SQL analysis
requirements.txt              Python dependencies
```
