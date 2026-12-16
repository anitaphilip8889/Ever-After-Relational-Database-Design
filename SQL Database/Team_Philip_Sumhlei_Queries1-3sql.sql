-- Query 1
-- This query returns all planners with experiencelevel of Intermediate or Expert
SELECT firstname  || ' : ' || lastname AS Name 
FROM Planner 
WHERE experiencelevel = 'Intermediate' OR experiencelevel = 'Expert'
ORDER BY 1;

-- Query 2
-- This query returns all venues whose city starts with a letter entered by the user
SELECT venuename AS "Venue", city AS "City"
FROM Venue
WHERE UPPER(city) LIKE UPPER('&Letter%')
ORDER BY city;

-- Query 3
-- This query returns wedding budgets between $15000 and $25000 
-- it fetches only the first 6 records
SELECT wedding_id AS "Wedding ID", theme AS "Theme", budget AS "Budget"
FROM Wedding
WHERE budget BETWEEN 15000 AND 25000
ORDER BY budget
FETCH FIRST 6 ROWS ONLY; 
