-- Определить, какие автомобили из каждого класса имеют наименьшую среднюю позицию в гонках,
-- и вывести информацию о каждом таком автомобиле для данного класса, включая его класс,
-- среднюю позицию и количество гонок, в которых он участвовал. 
-- Также отсортировать результаты по средней позиции.
SELECT t.car_name, t.car_class, ROUND(t.average_position::numeric, 4) AS average_position, t.race_count
FROM (
    SELECT cl.class AS car_class, c.name AS car_name, AVG(res.position) AS average_position,
        COUNT(res.race) AS race_count,
        RANK() OVER (PARTITION BY cl.class ORDER BY AVG(res.position)) AS pos_rank
    FROM Results res JOIN Cars c ON res.car = c.name JOIN Classes cl ON c.class = cl.class
    GROUP BY cl.class, c.name
) t
WHERE t.pos_rank = 1
ORDER BY t.average_position;