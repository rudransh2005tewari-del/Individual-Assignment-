-- Check hotels loaded
SELECT COUNT(*) AS hotels_loaded FROM hotels;

-- Check bookings loaded
SELECT COUNT(*) AS bookings_loaded FROM bookings;

-- Q01. Display all hotel booking records
SELECT * FROM bookings;

-- Q02. Display booking ID, lead time and room rate
SELECT booking_id, lead_time, adr
FROM bookings;

-- Q03. Identify different arrival months
SELECT DISTINCT arrival_month
FROM bookings;

-- Q04. Identify customer and market segment combinations
SELECT DISTINCT customer_type, market_segment
FROM bookings;

-- Q05. Rename the room rate column
SELECT booking_id, adr AS "Room Rate"
FROM bookings;

-- Q06. Show bookings at City Hotel
SELECT * FROM bookings
WHERE hotel_id = 1;

-- Q07. Show room rates of 150 or more
SELECT booking_id, hotel_id, adr
FROM bookings
WHERE adr >= 150;

-- Q08. Show bookings that were not cancelled
SELECT booking_id, hotel_id, adr
FROM bookings
WHERE is_canceled = 0;

-- Q09. Show City Hotel bookings with rates above 100
SELECT booking_id, hotel_id, adr
FROM bookings
WHERE hotel_id = 1 AND adr > 100;

-- Q10. Show bookings during July or August
SELECT booking_id, arrival_month, adr
FROM bookings
WHERE arrival_month = 'July'
OR arrival_month = 'August';

-- Q11. Show non-transient customers with room rates below 100
SELECT booking_id, customer_type, adr
FROM bookings
WHERE NOT customer_type = 'Transient'
AND adr < 100;

-- Q12. Show bookings made between 30 and 90 days in advance
SELECT booking_id, lead_time, adr
FROM bookings
WHERE lead_time BETWEEN 30 AND 90;

-- Q13. Show bookings from selected market segments
SELECT booking_id, market_segment, adr
FROM bookings
WHERE market_segment IN
('Online TA', 'Offline TA/TO', 'Direct');

-- Q14. Show bookings outside July and August
SELECT booking_id, arrival_month, adr
FROM bookings
WHERE arrival_month NOT IN ('July', 'August');

-- Q15. Count bookings with at least five weekday nights
SELECT COUNT(*) AS long_stay_bookings
FROM bookings
WHERE week_nights >= 5;