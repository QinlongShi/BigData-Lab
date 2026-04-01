DROP TABLE IF EXISTS cards_data;
CREATE TABLE cards_data (
    id INT,
    client_id INT,
    card_brand STRING,
    card_type STRING,
    card_number STRING,
    expires STRING,
    cvv INT,
    has_chip STRING,
    num_cards_issued INT,
    credit_limit DOUBLE,
    acct_open_date STRING,
    year_pin_last_changed INT,
    card_on_dark_web STRING
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE;
LOAD DATA LOCAL INPATH './cards_data.csv'
INTO TABLE cards_data;

