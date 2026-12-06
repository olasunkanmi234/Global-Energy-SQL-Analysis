===========================================================
-- 01. Global electricity scorecard
=============================================================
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
    AND year = 2024;


============================================================================
	02. Fossil fuel dependence
===========================================================================
SELECT
    country,
    year,
    ROUND(electricity_generation_twh, 2) AS total_electricity,
    ROUND(fossil_fuels_electricity_twh, 2) AS generation,
    ROUND(fossil_fuels_electricity_twh * 100.0 / NULLIF(electricity_generation_twh, 0), 2) AS calculated_share,
    ROUND(fossil_fuels_electricity_share_pct, 2) AS reported_share
FROM energy_cleaned
WHERE country = 'World'
    AND year = 2024;

========================================================================
-- 03. Validate low-carbon share
=========================================================================
SELECT
    country,
    year,
    ROUND(renewables_electricity_share_pct, 2) AS renewable_share,
    ROUND(nuclear_electricity_share_pct, 2) AS nuclear_share,
    ROUND(renewables_electricity_share_pct + nuclear_electricity_share_pct, 2) AS calculated_low_carbon_share,
    ROUND(low_carbon_electricity_share_pct, 2) AS reported_low_carbon_share,
    ROUND(ABS(renewables_electricity_share_pct + nuclear_electricity_share_pct - low_carbon_electricity_share_pct), 2) AS difference,
CASE
    WHEN renewables_electricity_share_pct IS NULL OR nuclear_electricity_share_pct IS NULL OR low_carbon_electricity_share_pct IS NULL THEN 'Missing Data'
    WHEN ABS(renewables_electricity_share_pct + nuclear_electricity_share_pct - low_carbon_electricity_share_pct) <= 0.1 THEN 'Pass'
    ELSE 'Review'
END AS validation_status
FROM energy_cleaned
WHERE country = 'World'
    AND year = 2024;