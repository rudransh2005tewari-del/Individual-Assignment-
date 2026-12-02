-- DAM | Hotel Booking and Room Rate Analysis
-- Rudransh Tewari | 26PGDM027
-- Open Hotel_Bookings.sqlite first. Run one SELECT at a time.
-- ADR = average daily rate; currency not specified in supplied data.

-- Q01 | Retrieve booking records
SELECT * 
FROM bookings 
ORDER BY booking_id 
LIMIT 10;

-- Q02 | Identify highest room rates
SELECT booking_id, adr 
FROM bookings 
ORDER BY adr DESC 
LIMIT 10;

-- Q03 | Identify early high-rate bookings
SELECT * 
FROM bookings 
WHERE lead_time>90 AND adr>150 
LIMIT 10;

-- Q04 | Filter selected customer groups
SELECT * 
FROM bookings 
WHERE customer_type IN ('Transient', 'Contract') OR lead_time=0 
LIMIT 10;

-- Q05 | Identify bookings within a rate range
SELECT * 
FROM bookings 
WHERE adr BETWEEN 80 AND 120 
LIMIT 10;

-- Q06 | Identify transient customer patterns
SELECT * 
FROM bookings 
WHERE customer_type LIKE 'Transient%' 
LIMIT 10;

-- Q07 | Count missing country values
SELECT COUNT(*) AS missing_country 
FROM bookings 
WHERE country IS NULL;

-- Q08 | Summarise bookings by country
SELECT COALESCE(country, 'Unknown') AS country, COUNT(*) AS n 
FROM bookings 
GROUP BY 1 
ORDER BY n DESC 
LIMIT 10;

-- Q09 | Calculate booking volume and total lead days
SELECT COUNT(*) AS bookings, SUM(lead_time) AS total_lead_days 
FROM bookings;

-- Q10 | Summarise average daily rates
SELECT ROUND(AVG(adr), 2) AS avg_rate, MIN(adr) AS min_rate, MAX(adr) AS max_rate 
FROM bookings;

-- Q11 | Compare customer types
SELECT customer_type, COUNT(*) AS n, ROUND(AVG(adr), 2) AS avg_rate 
FROM bookings 
GROUP BY customer_type;

-- Q12 | Compare large market segments
SELECT market_segment, COUNT(*) AS n, ROUND(AVG(adr), 2) AS avg_rate 
FROM bookings 
GROUP BY market_segment 
HAVING COUNT(*)>1000;

-- Q13 | Classify bookings by rate band
SELECT CASE WHEN adr<80 THEN 'Low' WHEN adr<=150 THEN 'Middle' ELSE 'High' END AS band, COUNT(*) AS n 
FROM bookings 
GROUP BY 1;

-- Q14 | Compare rates across hotel types
SELECT h.hotel, COUNT(*) AS n, ROUND(AVG(b.adr), 2) AS avg_rate 
FROM bookings b 
INNER JOIN hotels h ON b.hotel_id=h.hotel_id 
GROUP BY h.hotel;

-- Q15 | Check booking coverage across hotels
SELECT h.hotel, COUNT(b.booking_id) AS n 
FROM hotels h 
LEFT JOIN bookings b ON h.hotel_id=b.hotel_id 
GROUP BY h.hotel;


-- Q16 | List unique customer types
SELECT DISTINCT customer_type FROM bookings ORDER BY customer_type;

-- Q17 | Show bookings outside selected rate bands
SELECT booking_id, adr FROM bookings WHERE adr NOT BETWEEN 80 AND 120 LIMIT 10;

-- Q18 | Show bookings excluding contract customers
SELECT booking_id, customer_type, adr FROM bookings WHERE customer_type NOT IN ('Contract') LIMIT 10;

-- Q19 | Compare average room rates across all market segments
SELECT market_segment, COUNT(*) AS bookings, ROUND(AVG(adr), 2) AS avg_rate
FROM bookings GROUP BY market_segment ORDER BY avg_rate DESC;
