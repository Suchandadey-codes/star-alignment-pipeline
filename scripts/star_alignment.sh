#!/bin/bash
#$ -N star_alignment
#$ -S /bin/bash
#$ -cwd
#$ -q all.q
#$ -e $JOB_ID.err.log
#$ -o $JOB_ID.out.log
#$ -pe mpi 30

############################################################
# STAR RNA-seq Alignment Pipeline
# Description: High-performance paired-end RNA-seq alignment
#              to human reference genome (hg38)
############################################################

set -e
set -o pipefail

############################
# Configuration
############################

PROJECT_DIR=$(pwd)

REF_DIR="${PROJECT_DIR}/ref"
FASTQ_DIR="${PROJECT_DIR}/data/fastq"
OUTPUT_DIR="${PROJECT_DIR}/results/star"

THREADS=30

STAR_INDEX="${REF_DIR}/star_index"

mkdir -p ${OUTPUT_DIR}

echo "Starting STAR alignment..."
echo "FASTQ directory: ${FASTQ_DIR}"
echo "Output directory: ${OUTPUT_DIR}"

############################
# Sample Detection
############################

for FL1 in ${FASTQ_DIR}/*_1.fastq.gz
do
    SAMPLE=$(basename ${FL1} | sed 's/_1.fastq.gz//')
    FL2=${FASTQ_DIR}/${SAMPLE}_2.fastq.gz

    if [[ -f "${FL2}" ]]; then
        echo "Processing sample: ${SAMPLE}"

        STAR --runThreadN ${THREADS} \
             --genomeDir ${STAR_INDEX} \
             --readFilesIn ${FL1} ${FL2} \
             --readFilesCommand zcat \
             --outSAMtype BAM Unsorted \
             --outFileNamePrefix ${OUTPUT_DIR}/${SAMPLE}_

        echo "Completed: ${SAMPLE}"
    else
        echo "Warning: Missing pair for ${SAMPLE}"
    fi
done

echo "STAR alignment completed successfully."
