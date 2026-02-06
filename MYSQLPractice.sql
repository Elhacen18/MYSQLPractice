SELECT * FROM country;
SELECT * FROM city; 
SELECT * from countrylanguage;
USE sakila;
-- 1. Show all countries located in **Africa**.
SELECT name As countryName,continent FROM country WHERE continent ="Africa"; 

-- 2. List all cities that belong to **Japan**.
SELECT cty.name, ctr.name FROM country as Ctr JOIN city as cty on  Ctr.code = cty.countryCode WHERE Ctr.name ="Japan";

-- 3. Find countries with a population greater than **100 million**.
 
 SELECT name, population FROM country WHERE population > 100000000 ;

-- 4. Display all cities with population less than **50,000**.

SELECT name, population FROM City WHERE Population < 50000;

-- 5. Show all languages spoken in **Germany**.
SELECT country.name, countrylanguage.Language FROM country 
JOIN countrylanguage on countrylanguage.CountryCode=country.Code 
WHERE country.name ="Germany";



-- --6. Show the total population for each continent. 
SELECT continent,sum(population) FROM country GROUP BY continent; 

-- 7. Find how many countries are in each continent.
SELECT continent, count(*) As countries FROM country GROUP BY continent; 
-- 8. Display the average life expectancy per continent.
SELECT continent, avg(LifeExpectancy) FROM country GROUP BY continent;  


-- 9. List continents where the total population exceeds 500 million

-- Note to myself:
-- The following query is incorrect because WHERE cannot be used
-- to filter results produced by aggregate functions.

-- Rules to remember:
-- 1. WHERE filters individual rows (before grouping).
-- 2. HAVING filters grouped results (after aggregation).
-- 3. Use HAVING when filtering by SUM, AVG, COUNT, etc.

-- Incorrect:
SELECT continent, SUM(population) AS total
FROM country
WHERE total > 500000000  -- Big NO ! 
GROUP BY continent;

-- Correct:
SELECT continent, SUM(population) AS total
FROM country
GROUP BY continent
HAVING total > 500000000;

-- 10. Show how many languages are spoken in each country.

SELECT country.name, COUNT(countrylanguage.Language) AS NumberOfLanguage FROM country 
JOIN countrylanguage on countrylanguage.CountryCode=country.Code 
GROUP BY country.name ;

-- 11. Show each city along with its country name.
-- concept:joining two tables
SELECT city.name, country.name FROM Country 
JOIN city ON city.CountryCode = country.code;

-- 12. Display all cities in **Europe** with population over **1 million**.
-- review this later
SELECT country.name, city.name, city.population AS poplutation FROM Country 
JOIN city ON city.CountryCode = country.code WHERE country.continent="Europe" AND city.population > 1000000 ;


-- 13. Show each country and its official language(s).
SELECT country.name, countrylanguage.Language AS OfficialLanguage FROM country 
JOIN countrylanguage on countrylanguage.CountryCode=country.Code 
WHERE countrylanguage.IsOfficial = "T" ;

-- 14. Find the number of cities in each country.
SELECT country.name, count(city.name) AS NumberOfCities FROM Country 
JOIN city ON city.CountryCode = country.code  GROUP BY country.name;

-- 15. List countries that do **not** have an official language.
-- Review this.
SELECT country.name AS countryName FROM country 
JOIN countrylanguage on countrylanguage.CountryCode=country.Code 
WHERE  country.code NOT IN ( SELECT countrylanguage.CountryCode FROM countrylanguage WHERE countrylanguage.IsOfficial ="T") ;

-- 16. Show the 10 most populated cities along with their country.
SELECT city.name CityName, country.name AS CountryName, city.population AS CityPopulation FROM Country 
JOIN city ON city.CountryCode = country.code ORDER BY city.population DESC limit 10;

-- 17. List countries where **English** is spoken but not official.

SELECT country.name AS countryName,countrylanguage.Language,countrylanguage.IsOfficial FROM country 
JOIN countrylanguage on countrylanguage.CountryCode=country.Code 
WHERE  country.code  IN
( SELECT countrylanguage.CountryCode FROM 
countrylanguage WHERE countrylanguage.Language="English" AND countrylanguage.IsOfficial="F") ;

 -- or 
SELECT country.name AS countryName,countrylanguage.Language,countrylanguage.IsOfficial FROM country 
JOIN countrylanguage on countrylanguage.CountryCode=country.Code 
WHERE countrylanguage.Language="English" AND countrylanguage.IsOfficial="F";

-- 18. Find countries that have more than **5 languages**.
-- https://stackoverflow.com/questions/74652959/does-using-having-in-sql-here-compute-an-aggregate-function-a-second-time
-- Comments:
/* 
Very important to remember: https://dbschema.com/blog/tutorials/sql-having-clause/?srsltid=AfmBOooKKDTBM_F72QWvujEKncJTlYrfwl_zvRE0npLRXxRPA4nZzljk

Can I use HAVING without any aggregate functions?

Technically, yes, some databases might allow this, but it's not standard practice. The purpose of HAVING is to filter aggregated results, so using it without aggregations can be confusing and misrepresents its intent.

*/
SELECT country.name AS countryName,count(countrylanguage.Language) AS NumbOfLang FROM country 
JOIN countrylanguage on countrylanguage.CountryCode=country.Code GROUP BY countryName HAVING NumbOfLang>5 ;

SELECT country.name AS countryName,count(countrylanguage.Language) AS NumbOfLang FROM country 
JOIN countrylanguage on countrylanguage.CountryCode=country.Code 
GROUP BY countryName HAVING COUNT(countrylanguage.Language)>5 ;





