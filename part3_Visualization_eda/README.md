Part 3 – Visualization, EDA & Business Thinking

Project Title
**CryptoWatch – Real-Time Market Sentiment Tracker**

Overview
This part explores the relationship between cryptocurrency market movements and social-media sentiment using Python visualization, exploratory data analysis, statistical testing, and business interpretation.

The analysis uses a synthetic historical dataset covering January 1, 2025 to June 30, 2026, across eight cryptocurrencies.

Objectives

- Profile the cryptocurrency coin-day dataset.
- Visualize price movements, post activity, returns, and sentiment.
- Investigate whether sentiment leads or follows price movements.
- Analyze early-day and late-day sentiment.
- Calculate bootstrap confidence intervals and permutation tests.
- Perform sensitivity and volatility-regime analysis.
- Interpret findings from a business perspective.

Technologies Used

- Python
- NumPy
- Pandas
- Matplotlib
- Seaborn
- Google Colab

Folder Structure

```text
part3_visualization_eda/
│
├── data/
│   ├── coins.csv
│   ├── modifiers.csv
│   ├── posts.csv
│   ├── prices_daily.csv
│   ├── sentiment_lexicon.csv
│   ├── expanded_sentiment_lexicon.csv
│   └── cleaned_prices.csv
│
├── outputs/
│   └── charts/
│       └── Saved visualization charts
│
├── part3_analysis.ipynb
├── requirements.txt
└── README.md
```

Installation

Install the required libraries:

```bash
pip install -r requirements.txt
```

How to Run

1. Open `part3_analysis.ipynb` in Google Colab or Jupyter Notebook.
2. Upload the required CSV files from the `data` folder.
3. Execute the notebook cells in order.
4. View the generated charts in `outputs/charts/`.

Key Findings

- The strongest pooled lag correlation was 0.2436 at lag -1.
- Same-day correlation was 0.1969.
- Next-day correlation was 0.0506.
- The date-cluster bootstrap 95% confidence interval for the pooled next-day correlation was [0.0097, 0.0894].
- The permutation test produced a p-value of 0.008.
- The rolling 90-day average correlation was 0.0336.
- BTC showed the strongest estimated per-coin next-day correlation at 0.1216.

Sensitivity Analysis
The next-day correlation varied between 0.0371 and 0.0826 across the tested configurations. Bot filtering and minimum-post thresholds influenced the results more than switching between the starter and extended sentiment lexicons.

Volatility Regimes

| Regime    | Correlation |
| --------- | ----------: |
| Calm      |      0.0486 |
| Normal    |      0.0064 |
| Turbulent |      0.0806 |

The differences are small relative to sampling uncertainty and do not establish convincing regime-dependent predictive power.

Business Interpretation
The analysis suggests that sentiment is more strongly associated with previous and same-day price movements than with future returns. The findings do not establish causation or a reliable trading signal.

The complete business memo, chart interpretations, sensitivity results, and look-ahead bias discussion are included in `part3_analysis.ipynb`.

Limitations

- The dataset is synthetic, not live market data.
- Correlation does not imply causation.
- Cryptocurrency observations may share market-wide influences.
- Per-coin estimates have limited sample sizes and uncertainty.
- Results depend on sentiment filtering and post-count thresholds.
- Multiple comparisons may produce apparently significant findings.
- The analysis does not provide investment recommendations.

Conclusion
Part 3 demonstrates exploratory analysis and statistical investigation of cryptocurrency sentiment and price movements. The results suggest a stronger association between sentiment and past or same-day returns than future returns. Further validation using real-world data and chronological out-of-sample testing is necessary.

Dataset Note
The cleaned price dataset is reused from Part 2. The remaining input datasets are included in this part's `data` folder. All analysis uses the supplied synthetic dataset without live API access or web scraping.
