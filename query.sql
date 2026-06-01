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
SELECT brand,model,color,year,condition,sold FROM cars
WHERE (brand IN ('Ferrari','Ford','Chevrolet')
OR color LIKE '%green%')
AND condition > 0
AND sold IS false;