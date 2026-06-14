	DELIMITER //
DROP TRIGGER IF EXISTS after_card_insert;
CREATE TRIGGER after_card_insert
AFTER INSERT ON card_info
FOR EACH ROW
BEGIN
    INSERT INTO date (date_acq, card_num) VALUES (NULL, NEW.card_num);
    INSERT INTO collection (card_num, owned, date_acq) VALUES (NEW.card_num, FALSE, NULL);
END//
DELIMITER ;

DELIMITER //
DROP TRIGGER IF EXISTS after_collection_update;
CREATE TRIGGER after_collection_update
AFTER UPDATE ON collection
FOR EACH ROW
BEGIN
    IF OLD.owned = FALSE AND NEW.owned = TRUE THEN
        UPDATE date 
        SET date_acq = CURDATE() 
        WHERE card_num = NEW.card_num;

        UPDATE collection 
        SET date_acq = CURDATE() 
        WHERE card_num = NEW.card_num;
    END IF;
END//
DELIMITER ;

DELIMITER //
DROP TRIGGER IF EXISTS before_card_insert;
CREATE TRIGGER before_card_insert
BEFORE INSERT ON card
FOR EACH ROW
BEGIN
    IF EXISTS (
        SELECT 1 FROM card 
        WHERE card_num = NEW.card_num 
        AND set_num = NEW.set_num
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Card already exists in this set!';
    END IF;
END//
DELIMITER ;