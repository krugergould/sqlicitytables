-- Module 3 activity: UPDATE, then ALTER TABLE ... ADD and DROP a column.
--
-- Reconstructed from the three phpMyAdmin dumps in this repo and the steps
-- listed in mod3_worddoc.docx (the original queries were run in phpMyAdmin).
-- Run it after importing mod3_city1.sql into a MySQL or MariaDB database:
--
--   mysql -u root -p -e "CREATE DATABASE dummy_tests"
--   mysql -u root -p dummy_tests < mod3_city1.sql
--   mysql -u root -p dummy_tests < sample/module3_activity.sql

-- 1. Set the city to 'NY' for every record (the state of mod3_city1.sql).
UPDATE `mytable` SET `city` = 'NY';

SELECT `city`, COUNT(*) AS `rows` FROM `mytable` GROUP BY `city`;

-- 2. Add a column with a suitable data type (the state of mod3_altertable.sql).
ALTER TABLE `mytable` ADD COLUMN `DateOfBirth` DATE DEFAULT NULL;

SELECT `id`, `name`, `city`, `DateOfBirth` FROM `mytable` LIMIT 5;

-- 3. Drop the column again (the state of mod3_droptable.sql).
ALTER TABLE `mytable` DROP COLUMN `DateOfBirth`;

SELECT `id`, `name`, `company`, `city` FROM `mytable` LIMIT 5;
