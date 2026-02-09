#!/bin/bash

# ETL excercise to extract and tranform data, replace colon ":" to comma "," 

# stop if there is an error
set -e 

# variables
CSV_FILE="/root/ETL-directory/transformed-data.csv"
STAGE="passwd_stage"
TABLE="passwd_user"
FILE_FORMAT="passwd_csv_format"


#Extract data from /etc/passwd file
echo "Extracting form /etc/passwd"
cut -d":" -f1,3,6 /etc/passwd > extracted-data.txt


#Transform to csv file

# echo "Transforming to csv"
# tr ":" "," < extracted-data.txt

# Loading Stage
echo "Data loaded to csv"
tr ":" "," < extracted-data.txt > transformed-data.csv

# Loading to SnowFlake

# Loading to Snowflake

echo "Uploading file to Snowflake stage"
snowsql -c etl_conn -q "PUT 'file://$CSV_FILE' @$STAGE AUTO_COMPRESS=TRUE;"

echo "Loading data into Snowflake table"
snowsql -c etl_conn -q "COPY INTO $TABLE FROM @$STAGE FILE_FORMAT = (FORMAT_NAME = $FILE_FORMAT);"

echo "ETL completed successfully"
