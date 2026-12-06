-- ====================================================================
-- 01. Check database integrity
-- =====================================================================
PRAGMA integrity_check;


-- ================================================================
-- 02. Check duplicate cleaned keys
-- ==================================================================
SELECT
    country,
    year,
    COUNT(*) AS duplicate_count
FROM energy_cleaned
GROUP BY country,
year
HAVING COUNT(*) > 1;

-- ==========================================================
-- 03. Check scorecard view against source
-- ============================================================

SELECT
    'View mismatch' AS check_name,
    COUNT(*) AS issues
FROM (
    SELECT
        country,
        year,
        electricity_generation_twh,
        renewables_electricity_share_pct,
        fossil_fuels_electricity_share_pct,
        low_carbon_electricity_share_pct
    FROM energy_cleaned
    WHERE country = 'World'
        AND year = 2024

    EXCEPT

    SELECT *
    FROM vw_global_kpi_scorecard
);

-- ===============================================================
-- 04. Check reverse scorecard view comparison
-- ===============================================================

SELECT
    'Reverse view mismatch' AS check_name,
    COUNT(*) AS issues
FROM (
    SELECT *
    FROM vw_global_kpi_scorecard

    EXCEPT

    SELECT
        country,
        year,
        electricity_generation_twh,
        renewables_electricity_share_pct,
        fossil_fuels_electricity_share_pct,
        low_carbon_electricity_share_pct
    FROM energy_cleaned
    WHERE country = 'World'
        AND year = 2024
);