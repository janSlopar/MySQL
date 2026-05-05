/*
1. 
U bazi radionice: Ispisati sumu sati kvara i broja radnika grupiranu po nazivu odjela. Potrebno
je ispisati samo one n-torke koje čiji je broj sati kvara veći od 1. Rezultate je potrebno
sortirati po sumi broja radnika uzlazno. Rezultate je potrebno ograničiti na prvih 5 n-torki.
*/
SELECT SUM(kvar.satiKvar) AS sumSatiKvar, SUM(kvar.brojRadnika) AS sumBrRadnika, odjel.nazivOdjel
FROM kvar
INNER JOIN odjel ON odjel.sifOdjel = kvar.sifOdjel
GROUP BY odjel.nazivOdjel
HAVING SUM(kvar.satiKvar) > 1
ORDER BY SUM(kvar.brojRadnika) ASC
LIMIT 5

/*
2.
U bazi radionice: 
Potrebno je ispisati sumu plaća radnika po mjestu. 
Rezultate je potrebno ograničiti na prvih 5 n-torki.
*/
SELECT SUM(radnik.iznosOsnovice) AS Placa, mjesto.nazivMjesto
FROM radnik
INNER JOIN mjesto ON mjesto.pbrMjesto = radnik.pbrStan
GROUP BY mjesto.pbrMjesto
LIMIT 5;

/*
3. 
U bazi radionice: 
Ispisati broj kvarova po odjelima. 
Uz broj kvarova ispisati nazive odjela.
Rezultate je potrebno uzlazno sortirati po broju kvarova
*/


SELECT COUNT(kvar.sifKvar) AS brojKvarova, odjel.nazivOdjel
FROM kvar
INNER JOIN odjel ON odjel.sifOdjel = kvar.sifOdjel
GROUP BY odjel.sifOdjel
ORDER BY brojKvarova ASC;

/*
4. U bazi studenti: 
Potrebno je ispisati broj studenata po mjestu stanovanja. 
Ukoliko ne postoji ni jedan student u određenom mjestu, mjesto je potrebno ispisati, 
a za broj studenata mora biti 0. 
Potrebno je ispisati samo ona mjesta koja imaju manje od 10 studenata. 
Rezultate je potrebno ograničiti na prvih 20 n-torki.
*/


SELECT COUNT(studenti.jmbag) AS brojStudenata, mjesta.nazivMjesto
FROM studenti
RIGHT OUTER JOIN mjesta ON mjesta.postbr = studenti.postBrStanovanja
GROUP BY mjesta.postbr
HAVING brojStudenata < 10
LIMIT 20;

/*
5. U bazi studenti: 
Potrebno je ispisati prosječne ocjene studenata po županiji stanovanja.
Rezultate je potrebno sortirati po prosjeku silazno i ograničiti na prvih 10 n-torki.
*/

SELECT AVG(ocjene.ocjena) AS avgOcjena, mjesta.nazivMjesto
FROM ocjene 
INNER JOIN studenti ON studenti.jmbag = ocjene.jmbagStudent
INNER JOIN mjesta ON mjesta.postbr = studenti.postBrStanovanja
GROUP BY zupanije.nazivZupanija, zupanije.id
ORDER BY avgOcjena DESC 
LIMIT 10;


/*
6. U bazi studenti: 
Potrebno je ispisati broj nastavnika koji su u ulozi asistenta po ustanovi.
Rezultate je potrebno sortirati uzlazno po broju nastavnika.
*/

SELECT COUNT(nastavnici.jmbg) AS br_Asistenata, ustanove.naziv 
FROM nastavnici
INNER JOIN izvrsitelji 	    ON izvrsitelji.jmbgNastavnik = nastavnici.jmbg
INNER JOIN ulogaizvrsitelja ON ulogaizvrsitelja.id = izvrsitelji.idUlogaIzvrsitelja
INNER JOIN kolegiji    	    ON kolegiji.id = izvrsitelji.idKolegij
INNER JOIN smjerovi         ON smjerovi.id = kolegiji.idSmjer
INNER JOIN ustanove         ON ustanove.oib = smjerovi.oibUstanova
WHERE ulogaIzvrsitelja.naziv = 'asistent'
GROUP BY ustanove.naziv, ustanove.oib
ORDER BY br_Asistenata;

/*
7. U bazi studenti: 
Ispisati ukupan broj kolegija koji se izvode po smjerovima na ustanovama
koje su locirane u zagrebu. 
Ako ne postoji ni jedan kolegij na smjeru ustanove, potrebno je i
dalje ispisati smjer i ustanovu, a za broj kolegija staviti 0. 
Podatke je potrebno sortirati po
nazivu ustanove, pa po nazivu smjera uzlazno.
*/
SELECT COUNT(kolegiji.id) AS brKolegija, smjerovi.naziv
FROM kolegiji 
RIGHT OUTER JOIN smjerovi ON smjerovi.id = kolegiji.idSmjer
INNER JOIN ustanove ON ustanove.oib = smjerovi.oibUstanova
INNER JOIN mjesta   ON mjesta.postbr = ustanove.postbr
INNER JOIN zupanije ON zupanije.id = mjesta.idZupanija
WHERE zupanije.nazivZupanija LIKE "%Zagreb%"
GROUP BY smjerovi.id
ORDER BY ustanove.naziv, smjerovi.naziv ASC;

/*

8. U bazi radionice: 
Ispisati broj registriranih automobila klijenata po županiji. 
Ukoliko u županiji ne postoji registrirani automobil, županiju je i dalje potrebno ispisati. 
Rezultate sortirati po broju registriranih automobila silazno.
*/

SELECT zupanija.nazivZupanija, COUNT(klijent.pbrReg) AS brReg
FROM klijent
RIGHT JOIN mjesto   ON mjesto.pbrMjesto = klijent.pbrReg
RIGHT JOIN zupanija ON zupanija.sifZupanija = mjesto.sifZupanija
GROUP BY zupanija.sifZupanija, zupanija.nazivZupanija
ORDER BY brReg DESC;

