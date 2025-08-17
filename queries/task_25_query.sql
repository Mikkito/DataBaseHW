-- Определить, какие классы автомобилей имеют наибольшее количество автомобилей с низкой средней
-- позицией (больше 3.0) и вывести информацию о каждом автомобиле из этих классов, включая его имя,
-- класс, среднюю позицию, количество гонок, в которых он участвовал, страну производства класса
-- автомобиля, а также общее количество гонок для каждого класса.
-- Отсортировать результаты по количеству автомобилей с низкой средней позицией.
WITH car_stats AS (
    SELECT c.name AS car_name, cl.class AS car_class, cl.country AS car_country,
        ROUND(AVG(res.position), 4) AS average_position, 
        COUNT(res.race) AS race_count
    FROM Results res 
    JOIN Cars c ON res.car = c.name JOIN Classes cl ON c.class = cl.class
    GROUP BY c.name, cl.class, cl.country
),
class_stats AS (
    SELECT cs.car_class, COUNT(*) FILTER (WHERE cs.average_position >= 3.0) AS low_position_count,
        SUM(cs.race_count) AS total_races
    FROM car_stats cs GROUP BY cs.car_class
    HAVING COUNT(*) FILTER (WHERE cs.average_position >= 3.0) > 0
)
SELECT cs.car_name, cs.car_class, cs.average_position, cs.race_count, cs.car_country,
    cls.total_races, cls.low_position_count
FROM car_stats cs JOIN class_stats cls ON cs.car_class = cls.car_class
WHERE cs.average_position > 3.0 
ORDER BY cls.low_position_count DESC, cs.average_position ASC, cs.car_name ASC;
