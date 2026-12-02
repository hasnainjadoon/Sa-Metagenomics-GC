#!/bin/bash
# Download raw FASTQ files
# Dataset: Qin et al. 2026, Cell Reports Medicine
# CNGB/CNSA Project: CNP0004342
# URL: https://db.cngb.org/data_resources/project/CNP0004342/
#
# NOTE: This dataset is hosted on CNGB (China National GeneBank),
# NOT on NCBI SRA. The original fasterq-dump approach does not work
# with CNGB accessions (CNS*/CNX* format).
#
# Options for downloading:
#   1. CNGBdb bulk download tool (recommended)
#   2. Direct download from CNGB project page
#   3. Contact BGI internally (if you have access via supervisor Qin Youwen)
#
# After downloading, place paired FASTQ files in ../data/raw_fastq/
# with naming convention: {sample_id}_1.fastq.gz, {sample_id}_2.fastq.gz
#
# Usage: bash 01_download_sra.sh

ACCLIST="../config/sra_accessions.txt"
OUTDIR="../data/raw_fastq"
THREADS=8

mkdir -p $OUTDIR

grep -v "^#" $ACCLIST | while read ACC; do
    [ -z "$ACC" ] && continue
    echo "Downloading $ACC ..."
    # TODO: Replace with CNGB download command or custom download script
    # fasterq-dump does NOT work with CNGB accessions
    # fasterq-dump --split-3 --threads $THREADS --outdir $OUTDIR $ACC
    echo "WARNING: Automatic download not yet configured for CNGB accessions."
    echo "Please download $ACC manually from https://db.cngb.org/data_resources/project/CNP0004342/"
done

echo "Check $OUTDIR for downloaded files."
