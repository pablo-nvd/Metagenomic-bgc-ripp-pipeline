#!/bin/bash

#Poner el codigo de tres letras para la ciudad como primer argumento

if [ $# -eq 0 ]; then
    echo "Poner nombre de ciudad >:c. Exiting"
    exit 1
fi

uppercase_arg=$(echo "$1" | tr '[:lower:]' '[:upper:]')

cd /home/pvillanueva/tesis_metasub/$1

cat prot_co$uppercase_arg | sed 's/\*//g' > prot_co${uppercase_arg}_rev

eval "$(conda shell.bash hook)"
conda activate deepripp

cd /home/pvillanueva/deepripp

python deepRiPP.py --input /home/pvillanueva/tesis_metasub/$1/prot_co${uppercase_arg}_rev --output co${uppercase_arg}_deppRiPP --models models > co${uppercase_arg}_deepripp.json

mv co${uppercase_arg}_deepripp.json /home/pvillanueva/tesis_metasub/$1/co${uppercase_arg}_deepripp.json
cd /home/pvillanueva/tesis_metasub/$1
awk '/Cleavage predictions/{exit} {print}' co${uppercase_arg}_deepripp.json | tail -n +2 > co${uppercase_arg}_deepripp_2.json
python3 /home/pvillanueva/scripts/parse_json_deepripp.py co${uppercase_arg}_deepripp_2.json > RiPPs_co${uppercase_arg}_DeepRiPP
