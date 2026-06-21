SELECT
    r.year,
    r.round,
    r.name AS race_name,
    d.forename|| ' ' || d.surname AS driver_name,
    d.code,
    c.name as constructor_name,
    q.position AS qualifying_position,
    q.q1,
    q.q2,
    q.q3
FROM qualifying q
JOIN races r
    ON q.raceId = r.raceId
JOIN drivers d
    ON q.driverId = d.driverId
JOIN constructors c
    ON q.constructorId = c.constructorId
WHERE r.year >= 2007
ORDER BY r.year, r.round, q.position;

