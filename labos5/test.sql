UPDATE zupanije z
INNER JOIN mjesta m ON m.idZupanija = z.id
SET z.id = 12
WHERE m.nazivMjesto = 'Nijemci';


SELECT * 
FROM studenti 
WHERE MONTH(datumUpisa) = MONTH(ADDDATE(CURDATE(), INTERVAL -7 MONTH)) AND 
	YEAR(datumUpisa) = YEAR(ADDDATE(CURDATE(), INTERVAL -1 YEAR))
ORDER BY prezime ASC, ime DESC;