-- Query 4
-- This query displays first 3 letters of venue name and shows the rental cost
SELECT SUBSTR(venuename,1,3) AS "Venue Name", LPAD(rentalcost,10,'*') AS "Rental Cost"
FROM venue
ORDER BY 1;

-- Query 5
-- This query displays the wedding date and months until the wedding rounded to the closest number with the wedding theme 
SELECT weddingdate AS "Wedding Date",ROUND(MONTHS_BETWEEN(weddingdate,SYSDATE)) AS "Months until Wedding!", theme AS "Wedding Theme"
FROM wedding
ORDER BY weddingdate;
