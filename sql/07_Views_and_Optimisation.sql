===================================================================
-- 01. Create or inspect analytical view 1
=======================================================================
CREATE VIEW IF NOT EXISTS vw_global_kpi_scorecard AS
SELECT
    country,
    year,
    electricity_generation_twh,
    renewables_electricity_share_pct,
    fossil_fuels_electricity_share_pct,
    low_carbon_electricity_share_pct
FROM energy_cleaned
WHERE country = 'World'
    AND year = 2024;

====================================================================
-- 02. Create or inspect analytical view 2
=======================================================================
CREATE VIEW IF NOT EXISTS vw_country_performance AS
SELECT
    country,
    year,
    electricity_generation_twh,
    renewables_electricity_share_pct,
    electricity_carbon_intensity_gco2eq_per_kwh
FROM energy_cleaned
WHERE year = 2024
    AND iso_code GLOB '[A-Z][A-Z][A-Z]';

	
=======================================================================
-- 03. Create or inspect analytical view 3
========================================================================
CREATE VIEW IF NOT EXISTS vw_historical_trends AS
SELECT
    country,
    year,
    electricity_generation_twh,
    renewables_electricity_twh
FROM energy_cleaned
WHERE country = 'World'
    AND year BETWEEN 2000 AND 2024;

==================================================================
-- 04. Create or inspect analytical view 4
=================================================================
SELECT
    *
FROM vw_global_kpi_scorecard;


=========================================================================
-- 05. Index and query plan 1
=======================================================================
EXPLAIN QUERY PLAN
SELECT
    *
FROM energy_cleaned
WHERE country = 'United Kingdom'
    AND year = 2024;

=====================================================================
-- 06. Index and query plan 2
===================================================================
CREATE INDEX IF NOT EXISTS idx_energy_country_year
ON energy_cleaned (country, year);


====================================================================
-- 07. Index and query plan 3
===================================================================
EXPLAIN QUERY PLAN
SELECT
    *
FROM energy_cleaned
WHERE country = 'United Kingdom'
    AND year = 2024;

	
==========================================================================
-- 08. Index and query plan 4
==========================================================================
PRAGMA index_list ('energy_cleaned');

