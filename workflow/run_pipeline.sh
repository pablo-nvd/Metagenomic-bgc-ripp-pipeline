#!/bin/bash

CITY=$1

if [ -z "$CITY" ]; then
    echo "Usage: run_pipeline.sh <city_code>"
    exit 1
fi

echo "Starting pipeline for $CITY"

SCRIPT_DIR=$(dirname "$0")

bash ../scripts/01_geoseeq_download.sh ../config/samples.csv
bash ../scripts/02_read_cleaning.sh

bash ../scripts/03_coassembly.sh $CITY
bash ../scripts/04_antismash.sh $CITY
bash ../scripts/05_deepripp.sh $CITY
bash ../scripts/06_rippminer.sh $CITY

echo "Pipeline finished"
