===================================================================
-- 01. Global generation trends
=====================================================================
SELECT
    country,
    year,
    ROUND(population, 2) AS population,
    ROUND(gdp, 2) AS gdp,
    ROUND(total_energy_twh, 2) AS total_energy_twh,
    ROUND(electricity_generation_twh, 2) AS electricity_generation_twh,
    ROUND(electricity_demand_twh, 2) AS electricity_demand_twh,
    ROUND(renewables_electricity_twh, 2) AS renewables_electricity_twh,
    ROUND(fossil_fuels_electricity_twh, 2) AS fossil_fuels_electricity_twh,
    ROUND(low_carbon_electricity_twh, 2) AS low_carbon_electricity_twh,
    ROUND(nuclear_electricity_twh, 2) AS nuclear_electricity_twh,
    ROUND(renewables_electricity_share_pct, 2) AS renewables_electricity_share_pct,
    ROUND(fossil_fuels_electricity_share_pct, 2) AS fossil_fuels_electricity_share_pct,
    ROUND(nuclear_electricity_share_pct, 2) AS nuclear_electricity_share_pct,
    ROUND(low_carbon_electricity_share_pct, 2) AS low_carbon_electricity_share_pct,
    ROUND(electricity_carbon_intensity_gco2eq_per_kwh, 2) AS electricity_carbon_intensity_gco2eq_per_kwh,
    ROUND(electricity_emissions_mtco2eq, 2) AS electricity_emissions_mtco2eq
FROM energy_cleaned
WHERE country = 'World'
    AND year BETWEEN 2000 AND 2024
ORDER BY year;


===============================================================================
-- 02. Global electricity mix trends
===============================================================================
SELECT
    country,
    year,
    ROUND(population, 2) AS population,
    ROUND(gdp, 2) AS gdp,
    ROUND(total_energy_twh, 2) AS total_energy_twh,
    ROUND(electricity_generation_twh, 2) AS electricity_generation_twh,
    ROUND(electricity_demand_twh, 2) AS electricity_demand_twh,
    ROUND(renewables_electricity_twh, 2) AS renewables_electricity_twh,
    ROUND(fossil_fuels_electricity_twh, 2) AS fossil_fuels_electricity_twh,
    ROUND(low_carbon_electricity_twh, 2) AS low_carbon_electricity_twh,
    ROUND(nuclear_electricity_twh, 2) AS nuclear_electricity_twh,
    ROUND(renewables_electricity_share_pct, 2) AS renewables_electricity_share_pct,
    ROUND(fossil_fuels_electricity_share_pct, 2) AS fossil_fuels_electricity_share_pct,
    ROUND(nuclear_electricity_share_pct, 2) AS nuclear_electricity_share_pct,
    ROUND(low_carbon_electricity_share_pct, 2) AS low_carbon_electricity_share_pct,
    ROUND(electricity_carbon_intensity_gco2eq_per_kwh, 2) AS electricity_carbon_intensity_gco2eq_per_kwh,
    ROUND(electricity_emissions_mtco2eq, 2) AS electricity_emissions_mtco2eq
FROM energy_cleaned
WHERE country = 'World'
    AND year IN (2000, 2005, 2010, 2015, 2020, 2024)
ORDER BY year;


==================================================================================
-- 03. Long-term generation growth
==============================================================================
SELECT
    country,
    ROUND(MAX(CASE
            WHEN year = 2000 THEN renewables_electricity_share_pct
        END), 2) AS value_2000,
    ROUND(MAX(CASE
            WHEN year = 2024 THEN renewables_electricity_share_pct
        END), 2) AS value_2024,
    ROUND(MAX(CASE
            WHEN year = 2024 THEN renewables_electricity_share_pct
        END) - MAX(CASE
            WHEN year = 2000 THEN renewables_electricity_share_pct
        END), 2) AS change_pp
FROM energy_cleaned
WHERE (country = 'World'
        OR country IN ('United Kingdom', 'United States', 'China', 'Germany', 'France', 'India'))
    AND year IN (2000, 2024)
GROUP BY country
HAVING COUNT(DISTINCT year) = 2
    AND COUNT(renewables_electricity_share_pct) = 2
ORDER BY change_pp DESC;

=========================================================================
-- 04. Renewable share change
=============================================================================
SELECT
    country,
    ROUND(MAX(CASE
            WHEN year = 2000 THEN electricity_carbon_intensity_gco2eq_per_kwh
        END), 2) AS value_2000,
    ROUND(MAX(CASE
            WHEN year = 2024 THEN electricity_carbon_intensity_gco2eq_per_kwh
        END), 2) AS value_2024,
    ROUND((MAX(CASE
                WHEN year = 2000 THEN electricity_carbon_intensity_gco2eq_per_kwh
            END) - MAX(CASE
                WHEN year = 2024 THEN electricity_carbon_intensity_gco2eq_per_kwh
            END)) * 100.0 / NULLIF(MAX(CASE
                WHEN year = 2000 THEN electricity_carbon_intensity_gco2eq_per_kwh
            END), 0), 2) AS change_reduction
FROM energy_cleaned
WHERE (country = 'World'
        OR country IN ('United Kingdom', 'United States', 'China', 'Germany', 'France', 'India'))
    AND year IN (2000, 2024)
GROUP BY country
HAVING COUNT(DISTINCT year) = 2
    AND COUNT(electricity_carbon_intensity_gco2eq_per_kwh) = 2
ORDER BY change_reduction DESC;


==========================================================================
-- 05. Top renewable generation (ISO-style entities)
==========================================================================
SELECT
    country,
    iso_code,
    ROUND(renewables_electricity_twh, 2) AS metric
FROM energy_cleaned
WHERE year = 2024
    AND iso_code GLOB '[A-Z][A-Z][A-Z]'
    AND TYPEOF(renewables_electricity_twh) IN ('integer', 'real')
    AND renewables_electricity_twh >= 0
ORDER BY renewables_electricity_twh DESC,
country
LIMIT 10;

==================================================================
-- 06. Annual global electricity growth
====================================================================
WITH trend AS (
    SELECT
        country,
        year,
        electricity_generation_twh AS generation,
        LAG(year) OVER (PARTITION BY country
        ORDER BY year) AS previous_year,
        LAG(electricity_generation_twh) OVER (PARTITION BY country
        ORDER BY year) AS previous_generation
    FROM energy_cleaned
    WHERE country = 'World'
        AND year BETWEEN 1999 AND 2024
)
SELECT
    country,
    year,
    generation,
    previous_generation,
CASE
    WHEN previous_year = year - 1 THEN ROUND(generation - previous_generation, 2)
END AS annual_change_twh,
CASE
    WHEN previous_year = year - 1 THEN ROUND((generation - previous_generation) * 100.0 / NULLIF(previous_generation, 0), 2)
END AS annual_growth_pct
FROM trend
WHERE year >= 2000
ORDER BY country,
year;

