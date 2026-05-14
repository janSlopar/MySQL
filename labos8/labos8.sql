/*
1. 
U bazi radionice: Ispisati sva mjesta u kojima ne živi niti jedan radnik. Zadatak je potrebno
riješiti pomoću podupita. 
*/

SELECT * 
FROM mjesto
WHERE pbrMjesto NOT IN (SELECT pbrStan FROM radnik);

/*

2. 
U bazi studenti: Potrebno je ispisati sve studente koji imaju ocjene veće od prosječne ocjene
svih studenata zajedno.
*/

SELECT * 
FROM studenti
INNER JOIN ocjene ON ocjene.jmbagStudent = studenti.jmbag
WHERE ocjene.ocjena > (SELECT AVG(ocjena) FROM ocjene);


/*
3. 
U bazi radionice: Ispisati sve vrijednosti iz tablice radionica kod kojih je kapacitet radnika veći
od četiri puta uvećanog maksimalnog sata servisa iz tablice rezervacija.
*/

SELECT *
FROM radionica
WHERE radionica.kapacitetRadnika > (SELECT 4 * MAX(satServis) FROM rezervacija);


/*
4. 
U bazi radionice: Potrebno je obrisati sve naloge koji su vršeni na klijentima kojima je mjesto
prebivanja Zagreb.
*/

DELETE FROM nalog 
WHERE nalog.sifKlijent IN (SELECT sifKlijent 
			   FROM klijent 
			   INNER JOIN mjesto ON mjesto.pbrMjesto = klijent.pbrKlijent
			   INNER JOIN zupanija ON zupanija.sifZupanija = mjesto.sifZupanija
			   WHERE zupanaija.nazivZupanija LIKE "%Zagreb%");