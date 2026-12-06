=====================================================================
-- 01. Multi-stage CTE analysis
======================================================================
WITH eligible AS (
    SELECT
        country,
        renewables_electricity_share_pct AS share
    FROM energy_cleaned
    WHERE year = 2024
        AND iso_code GLOB '[A-Z][A-Z][A-Z]'
        AND typeof(renewables_electricity_share_pct) IN ('integer', 'real')
        AND renewables_electricity_share_pct BETWEEN 0 AND 100
),
benchmark AS (
    SELECT
        AVG(share) AS mean_share
    FROM eligible
)
SELECT
    country,
    ROUND(share, 2) AS share_pct,
    ROUND(mean_share, 2) AS benchmark_pct,
    ROUND(share - mean_share, 2) AS gap_pp
FROM eligible CROSS
JOIN benchmark
ORDER BY share DESC,
country;


==============================================================================
-- 02. Three- and five-year rolling averages
===============================================================================
WITH base AS (
    SELECT
        country,
        year,
    CASE
        WHEN typeof(renewables_electricity_twh) IN ('integer', 'real') AND renewables_electricity_twh >= 0 THEN renewables_electricity_twh
    END AS generation
    FROM energy_cleaned
    WHERE country IN ('World', 'United Kingdom')
        AND year BETWEEN 1996 AND 2024
),
rolling AS (
    SELECT
        *,
        COUNT(generation) OVER w3 AS n3,
        AVG(generation) OVER w3 AS avg3,
        MIN(year) OVER w3 AS start3,
        COUNT(generation) OVER w5 AS n5,
        AVG(generation) OVER w5 AS avg5,
        MIN(year) OVER w5 AS start5
    FROM base
    WINDOW w3 AS (PARTITION BY country
        ORDER BY year ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), w5 AS (PARTITION BY country
        ORDER BY year ROWS BETWEEN 4 PRECEDING AND CURRENT ROW)
)
SELECT
    country,
    year,
    generation,
CASE
    WHEN n3 = 3 AND year - start3 = 2 THEN ROUND(avg3, 2)
END AS rolling_3yr_twh,
CASE
    WHEN n5 = 5 AND year - start5 = 4 THEN ROUND(avg5, 2)
END AS rolling_5yr_twh
FROM rolling
WHERE year >= 2000
ORDER BY country,
year;


==========================================================================
-- 03. Changes in renewable rankings
==========================================================================
WITH eligible AS (
    SELECT
        country,
        year,
        renewables_electricity_share_pct AS share
    FROM energy_cleaned
    WHERE year IN (2020, 2024)
        AND iso_code GLOB '[A-Z][A-Z][A-Z]'
        AND typeof(renewables_electricity_share_pct) IN ('integer', 'real')
        AND renewables_electricity_share_pct BETWEEN 0 AND 100
),
cohort AS (
    SELECT
        country
    FROM eligible
    GROUP BY country
    HAVING COUNT(*) = 2
        AND COUNT(DISTINCT year) = 2
),
ranked AS (
    SELECT
        e . *,
        DENSE_RANK() OVER (PARTITION BY year
        ORDER BY share DESC) AS position
    FROM eligible e
    JOIN cohort c USING (country)
)
SELECT
    a . country,
    a . position AS rank_2020,
    b . position AS rank_2024,
    a . position - b . position AS improvement
FROM ranked a
JOIN ranked b
ON a . country = b . country
    AND b . year = 2024
WHERE a . year = 2020
ORDER BY improvement DESC,
a . country;


============================================================================
-- 04. Compound annual growth rate
============================================================================
WITH endpoints AS (
    SELECT
        country,
        MAX(CASE
            WHEN year = 2000 THEN renewables_electricity_twh
        END) AS initial,
        MAX(CASE
            WHEN year = 2024 THEN renewables_electricity_twh
        END) AS final
    FROM energy_cleaned
    WHERE year IN (2000, 2024)
        AND country IN ('World', 'United Kingdom', 'France', 'Germany', 'China', 'India', 'United States')
        AND typeof(renewables_electricity_twh) IN ('integer', 'real')
        AND renewables_electricity_twh >= 0
    GROUP BY country
    HAVING COUNT(DISTINCT year) = 2
)
SELECT
    country,
    initial,
    final,
CASE
    WHEN initial > 0 AND final = 0 THEN - 100.0
    WHEN initial > 0 AND final > 0 THEN ROUND((EXP (LN (final * 1.0 / initial) / 24.0) - 1) * 100, 2)
END AS cagr_pct
FROM endpoints
ORDER BY cagr_pct DESC;

