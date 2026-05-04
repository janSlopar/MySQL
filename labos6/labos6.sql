/*
1. 
U bazi radionice: Ispisati nazive mjesta stanovanja klijenata i stanovanja radnika po nalozima
klijenata za radnike, uz uvjet da klijent i radnik žive u različitom gradu ali u istoj županiji.
*/
SELECT kmjesto.nazivMjesto, rmjesto.nazivMjesto
FROM nalog
INNER JOIN klijent ON klijent.sifKlijent = nalog.sifKlijent
INNER JOIN radnik ON radnik.sifRadnik = nalog.sifRadnik
INNER JOIN mjesto AS kmjesto ON kmjesto.pbrMjesto = klijent.pbrKlijent
INNER JOIN mjesto AS rmjesto ON rmjesto.pbrMjesto = radnik.pbrStan
INNER JOIN zupanija AS kzupanija ON kzupanija.sifZupanija = kmjesto.sifZupanija
INNER JOIN zupanija AS rzupanija ON rzupanija.sifZupanija = rmjesto.sifZupanija
WHERE kmjesto.nazivMjesto <> rmjesto.nazivMjesto AND 
	rzupanija.nazivZupanija = kzupanija.nazivZupanija
	
	
/*
2. 
U bazi radionice: Koristeći JOIN naredbu potrebno je ispisati sve kvarove koji su se odradili po
nalozima klijenata čija su vozila registrirana u županiji Grad Zagreb, a žive u Splitsko
dalmatinskoj županiji.

*/

SELECT kvar.* 
FROM kvar
INNER JOIN nalog ON nalog.sifKvar = kvar.sifKvar
INNER JOIN klijent ON klijent.sifKlijent = nalog.sifKlijent
INNER JOIN mjesto AS mjestoReg ON mjestoReg.pbrMjesto = klijent.pbrReg
INNER JOIN mjesto AS mjestoKli ON mjestoKli.pbrMjesto = klijent.pbrKlijent
INNER JOIN zupanija AS zupanijaReg ON zupanijaReg.sifZupanija = mjestoReg.sifZupanija
INNER JOIN zupanija AS zupanijaKli ON zupanijaKli.sifZupanija = mjestoKli.sifZupanija
WHERE zupanijaReg.nazivZupanija = "Grad Zagreb" AND 
	zupanijaKli.nazivZupanija = "Splitsko-dalmatinska"
	
	
/*
3.
U bazi studenti: Koristeći JOIN naredbu potrebno je ispisati sve nastavnike koji žive u županiji
Grad Zagreb, a predaju na ustanovi koja se nalazi u Varaždinskoj županiji.
*/

SELECT nastavnici.* 
FROM nastavnici
INNER JOIN mjesta AS mjestaZivi ON mjestaZivi.postBr = nastavnici.postBr
INNER JOIN zupanije AS zupanijeZivi ON zupanijeZivi.id = mjestaZivi.idZupanija
INNER JOIN izvrsitelji ON izvrsitelji.jmbgNastavnik = nastavnici.jmbg
INNER JOIN kolegiji ON kolegiji.id = izvrsitelji.idKolegij
INNER JOIN smjerovi ON smjerovi.id = kolegiji.idSmjer
INNER JOIN ustanove ON ustanove.oib = smjerovi.oibUstanova
INNER JOIN mjesta AS mjestaPredaje ON mjestaPredaje.postbr = ustanove.postbr
INNER JOIN zupanije AS zupanijePredaje ON zupanijePredaje.id = mjestaPredaje.idZupanija
WHERE zupanijeZivi.nazivZupanija = "Grad Zagreb" AND
	zupanijePredaje.nazivZupanija = "Varaždinska županija"
	
/*
4. 
U bazi studenti: Koristeći JOIN naredbu potrebno je ispisati sve studente koji stanuju i prebivaju
u Šibensko-kninskoj županiji.
*/

SELECT studenti.*
FROM studenti
INNER JOIN mjesta AS mjestoS ON mjestoS.postbr = studenti.postBrStanovanja
INNER JOIN zupanije AS zupanijeS ON zupanijeS.id = mjestoS.idZupanija
INNER JOIN mjesta AS mjestoP ON mjestoP.postbr = studenti.postBrPrebivanje
INNER JOIN zupanije AS zupanijeP ON zupanijeP.id = mjestoP.idZupanija
WHERE (zupanijeS.nazivZupanija AND zupanijeP.nazivZupanija) = "Šibensko-kninska županija"



