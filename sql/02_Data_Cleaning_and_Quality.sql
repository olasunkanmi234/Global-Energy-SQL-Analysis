===================================================
-- 01. Create cleaned table
===================================================
CREATE TABLE IF NOT EXISTS energy_cleaned AS
SELECT
    *
FROM energy_raw;

=====================================================
-- 02. Standardise country names
=====================================================
UPDATE energy_cleaned
SET country = NULLIF(TRIM(country), '');

======================================================
-- 03. Standardise ISO codes
========================================================
UPDATE energy_cleaned
SET iso_code = NULLIF(UPPER(TRIM(iso_code)), '');

=========================================================
-- 04. Inspect cleaned columns
========================================================
SELECT
    name
FROM pragma_table_info('energy_cleaned');

==========================================================
-- 05. Flag renewable share quality
===========================================================
UPDATE energy_cleaned
SET renewable_share_quality = CASE
    WHEN renewables_electricity_share_pct IS NULL THEN 'Missing'
    WHEN TYPEOF(renewables_electricity_share_pct) NOT IN ('integer', 'real') THEN 'Invalid Data Type'
    WHEN renewables_electricity_share_pct < 0 THEN 'Invalid Negative'
    WHEN renewables_electricity_share_pct > 100 THEN 'Invalid Percentage'
    ELSE 'Valid'
END;

================================================================
-- 06. Flag population quality
==================================================================
UPDATE energy_cleaned
SET population_quality = CASE
    WHEN population IS NULL THEN 'Missing'
    WHEN NOT (TYPEOF(population) IN ('integer', 'real')) THEN 'Invalid Data Type'
    WHEN population <= 0 THEN 'Invalid Population'
    ELSE 'Valid'
END;


======================================================================
-- 07. Summarise renewable share quality
======================================================================
SELECT
    renewable_share_quality,
    COUNT(*)
FROM energy_cleaned
GROUP BY renewable_share_quality;


=========================================================================
-- 08. Summarise population quality
=======================================================================
SELECT
    population_quality,
    COUNT(*)
FROM energy_cleaned
GROUP BY population_quality;

========================================================================
-- 09. Verify cleaned record count
======================================================================
SELECT
    COUNT(*)
FROM energy_cleaned;


=======================================================================
-- 10. Check cleaned duplicates
======================================================================
SELECT
    country,
    year,
    COUNT(*)
FROM energy_cleaned
GROUP BY country,
year
HAVING COUNT(*) > 1;
