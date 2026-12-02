#!/bin/bash
# QC + human read removal with KneadData
# Make sure you have the human reference DB:
#   kneaddata_database --download human_genome bowtie2 /path/to/db

INDIR="../data/raw_fastq"
OUTDIR="../data/kneaddata_out"
HUMANDB="/path/to/kneaddata_human_db"   # <-- set this
THREADS=8

mkdir -p $OUTDIR

for R1 in ${INDIR}/*_1.fastq.gz; do
    SAMPLE=$(basename $R1 _1.fastq.gz)
    R2=${INDIR}/${SAMPLE}_2.fastq.gz

    echo "Running KneadData on $SAMPLE ..."
    kneaddata \
        --input $R1 --input $R2 \
        --reference-db $HUMANDB \
        --output ${OUTDIR}/${SAMPLE} \
        --trimmomatic-options "SLIDINGWINDOW:4:20 MINLEN:50" \
        --threads $THREADS \
        --remove-intermediate-output

done

# quick summary
kneaddata_read_count_table --input $OUTDIR --output ${OUTDIR}/kneaddata_summary.txt
echo "QC done. Summary: ${OUTDIR}/kneaddata_summary.txt"
