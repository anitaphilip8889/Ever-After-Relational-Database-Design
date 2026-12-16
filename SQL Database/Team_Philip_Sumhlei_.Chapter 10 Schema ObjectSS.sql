CREATE OR REPLACE VIEW venue_details AS
SELECT 
    venuename,
    capacity,
    state,
    COUNT(venuename) AS venue_count,
    AVG(rentalcost) AS avg_rental_cost
FROM venue
GROUP BY venuename, state,capacity
HAVING AVG(rentalcost) > 3000;

SELECT venuename || ' has capacity ' || capacity AS "Venues with capacity greater then 200"
FROM venue_details
WHERE capacity > 200
ORDER BY capacity;

--index
CREATE INDEX venue_name_idx
ON venue (venuename);

