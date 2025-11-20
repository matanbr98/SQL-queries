SELECT party, 
      number, 
      (100 * (SELECT count(*)
              FROM memberInKnesset Mik NATURAL JOIN members M
              WHERE Mik.number = Mik2.number and Mik.party = Mik2.party and gender='female') / count(*)) as femalePercent
FROM memberInKnesset Mik2 NATURAL JOIN members M
GROUP BY Mik2.party, Mik2.number
HAVING (100 * (SELECT count(*)
              FROM memberInKnesset Mik NATURAL JOIN members M
              WHERE Mik.number = Mik2.number and Mik.party = Mik2.party and gender='female') / count(*)) >= 30
ORDER BY party, number;