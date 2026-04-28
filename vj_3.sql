SELECT * FROM radnik
SELECT * FROM ocjene

SELECT * FROM klijent
SELECT * FROM kolegiji
SELECT * FROM mjesta
SELECT * FROM studenti
SELECT * FROM kolegiji
SELECT * FROM smjerovi
SELECT * FROM zupanije
SELECT * FROM rezervacija
SELECT * FROM nalog
SELECT * FROM nastavnici
SELECT * FROM kvar
SELECT * FROM ulogaizvrsitelja
SELECT * FROM izvrsitelji
SELECT * FROM radionica

SELECT COUNT(oznRadionica) FROM radionica

-- 1. --
SELECT * 
FROM klijent
WHERE datUnosKlijent = ADDDATE(CURDATE(), INTERVAL -25 YEAR)
ORDER BY datUnosKlijent ASC;

-- 2. -- 
SELECT AVG(ocjena)
FROM ocjene
WHERE YEAR(datumPolaganja) = YEAR(CURDATE())-1;


-- 3.-- 
SELECT * FROM mjesta
WHERE nazivMjesto IS NOT NULL 


-- 5.-- 
SELECT radnik.*,  nalog.prioritetNalog
FROM radnik, nalog, kvar
WHERE nalog.sifKvar = kvar.sifKvar AND 
	kvar.nazivKvar = "Zamjena klipa"
	
	
	
	
	

	
-- 6.--
SELECT nastavnici.ime, nastavnici.prezime, nastavnici.adresa AS mjestoPrebivanja, kolegiji.naziv AS Kolegij, ulogaizvrsitelja.naziv 
FROM nastavnici, izvrsitelji, kolegiji, ulogaizvrsitelja
WHERE izvrsitelji.jmbgNastavnik = nastavnici.jmbg AND
	izvrsitelji.idKolegij = kolegiji.id AND
	ulogaizvrsitelja.id = izvrsitelji.idUlogaIzvrsitelja
ORDER BY kolegiji.naziv ASC, nastavnici.prezime ASC

SELECT nastavnici.ime, nastavnici.prezime, mjesta.nazivMjesto, kolegiji.naziv
FROM nastavnici, mjesta, kolegiji, izvrsitelji 
WHERE nastavnici.jmbg = izvrsitelji.jmbgNastavnik AND 
	  kolegiji.id = izvrsitelji.idKolegij
ORDER BY kolegiji.naziv ASC, nastavnici.prezime ASC
	
SELECT CONCAT(ime, ";", prezime, ";", jmbag) AS Student
FROM studenti
WHERE datumUpisa < ADDDATE(CURDATE(), INTERVAL -3 YEAR)
