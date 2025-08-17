-- Определить классы автомобилей, которые имеют наименьшую среднюю позицию в гонках,
-- и вывести информацию о каждом автомобиле из этих классов, включая его имя, среднюю позицию,
-- количество гонок, в которых он участвовал, страну производства класса автомобиля,
-- а также общее количество гонок, в которых участвовали автомобили этих классов.
-- Если несколько классов имеют одинаковую среднюю позицию, выбрать все из них.
WITH car_stats AS (
    SELECT  c.name AS car_name, cl.class AS car_class, cl.country AS car_country,
        ROUND(AVG(res.position), 4) AS average_position, COUNT(res.race) AS race_count
    FROM Results res JOIN Cars c ON res.car = c.name JOIN Classes cl ON c.class = cl.class
    GROUP BY c.name, cl.class, cl.country
),
class_stats AS (
    SELECT cl.class, AVG(res.position) AS class_avg_position, COUNT(res.race) AS class_race_count
    FROM Results res JOIN Cars c ON res.car = c.name JOIN Classes cl ON c.class = cl.class
    GROUP BY cl.class
),
min_class AS (
    SELECT class, class_avg_position, class_race_count 
    FROM class_stats WHERE class_avg_position = (SELECT MIN(class_avg_position) FROM class_stats)
)
SELECT cs.car_name, cs.car_class, cs.average_position, cs.race_count, cs.car_country, 
    m.class_race_count AS total_races
FROM car_stats cs JOIN min_class m ON cs.car_class = m.class
ORDER BY cs.car_class, cs.car_name;