#!/bin/bash
# 1 Control de calidad

# Hacer la lista de muestras para script:
# Obtener nombres de las muestras (sin extension de archivo: .fastq.gz)

ls | grep SL |cut -d '_' -f 1 | uniq > samples.txt

mkdir ${PWD}/filtered_reads
mkdir ${PWD}/filtered_reads_resume
while read SAMPLES
do
	PATH_INPUT=${PWD}
	PATH_OUTPUT=${PWD}/filtered_reads
	PATH_OUTPUT_JSON=${PWD}/filtered_reads_resume
	PATH_OUTPUT_HTML=${PWD}/filtered_reads_resume

	fastp -i ${PATH_INPUT}/${SAMPLES}_read_1.fastq.gz \
	-o ${PATH_OUTPUT}/${SAMPLES}_clean_read_1.fastq.gz \
	-I ${PATH_INPUT}/${SAMPLES}_read_2.fastq.gz \
	-O ${PATH_OUTPUT}/${SAMPLES}_clean_read_2.fastq.gz \
	--verbose \
	-q 15 \
	-u 40 \
	--unpaired1=${PATH_OUTPUT}/${SAMPLES}_singletons_read_1.fastq.gz \
	--unpaired2=${PATH_OUTPUT}/${SAMPLES}_singletons_read_2.fastq.gz \
	--qualified_quality_phred=20 \
	--dedup \
	-f 6 \
	-F 6 \
	--cut_front \
	--cut_front_window_size=15 \
	--cut_front_mean_quality=20 \
	--n_base_limit=5 \
	-p \
	--length_required=75 \
	--json ${PATH_OUTPUT_JSON}/${SAMPLES}.json \
	--html ${PATH_OUTPUT_HTML}/${SAMPLES}.html \
	--thread 12
done < samples.txt


