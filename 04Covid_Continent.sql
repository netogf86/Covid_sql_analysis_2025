SELECT
  continent,
  MAX(CAST(total_deaths AS INT64)) AS TotalDeathCount
FROM
  `regal-cycling-463420-c6.COVID.COVID DEATHS`
WHERE
  continent IS NOT NULL
GROUP BY
  continent
ORDER BY
  TotalDeathCount DESC;