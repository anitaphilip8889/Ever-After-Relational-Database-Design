-- Query 8
-- This query groups by the planner's experience level and counts each occurrence
-- of experience level.
SELECT experiencelevel AS "Experience Level", COUNT(*) AS "Total Count"
FROM planner
GROUP BY experiencelevel
ORDER BY experiencelevel;

-- Query 9 
-- This query groups by the wedding service date and displays the average cost of 
-- vendors below $3,500.
SELECT servicedate AS "Service Date", AVG(cost) AS "Average Cost"
FROM vendorbooking
GROUP BY servicedate
HAVING AVG(cost) < 3500
ORDER BY AVG(cost);
