USE world;
START TRANSACTION;

UPDATE city
SET CountryCode = 'CAN'
WHERE CountryCode = 'USA'
AND Name IN ('Detroit','Milwaukee','Chicago','Anchorage','Seattle');

UPDATE country
SET Population = (
    SELECT SUM(Population)
    FROM city
    WHERE CountryCode = 'USA'
)
WHERE Code = 'USA';

UPDATE country
SET Population = (
    SELECT SUM(Population)
    FROM city
    WHERE CountryCode = 'CAN'
)
WHERE Code = 'CAN';

INSERT INTO country
(Code, Name, Continent, Region, SurfaceArea, IndepYear,
 Population, LifeExpectancy, GNP, GNPOld, LocalName,
 GovernmentForm, HeadOfState, Capital, Code2)
VALUES
('QON','Etat Quebec-Ontario','North America',
 'North America',1500000,2026,
 0,80,100000,NULL,
 'Quebec-Ontario','Republic','President',
 (SELECT ID FROM city WHERE Name='Montréal'),
 'QO');

UPDATE city
SET CountryCode = 'QON'
WHERE CountryCode = 'CAN'
AND District IN ('Quebec','Ontario');

UPDATE country
SET Population = (
    SELECT SUM(Population)
    FROM city
    WHERE CountryCode = 'QON'
)
WHERE Code = 'QON';

UPDATE country
SET Population = (
    SELECT SUM(Population)
    FROM city
    WHERE CountryCode = 'CAN'
)
WHERE Code = 'CAN';

UPDATE city
SET CountryCode = 'USA'
WHERE CountryCode IN ('MEX','CUB','VEN','COL');

UPDATE country
SET Population = (
    SELECT SUM(Population)
    FROM city
    WHERE CountryCode = 'USA'
)
WHERE Code = 'USA';

DELETE FROM countrylanguage
WHERE CountryCode IN ('MEX','CUB','VEN','COL');

DELETE FROM country
WHERE Code IN ('MEX','CUB','VEN','COL');

INSERT INTO country
(Code, Name, Continent, Region, SurfaceArea, IndepYear,
 Population, LifeExpectancy, GNP, GNPOld, LocalName,
 GovernmentForm, HeadOfState, Capital, Code2)
VALUES
('NSU','Nouveaux Etats-Unis d Amerique','South America',
 'South America',8000000,2026,
 0,75,700000,NULL,
 'NSU','Federal Republic','President',
 (SELECT ID FROM city WHERE Name='Buenos Aires'),
 'NU');

UPDATE city
SET CountryCode = 'NSU'
WHERE CountryCode IN ('ARG','BOL','CHL','ECU','PER','PRY','URY');

UPDATE country
SET Population = (
    SELECT SUM(Population)
    FROM city
    WHERE CountryCode = 'NSU'
)
WHERE Code = 'NSU';

DELETE FROM countrylanguage
WHERE CountryCode IN ('ARG','BOL','CHL','ECU','PER','PRY','URY');

DELETE FROM country
WHERE Code IN ('ARG','BOL','CHL','ECU','PER','PRY','URY');

SELECT Code, Population
FROM country
WHERE Code IN ('USA','CAN','QON','NSU');

SELECT COUNT(*) AS pays_supprimes_nord
FROM country
WHERE Code IN ('MEX','CUB','VEN','COL');

SELECT COUNT(*) AS pays_supprimes_sud
FROM country
WHERE Code IN ('ARG','BOL','CHL','ECU','PER','PRY','URY');

COMMIT;


SELECT Code, Name, SurfaceArea, IndepYear
FROM country
WHERE Code IN ('QON','NSU');