/*
5.
U bazi studenti: Ispisati sva imena i prezimena nastavnika iz Splitsko dalmatinske županije i
nazive mjesta u kojima žive. Ukoliko u mjesto ne živi ni jedan nastavnik, mjesto je svejedno
potrebno ispisati, a umjesto podataka nastavnika ispisati „NULL“ vrijednosti.
*/

SELECT ime, prezime, nazivZupanija
FROM nastavnici
RIGHT OUTER JOIN mjesta AS mjestaZ ON mjestaZ.postbr = nastavnici.postbr
INNER JOIN zupanije AS zupanijeZ ON zupanijeZ.id = mjestaZ.idZupanija
WHERE zupanijeZ.nazivZupanija = "Splitsko-dalmatinska županija";

/*
6.
U bazi studenti: Ispisati smjerove i pripadajuće podsmjerove ustanova koje se nalaze u županiji
"Grad Zagreb". Ako ne postoji pod odjel, za isti je potrebno ispisati „NULL“ vrijednosti.
Rezultate je potrebno sortirati po nazivu smjera uzlazno, a potom po nazivu podsmjera također
uzlazno.
*/

SELECT smjerovi.* , podsmjer.*
FROM ustanove
INNER JOIN mjesta ON mjesta.postbr = ustanove.postbr
INNER JOIN zupanije ON zupanije.id = mjesta.idZupanija
INNER JOIN smjerovi ON smjerovi.oibUstanova = ustanove.oib
LEFT OUTER JOIN smjerovi AS podsmjer ON podsmjer.idNadsmjer = smjerovi.id
WHERE zupanije.nazivZupanija = "Grad Zagreb"
ORDER BY smjerovi.naziv ASC,
	podsmjer.naziv ASC;
	
	
/*
7.
U bazi studenti: Potrebno je ispisati ocjene studenata koje prebivaju u županiji Grad Zagreb,
stanuju u Osječko-baranjskoj županiji, ocjenu su dobili na kolegiju koji im predaje nastavnik iz
Varaždinske županije na ustanovi iz Varaždinske županije
*/

SELECT ocjene.ocjena, studenti.*
FROM ocjene
INNER JOIN studenti ON studenti.jmbag = ocjene.jmbagStudent
INNER JOIN mjesta AS mjestaS ON mjestaS.postbr = studenti.postBrStanovanja
INNER JOIN zupanije AS zupanijeS ON zupanijeS.id = mjestaS.idZupanija
INNER JOIN mjesta AS mjestaP ON mjestaP.postbr = studenti.postBrPrebivanje
INNER JOIN zupanije AS zupanijeP ON zupanijeP.id = mjestaP.idZupanija
INNER JOIN kolegiji ON kolegiji.id = ocjene.idKolegij
INNER JOIN izvrsitelji ON izvrsitelji.idKolegij = kolegiji.id
INNER JOIN nastavnici ON nastavnici.jmbg = izvrsitelji.jmbgNastavnik
INNER JOIN mjesta AS mjestaN ON mjestaN.postbr = nastavnici.postbr
INNER JOIN zupanije AS zupanijeN ON zupanijeN.id = mjestaN.idZupanija
INNER JOIN smjerovi ON smjerovi.id = kolegiji.idSmjer
INNER JOIN ustanove ON ustanove.oib = smjerovi.oibUstanova
INNER JOIN mjesta AS mjestaU ON mjestaU.postbr = ustanove.postbr
INNER JOIN zupanije AS zupanijeU ON zupanijeU.id = mjestaU.idZupanija
WHERE zupanijeP.nazivZupanija = "Grad Zagreb" 
	AND zupanijeS.nazivZupanija = "Osječko-baranjska županija"
	AND zupanijeN.nazivZupanija = "Varaždinska županija"
	AND zupanijeU.nazivZupanija = "Varaždinska županija";

