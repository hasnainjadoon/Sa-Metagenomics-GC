#!/bin/bash
# Download raw FASTQ files from SRA
# Usage: bash 01_download_sra.sh

ACCLIST="../config/sra_accessions.txt"
OUTDIR="../data/raw_fastq"
THREADS=8

mkdir -p $OUTDIR

grep -v "^#" $ACCLIST | while read SRR; do
    [ -z "$SRR" ] && continue
    echo "Downloading $SRR ..."
    fasterq-dump --split-3 --threads $THREADS --outdir $OUTDIR $SRR
    gzip ${OUTDIR}/${SRR}_1.fastq ${OUTDIR}/${SRR}_2.fastq
    echo "$SRR done"
done

echo "All downloads complete. Check $OUTDIR"
