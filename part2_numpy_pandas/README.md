Part 2 – NumPy and Pandas Data Wrangling

Project: CryptoWatch – Real-Time Market Sentiment Tracker

Overview
This part uses NumPy and Pandas to clean, transform, analyze, and combine cryptocurrency price data with social-media sentiment data.

The dataset contains synthetic cryptocurrency prices and social-media posts covering January 1, 2025, to June 30, 2026.

Objectives

- Inspect and clean cryptocurrency price data.
- Standardize coin symbols and dates.
- Build a complete coin-date calendar.
- Calculate daily returns and rolling volatility.
- Perform NumPy statistical analysis.
- Clean and score English social-media posts.
- Calculate daily coin-level and market-wide sentiment.
- Merge price and sentiment datasets.
- Create lag features and volatility regimes.
- Export structured CSV files for SQL analysis.

Technologies

- Python
- NumPy
- Pandas
- Matplotlib
- Seaborn
- Google Colab

Key Results

- 8 cryptocurrency symbols analyzed.
- 4,368 calendar rows generated.
- 4,300 valid daily price records.
- 4,233 valid daily returns.
- 27,558 English posts scored.
- 4,245 coin-date sentiment records.
- 546 days of market-wide sentiment.
- Four SQL-ready CSV datasets exported.

Data Cleaning
Price cleaning included symbol standardization, duplicate removal, unit-error correction, high/low correction, and removal of stale or zero-volume records.

Post cleaning included timestamp parsing, engagement conversion, duplicate removal, near-duplicate detection, bot-like account identification, and English-language filtering.

Some post-cleaning counts differ from Part 1. The differences are documented rather than artificially adjusted.

Sentiment Analysis
A custom lexicon-based sentiment scorer was used with modifiers and negation handling.

Daily sentiment includes:

- Mean human sentiment.
- Positive and negative post shares.
- Bot-inclusive mean sentiment.
- Early and late sentiment.
- Market-wide sentiment.

A minimum of three human posts per coin-day is used as the trusted sentiment threshold.

Feature Engineering
Created features include:

- One-day and two-day sentiment lags.
- Seven-day rolling sentiment average.
- Sentiment change.
- Previous-day return.
- Next-three-day return.
- Next-day price direction.
- Calm, normal, and turbulent volatility regimes.

SQL Export Files
The following files are exported to the `outputs/` directory:

- `coins.csv`
- `prices_daily.csv`
- `daily_sentiment.csv`
- `posts_scored.csv`

How to Run

1. Install dependencies using `pip install -r requirements.txt`.
2. Place the original datasets in the `data/` directory.
3. Open `notebooks/part2_analysis.ipynb`.
4. Run the notebook cells from beginning to end.

Note
The project uses synthetic, frozen datasets for academic analysis. It does not provide live cryptocurrency prices or investment recommendations.
