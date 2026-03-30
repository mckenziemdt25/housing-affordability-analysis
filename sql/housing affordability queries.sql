SELECT 
    country,
    ROUND(AVG(price_to_income_ratio)::numeric, 2) AS avg_affordability,
    RANK() OVER (ORDER BY AVG(price_to_income_ratio) DESC) AS affordability_rank
FROM housing_data
GROUP BY country;

WITH country_stats AS (
    SELECT 
        country,
        AVG(price_to_income_ratio) AS affordability
    FROM housing_data
    GROUP BY country
)

SELECT 
    country,
    ROUND(affordability::numeric, 2)
FROM country_stats;


-- =========================
-- Affordability Segmentation
-- =========================

WITH country_stats AS (
    SELECT 
        country,
        AVG(price_to_income_ratio) AS affordability
    FROM housing_data
    GROUP BY country
)

SELECT 
    country,
    ROUND(affordability::numeric, 2) AS affordability_ratio,
    
    CASE 
        WHEN affordability < 5 THEN 'Affordable'
        WHEN affordability BETWEEN 5 AND 8 THEN 'Moderate'
        WHEN affordability BETWEEN 8 AND 12 THEN 'Unaffordable'
        ELSE 'Crisis'
    END AS category

FROM country_stats
ORDER BY affordability_ratio DESC;

-- =========================
-- Interest Rate vs Affordability
-- =========================

SELECT 
    country,
    ROUND(AVG(interest_rate)::numeric, 2) AS avg_interest,
    ROUND(AVG(price_to_income_ratio)::numeric, 2) AS affordability
FROM housing_data
GROUP BY country
ORDER BY avg_interest DESC;

-- =========================
-- High Interest + High Unaffordability
-- =========================

WITH stats AS (
    SELECT 
        country,
        AVG(interest_rate) AS interest,
        AVG(price_to_income_ratio) AS affordability
    FROM housing_data
    GROUP BY country
)

SELECT 
    country,
    ROUND(interest::numeric, 2),
    ROUND(affordability::numeric, 2)
FROM stats
WHERE interest > (SELECT AVG(interest_rate) FROM housing_data)
AND affordability > 8
ORDER BY interest DESC;

-- =========================
-- High Interest + High Unaffordability
-- =========================

WITH stats AS (
    SELECT 
        country,
        AVG(interest_rate) AS interest,
        AVG(price_to_income_ratio) AS affordability
    FROM housing_data
    GROUP BY country
)

SELECT 
    country,
    ROUND(interest::numeric, 2),
    ROUND(affordability::numeric, 2)
FROM stats
WHERE interest > (SELECT AVG(interest_rate) FROM housing_data)
AND affordability > 8
ORDER BY interest DESC;

-- =========================
-- Rolling Affordability (3-Year Average)
-- =========================

WITH yearly AS (
    SELECT 
        country,
        year,
        AVG(price_to_income_ratio) AS affordability
    FROM housing_data
    GROUP BY country, year
)

SELECT 
    country,
    year,
    
    ROUND(affordability::numeric, 2),
    
    ROUND(
        AVG(affordability) OVER (
            PARTITION BY country 
            ORDER BY year 
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        )::numeric, 
    2) AS rolling_avg

FROM yearly;

-- =========================
-- Most Affordable Country Per Year
-- =========================

WITH yearly AS (
    SELECT 
        country,
        year,
        AVG(price_to_income_ratio) AS affordability
    FROM housing_data
    GROUP BY country, year
)

SELECT *
FROM (
    SELECT 
        country,
        year,
        ROUND(affordability::numeric, 2),
        RANK() OVER (PARTITION BY year ORDER BY affordability ASC) AS rank
    FROM yearly
) ranked
WHERE rank = 1;

-- =========================
-- COUNTRY AFFORDABILITY RANKING
-- =========================

SELECT 
    country,
    ROUND(AVG(price_to_income_ratio)::numeric, 2) AS avg_affordability
FROM housing_data
GROUP BY country
ORDER BY avg_affordability DESC;

SELECT 
    country,
    year,
    ROUND(AVG(price_to_income_ratio)::numeric, 2) AS affordability_ratio
FROM housing_data
GROUP BY country, year
ORDER BY country, year;

SELECT 
    country,
    ROUND(AVG(price_of_house)::numeric, 2) AS avg_price,
    ROUND(AVG(price_to_income_ratio)::numeric, 2) AS affordability_ratio
FROM housing_data
GROUP BY country;



SELECT 
    country,
    ROUND(AVG(change)::numeric, 4) AS avg_change,

    CASE 
        WHEN AVG(change) > 0.8 THEN 'High Risk'
        WHEN AVG(change) BETWEEN 0.3 AND 0.8 THEN 'Moderate Risk'
        ELSE 'Low Risk'
    END AS bubble_risk

FROM (
    SELECT 
        country,
        year,
        AVG(price_to_income_ratio) 
        - LAG(AVG(price_to_income_ratio)) 
          OVER (PARTITION BY country ORDER BY year) AS change
    FROM housing_data
    GROUP BY country, year
) AS subquery

GROUP BY country
ORDER BY avg_change DESC;


SELECT 
    country,
    ROUND(AVG(ABS(change))::numeric, 4) AS avg_change,

    CASE 
        WHEN AVG(ABS(change)) > 50 THEN 'High Risk'
        WHEN AVG(ABS(change)) BETWEEN 20 AND 50 THEN 'Moderate Risk'
        ELSE 'Low Risk'
    END AS bubble_risk

FROM (
    SELECT 
        country,
        year,
        AVG(price_to_income_ratio) 
        - LAG(AVG(price_to_income_ratio)) 
          OVER (PARTITION BY country ORDER BY year) AS change
    FROM housing_data
    GROUP BY country, year
) sub

GROUP BY country
ORDER BY avg_change DESC;

CASE 
    WHEN AVG(change) < -50 THEN 'Rapid Decline Risk'
    WHEN AVG(change) BETWEEN -50 AND -20 THEN 'Moderate Decline'
    ELSE 'Stable'
end


SELECT 
    country,
    ROUND(AVG(ABS(change))::numeric, 4) AS avg_change,
    CASE 
        WHEN AVG(ABS(change)) > 50 THEN 'High Risk'
        WHEN AVG(ABS(change)) BETWEEN 20 AND 50 THEN 'Moderate Risk'
        ELSE 'Low Risk'
    END AS bubble_risk
FROM (
    SELECT 
        country,
        year,
        AVG(price_to_income_ratio) 
        - LAG(AVG(price_to_income_ratio)) 
          OVER (PARTITION BY country ORDER BY year) AS change
    FROM housing_data
    GROUP BY country, year
) AS sub
GROUP BY country
ORDER BY avg_change DESC;


SELECT 
    country,
    ROUND(AVG(price_to_income_ratio)::numeric, 2) AS affordability_ratio,

    CASE 
        WHEN AVG(price_to_income_ratio) < 50 THEN 'Moderate'
        WHEN AVG(price_to_income_ratio) BETWEEN 50 AND 150 THEN 'Unaffordable'
        WHEN AVG(price_to_income_ratio) BETWEEN 150 AND 400 THEN 'Severely Unaffordable'
        ELSE 'Crisis'
    END AS category

FROM housing_data
GROUP BY country
ORDER BY affordability_ratio DESC;