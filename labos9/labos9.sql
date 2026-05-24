# 1.
CREATE TABLE komentari{
	sifKomentar INT PRIMARY KEY AUTO_INCREMENT,
	naslovKomentar VARCHAR(100),
	komentar TEXT,
	sifKlijent INT,
	
	INDEX (naslovKomentar) USING BTREE,
	FOREIGN KEY(sifKlijent) REFERENCES klijent(sifKlijent)
};

# 2.
CREATE TABLE podsmjerovi{
	idPodsmjer INT PRIMARY KEY AUTO_INCREMENT,
	naziv VARCHAR(100),
	opis TEXT,
	idSmjer INT,
	INDEX (naziv) USING BTREE,
	FOREIGN KEY (idSmjer) REFERENCES smjerovi(id)
	
};


# 3.
CREATE TABLE osoblje{
	idOsoba INT PRIMARY KEY AUTO_INCREMENT,
	ime VARCHAR(100) NOT NULL,
	prezime VARCHAR(100) NOT NULL,
	opisPosla TEXT NOT NULL,
	oibUstanova CHAR(11) NOT NULL,
	INDEX (ime) USING BTREE,
	INDEX (prezime) USING BTREE,
	FOREIGN KEY (oibUstanova) REFERENCES ustanove(oib)

};

# 4.
ALTER TABLE radnik
ADD INDEX index_ime_prezime_radnik (imeRadnik, prezimeRadnik) USING BTREE;

# 5. 
ALTER TABLE studenti
ADD INDEX index_prezime_student (prezime) USING BTREE;

# 6. 
ALTER TABLE kolegiji
ADD INDEX index_kolegij_naziv (naziv) USING BTREE;

# 7.
ALTER TABLE kvar
ADD FULLTEXT INDEX index_kvar_full (nazivKvar);

SELECT * FROM kvar
WHERE MATCH(nazivKvar)
AGAINST ('Zamjena' IN NATURAL LANGUAGE MODE);

# 8. 
ALTER TABLE kolegiji
ADD FULLTEXT INDEX index_kolegiji_opis (opis);

SELECT kolegiji.*, MATCH(opis) AGAINST("svladati" IN NATURAL LANGUAGE MODE) AS rang
FROM kolegiji
WHERE rang>0
ORDER BY rang DESC;


# 9.
ALTER TABLE nastavnici
ADD FULLTEXT INDEX idx_nastavnici_adresa (adresa);

SELECT nastavnici.*, MATCH(adresa) 
AGAINST ("ulica" IN NATURAL LANGUAGE MODE) AS rang
FROM nastavici 
WHERE rabg>0
ORDER BY rang DESC