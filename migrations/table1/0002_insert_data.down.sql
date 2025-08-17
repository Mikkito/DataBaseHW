-- Очистка таблиц с данными
DELETE FROM Bicycle WHERE model IN ('Domane', 'Defy', 'Stumpjumper');
DELETE FROM Motorcycle WHERE model IN ('YZF-R1', 'Sportster', 'Ninja');
DELETE FROM Car WHERE model IN ('Camry', 'Civic', 'Mustang');
DELETE FROM Vehicle WHERE model IN ('Camry', 'Civic', 'Mustang', 'YZF-R1', 'Sportster', 'Ninja', 'Domane', 'Defy', 'Stumpjumper');