/*
8. 
U bazi studenti: Potrebno je ispisati ocjene studenata kojima je županija prebivanja različita od
županije stanovanja, ocjenu su dobili na kolegiju koji im predaje nastavnik iz županije koja mora
biti različita od prethodnih na ustanovi različite županije od prethodnih
*/

SELECT * 
FROM ocjene
INNER JOIN studenti ON studenti.jmbag = ocjene.jmbagStudent
INNER JOIN mjesta AS mjestaP ON mjestaP.postbr = studenti.postBrPrebivanje
INNER JOIN zupanije AS zupanijeP ON zupanijeP.id = mjestaP.idZupanija 
INNER JOIN mjesta AS mjestaS ON mjestaS.postbr = studenti.postBrStanovanja
INNER JOIN zupanije AS zupanijeS ON zupanijeS.id = mjestaS.idZupanija 
INNER JOIN kolegiji ON kolegiji.id = ocjene.idKolegij
INNER JOIN smjerovi ON smjerovi.id = kolegiji.idSmjer
INNER JOIN ustanove ON ustanove.oib = smjerovi.oibUstanova
INNER JOIN mjesta AS mjestaUst ON mjestaUst.postbr = ustanove.postbr
INNER JOIN zupanije AS zupanijeUst ON zupanijeUst.id = mjestaUst.idzupanija
INNER JOIN izvrsitelji ON izvrsitelji.idKolegij = kolegiji.id
INNER JOIN nastavnici ON nastavnici.jmbg = izvrsitelji.jmbgNastavnik
INNER JOIN mjesta AS mjestaNas ON mjestaNas.postbr = nastavnici.postbr
INNER JOIN zupanije AS zupanijeNas ON zupanijeNas.id = mjestaNas.idZupanija
WHERE zupanijeS.nazivZupanija <> zupanijeP.nazivZupanija AND
	zupanijeNas.nazivZupanija <> (zupanijeS.nazivZupanija <> zupanijeP.nazivZupanija) AND
	zupanijeUst.nazivZupanija <> (zupanijeNas.nazivZupanija <> (zupanijeS.nazivZupanija <> zupanijeP.nazivZupanija))
	
SELECT ocjene.* 
FROM zupanije AS zupStan INNER JOIN 
     mjesta AS mjStan ON mjStan.idZupanija = zupStan.id INNER JOIN
     studenti ON studenti.postBrStanovanja = mjStan.postBr INNER JOIN
     mjesta AS mjPreb ON studenti.postBrPrebivanje = mjPreb.postBr INNER JOIN
     zupanije AS zupPreb ON mjPreb.idZupanija = zupPreb.id INNER JOIN
     ocjene ON studenti.jmbag = ocjene.jmbagStudent INNER JOIN
     kolegiji ON kolegiji.id = ocjene.idKolegij INNER JOIN
     izvrsitelji ON izvrsitelji.idKolegij = kolegiji.id INNER JOIN
     nastavnici ON nastavnici.jmbg = izvrsitelji.jmbgNastavnik INNER JOIN
     mjesta AS mjNast ON mjNast.postBr = nastavnici.postBr INNER JOIN
     zupanije AS zupNast ON mjNast.idZupanija = zupNast.id INNER JOIN
     smjerovi ON smjerovi.id = kolegiji.idSmjer INNER JOIN
     ustanove ON smjerovi.oibUstanova = ustanove.oib INNER JOIN
     mjesta AS mjUsta ON mjUsta.postBr = ustanove.postBr INNER JOIN
     zupanije AS zupUsta ON zupUsta.id = mjUsta.idZupanija
WHERE zupPreb.id <> zupStan.id AND
      zupStan.id <> zupNast.id AND
      zupNast.id <> zupPreb.id AND
      zupUsta.id <> zupPreb.id AND
      zupUsta.id <> zupStan.id AND
      zupUsta.id <> zupNast.id
      
      
-- KNJIGA
-- primjeri:
/*Ispisati ime i prezime klijenta, naziv mjesta i naziv županije iz kojeg 
dolazi klijent, te datum kad je za klijenta zaprimljen nalog i prezime radnika. 
Uz ime Ispisati samo one zapise kod kojih naziv županije počinje slovom S a prezime 
klijenta završava na ć i mjesec kad je zaprimljen nalog je 12 ili 6.
*/

