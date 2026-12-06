-- ===================================================================
-- 01. UK reporting coverage
-- ==================================================================
SELECT
    country,
    year,
    iso_code,
    population,
    total_energy_twh,
    electricity_generation_twh
FROM energy_cleaned
WHERE country = 'United Kingdom'
    AND year BETWEEN 2022 AND 2025
ORDER BY year DESC;

-- ========================================================================
-- 02. Country generation comparison
-- =======================================================================
SELECT
    country,
    year,
    population,
    ROUND(electricity_generation_twh, 2) AS generation,
    ROUND(electricity_generation_twh * 1000000000.0 / NULLIF(population, 0), 2) AS calculated_per_capita,
    ROUND(electricity_generation_per_capita_kwh, 2) AS reported_per_capita
FROM energy_cleaned
WHERE year = 2024
    AND country IN ('United Kingdom', 'United States', 'China', 'Germany', 'France', 'India')
    AND TYPEOF(electricity_generation_twh) IN ('integer', 'real')
    AND electricity_generation_twh >= 0
    AND TYPEOF(population) IN ('integer', 'real')
    AND population > 0
ORDER BY calculated_per_capita DESC;


-- =================================================================
-- 03. Renewable electricity generation per capita
-- ====================================================================
SELECT
    country,
    year,
    population,
    ROUND(renewables_electricity_twh, 2) AS generation,
    ROUND(renewables_electricity_twh * 1000000000.0 / NULLIF(population, 0), 2) AS calculated_per_capita,
    ROUND(renewables_electricity_per_capita_kwh, 2) AS reported_per_capita
FROM energy_cleaned
WHERE year = 2024
    AND country IN ('United Kingdom', 'United States', 'China', 'Germany', 'France', 'India')
    AND TYPEOF(renewables_electricity_twh) IN ('integer', 'real')
    AND renewables_electricity_twh >= 0
    AND TYPEOF(population) IN ('integer', 'real')
    AND population > 0
ORDER BY calculated_per_capita DESC;


-- =====================================================
-- 04. Renewable electricity share classification
-- =====================================================
SELECT
    country,
    year,
    ROUND(renewables_electricity_share_pct, 2) AS share,
CASE
    WHEN renewables_electricity_share_pct IS NULL THEN 'Missing Data'
    WHEN NOT (TYPEOF(renewables_electricity_share_pct) IN ('integer', 'real')) OR renewables_electricity_share_pct NOT BETWEEN 0 AND 100 THEN 'Invalid Data'
    WHEN renewables_electricity_share_pct >= 75 THEN 'Very High'
    WHEN renewables_electricity_share_pct >= 50 THEN 'High'
    WHEN renewables_electricity_share_pct >= 25 THEN 'Moderate'
    ELSE 'Low'
END AS classification
FROM energy_cleaned
WHERE year = 2024
    AND country IN ('United Kingdom', 'United States', 'China', 'Germany', 'France', 'India')
ORDER BY share DESC;


-- =====================================================
-- 05. Electricity generation by source
-- ========================================================
SELECT
    'coal' AS energy_source,
    ROUND(coal_electricity_twh, 2) AS generation_twh
FROM energy_cleaned
WHERE country = 'World'
    AND year = 2024
UNION ALL
SELECT
    'gas' AS energy_source,
    ROUND(gas_electricity_twh, 2) AS generation_twh
FROM energy_cleaned
WHERE country = 'World'
    AND year = 2024
UNION ALL
SELECT
    'oil' AS energy_source,
    ROUND(oil_electricity_twh, 2) AS generation_twh
FROM energy_cleaned
WHERE country = 'World'
    AND year = 2024
UNION ALL
SELECT
    'solar' AS energy_source,
    ROUND(solar_electricity_twh, 2) AS generation_twh
FROM energy_cleaned
WHERE country = 'World'
    AND year = 2024
UNION ALL
SELECT
    'wind' AS energy_source,
    ROUND(wind_electricity_twh, 2) AS generation_twh
FROM energy_cleaned
WHERE country = 'World'
    AND year = 2024
UNION ALL
SELECT
    'hydro' AS energy_source,
    ROUND(hydro_electricity_twh, 2) AS generation_twh
FROM energy_cleaned
WHERE country = 'World'
    AND year = 2024
UNION ALL
SELECT
    'nuclear' AS energy_source,
    ROUND(nuclear_electricity_twh, 2) AS generation_twh
FROM energy_cleaned
WHERE country = 'World'
    AND year = 2024
UNION ALL
SELECT
    'bioenergy' AS energy_source,
    ROUND(bioenergy_electricity_twh, 2) AS generation_twh
FROM energy_cleaned
WHERE country = 'World'
    AND year = 2024
UNION ALL
SELECT
    'other_renewables_excluding_bioenergy' AS energy_source,
    ROUND(other_renewables_excluding_bioenergy_electricity_twh, 2) AS generation_twh
FROM energy_cleaned
WHERE country = 'World'
    AND year = 2024
ORDER BY generation_twh DESC;


-- ================================================
-- 06. Country carbon intensity comparison
-- =====================================================
SELECT
    country,
    year,
    ROUND(electricity_carbon_intensity_gco2eq_per_kwh, 2)
        AS carbon_intensity,
    ROUND(electricity_emissions_mtco2eq, 2)
        AS electricity_emissions,
    ROUND(low_carbon_electricity_share_pct, 2)
        AS low_carbon_share
FROM energy_cleaned
WHERE year = 2024
    AND country IN (
        'United Kingdom',
        'United States',
        'China',
        'Germany',
        'France',
        'India'
    )
    AND electricity_carbon_intensity_gco2eq_per_kwh IS NOT NULL
ORDER BY carbon_intensity ASC;