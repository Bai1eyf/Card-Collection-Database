SELECT MIN(date_acq) AS first_acquired,
       MAX(date_acq) AS last_acquired
FROM date;

SELECT SUM(owned) AS total_owned FROM collection;

SELECT AVG(cards_per_set) FROM (
  SELECT COUNT(*) AS cards_per_set
  FROM card GROUP BY set_num
) AS sub;