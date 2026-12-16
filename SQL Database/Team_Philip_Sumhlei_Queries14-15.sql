-- Query 14
-- This query combines the Wedding table and the Venue table and displays the 
-- wedding and venue ID, budget for the wedding, and the rental cost of the 
-- venue with no duplicate rows.

SELECT wedding_id AS "ID", budget As "Price", 'Budget for Wedding' AS "Status"
FROM wedding
UNION 
SELECT venue_id, rentalcost, 'Rental cost for venue' AS "Status"
FROM venue
ORDER BY 3,1;

-- Query 15
-- This query displays all the client IDs in the Wedding table that are not in 
-- the Planner table. Other words, all the weddings without planners.

SELECT client_id AS "Client ID"
FROM wedding
MINUS
SELECT client_id AS "Client ID"
FROM planner
ORDER BY 1;