DROP TABLE IF EXISTS users_data;
CREATE TABLE users_data (
    id INT,
    current_age INT,
    retirement_age INT,
    birth_year INT,
    birth_month INT,
    gender STRING,
    address STRING,
    latitude DOUBLE,
    longitude DOUBLE,
    per_capita_income DOUBLE,
    yearly_income DOUBLE,
    total_debt DOUBLE,
    credit_score INT,
    num_credit_cards INT
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE;
LOAD DATA LOCAL INPATH './users_data.csv'
INTO TABLE users_data;
