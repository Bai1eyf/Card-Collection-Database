INSERT INTO card_set (set_num, set_name)
VALUES (1, "Ascended Heroes"),
(2, "Phantasmal Flames") , 
(3, "Mega Evolution") , 
(4,"Black Bolt"),
(5,"White Flare"),
(6,"Destined Rivals"),
(7,"Journey Together"),
(8,"Prismatic Evolutions"),
(9,"Surging Sparks"),
(10,"Stellar Crown"),
(11,"Shrouded Fable"),
(12,"Twilight Masquerade"),
(13,"Temporal Forces"),
(14,"Paldean Fates"),
(15,"Paradox Rift"),
(16,"151"),
(17,"Obsidian Flames"),
(18,"Paldea Evolved"),
(19,"Scarlet & violet"),
(20,"Perfect Order");

INSERT INTO element(element_name)
VALUES ("Colorless"),
("Grass"),
("Fire"),
("Water"),
("Lightning"),
("Fighting"),
("Psychic"),
("Darkness"),
("Metal"),
("Dragon"),
("Fairy");

INSERT INTO card_type(card_type)
VALUES ("Matte"),
("Reverse Holo"),
("Holo"),
("Full Art"),
("Radiant"),
("Rainbow"),
("Gold"),
("Tinsel");

CALL AddCard(1, 1, "Pikachu", "Matte", "Lightning", false)
CALL AddCard(18, 12, "Charizard EX", "Holo", "Fire", true)
CALL AddCard(14, 31, "Mewtwo VSTAR", "Radiant", "Psychic", true)
CALL AddCard(16, 109, "Garchomp", "Reverse Holo", "Dragon", true)
CALL AddCard(20, 87, "Gardevior EX", "Holo", "Psychic", false)
CALL AddCard(13, 122, "Tyranitar", "Reverse Holo", "Darkness", true)
CALL AddCard(19, 81, "Miraidon", "Holo", "Lightning", true)
CALL AddCard(20, 125, "Koraidon EX", "Holo", "Fighting", true)
CALL AddCard(15, 94, "Umbreon", "Full Art", "Darkness", true)
CALL AddCard(17, 9, "Blastoise", "Reverse Holo", "Water", true)
CALL AddCard(18, 45, "Arcanine", "Reverse Holo", "Fire", true)
CALL AddCard(16, 140, "Iron Valiant", "Full Art", "Psychic", true)
CALL AddCard(16, 124, "Roaring Moon", "Radiant", "Dragon", false)
CALL AddCard(19, 105, "Tinkaton", "Holo", "Fairy", true)
CALL AddCard(10, 138, "Lugia V", "Full Art", "Colorless", true)
CALL AddCard(15, 77, "Darkrai", "Holo", "Darkness", true)
CALL AddCard(19, 38, "Skeledirge", "Holo", "Fire", false)
CALL AddCard(19, 54, "Quaquaval", "Reverse Holo", "Water", false)
CALL AddCard(12, 102, "Zoroark", "Full Art", "Darkness", true)
CALL AddCard(13, 118, "Hydreogon", "Rainbow", "Dragon", true)