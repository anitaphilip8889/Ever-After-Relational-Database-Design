-- Query 1
-- 
SELECT w.wedding_id AS "Wedding ID",w.weddingdate AS "Date of Wedding", v.venuename AS "Venue Name"
FROM wedding w INNER JOIN venue v using (venue_id)
ORDER BY 1;

-- Query 2
--
SELECT v.vendorname AS "Vendor Name", v.vendor_id AS "Vendor ID", vb.servicedate AS "Date of Service"
FROM   vendor v FULL OUTER JOIN vendorbooking vb
ON   (v.vendor_id = vb.vendor_id) ;
