-- ===========================================
-- 01. Verify imported record count
-- =======================================
SELECT
    COUNT(*) AS total_records
FROM energy_raw;


-- =======================================================
-- 02. Verify imported column count
-- =====================================================
SELECT
    COUNT(*) AS total_columns
FROM pragma_table_info('energy_raw');


-- =========================================================
-- 03. Preview key energy indicators
-- ====================================================
SELECT
    country,
    year,
    iso_code,
    population,
    total_energy_twh,
    electricity_generation_twh
FROM energy_raw
LIMIT 10;

-- ==============================================
-- 04. Geographical and historical coverage
-- ===============================================
SELECT
    COUNT(DISTINCT country) AS entities,
    MIN(year) AS earliest_year,
    MAX(year) AS latest_year,
    COUNT(DISTINCT year) AS unique_years
FROM energy_raw;


-- ===================================================
-- 05. Latest reporting year coverage
-- ==================================================
SELECT
    COUNT(*) AS latest_records
FROM energy_raw
WHERE year = (
    SELECT
        MAX(year)
    FROM energy_raw
);


-- ==============================================
-- 06. Inspect column structure
-- =================================================
SELECT
    cid,
    name,
    type
FROM pragma_table_info('energy_raw')
ORDER BY cid;

-- ================================================
-- 07. Check numeric storage types
-- ===================================================
SELECT
    TYPEOF(renewables_electricity_twh) AS data_type,
    COUNT(*) AS total_records
FROM energy_raw
GROUP BY TYPEOF(renewables_electricity_twh)
ORDER BY total_records DESC;


-- =============================================
-- 08. Renewable generation missing values
-- ==============================================
SELECT
    COUNT(*) AS total_records,
    COUNT(renewables_electricity_twh) AS non_null_records,
    COUNT(*) - COUNT(renewables_electricity_twh) AS missing_records,
    ROUND((COUNT(*) - COUNT(renewables_electricity_twh)) * 100.0 / COUNT(*), 2) AS missing_percentage
FROM energy_raw;

----------------------------------------------------------------
-- 09. Missing values by reporting year
---------------------------------------------------------------
SELECT
    year,
    COUNT(*) AS total_records,
    COUNT(*) - COUNT(renewables_electricity_twh) AS missing_records,
    ROUND((COUNT(*) - COUNT(renewables_electricity_twh)) * 100.0 / COUNT(*), 2) AS missing_percentage
FROM energy_raw
WHERE year IN (1990, 2000, 2010, 2020, 2024, 2025)
GROUP BY year
ORDER BY year;

-- ================================================================
-- 10. Detect duplicate country-year groups
-- ==================================================================
SELECT
    COUNT(*) AS duplicate_groups
FROM (
    SELECT
        country,
        year,
        COUNT(*) AS duplicate_count
    FROM energy_raw
    GROUP BY country, year
    HAVING COUNT(*) > 1
);

-- ================================================================
-- 11. Check text formatting
-- ============================================================
SELECT
    'Country whitespace' AS quality_check,
    COUNT(*) AS issue_count
FROM energy_raw
WHERE country != TRIM(country)
UNION ALL
SELECT
    'Missing country' AS quality_check,
    COUNT(*) AS issue_count
FROM energy_raw
WHERE country IS NULL
    OR TRIM(country) = ''
UNION ALL
SELECT
    'Missing ISO' AS quality_check,
    COUNT(*) AS issue_count
FROM energy_raw
WHERE iso_code IS NULL
UNION ALL
SELECT
    'Empty ISO' AS quality_check,
    COUNT(*) AS issue_count
FROM energy_raw
WHERE TRIM(iso_code) = ''
UNION ALL
SELECT
    'ISO format' AS quality_check,
    COUNT(*) AS issue_count
FROM energy_raw
WHERE iso_code != UPPER(TRIM(iso_code));