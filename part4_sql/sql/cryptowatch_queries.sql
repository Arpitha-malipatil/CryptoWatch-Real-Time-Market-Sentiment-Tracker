-- CRYPTOWATCH: REAL-TIME MARKET SENTIMENT TRACKER
-- PART 4: SQL ANALYSIS
-- Database: SQLite

-- Q1. Display all coins
SELECT *
FROM coins;


-- Q2. Display the 10 highest-volume price records
SELECT
    symbol,
    trade_date,
    close AS closing_price,
    volume_usd
FROM prices_daily
ORDER BY volume_usd DESC
LIMIT 10;


-- Q3. List distinct social media sources
SELECT DISTINCT source
FROM posts_scored;


-- Q4. Average closing price for each coin
SELECT
    symbol,
    ROUND(AVG(close), 4) AS average_close
FROM prices_daily
GROUP BY symbol
ORDER BY average_close DESC;


-- Q5. Coins with more than 500 price observations
SELECT
    symbol,
    COUNT(*) AS total_days
FROM prices_daily
GROUP BY symbol
HAVING COUNT(*) > 500;


-- Q6. INNER JOIN: Coin prices with coin details
-- Justification: Only records with matching coin information
-- are required for this analysis.

SELECT
    c.name,
    p.symbol,
    p.trade_date,
    p.close,
    p.volume_usd
FROM prices_daily p
INNER JOIN coins c
    ON p.symbol = c.symbol
ORDER BY p.trade_date
LIMIT 20;


-- Q7. LEFT JOIN: All coins and their sentiment records
-- Justification: Retains every coin, including coins
-- without a matching sentiment record.

SELECT
    c.symbol,
    c.name,
    COUNT(s.trade_date) AS sentiment_days,
    ROUND(AVG(s.average_compound), 4) AS avg_sentiment
FROM coins c
LEFT JOIN daily_sentiment s
    ON c.symbol = s.symbol
GROUP BY c.symbol, c.name
ORDER BY sentiment_days DESC;


-- Q8. LAG: Identify the largest daily price falls
-- Only consecutive calendar days are compared.

WITH price_changes AS (
    SELECT
        symbol,
        trade_date,
        day_no,
        close,
        LAG(close) OVER (
            PARTITION BY symbol
            ORDER BY day_no
        ) AS previous_close,
        LAG(day_no) OVER (
            PARTITION BY symbol
            ORDER BY day_no
        ) AS previous_day
    FROM prices_daily
)
SELECT
    symbol,
    trade_date,
    ROUND(
        (close - previous_close) / previous_close * 100,
        2
    ) AS daily_return_pct
FROM price_changes
WHERE day_no = previous_day + 1
ORDER BY daily_return_pct ASC
LIMIT 10;


-- Q9. Moving average of daily sentiment
-- Seven available sentiment observations per coin.

SELECT
    symbol,
    trade_date,
    average_compound,
    ROUND(
        AVG(average_compound) OVER (
            PARTITION BY symbol
            ORDER BY day_no
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ), 4
    ) AS moving_avg_sentiment
FROM daily_sentiment
WHERE trade_date BETWEEN '2025-10-20' AND '2025-11-05'
ORDER BY symbol, trade_date;


-- Q10. ROW_NUMBER: Two most positive sentiment days per coin

WITH ranked_sentiment AS (
    SELECT
        symbol,
        trade_date,
        average_compound,
        ROW_NUMBER() OVER (
            PARTITION BY symbol
            ORDER BY average_compound DESC
        ) AS rn
    FROM daily_sentiment
)
SELECT
    symbol,
    trade_date,
    average_compound
FROM ranked_sentiment
WHERE rn <= 2
ORDER BY symbol, rn;


-- Q11. LEAD: Compare today's closing price with tomorrow's
-- Only consecutive calendar days are included.

WITH future_prices AS (
    SELECT
        symbol,
        trade_date,
        day_no,
        close,
        LEAD(close) OVER (
            PARTITION BY symbol
            ORDER BY day_no
        ) AS next_close,
        LEAD(day_no) OVER (
            PARTITION BY symbol
            ORDER BY day_no
        ) AS next_day
    FROM prices_daily
)
SELECT
    symbol,
    trade_date,
    close,
    next_close,
    ROUND(
        (next_close - close) / close * 100,
        4
    ) AS next_day_return_pct
FROM future_prices
WHERE next_day = day_no + 1
ORDER BY trade_date
LIMIT 20;


-- Q12. Central analysis:
-- Human sentiment today and price return tomorrow.
-- At least 3 human posts are required.

WITH human_sentiment AS (
    SELECT
        symbol,
        trade_date,
        COUNT(*) AS human_posts,
        AVG(compound) AS avg_human_sentiment
    FROM posts_scored
    WHERE bot_like = 0
    GROUP BY symbol, trade_date
    HAVING COUNT(*) >= 3
),
coin_day AS (
    SELECT
        h.symbol,
        h.trade_date,
        h.human_posts,
        h.avg_human_sentiment,
        p.close AS today_close,
        n.close AS tomorrow_close,
        (n.close - p.close) / p.close AS next_day_return
    FROM human_sentiment h
    INNER JOIN prices_daily p
        ON h.symbol = p.symbol
        AND h.trade_date = p.trade_date
    INNER JOIN prices_daily n
        ON p.symbol = n.symbol
        AND n.day_no = p.day_no + 1
),
quintiles AS (
    SELECT
        *,
        NTILE(5) OVER (
            ORDER BY avg_human_sentiment
        ) AS sentiment_quintile
    FROM coin_day
)
SELECT
    sentiment_quintile,
    COUNT(*) AS observations,
    ROUND(AVG(avg_human_sentiment), 4) AS mean_sentiment,
    ROUND(AVG(next_day_return) * 10000, 2)
        AS avg_next_day_return_bps,
    ROUND(
        AVG(
            CASE WHEN next_day_return > 0
                 THEN 1.0 ELSE 0.0 END
        ) * 100, 2
    ) AS up_day_percentage
