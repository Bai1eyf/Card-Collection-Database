use card_collector;

DELIMITER //

CREATE FUNCTION GetTotalCardTypes()
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE total INT DEFAULT 0;
 
    -- Count every row in the card_type lookup table.
    -- Each row represents one distinct type (e.g. Pokemon, Trainer, Energy).
    SELECT COUNT(*) INTO total
    FROM card_type;
 
    RETURN total;
END //



CREATE FUNCTION GetTotalCardsInSet(p_set_num INT)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE total INT DEFAULT 0;
 
    -- If NULL is passed, count every card across all sets.
    -- Otherwise, count only cards belonging to the given set.
    IF p_set_num IS NULL THEN
        SELECT COUNT(*) INTO total
        FROM card;
    ELSE
        SELECT COUNT(*) INTO total
        FROM card
        WHERE set_num = p_set_num;
    END IF;
 
    RETURN total;
END //

CREATE FUNCTION GetCardTypesInSet(p_set_num INT)
RETURNS VARCHAR(255)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE type_list VARCHAR(255) DEFAULT '';
 
    -- Join card → card_info to get the card_type for each card
    -- in the requested set, then collapse distinct values into
    -- a single comma-separated string using GROUP_CONCAT.
    SELECT GROUP_CONCAT(DISTINCT ci.card_type ORDER BY ci.card_type ASC SEPARATOR ', ')
    INTO type_list
    FROM card c
    INNER JOIN card_info ci ON c.card_num = ci.card_num
    WHERE c.set_num = p_set_num
      AND ci.card_type IS NOT NULL;
 
    -- If the set has no cards or none have type info, return a
    -- clear message instead of NULL or an empty string.
    IF type_list IS NULL OR type_list = '' THEN
        RETURN 'No types found';
    END IF;
 
    RETURN type_list;
END //
 
DELIMITER ;


