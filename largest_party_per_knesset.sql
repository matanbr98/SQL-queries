SELECT number, party, count(distinct uid) as memberCount
FROM memberInKnesset M1
GROUP BY number, party
HAVING count(uid) IN (SELECT max(memberCount)
                      FROM (SELECT number, party, count(uid) as memberCount
                            FROM memberInKnesset M2
                            WHERE M1.number = M2.number
                            GROUP BY number, party) as T)
ORDER BY number, party;