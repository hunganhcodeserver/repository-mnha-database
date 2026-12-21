USE sqlzoo_route_stops;

SELECT num, company,
       GROUP_CONCAT(name ORDER BY pos SEPARATOR ' -> ') AS stops
FROM route AS r
JOIN stops AS s ON r.stop = s.id
GROUP BY num, company;