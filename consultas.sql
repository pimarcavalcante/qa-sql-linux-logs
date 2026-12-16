-- Tarefa 1: total de carros na tabela cabs
SELECT
    COUNT(*) AS count
FROM
    cabs;

-- Tarefa 2: empresas com menos de 100 carros
SELECT
    COUNT(*) AS cnt,
    company_name
FROM
    cabs
GROUP BY company_name
HAVING COUNT(*) < 100
ORDER BY cnt DESC;

-- Tarefa 3: classificação do clima por hora (Bad = chuva ou tempestade)
SELECT
    ts,
    CASE
        WHEN description LIKE '%rain%' OR description LIKE '%storm%' THEN 'Bad'
        ELSE 'Good'
    END AS weather_conditions
FROM
    weather_records
WHERE ts >= '2017-11-05 00:00:00' AND ts <= '2017-11-05 23:59:59';

-- Tarefa 4: número de corridas por empresa em 15 e 16/11/2017
SELECT
    cabs.company_name,
    COUNT(trips.trip_id) AS trips_amount
FROM
    cabs
    INNER JOIN trips ON trips.cab_id = cabs.cab_id
WHERE
    CAST(trips.start_ts AS DATE) BETWEEN '2017-11-15' AND '2017-11-16'
GROUP BY company_name
ORDER BY trips_amount DESC;
