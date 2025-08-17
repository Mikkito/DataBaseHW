-- Найти информацию о производителях и моделях различных типов транспортных средств
-- (автомобили, мотоциклы и велосипеды), которые соответствуют заданным критериям.

SELECT v.maker, v.model, c.horsepower, c.engine_capacity, 'Car' AS vehicle_type FROM Car c
JOIN Vehicle v ON c.model = v.model
WHERE c.horsepower > 150 AND c.engine_capacity < 3.0 AND c.price < 35000
UNION ALL

SELECT v.maker, v.model, m.horsepower, m.engine_capacity, 'Motorcycle' AS vehicle_type 
FROM Motorcycle m JOIN Vehicle v ON m.model = v.model
WHERE m.horsepower > 150 AND m.engine_capacity < 1.5 AND m.price < 20000 AND m.type = 'Sport'
UNION ALL

SELECT v.maker, v.model, NULL AS horsepower, NULL AS engine_capacity, 'Bicycle' AS vehicle_type
FROM Bicycle b JOIN Vehicle v ON b.model = v.model
WHERE b.gear_count > 18 AND b.price < 4000
ORDER BY horsepower DESC NULLS LAST;