#!/bin/bash

#Poner el codigo de tres letras para la ciudad como primer argumento

if [ $# -eq 0 ]; then
    echo "Poner nombre de ciudad >:c. Exiting"
    exit 1
fi

uppercase_arg=$(echo "$1" | tr '[:lower:]' '[:upper:]')

#Vamos al directorio y despues copiamos el programa entero. 
cd /home/pvillanueva/tesis_metasub/$1
cp -r /home/pvillanueva/RiPPMiner/rippminer_standalone rippminer_standalone
mkdir co_$uppercase_arg

#Hacemos subset de las proteinas basado en el resultado de deepripp

cat RiPPs_co${uppercase_arg}_DeepRiPP | awk {'print $1}' > lista_DeepRiPP.txt
python3 /home/pvillanueva/scripts/filter_multifasta_list.py prot_co${uppercase_arg}_rev lista_DeepRiPP.txt
mv filtered.fasta prot_filter_deepripp

#Corremos el primer modulo de ripminner --> genera las predicciones de peptidos. 
eval "$(conda shell.bash hook)"
conda activate meta
cd /home/pvillanueva/tesis_metasub/$1/rippminer_standalone
perl /home/pvillanueva/tesis_metasub/$1/rippminer_standalone/run_rippminer.pl -i /home/pvillanueva/tesis_metasub/$1/prot_filter_deepripp

#Sacamos el archivo y parseamos los resultados
mv prediction.out /home/pvillanueva/tesis_metasub/$1/co_$uppercase_arg/prediction.out
cd /home/pvillanueva/tesis_metasub/$1/co_$uppercase_arg
python3 /home/pvillanueva/scripts/parse_rippminer.py prediction.out > rm.known.ripps
python /home/pvillanueva/scripts/parse_rippminer_tabla.py rm.known.ripps > tabla_rippminer

##Este es el archivo que hay que sacar hacia afuera despues##
cat tabla_rippminer | awk {'print $2'} | sort | uniq -c | awk {'print $2": "  $1'}

#En los resultados sacamos las estrucuturas de smiles (Ya no se corre el modulo, solo se sacan las smiles y en el paso de verificacion por red y homologia se eligen las a analizar)
mkdir smiles
cd smiles
python3 /home/pvillanueva/scripts/parse_smiles.py ../prediction.out

#Corremos el tercer modulo
cd /home/pvillanueva/tesis_metasub/$1/rippminer_standalone
perl /home/pvillanueva/tesis_metasub/$1/rippminer_standalone/sequence_similarity_search.pl -i /home/pvillanueva/tesis_metasub/$1/prot_filter_deepripp
mv sequence_similarity.out /home/pvillanueva/tesis_metasub/$1/co_$uppercase_arg/sequence_similarity.out
mv all_alignment /home/pvillanueva/tesis_metasub/$1/co_$uppercase_arg/all_alignment

