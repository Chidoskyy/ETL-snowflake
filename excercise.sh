#!/bin/bash

# Download data
echo "downloading raw file"
wget https://elasticbeanstalk-us-east-2-340729127361.s3.us-east-2.amazonaws.com/web-server-access-log.txt.gz

# Unzip the file
echo "uzipping file"
gunzip web-server-access-log.txt.gz


#Transform and change to csv
echo "transforming data to csv"
tr "#" "," <  web-server-access-log.txt > Transformed-data.csv
