#!/bin/bash

#Poner el codigo de tres letras para la ciudad como primer argumento

if [ $# -eq 0 ]; then
    echo "Poner nombre de ciudad (lowercase) >:c. Exiting"
    exit 1
fi

uppercase_arg=$(echo "$1" | tr '[:lower:]' '[:upper:]')
bash /home/pvillanueva/scripts/RunMegahit2.sh resultados_bowtie2 $1

prodigal -i coassemblyR/$1.contigs.fa -o prodigal_co$uppercase_arg -a prot_co$uppercase_arg -p meta
