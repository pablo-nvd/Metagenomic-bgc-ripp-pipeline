#!/bin/bash

#Poner el codigo de tres letras para la ciudad como primer argumento

if [ $# -eq 0 ]; then
    echo "Poner nombre de ciudad >:c. Exiting"
    exit 1
fi

uppercase_arg=$(echo "$1" | tr '[:lower:]' '[:upper:]')

eval "$(conda shell.bash hook)"
conda activate antismash7

antismash coassemblyR/$1.contigs.fa -c 16 --output-dir antismash7R -v --genefinding-tool prodigal-m --clusterhmmer --tigrfam --asf --cc-mibig --cb-general --cb-subclusters --cb-knownclusters --pfam2go --rre --smcog-trees

cd antismash7R
eval "$(conda shell.bash hook)"
conda activate meta
python3 /home/pvillanueva/scripts/parse_antismash.py
cat lista_BGCs.txt | awk '$2=="RiPP"' > lista_RiPPs.txt
echo "-.-Contando clusters predichos por antismash-.-"
echo
cat lista_BGCs.txt | awk '{print $2}' | sort | uniq -c | awk '{print $2 ": " $1}'
echo
echo "-.-Detalle RiPPs-.-"
echo
cat lista_RiPPs.txt | awk '{print $3}' | sort | uniq -c | awk '{print $2 ": " $1}'
echo
cd .. 
