# 2 Clasificación de reads con base de datos GTDB

# Crear ambiente en conda
conda create --name 2-Tax_reads

# Activar ambiente en conda
conda activate 2-Tax_reads

# Instalar Kraken2
conda install -c bioconda kraken2

# Descargar base de datos ya indexada:
https://bridges.monash.edu/articles/dataset/GTDB_r89_54k/8956970

# Descomprimir base de datos
tar -xf gtdb_r89_54k_kraken2_full.tar
# El indexado de la base de datos de kraken2 debe tener estos archivos:
#a. hash.k2d
#b. opts.k2d
#c. taxo.k2d
#https://d1m1511i74zbdu.cloudfront.net/ver/cl/v8.546.064.39.3

# Clasificar reads con base de datos GTDB usando kraken2
######## TAX.sh
#!/bin/bash
while read SAMPLES
do
    PATH_INPUT=/home/soliva/metasub/2016/1QC/c-retiro_phix_humano/resultados_bowtie2
    PATH_OUTPUT=/home/soliva/metasub/2016/2Tax_reads/results_kraken2
    PATH_DATABASE=/home/soliva/metasub/2016/2Tax_reads/gtdb
    kraken2 --db ${PATH_DATABASE} \
    --threads 10 \
    --paired ${PATH_INPUT}/${SAMPLES}_hg19_unm_1.fastq ${PATH_INPUT}/${SAMPLES}_hg19_unm_2.fastq --output ${PATH_OUTPUT}/${SAMPLES}.kraken \
    --report ${PATH_OUTPUT}/${SAMPLES}.report
done < samples_list.txt 
#END

# Visualizar output de kraken con un gráfico de abundancia:
# Actualizar python, requerido por kraken-biom:
conda update python
#Si aun asi no se puede instalar kraken-biom, crear un ambiente nuevo solo para python:
#https://stackoverflow.com/questions/41535881/how-do-i-upgrade-to-python-3-6-with-conda
conda create --name py36 python=3.6

#To activate this environment, use
#
#     $ conda activate py36
#
# To deactivate an active environment, use
#
#     $ conda deactivate

# Instalar kraken-biom
conda install -c bioconda kraken-biom

# Renombrar archivos de haib17CEM4890_H75CGCCXY_SL263647-JP4D.kraken a SL263647.kraken
# Crear archivo biom a partir de output de kraken:
# Tutorial a seguir para visualizar el output de kraken:
#https://carpentries-incubator.github.io/metagenomics/07-phyloseq/index.html
kraken-biom \
SL254673.report \
SL254674.report \
SL254685.report \
SL254686.report \
SL254697.report \
SL254698.report \
SL254709.report \
SL254721.report \
SL254733.report \
SL254745.report \
SL254757.report \
SL263647.report \
SL263648.report \
SL263659.report \
SL263660.report \
SL263671.report \
SL263672.report \
SL263683.report \
SL263684.report \
SL263695.report \
SL263696.report \
SL263707.report \
SL263708.report \
SL263719.report \
SL263720.report \
SL263731.report \
SL263732.report \
 --fmt json -o metasub.biom


kraken-biom --fmt=hdf5 /mnt/c/Users/soliv/Documents/metasub/2016/2Tax_reads/results_kraken/haib17CEM4890_H75CGCCXY_SL263647.report 
# Output table.biom

kraken-biom --fmt=tsv haib17CEM4890_H75CGCCXY_SL263647-JP4D.report haib17CEM4890_H75CGCCXY_SL263720.report haib17CEM4890_HKC32ALXX_SL254757.report

# Ahora usar R