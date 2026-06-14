
create table card_set (
 set_num INT PRIMARY KEY NOT NULL, 
 set_name VARCHAR(50) NOT NULL
);
create table element (
element_name VARCHAR(15) PRIMARY KEY NOT NULL
);

create table card_type(
card_type VARCHAR (15) PRIMARY KEY NOT NULL
);


create table card(
card_num INT PRIMARY KEY , 
FOREIGN KEY(set_num) REFERENCES card_set(set_num)
);

create table card_info(
card_num INT PRIMARY KEY,
FOREIGN KEY (card_num) REFERENCES card(card_num),
card_name VARCHAR(10),
FOREIGN KEY (card_type) REFERENCES card_type(card_type) ,
FOREIGN KEY (element_name) REFERENCES element(element_name),
FOREIGN KEY (date_acq) REFERENCES `date`(date_acq)
);

create table  `date` ( 
date_acq DATE PRIMARY KEY,
FOREIGN KEY (card_num) REFERENCES card(card_num)
);

create table collection (
owned BOOL PRIMARY KEY, 
card_num INT NOT NULL,
date_acq DATE,

FOREIGN KEY (card_num) REFERENCES card(card_num),
FOREIGN KEY (date_acq) REFERENCES `date`(date_acq)
);