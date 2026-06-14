DELIMITER //

CREATE PROCEDURE AddCard(IN p_set_num INT,
             IN p_card_num INT,
             IN p_card_name VARCHAR(100),
             IN p_card_type VARCHAR(15),
             IN p_element_name VARCHAR(15),
             IN p_owned BOOL)
BEGIN
IF EXISTS (SELECT 1 FROM card_set WHERE set_num = p_set_num) THEN
 INSERT INTO card(set_num, card_num) VALUES (p_set_num, p_card_num) ON DUPLICATE KEY UPDATE set_num  = set_num;

 INSERT INTO card_info(set_num, card_num, card_name, card_type, element_name, owned) VALUES (p_set_num, p_card_num, p_card_name, p_card_type, p_element_name, p_owned) ON DUPLICATE KEY UPDATE card_name = VALUES(card_name), card_type = VALUES (card_type), element_name = VALUES(element_name);

  SELECT 'Card successfully added!' AS msg;
ELSE
 SELECT 'Set not found.' AS msg;
END IF;
END //

CREATE PROCEDURE RemoveCard(IN p_set_num INT, IN p_card_num INT)
BEGIN
    IF EXISTS (SELECT 1 FROM card  WHERE set_num = p_set_num AND card_num = p_card_num) THEN
        DELETE FROM collection
        WHERE set_num = p_set_num AND card_num = p_card_num;

        DELETE FROM card_info
        WHERE set_num = p_set_num AND card_num = p_card_num;

        DELETE FROM card
        WHERE set_num = p_set_num AND card_num = p_card_num;

        SELECT 'Card sucessfully removed!' AS msg;
    ELSE
        SELECT 'Card not found.' AS msg;
    END IF;
END //


CREATE PROCEDURE AddSet(IN p_set_name VARCHAR(100), IN p_release_year INT)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM card_set WHERE set_name = p_set_name) THEN
        INSERT INTO card_set (set_name, release_year)
        VALUES (p_set_name, p_release_year);

        SELECT 'Set successfully added!' AS msg;
    ELSE
        SELECT 'Set already exists.' AS msg;
    END IF;
END //

CREATE PROCEDURE RemoveSet(IN p_set_num INT)
BEGIN
    IF EXISTS (SELECT 1 FROM card_set WHERE set_num = p_set_num) THEN
        DELETE FROM card_set
        WHERE set_num = p_set_num;

        SELECT 'Set and all related cards deleted!' AS msg;
    ELSE
        SELECT 'Set not found.' AS msg;
    END IF;
END //

DELIMITER ;