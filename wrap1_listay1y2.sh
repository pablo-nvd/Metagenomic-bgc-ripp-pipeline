#!/bin/bash

bash /home/pvillanueva/scripts/geodownload.sh list

rm *clean_reads.clean_reads_1.fastq.gz
rm *clean_reads.clean_reads_2.fastq.gz
rm *remove_human.nonhuman_reads_2.fastq.gz
rm *remove_human.nonhuman_reads_1.fastq.gz
#rm *lane_1.fastq.gz

/home/pvillanueva/scripts/rename.sh
/home/pvillanueva/scripts/1Control_de_calidad.sh
/home/pvillanueva/scripts/2Remover_contaminacion.sh samples.txt
