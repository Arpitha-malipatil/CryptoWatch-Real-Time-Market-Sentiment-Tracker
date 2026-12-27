Part 4 – SQL: Sentiment vs Price Analysis

1. Project Overview

This part of CryptoWatch analyses the relationship between cryptocurrency market sentiment and price movements using SQL.

The main objective is to investigate whether social media sentiment is associated with same-day or next-day cryptocurrency returns.

**Database:** SQLite  
**Language:** SQL  
**Database connection:** Python `sqlite3`

SQLite was used instead of MySQL Workbench, as permitted in the project requirements.

2. Folder Structure

part4_sql/
│
├── data/
│ ├── coins.csv
│ ├── prices_daily.csv
│ ├── daily_sentiment.csv
│ └── posts_scored.csv
│
├── scripts/
│ └── load_database.py
│
├── sql/
│ └── cryptowatch_queries.sql
│
├── README.md
└── requirements.txt

3. Dataset Preparation

Four CSV datasets were used:

| Dataset         | Description                 |   Rows |
| --------------- | --------------------------- | -----: |
| coins           | Cryptocurrency information  |      8 |
| prices_daily    | Daily cryptocurrency prices |  4,300 |
| daily_sentiment | Daily sentiment summaries   |  3,361 |
| posts_scored    | Scored social media posts   | 28,083 |

Preparation steps:

- Used cleaned price data from Part 2.
- Standardized date values.
- Created `day_no` using the number of days since 2025-01-01.
- Converted bot indicators into integer values.
- Prepared primary and foreign keys for database relationships.

4. Database Schema

Four related tables were created:

**coins**

- Primary key: `symbol`

**prices_daily**

- Composite primary key: `symbol, trade_date`
- Foreign key: `symbol`

**daily_sentiment**

- Composite primary key: `symbol, trade_date`
- Foreign key: `symbol`

**posts_scored**

- Composite primary key: `post_id, symbol`
- Foreign key: `symbol`

All three dependent tables reference `coins(symbol)`.

The schema includes appropriate data types and constraints to maintain data integrity.

5. Database Loading and Validation

The database was created and populated using:

```text
scripts/load_database.py
```

Verified database row counts:

| Table           | Loaded rows |
| --------------- | ----------: |
| coins           |           8 |
| prices_daily    |       4,300 |
| daily_sentiment |       3,361 |
| posts_scored    |      28,083 |

Foreign-key violations: **0**

Database file: `cryptowatch.db`

6. SQL Queries and Results

A total of 15 SQL queries were implemented and executed successfully.

| Query | Analysis                                    | Rows returned |
| ----- | ------------------------------------------- | ------------: |
| Q1    | Display all cryptocurrency records          |             8 |
| Q2    | Top 10 daily trading volumes                |            10 |
| Q3    | Distinct social media sources               |             4 |
| Q4    | Average closing price by coin               |             8 |
| Q5    | Coins with more than 500 price observations |             8 |
| Q6    | INNER JOIN between prices and coins         |            20 |
| Q7    | LEFT JOIN between coins and sentiment       |             8 |
| Q8    | Daily price falls using LAG                 |            10 |
| Q9    | Seven-observation moving sentiment average  |           105 |
| Q10   | Two most positive sentiment days per coin   |            16 |
| Q11   | Next-day price using LEAD                   |            20 |
| Q12   | Sentiment quintile and                      |
