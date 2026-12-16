-- Query 12
-- This query displays the wedding date, budget, and theme using a single row
-- subquery. 

SELECT weddingdate AS "Wedding Date", budget AS "Budget", theme AS "Theme"
FROM   wedding
WHERE  wedding_id =
               (SELECT wedding_id
                FROM   wedding
                WHERE  venue_id = 4)
ORDER BY 1;

-- Query 13
-- This query displays the service date and the average cost using a correlated
-- subquery. 

SELECT servicedate, cost
FROM vendorbooking a
WHERE cost IN (SELECT AVG(cost)
          FROM vendorbooking b
          WHERE a.wedding_id = b.wedding_id)
ORDER BY 2;