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
			   
			   
/*
5. U bazi studenti: Potrebno je izbrisati one izvršitelje u koje spadaju nastavnici čije ime počinje
slovom D.
*/
-- delete from izvrsitelji
SELECT * 
FROM izvrsitelji 
WHERE izvrsitelji.jmbgNastavnik IN (SELECT jmbg FROM nastavnici
				    WHERE nastavnici.ime LIKE "D%");
				    
				    
/*
6. U bazi studenti: Potrebno je promijeniti svim nastavnicima koji predaju na Tehničkom
veleučilištu u Zagrebu titulu ispred u „pred.“.
*/

-- update 
SELECT *
FROM nastavnici 

/*
7. U bazi studenti: Ispisati sve unikatne studente s minimalnim ocjenama.
*/

SELECT DISTINCT studenti.* 
FROM studenti
INNER JOIN ocjene ON ocjene.jmbagStudent = studenti.jmbag
WHERE ocjene.ocjena IN (SELECT MIN(ocjena) FROM ocjene);


/*
8. U bazi studenti: Ispisati sve studente sa zadnjeg roka.
*/
SELECT *
FROM studenti 
INNER JOIN ocjene ON ocjene.jmbagStudent = studenti.jmbag
WHERE ocjene.datumPolaganja IN (SELECT MAX(datumPolaganja) FROM ocjene);


/*
9. U bazi radionice: Ispisati zadnje popravljan kvar po datumu primitka naloga
*/
SELECT *
FROM kvar 
INNER JOIN nalog ON nalog.sifKvar = kvar.sifKvar
WHERE nalog.datPrimitkaNalog IN (SELECT MAX(datPrimitkaNalog) FROM nalog);


/*
10. U bazi radionice: Ispisati šifru, imena i prezimena radnika koji se natprosječno trude s
obzirom na prosječne ostvarene sate rada.
*/

SELECT radnik.sifradnik, radnik.imeRadnik, radnik.prezimeRadnik
FROM radnik
INNER JOIN nalog ON nalog.sifRadnik = radnik.sifRadnik
GROUP BY radnik.sifradnik, radnik.imeRadnik, radnik.prezimeRadnik
HAVING AVG(nalog.OstvareniSatiRada) > (SELECT AVG(OstvareniSatiRada) FROM nalog);