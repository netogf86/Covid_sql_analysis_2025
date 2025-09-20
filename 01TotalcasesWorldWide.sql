SELECT
  SUM(new_cases) AS total_cases,
  SUM(CAST(new_deaths AS INT64)) AS total_deaths,
  SAFE_DIVIDE(SUM(CAST(new_deaths AS INT64)), SUM(new_cases)) * 100 AS DeathPercentage
FROM
  `regal-cycling-463420-c6.COVID.COVID DEATHS`
WHERE
  continent IS NOT NULL
-- GROUP BY date   -- (descomenta si quieres verlo por día)
ORDER BY
  total_cases, total_deaths;