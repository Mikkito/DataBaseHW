-- Определить автомобиль, который имеет наименьшую среднюю позицию в гонках среди всех автомобилей,
-- и вывести информацию об этом автомобиле, включая его класс, среднюю позицию, количество гонок,
-- в которых он участвовал, и страну производства класса автомобиля.
-- Если несколько автомобилей имеют одинаковую наименьшую среднюю позицию,
-- выбрать один из них по алфавиту (по имени автомобиля).
SELECT c.name AS car_name, cl.class AS car_class, ROUND(stats.avg_position, 4) AS average_position, 
    stats.race_count, cl.country AS car_country
FROM (
    SELECT res.car, AVG(res.position) AS avg_position, COUNT(res.race) AS race_count
    FROM Results res GROUP BY res.car
) stats
JOIN Cars c ON stats.car = c.name JOIN Classes cl ON c.class = cl.class
ORDER BY stats.avg_position ASC, c.name ASC LIMIT 1;