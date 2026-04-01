DROP TABLE IF EXISTS transactions_data;
CREATE TABLE transactions_data (
    id INT,
    trans_data STRING,
    client_id INT,
    card_id INT,
    amount DOUBLE,
    use_chip STRING,
    merchant_id INT,
    merchant_city STRING,
    merchant_state STRING,
    zip STRING,
    mcc STRING,
    errors STRING
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

LOAD DATA LOCAL INPATH './transactions_data_5_percent.csv'
INTO TABLE transactions_data;






SELECT DISTINCT t1.card_id
FROM transactions_data t1
JOIN transactions_data t2
ON t1.card_id = t2.card_id
AND t1.merchant_state <> t2.merchant_state
AND ABS(
    UNIX_TIMESTAMP(t1.trans_data) -
    UNIX_TIMESTAMP(t2.trans_data)
) <= 3600
AND t1.id <> t2.id;