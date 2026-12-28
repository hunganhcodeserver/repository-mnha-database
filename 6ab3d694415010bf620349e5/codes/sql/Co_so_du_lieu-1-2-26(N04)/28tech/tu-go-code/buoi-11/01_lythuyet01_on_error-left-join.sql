SELECT *
FROM salesperson s
LEFT JOIN orders o ON s.sales_id = o.sales_id
WHERE o.region = 'North';