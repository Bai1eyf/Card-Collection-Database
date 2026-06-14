

SELECT ci.card_name, cs.set_name, ci.card_type, ci.element_name, 
       c.owned, d.date_acq
FROM card_info ci
JOIN card_set cs ON ci.set_num = cs.set_num
JOIN collection c ON ci.card_num = c.card_num
JOIN date d ON ci.card_num = d.card_num; 

SELECT ci.card_name, ci.card_type, ci.element_name, c.owned
FROM card_info ci
JOIN card_set cs ON ci.set_num = cs.set_num
JOIN collection c ON ci.card_num = c.card_num
WHERE cs.set_name = 'Scarlet and Violet';




SELECT card_name, set_num
FROM card_info
WHERE set_num IN (
    SELECT DISTINCT set_num 
    FROM card_info ci
    JOIN collection c ON ci.card_num = c.card_num
    WHERE c.owned = TRUE
)
AND card_num IN (
    SELECT card_num 
    FROM collection 
    WHERE owned = FALSE
);

SELECT ci.card_name, d.date_acq
FROM card_info ci
JOIN `date` d ON ci.card_num = d.card_num
WHERE d.date_acq = (
    SELECT MAX(date_acq) 
    FROM `date`
);