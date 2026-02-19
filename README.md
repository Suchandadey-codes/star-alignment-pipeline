# RNA-seq STAR Alignment Pipeline

This repository contains a high-performance RNA-seq alignment pipeline using STAR aligner.

## Features
- Paired-end alignment
- Multithreading support
- HPC (SGE) compatible
- Modular directory structure

## Directory Structure

scripts/        -> Alignment script  
data/fastq/     -> Input FASTQ files  
ref/            -> STAR genome index  
results/star/   -> Output BAM files  

## Usage

```bash
qsub scripts/star_alignment.sh
