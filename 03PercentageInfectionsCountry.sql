SELECT
  location AS Location,
  population AS Population,
  MAX(total_cases) AS HighestInfectionCount,
  MAX(SAFE_DIVIDE(total_cases, population)) * 100 AS PercentPopulationInfected
FROM
  `regal-cycling-463420-c6.COVID.COVID DEATHS`
-- WHERE LOWER(location) LIKE '%states%'   -- (opcional) filtro similar
WHERE
  population IS NOT NULL AND population > 0
GROUP BY
  Location, Population
ORDER BY
  Location, Population;