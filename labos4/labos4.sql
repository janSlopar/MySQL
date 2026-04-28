CREATE DATABASE studenti

/* 1. */
SELECT * FROM klijent
/*where datUnosKlijent = "2001-04-03"*/
ORDER BY datUnosKlijent ASC

/* 2. */
SELECT * FROM ocjene

SELECT AVG(ocjena) FROM ocjene
WHERE datumPolaganja >= "2025-01-01" & datumPolaganja <= "2025-12-31"

/* 3. */
SELECT * FROM mjesta

SELECT nazivMjesto FROM mjesta
WHERE nazivMjesto IS NOT NULL

/* 4. */
SELECT * FROM nastavnici

SELECT ime, prezime 
FROM nastavnici
WHERE titulaIza = ""
ORDER BY ime ASC, prezime DESC



/* 5. */
USE radionice
SELECT * FROM nalog
SELECT * FROM radnik
SELECT * FROM kvar

SELECT radnik.*, nalog.prioritetNalog
FROM radnik, nalog, kvar
WHERE radnik.sifRadnik = nalog.sifRadnik AND kvar.nazivKvar = "Zamjena klipa"


/* 6. */
SELECT * FROM nastavnici
SELECT * FROM mjesta
SELECT * FROM kolegiji
SELECT * FROM smjerovi
SELECT * FROM ustanove
SELECT * FROM izvrsitelji
SELECT * FROM ulogaizvrsitelja

SELECT nastavnici.ime, nastavnici.prezime, mjesta.nazivMjesto, kolegiji.naziv
FROM nastavnici, mjesta, kolegiji, izvrsitelji 
WHERE nastavnici.jmbg = izvrsitelji.jmbgNastavnik AND kolegiji.id = izvrsitelji.idKolegij
ORDER BY kolegiji.naziv ASC, nastavnici.prezime ASC


/* 7. */
SELECT * FROM radionica

UPDATE radionica
SET kapacitetRadnika = 5
WHERE oznRadionica = "R10"


/* 8. */
SELECT * FROM ocjene

DELETE FROM ocjene
WHERE jmbagStudent LIKE "0035%"


/* 9. */
SELECT *
FROM studenti

SELECT CONCAT(JMBAG,'; ', ime, '; ', prezime) AS podaci 
FROM studenti
WHERE datumUpisa > "2023-01-01" AND datumUpisa < "2023-12-31"


/* 10. */
SELECT * FROM nastavnici


SELECT * 
FROM studenti 
WHERE (MONTH(datumUpisa) = 3 AND DAY(datumUpisa) >= 21)
	OR (MONTH(datumUpisa) = 4)
	OR (MONTH(datumUpisa) = 5 AND DAY(datumUpisa) <= 28)
	
/* 12. */
SELECT * 
FROM nalog
WHERE (MONTH(datPrimitkaNalog) = 1)
	OR (MONTH(datPrimitkaNalog) = 2)
	OR (MONTH(datPrimitkaNalog) = 8)
