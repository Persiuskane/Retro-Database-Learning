-- Select All
-- SELECT * FROM cars; 

-- Select Rows
-- SELECT brand,model,color,price FROM cars; 

-- Filter Through Rows
-- SELECT brand,model,color,price FROM cars 
-- WHERE color='black';

-- Numerical Filters
-- SELECT brand,model,price FROM cars
-- WHERE condition <= 2;

-- Not Equal - Exact Matches
-- SELECT brand,model,price,year FROM cars
-- WHERE year != 1965;

-- SELECT brand,model,price,year FROM cars
-- WHERE year <> 1965;

-- Partial Matches
-- % - Matches any Number of characters
-- _ - One Character (Can be any Character)

-- SELECT brand,model,color FROM cars
-- WHERE color LIKE '%yellow%';

-- SELECT brand,model,color FROM cars
-- WHERE color NOT LIKE '%yellow%';

-- SELECT brand,model,price FROM cars
-- WHERE model LIKE 'DB_';

-- Combine Conditions
-- SELECT brand,model,color,year FROM cars
-- WHERE color NOT LIKE '%green%'
-- AND model like 'DB_';

-- Between
-- SELECT brand,model,year FROM cars
-- WHERE year BETWEEN 1965 AND 1978;

-- Or
-- SELECT brand,model,color,year FROM cars
-- WHERE (year BETWEEN 1965 AND 1970
-- AND model LIKE '%Corvette%')
-- OR color LIKE '%yellow%';

-- Boolean use the is clause
-- SELECT brand,model,color,year,condition,sold FROM cars
-- WHERE (brand IN ('Ferrari','Ford','Chevrolet')
-- OR color LIKE '%green%')
-- AND condition > 0
-- AND sold IS false;

-- Chalange 01
-- SELECT brand,model,color,price FROM cars
-- WHERE color LIKE '%red%' 
-- AND brand != 'Ferrari'
-- AND sold IS false;

-- Chalange 02
-- SELECT brand,model,color,price FROM cars
-- WHERE color NOT IN ('red','blue','white')
-- AND brand NOT IN ('Bentley','Aston Martin','Jaguar')
-- AND sold is false;

-- Chalange 03
-- SELECT brand,model,year,sold FROM cars
-- WHERE((brand = 'Dodge' 
-- AND year BETWEEN 1960 AND 1969)
-- OR (brand IN ('Ford','Triumph') 
-- AND year BETWEEN 1970 AND 1979))
-- AND sold IS FALSE;

-- ORDER BY (ASC IS Default)
-- SELECT brand,model,price,condition,year FROM cars
-- WHERE year BETWEEN 1960 AND 1990
-- AND condition != 5
-- ORDER BY condition DESC,price ASC;

-- LIMIT
-- SELECT brand,model,color,year FROM cars
-- ORDER BY price DESC
-- LIMIT 1;

-- Aggregations (COUNT AND SUM)
-- SELECT COUNT(*) AS Sold_Cars,SUM(price) AS Total_Earnings FROM cars
-- WHERE sold IS TRUE;

-- Aggregations (MAX, MIN, AVG)
-- SELECT 
--     MAX(price) AS Most_Expensive, 
--     MIN(price) AS Least_Expensive,
--     AVG(price) AS Avg_Expensive 
-- FROM cars
-- WHERE sold IS TRUE;

-- GROUP BY
-- SELECT
--     condition,
--     COUNT(condition)
-- FROM cars
-- GROUP BY condition;

-- Chalange 04 (can use ROUND or FLOOR)
-- SELECT 
--     brand,
--     COUNT(brand),
--     ROUND(AVG(price)) AS AVG
-- FROM cars
-- WHERE sold is FALSE
-- GROUP BY brand
-- ORDER BY COUNT(brand)

-- HAVING
-- SELECT 
--     brand,
--     COUNT(brand),
--     ROUND(AVG(price)) AS AVG
-- FROM cars
-- WHERE sold is FALSE
-- GROUP BY brand
-- HAVING COUNT(brand)>1
-- ORDER BY COUNT(brand);

-- Chalange 05
-- SELECT
--     year,
--     COUNT(year) AS Car_Count,
--     MAX(price),
--     MIN(price)
-- FROM cars
-- WHERE sold IS FALSE
-- GROUP BY year
-- HAVING COUNT(year) > 1
-- ORDER BY Car_Count;

-- Chalanges 06
-- SELECT brand,model,year FROM cars
-- ORDER BY year
-- LIMIT 5;

-- Chalange 07
-- SELECT color,COUNT(color) AS Color_count FROM cars
-- WHERE sold IS FALSE
-- GROUP BY color
-- ORDER BY Color_count DESC
-- LIMIT 5

-- INSERT Reacords
-- INSERT INTO cars(
--     brand, model, year, price, color, condition, sold
-- )VALUES(
--     'Ford','Escort RS2000',1978,39000,'blue',4,false
-- ),(
--     'Ferrari', 'F355', 1997, 150000, 'green', 5, false
-- );

-- UPDATE Records
-- UPDATE cars SET
--     sold = TRUE
-- WHERE brand = 'Bentley'
-- AND model = 'T2'

-- DELETE
DELETE FROM cars
WHERE condition = 0