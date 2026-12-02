#!/bin/bash
# Taxonomic profiling with MetaPhlAn 4
# Requires: metaphlan (conda install -c bioconda metaphlan)

INDIR="../data/kneaddata_out"
OUTDIR="../results/metaphlan"
THREADS=8

mkdir -p $OUTDIR

for SDIR in ${INDIR}/*/; do
    SAMPLE=$(basename $SDIR)
    R1=${SDIR}/${SAMPLE}_paired_1.fastq
    R2=${SDIR}/${SAMPLE}_paired_2.fastq

    echo "MetaPhlAn on $SAMPLE ..."
    metaphlan ${R1},${R2} \
        --input_type fastq \
        --nproc $THREADS \
        --bowtie2out ${OUTDIR}/${SAMPLE}.bowtie2.bz2 \
        -o ${OUTDIR}/${SAMPLE}_profile.txt

done

echo "Profiling done. Files in $OUTDIR"
