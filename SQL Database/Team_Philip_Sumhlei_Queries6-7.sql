-- Query 6
-- This Query shows the wedding date of May 14, 2026 in a Prettier format
SELECT wedding_id AS "Wedding ID",theme AS "Wedding Theme", TO_CHAR(weddingdate, 'fmddth "day of" Month, YYYY') AS "Weding Day!"
FROM wedding
WHERE weddingdate = TO_DATE('May 14, 2026', 'Month DD, YYYY') 
ORDER BY 3;

-- Query 7
-- This Query shows each planners experiance level in years instead of  beginner, intermediate, and expert
SELECT DISTINCT(firstname || ' ' || lastname) AS "Planner Name", 
    (CASE experiencelevel WHEN 'Expert' THEN TO_CHAR('8+ Years')
    WHEN 'Intermediate' THEN TO_CHAR('5-7 Years')
    WHEN 'Beginner' THEN TO_CHAR('2-4 Years')
    END) AS "Experience in Years"
FROM Planner
ORDER BY 1;
