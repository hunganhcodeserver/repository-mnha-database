SELECT custId, contactName
FROM Customer AS C
WHERE NOT EXISTS (
    SELECT 1
    FROM SalesOrder AS SO
    WHERE SO.custId = C.custId
);