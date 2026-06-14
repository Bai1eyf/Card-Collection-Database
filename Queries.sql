
SELECT element_name, COUNT(*) AS total_cards
FROM card_info
GROUP BY element_name;

SELECT card_type, COUNT(*) AS total_cards
FROM card_info
GROUP BY card_type;

SELECT cs.set_name, COUNT(*) AS total_cards
FROM card_info ci
JOIN card_set cs ON ci.set_num = cs.set_num
GROUP BY cs.set_name;

SELECT ci.card_name, cs.set_name, ci.element_name, ci.card_type
FROM card_info ci
JOIN card_set cs ON ci.set_num = cs.set_num
JOIN collection c ON ci.card_num = c.card_num
WHERE c.owned = FALSE;

SELECT ci.card_name, cs.set_name, d.date_acq
FROM card_info ci
JOIN card_set cs ON ci.set_num = cs.set_num
JOIN date d ON ci.card_num = d.card_num
WHERE d.date_acq IS NOT NULL;

SELECT 
    SUM(CASE WHEN owned = TRUE THEN 1 ELSE 0 END) AS owned_cards,
    SUM(CASE WHEN owned = FALSE THEN 1 ELSE 0 END) AS wishlist_cards
FROM collection;