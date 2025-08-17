WITH customer_stats AS (
    SELECT c.ID_customer, c.name, COUNT(b.ID_booking) AS total_bookings,
        COUNT(DISTINCT r.ID_hotel) AS unique_hotels, SUM(r.price) AS total_spent
    FROM Customer c
    JOIN Booking b ON c.ID_customer = b.ID_customer JOIN Room r ON b.ID_room = r.ID_room
    GROUP BY c.ID_customer, c.name
)
SELECT ID_customer, name, total_bookings, total_spent, unique_hotels FROM customer_stats
WHERE total_bookings > 2 AND unique_hotels > 1 AND total_spent > 500
ORDER BY total_spent ASC;