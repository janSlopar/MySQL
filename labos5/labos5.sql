-- 1. --
SELECT radnik.*, nalog.prioritetNalog
FROM radnik 
INNER JOIN nalog ON radnik.sifRadnik = nalog.sifRadnik
INNER JOIN kvar ON nalog.sifKvar = kvar.sifKvar
WHERE kvar.nazivKvar = "Zamjena klipa";

-- 2. --
SELECT kvar.*
FROM kvar
INNER JOIN nalog ON nalog.sifKvar = kvar.sifKvar
INNER JOIN klijent ON klijent.sifKlijent = nalog.sifKlijent
INNER JOIN mjesto ON mjesto.pbrMjesto = klijent.pbrReg
INNER JOIN zupanija ON zupanija.sifZupanija = mjesto.sifZupanija
WHERE zupanija.nazivZupanija = "Grad Zagreb";

-- 3. --
SELECT mjesto.*, klijent.*
FROM mjesto
LEFT OUTER JOIN zupanija ON mjesto.sifZupanija = zupanija.sifZupanija
LEFT OUTER JOIN klijent ON klijent.pbrReg = mjesto.pbrMjesto
WHERE zupanija.nazivZupanija = "Splitsko-dalmatinska"


-- 4. --
SELECT DISTINCT nastavnici.* 
FROM nastavnici
INNER JOIN izvrsitelji ON izvrsitelji.jmbgNastavnik = nastavnici.jmbg
INNER JOIN kolegiji ON kolegiji.id = izvrsitelji.idKolegij
INNER JOIN smjerovi ON smjerovi.id = kolegiji.idSmjer
INNER JOIN ustanove ON ustanove.oib = smjerovi.oibUstanova 
WHERE ustanove.naziv = "Tehničko Veleučilište Zagreb";


-- 5. --
SELECT nastavnici.*
FROM nastavnici
LEFT JOIN izvrsitelji ON izvrsitelji.jmbgNastavnik = nastavnici.jmbg
LEFT JOIN kolegiji ON kolegiji.id = izvrsitelji.idKolegij
WHERE kolegiji.id IS NULL

-- 7. --
SELECT studenti.*
FROM studenti 
LEFT OUTER JOIN ocjene ON ocjene.jmbagStudent = studenti.jmbag 
INNER JOIN smjerovi ON studenti.idSmjer = smjerovi.id 
INNER JOIN ustanove ON ustanove.oib = smjerovi.oibUstanova
WHERE ustanove.naziv = 'Tehničko veleučilište u Zagrebu' AND
      ocjene.jmbagStudent IS NULL;

-- 8. --
SELECT DISTINCT smjerovi.naziv
FROM smjerovi
INNER JOIN ustanove ON ustanove.oib = smjerovi.oibUstanova
INNER JOIN mjesta ON mjesta.postbr = ustanove.postbr
INNER JOIN zupanije ON zupanije.id = mjesta.idZupanija
WHERE zupanije.nazivZupanija = "Grad Zagreb"


-- 9. --
SELECT mjesta.*
FROM mjesta LEFT JOIN
     ustanove ON mjesta.postbr = ustanove.postbr
WHERE ustanove.oib IS NULL;
