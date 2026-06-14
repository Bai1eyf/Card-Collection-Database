SELECT * FROM card_info WHERE set_num = (SELECT set_num FROM card GROUP BY set_num ORDER BY COUNT(*) DESC LIMIT 1);

SELECT set_num 
FROM card 
GROUP BY set_num 
HAVING COUNT(*) = ( SELECT MAX(set_size) FROM ( SELECT COUNT(*) AS set_size FROM card GROUP BY set_num ) AS sizes );

SELECT a.card_name, b.card_name, a.element_name
FROM card_info a
JOIN card_info b
  ON a.set_num = b.set_num
 AND a.element_name = b.element_name
 AND a.card_num < b.card_num;
 
 SELECT 
    a.card_name AS card_1,
    b.card_name AS card_2,
    a.card_type
FROM card_info a
JOIN card_info b
    ON a.card_type = b.card_type
   AND a.card_num < b.card_num;
 
 