SELECT imeKlijent, prezimeKlijent, mjestoKli.nazivMjesto, zupanijaKli.nazivZupanija
FROM klijent 
INNER JOIN mjesto AS mjestoKli ON mjestoKli.pbrMjesto = klijent.pbrKlijent
INNER JOIN zupanija AS zupanijaKli ON zupanijaKli.sifZupanija = mjestoKli.sifZupanija
INNER JOIN nalog AS nalogK ON nalogK.sifKlijent = klijent.sifKlijent
WHERE LEFT(zupanijaKli.nazivZupanija, 1) = "S" AND
	RIGHT(klijent.prezimeKlijent, 1) = "ć" AND
	MONTH(nalogK.datPrimitkaNalog) IN (12, 6);
	
	
/*Potrebno je ispisati županiju stanovanja, županiju registracije i jmbg klijenta:*/


SELECT sifKlijent, zupanijaKli.nazivZupanija, zupanijaReg.nazivZupanija
FROM klijent
INNER JOIN mjesto AS mjestoKli ON mjestoKli.pbrMjesto = klijent.pbrKlijent
INNER JOIN mjesto AS mjestoReg ON mjestoReg.pbrMjesto = klijent.pbrReg
INNER JOIN zupanija AS zupanijaKli ON zupanijaKli.sifZupanija = mjestoKli.sifZupanija
INNER JOIN zupanija AS zupanijaReg ON zupanijaReg.sifZupanija = mjestoReg.sifZupanija;

/*Ispisati nazive mjesta stanovanja klijenta, nazive mjesta 
registracije auta te naziv mjesta stanovanja radnika koji je radio 
na nalogu za te klijente.*/

SELECT mjestoKli.nazivMjesto, mjestoReg.nazivMjesto, mjestoRad.nazivMjesto
FROM klijent
INNER JOIN mjesto AS mjestoKli ON mjestoKli.pbrMjesto = klijent.pbrKlijent
INNER JOIN mjesto AS mjestoReg ON mjestoReg.pbrMjesto = klijent.pbrReg
INNER JOIN nalog ON nalog.sifKlijent = klijent.sifKlijent
INNER JOIN radnik ON radnik.sifRadnik = nalog.sifRadnik
INNER JOIN mjesto AS mjestoRad ON mjestoRad.pbrMjesto = radnik.pbrStan;

/*Ispisati šifre odjela, nazive odjela, 
šifre podređenih odjela te nazive podređenih odjela iz tablice odjel
*/

SELECT odjel.*, podOdjel.nazivOdjel
FROM odjel
INNER JOIN odjel AS podOdjel ON podOdjel.sifOdjel = odjel.sifOdjel;

/*U bazi studenata potrebno je ispisati ocjene studenata koje prebivaju u županiji Grad Zagreb, 
stanuju u Osječko-baranjskoj županiji, ocjenu su dobili na kolegiju koji im predaje nastavnik 
iz Varaždinske županije na ustanovi iz Varaždinske županije.*/


SELECT studenti.*,ocjene.ocjena
FROM studenti 
INNER JOIN ocjene ON ocjene.jmbagStudent = studenti.jmbag
INNER JOIN mjesta AS mjestaP ON mjestaP.postbr = studenti.postBrPrebivanje
INNER JOIN zupanije AS zupanijeP ON zupanijeP.id = mjestaP.idZupanija
INNER JOIN mjesta AS mjestaS ON mjestaS.postbr = studenti.postBrStanovanja
INNER JOIN zupanije AS zupanijeS ON zupanijeS.id = mjestaS.idZupanija
INNER JOIN kolegiji ON kolegiji.id = ocjene.idKolegij
INNER JOIN izvrsitelji ON izvrsitelji.idKolegij = kolegiji.id
INNER JOIN nastavnici ON nastavnici.jmbg = izvrsitelji.jmbgNastavnik
INNER JOIN mjesta AS mjestaN ON mjestaN.postbr = nastavnici.postBr
INNER JOIN zupanije AS zupanijeN.id = mjestaN.idZupanija
INNER JOIN smjerovi ON smjerovi.id = kolegiji.idSmjer
INNER JOIN ustanove ON ustanove.oib = smjerovi.oibUstanova
INNER JOIN mjesta AS mjestaU ON mjestaU.postbr = ustanove.postbr
INNER JOIN zupanije AS zupanijeU ON zupanijeU.id = mjestaU.idZupanija
WHERE zupanijeP = "Grad Zagreb" AND 
	zupanijeS LIKE "Osječko-baranjska%" AND
	zupanijeU AND zupanijeN LIKE "Varaždins%";
	
	