FROM quintiles
GROUP BY sentiment_quintile
ORDER BY sentiment_quintile;


-- Q13. Correlation ingredients:
-- Sentiment vs tomorrow return and sentiment vs today's return.
-- Correlations will be calculated in Python.

WITH human_sentiment AS (
    SELECT
        symbol,
        trade_date,
        AVG(compound) AS sentiment,
        COUNT(*) AS human_posts
    FROM posts_scored
    WHERE bot_like = 0
    GROUP BY symbol, trade_date
    HAVING COUNT(*) >= 3
),
coin_day AS (
    SELECT
        h.symbol,
        h.trade_date,
        h.sentiment,
        (p.close - prev.close) / prev.close AS today_return,
        (n.close - p.close) / p.close AS tomorrow_return
    FROM human_sentiment h
    INNER JOIN prices_daily p
        ON h.symbol = p.symbol
        AND h.trade_date = p.trade_date
    INNER JOIN prices_daily prev
        ON p.symbol = prev.symbol
        AND prev.day_no = p.day_no - 1
    INNER JOIN prices_daily n
        ON p.symbol = n.symbol
        AND n.day_no = p.day_no + 1
)
SELECT
    COUNT(*) AS n,
    AVG(sentiment) AS avg_sentiment,
    AVG(tomorrow_return) AS avg_tomorrow_return,
    AVG(sentiment * tomorrow_return) AS avg_product_tomorrow,
    AVG(sentiment * sentiment) AS avg_sentiment_squared,
    AVG(tomorrow_return * tomorrow_return) AS avg_tomorrow_squared,
    AVG(today_return) AS avg_today_return,
    AVG(sentiment * today_return) AS avg_product_today,
    AVG(today_return * today_return) AS avg_today_squared
FROM coin_day;


-- Q14. Bot impact: Human vs all-post sentiment by coin

SELECT
    symbol,
    ROUND(
        AVG(CASE WHEN bot_like = 0 THEN compound END), 4
    ) AS human_avg_sentiment,
    ROUND(AVG(compound), 4) AS all_posts_avg_sentiment,
    COUNT(*) AS total_posts,
    SUM(CASE WHEN bot_like = 1 THEN 1 ELSE 0 END)
        AS bot_like_posts
FROM posts_scored
GROUP BY symbol
ORDER BY symbol;


-- Q15: Next-day returns after positive vs negative sentiment
-- across volatility terciles.

WITH human_sentiment AS (
    SELECT
        symbol,
        trade_date,
        AVG(compound) AS avg_sentiment,
        COUNT(*) AS human_posts
    FROM posts_scored
    WHERE bot_like = 0
    GROUP BY symbol, trade_date
    HAVING COUNT(*) >= 3
),

price_with_previous AS (
    SELECT
        symbol,
        trade_date,
        day_no,
        close,
        LAG(close) OVER (
            PARTITION BY symbol ORDER BY day_no
        ) AS previous_close,
        LAG(day_no) OVER (
            PARTITION BY symbol ORDER BY day_no
        ) AS previous_day
    FROM prices_daily
),

daily_returns AS (
    SELECT
        symbol,
        trade_date,
        day_no,
        close,
        (close - previous_close) / previous_close AS daily_return
    FROM price_with_previous
    WHERE previous_day = day_no - 1
      AND previous_close > 0
),

rolling_volatility AS (
    SELECT
        *,
        AVG(ABS(daily_return)) OVER (
            PARTITION BY symbol
            ORDER BY day_no
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ) AS volatility_proxy
    FROM daily_returns
),

volatility_groups AS (
    SELECT
        *,
        NTILE(3) OVER (ORDER BY volatility_proxy) AS volatility_tercile
    FROM rolling_volatility
    WHERE volatility_proxy IS NOT NULL
),

analysis_data AS (
    SELECT
        s.symbol,
        s.avg_sentiment,
        v.volatility_tercile,
        (next_price.close - v.close) / v.close AS next_day_return
    FROM human_sentiment s
    INNER JOIN volatility_groups v
        ON s.symbol = v.symbol
       AND s.trade_date = v.trade_date
    INNER JOIN prices_daily next_price
        ON v.symbol = next_price.symbol
       AND next_price.day_no = v.day_no + 1
    WHERE s.avg_sentiment <> 0
)

SELECT
    volatility_tercile,
    CASE
        WHEN avg_sentiment > 0 THEN 'Positive'
        ELSE 'Negative'
    END AS sentiment_group,
    COUNT(*) AS observations,
    ROUND(AVG(next_day_return) * 10000, 2)
        AS average_next_day_return_bps,
    ROUND(
        AVG(CASE WHEN next_day_return > 0 THEN 1.0 ELSE 0.0 END) * 100,
        2
    ) AS up_day_percentage
FROM analysis_data
GROUP BY volatility_tercile, sentiment_group
ORDER BY volatility_tercile, sentiment_group;