CREATE DATABASE Music
USE Music

/* 1. */
CREATE TABLE album(
	sifAlbuma INT PRIMARY KEY,
	naslov VARCHAR(150),
	izvodjac VARCHAR(170),
	trajanjeMin DECIMAL(5,2),
	zanr INT 
)

ALTER TABLE album 
MODIFY COLUMN sifAlbuma INT PRIMARY KEY AUTO_INCREMENT

/* 2. */
ALTER TABLE album
MODIFY COLUMN zanr VARCHAR(50)

ALTER TABLE album
DROP COLUMN trajanjeMin

ALTER TABLE album
RENAME COLUMN sifAlbuma TO id

ALTER TABLE album
ADD COLUMN prikladnoZaDjecu BIT(1)

SELECT * FROM album

ALTER TABLE album
MODIFY COLUMN zanr VARCHAR(50) NOT NULL 

/* 3. */

INSERT INTO album
	(id,naslov, izvodjac, zanr, prikladnoZaDjecu)
VALUES (1,'We are the champions', 'Queen', 'Romance', 1),
       (2,'We will rock you', 'Queen', 'feel-good', 1),
       (3,'let it be', 'The Beatles', 'feel-good', 1);
       
       
/* 5. */

SELECT naslov, izvodjac FROM album

/* 6. */

DELETE FROM album

SELECT * FROM album

/* 7. */
DROP TABLE album 

DROP DATABASE music
CREATE DATABASE BAZA_TEST_2
USE BAZA_TEST_2

/* 8. */
SELECT * FROM nalog

ALTER TABLE nalog 
DROP COLUMN prioritetNalog

ALTER TABLE nalog
RENAME COLUMN OstvareniSatiRada TO SatiRada

/* 9. */
SELECT * FROM nastavnici

ALTER TABLE nastavnici
DROP COLUMN titulaIza

ALTER TABLE nastavnici
RENAME COLUMN titulaIspred TO titula


/* 10. 11. */
SELECT * FROM klijent
DELETE FROM klijent 
DROP TABLE klijent

/* 12. */
SELECT * FROM ocjene
DELETE FROM ocjene
DROP TABLE ocjene

/* 13. */
SELECT * FROM kvar
INSERT INTO kvar(sifKvar, nazivKvar, sifOdjel, brojRadnika, satiKvar)
VALUES (37, "Kvačilo", 6, 2, 10);

/* 14. */
SELECT * FROM smjerovi
INSERT INTO smjerovi(id, naziv, oibUstanova)
VALUES (28, "Tehnicar za sve", 12345678901)

/* 15. */
SELECT * FROM klijent

INSERT INTO radnik(sifRadnik, imeRadnik, prezimeRadnik, pbrStan, sifOdjel, KoefPlaca, IznosOsnovice)
VALUES (520,"Ivan", "Ivanov", 22000, 7, 1.56, 2200.00)

/* 17. */
SELECT * FROM odjel

/* 18. */
SELECT * FROM radnik

UPDATE klijenti
SET ime = 'Ivan',
    prezime = 'Kovačević';

/* 19. */
SELECT * FROM smjerovi
UPDATE smjerovi
SET naziv = "informatika"
WHERE idNadsmjer = 22

/* 20. */
SELECT * FROM radnik
UPDATE radnik
SET KoefPlaca = KoefPlaca + 1


SELECT * FROM ocjene
UPDATE ocjene
SET ocjena = 5

SELECT ime, prezime, datum FROM klijent 