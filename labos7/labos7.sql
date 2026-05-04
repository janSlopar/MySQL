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

*/