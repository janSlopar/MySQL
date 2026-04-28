-- 1. --
SELECT * FROM klijent
WHERE datUnosKlijent = ADDDATE(CURDATE(), INTERVAL -25 YEAR)
ORDER BY datUnosKlijent ASC;

-- 2. -- 
SELECT AVG(ocjena) AS Prosjek
FROM ocjene
WHERE YEAR(datumPolaganja) = YEAR(CURDATE()) - 1;

-- 3. --
SELECT * 
FROM mjesta, zupanije
WHERE zupanije.id = mjesta.idZupanija AND
	zupanije.nazivZupanija IS NULL

-- 4. --
SELECT ime, prezime
FROM nastavnici
WHERE titulaIza IS NULL
ORDER BY ime ASC, prezime DESC

-- 5. --
SELECT radnik.*, nalog.prioritetNalog
FROM radnik, nalog, kvar
WHERE nalog.sifRadnik = radnik.sifRadnik AND
	nalog.sifKvar = kvar.sifKvar AND
	kvar.nazivKvar = "Zamjena klipa";
	
	
-- 6. --
SELECT nastavnici.ime, nastavnici.prezime, mjesta.nazivMjesto,kolegiji.naziv, ulogaizvrsitelja.naziv
FROM nastavnici, mjesta, kolegiji, izvrsitelji, ulogaizvrsitelja 
WHERE nastavnici.postBr = mjesta.postBr AND
	nastavnici.jmbg = izvrsitelji.jmbgNastavnik AND 
	izvrsitelji.idUlogaIzvrsitelja = ulogaizvrsitelja.id
ORDER BY kolegiji.naziv ASC

-- 7. --

-- 8. --


-- 9. --
SELECT CONCAT_WS(';', jmbag, ime, prezime) AS studenti
FROM studenti
WHERE YEAR(datumUpisa) < YEAR(CURDATE()) -3

-- 10 --
SELECT * 
FROM nastavnici
WHERE (SUBSTRING(jmbg, 1, 2) >= 21 AND SUBSTRING(jmbg, 1, 2) <= 28)
	AND SUBSTRING(jmbg, 3, 2) IN (3,4,5)

	
-- 11. --
SELECT *
FROM nastavnici 
WHERE SUBSTRING(nastavnici.jmbg, 5, 2) <= 50

SELECT DISTINCT kolegiji.*
FROM kolegiji, nastavnici, izvrsitelji
WHERE izvrsitelji.jmbgNastavnik = nastavnici.jmbg AND 
	izvrsitelji.idKolegij = kolegiji.id AND 
	SUBSTRING(nastavnici.jmbg, 5, 2) <= 50
	
	
-- 12. --
SELECT kvar.*
FROM kvar, nalog
WHERE nalog.sifKvar = kvar.sifKvar AND 
	MONTH(nalog.datPrimitkaNalog) IN (1,2,8)

