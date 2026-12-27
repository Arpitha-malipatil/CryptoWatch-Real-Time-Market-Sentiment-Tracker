CryptoWatch – Part 1: Python Foundations & Data Structures

1. Overview

This part of CryptoWatch focuses on cleaning, processing, and analyzing cryptocurrency market prices and social media posts using core Python programming concepts and data structures.

The project uses synthetic cryptocurrency data covering January 1, 2025, to June 30, 2026.

The main objective is to prepare reliable datasets, calculate cryptocurrency returns, and perform rule-based sentiment analysis on English-language social media posts.

2. Technologies Used

- Python
- Google Colab
- CSV
- Git and GitHub
- Python standard libraries:
  - re
  - datetime
  - collections
  - statistics
  - math
  - csv

Pandas was used only for reading CSV files and converting them into dictionaries, as required.

3. Input Datasets

| Dataset               | Description                      |
| --------------------- | -------------------------------- |
| coins.csv             | Cryptocurrency symbols and names |
| modifiers.csv         | Sentiment modifiers              |
| posts.csv             | Synthetic social media posts     |
| prices_daily.csv      | Daily cryptocurrency OHLCV data  |
| sentiment_lexicon.csv | Initial sentiment vocabulary     |

4. Price Data Cleaning

The original price dataset contained 4,341 records.

The following operations were performed:

- Standardized cryptocurrency symbols.
- Converted date formats into Python date objects.
- Converted numerical fields into appropriate numeric types.
- Removed duplicate symbol-date records, keeping the last occurrence.
- Detected and corrected unit errors.
- Corrected high and low inconsistencies.
- Removed stale prices and zero-volume records.
- Identified missing dates for each cryptocurrency.
- Calculated the longest consecutive missing-date periods.
- Identified common valid dates across all eight cryptocurrencies.

Final Result

- Original records: 4,341
- Duplicate records removed: 30
- Unit errors corrected: 7
- High/low inconsistencies corrected: 8
- Stale or zero-volume records removed: 11
- Final cleaned records: 4,300

5. Social Media Data Cleaning

The original dataset contained 33,904 posts.

Cleaning operations included:

- Removed duplicate post IDs, keeping the first occurrence.
- Standardized timestamps into UTC datetime objects.
- Removed invalid timestamps.
- Standardized source and language fields.
- Converted engagement values, including K and M abbreviations.
- Extracted valid cryptocurrency symbols from coin mentions.
- Identified general-market posts.
- Removed near-duplicate posts within a 15-minute window.
- Identified bot-like accounts using account age and follower thresholds.

Bot-like Account Detection

An account was classified as bot-like when:

- Account age was below 60 days.
- Followers were below 150.
  Final cleaned posts were separated into human and bot-like accounts for further analysis.

6. Rule-Based Sentiment Analysis

A manual sentiment-scoring system was developed using Python.
The initial sentiment lexicon contained 67 words.
The system includes:

- Text tokenization using regular expressions.
- Positive and negative word matching.
- Negation handling.
- Intensifier handling.
- Dampener handling.
- Total sentiment score calculation.
- Compound score normalization.
- Positive, Negative, and Neutral classification.

Sentiment Classification

- Positive: Total score >= 1
- Negative: Total score <= -1
- Neutral: Total score between -1 and 1

Lexicon Expansion

Unknown words were identified from English posts that initially had no sentiment matches.
Cryptocurrency slang was added to improve coverage.

Examples include:

- moon
- gem
- rekt
- rugpull
- fud
- hodl
- pump
- dump
- lambo
- wagmi
- ngmi
- rugged
- bullrun

The expanded lexicon contains the original vocabulary and additional project-specific slang.
Eight validation tests and a manual scoring trace were performed.

7. Trusted Daily Sentiment

Only English-language posts from human accounts were considered.
A coin-date group was considered reliable when it contained at least three human English posts mentioning that cryptocurrency.

Daily sentiment statistics include:

- Post count
- Average compound score
- Positive post count
- Negative post count
- Neutral post count

Final trusted daily sentiment records: 3,361.

8. Cryptocurrency Return Calculation

Daily log returns were calculated using:
ret*t = ln(close_t / close*(t-1))
The calculation was performed only when consecutive calendar dates were available.
Next-day returns were calculated as:
ret*next_t = ret*(t+1)
Missing calendar dates were not filled with artificial prices.

Return Validation

- Total records: 4,300
- Missing daily returns: 67
- Missing next-day returns: 67
- Validation errors: 0

9. Output Files

The following output files were generated:

| File                           | Description                               |
| ------------------------------ | ----------------------------------------- |
| cleaned_prices.csv             | Cleaned cryptocurrency price data         |
| cleaned_posts.csv              | Cleaned social media posts                |
| cleaned_sentiment_lexicon.csv  | Standardized initial lexicon              |
| expanded_sentiment_lexicon.csv | Expanded sentiment vocabulary             |
| daily_sentiment.csv            | Trusted daily sentiment statistics        |
| price_returns.csv              | Daily and next-day cryptocurrency returns |

10. Python Concepts Demonstrated

- Variables and data types
- Lists, tuples, sets, and dictionaries
- Nested dictionaries
- Loops and conditional statements
- Functions and reusable code
- List and dictionary processing
- Exception handling
- Regular expressions
- Date and time handling
- Sets and set operations
- Counter and defaultdict
- File handling
- CSV processing
- Data validation

11. Conclusion

Part 1 establishes the data-processing foundation for CryptoWatch. The synthetic datasets were cleaned, validated, and transformed into structured outputs. A manual rule-based sentiment analysis system was implemented, and daily cryptocurrency returns were calculated with calendar-date validation.

These prepared datasets will support the subsequent NumPy, Pandas, visualization, exploratory data analysis, and SQL components of the project. 12. How to Run

1. Open Google Colab.
2. Upload the part1_analysis.ipynb notebook.
3. Upload the five original CSV datasets.
4. Execute the notebook cells in sequential order.
5. Generated CSV files will be saved in the outputs directory.

The project uses synthetic datasets and does not require external APIs.
