/* 1. */
SELECT MAX(KoefPlaca)
FROM radnik

/* 2. */
SELECT MIN(ocjena)
FROM ocjene
WHERE jmbagStudent = "0128055514"


/* 3. */
SELECT MAX(datumPolaganja)
FROM ocjene
WHERE ocjena = 5


/* 4. */
SELECT * FROM klijent

SELECT UPPER(imeKlijent), UPPER(prezimeKlijent)
FROM klijent
WHERE imeKlijent="Ivan"


/* 5. */
SELECT * FROM radnik

SELECT CONCAT(LEFT(imeRadnik, 1), '.',LEFT(prezimeRadnik,1),'.')
FROM radnik
WHERE imeRadnik="Tin"


/* 6. */
SELECT naziv, LENGTH(naziv) AS Duljina
FROM kolegiji

/* 7. */
SELECT naziv
FROM kolegiji
WHERE LENGTH(naziv) > 8

/* 8. */
SELECT * FROM mjesto

SELECT * 
FROM mjesto
WHERE sifZupanija = 5 OR 
	sifZupanija = 8 OR
	sifZupanija = 11 

/* 9. */
SELECT * FROM studenti

SELECT COUNT(ime) AS Broj
FROM studenti
WHERE idSmjer = 1

/* 10. */
SELECT * FROM kolegiji
SELECT * FROM smjerovi

SELECT smjerovi.naziv
FROM smjerovi, kolegiji
WHERE smjerovi.id = kolegiji.idSmjer

/* 11. */
SELECT * FROM studenti
WHERE jmbag LIKE "119%"

/* 12. */
SELECT nazivZupanija
FROM zupanije
WHERE nazivZupanija LIKE "%Zagreb%"

/* 13. */
SELECT COUNT(imeKlijent)AS Broj 
FROM klijent
WHERE imeKlijent LIKE "T%"


/* 14. */
SELECT imeKlijent, prezimeKlijent
FROM klijent
WHERE LENGTH(imeKlijent) = LENGTH(prezimeKlijent)


/* 15. */
SELECT ime, prezime
FROM nastavnici
WHERE LEFT(ime, 1) = RIGHT(prezime, 1)

/* 16. */
SELECT * FROM rezervacija
SELECT * FROM radionica

SELECT SUM(satServis) AS ukupnoSati
FROM rezervacija, radionica
WHERE datVrstaDan = "PO" AND radionica.oznRadionica = rezervacija.oznRadionica 

