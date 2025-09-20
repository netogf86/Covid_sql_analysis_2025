SELECT
  location,
  DATE(`date`) AS date,
  SAFE_CAST(total_cases  AS FLOAT64)   AS total_cases,
  SAFE_CAST(total_deaths AS FLOAT64)   AS total_deaths,
  SAFE_DIVIDE(SAFE_CAST(total_deaths AS FLOAT64),
              SAFE_CAST(total_cases  AS FLOAT64)) * 100 AS DeathPercentage
FROM `regal-cycling-463420-c6.COVID.COVID DEATHS`
WHERE location = 'Mexico'
ORDER BY location, `date`;