import csv
import sqlite3
from pathlib import Path
from datetime import datetime, date

BASE_DIR = Path(__file__).resolve().parent.parent
DATA_DIR = BASE_DIR / "data"
DB_PATH = BASE_DIR / "cryptowatch.db"

START_DATE = date(2025, 1, 1)

def get_day_no(value):
    parsed_date = datetime.strptime(value, "%Y-%m-%d").date()
    return (parsed_date - START_DATE).days

conn = sqlite3.connect(DB_PATH)
conn.execute("PRAGMA foreign_keys = ON")
cursor = conn.cursor()

# Recreate database tables
cursor.executescript("""
DROP TABLE IF EXISTS posts_scored;
DROP TABLE IF EXISTS daily_sentiment;
DROP TABLE IF EXISTS prices_daily;
DROP TABLE IF EXISTS coins;

CREATE TABLE coins (
    symbol TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    category TEXT NOT NULL
);

CREATE TABLE prices_daily (
    symbol TEXT NOT NULL,
    trade_date TEXT NOT NULL,
    day_no INTEGER NOT NULL,
    open REAL,
    high REAL,
    low REAL,
    close REAL,
    volume_usd REAL,
    PRIMARY KEY (symbol, trade_date),
    FOREIGN KEY (symbol) REFERENCES coins(symbol)
);

CREATE TABLE daily_sentiment (
    symbol TEXT NOT NULL,
    trade_date TEXT NOT NULL,
    day_no INTEGER NOT NULL,
    post_count INTEGER,
    average_compound REAL,
    positive_posts INTEGER,
    negative_posts INTEGER,
    neutral_posts INTEGER,
    PRIMARY KEY (symbol, trade_date),
    FOREIGN KEY (symbol) REFERENCES coins(symbol)
);

CREATE TABLE posts_scored (
    post_id TEXT NOT NULL,
    trade_date TEXT NOT NULL,
    symbol TEXT NOT NULL,
    source TEXT,
    text TEXT,
    engagement REAL,
    bot_like INTEGER,
    total_score REAL,
    lexicon_hits INTEGER,
    compound REAL,
    sentiment TEXT,
    PRIMARY KEY (post_id, symbol),
    FOREIGN KEY (symbol) REFERENCES coins(symbol)
);
""")

# Load coins
with open(DATA_DIR / "coins.csv", encoding="utf-8-sig") as f:
    reader = csv.DictReader(f)
    cursor.executemany(
        "INSERT INTO coins VALUES (?, ?, ?)",
        [(r["symbol"], r["name"], r["category"]) for r in reader]
    )

# Load prices
with open(DATA_DIR / "prices_daily.csv", encoding="utf-8-sig") as f:
    reader = csv.DictReader(f)
    rows = [
        (
            r["symbol"], r["date"], get_day_no(r["date"]),
            r["open"], r["high"], r["low"],
            r["close"], r["volume_usd"]
        )
        for r in reader
    ]

cursor.executemany(
    "INSERT INTO prices_daily VALUES (?, ?, ?, ?, ?, ?, ?, ?)",
    rows
)

# Load daily sentiment
with open(DATA_DIR / "daily_sentiment.csv", encoding="utf-8-sig") as f:
    reader = csv.DictReader(f)
    rows = [
        (
            r["symbol"], r["date"], get_day_no(r["date"]),
            r["post_count"], r["average_compound"],
            r["positive_posts"], r["negative_posts"],
            r["neutral_posts"]
        )
        for r in reader
    ]

cursor.executemany(
    "INSERT INTO daily_sentiment VALUES (?, ?, ?, ?, ?, ?, ?, ?)",
    rows
)

# Load scored posts
with open(DATA_DIR / "posts_scored.csv", encoding="utf-8-sig") as f:
    reader = csv.DictReader(f)
    rows = [
        (
            r["post_id"], r["date"], r["symbol"],
            r["source"], r["text"], r["engagement"],
            1 if r["bot_like"].strip().lower() == "true" else 0,
            r["total_score"], r["lexicon_hits"],
            r["compound"], r["sentiment"]
        )
        for r in reader
    ]

cursor.executemany(
    "INSERT INTO posts_scored VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
    rows
)

conn.commit()

# Verify row counts
print("DATABASE ROW COUNTS")

for table in ["coins", "prices_daily", "daily_sentiment", "posts_scored"]:
    cursor.execute(f"SELECT COUNT(*) FROM {table}")
    print(f"{table}: {cursor.fetchone()[0]}")

# Foreign key check
cursor.execute("PRAGMA foreign_key_check")
violations = cursor.fetchall()

print("\nForeign key violations:", len(violations))

conn.close()

print("\nDatabase created successfully!")