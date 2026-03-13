USE world;
START TRANSACTION;

INSERT INTO country
(Code, Name, Continent, Region, SurfaceArea, IndepYear,
 Population, LifeExpectancy, GNP, GNPOld, LocalName,
 GovernmentForm, HeadOfState, Capital, Code2)
VALUES
('GKO','La Grande Coree','Asia',
 'Eastern Asia',10000000,2026,
 0,78,1500000,NULL,
 'Grande Coree','Empire','Supreme Leader',
 (SELECT ID FROM city WHERE Name='Seoul'),
 'GK');

UPDATE city
SET CountryCode='GKO'
WHERE CountryCode IN ('PRK','KOR','CHN','JPN');

UPDATE country
SET Population=(
    SELECT SUM(Population)
    FROM city
    WHERE CountryCode='GKO'
)
WHERE Code='GKO';

DELETE FROM countrylanguage
WHERE CountryCode IN ('PRK','KOR','CHN','JPN');

DELETE FROM country
WHERE Code IN ('PRK','KOR','CHN','JPN');

SELECT Code, Population
FROM country
WHERE Code='GKO';

SELECT COUNT(*) AS anciens_pays_supprimes
FROM country
WHERE Code IN ('PRK','KOR','CHN','JPN');

COMMIT;