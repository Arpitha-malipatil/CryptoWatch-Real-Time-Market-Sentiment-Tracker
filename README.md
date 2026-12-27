CryptoWatch – Real-Time Market Sentiment Tracker

A Data Analytics Project Exploring Cryptocurrency Market Sentiment and Price Movements

1. Project Overview

CryptoWatch is a data analytics project that explores the relationship between cryptocurrency market sentiment and price movements.

The project investigates whether social media sentiment is associated with cryptocurrency returns and whether sentiment leads price movements or primarily reacts to them.

The analysis covers eight cryptocurrencies using Python, NumPy, Pandas, data visualization and SQL.

**Important:** Despite the project title, this is a frozen dataset analysis, not a live tracking application.

2. Problem Statement

Cryptocurrency markets are influenced by several factors, including market activity, public opinion and social media discussions.

This project addresses the following questions:

- Is cryptocurrency sentiment related to daily price movements?
- Does sentiment have a relationship with same-day returns?
- Can sentiment provide information about next-day returns?
- How does bot-like content affect sentiment measurements?
- Do relationships differ across cryptocurrencies and market conditions?

3. Project Objectives

- Clean and prepare cryptocurrency price and social media datasets.
- Develop a rule-based sentiment scoring system using Python.
- Perform data manipulation and analysis using NumPy and Pandas.
- Calculate daily returns, rolling volatility and lagged features.
- Visualize trends and relationships using Matplotlib and Seaborn.
- Perform statistical analysis and investigate uncertainty.
- Store structured datasets in an SQLite database.
- Answer business questions using SQL queries and window functions.

4. Technologies Used

| Technology   | Purpose                               |
| ------------ | ------------------------------------- |
| Python       | Data processing and sentiment scoring |
| NumPy        | Numerical computations                |
| Pandas       | Data cleaning and manipulation        |
| Matplotlib   | Data visualization                    |
| Seaborn      | Statistical visualizations            |
| SQLite       | Database management                   |
| SQL          | Data analysis and querying            |
| Google Colab | Notebook development                  |
| VS Code      | Project development                   |
| Git & GitHub | Version control and project hosting   |

5. Project Structure

CryptoWatch-Real-Time-Market-Sentiment-Tracker/
│
├── README.md
│
├── part1_python_foundations/
│ ├── data/
│ ├── outputs/
│ ├── notebooks/
│ ├── README.md
│ └── requirements.txt
│
├── part2_numpy_pandas/
│ ├── data/
│ ├── outputs/
│ ├── notebooks/
│ ├── README.md
│ └── requirements.txt
│
├── part3_Visualization_eda/
│ ├── charts/
│ ├── notebooks/
│ ├── README.md
│ └── requirements.txt
│
└── part4_sql/
├── data/
├── scripts/
├── sql/
├── README.md
└── requirements.txt

6. Project Implementation

Part 1 – Python Foundations and Data Structures

- Loaded and explored raw cryptocurrency datasets.
- Cleaned duplicate, inconsistent and invalid records.
- Standardized cryptocurrency symbols and dates.
- Developed a manual sentiment scoring system using a sentiment lexicon.
- Implemented negation, intensifiers and dampeners.
- Identified bot-like accounts and filtered non-English posts.
- Calculated daily sentiment and cryptocurrency returns.

Part 2 – NumPy and Pandas Data Wrangling

- Performed data cleaning and transformation using Pandas.
- Created a complete cryptocurrency calendar panel.
- Calculated daily log returns and next-day returns.
- Calculated rolling volatility.
- Generated rebased price comparisons.
- Examined correlations between cryptocurrency returns.
- Prepared structured datasets for visualization and SQL analysis.

Part 3 – Visualization, EDA and Business Analysis

- Explored cryptocurrency price and sentiment distributions.
- Created charts for price trends, post activity and returns.
- Analysed sentiment and next-day return relationships.
- Examined lead-lag correlations.
- Performed bootstrap confidence interval and permutation analysis.
- Investigated sensitivity to sentiment thresholds and bot filtering.
- Examined rolling correlations and volatility regimes.
- Prepared a business interpretation of the findings.

