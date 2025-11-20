WITH RECURSIVE
  BeginKnesset(number, party) as (
  SELECT number, party
  FROM memberInKnesset Mik NATURAL JOIN members M
  WHERE M.uid = Mik.uid and M.name = 'Menachem Begin'),

 FarFromBegin(uid, name, d) as (
    SELECT uid, name, 1
    FROM BeginKnesset B NATURAL JOIN members M1 NATURAL JOIN memberInKnesset Mik1
    WHERE B.number = Mik1.number and B.party = Mik1.party and M1.name <> 'Menachem Begin'
    UNION 
    SELECT M2.uid, M2.name, d+1
    FROM FarFromBegin F, memberInKnesset Mik1, memberInKnesset Mik2, members M2
    WHERE Mik2.uid = F.uid and Mik1.number = Mik2.number and Mik1.party = Mik2.party and M2.uid = Mik1.uid and M2.name <> F.name and F.d < 3
)

SELECT DISTINCT M.uid, M.name
FROM members M
WHERE NOT EXISTS (
  SELECT 1
  FROM FarFromBegin F
  WHERE F.uid = M.uid
)
ORDER BY M.uid;