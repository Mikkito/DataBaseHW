WITH hotel_category AS (
    -- категория отеля по средней цене номера
    SELECT h.ID_hotel, h.name AS hotel_name,
        CASE
            WHEN AVG(r.price) < 175 THEN 'Дешевый'
            WHEN AVG(r.price) BETWEEN 175 AND 300 THEN 'Средний'
            ELSE 'Дорогой'
        END AS category
    FROM Hotel h JOIN Room r ON h.ID_hotel = r.ID_hotel GROUP BY h.ID_hotel, h.name
),
customer_visits AS (
    -- все отели, которые посетил клиент, с категорией
    SELECT c.ID_customer, c.name AS customer_name, hc.category, h.name AS hotel_name
    FROM Customer c
    JOIN Booking b ON c.ID_customer = b.ID_customer JOIN Room r ON b.ID_room = r.ID_room
    JOIN Hotel h ON r.ID_hotel = h.ID_hotel JOIN hotel_category hc ON h.ID_hotel = hc.ID_hotel
),
preferred_type AS (
    -- предпочтительный тип отеля для каждого клиента
    SELECT ID_customer, customer_name,
        MAX(
            CASE
                WHEN category = 'Дорогой' THEN 3
                WHEN category = 'Средний' THEN 2
                ELSE 1
            END
        ) AS pref_rank
    FROM customer_visits
    GROUP BY ID_customer, customer_name
)
SELECT pt.ID_customer, pt.customer_name AS name,
    CASE pt.pref_rank
        WHEN 3 THEN 'Дорогой'
        WHEN 2 THEN 'Средний'
        ELSE 'Дешевый'
    END AS preferred_hotel_type,
    STRING_AGG(DISTINCT cv.hotel_name, ', ') AS visited_hotels
FROM preferred_type pt
JOIN customer_visits cv ON pt.ID_customer = cv.ID_customer
GROUP BY pt.ID_customer, pt.customer_name, pt.pref_rank
ORDER BY pref_rank ASC;