Part 4 – SQL Database and Analysis

- Designed a relational SQLite database.
- Created tables with primary and foreign keys.
- Loaded four structured CSV datasets.
- Implemented filtering, sorting, aggregation and joins.
- Used CTEs and window functions such as LAG, LEAD, ROW_NUMBER and NTILE.
- Analysed sentiment quintiles and next-day returns.
- Investigated bot impact and sentiment across volatility terciles.
- Cross-validated SQL correlation results using Pandas.

7. Dataset Information

The project analyses eight cryptocurrencies:

- Bitcoin (BTC)
- Ethereum (ETH)
- Solana (SOL)
- Binance Coin (BNB)
- XRP (XRP)
- Cardano (ADA)
- Dogecoin (DOGE)
- Chainlink (LINK)

**Dataset period:** 1 January 2025 – 30 June 2026.

The dataset contains synthetic cryptocurrency prices, social media posts, engagement information and sentiment-related information.

The data was provided by the project program team's seeded generator.

**The dataset does not represent actual cryptocurrency market history.** Results should not be interpreted as findings about real cryptocurrency markets.

8. Key Results and Findings

Sentiment and Price Relationships

The Part 3 lag analysis found:

| Relationship                  | Correlation |
| ----------------------------- | ----------: |
| Same-day sentiment and return |      0.1969 |
| Sentiment and next-day return |      0.0506 |

The same-day association was stronger than the next-day association, suggesting that sentiment largely moves alongside market activity rather than providing a strong forward signal.

SQL and Pandas Validation

The Part 4 analysis independently calculated correlations using SQL and Pandas.

| Measurement          |    SQL | Pandas |
| -------------------- | -----: | -----: |
| Matched observations |  3,237 |  3,237 |
| Same-day correlation | 0.2249 | 0.2249 |
| Next-day correlation | 0.0510 | 0.0510 |

Both approaches produced matching results using the same simple-return definition and observations.

Sentiment Quintile Analysis

The highest sentiment quintile had an average next-day return of approximately 35.50 basis points, compared with -7.57 basis points for the lowest quintile.

The relationship was not perfectly monotonic.

9. Project Limitations

- The dataset is synthetic and does not represent actual market behaviour.
- The sentiment scorer uses a manually constructed dictionary.
- Bot identification relies on heuristic rules.
- Missing price dates affect the number of valid observations.
- Correlation does not establish causation.
- Results depend on filtering thresholds and analytical choices.
- The project does not provide investment recommendations or a reliable trading signal.

10. Future Improvements

- Validate the analysis using real-world cryptocurrency datasets.
- Explore additional public news and social sentiment sources.
- Improve sentiment interpretation for sarcasm and cryptocurrency-specific terminology.
- Develop interactive dashboards for exploring the results.
- Investigate more robust statistical methods.
- Extend the project into a live data pipeline after appropriate validation.

11. How to Run the Project

equirements

- Python 3
- Jupyter Notebook or Google Colab
- VS Code (optional)
- Git

Install dependencies

Navigate to the relevant project folder and install its requirements:

```bash
pip install -r requirements.txt
```

Run the project

1. Clone the GitHub repository.
2. Open the project folder.
3. Navigate to the required Part folder.
4. Install its dependencies.
5. Open and execute the corresponding notebook or Python script.
6. For Part 4, run:

```bash
python part4_sql/scripts/load_database.py
```

7. Execute the SQL queries from:

part4_sql/sql/cryptowatch_queries.sql

Refer to each Part's README for its detailed execution instructions.

12. Conclusion

CryptoWatch demonstrates an end-to-end data analytics workflow, from raw data cleaning and rule-based sentiment scoring to numerical analysis, visualization, statistical investigation and SQL-based reporting.

The findings show a stronger association between sentiment and same-day price movements than between sentiment and next-day returns in the synthetic dataset.

The project highlights the importance of data quality, reproducible analysis, statistical validation and responsible interpretation of analytical results.