/*
Potrebno je ispisati sve unikatne studente koji su imali ocjenu veću od 3, prebivaju u
županiji „Grad zagreb“, a mjesto stanovanja je u županiji „Vukovarsko-srijemska županija“.

*/

SELECT DISTINCT studenti.*
FROM studenti
INNER JOIN ocjene ON ocjene.jmbagStudent = studenti.jmbag
INNER JOIN mjesta AS mjestoP ON mjestoP.postbr = studenti.postBrPrebivanje
INNER JOIN mjesta AS mjestoS ON mjestoS.postbr = studenti.postBrStanovanja
INNER JOIN zupanije AS zupanijeP ON zupanijeP.id = mjestoP.idZupanija
INNER JOIN zupanije AS zupanijeS ON zupanijeS.id = mjestoS.idZupanija
WHERE ocjene.ocjena > 3	AND 
	zupanijeP.nazivZupanija = "Grad Zagreb" AND
	zupanijeS.nazivZupanija = "Vukovarsko-srijemska županija";
	
/*
Potrebno je ispisati sve studente koji imaju mjesto stanovanja u županiji 
„Splitskodalmatinska županija“, 
a studiraju na ustanovi koja ima sjedište u županiji „Grad Zagreb“.
*/

SELECT studenti.*
FROM studenti
INNER JOIN mjesta AS mjestaS ON mjestaS.postbr = studenti.postBrStanovanja
INNER JOIN mjesta AS mjestaP ON mjestaP.postbr = studenti.postBrPrebivanje
INNER JOIN zupanije AS zupanijeS ON zupanijeS.id = mjestaS.idZupanija
INNER JOIN zupanije AS zupanijeP ON zupanijeP.id = mjestaP.idZupanija
WHERE zupanijeS.nazivZupanija LIKE "Splitsko%" AND
	zupanijeP.nazivZupanija = "Grad Zagreb";
	
/*
Potrebno je ispisati sve unikatne studente koji su imali ocjenu veću od 3, mjesto prebivanja
je Zagreb a mjesto stanovanja Bjelovar.

*/
SELECT DISTINCT studenti.*
FROM studenti
INNER JOIN ocjene ON ocjene.jmbagStudent = studenti.jmbag
INNER JOIN mjesta AS mjestaP ON mjestaP.postbr = studenti.postBrPrebivanje
INNER JOIN mjesta AS mjestaS ON mjestaS.postbr = studenti.postBrStanovanja
WHERE mjestaS.nazivMjesto = 'Bjelovar' AND
	 mjestaP.nazivMjesto = 'Zagreb' AND
	 ocjene.ocjena > 3
-- limit 0, 2;

/*
Potrebno je ispisati sve studente koji imaju mjesto stanovanja u županiji „Splitskodalmatinska županija“, 
a studiraju na ustanovi koja ima sjedište u županiji „Grad Zagreb“
*/

SELECT * 
FROM studenti
INNER JOIN mjesta AS mjestaS ON mjestaS.postbr = studenti.postBrStanovanja
INNER JOIN zupanije AS zupanijeS ON zupanijeS.id = mjestaS.idZupanija
INNER JOIN ocjene ON ocjene.jmbagStudent = studenti.jmbag
INNER JOIN kolegiji ON kolegiji.id = ocjene.idKolegij
INNER JOIN smjerovi ON smjerovi.id = kolegiji.idSmjer
INNER JOIN ustanove ON ustanove.oib = smjerovi.oibUstanova
INNER JOIN mjesta AS mjestaU ON mjestaU.postbr = ustanove.postbr
INNER JOIN zupanije AS zupanijeU ON zupanijeU.id = mjestaU.idZupanija
WHERE zupanijeS.nazivZupanija = "Splitsko-dalmatinska županija" AND 
	zupanijeU.nazivZupanija = "Grad Zagreb";



