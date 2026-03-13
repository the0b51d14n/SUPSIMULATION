USE world;
START TRANSACTION;

INSERT INTO country
(Code, Name, Continent, Region, SurfaceArea, IndepYear,
 Population, LifeExpectancy, GNP, GNPOld, LocalName,
 GovernmentForm, HeadOfState, Capital, Code2)
VALUES
('BRN','Etat Breton-Normand','Europe',
 'Western Europe',60000,2026,
 0,79,50000,NULL,
 'Breizh-Normandie','Republic','President',
 (SELECT ID FROM city WHERE Name='Rennes'),
 'BN');

UPDATE city
SET CountryCode='BRN'
WHERE Name IN ('Rennes','Brest','Quimper','Lorient','Saint-Brieuc',
               'Caen','Rouen','Le Havre');

INSERT INTO countrylanguage
VALUES ('BRN','Breton','T',100.0);

UPDATE country
SET Population=(SELECT SUM(Population) FROM city WHERE CountryCode='BRN')
WHERE Code='BRN';

UPDATE country
SET Population=(SELECT SUM(Population) FROM city WHERE CountryCode='FRA')
WHERE Code='FRA';


INSERT INTO country
(Code, Name, Continent, Region, SurfaceArea, IndepYear,
 Population, LifeExpectancy, GNP, GNPOld, LocalName,
 GovernmentForm, HeadOfState, Capital, Code2)
VALUES
('VLO','Republique du Val de Loire','Europe',
 'Western Europe',40000,2026,
 0,80,30000,NULL,
 'Val de Loire','Republic','President',
 (SELECT ID FROM city WHERE Name='Tours'),
 'VL');

UPDATE city
SET CountryCode='VLO'
WHERE Name='Tours';

UPDATE country
SET Population=(SELECT SUM(Population) FROM city WHERE CountryCode='VLO')
WHERE Code='VLO';

UPDATE country
SET Population=(SELECT SUM(Population) FROM city WHERE CountryCode='FRA')
WHERE Code='FRA';


INSERT INTO country
(Code, Name, Continent, Region, SurfaceArea, IndepYear,
 Population, LifeExpectancy, GNP, GNPOld, LocalName,
 GovernmentForm, HeadOfState, Capital, Code2)
VALUES
('LYO','Cite-Etat de Lyon','Europe',
 'Western Europe',500,2026,
 0,81,20000,NULL,
 'Lyon','City-State','Governor',
 (SELECT ID FROM city WHERE Name='Lyon'),
 'LY');

INSERT INTO country
(Code, Name, Continent, Region, SurfaceArea, IndepYear,
 Population, LifeExpectancy, GNP, GNPOld, LocalName,
 GovernmentForm, HeadOfState, Capital, Code2)
VALUES
('CAE','Cite-Etat de Caen','Europe',
 'Western Europe',300,2026,
 0,80,10000,NULL,
 'Caen','City-State','Governor',
 (SELECT ID FROM city WHERE Name='Caen'),
 'CA');

INSERT INTO country
(Code, Name, Continent, Region, SurfaceArea, IndepYear,
 Population, LifeExpectancy, GNP, GNPOld, LocalName,
 GovernmentForm, HeadOfState, Capital, Code2)
VALUES
('LIL','Cite-Etat de Lille','Europe',
 'Western Europe',300,2026,
 0,80,15000,NULL,
 'Lille','City-State','Governor',
 (SELECT ID FROM city WHERE Name='Lille'),
 'LI');

UPDATE city SET CountryCode='LYO' WHERE Name='Lyon';
UPDATE city SET CountryCode='CAE' WHERE Name='Caen';
UPDATE city SET CountryCode='LIL' WHERE Name='Lille';

UPDATE country SET Population=(SELECT SUM(Population) FROM city WHERE CountryCode='LYO') WHERE Code='LYO';
UPDATE country SET Population=(SELECT SUM(Population) FROM city WHERE CountryCode='CAE') WHERE Code='CAE';
UPDATE country SET Population=(SELECT SUM(Population) FROM city WHERE CountryCode='LIL') WHERE Code='LIL';

UPDATE country
SET Population=(SELECT SUM(Population) FROM city WHERE CountryCode='FRA')
WHERE Code='FRA';


UPDATE city
SET CountryCode='LIE'
WHERE CountryCode='CHE';

UPDATE city
SET CountryCode='LIE'
WHERE CountryCode='ITA'
AND Name='Milano';

UPDATE country
SET Population=(SELECT SUM(Population) FROM city WHERE CountryCode='LIE')
WHERE Code='LIE';

UPDATE country
SET Population=(SELECT SUM(Population) FROM city WHERE CountryCode='ITA')
WHERE Code='ITA';

DELETE FROM countrylanguage
WHERE CountryCode='CHE';

DELETE FROM country
WHERE Code='CHE';


SELECT Code, Population
FROM country
WHERE Code IN ('FRA','BRN','VLO','LYO','CAE','LIL','LIE');

COMMIT;